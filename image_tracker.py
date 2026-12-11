#!/usr/bin/env python3
"""
image_tracker.py - recognise a small set of reference images in a webcam
feed, at any rotation, and send the result to Max over OSC.

Method: ORB keypoints + brute-force Hamming matching + RANSAC homography.
The reference image with the most geometrically consistent matches
(inliers) wins, if it is above a threshold for a few frames in a row.

OSC messages (default 127.0.0.1:7400):
  /img/detect <int id>          on change; 0 = nothing recognised
  /img/name   <string>          on change; "none" when nothing recognised
  /img/pose   <x> <y> <angle> <size>
                                every frame while an image is recognised
                                x, y   : centre, 0..1 (0,0 = top left)
                                angle  : rotation in degrees, 0..360,
                                         counter-clockwise, 0 = upright
                                size   : image area / frame area, 0..1
  /img/scores <int> <int> ...   every frame: inliers per reference image

Run `python image_tracker.py --help` for options.
"""

import argparse
import math
import sys
import time
from pathlib import Path

import cv2
import numpy as np
from pythonosc.udp_client import SimpleUDPClient

IMAGE_EXTS = {".jpg", ".jpeg", ".png", ".bmp", ".tif", ".tiff"}


# --------------------------------------------------------------------------
# Reference images
# --------------------------------------------------------------------------

class Reference:
    def __init__(self, ref_id, path, orb, ref_width):
        img = cv2.imread(str(path))
        if img is None:
            raise RuntimeError(f"Cannot read reference image: {path}")
        h, w = img.shape[:2]
        scale = ref_width / w
        img = cv2.resize(img, (ref_width, int(round(h * scale))),
                         interpolation=cv2.INTER_AREA)
        gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
        self.id = ref_id
        self.name = path.stem
        self.h, self.w = gray.shape
        self.keypoints, self.descriptors = orb.detectAndCompute(gray, None)
        if self.descriptors is None or len(self.keypoints) < 20:
            print(f"WARNING: '{self.name}' has only "
                  f"{len(self.keypoints or [])} keypoints - it will be hard "
                  f"to recognise.", file=sys.stderr)
        # corners and two points for the angle, in reference pixel coords
        self.corners = np.float32([[0, 0], [self.w, 0],
                                   [self.w, self.h], [0, self.h]]).reshape(-1, 1, 2)
        cx, cy = self.w / 2, self.h / 2
        self.axis = np.float32([[cx, cy], [cx + self.w / 4, cy]]).reshape(-1, 1, 2)


def load_references(folder, orb, ref_width):
    files = sorted(p for p in Path(folder).iterdir()
                   if p.suffix.lower() in IMAGE_EXTS)
    if not files:
        sys.exit(f"No reference images found in '{folder}'.")
    refs = [Reference(i + 1, p, orb, ref_width) for i, p in enumerate(files)]
    for r in refs:
        print(f"  id {r.id}: {r.name}  ({len(r.keypoints)} keypoints)")
    return refs


# --------------------------------------------------------------------------
# Matching
# --------------------------------------------------------------------------

def match_reference(ref, kp_frame, des_frame, matcher, ratio, frame_area):
    """Return (inliers, homography) for one reference image."""
    if ref.descriptors is None or des_frame is None or len(kp_frame) < 8:
        return 0, None
    pairs = matcher.knnMatch(ref.descriptors, des_frame, k=2)
    good = [p[0] for p in pairs
            if len(p) == 2 and p[0].distance < ratio * p[1].distance]
    if len(good) < 8:
        return 0, None
    src = np.float32([ref.keypoints[m.queryIdx].pt for m in good]).reshape(-1, 1, 2)
    dst = np.float32([kp_frame[m.trainIdx].pt for m in good]).reshape(-1, 1, 2)
    H, mask = cv2.findHomography(src, dst, cv2.RANSAC, 5.0)
    if H is None or mask is None:
        return 0, None
    # reject degenerate results (twisted or tiny/huge outlines)
    quad = cv2.perspectiveTransform(ref.corners, H)
    if not cv2.isContourConvex(quad.astype(np.int32)):
        return 0, None
    area = cv2.contourArea(quad)
    if area < 0.005 * frame_area or area > 4.0 * frame_area:
        return 0, None
    return int(mask.sum()), H


def pose_from_homography(ref, H, frame_w, frame_h):
    quad = cv2.perspectiveTransform(ref.corners, H)
    axis = cv2.perspectiveTransform(ref.axis, H).reshape(-1, 2)
    (cx, cy), (ax, ay) = axis
    # image y points down; negate so the angle is counter-clockwise
    angle = math.degrees(math.atan2(-(ay - cy), ax - cx)) % 360.0
    size = cv2.contourArea(quad) / float(frame_w * frame_h)
    return (float(cx / frame_w), float(cy / frame_h), float(angle),
            float(size), quad)


# --------------------------------------------------------------------------
# Main loop
# --------------------------------------------------------------------------

