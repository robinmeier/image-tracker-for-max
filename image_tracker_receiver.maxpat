{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 2,
            "revision": 1,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 2410.0, 358.0, 760.0, 470.0 ],
        "boxes": [
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 130.5, 271.0, 29.5, 22.0 ],
                    "text": "67"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 90.25, 271.0, 29.5, 22.0 ],
                    "text": "63"
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 55.25, 271.0, 29.5, 22.0 ],
                    "text": "62"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 21.0, 271.0, 29.5, 22.0 ],
                    "text": "60"
                }
            },
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 337.0, 108.0, 22.0 ],
                    "text": "noteout"
                }
            },
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 2,
                    "outlettype": [ "float", "float" ],
                    "patching_rect": [ 20.0, 305.0, 108.0, 22.0 ],
                    "text": "makenote 64 1000"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "id": "c-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 15.0, 640.0, 20.0 ],
                    "text": "image_tracker receiver  -  start image_tracker.py, then show an image to the camera"
                }
            },
            {
                "box": {
                    "id": "udp",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 50.0, 100.0, 22.0 ],
                    "saved_object_attributes": {
                        "port": 7400
                    },
                    "text": "udpreceive 7400"
                }
            },
            {
                "box": {
                    "id": "route",
                    "maxclass": "newobj",
                    "numinlets": 5,
                    "numoutlets": 5,
                    "outlettype": [ "", "", "", "", "" ],
                    "patching_rect": [ 20.0, 90.0, 320.0, 22.0 ],
                    "text": "route /img/detect /img/name /img/pose /img/scores"
                }
            },
            {
                "box": {
                    "id": "c-det",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 125.0, 150.0, 20.0 ],
                    "text": "detected id (0 = none)"
                }
            },
            {
                "box": {
                    "id": "n-det",
                    "maxclass": "number",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 20.0, 150.0, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "sel",
                    "maxclass": "newobj",
                    "numinlets": 5,
                    "numoutlets": 5,
                    "outlettype": [ "bang", "bang", "bang", "bang", "" ],
                    "patching_rect": [ 20.0, 185.0, 120.0, 22.0 ],
                    "text": "sel 0 1 2 3"
                }
            },
            {
                "box": {
                    "id": "b0",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 20.0, 215.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "b1",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 50.0, 215.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "b2",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 80.0, 215.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "b3",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 110.0, 215.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "c-btn",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 242.0, 140.0, 20.0 ],
                    "text": "none  1     2     3"
                }
            },
            {
                "box": {
                    "id": "s-det",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 90.0, 150.0, 80.0, 22.0 ],
                    "text": "s img.detect"
                }
            },
            {
                "box": {
                    "id": "c-name",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 200.0, 125.0, 60.0, 20.0 ],
                    "text": "name"
                }
            },
            {
                "box": {
                    "id": "prep",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 200.0, 150.0, 75.0, 22.0 ],
                    "text": "prepend set"
                }
            },
            {
                "box": {
                    "id": "m-name",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 200.0, 185.0, 140.0, 22.0 ],
                    "text": "none"
                }
            },
            {
                "box": {
                    "id": "c-pose",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 370.0, 125.0, 320.0, 20.0 ],
                    "text": "pose (sent every frame while an image is recognised)"
                }
            },
            {
                "box": {
                    "id": "unp",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "float", "float", "float", "float" ],
                    "patching_rect": [ 370.0, 150.0, 250.0, 22.0 ],
                    "text": "unpack f f f f"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "f0",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 370.0, 185.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "cl0",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 370.0, 210.0, 65.0, 20.0 ],
                    "text": "x 0..1"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "f1",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 435.0, 185.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "cl1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 435.0, 210.0, 65.0, 20.0 ],
                    "text": "y 0..1"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "f2",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 500.0, 185.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "cl2",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 500.0, 210.0, 65.0, 20.0 ],
                    "text": "angle deg"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "f3",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 565.0, 185.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "cl3",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 565.0, 210.0, 65.0, 20.0 ],
                    "text": "size 0..1"
                }
            },
            {
                "box": {
                    "id": "s-pose",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 630.0, 150.0, 70.0, 22.0 ],
                    "text": "s img.pose"
                }
            },
            {
                "box": {
                    "id": "c-sc",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 370.0, 250.0, 300.0, 20.0 ],
                    "text": "inliers per image (debug; accepted above 25)"
                }
            },
            {
                "box": {
                    "id": "unps",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "int", "int" ],
                    "patching_rect": [ 370.0, 275.0, 150.0, 22.0 ],
                    "text": "unpack i i i"
                }
            },
            {
                "box": {
                    "id": "s0",
                    "maxclass": "number",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 370.0, 305.0, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "s1",
                    "maxclass": "number",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 425.0, 305.0, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "s2",
                    "maxclass": "number",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 480.0, 305.0, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "fontface": 2,
                    "id": "c-use",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 369.0, 401.0, 20.0 ],
                    "text": "Use the data anywhere in your patch with  [r img.detect]  and  [r img.pose]"
                }
            },
            {
                "box": {
                    "id": "r-det",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 399.0, 80.0, 22.0 ],
                    "text": "r img.detect"
                }
            },
            {
                "box": {
                    "id": "r-pose",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 201.0, 399.0, 70.0, 22.0 ],
                    "text": "r img.pose"
                }
            },
            {
                "box": {
                    "id": "pr1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 429.0, 80.0, 22.0 ],
                    "text": "print detect"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-4", 0 ],
                    "source": [ "b0", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "source": [ "b1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "b2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "b3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "s-det", 0 ],
                    "order": 0,
                    "source": [ "n-det", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sel", 0 ],
                    "order": 1,
                    "source": [ "n-det", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 1 ],
                    "source": [ "obj-1", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "m-name", 0 ],
                    "source": [ "prep", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pr1", 0 ],
                    "source": [ "r-det", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "n-det", 0 ],
                    "source": [ "route", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "prep", 0 ],
                    "source": [ "route", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "s-pose", 0 ],
                    "order": 0,
                    "source": [ "route", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "unp", 0 ],
                    "order": 1,
                    "source": [ "route", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "unps", 0 ],
                    "source": [ "route", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "b0", 0 ],
                    "source": [ "sel", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "b1", 0 ],
                    "source": [ "sel", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "b2", 0 ],
                    "source": [ "sel", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "b3", 0 ],
                    "source": [ "sel", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "route", 0 ],
                    "source": [ "udp", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "f0", 0 ],
                    "source": [ "unp", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "f1", 0 ],
                    "source": [ "unp", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "f2", 0 ],
                    "source": [ "unp", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "f3", 0 ],
                    "source": [ "unp", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "s0", 0 ],
                    "source": [ "unps", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "s1", 0 ],
                    "source": [ "unps", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "s2", 0 ],
                    "source": [ "unps", 2 ]
                }
            }
        ],
        "autosave": 0,
        "toolbaradditions": [ "browsegenjit", "browsegendsp", "Data Knot" ]
    }
}