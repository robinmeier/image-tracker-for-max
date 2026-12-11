{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 8,
   "minor": 6,
   "revision": 0,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   100,
   100,
   760,
   470
  ],
  "bglocked": 0,
  "openinpresentation": 0,
  "default_fontsize": 12.0,
  "default_fontface": 0,
  "default_fontname": "Arial",
  "gridonopen": 1,
  "gridsize": [
   15.0,
   15.0
  ],
  "boxes": [
   {
    "box": {
     "id": "c-title",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      15,
      640,
      20
     ],
     "text": "image_tracker receiver  -  start image_tracker.py, then show an image to the camera",
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "udp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      50,
      100,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "udpreceive 7400"
    }
   },
   {
    "box": {
     "id": "route",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 5,
     "patching_rect": [
      20,
      90,
      320,
      22
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "route /img/detect /img/name /img/pose /img/scores"
    }
   },
   {
    "box": {
     "id": "c-det",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      125,
      150,
      20
     ],
     "text": "detected id (0 = none)"
    }
   },
   {
    "box": {
     "id": "n-det",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      150,
      50,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "sel",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 5,
     "patching_rect": [
      20,
      185,
      120,
      22
     ],
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ],
     "text": "sel 0 1 2 3"
    }
   },
   {
    "box": {
     "id": "b0",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      215,
      24,
      24
     ],
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "b1",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      50,
      215,
      24,
      24
     ],
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "b2",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      80,
      215,
      24,
      24
     ],
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "b3",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      110,
      215,
      24,
      24
     ],
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "c-btn",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      242,
      140,
      20
     ],
     "text": "none  1     2     3"
    }
   },
   {
    "box": {
     "id": "s-det",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      90,
      150,
      80,
      22
     ],
     "outlettype": [],
     "text": "s img.detect"
    }
   },
   {
    "box": {
     "id": "c-name",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      200,
      125,
      60,
      20
     ],
     "text": "name"
    }
   },
   {
    "box": {
     "id": "prep",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      200,
      150,
      75,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set"
    }
   },
   {
    "box": {
     "id": "m-name",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      200,
      185,
      140,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": ""
    }
   },
   {
    "box": {
     "id": "c-pose",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      370,
      125,
      320,
      20
     ],
     "text": "pose (sent every frame while an image is recognised)"
    }
   },
   {
    "box": {
     "id": "unp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "patching_rect": [
      370,
      150,
      250,
      22
     ],
     "outlettype": [
      "float",
      "float",
      "float",
      "float"
     ],
     "text": "unpack f f f f"
    }
   },
   {
    "box": {
     "id": "f0",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      370,
      185,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "cl0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      370,
      210,
      65,
      20
     ],
     "text": "x 0..1"
    }
   },
   {
    "box": {
     "id": "f1",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      435,
      185,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "cl1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      435,
      210,
      65,
      20
     ],
     "text": "y 0..1"
    }
   },
   {
    "box": {
     "id": "f2",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      500,
      185,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "cl2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      500,
      210,
      65,
      20
     ],
     "text": "angle deg"
    }
   },
   {
    "box": {
     "id": "f3",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      565,
      185,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "cl3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      565,
      210,
      65,
      20
     ],
     "text": "size 0..1"
    }
   },
   {
    "box": {
     "id": "s-pose",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      630,
      150,
      70,
      22
     ],
     "outlettype": [],
     "text": "s img.pose"
    }
   },
   {
    "box": {
     "id": "c-sc",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      370,
      250,
      300,
      20
     ],
     "text": "inliers per image (debug; accepted above 25)"
    }
   },
   {
    "box": {
     "id": "unps",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      370,
      275,
      150,
      22
     ],
     "outlettype": [
      "int",
      "int",
      "int"
     ],
     "text": "unpack i i i"
    }
   },
   {
    "box": {
     "id": "s0",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      370,
      305,
      50,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "s1",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      425,
      305,
      50,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "s2",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      480,
      305,
      50,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "c-use",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      350,
      520,
      20
     ],
     "text": "Use the data anywhere in your patch with  [r img.detect]  and  [r img.pose]",
     "fontface": 2
    }
   },
   {
    "box": {
     "id": "r-det",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      380,
      80,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "r img.detect"
    }
   },
   {
    "box": {
     "id": "r-pose",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      200,
      380,
      70,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "r img.pose"
    }
   },
   {
    "box": {
     "id": "pr1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      410,
      80,
      22
     ],
     "outlettype": [],
     "text": "print detect"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "udp",
      0
     ],
     "destination": [
      "route",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "route",
      0
     ],
     "destination": [
      "n-det",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "n-det",
      0
     ],
     "destination": [
      "sel",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sel",
      0
     ],
     "destination": [
      "b0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sel",
      1
     ],
     "destination": [
      "b1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sel",
      2
     ],
     "destination": [
      "b2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sel",
      3
     ],
     "destination": [
      "b3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "n-det",
      0
     ],
     "destination": [
      "s-det",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "route",
      1
     ],
     "destination": [
      "prep",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "prep",
      0
     ],
     "destination": [
      "m-name",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "route",
      2
     ],
     "destination": [
      "unp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "unp",
      0
     ],
     "destination": [
      "f0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "unp",
      1
     ],
     "destination": [
      "f1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "unp",
      2
     ],
     "destination": [
      "f2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "unp",
      3
     ],
     "destination": [
      "f3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "route",
      2
     ],
     "destination": [
      "s-pose",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "route",
      3
     ],
     "destination": [
      "unps",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "unps",
      0
     ],
     "destination": [
      "s0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "unps",
      1
     ],
     "destination": [
      "s1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "unps",
      2
     ],
     "destination": [
      "s2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r-det",
      0
     ],
     "destination": [
      "pr1",
      0
     ]
    }
   }
  ]
 }
}