def open_source(source, width, height):
    src = int(source) if str(source).isdigit() else source
    cap = cv2.VideoCapture(src)
    if isinstance(src, int):
        cap.set(cv2.CAP_PROP_FRAME_WIDTH, width)
        cap.set(cv2.CAP_PROP_FRAME_HEIGHT, height)
    if not cap.isOpened():
        sys.exit(f"Cannot open video source '{source}'. "
                 f"Try another --camera index, and check camera permissions.")
    return cap


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--refs", default=str(Path(__file__).parent / "refs"),
                    help="folder with reference images, sorted by file name "
                         "-> ids 1, 2, 3... (default: ./refs)")
    ap.add_argument("--camera", default="0",
                    help="camera index (0, 1, ...) or path to a video file")
    ap.add_argument("--width", type=int, default=640, help="capture width")
    ap.add_argument("--height", type=int, default=480, help="capture height")
    ap.add_argument("--host", default="127.0.0.1", help="OSC target host")
    ap.add_argument("--port", type=int, default=7400, help="OSC target port")
    ap.add_argument("--min-inliers", type=int, default=25,
                    help="inliers needed to accept a match (default 25)")
    ap.add_argument("--hold", type=int, default=5,
                    help="frames a new image must persist before it is "
                         "reported (default 5)")
    ap.add_argument("--release", type=int, default=10,
                    help="frames without a match before 'none' is reported "
                         "(default 10)")
    ap.add_argument("--features", type=int, default=1000,
                    help="ORB keypoints per camera frame (default 1000)")
    ap.add_argument("--ref-width", type=int, default=800,
                    help="reference images are resized to this width "
                         "(default 800)")
    ap.add_argument("--ratio", type=float, default=0.75,
                    help="Lowe ratio test threshold (default 0.75)")
    ap.add_argument("--headless", action="store_true",
                    help="no preview window")
    ap.add_argument("--verbose", action="store_true",
                    help="print scores every frame")
    args = ap.parse_args()

    print("Loading reference images:")
    ref_orb = cv2.ORB_create(nfeatures=1500)
    refs = load_references(args.refs, ref_orb, args.ref_width)

    orb = cv2.ORB_create(nfeatures=args.features)
    matcher = cv2.BFMatcher(cv2.NORM_HAMMING)
    osc = SimpleUDPClient(args.host, args.port)
    cap = open_source(args.camera, args.width, args.height)
    names = {0: "none", **{r.id: r.name for r in refs}}
    print(f"Sending OSC to {args.host}:{args.port}. "
          f"{'Press q in the preview window to quit.' if not args.headless else 'Ctrl-C to quit.'}")

    current, candidate, count = 0, 0, 0
    osc.send_message("/img/detect", 0)
    osc.send_message("/img/name", "none")
    t_prev, fps = time.time(), 0.0

    try:
        while True:
            ok, frame = cap.read()
            if not ok:
                break
            fh, fw = frame.shape[:2]
            gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
            kp, des = orb.detectAndCompute(gray, None)

            results = [match_reference(r, kp, des, matcher, args.ratio, fw * fh)
                       for r in refs]
            scores = [s for s, _ in results]
            osc.send_message("/img/scores", scores)

            best = int(np.argmax(scores))
            found = refs[best].id if scores[best] >= args.min_inliers else 0

            # debounce: a new state must persist before it is reported
            if found == candidate:
                count += 1
            else:
                candidate, count = found, 1
            needed = args.release if candidate == 0 else args.hold
            if candidate != current and count >= needed:
                current = candidate
                osc.send_message("/img/detect", current)
                osc.send_message("/img/name", names[current])
                print(f"detect {current} ({names[current]})")

            quad = None
            if current != 0 and found == current:
                ref = refs[current - 1]
                x, y, angle, size, quad = pose_from_homography(
                    ref, results[current - 1][1], fw, fh)
                osc.send_message("/img/pose", [x, y, angle, size])
                if args.verbose:
                    print(f"pose x={x:.2f} y={y:.2f} angle={angle:.0f} size={size:.2f}")
            if args.verbose:
                print("scores", scores)

            if not args.headless:
                now = time.time()
                fps = 0.9 * fps + 0.1 / max(now - t_prev, 1e-6)
                t_prev = now
                view = frame.copy()
                if quad is not None:
                    cv2.polylines(view, [quad.astype(np.int32)], True, (0, 255, 0), 3)
                label = f"{names[current]}  scores {scores}  {fps:.0f} fps"
                cv2.putText(view, label, (10, 25), cv2.FONT_HERSHEY_SIMPLEX,
                            0.6, (0, 255, 0) if current else (0, 0, 255), 2)
                cv2.imshow("image_tracker", view)
                if cv2.waitKey(1) & 0xFF in (ord("q"), 27):
                    break
    except KeyboardInterrupt:
        pass
    finally:
        osc.send_message("/img/detect", 0)
        osc.send_message("/img/name", "none")
        cap.release()
        cv2.destroyAllWindows()


if __name__ == "__main__":
    main()
