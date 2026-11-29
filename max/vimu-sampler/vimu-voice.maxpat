{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 0,
   "revision": 0,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   100,
   100,
   560,
   420
  ],
  "default_fontname": "Arial",
  "default_fontsize": 12.0,
  "gridsize": [
   15.0,
   15.0
  ],
  "boxes": [
   {
    "box": {
     "id": "c0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      5,
      420,
      22
     ],
     "text": "vimu-voice <pan 0-1> : une main -> un son. Logique dans vimu_voice.js",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "in",
     "maxclass": "inlet",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      20,
      40,
      30,
      22
     ],
     "outlettype": [
      ""
     ],
     "comment": "liste /vimu/<capteur> et reglages (mode, sample, ref ...)"
    }
   },
   {
    "box": {
     "id": "js",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "patching_rect": [
      20,
      90,
      128,
      22
     ],
     "text": "v8 vimu_voice.js",
     "outlettype": [
      "",
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "lr",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      20,
      150,
      51,
      22
     ],
     "text": "line~",
     "outlettype": [
      "signal",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "lg",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      180,
      150,
      51,
      22
     ],
     "text": "line~",
     "outlettype": [
      "signal",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "gr",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 2,
     "patching_rect": [
      20,
      200,
      128,
      22
     ],
     "text": "groove~ sons.1 1",
     "outlettype": [
      "signal",
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "vca",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      20,
      250,
      40,
      22
     ],
     "text": "*~",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "pl",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      20,
      300,
      72,
      22
     ],
     "text": "*~ 0.707",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "pr",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      120,
      300,
      72,
      22
     ],
     "text": "*~ 0.707",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "oL",
     "maxclass": "outlet",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      350,
      30,
      22
     ],
     "comment": "gauche"
    }
   },
   {
    "box": {
     "id": "oR",
     "maxclass": "outlet",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      120,
      350,
      30,
      22
     ],
     "comment": "droite"
    }
   },
   {
    "box": {
     "id": "oI",
     "maxclass": "outlet",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      340,
      350,
      30,
      22
     ],
     "comment": "infos"
    }
   },
   {
    "box": {
     "id": "lb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      260,
      200,
      72,
      22
     ],
     "text": "loadbang",
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "pan",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      260,
      230,
      44,
      22
     ],
     "text": "f #1",
     "outlettype": [
      "float"
     ]
    }
   },
   {
    "box": {
     "id": "tp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      260,
      260,
      51,
      22
     ],
     "text": "t f f",
     "outlettype": [
      "float",
      "float"
     ]
    }
   },
   {
    "box": {
     "id": "cos",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      200,
      290,
      156,
      22
     ],
     "text": "expr cos($f1*1.5708)",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "sin",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      340,
      290,
      156,
      22
     ],
     "text": "expr sin($f1*1.5708)",
     "outlettype": [
      ""
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "in",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      0
     ],
     "destination": [
      "lr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      1
     ],
     "destination": [
      "lg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      2
     ],
     "destination": [
      "gr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lr",
      0
     ],
     "destination": [
      "gr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gr",
      0
     ],
     "destination": [
      "vca",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lg",
      0
     ],
     "destination": [
      "vca",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "vca",
      0
     ],
     "destination": [
      "pl",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "vca",
      0
     ],
     "destination": [
      "pr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pl",
      0
     ],
     "destination": [
      "oL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pr",
      0
     ],
     "destination": [
      "oR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      3
     ],
     "destination": [
      "oI",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lb",
      0
     ],
     "destination": [
      "pan",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pan",
      0
     ],
     "destination": [
      "tp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tp",
      1
     ],
     "destination": [
      "sin",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tp",
      0
     ],
     "destination": [
      "cos",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cos",
      0
     ],
     "destination": [
      "pl",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sin",
      0
     ],
     "destination": [
      "pr",
      1
     ]
    }
   }
  ]
 }
}