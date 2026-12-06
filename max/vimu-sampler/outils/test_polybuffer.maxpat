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
			80,
			80,
			800,
			320
		],
		"boxes": [
			{
				"box": {
					"maxclass": "comment",
					"id": "t1",
					"patching_rect": [
						20,
						10,
						700,
						34
					],
					"text": "test_polybuffer \u00b7 glisser un dossier de sons sur le cadre, cliquer les messages, puis copier la fen\u00eatre Max (Window \u203a Max Console) et l'envoyer \u00e0 Claude. Version du 04.12.2026 15:40.",
					"numinlets": 1,
					"numoutlets": 0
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
						20,
						50,
						220,
						70
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"id": "dc",
					"patching_rect": [
						30,
						75,
						200,
						20
					],
					"text": "glisser un dossier de sons ici",
					"numinlets": 1,
					"numoutlets": 0
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"id": "pt",
					"patching_rect": [
						20,
						130,
						90,
						22
					],
					"text": "prepend test",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"id": "js",
					"patching_rect": [
						20,
						240,
						160,
						22
					],
					"text": "v8 test_polybuffer.js",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"id": "pbt",
					"patching_rect": [
						260,
						50,
						130,
						22
					],
					"text": "polybuffer~ testpb",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"id": "m0",
					"patching_rect": [
						280,
						130,
						180,
						22
					],
					"text": "dumppb",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"id": "m1",
					"patching_rect": [
						480,
						160,
						180,
						22
					],
					"text": "chercher A-Bleutourb10.wav",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"id": "m2",
					"patching_rect": [
						680,
						190,
						180,
						22
					],
					"text": "vider",
					"numinlets": 2,
					"numoutlets": 1,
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
						"m0",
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
						"m1",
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
						"m2",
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
						"drop",
						0
					],
					"destination": [
						"pt",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pt",
						0
					],
					"destination": [
						"js",
						0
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
		"autosave": 0,
		"openinpresentation": 0,
		"dependency_cache": []
	}
}