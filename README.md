# image_tracker

Recognises three reference images in a webcam feed, whatever their rotation, and sends the result to Max/MSP over OSC.

```
webcam → image_tracker.py (Python + OpenCV) → OSC (UDP 7400) → image_tracker_receiver.maxpat (Max)
```

## Contents

| File | What it is |
|---|---|
| `image_tracker.py` | The tracker. Reads the camera, recognises the images and sends OSC. |
| `image_tracker_receiver.maxpat` | Max patch that receives the OSC messages and shows them. |
| `refs/` | The reference images: `1_wire_branches.jpg`, `2_bulb.jpg` and `3_pollards.jpg`. |
| `requirements.txt` | Python packages. |

## Setup (once)

You need Python 3.9 or newer.

```bash
cd image_tracker
python3 -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

## Run

1. Open `image_tracker_receiver.maxpat` in Max.
2. In a terminal, from the `image_tracker` folder:

   ```bash
   source .venv/bin/activate
   python image_tracker.py
   ```

   A preview window opens. Press `q` in that window to quit.
3. Hold one of the printed images in front of the camera. The preview draws a green outline around it, and the patch shows its id, name and pose.

On macOS, the first run asks for camera permission for the Terminal (or whichever app runs Python). If the camera does not open, allow it in *System Settings → Privacy & Security → Camera* and run the script again.

## OSC messages

All messages go to `127.0.0.1:7400` by default.

| Address | Arguments | When |
|---|---|---|
| `/img/detect` | `int id`: 1, 2 or 3, or 0 for none | When the recognised image changes, and once more on quit |
| `/img/name` | `string`: file name without extension, or `none` | Same as `/img/detect` |
| `/img/pose` | `x y angle size` (floats) | Every frame while an image is recognised |
| `/img/scores` | `int int int` | Every frame. These are debug values: the number of matching points for each reference image. |

What the `/img/pose` values mean:
- **x, y:** the centre of the image in the camera frame, from 0 to 1. `0 0` is the top left.
- **angle:** the rotation of the image in degrees, from 0 to 360, counter-clockwise. 0 means upright, as in the reference file.
- **size:** how much of the camera frame the image covers, from 0 to 1.

In Max, `[udpreceive 7400]` → `[route /img/detect /img/name /img/pose /img/scores]` splits the messages. The patch also forwards them, so you can pick them up anywhere with `[r img.detect]` and `[r img.pose]`.

## Options

```
python image_tracker.py --help
```

| Option | Default | Meaning |
|---|---|---|
| `--camera` | `0` | Camera index (try `1` or `2` for an external webcam) or the path to a video file. |
| `--port` / `--host` | `7400` / `127.0.0.1` | Where the OSC messages go. Use another computer's IP to send over the network. |
| `--min-inliers` | `25` | How many matching points are needed to accept an image. Raise it if wrong images are reported. Lower it if a real image is missed. |
| `--hold` | `5` | How many frames in a row a new image must be seen before it is reported. |
| `--release` | `10` | How many frames without a match before `none` is reported. |
| `--width` / `--height` | `640` / `480` | Camera resolution. A higher resolution helps with small or distant images, but runs slower. |
| `--headless` | off | Run without the preview window. |
| `--verbose` | off | Print the scores and pose every frame. |

Example of a tuning session:

```bash
python image_tracker.py --camera 1 --verbose
```

## How it works

1. **Keypoints.** ORB, a feature detector built into OpenCV, finds small distinctive spots in each reference image and in every camera frame: corners, branch tips, the edges of the bulb. Each spot gets a binary descriptor that stays the same when the image is rotated, scaled or lit differently.
2. **Matching.** The descriptors of each camera frame are compared with those of each reference image. A match is kept only if it is clearly better than the second-best candidate (the ratio test).
3. **Geometric check.** RANSAC looks for a single perspective transform (a homography) that explains as many of the matches as possible. The matches that fit it are called *inliers*. Random matches don't line up, so a wrong image ends up with almost none.
4. **Decision.** The reference with the most inliers wins if it has at least `--min-inliers` of them. The new state must then hold for a few frames before it is sent, which stops the output flickering.
5. **Pose.** The homography projects the reference image's outline into the camera frame. The centre, angle and size come from that outline.

In a test with simulated webcam views (640×480, the image filling about half the frame, many rotations, changed lighting, blur and noise), all three images were recognised every time:
- The right image always got 78 inliers or more. A wrong image never got more than 8.
- The bulb image is the weakest, because it is mostly empty sky with few keypoints.

These were simulated views, not real camera frames, so expect lower numbers with a real camera. Check them with `--verbose`.

## Tips for reliable recognition

- **Matte prints.** Glare on glossy paper or a screen wipes out keypoints, especially in the sky areas.
- **Even light.** Avoid hard shadows across the image.
- **Size and focus.** The image should cover at least about a third of the frame width and be in focus. This matters most for the bulb image.
- **Webcam settings.** Turn off auto-focus hunting if the webcam allows it.
- **Movement.** Fast movement blurs the image and makes recognition drop out for a moment. `--release` hides short dropouts.

## Using other images

Put any images into `refs/`. They are sorted by file name and get ids 1, 2, 3 and so on, so start the file names with a number. The Max patch expects three scores. For more images, add outlets to `[unpack i i i]`.

Images with lots of detail and contrast work best. Large flat areas (sky, walls) give no keypoints. At startup, the script prints how many keypoints it found in each reference image. Fewer than about 200 means that image will be hard to recognise.

## Troubleshooting

- **"Cannot open video source":** try `--camera 1`, check the camera permission, and close other apps that are using the camera.
- **Nothing arrives in Max:** check that the port matches (`7400` in `[udpreceive]` and in `--port`) and that only one program is listening on that port.
- **The wrong image is reported:** run with `--verbose`, look at the scores and raise `--min-inliers`.
- **Slow:** lower `--features` (e.g. to 600), or keep the resolution at 640×480.
