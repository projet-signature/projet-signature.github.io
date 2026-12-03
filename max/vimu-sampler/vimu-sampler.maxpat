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
		"rect": [
			112.0,
			112.0,
			1645.0,
			1094.0
		],
		"boxes": [
			{
				"box": {
					"id": "obj-133",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						888.0,
						285.0,
						169.0,
						22.0
					],
					"text": "append bleutourb0_scrub.wav"
				}
			},
			{
				"box": {
					"id": "obj-132",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						162.75,
						360.0,
						187.0,
						22.0
					],
					"text": "append A-Bleutourb10.wav"
				}
			},
			{
				"box": {
					"id": "obj-126",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						650.0,
						447.0,
						43.0,
						20.0
					],
					"text": "closed"
				}
			},
			{
				"box": {
					"id": "obj-127",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						596.0,
						447.0,
						35.0,
						20.0
					],
					"text": "open"
				}
			},
			{
				"box": {
					"format": 6,
					"id": "obj-128",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						644.0,
						505.0,
						50.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-129",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						644.0,
						475.0,
						54.0,
						22.0
					],
					"text": "zl nth 19"
				}
			},
			{
				"box": {
					"format": 6,
					"id": "obj-130",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						586.0,
						505.0,
						50.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-131",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						586.0,
						475.0,
						54.0,
						22.0
					],
					"text": "zl nth 18"
				}
			},
			{
				"box": {
					"id": "obj-119",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						180.0,
						400.0,
						187.0,
						22.0
					],
					"text": "append A-Bleutourb10.wav"
				}
			},
			{
				"box": {
					"id": "obj-117",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 0,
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
						"rect": [
							59.0,
							119.0,
							1000.0,
							780.0
						],
						"boxes": [
							{
								"box": {
									"id": "obj-3",
									"linecount": 13,
									"maxclass": "comment",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										136.0,
										302.0,
										393.0,
										194.0
									],
									"presentation_linecount": 15,
									"text": "main droite avec append A-Bleutourb10.wav\n\n\nv8: vimu_voice.js 0.4 · 2026-12-02 · mode 1 : courbe en octaves, inertie \nv8:   mode     1 (bouton) \nv8:   sample   0 (sons.1), count 0 \nv8:   ref      180 deg/s   dead 25 deg/s \nv8:   seuil    0.3   onset 0.05   lacher 20 ms \nv8:   courbe   oct   rotmax 360 deg/s   inertie 200 ms \nv8:   vmin     0   vmax 1   arret vitesse   hyst 0.7 \nv8:   random   0   relance 1   fixe 1 \nv8:   porte    2 (ouverte) \nv8:   etat     valid 1   tient 0   actif 0   arme 1   sens -1   en mouvement 0 \n"
								}
							},
							{
								"box": {
									"id": "obj-2",
									"linecount": 11,
									"maxclass": "comment",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										136.0,
										86.0,
										450.0,
										167.0
									],
									"text": "main gauche bien pour blake la manipulation du son append bleutourb0_scrub.wav\n\nv8:   mode     1 (bouton) \nv8:   sample   0 (sons.1), count 0 \nv8:   ref      180 deg/s   dead 25 deg/s \nv8:   seuil    0.3   onset 0.05   lacher 10 ms \nv8:   courbe   oct   rotmax 360 deg/s   inertie 200 ms \nv8:   vmin     0   vmax 2   arret vitesse   hyst 0.7 \nv8:   random   0   relance 1   fixe 1 \nv8:   porte    2 (ouverte) \nv8:   etat     valid 1   tient 0   actif 0   arme 1   sens 1   en mouvement 0 \n"
								}
							}
						],
						"lines": []
					},
					"patching_rect": [
						1471.0,
						540.0,
						59.0,
						22.0
					],
					"text": "p readme"
				}
			},
			{
				"box": {
					"id": "obj-113",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						524.0,
						226.0,
						32.0,
						22.0
					],
					"text": "gate"
				}
			},
			{
				"box": {
					"id": "obj-114",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						559.0,
						179.0,
						43.0,
						43.0
					]
				}
			},
			{
				"box": {
					"id": "obj-115",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						559.0,
						145.0,
						54.0,
						22.0
					],
					"text": "zl nth 22"
				}
			},
			{
				"box": {
					"id": "obj-116",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						542.0,
						104.0,
						29.5,
						22.0
					],
					"text": "t l l"
				}
			},
			{
				"box": {
					"id": "obj-112",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						726.0,
						360.0,
						32.0,
						22.0
					],
					"text": "gate"
				}
			},
			{
				"box": {
					"id": "obj-111",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						761.0,
						327.0,
						24.0,
						24.0
					]
				}
			},
			{
				"box": {
					"id": "obj-109",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						761.0,
						279.0,
						54.0,
						22.0
					],
					"text": "zl nth 22"
				}
			},
			{
				"box": {
					"id": "obj-108",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						744.0,
						238.0,
						29.5,
						22.0
					],
					"text": "t l l"
				}
			},
			{
				"box": {
					"id": "obj-106",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						845.0,
						492.0,
						43.0,
						20.0
					],
					"presentation_linecount": 2,
					"text": "closed"
				}
			},
			{
				"box": {
					"id": "obj-105",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						791.0,
						492.0,
						35.0,
						20.0
					],
					"text": "open"
				}
			},
			{
				"box": {
					"format": 6,
					"id": "obj-100",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						839.0,
						550.0,
						50.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-101",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						839.0,
						520.0,
						54.0,
						22.0
					],
					"text": "zl nth 19"
				}
			},
			{
				"box": {
					"format": 6,
					"id": "obj-99",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						781.0,
						550.0,
						50.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-95",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						781.0,
						520.0,
						54.0,
						22.0
					],
					"text": "zl nth 18"
				}
			},
			{
				"box": {
					"id": "obj-93",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1546.0,
						885.0,
						41.0,
						22.0
					],
					"text": "hyst 1"
				}
			},
			{
				"box": {
					"id": "obj-94",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1550.0,
						916.0,
						51.0,
						22.0
					],
					"text": "hyst 0.7"
				}
			},
			{
				"box": {
					"id": "obj-91",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						755.5,
						999.0,
						50.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-92",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						735.5,
						1030.0,
						58.0,
						22.0
					],
					"text": "inertie $1"
				}
			},
			{
				"box": {
					"id": "obj-90",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1102.0,
						1006.0,
						50.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-88",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1082.0,
						1037.0,
						58.0,
						22.0
					],
					"text": "inertie $1"
				}
			},
			{
				"box": {
					"id": "obj-86",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						656.0,
						974.0,
						69.0,
						22.0
					],
					"text": "rotmax 360"
				}
			},
			{
				"box": {
					"id": "obj-85",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						955.0,
						928.0,
						69.0,
						22.0
					],
					"text": "rotmax 360"
				}
			},
			{
				"box": {
					"id": "obj-83",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						445.5,
						956.0,
						65.0,
						22.0
					],
					"text": "courbe oct"
				}
			},
			{
				"box": {
					"id": "obj-84",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						371.5,
						956.0,
						61.0,
						22.0
					],
					"text": "courbe lin"
				}
			},
			{
				"box": {
					"id": "obj-82",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1550.0,
						963.0,
						65.0,
						22.0
					],
					"presentation_linecount": 2,
					"text": "courbe oct"
				}
			},
			{
				"box": {
					"id": "obj-81",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1476.0,
						963.0,
						61.0,
						22.0
					],
					"text": "courbe lin"
				}
			},
			{
				"box": {
					"id": "obj-79",
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1481.0,
						915.0,
						24.0,
						24.0
					]
				}
			},
			{
				"box": {
					"id": "obj-77",
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						519.0,
						750.0,
						24.0,
						24.0
					]
				}
			},
			{
				"box": {
					"id": "obj-75",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						610.5,
						783.0,
						29.5,
						22.0
					],
					"text": "1"
				}
			},
			{
				"box": {
					"id": "obj-73",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						744.0,
						897.0,
						41.0,
						22.0
					],
					"text": "hyst 1"
				}
			},
			{
				"box": {
					"id": "obj-74",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						748.0,
						928.0,
						51.0,
						22.0
					],
					"text": "hyst 0.7"
				}
			},
			{
				"box": {
					"id": "obj-71",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						660.0,
						924.0,
						74.0,
						22.0
					],
					"text": "arret vitesse"
				}
			},
			{
				"box": {
					"id": "obj-72",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						653.0,
						898.0,
						75.0,
						22.0
					],
					"text": "arret volume"
				}
			},
			{
				"box": {
					"id": "obj-70",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1117.25,
						898.0,
						29.5,
						22.0
					],
					"text": "2"
				}
			},
			{
				"box": {
					"id": "obj-69",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1397.0,
						913.0,
						29.5,
						22.0
					],
					"text": "0.5"
				}
			},
			{
				"box": {
					"id": "obj-67",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1383.0,
						952.0,
						41.0,
						22.0
					],
					"text": "hyst 1"
				}
			},
			{
				"box": {
					"id": "obj-65",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1380.0,
						1001.0,
						51.0,
						22.0
					],
					"text": "hyst 0.7"
				}
			},
			{
				"box": {
					"id": "obj-63",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						946.0,
						987.0,
						74.0,
						22.0
					],
					"text": "arret vitesse"
				}
			},
			{
				"box": {
					"id": "obj-61",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						996.0,
						963.0,
						75.0,
						22.0
					],
					"text": "arret volume"
				}
			},
			{
				"box": {
					"id": "obj-59",
					"linecount": 4,
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1163.0,
						299.0,
						52.0,
						62.0
					],
					"presentation_linecount": 4,
					"text": "append guitare-prepar.wav"
				}
			},
			{
				"box": {
					"id": "obj-58",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						969.5,
						318.0,
						169.0,
						22.0
					],
					"text": "append bleutourb0_scrub.wav"
				}
			},
			{
				"box": {
					"id": "obj-56",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1075.0,
						376.0,
						114.0,
						22.0
					],
					"text": "sample 12"
				}
			},
			{
				"box": {
					"id": "obj-54",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1129.0,
						922.0,
						29.5,
						22.0
					],
					"text": "1"
				}
			},
			{
				"box": {
					"id": "obj-52",
					"items": [],
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						1287.0,
						360.0,
						230.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-49",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1287.0,
						328.0,
						96.0,
						22.0
					],
					"text": "prepend append"
				}
			},
			{
				"box": {
					"id": "obj-48",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"int"
					],
					"patching_rect": [
						1292.0,
						285.0,
						39.0,
						22.0
					],
					"text": "folder"
				}
			},
			{
				"box": {
					"id": "obj-44",
					"maxclass": "dropfile",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1208.0,
						32.0,
						300.0,
						60.0
					]
				}
			},
			{
				"box": {
					"id": "obj-45",
					"linecount": 2,
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1298.0,
						52.0,
						124.0,
						33.0
					],
					"presentation_linecount": 2,
					"text": "déposer un dossier ici"
				}
			},
			{
				"box": {
					"id": "obj-46",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"bang"
					],
					"patching_rect": [
						1208.0,
						107.0,
						219.0,
						22.0
					],
					"text": "t s s b"
				}
			},
			{
				"box": {
					"id": "obj-47",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						1528.0,
						107.0,
						58.0,
						22.0
					],
					"text": "loadbang"
				}
			},
			{
				"box": {
					"id": "obj-43",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1442.0,
						285.0,
						55.0,
						22.0
					],
					"text": "print ddd"
				}
			},
			{
				"box": {
					"id": "obj-42",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1423.0,
						174.0,
						80.0,
						22.0
					],
					"text": "prepend read"
				}
			},
			{
				"box": {
					"id": "obj-41",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1423.0,
						204.0,
						104.0,
						22.0
					],
					"saved_object_attributes": {
						"filename": "sons_recursif.js",
						"parameter_enable": 0
					},
					"text": "js sons_recursif.js"
				}
			},
			{
				"box": {
					"id": "obj-40",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1268.5,
						793.0,
						74.0,
						22.0
					],
					"text": "r right_voice"
				}
			},
			{
				"box": {
					"id": "obj-39",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1156.0,
						989.0,
						76.0,
						22.0
					],
					"text": "s right_voice"
				}
			},
			{
				"box": {
					"format": 6,
					"id": "obj-35",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1229.5,
						914.0,
						50.0,
						22.0
					]
				}
			},
			{
				"box": {
					"format": 6,
					"id": "obj-36",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1301.5,
						898.0,
						50.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-37",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1276.5,
						946.0,
						51.0,
						22.0
					],
					"text": "vmin $1"
				}
			},
			{
				"box": {
					"id": "obj-38",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1208.5,
						946.0,
						54.0,
						22.0
					],
					"text": "vmax $1"
				}
			},
			{
				"box": {
					"id": "obj-34",
					"maxclass": "multislider",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						543.5,
						594.0,
						85.0,
						100.0
					],
					"setminmax": [
						0.0,
						60.0
					],
					"setstyle": 5
				}
			},
			{
				"box": {
					"format": 6,
					"id": "obj-33",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						489.5,
						601.0,
						50.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-29",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						543.5,
						561.0,
						54.0,
						22.0
					],
					"text": "zl nth 14"
				}
			},
			{
				"box": {
					"id": "obj-28",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						519.0,
						716.0,
						67.0,
						22.0
					],
					"text": "r left_voice"
				}
			},
			{
				"box": {
					"id": "obj-27",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						544.0,
						967.0,
						69.0,
						22.0
					],
					"text": "s left_voice"
				}
			},
			{
				"box": {
					"format": 6,
					"id": "obj-26",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						472.0,
						799.0,
						50.0,
						22.0
					]
				}
			},
			{
				"box": {
					"format": 6,
					"id": "obj-25",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						544.0,
						783.0,
						50.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-23",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						519.0,
						831.0,
						51.0,
						22.0
					],
					"text": "vmin $1"
				}
			},
			{
				"box": {
					"id": "obj-22",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						451.0,
						831.0,
						54.0,
						22.0
					],
					"presentation_linecount": 2,
					"text": "vmax $1"
				}
			},
			{
				"box": {
					"id": "obj-20",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						685.0,
						809.0,
						39.0,
						22.0
					],
					"text": "dump"
				}
			},
			{
				"box": {
					"id": "obj-19",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						380.0,
						831.0,
						39.0,
						22.0
					],
					"text": "dump"
				}
			},
			{
				"box": {
					"id": "obj-18",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						730.0,
						809.0,
						47.0,
						22.0
					],
					"text": "version"
				}
			},
			{
				"box": {
					"id": "obj-17",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320.0,
						831.0,
						47.0,
						22.0
					],
					"text": "version"
				}
			},
			{
				"box": {
					"id": "obj-13",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						75.0,
						1050.5,
						71.0,
						20.0
					],
					"text": "miroir video"
				}
			},
			{
				"box": {
					"id": "obj-11",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						819.0,
						115.0,
						24.0,
						24.0
					]
				}
			},
			{
				"box": {
					"id": "obj-12",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						819.0,
						147.0,
						52.0,
						22.0
					],
					"text": "gate 1 0"
				}
			},
			{
				"box": {
					"id": "obj-5",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1074.0,
						115.0,
						24.0,
						24.0
					]
				}
			},
			{
				"box": {
					"id": "obj-1",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1074.0,
						147.0,
						52.0,
						22.0
					],
					"text": "gate 1 0"
				}
			},
			{
				"box": {
					"id": "obj-10",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						169.0,
						934.0,
						81.0,
						22.0
					],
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
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"parameter_enable": 1,
					"patching_rect": [
						829.5,
						879.0,
						67.0,
						132.0
					],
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
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"parameter_enable": 1,
					"patching_rect": [
						19.5,
						869.0,
						67.0,
						132.0
					],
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
					"outlettype": [
						""
					],
					"patching_rect": [
						641.0,
						204.0,
						29.0,
						22.0
					],
					"text": "thru"
				}
			},
			{
				"box": {
					"id": "obj-6",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						348.0,
						29.0,
						22.0
					],
					"text": "thru"
				}
			},
			{
				"box": {
					"id": "obj-3",
					"linecount": 5,
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						817.0,
						184.0,
						245.0,
						76.0
					],
					"text": "0.374145 0.569545 0.206458 0.001735 -0.021991 0.116902 -0.278591 -0.70448 7.349144 11.903518 6.83045 14.689251 0.118966 7.388087 20.102808 0.170825 0.488555 0.722661 0. 0. 1.047862 1."
				}
			},
			{
				"box": {
					"id": "obj-2",
					"linecount": 5,
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1074.0,
						184.0,
						275.0,
						76.0
					],
					"text": "-0.372084 0.505709 0.415665 0.227389 0.069292 -0.171954 1.329637 -0.296103 -0.402541 10.951488 147.392624 -130.476212 0.293386 1.42044 197.151108 0.771829 0.445878 0.593091 0. 0. 2.183025 1."
				}
			},
			{
				"box": {
					"id": "obj-51",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						853.0,
						62.0,
						83.0,
						22.0
					],
					"text": "r vimu_l_palm"
				}
			},
			{
				"box": {
					"id": "obj-50",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1073.0,
						62.0,
						85.0,
						22.0
					],
					"text": "r vimu_r_palm"
				}
			},
			{
				"box": {
					"id": "t",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						10.0,
						620.0,
						20.0
					],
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
					"patching_rect": [
						20.0,
						32.0,
						714.0,
						33.0
					],
					"text": "1) glisser un dossier de sons (wav, aif) dans le cadre   2) brancher votre [udpreceive] sur le route   3) choisir le mode de chaque main"
				}
			},
			{
				"box": {
					"id": "drop",
					"maxclass": "dropfile",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20.0,
						70.0,
						300.0,
						60.0
					]
				}
			},
			{
				"box": {
					"id": "dc",
					"linecount": 2,
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						110.0,
						90.0,
						124.0,
						33.0
					],
					"text": "déposer un dossier ici"
				}
			},
			{
				"box": {
					"id": "tss",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"bang"
					],
					"patching_rect": [
						20.0,
						145.0,
						219.0,
						22.0
					],
					"text": "t s s b"
				}
			},
			{
				"box": {
					"id": "prf",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						120.0,
						174.0,
						110.0,
						22.0
					],
					"text": "prepend readfolder"
				}
			},
			{
				"box": {
					"id": "pb",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"patching_rect": [
						120.0,
						238.0,
						97.0,
						22.0
					],
					"text": "polybuffer~ sons"
				}
			},
			{
				"box": {
					"id": "fold",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"int"
					],
					"patching_rect": [
						20.0,
						249.0,
						39.0,
						22.0
					],
					"text": "folder"
				}
			},
			{
				"box": {
					"id": "lbf",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						340.0,
						145.0,
						58.0,
						22.0
					],
					"text": "loadbang"
				}
			},
			{
				"box": {
					"id": "types",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						340.0,
						180.0,
						103.0,
						22.0
					],
					"text": "types WAVE AIFF"
				}
			},
			{
				"box": {
					"id": "clr",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						275.0,
						180.0,
						51.0,
						22.0
					],
					"text": "clear"
				}
			},
			{
				"box": {
					"id": "app",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						449.0,
						319.0,
						96.0,
						22.0
					],
					"text": "prepend append"
				}
			},
			{
				"box": {
					"id": "cnt",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						555.0,
						386.0,
						85.0,
						22.0
					],
					"text": "prepend count"
				}
			},
			{
				"box": {
					"id": "cr",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						340.0,
						250.0,
						87.0,
						20.0
					],
					"text": "sons chargés :"
				}
			},
			{
				"box": {
					"id": "ncount",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						440.0,
						250.0,
						50.0,
						22.0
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
						20.0,
						320.0,
						355.0,
						20.0
					],
					"text": "brancher ici votre [udpreceive] (ou la sortie OSC de votre patch) :"
				}
			},
			{
				"box": {
					"id": "route",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						664.0,
						62.0,
						179.0,
						22.0
					],
					"text": "route /vimu/l_palm /vimu/r_palm"
				}
			},
			{
				"box": {
					"id": "hL",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						400.0,
						77.0,
						20.0
					],
					"text": "main gauche"
				}
			},
			{
				"box": {
					"id": "msL",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						428.0,
						35.0,
						20.0
					],
					"text": "son :"
				}
			},
			{
				"box": {
					"id": "umL",
					"items": [
						"clear",
						",",
						"append",
						"A-Bleutourb1.wav",
						",",
						"append",
						"A-Bleutourb10.wav",
						",",
						"append",
						"A-Bleutourb11.wav",
						",",
						"append",
						"A-Bleutourb2.wav",
						",",
						"append",
						"A-Bleutourb3.wav",
						",",
						"append",
						"A-Bleutourb4.wav",
						",",
						"append",
						"A-Bleutourb5.wav",
						",",
						"append",
						"A-Bleutourb6.wav",
						",",
						"append",
						"A-Bleutourb7.wav",
						",",
						"append",
						"A-Bleutourb8.wav",
						",",
						"append",
						"A-Bleutourb9.wav",
						",",
						"append",
						"bleutourb0_scrub.wav",
						",",
						"append",
						"bleutourb10.wav",
						",",
						"append",
						"bleutourb10_2.wav",
						",",
						"append",
						"bleutourb10_3.wav",
						",",
						"append",
						"bleutourb11.aif",
						",",
						"append",
						"bleutourb11.wav",
						",",
						"append",
						"bleutourb11_2.wav",
						",",
						"append",
						"bleutourb11_3.wav",
						",",
						"append",
						"bleutourb12.wav",
						",",
						"append",
						"bleutourb1Accomp.wav",
						",",
						"append",
						"bleutourb2.wav",
						",",
						"append",
						"bleutourb3.wav",
						",",
						"append",
						"bleutourb4.wav",
						",",
						"append",
						"bleutourb5.wav",
						",",
						"append",
						"bleutourb5_2.wav",
						",",
						"append",
						"bleutourb6.wav",
						",",
						"append",
						"bleutourb6_2.wav",
						",",
						"append",
						"bleutourb6_3.wav",
						",",
						"append",
						"bleutourb7.wav",
						",",
						"append",
						"bleutourb7_.wav",
						",",
						"append",
						"bleutourb7_2.wav",
						",",
						"append",
						"bleutourb7_3.wav",
						",",
						"append",
						"bleutourb8.wav",
						",",
						"append",
						"bleutourb8_2.wav",
						",",
						"append",
						"bleutourb8_3.wav",
						",",
						"append",
						"bleutourb9.wav",
						",",
						"append",
						"bleutourb9_2.wav",
						",",
						"append",
						"bleutourb9_3.wav",
						",",
						"append",
						"choeur-phantome.aif",
						",",
						"append",
						"guitare-prepar.wav",
						",",
						"append",
						"omboudha.aif"
					],
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						65.0,
						428.0,
						230.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "psL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						65.0,
						456.0,
						95.0,
						22.0
					],
					"text": "prepend sample"
				}
			},
			{
				"box": {
					"id": "moL",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						490.0,
						45.0,
						20.0
					],
					"text": "mode :"
				}
			},
			{
				"box": {
					"id": "modeL",
					"items": [
						"1 main-bouton",
						",",
						"2 archet",
						",",
						"3 déclenchement"
					],
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						65.0,
						490.0,
						230.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "p1L",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						65.0,
						518.0,
						29.5,
						22.0
					],
					"text": "+ 1"
				}
			},
			{
				"box": {
					"id": "pmL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110.0,
						518.0,
						86.0,
						22.0
					],
					"text": "prepend mode"
				}
			},
			{
				"box": {
					"id": "lbL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						380.0,
						400.0,
						58.0,
						22.0
					],
					"text": "loadbang"
				}
			},
			{
				"box": {
					"id": "crefL",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						555.0,
						152.0,
						20.0
					],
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
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						255.0,
						555.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "drefL",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320.0,
						555.0,
						29.5,
						22.0
					],
					"text": "180"
				}
			},
			{
				"box": {
					"id": "prefL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						375.0,
						555.0,
						70.0,
						22.0
					],
					"text": "prepend ref"
				}
			},
			{
				"box": {
					"id": "cdeadL",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						583.0,
						154.0,
						20.0
					],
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
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						255.0,
						583.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "ddeadL",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320.0,
						583.0,
						29.5,
						22.0
					],
					"text": "25"
				}
			},
			{
				"box": {
					"id": "pdeadL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						375.0,
						583.0,
						83.0,
						22.0
					],
					"text": "prepend dead"
				}
			},
			{
				"box": {
					"id": "cseuilL",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						611.0,
						213.0,
						20.0
					],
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
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						255.0,
						611.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "dseuilL",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320.0,
						611.0,
						29.5,
						22.0
					],
					"text": "0.3"
				}
			},
			{
				"box": {
					"id": "pseuilL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						375.0,
						611.0,
						81.0,
						22.0
					],
					"text": "prepend seuil"
				}
			},
			{
				"box": {
					"id": "consetL",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						639.0,
						220.0,
						20.0
					],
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
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						255.0,
						639.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "donsetL",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320.0,
						639.0,
						32.0,
						22.0
					],
					"text": "0.05"
				}
			},
			{
				"box": {
					"id": "ponsetL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						375.0,
						639.0,
						85.0,
						22.0
					],
					"text": "prepend onset"
				}
			},
			{
				"box": {
					"id": "clacherL",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						667.0,
						203.0,
						20.0
					],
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
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						255.0,
						667.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "dlacherL",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320.0,
						667.0,
						35.0,
						22.0
					],
					"text": "1500"
				}
			},
			{
				"box": {
					"id": "placherL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						375.0,
						667.0,
						89.0,
						22.0
					],
					"text": "prepend lacher"
				}
			},
			{
				"box": {
					"id": "crandomL",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						695.0,
						237.0,
						20.0
					],
					"text": "modes 2-3 : son au hasard à chaque geste"
				}
			},
			{
				"box": {
					"id": "grandomL",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						255.0,
						695.0,
						24.0,
						24.0
					]
				}
			},
			{
				"box": {
					"id": "prandomL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						375.0,
						695.0,
						97.0,
						22.0
					],
					"text": "prepend random"
				}
			},
			{
				"box": {
					"id": "crelanceL",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						723.0,
						232.0,
						20.0
					],
					"text": "mode 2 : repartir du début à chaque geste"
				}
			},
			{
				"box": {
					"id": "grelanceL",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						255.0,
						723.0,
						24.0,
						24.0
					]
				}
			},
			{
				"box": {
					"id": "prelanceL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						375.0,
						723.0,
						95.0,
						22.0
					],
					"text": "prepend relance"
				}
			},
			{
				"box": {
					"id": "cfixeL",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						751.0,
						170.0,
						20.0
					],
					"text": "mode 1 : toujours lire en avant"
				}
			},
			{
				"box": {
					"id": "gfixeL",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						255.0,
						751.0,
						24.0,
						24.0
					]
				}
			},
			{
				"box": {
					"id": "pfixeL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						375.0,
						751.0,
						75.0,
						22.0
					],
					"text": "prepend fixe"
				}
			},
			{
				"box": {
					"id": "drelL",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320.0,
						723.0,
						29.5,
						22.0
					],
					"text": "1"
				}
			},
			{
				"box": {
					"id": "cporteL",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						779.0,
						171.0,
						20.0
					],
					"text": "modes 2-3 : actif si la main est"
				}
			},
			{
				"box": {
					"id": "porteL",
					"items": [
						"toujours",
						",",
						"fermée",
						",",
						"ouverte"
					],
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						255.0,
						779.0,
						99.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "pporteL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						375.0,
						777.0,
						83.0,
						22.0
					],
					"text": "prepend porte"
				}
			},
			{
				"box": {
					"id": "voiceL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"signal",
						"signal",
						""
					],
					"patching_rect": [
						20.0,
						839.0,
						114.0,
						22.0
					],
					"text": "vimu-voice 0.2"
				}
			},
			{
				"box": {
					"id": "psetL",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						140.0,
						839.0,
						93.0,
						22.0
					],
					"text": "prepend set"
				}
			},
			{
				"box": {
					"id": "infoL",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						140.0,
						869.0,
						496.0,
						22.0
					],
					"text": "lache"
				}
			},
			{
				"box": {
					"id": "dmodeL",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320.25,
						456.0,
						29.5,
						22.0
					],
					"text": "0"
				}
			},
			{
				"box": {
					"id": "hR",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						440.0,
						400.0,
						68.0,
						20.0
					],
					"text": "main droite"
				}
			},
			{
				"box": {
					"id": "msR",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						440.0,
						428.0,
						35.0,
						20.0
					],
					"text": "son :"
				}
			},
			{
				"box": {
					"id": "umR",
					"items": [
						"clear",
						",",
						"append",
						"A-Bleutourb1.wav",
						",",
						"append",
						"A-Bleutourb10.wav",
						",",
						"append",
						"A-Bleutourb11.wav",
						",",
						"append",
						"A-Bleutourb2.wav",
						",",
						"append",
						"A-Bleutourb3.wav",
						",",
						"append",
						"A-Bleutourb4.wav",
						",",
						"append",
						"A-Bleutourb5.wav",
						",",
						"append",
						"A-Bleutourb6.wav",
						",",
						"append",
						"A-Bleutourb7.wav",
						",",
						"append",
						"A-Bleutourb8.wav",
						",",
						"append",
						"A-Bleutourb9.wav",
						",",
						"append",
						"bleutourb0_scrub.wav",
						",",
						"append",
						"bleutourb10.wav",
						",",
						"append",
						"bleutourb10_2.wav",
						",",
						"append",
						"bleutourb10_3.wav",
						",",
						"append",
						"bleutourb11.aif",
						",",
						"append",
						"bleutourb11.wav",
						",",
						"append",
						"bleutourb11_2.wav",
						",",
						"append",
						"bleutourb11_3.wav",
						",",
						"append",
						"bleutourb12.wav",
						",",
						"append",
						"bleutourb1Accomp.wav",
						",",
						"append",
						"bleutourb2.wav",
						",",
						"append",
						"bleutourb3.wav",
						",",
						"append",
						"bleutourb4.wav",
						",",
						"append",
						"bleutourb5.wav",
						",",
						"append",
						"bleutourb5_2.wav",
						",",
						"append",
						"bleutourb6.wav",
						",",
						"append",
						"bleutourb6_2.wav",
						",",
						"append",
						"bleutourb6_3.wav",
						",",
						"append",
						"bleutourb7.wav",
						",",
						"append",
						"bleutourb7_.wav",
						",",
						"append",
						"bleutourb7_2.wav",
						",",
						"append",
						"bleutourb7_3.wav",
						",",
						"append",
						"bleutourb8.wav",
						",",
						"append",
						"bleutourb8_2.wav",
						",",
						"append",
						"bleutourb8_3.wav",
						",",
						"append",
						"bleutourb9.wav",
						",",
						"append",
						"bleutourb9_2.wav",
						",",
						"append",
						"bleutourb9_3.wav",
						",",
						"append",
						"choeur-phantome.aif",
						",",
						"append",
						"guitare-prepar.wav",
						",",
						"append",
						"omboudha.aif"
					],
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						832.0,
						348.0,
						230.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "psR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						832.0,
						376.0,
						95.0,
						22.0
					],
					"text": "prepend sample"
				}
			},
			{
				"box": {
					"id": "moR",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						440.0,
						490.0,
						45.0,
						20.0
					],
					"text": "mode :"
				}
			},
			{
				"box": {
					"id": "modeR",
					"items": [
						"1 main-bouton",
						",",
						"2 archet",
						",",
						"3 déclenchement"
					],
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						832.0,
						410.0,
						230.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "p1R",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						832.0,
						438.0,
						29.5,
						22.0
					],
					"text": "+ 1"
				}
			},
			{
				"box": {
					"id": "pmR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						877.0,
						438.0,
						86.0,
						22.0
					],
					"text": "prepend mode"
				}
			},
			{
				"box": {
					"id": "lbR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						1273.0,
						419.0,
						58.0,
						22.0
					],
					"text": "loadbang"
				}
			},
			{
				"box": {
					"id": "crefR",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						969.0,
						495.0,
						152.0,
						20.0
					],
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
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1208.0,
						494.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "drefR",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1273.0,
						494.0,
						29.5,
						22.0
					],
					"text": "180"
				}
			},
			{
				"box": {
					"id": "prefR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1328.0,
						494.0,
						70.0,
						22.0
					],
					"text": "prepend ref"
				}
			},
			{
				"box": {
					"id": "cdeadR",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						969.0,
						523.0,
						154.0,
						20.0
					],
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
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1208.0,
						522.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "ddeadR",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1273.0,
						522.0,
						29.5,
						22.0
					],
					"text": "25"
				}
			},
			{
				"box": {
					"id": "pdeadR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1328.0,
						522.0,
						83.0,
						22.0
					],
					"text": "prepend dead"
				}
			},
			{
				"box": {
					"id": "cseuilR",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						969.0,
						551.0,
						213.0,
						20.0
					],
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
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1208.0,
						550.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "dseuilR",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1273.0,
						550.0,
						29.5,
						22.0
					],
					"text": "0.3"
				}
			},
			{
				"box": {
					"id": "pseuilR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1328.0,
						550.0,
						81.0,
						22.0
					],
					"text": "prepend seuil"
				}
			},
			{
				"box": {
					"id": "consetR",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						969.0,
						579.0,
						220.0,
						20.0
					],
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
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1208.0,
						578.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "donsetR",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1273.0,
						578.0,
						32.0,
						22.0
					],
					"text": "0.05"
				}
			},
			{
				"box": {
					"id": "ponsetR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1328.0,
						578.0,
						85.0,
						22.0
					],
					"text": "prepend onset"
				}
			},
			{
				"box": {
					"id": "clacherR",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						969.0,
						607.0,
						203.0,
						20.0
					],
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
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1208.0,
						606.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "dlacherR",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1273.0,
						606.0,
						35.0,
						22.0
					],
					"text": "1500"
				}
			},
			{
				"box": {
					"id": "placherR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1328.0,
						606.0,
						89.0,
						22.0
					],
					"text": "prepend lacher"
				}
			},
			{
				"box": {
					"id": "crandomR",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						973.0,
						634.0,
						237.0,
						20.0
					],
					"text": "modes 2-3 : son au hasard à chaque geste"
				}
			},
			{
				"box": {
					"id": "grandomR",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1208.0,
						634.0,
						24.0,
						24.0
					]
				}
			},
			{
				"box": {
					"id": "prandomR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1328.0,
						634.0,
						97.0,
						22.0
					],
					"text": "prepend random"
				}
			},
			{
				"box": {
					"id": "crelanceR",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						969.0,
						663.0,
						232.0,
						20.0
					],
					"text": "mode 2 : repartir du début à chaque geste"
				}
			},
			{
				"box": {
					"id": "grelanceR",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1208.0,
						662.0,
						24.0,
						24.0
					]
				}
			},
			{
				"box": {
					"id": "prelanceR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1328.0,
						662.0,
						95.0,
						22.0
					],
					"text": "prepend relance"
				}
			},
			{
				"box": {
					"id": "cfixeR",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						969.0,
						691.0,
						170.0,
						20.0
					],
					"text": "mode 1 : toujours lire en avant"
				}
			},
			{
				"box": {
					"id": "gfixeR",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1208.0,
						690.0,
						24.0,
						24.0
					]
				}
			},
			{
				"box": {
					"id": "pfixeR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1328.0,
						690.0,
						75.0,
						22.0
					],
					"text": "prepend fixe"
				}
			},
			{
				"box": {
					"id": "drelR",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1273.0,
						662.0,
						29.5,
						22.0
					],
					"text": "1"
				}
			},
			{
				"box": {
					"id": "cporteR",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						969.0,
						719.0,
						171.0,
						20.0
					],
					"text": "modes 2-3 : actif si la main est"
				}
			},
			{
				"box": {
					"id": "porteR",
					"items": [
						"toujours",
						",",
						"fermée",
						",",
						"ouverte"
					],
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						1208.0,
						718.0,
						99.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "pporteR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1328.0,
						716.0,
						83.0,
						22.0
					],
					"text": "prepend porte"
				}
			},
			{
				"box": {
					"id": "voiceR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"signal",
						"signal",
						""
					],
					"patching_rect": [
						830.0,
						839.0,
						114.0,
						22.0
					],
					"text": "vimu-voice 0.8"
				}
			},
			{
				"box": {
					"id": "psetR",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						955.0,
						839.0,
						93.0,
						22.0
					],
					"text": "prepend set"
				}
			},
			{
				"box": {
					"id": "infoR",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						955.0,
						869.0,
						566.0,
						22.0
					],
					"text": "lache"
				}
			},
			{
				"box": {
					"id": "dmodeR",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1223.0,
						452.0,
						29.5,
						22.0
					],
					"text": "0"
				}
			},
			{
				"box": {
					"id": "cg",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						113.5,
						983.0,
						110.0,
						20.0
					],
					"text": "volume général"
				}
			},
			{
				"box": {
					"id": "dac",
					"maxclass": "ezdac~",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [
						5.5,
						1038.0,
						45.0,
						45.0
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"color": [
						1.0,
						0.1491314173,
						0.0,
						0.2
					],
					"destination": [
						"umL",
						0
					],
					"order": 1,
					"source": [
						"app",
						0
					]
				}
			},
			{
				"patchline": {
					"color": [
						1.0,
						0.1491314173,
						0.0,
						0.2
					],
					"destination": [
						"umR",
						0
					],
					"order": 0,
					"source": [
						"app",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"umL",
						0
					],
					"order": 1,
					"source": [
						"clr",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"umR",
						0
					],
					"order": 0,
					"source": [
						"clr",
						0
					]
				}
			},
			{
				"patchline": {
					"color": [
						1.0,
						0.1491314173,
						0.0,
						0.2
					],
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"order": 1,
					"source": [
						"cnt",
						0
					]
				}
			},
			{
				"patchline": {
					"color": [
						1.0,
						0.1491314173,
						0.0,
						0.2
					],
					"destination": [
						"voiceR",
						0
					],
					"hidden": 1,
					"order": 0,
					"source": [
						"cnt",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"fdeadL",
						0
					],
					"source": [
						"ddeadL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"fdeadR",
						0
					],
					"source": [
						"ddeadR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"flacherL",
						0
					],
					"source": [
						"dlacherL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"flacherR",
						0
					],
					"source": [
						"dlacherR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"modeL",
						0
					],
					"source": [
						"dmodeL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"modeR",
						0
					],
					"source": [
						"dmodeR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"fonsetL",
						0
					],
					"source": [
						"donsetL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"fonsetR",
						0
					],
					"source": [
						"donsetR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"frefL",
						0
					],
					"source": [
						"drefL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"frefR",
						0
					],
					"source": [
						"drefR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"grelanceL",
						0
					],
					"source": [
						"drelL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"grelanceR",
						0
					],
					"source": [
						"drelR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"tss",
						0
					],
					"source": [
						"drop",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"fseuilL",
						0
					],
					"source": [
						"dseuilL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"fseuilR",
						0
					],
					"source": [
						"dseuilR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"pdeadL",
						0
					],
					"source": [
						"fdeadL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"pdeadR",
						0
					],
					"source": [
						"fdeadR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"placherL",
						0
					],
					"source": [
						"flacherL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"placherR",
						0
					],
					"source": [
						"flacherR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"app",
						0
					],
					"source": [
						"fold",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"cnt",
						0
					],
					"order": 0,
					"source": [
						"fold",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"ncount",
						0
					],
					"order": 1,
					"source": [
						"fold",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"ponsetL",
						0
					],
					"source": [
						"fonsetL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"ponsetR",
						0
					],
					"source": [
						"fonsetR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"prefL",
						0
					],
					"source": [
						"frefL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"prefR",
						0
					],
					"source": [
						"frefR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"pseuilL",
						0
					],
					"source": [
						"fseuilL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"pseuilR",
						0
					],
					"source": [
						"fseuilR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"pfixeL",
						0
					],
					"source": [
						"gfixeL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"pfixeR",
						0
					],
					"source": [
						"gfixeR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"prandomL",
						0
					],
					"source": [
						"grandomL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"prandomR",
						0
					],
					"source": [
						"grandomR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"prelanceL",
						0
					],
					"source": [
						"grelanceL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"prelanceR",
						0
					],
					"source": [
						"grelanceR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"ddeadL",
						0
					],
					"hidden": 1,
					"order": 4,
					"source": [
						"lbL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"dlacherL",
						0
					],
					"hidden": 1,
					"order": 1,
					"source": [
						"lbL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"dmodeL",
						0
					],
					"order": 6,
					"source": [
						"lbL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"donsetL",
						0
					],
					"hidden": 1,
					"order": 2,
					"source": [
						"lbL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"drefL",
						0
					],
					"hidden": 1,
					"order": 5,
					"source": [
						"lbL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"drelL",
						0
					],
					"hidden": 1,
					"order": 0,
					"source": [
						"lbL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"dseuilL",
						0
					],
					"hidden": 1,
					"order": 3,
					"source": [
						"lbL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"ddeadR",
						0
					],
					"order": 4,
					"source": [
						"lbR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"dlacherR",
						0
					],
					"order": 1,
					"source": [
						"lbR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"dmodeR",
						0
					],
					"order": 6,
					"source": [
						"lbR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"donsetR",
						0
					],
					"order": 2,
					"source": [
						"lbR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"drefR",
						0
					],
					"order": 5,
					"source": [
						"lbR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"drelR",
						0
					],
					"order": 0,
					"source": [
						"lbR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"dseuilR",
						0
					],
					"order": 3,
					"source": [
						"lbR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"types",
						0
					],
					"source": [
						"lbf",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"p1L",
						0
					],
					"source": [
						"modeL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"p1R",
						0
					],
					"source": [
						"modeR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-2",
						1
					],
					"source": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-8",
						0
					],
					"order": 1,
					"source": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-9",
						0
					],
					"order": 0,
					"source": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-100",
						0
					],
					"source": [
						"obj-101",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-109",
						0
					],
					"source": [
						"obj-108",
						1
					]
				}
			},
			{
				"patchline": {
					"color": [
						0.01680417731,
						0.1983509958,
						1.0,
						0.2
					],
					"destination": [
						"obj-112",
						1
					],
					"source": [
						"obj-108",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-111",
						0
					],
					"source": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-12",
						0
					],
					"source": [
						"obj-11",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-112",
						0
					],
					"source": [
						"obj-111",
						0
					]
				}
			},
			{
				"patchline": {
					"color": [
						0.01680417731,
						0.1983509958,
						1.0,
						0.2
					],
					"destination": [
						"voiceR",
						0
					],
					"source": [
						"obj-112",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-129",
						0
					],
					"order": 0,
					"source": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-131",
						0
					],
					"order": 1,
					"source": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"color": [
						0.01680417731,
						0.1983509958,
						1.0,
						0.2
					],
					"destination": [
						"obj-6",
						0
					],
					"order": 2,
					"source": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-113",
						0
					],
					"source": [
						"obj-114",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-114",
						0
					],
					"source": [
						"obj-115",
						0
					]
				}
			},
			{
				"patchline": {
					"color": [
						0.01680417731,
						0.1983509958,
						1.0,
						0.2
					],
					"destination": [
						"obj-113",
						1
					],
					"source": [
						"obj-116",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-115",
						0
					],
					"source": [
						"obj-116",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-3",
						1
					],
					"source": [
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-128",
						0
					],
					"source": [
						"obj-129",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-130",
						0
					],
					"source": [
						"obj-131",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"source": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"source": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"source": [
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"source": [
						"obj-20",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-27",
						0
					],
					"source": [
						"obj-22",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-27",
						0
					],
					"source": [
						"obj-23",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-23",
						0
					],
					"source": [
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-22",
						0
					],
					"source": [
						"obj-26",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"source": [
						"obj-28",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-33",
						0
					],
					"order": 1,
					"source": [
						"obj-29",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-34",
						0
					],
					"order": 0,
					"source": [
						"obj-29",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-38",
						0
					],
					"source": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-37",
						0
					],
					"source": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"source": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"source": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"source": [
						"obj-40",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-43",
						0
					],
					"order": 0,
					"source": [
						"obj-41",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-49",
						0
					],
					"order": 1,
					"source": [
						"obj-41",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-41",
						0
					],
					"source": [
						"obj-42",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-46",
						0
					],
					"source": [
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-42",
						0
					],
					"source": [
						"obj-46",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-52",
						0
					],
					"source": [
						"obj-49",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1",
						0
					],
					"source": [
						"obj-5",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-1",
						1
					],
					"order": 0,
					"source": [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"color": [
						0.01680417731,
						0.1983509958,
						1.0,
						0.2
					],
					"destination": [
						"obj-7",
						0
					],
					"order": 1,
					"source": [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"color": [
						0.01680417731,
						0.1983509958,
						1.0,
						0.2
					],
					"destination": [
						"obj-116",
						0
					],
					"order": 1,
					"source": [
						"obj-51",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-12",
						1
					],
					"order": 0,
					"source": [
						"obj-51",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-35",
						0
					],
					"order": 1,
					"source": [
						"obj-54",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-36",
						0
					],
					"order": 0,
					"source": [
						"obj-54",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"source": [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"source": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"source": [
						"obj-63",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"source": [
						"obj-65",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"source": [
						"obj-67",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-36",
						0
					],
					"source": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-101",
						0
					],
					"order": 0,
					"source": [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline": {
					"color": [
						0.01680417731,
						0.1983509958,
						1.0,
						0.2
					],
					"destination": [
						"obj-108",
						0
					],
					"order": 2,
					"source": [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-95",
						0
					],
					"order": 1,
					"source": [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-35",
						0
					],
					"source": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-27",
						0
					],
					"source": [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-27",
						0
					],
					"source": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-27",
						0
					],
					"source": [
						"obj-73",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-27",
						0
					],
					"source": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-22",
						0
					],
					"order": 1,
					"source": [
						"obj-75",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-23",
						0
					],
					"order": 0,
					"source": [
						"obj-75",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-25",
						0
					],
					"order": 0,
					"source": [
						"obj-77",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-26",
						0
					],
					"order": 1,
					"source": [
						"obj-77",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-35",
						0
					],
					"order": 1,
					"source": [
						"obj-79",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-36",
						0
					],
					"order": 0,
					"source": [
						"obj-79",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"dac",
						1
					],
					"source": [
						"obj-8",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"dac",
						1
					],
					"source": [
						"obj-8",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"source": [
						"obj-81",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"source": [
						"obj-82",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-27",
						0
					],
					"source": [
						"obj-83",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-27",
						0
					],
					"source": [
						"obj-84",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"source": [
						"obj-85",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-27",
						0
					],
					"source": [
						"obj-86",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"source": [
						"obj-88",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"dac",
						0
					],
					"source": [
						"obj-9",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"dac",
						0
					],
					"source": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-88",
						0
					],
					"source": [
						"obj-90",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-92",
						0
					],
					"source": [
						"obj-91",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-27",
						0
					],
					"source": [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"source": [
						"obj-93",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-39",
						0
					],
					"source": [
						"obj-94",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-99",
						0
					],
					"source": [
						"obj-95",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"pmL",
						0
					],
					"source": [
						"p1L",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"pmR",
						0
					],
					"source": [
						"p1R",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"source": [
						"pdeadL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"hidden": 1,
					"source": [
						"pdeadR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"source": [
						"pfixeL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"hidden": 1,
					"source": [
						"pfixeR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"source": [
						"placherL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"hidden": 1,
					"source": [
						"placherR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"source": [
						"pmL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"hidden": 1,
					"source": [
						"pmR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"source": [
						"ponsetL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"hidden": 1,
					"source": [
						"ponsetR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"pporteL",
						0
					],
					"source": [
						"porteL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"pporteR",
						0
					],
					"source": [
						"porteR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"source": [
						"pporteL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"hidden": 1,
					"source": [
						"pporteR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"source": [
						"prandomL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"hidden": 1,
					"source": [
						"prandomR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"source": [
						"prefL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"hidden": 1,
					"source": [
						"prefR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"source": [
						"prelanceL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"hidden": 1,
					"source": [
						"prelanceR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"pb",
						0
					],
					"source": [
						"prf",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"source": [
						"psL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-56",
						1
					],
					"order": 0,
					"source": [
						"psR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"hidden": 1,
					"order": 1,
					"source": [
						"psR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"infoL",
						0
					],
					"source": [
						"psetL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"infoR",
						0
					],
					"source": [
						"psetR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceL",
						0
					],
					"hidden": 1,
					"source": [
						"pseuilL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"voiceR",
						0
					],
					"hidden": 1,
					"source": [
						"pseuilR",
						0
					]
				}
			},
			{
				"patchline": {
					"color": [
						0.01680417731,
						0.1983509958,
						1.0,
						0.2
					],
					"destination": [
						"obj-6",
						0
					],
					"source": [
						"route",
						0
					]
				}
			},
			{
				"patchline": {
					"color": [
						0.01680417731,
						0.1983509958,
						1.0,
						0.2
					],
					"destination": [
						"obj-7",
						0
					],
					"source": [
						"route",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"clr",
						0
					],
					"source": [
						"tss",
						2
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"fold",
						0
					],
					"source": [
						"tss",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"prf",
						0
					],
					"source": [
						"tss",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"fold",
						0
					],
					"source": [
						"types",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-119",
						1
					],
					"source": [
						"umL",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"psL",
						0
					],
					"source": [
						"umL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-58",
						1
					],
					"source": [
						"umR",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"psR",
						0
					],
					"source": [
						"umR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-8",
						1
					],
					"source": [
						"voiceL",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-8",
						0
					],
					"source": [
						"voiceL",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"psetL",
						0
					],
					"source": [
						"voiceL",
						2
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-9",
						1
					],
					"source": [
						"voiceR",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-9",
						0
					],
					"source": [
						"voiceR",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"psetR",
						0
					],
					"source": [
						"voiceR",
						2
					]
				}
			}
		],
		"parameters": {
			"obj-8": [
				"live.gain~",
				"live.gain~",
				0
			],
			"obj-9": [
				"live.gain~[1]",
				"live.gain~",
				0
			],
			"parameterbanks": {
				"0": {
					"index": 0,
					"name": "",
					"parameters": [
						"-",
						"-",
						"-",
						"-",
						"-",
						"-",
						"-",
						"-"
					],
					"buttons": [
						"-",
						"-",
						"-",
						"-",
						"-",
						"-",
						"-",
						"-"
					]
				}
			},
			"inherited_shortname": 1
		},
		"autosave": 0
	}
}