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
   50,
   50,
   900,
   1119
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
     "id": "t",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      10,
      620,
      22
     ],
     "text": "vimu-sampler : la rotation de la main joue un son (virtual_imu -> Max)",
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "t2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      32,
      760,
      22
     ],
     "text": "1) glisser un dossier de sons (wav, aif) dans le cadre   2) brancher votre [udpreceive] sur le route   3) choisir le mode de chaque main",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "drop",
     "maxclass": "dropfile",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      70,
      300,
      60
     ],
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "dc",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      110,
      90,
      160,
      22
     ],
     "text": "déposer un dossier ici",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "tss",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      20,
      145,
      65,
      22
     ],
     "text": "t s s b",
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "prf",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      120,
      180,
      142,
      22
     ],
     "text": "prepend readfolder",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "pb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      120,
      215,
      128,
      22
     ],
     "text": "polybuffer~ sons",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "fold",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      250,
      58,
      22
     ],
     "text": "folder",
     "outlettype": [
      "",
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "lbf",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      340,
      145,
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
     "id": "types",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      340,
      180,
      121,
      22
     ],
     "text": "types WAVE AIFF",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "clr",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      250,
      180,
      51,
      22
     ],
     "text": "clear",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "app",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      20,
      285,
      114,
      22
     ],
     "text": "prepend append",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cnt",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      180,
      285,
      107,
      22
     ],
     "text": "prepend count",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cr",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      340,
      250,
      100,
      22
     ],
     "text": "sons chargés :",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "ncount",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      440,
      250,
      50,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "rc",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      330,
      420,
      22
     ],
     "text": "brancher ici votre [udpreceive] (ou la sortie OSC de votre patch) :",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "route",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 3,
     "patching_rect": [
      20,
      355,
      233,
      22
     ],
     "text": "route /vimu/l_palm /vimu/r_palm",
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "hL",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      400,
      200,
      22
     ],
     "text": "main gauche",
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "msL",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      428,
      40,
      22
     ],
     "text": "son :",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "umL",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      65,
      428,
      230,
      22
     ],
     "outlettype": [
      "int",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "psL",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      65,
      456,
      114,
      22
     ],
     "text": "prepend sample",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "moL",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      490,
      45,
      22
     ],
     "text": "mode :",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "modeL",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      65,
      490,
      230,
      22
     ],
     "outlettype": [
      "int",
      "",
      ""
     ],
     "items": [
      "1 main-bouton",
      ",",
      "2 archet",
      ",",
      "3 déclenchement"
     ]
    }
   },
   {
    "box": {
     "id": "p1L",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      65,
      518,
      40,
      22
     ],
     "text": "+ 1",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "pmL",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      110,
      518,
      100,
      22
     ],
     "text": "prepend mode",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "lbL",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      320,
      400,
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
     "id": "crefL",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      555,
      230,
      22
     ],
     "text": "rotation pour vitesse 1 (°/s)",
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "frefL",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      255,
      555,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "drefL",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      320,
      555,
      50,
      22
     ],
     "text": "180",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "prefL",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      375,
      555,
      93,
      22
     ],
     "text": "prepend ref",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cdeadL",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      583,
      230,
      22
     ],
     "text": "bruit de rotation ignoré (°/s)",
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "fdeadL",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      255,
      583,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "ddeadL",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      320,
      583,
      50,
      22
     ],
     "text": "25",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "pdeadL",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      375,
      583,
      100,
      22
     ],
     "text": "prepend dead",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cseuilL",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      611,
      230,
      22
     ],
     "text": "mode 3 : seuil de déclenchement (0-1)",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "fseuilL",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      255,
      611,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "dseuilL",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      320,
      611,
      50,
      22
     ],
     "text": "0.3",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "pseuilL",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      375,
      611,
      107,
      22
     ],
     "text": "prepend seuil",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "consetL",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      639,
      230,
      22
     ],
     "text": "mode 2 : seuil d'un nouveau geste (0-1)",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "fonsetL",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      255,
      639,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "donsetL",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      320,
      639,
      50,
      22
     ],
     "text": "0.05",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ponsetL",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      375,
      639,
      107,
      22
     ],
     "text": "prepend onset",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "clacherL",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      667,
      230,
      22
     ],
     "text": "mode 1 : lâcher, ralentissement (ms)",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "flacherL",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      255,
      667,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "dlacherL",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      320,
      667,
      50,
      22
     ],
     "text": "1500",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "placherL",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      375,
      667,
      114,
      22
     ],
     "text": "prepend lacher",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "crandomL",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      695,
      230,
      22
     ],
     "text": "modes 2-3 : son au hasard à chaque geste",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "grandomL",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      255,
      695,
      20,
      20
     ],
     "outlettype": [
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "prandomL",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      375,
      695,
      114,
      22
     ],
     "text": "prepend random",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "crelanceL",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      723,
      230,
      22
     ],
     "text": "mode 2 : repartir du début à chaque geste",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "grelanceL",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      255,
      723,
      20,
      20
     ],
     "outlettype": [
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "prelanceL",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      375,
      723,
      121,
      22
     ],
     "text": "prepend relance",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cfixeL",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      751,
      230,
      22
     ],
     "text": "mode 1 : toujours lire en avant",
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "gfixeL",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      255,
      751,
      20,
      20
     ],
     "outlettype": [
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "pfixeL",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      375,
      751,
      100,
      22
     ],
     "text": "prepend fixe",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "drelL",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      320,
      723,
      30,
      22
     ],
     "text": "1",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cporteL",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      779,
      230,
      22
     ],
     "text": "modes 2-3 : actif si la main est",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "porteL",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      255,
      779,
      110,
      22
     ],
     "outlettype": [
      "int",
      "",
      ""
     ],
     "items": [
      "toujours",
      ",",
      "fermée",
      ",",
      "ouverte"
     ]
    }
   },
   {
    "box": {
     "id": "pporteL",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      375,
      807,
      107,
      22
     ],
     "text": "prepend porte",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "voiceL",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      20,
      839,
      114,
      22
     ],
     "text": "vimu-voice 0.2",
     "outlettype": [
      "signal",
      "signal",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "psetL",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      170,
      874,
      93,
      22
     ],
     "text": "prepend set",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "infoL",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      170,
      904,
      230,
      22
     ],
     "text": "",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "dmodeL",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      320,
      460,
      30,
      22
     ],
     "text": "0",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "hR",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      400,
      200,
      22
     ],
     "text": "main droite",
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "msR",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      428,
      40,
      22
     ],
     "text": "son :",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "umR",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      485,
      428,
      230,
      22
     ],
     "outlettype": [
      "int",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "psR",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      485,
      456,
      114,
      22
     ],
     "text": "prepend sample",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "moR",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      490,
      45,
      22
     ],
     "text": "mode :",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "modeR",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      485,
      490,
      230,
      22
     ],
     "outlettype": [
      "int",
      "",
      ""
     ],
     "items": [
      "1 main-bouton",
      ",",
      "2 archet",
      ",",
      "3 déclenchement"
     ]
    }
   },
   {
    "box": {
     "id": "p1R",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      485,
      518,
      40,
      22
     ],
     "text": "+ 1",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "pmR",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      530,
      518,
      100,
      22
     ],
     "text": "prepend mode",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "lbR",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      740,
      400,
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
     "id": "crefR",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      555,
      230,
      22
     ],
     "text": "rotation pour vitesse 1 (°/s)",
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "frefR",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      675,
      555,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "drefR",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      740,
      555,
      50,
      22
     ],
     "text": "180",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "prefR",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      795,
      555,
      93,
      22
     ],
     "text": "prepend ref",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cdeadR",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      583,
      230,
      22
     ],
     "text": "bruit de rotation ignoré (°/s)",
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "fdeadR",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      675,
      583,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "ddeadR",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      740,
      583,
      50,
      22
     ],
     "text": "25",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "pdeadR",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      795,
      583,
      100,
      22
     ],
     "text": "prepend dead",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cseuilR",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      611,
      230,
      22
     ],
     "text": "mode 3 : seuil de déclenchement (0-1)",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "fseuilR",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      675,
      611,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "dseuilR",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      740,
      611,
      50,
      22
     ],
     "text": "0.3",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "pseuilR",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      795,
      611,
      107,
      22
     ],
     "text": "prepend seuil",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "consetR",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      639,
      230,
      22
     ],
     "text": "mode 2 : seuil d'un nouveau geste (0-1)",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "fonsetR",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      675,
      639,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "donsetR",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      740,
      639,
      50,
      22
     ],
     "text": "0.05",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ponsetR",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      795,
      639,
      107,
      22
     ],
     "text": "prepend onset",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "clacherR",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      667,
      230,
      22
     ],
     "text": "mode 1 : lâcher, ralentissement (ms)",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "flacherR",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      675,
      667,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "dlacherR",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      740,
      667,
      50,
      22
     ],
     "text": "1500",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "placherR",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      795,
      667,
      114,
      22
     ],
     "text": "prepend lacher",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "crandomR",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      695,
      230,
      22
     ],
     "text": "modes 2-3 : son au hasard à chaque geste",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "grandomR",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      675,
      695,
      20,
      20
     ],
     "outlettype": [
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "prandomR",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      795,
      695,
      114,
      22
     ],
     "text": "prepend random",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "crelanceR",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      723,
      230,
      22
     ],
     "text": "mode 2 : repartir du début à chaque geste",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "grelanceR",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      675,
      723,
      20,
      20
     ],
     "outlettype": [
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "prelanceR",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      795,
      723,
      121,
      22
     ],
     "text": "prepend relance",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cfixeR",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      751,
      230,
      22
     ],
     "text": "mode 1 : toujours lire en avant",
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "gfixeR",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      675,
      751,
      20,
      20
     ],
     "outlettype": [
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "pfixeR",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      795,
      751,
      100,
      22
     ],
     "text": "prepend fixe",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "drelR",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      740,
      723,
      30,
      22
     ],
     "text": "1",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cporteR",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      779,
      230,
      22
     ],
     "text": "modes 2-3 : actif si la main est",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "porteR",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      675,
      779,
      110,
      22
     ],
     "outlettype": [
      "int",
      "",
      ""
     ],
     "items": [
      "toujours",
      ",",
      "fermée",
      ",",
      "ouverte"
     ]
    }
   },
   {
    "box": {
     "id": "pporteR",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      795,
      807,
      107,
      22
     ],
     "text": "prepend porte",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "voiceR",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      440,
      839,
      114,
      22
     ],
     "text": "vimu-voice 0.8",
     "outlettype": [
      "signal",
      "signal",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "psetR",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      590,
      874,
      93,
      22
     ],
     "text": "prepend set",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "infoR",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      590,
      904,
      230,
      22
     ],
     "text": "",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "dmodeR",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      740,
      460,
      30,
      22
     ],
     "text": "0",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cg",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      949,
      110,
      22
     ],
     "text": "volume général",
     "linecount": 1
    }
   },
   {
    "box": {
     "id": "fvol",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      130,
      949,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6
    }
   },
   {
    "box": {
     "id": "lbv",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      200,
      919,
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
     "id": "dvol",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      200,
      949,
      40,
      22
     ],
     "text": "0.8",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "vl",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      20,
      984,
      58,
      22
     ],
     "text": "*~ 0.8",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "vr",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      120,
      984,
      58,
      22
     ],
     "text": "*~ 0.8",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "dac",
     "maxclass": "ezdac~",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1024,
      45,
      45
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "drop",
      0
     ],
     "destination": [
      "tss",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tss",
      2
     ],
     "destination": [
      "clr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tss",
      1
     ],
     "destination": [
      "prf",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "prf",
      0
     ],
     "destination": [
      "pb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tss",
      0
     ],
     "destination": [
      "fold",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbf",
      0
     ],
     "destination": [
      "types",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "types",
      0
     ],
     "destination": [
      "fold",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fold",
      0
     ],
     "destination": [
      "app",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fold",
      1
     ],
     "destination": [
      "cnt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fold",
      1
     ],
     "destination": [
      "ncount",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbL",
      0
     ],
     "destination": [
      "drefL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "drefL",
      0
     ],
     "destination": [
      "frefL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "frefL",
      0
     ],
     "destination": [
      "prefL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbL",
      0
     ],
     "destination": [
      "ddeadL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ddeadL",
      0
     ],
     "destination": [
      "fdeadL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fdeadL",
      0
     ],
     "destination": [
      "pdeadL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbL",
      0
     ],
     "destination": [
      "dseuilL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dseuilL",
      0
     ],
     "destination": [
      "fseuilL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fseuilL",
      0
     ],
     "destination": [
      "pseuilL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbL",
      0
     ],
     "destination": [
      "donsetL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "donsetL",
      0
     ],
     "destination": [
      "fonsetL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fonsetL",
      0
     ],
     "destination": [
      "ponsetL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbL",
      0
     ],
     "destination": [
      "dlacherL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dlacherL",
      0
     ],
     "destination": [
      "flacherL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "flacherL",
      0
     ],
     "destination": [
      "placherL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "grandomL",
      0
     ],
     "destination": [
      "prandomL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "grelanceL",
      0
     ],
     "destination": [
      "prelanceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gfixeL",
      0
     ],
     "destination": [
      "pfixeL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbL",
      0
     ],
     "destination": [
      "drelL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "drelL",
      0
     ],
     "destination": [
      "grelanceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbL",
      0
     ],
     "destination": [
      "dmodeL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dmodeL",
      0
     ],
     "destination": [
      "modeL",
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
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "app",
      0
     ],
     "destination": [
      "umL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "clr",
      0
     ],
     "destination": [
      "umL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cnt",
      0
     ],
     "destination": [
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "umL",
      0
     ],
     "destination": [
      "psL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "psL",
      0
     ],
     "destination": [
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "modeL",
      0
     ],
     "destination": [
      "p1L",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1L",
      0
     ],
     "destination": [
      "pmL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pmL",
      0
     ],
     "destination": [
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "prefL",
      0
     ],
     "destination": [
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pdeadL",
      0
     ],
     "destination": [
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pseuilL",
      0
     ],
     "destination": [
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ponsetL",
      0
     ],
     "destination": [
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "placherL",
      0
     ],
     "destination": [
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "prandomL",
      0
     ],
     "destination": [
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "prelanceL",
      0
     ],
     "destination": [
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pfixeL",
      0
     ],
     "destination": [
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "porteL",
      0
     ],
     "destination": [
      "pporteL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pporteL",
      0
     ],
     "destination": [
      "voiceL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "voiceL",
      2
     ],
     "destination": [
      "psetL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "psetL",
      0
     ],
     "destination": [
      "infoL",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbR",
      0
     ],
     "destination": [
      "drefR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "drefR",
      0
     ],
     "destination": [
      "frefR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "frefR",
      0
     ],
     "destination": [
      "prefR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbR",
      0
     ],
     "destination": [
      "ddeadR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ddeadR",
      0
     ],
     "destination": [
      "fdeadR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fdeadR",
      0
     ],
     "destination": [
      "pdeadR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbR",
      0
     ],
     "destination": [
      "dseuilR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dseuilR",
      0
     ],
     "destination": [
      "fseuilR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fseuilR",
      0
     ],
     "destination": [
      "pseuilR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbR",
      0
     ],
     "destination": [
      "donsetR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "donsetR",
      0
     ],
     "destination": [
      "fonsetR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fonsetR",
      0
     ],
     "destination": [
      "ponsetR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbR",
      0
     ],
     "destination": [
      "dlacherR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dlacherR",
      0
     ],
     "destination": [
      "flacherR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "flacherR",
      0
     ],
     "destination": [
      "placherR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "grandomR",
      0
     ],
     "destination": [
      "prandomR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "grelanceR",
      0
     ],
     "destination": [
      "prelanceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gfixeR",
      0
     ],
     "destination": [
      "pfixeR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbR",
      0
     ],
     "destination": [
      "drelR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "drelR",
      0
     ],
     "destination": [
      "grelanceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbR",
      0
     ],
     "destination": [
      "dmodeR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dmodeR",
      0
     ],
     "destination": [
      "modeR",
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
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "app",
      0
     ],
     "destination": [
      "umR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "clr",
      0
     ],
     "destination": [
      "umR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cnt",
      0
     ],
     "destination": [
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "umR",
      0
     ],
     "destination": [
      "psR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "psR",
      0
     ],
     "destination": [
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "modeR",
      0
     ],
     "destination": [
      "p1R",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1R",
      0
     ],
     "destination": [
      "pmR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pmR",
      0
     ],
     "destination": [
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "prefR",
      0
     ],
     "destination": [
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pdeadR",
      0
     ],
     "destination": [
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pseuilR",
      0
     ],
     "destination": [
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ponsetR",
      0
     ],
     "destination": [
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "placherR",
      0
     ],
     "destination": [
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "prandomR",
      0
     ],
     "destination": [
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "prelanceR",
      0
     ],
     "destination": [
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pfixeR",
      0
     ],
     "destination": [
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "porteR",
      0
     ],
     "destination": [
      "pporteR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pporteR",
      0
     ],
     "destination": [
      "voiceR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "voiceR",
      2
     ],
     "destination": [
      "psetR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "psetR",
      0
     ],
     "destination": [
      "infoR",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "voiceL",
      0
     ],
     "destination": [
      "vl",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "voiceL",
      1
     ],
     "destination": [
      "vr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "voiceR",
      0
     ],
     "destination": [
      "vl",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "voiceR",
      1
     ],
     "destination": [
      "vr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbv",
      0
     ],
     "destination": [
      "dvol",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dvol",
      0
     ],
     "destination": [
      "fvol",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fvol",
      0
     ],
     "destination": [
      "vl",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fvol",
      0
     ],
     "destination": [
      "vr",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "vl",
      0
     ],
     "destination": [
      "dac",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "vr",
      0
     ],
     "destination": [
      "dac",
      1
     ]
    }
   }
  ]
 }
}