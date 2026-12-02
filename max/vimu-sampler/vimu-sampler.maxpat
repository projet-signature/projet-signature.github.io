{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 2,
            "revision": 0,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 219.0, 100.0, 1645.0, 1094.0 ],
        "boxes": [
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 169.0, 934.0, 81.0, 22.0 ],
                    "text": "loadmess -12"
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "lastchannelcount": 0,
                    "maxclass": "live.gain~",
                    "numinlets": 2,
                    "numoutlets": 5,
                    "outlettype": [ "signal", "signal", "", "float", "list" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 829.5, 879.0, 67.0, 132.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "live.gain~[1]",
                            "parameter_mmax": 6.0,
                            "parameter_mmin": -70.0,
                            "parameter_modmode": 3,
                            "parameter_shortname": "live.gain~",
                            "parameter_type": 0,
                            "parameter_unitstyle": 4
                        }
                    },
                    "varname": "live.gain~[1]"
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "lastchannelcount": 0,
                    "maxclass": "live.gain~",
                    "numinlets": 2,
                    "numoutlets": 5,
                    "outlettype": [ "signal", "signal", "", "float", "list" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 20.0, 871.0, 67.0, 132.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "live.gain~",
                            "parameter_mmax": 6.0,
                            "parameter_mmin": -70.0,
                            "parameter_modmode": 3,
                            "parameter_shortname": "live.gain~",
                            "parameter_type": 0,
                            "parameter_unitstyle": 4
                        }
                    },
                    "varname": "live.gain~"
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 129.0, 386.0, 29.0, 22.0 ],
                    "text": "thru"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 22.0, 386.0, 29.0, 22.0 ],
                    "text": "thru"
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 399.0, 95.5, 1188.0, 22.0 ],
                    "text": "0.083481 0.019913 0.337657 -0.37233 -1.109176 0.739706 -4.541601 -11.456944 -4.577918 -313.775482 144.217178 47.744678 1.38422 13.147054 348.616119 0.629405 0.240369 0.673057 0. 0. 1.359789 1."
                }
            },
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 440.0, 310.0, 1151.0, 22.0 ],
                    "text": "-0.232967 0.260327 0.250972 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.065613 0.044789 0.383378 0. 1. 2.047404 1."
                }
            },
            {
                "box": {
                    "id": "obj-51",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 530.0, 135.0, 83.0, 22.0 ],
                    "text": "r vimu_l_palm"
                }
            },
            {
                "box": {
                    "id": "obj-50",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 593.5, 175.0, 85.0, 22.0 ],
                    "text": "r vimu_r_palm"
                }
            },
            {
                "box": {
                    "id": "t",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 10.0, 620.0, 20.0 ],
                    "text": "vimu-sampler : la rotation de la main joue un son (virtual_imu -> Max)"
                }
            },
            {
                "box": {
                    "id": "t2",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 32.0, 714.0, 33.0 ],
                    "text": "1) glisser un dossier de sons (wav, aif) dans le cadre   2) brancher votre [udpreceive] sur le route   3) choisir le mode de chaque main"
                }
            },
            {
                "box": {
                    "id": "drop",
                    "maxclass": "dropfile",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 20.0, 70.0, 300.0, 60.0 ]
                }
            },
            {
                "box": {
                    "id": "dc",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 110.0, 90.0, 124.0, 33.0 ],
                    "text": "déposer un dossier ici"
                }
            },
            {
                "box": {
                    "id": "tss",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "bang" ],
                    "patching_rect": [ 20.0, 145.0, 219.0, 22.0 ],
                    "text": "t s s b"
                }
            },
            {
                "box": {
                    "id": "prf",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 120.0, 180.0, 110.0, 22.0 ],
                    "text": "prepend readfolder"
                }
            },
            {
                "box": {
                    "id": "pb",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "patching_rect": [ 120.0, 215.0, 97.0, 22.0 ],
                    "text": "polybuffer~ sons"
                }
            },
            {
                "box": {
                    "id": "fold",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "int" ],
                    "patching_rect": [ 20.0, 250.0, 39.0, 22.0 ],
                    "text": "folder"
                }
            },
            {
                "box": {
                    "id": "lbf",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 340.0, 145.0, 58.0, 22.0 ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "types",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 340.0, 180.0, 103.0, 22.0 ],
                    "text": "types WAVE AIFF"
                }
            },
            {
                "box": {
                    "id": "clr",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 275.0, 180.0, 51.0, 22.0 ],
                    "text": "clear"
                }
            },
            {
                "box": {
                    "id": "app",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 285.0, 96.0, 22.0 ],
                    "text": "prepend append"
                }
            },
            {
                "box": {
                    "id": "cnt",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 180.0, 285.0, 85.0, 22.0 ],
                    "text": "prepend count"
                }
            },
            {
                "box": {
                    "id": "cr",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 340.0, 250.0, 87.0, 20.0 ],
                    "text": "sons chargés :"
                }
            },
            {
                "box": {
                    "id": "ncount",
                    "maxclass": "number",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 440.0, 250.0, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "rc",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 320.0, 355.0, 20.0 ],
                    "text": "brancher ici votre [udpreceive] (ou la sortie OSC de votre patch) :"
                }
            },
            {
                "box": {
                    "id": "route",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 20.0, 355.0, 179.0, 22.0 ],
                    "text": "route /vimu/l_palm /vimu/r_palm"
                }
            },
            {
                "box": {
                    "id": "hL",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 400.0, 77.0, 20.0 ],
                    "text": "main gauche"
                }
            },
            {
                "box": {
                    "id": "msL",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 428.0, 35.0, 20.0 ],
                    "text": "son :"
                }
            },
            {
                "box": {
                    "id": "umL",
                    "items": [ "clear", ",", "append", "a5_qnt_ot_l15.wav", ",", "append", "a8_lbg_ot_r10.wav", ",", "append", "b7_lbg_osp_l17.wav", ",", "append", "claves_06.wav", ",", "append", "csn_off_07.wav", ",", "append", "e1_tum_mt_10.wav", ",", "append", "e7_lbg_bt_l24.wav", ",", "append", "log_drum_hi_07.wav", ",", "append", "SLABLKopnR12.wav", ",", "append", "tmplblk_1_06.wav", ",", "append", "wdblk_2_07.wav", ",", "append", "wdblk_4_07.wav" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 65.0, 428.0, 230.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "psL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 65.0, 456.0, 95.0, 22.0 ],
                    "text": "prepend sample"
                }
            },
            {
                "box": {
                    "id": "moL",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 490.0, 45.0, 20.0 ],
                    "text": "mode :"
                }
            },
            {
                "box": {
                    "id": "modeL",
                    "items": [ "1 main-bouton", ",", "2 archet", ",", "3 déclenchement" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 65.0, 490.0, 230.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "p1L",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 65.0, 518.0, 29.5, 22.0 ],
                    "text": "+ 1"
                }
            },
            {
                "box": {
                    "id": "pmL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 110.0, 518.0, 86.0, 22.0 ],
                    "text": "prepend mode"
                }
            },
            {
                "box": {
                    "id": "lbL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 380.0, 400.0, 58.0, 22.0 ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "crefL",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 555.0, 152.0, 20.0 ],
                    "text": "rotation pour vitesse 1 (°/s)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "frefL",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 255.0, 555.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "drefL",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 320.0, 555.0, 50.0, 22.0 ],
                    "text": "180"
                }
            },
            {
                "box": {
                    "id": "prefL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 375.0, 555.0, 93.0, 22.0 ],
                    "text": "prepend ref"
                }
            },
            {
                "box": {
                    "id": "cdeadL",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 583.0, 154.0, 20.0 ],
                    "text": "bruit de rotation ignoré (°/s)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "fdeadL",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 255.0, 583.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "ddeadL",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 320.0, 583.0, 50.0, 22.0 ],
                    "text": "25"
                }
            },
            {
                "box": {
                    "id": "pdeadL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 375.0, 583.0, 100.0, 22.0 ],
                    "text": "prepend dead"
                }
            },
            {
                "box": {
                    "id": "cseuilL",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 611.0, 213.0, 20.0 ],
                    "text": "mode 3 : seuil de déclenchement (0-1)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "fseuilL",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 255.0, 611.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "dseuilL",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 320.0, 611.0, 50.0, 22.0 ],
                    "text": "0.3"
                }
            },
            {
                "box": {
                    "id": "pseuilL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 375.0, 611.0, 107.0, 22.0 ],
                    "text": "prepend seuil"
                }
            },
            {
                "box": {
                    "id": "consetL",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 639.0, 220.0, 20.0 ],
                    "text": "mode 2 : seuil d'un nouveau geste (0-1)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "fonsetL",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 255.0, 639.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "donsetL",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 320.0, 639.0, 50.0, 22.0 ],
                    "text": "0.05"
                }
            },
            {
                "box": {
                    "id": "ponsetL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 375.0, 639.0, 107.0, 22.0 ],
                    "text": "prepend onset"
                }
            },
            {
                "box": {
                    "id": "clacherL",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 667.0, 203.0, 20.0 ],
                    "text": "mode 1 : lâcher, ralentissement (ms)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "flacherL",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 255.0, 667.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "dlacherL",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 320.0, 667.0, 50.0, 22.0 ],
                    "text": "1500"
                }
            },
            {
                "box": {
                    "id": "placherL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 375.0, 667.0, 114.0, 22.0 ],
                    "text": "prepend lacher"
                }
            },
            {
                "box": {
                    "id": "crandomL",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 695.0, 237.0, 20.0 ],
                    "text": "modes 2-3 : son au hasard à chaque geste"
                }
            },
            {
                "box": {
                    "id": "grandomL",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 255.0, 695.0, 20.0, 20.0 ]
                }
            },
            {
                "box": {
                    "id": "prandomL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 375.0, 695.0, 114.0, 22.0 ],
                    "text": "prepend random"
                }
            },
            {
                "box": {
                    "id": "crelanceL",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 723.0, 232.0, 20.0 ],
                    "text": "mode 2 : repartir du début à chaque geste"
                }
            },
            {
                "box": {
                    "id": "grelanceL",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 255.0, 723.0, 20.0, 20.0 ]
                }
            },
            {
                "box": {
                    "id": "prelanceL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 375.0, 723.0, 121.0, 22.0 ],
                    "text": "prepend relance"
                }
            },
            {
                "box": {
                    "id": "cfixeL",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 751.0, 170.0, 20.0 ],
                    "text": "mode 1 : toujours lire en avant"
                }
            },
            {
                "box": {
                    "id": "gfixeL",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 255.0, 751.0, 20.0, 20.0 ]
                }
            },
            {
                "box": {
                    "id": "pfixeL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 375.0, 751.0, 100.0, 22.0 ],
                    "text": "prepend fixe"
                }
            },
            {
                "box": {
                    "id": "drelL",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 320.0, 723.0, 30.0, 22.0 ],
                    "text": "1"
                }
            },
            {
                "box": {
                    "id": "cporteL",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 779.0, 171.0, 20.0 ],
                    "text": "modes 2-3 : actif si la main est"
                }
            },
            {
                "box": {
                    "id": "porteL",
                    "items": [ "toujours", ",", "fermée", ",", "ouverte" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 255.0, 779.0, 99.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "pporteL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 375.0, 777.0, 83.0, 22.0 ],
                    "text": "prepend porte"
                }
            },
            {
                "box": {
                    "id": "voiceL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "signal", "signal", "" ],
                    "patching_rect": [ 20.0, 839.0, 114.0, 22.0 ],
                    "text": "vimu-voice 0.2"
                }
            },
            {
                "box": {
                    "id": "psetL",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 140.0, 839.0, 93.0, 22.0 ],
                    "text": "prepend set"
                }
            },
            {
                "box": {
                    "id": "infoL",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 140.0, 869.0, 230.0, 22.0 ],
                    "text": "lache"
                }
            },
            {
                "box": {
                    "id": "dmodeL",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 320.0, 460.0, 29.5, 22.0 ],
                    "text": "0"
                }
            },
            {
                "box": {
                    "id": "hR",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 440.0, 400.0, 68.0, 20.0 ],
                    "text": "main droite"
                }
            },
            {
                "box": {
                    "id": "msR",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 440.0, 428.0, 35.0, 20.0 ],
                    "text": "son :"
                }
            },
            {
                "box": {
                    "id": "umR",
                    "items": [ "clear", ",", "append", "a5_qnt_ot_l15.wav", ",", "append", "a8_lbg_ot_r10.wav", ",", "append", "b7_lbg_osp_l17.wav", ",", "append", "claves_06.wav", ",", "append", "csn_off_07.wav", ",", "append", "e1_tum_mt_10.wav", ",", "append", "e7_lbg_bt_l24.wav", ",", "append", "log_drum_hi_07.wav", ",", "append", "SLABLKopnR12.wav", ",", "append", "tmplblk_1_06.wav", ",", "append", "wdblk_2_07.wav", ",", "append", "wdblk_4_07.wav" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 485.0, 428.0, 230.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "psR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 485.0, 456.0, 95.0, 22.0 ],
                    "text": "prepend sample"
                }
            },
            {
                "box": {
                    "id": "moR",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 440.0, 490.0, 45.0, 20.0 ],
                    "text": "mode :"
                }
            },
            {
                "box": {
                    "id": "modeR",
                    "items": [ "1 main-bouton", ",", "2 archet", ",", "3 déclenchement" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 485.0, 490.0, 230.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "p1R",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 485.0, 518.0, 29.5, 22.0 ],
                    "text": "+ 1"
                }
            },
            {
                "box": {
                    "id": "pmR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 530.0, 518.0, 86.0, 22.0 ],
                    "text": "prepend mode"
                }
            },
            {
                "box": {
                    "id": "lbR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 860.0, 400.0, 72.0, 22.0 ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "crefR",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 500.0, 555.0, 152.0, 20.0 ],
                    "text": "rotation pour vitesse 1 (°/s)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "frefR",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 735.0, 555.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "drefR",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 800.0, 555.0, 50.0, 22.0 ],
                    "text": "180"
                }
            },
            {
                "box": {
                    "id": "prefR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 855.0, 555.0, 93.0, 22.0 ],
                    "text": "prepend ref"
                }
            },
            {
                "box": {
                    "id": "cdeadR",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 500.0, 583.0, 154.0, 20.0 ],
                    "text": "bruit de rotation ignoré (°/s)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "fdeadR",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 735.0, 583.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "ddeadR",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 800.0, 583.0, 50.0, 22.0 ],
                    "text": "25"
                }
            },
            {
                "box": {
                    "id": "pdeadR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 855.0, 583.0, 100.0, 22.0 ],
                    "text": "prepend dead"
                }
            },
            {
                "box": {
                    "id": "cseuilR",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 500.0, 611.0, 213.0, 20.0 ],
                    "text": "mode 3 : seuil de déclenchement (0-1)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "fseuilR",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 735.0, 611.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "dseuilR",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 800.0, 611.0, 50.0, 22.0 ],
                    "text": "0.3"
                }
            },
            {
                "box": {
                    "id": "pseuilR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 855.0, 611.0, 107.0, 22.0 ],
                    "text": "prepend seuil"
                }
            },
            {
                "box": {
                    "id": "consetR",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 500.0, 639.0, 220.0, 20.0 ],
                    "text": "mode 2 : seuil d'un nouveau geste (0-1)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "fonsetR",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 735.0, 639.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "donsetR",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 800.0, 639.0, 50.0, 22.0 ],
                    "text": "0.05"
                }
            },
            {
                "box": {
                    "id": "ponsetR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 855.0, 639.0, 107.0, 22.0 ],
                    "text": "prepend onset"
                }
            },
            {
                "box": {
                    "id": "clacherR",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 500.0, 667.0, 203.0, 20.0 ],
                    "text": "mode 1 : lâcher, ralentissement (ms)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "flacherR",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 735.0, 667.0, 60.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "dlacherR",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 800.0, 667.0, 50.0, 22.0 ],
                    "text": "1500"
                }
            },
            {
                "box": {
                    "id": "placherR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 855.0, 667.0, 114.0, 22.0 ],
                    "text": "prepend lacher"
                }
            },
            {
                "box": {
                    "id": "crandomR",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 500.0, 695.0, 237.0, 20.0 ],
                    "text": "modes 2-3 : son au hasard à chaque geste"
                }
            },
            {
                "box": {
                    "id": "grandomR",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 735.0, 695.0, 20.0, 20.0 ]
                }
            },
            {
                "box": {
                    "id": "prandomR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 855.0, 695.0, 114.0, 22.0 ],
                    "text": "prepend random"
                }
            },
            {
                "box": {
                    "id": "crelanceR",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 500.0, 723.0, 232.0, 20.0 ],
                    "text": "mode 2 : repartir du début à chaque geste"
                }
            },
            {
                "box": {
                    "id": "grelanceR",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 735.0, 723.0, 20.0, 20.0 ]
                }
            },
            {
                "box": {
                    "id": "prelanceR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 855.0, 723.0, 121.0, 22.0 ],
                    "text": "prepend relance"
                }
            },
            {
                "box": {
                    "id": "cfixeR",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 500.0, 751.0, 170.0, 20.0 ],
                    "text": "mode 1 : toujours lire en avant"
                }
            },
            {
                "box": {
                    "id": "gfixeR",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 735.0, 751.0, 20.0, 20.0 ]
                }
            },
            {
                "box": {
                    "id": "pfixeR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 855.0, 751.0, 100.0, 22.0 ],
                    "text": "prepend fixe"
                }
            },
            {
                "box": {
                    "id": "drelR",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 800.0, 723.0, 30.0, 22.0 ],
                    "text": "1"
                }
            },
            {
                "box": {
                    "id": "cporteR",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 500.0, 779.0, 171.0, 20.0 ],
                    "text": "modes 2-3 : actif si la main est"
                }
            },
            {
                "box": {
                    "id": "porteR",
                    "items": [ "toujours", ",", "fermée", ",", "ouverte" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 735.0, 779.0, 99.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "pporteR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 855.0, 777.0, 83.0, 22.0 ],
                    "text": "prepend porte"
                }
            },
            {
                "box": {
                    "id": "voiceR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "signal", "signal", "" ],
                    "patching_rect": [ 830.0, 839.0, 114.0, 22.0 ],
                    "text": "vimu-voice 0.8"
                }
            },
            {
                "box": {
                    "id": "psetR",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 955.0, 839.0, 93.0, 22.0 ],
                    "text": "prepend set"
                }
            },
            {
                "box": {
                    "id": "infoR",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 955.0, 869.0, 230.0, 22.0 ],
                    "text": "lache"
                }
            },
            {
                "box": {
                    "id": "dmodeR",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 740.0, 460.0, 30.0, 22.0 ],
                    "text": "0"
                }
            },
            {
                "box": {
                    "id": "cg",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 113.5, 983.0, 110.0, 20.0 ],
                    "text": "volume général"
                }
            },
            {
                "box": {
                    "id": "dac",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 1029.0, 45.0, 45.0 ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "umL", 0 ],
                    "order": 1,
                    "source": [ "app", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "umR", 0 ],
                    "order": 0,
                    "source": [ "app", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "umL", 0 ],
                    "order": 1,
                    "source": [ "clr", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "umR", 0 ],
                    "order": 0,
                    "source": [ "clr", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "order": 1,
                    "source": [ "cnt", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "order": 0,
                    "source": [ "cnt", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "fdeadL", 0 ],
                    "source": [ "ddeadL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "fdeadR", 0 ],
                    "source": [ "ddeadR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "flacherL", 0 ],
                    "source": [ "dlacherL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "flacherR", 0 ],
                    "source": [ "dlacherR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "modeL", 0 ],
                    "source": [ "dmodeL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "modeR", 0 ],
                    "source": [ "dmodeR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "fonsetL", 0 ],
                    "source": [ "donsetL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "fonsetR", 0 ],
                    "source": [ "donsetR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "frefL", 0 ],
                    "source": [ "drefL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "frefR", 0 ],
                    "source": [ "drefR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "grelanceL", 0 ],
                    "source": [ "drelL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "grelanceR", 0 ],
                    "source": [ "drelR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "tss", 0 ],
                    "source": [ "drop", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "fseuilL", 0 ],
                    "source": [ "dseuilL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "fseuilR", 0 ],
                    "source": [ "dseuilR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pdeadL", 0 ],
                    "source": [ "fdeadL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pdeadR", 0 ],
                    "source": [ "fdeadR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "placherL", 0 ],
                    "source": [ "flacherL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "placherR", 0 ],
                    "source": [ "flacherR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "app", 0 ],
                    "source": [ "fold", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "cnt", 0 ],
                    "order": 1,
                    "source": [ "fold", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ncount", 0 ],
                    "order": 0,
                    "source": [ "fold", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ponsetL", 0 ],
                    "source": [ "fonsetL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ponsetR", 0 ],
                    "source": [ "fonsetR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "prefL", 0 ],
                    "source": [ "frefL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "prefR", 0 ],
                    "source": [ "frefR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pseuilL", 0 ],
                    "source": [ "fseuilL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pseuilR", 0 ],
                    "source": [ "fseuilR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pfixeL", 0 ],
                    "source": [ "gfixeL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pfixeR", 0 ],
                    "source": [ "gfixeR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "prandomL", 0 ],
                    "source": [ "grandomL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "prandomR", 0 ],
                    "source": [ "grandomR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "prelanceL", 0 ],
                    "source": [ "grelanceL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "prelanceR", 0 ],
                    "source": [ "grelanceR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ddeadL", 0 ],
                    "order": 4,
                    "source": [ "lbL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dlacherL", 0 ],
                    "order": 1,
                    "source": [ "lbL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dmodeL", 0 ],
                    "order": 6,
                    "source": [ "lbL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "donsetL", 0 ],
                    "order": 2,
                    "source": [ "lbL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "drefL", 0 ],
                    "order": 5,
                    "source": [ "lbL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "drelL", 0 ],
                    "order": 0,
                    "source": [ "lbL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dseuilL", 0 ],
                    "order": 3,
                    "source": [ "lbL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ddeadR", 0 ],
                    "order": 4,
                    "source": [ "lbR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dlacherR", 0 ],
                    "order": 1,
                    "source": [ "lbR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dmodeR", 0 ],
                    "order": 6,
                    "source": [ "lbR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "donsetR", 0 ],
                    "order": 2,
                    "source": [ "lbR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "drefR", 0 ],
                    "order": 5,
                    "source": [ "lbR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "drelR", 0 ],
                    "order": 0,
                    "source": [ "lbR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dseuilR", 0 ],
                    "order": 3,
                    "source": [ "lbR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "types", 0 ],
                    "source": [ "lbf", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "p1L", 0 ],
                    "source": [ "modeL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "p1R", 0 ],
                    "source": [ "modeR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-8", 0 ],
                    "order": 1,
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "order": 0,
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 1 ],
                    "order": 0,
                    "source": [ "obj-50", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "order": 1,
                    "source": [ "obj-50", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 1 ],
                    "order": 0,
                    "source": [ "obj-51", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "order": 1,
                    "source": [ "obj-51", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dac", 1 ],
                    "source": [ "obj-8", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dac", 0 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dac", 1 ],
                    "source": [ "obj-9", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "dac", 0 ],
                    "source": [ "obj-9", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pmL", 0 ],
                    "source": [ "p1L", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pmR", 0 ],
                    "source": [ "p1R", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "source": [ "pdeadL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "source": [ "pdeadR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "source": [ "pfixeL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "source": [ "pfixeR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "source": [ "placherL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "source": [ "placherR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "source": [ "pmL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "source": [ "pmR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "source": [ "ponsetL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "source": [ "ponsetR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pporteL", 0 ],
                    "source": [ "porteL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pporteR", 0 ],
                    "source": [ "porteR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "source": [ "pporteL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "source": [ "pporteR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "source": [ "prandomL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "source": [ "prandomR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "source": [ "prefL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "source": [ "prefR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "source": [ "prelanceL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "source": [ "prelanceR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pb", 0 ],
                    "source": [ "prf", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "source": [ "psL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "source": [ "psR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "infoL", 0 ],
                    "source": [ "psetL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "infoR", 0 ],
                    "source": [ "psetR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceL", 0 ],
                    "source": [ "pseuilL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voiceR", 0 ],
                    "source": [ "pseuilR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "route", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "route", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "clr", 0 ],
                    "source": [ "tss", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "fold", 0 ],
                    "source": [ "tss", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "prf", 0 ],
                    "source": [ "tss", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "fold", 0 ],
                    "source": [ "types", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "psL", 0 ],
                    "source": [ "umL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "psR", 0 ],
                    "source": [ "umR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-8", 1 ],
                    "source": [ "voiceL", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-8", 0 ],
                    "source": [ "voiceL", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "psetL", 0 ],
                    "source": [ "voiceL", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 1 ],
                    "source": [ "voiceR", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "voiceR", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "psetR", 0 ],
                    "source": [ "voiceR", 2 ]
                }
            }
        ],
        "parameters": {
            "obj-8": [ "live.gain~", "live.gain~", 0 ],
            "obj-9": [ "live.gain~[1]", "live.gain~", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}