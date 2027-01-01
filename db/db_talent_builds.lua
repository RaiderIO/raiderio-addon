--
-- Copyright (c) 2026 by RaiderIO, Inc.
-- All rights reserved.
--
local _, ns = ...
ns.talentBuilds = {
	["date"] = "2027-01-01T13:25:07Z",
	["routes"] = {
		["season"] = "season-mn-2",
		["specPageSlugs"] = {
			["62"] = "arcane-mage",
			["63"] = "fire-mage",
			["64"] = "frost-mage",
			["65"] = "holy-paladin",
			["66"] = "protection-paladin",
			["70"] = "retribution-paladin",
			["71"] = "arms-warrior",
			["72"] = "fury-warrior",
			["73"] = "protection-warrior",
			["102"] = "balance-druid",
			["103"] = "feral-druid",
			["104"] = "guardian-druid",
			["105"] = "restoration-druid",
			["250"] = "blood-death-knight",
			["251"] = "frost-death-knight",
			["252"] = "unholy-death-knight",
			["253"] = "beast-mastery-hunter",
			["254"] = "marksmanship-hunter",
			["255"] = "survival-hunter",
			["256"] = "discipline-priest",
			["257"] = "holy-priest",
			["258"] = "shadow-priest",
			["259"] = "assassination-rogue",
			["260"] = "outlaw-rogue",
			["261"] = "subtlety-rogue",
			["262"] = "elemental-shaman",
			["263"] = "enhancement-shaman",
			["264"] = "restoration-shaman",
			["265"] = "affliction-warlock",
			["266"] = "demonology-warlock",
			["267"] = "destruction-warlock",
			["268"] = "brewmaster-monk",
			["269"] = "windwalker-monk",
			["270"] = "mistweaver-monk",
			["577"] = "havoc-demon-hunter",
			["581"] = "vengeance-demon-hunter",
			["1467"] = "devastation-evoker",
			["1468"] = "preservation-evoker",
			["1473"] = "augmentation-evoker",
			["1480"] = "devourer-demon-hunter",
		},
		["dungeonOrder"] = {
			"all",
			"16865",
			"16091",
			"16368",
			"16425",
			"16359",
			"9527",
			"9526",
			"14063",
		},
		["dungeons"] = {
			["9526"] = "kings-rest",
			["9527"] = "temple-of-sethraliss",
			["14063"] = "ruby-life-pools",
			["16091"] = "murder-row",
			["16359"] = "the-blinding-vale",
			["16368"] = "den-of-nalorakk",
			["16425"] = "voidscar-arena",
			["16865"] = "altar-of-fangs",
		},
		["bracketOrder"] = {
			"6-9",
			"10-99",
			"15-99",
			"20-99",
		},
		["raidOrder"] = {
			"17059",
			"16915",
			"16671",
		},
		["raids"] = {
			["16671"] = "the-tidebound-grotto",
			["16915"] = "the-venomous-abyss",
			["17059"] = "the-unbinding-of-kithix",
		},
		["encounters"] = {
			["3379"] = "nymrissa-wavecaller",
			["3420"] = "sszorak",
			["3421"] = "the-twin-fangs",
			["3429"] = "the-coiled-altar",
			["3445"] = "entombed-sentinels",
			["3455"] = "vashnik-the-malignant",
			["3470"] = "nekzali-the-soulcoiler",
			["3492"] = "ulatek",
			["3497"] = "the-lost-explorers",
			["3513"] = "kithix",
		},
		["encounterJournalIds"] = {
			["3379"] = 2849,
			["3420"] = 2871,
			["3421"] = 2887,
			["3429"] = 2883,
			["3445"] = 2874,
			["3455"] = 2882,
			["3470"] = 2888,
			["3492"] = 2895,
			["3497"] = 2894,
			["3513"] = 2896,
		},
		["encounterOrder"] = {
			["16671"] = {
				"all",
				"3379",
			},
			["16915"] = {
				"all",
				"3470",
				"3445",
				"3497",
				"3455",
				"3420",
				"3421",
				"3429",
				"3492",
			},
			["17059"] = {
				"all",
				"3513",
			},
		},
		["difficultyOrder"] = {
			"mythic",
			"heroic",
			"normal",
		},
		["raidKillSpeedOrder"] = {
			"all",
			"fast",
			"median",
		},
	},
	["specs"] = {
		["62"] = {
			["prefix"] = "C4DAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"MzwYZmZmFMzQzMGAAAGAwMz0sssMDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAMAYYmZA",
				"MzwMLzMmFMzQzMzAAAwAAmZmmlllZAgYDAgNGzMDbWmxMLzYMjZmhFmZmZmBAYAAAGgZGgBADzMD",
				"YGGLzMzswMDamZGAAAGAwMz0sssMDAEbAAAzMzM2sMzMzyMGjZmBLMjZmZAAGAAgBYmBMDAGmZG",
				"MzwYZmZmFMzQzMGAAAGAAEwMzMLLzMxCAAbDmZG2sMjZMjxMzMzwCzMzMzAAMAAAzMbAADAGmZG",
				"MzwMLzMmFMDamZGAAAGAwMz0sssMDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAmBADzMD",
				"YGmZZmxsgZQzMzAAAwAAmZmmlllZAgYDAgNGzMDbWmxMLzYMjZmhFmZmZmBAYAAAGgZGYmBADzMD",
				"YGGLzMPwsgZGamZGAAAGAwMz0sssNDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAmBADzMD",
				"MzwMLzMzsgZQzMGAAAGAwMz0sssMDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAMAYYmZA",
				"MzwMLzMmFMDamZGAAAGAwMz0sssNDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAmBADzMD",
				"YGmZZmZmFMzQzMGAAAGAwMz0sssMDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAMAYYmZA",
				"MzwMLzMzsgZGamZGAAAGAwMz0sssMDAEbAAsxYmZYzyMmZZGjZMzMswMzMmBAYAAAGgZGgBADzMD",
				"MzwMLzMzsgZQzMGAAAGAwMz0sssNDAEbAAsxYmZYzyMmZZGjZMzMswMzMzMAADAAwAMzAMAYYmZA",
				"YGGLzMPwsgZGamZGAAAGAwMz0sssMDAEbAAsxYmZYzyMmZZGjZMzMswMzMzMAADAAwAMzAmBADzMD",
				"YGGLzMzsgZGamZGAAAGAwMz0sssNDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAMAYYmZA",
				"MzwMLzMmFMzQzMzAAAwAAmZmmlllZAgYDAgNYmZYzyMmZZGjZmZmhFmZmZmBAYAAAGgZGgBADzMD",
				"YGGLzMPwsgZGamZGAAAGAwMz0sssMDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAmBADzMD",
				"YGGLzMzsgZGamZGAAAGAwMz0sssMDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAMAYYmZA",
				"YGmZZmZmFMzQzMGAAAGAwMz0sssMDAEbAAsxYmZYzyMmZZGjZMzMswMzMzMAADAAwAMzAMAYYmZA",
				"YGGLzMzsgZGamZGAAAGAwMz0sssNDAEbAAsBzMDbWmxMLzYMzMzMswMmZmBAYAAAGgZGwMAYYmZA",
				"MzwYZmZmFMzQzMzAAAwAAgAmZmZZZmJWAAYbwMzwmlZMjZMmZmZG2YGzYGAgBAAYmZDAmZAwwMzA",
				"YGmZZmxsgZGamZGAAAGAwMz0sssMDAEbAAsxYmZYzyMmZZGjZMzMswMzMzMAADAAwAMzAmBADzMD",
				"MzwMLzMPwsgZGamxAAAwAAmZmmlllZAgYDAgNYmZYzyMmZZGjZmZmhFmZmZmBAYAAAGgZGgBADzMD",
				"MzwYZmZmFMzQzMzAAAwAAmZmmlllZAgYDAgNYmZYzyMmZZGjZmZmhNmxMmBAYAAAGgZGYmBADzMD",
				"YGmZZmZmFMDamZGAAAGAwMz0sssMDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAMAYYmZA",
				"YGmZZmZmFMDamZGAAAGAwMz0sssMDAEbAAsxYmZYzyMmZZGjZMzMswMzMzMAADAAwAMzAMAYYmZA",
				"YGmZZmZmFMDamZGAAAGAwMz0sssNDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAMAYYmZA",
				"MzwMLzMzsgZQzMGAAAGAwMz0sssMDAEbAAsxYmZYzyMmZZGjZMzMswMzMzMAADAAwAMzAMAYYmZA",
				"MzwMLzMmFMDamZGAAAGAwMz0sssMDAEbAAsxYmZYzyMmZZGjZMzMswMzMzMAADAAwAMzAmBADzMD",
				"MzwMLzMPwsgZQzMzAAAwAAmZmmlllZAgYDAgNYmZYzyMmZZGjZmZmhFmZmZmBAYAAAGgZGgBADzMD",
				"MzwYZmZmFMDamZGAAAGAwMz0sssMDAEbAAsxYmZYzyMmZZGjZMzMswMzMzMAADAAwAMzAMAYYmZA",
				"MzwMLzMzsgZGamxAAAwAAmZmmlltZAgYDAgNYmZYzyMmZZGjZmZmhFmxMzMAADAAwAMzAMAYYmZA",
				"MzwYZm5BmFMDamZGAAAGAwMz0sssMDAEbAAsxYmZYzyMmZZGjZMzMswMzMzMAADAAwAMzAmBADzMD",
				"MzwYZmZmFMDamZGAAAGAwMz0sssMDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAMAYYmZA",
				"MzwYZmZmFMDamZGAAAGAwMz0sssNDAEbAAsBzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAMAYYmZA",
				"MzwYZmxsgZQzMzAAAwAAmZmmlllZAgYDAgNYmZYzyMmZZGjZmZmhFmZmZmBAYAAAGgZGYmBADzMD",
				"YGGLzMzswMDamZGAAAGAwMz0sssMDAEbAAAmZG2sMjZWmxYmZmZYhZMzMDAwAAAMAzMgZAwwMzA",
				"YGGLzMzswMDamxAAAwAAmZmmlltZAgYDAAwMzwmlZMzyMGzMzMDLMzMzMDAwAAAMAzMgZAwwMzA",
				"YGGLzMzswMDamxAAAwAAmZmmlllZAgYDAAwMzwmlZMzyMGzMzMDLMzMzMDAwAAAMAzMgZAwwMzA",
				"YGGLzMzswMDamZGAAAGAwMz0sssNDAEbAAAmZG2sMjZWmxYmZmZYhZMzMDAwAAAMAzMgZAwwMzA",
				"YGGLzMzswMDamZGAAAGAwMz0sssNDAEbAAgxMzwmlZMzyMGzYmZYjZmZmZAAGAAgBYmBYAwwMzA",
				"YGGLzMzswMDamZGAAAGAwMz0sssMDAEbAAAmZG2sMzMzyMGzDMzMDLMjZmZAAGAAgBYmBMDAGmZG",
				"YGGLzMzswDMDamZGAAAGAwMz0sssMDAEbAAsAzMDbWmxMLzYMzMzMswMmZmBAYAAAGgZGwMAYYmZA",
				"YGGLzMzswDMDamZGAAAGAwMz0sssNDAEbAAsAzMDbWmxMLzYMzMzMswMmZmBAYAAAGgZGwMAYYmZA",
				"YGGLzMzswDMDamZGAAAGAwMz0sssNDAEbAAsAzMDbWmxMLzYMzMzMswMzMzMAADAAwAMzAMAYYmZA",
				"YGGLzMzswDMDamxAAAwAAmZmmlllZAgYDAgFYmZYzyMmZZGjZmZmhFmZmZmBAYAAAGgZGwMAYYmZA",
				"YGGLzMzswMDamZGAAAGAwMz0sssNDAEbAAAmZG2sMjZWmxYmZmZYhZmZmZAAGAAgBYmBYAwwMzA",
				"YGLjlZmZWwMoZmZAAAYAAzMTzyy2MAQsBAwCMzMsZZGzsMjxMzMzwCzMzMzAAMAAADwMDwAghZmB",
			},
			["heroTrees"] = {
				["39"] = {
					["name"] = "Sunfury",
					["slug"] = "sunfury",
				},
				["40"] = {
					["name"] = "Spellslinger",
					["slug"] = "spellslinger",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 180, 1, 180, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 0.996, 2719, 8, 2509, 20, 12, 26, 24, 32, 122, 23 },
							{ 40, 0.004, 11, nil, nil, nil, 4, 11, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 1092, 8, 1005, 21, 28, 65, 23, 9, 15, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 39, 1, 400, 8, 348, 21, 28, 38, 23 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 167, 1, 164, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 0.9984, 2504, 29, 2320, 21, 30, 118, 23, 31, 43, 23 },
							{ 40, 0.0016, 4, nil, nil, nil, 4, 4, 11 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 1033, 8, 935, 21, 11, 65, 24, 31, 24, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 39, 1, 343, 8, 305, 21, 30, 25, 23 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 0.9848, 194, 1, 191, 9 },
							{ 40, 0.0152, 3, nil, nil, nil, 4, 3, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 0.9956, 2686, 33, 2480, 20, 30, 121, 23, 34, 46, 22 },
							{ 40, 0.0044, 12, nil, nil, nil, 4, 12, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 1018, 8, 933, 21, 30, 66, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 39, 1, 299, nil, nil, nil, 35, 270, 23, 30, 29, 23 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 220, 1, 220, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 0.9958, 3992, 17, 3666, 20, 13, 229, 23, 14, 75, 22 },
							{ 40, 0.0042, 17, nil, nil, nil, 4, 17, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 1328, 17, 1209, 21, 13, 103, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 39, 1, 415, 1, 375, 21, 18, 34, 23 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 168, 1, 164, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 0.9957, 2576, 8, 2386, 20, 11, 155, 24, 26, 32, 22 },
							{ 40, 0.0043, 11, nil, nil, nil, 4, 11, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 1080, 24, 984, 21, 6, 85, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 39, 1, 326, 24, 286, 22, 28, 40, 24 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 0.9708, 166, 1, 163, 8 },
							{ 40, 0.0292, 5, nil, nil, nil, 4, 5, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 0.9939, 2754, 8, 2553, 20, 19, 47, 24, 2, 136, 21 },
							{ 40, 0.0061, 17, nil, nil, nil, 20, 17, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 1058, 10, 985, 21, 21, 63, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 39, 1, 341, nil, nil, nil, 22, 318, 23, 2, 23, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 0.9797, 193, 23, 190, 9 },
							{ 40, 0.0203, 4, nil, nil, nil, 4, 4, 7 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 0.9939, 2621, 24, 2400, 20, 25, 152, 22, 26, 40, 22 },
							{ 40, 0.0061, 16, nil, nil, nil, 4, 16, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 1050, 24, 929, 21, 27, 96, 23, 26, 19, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 39, 1, 373, 24, 314, 21, 6, 51, 23 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 198, 1, 198, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 0.9968, 2806, 10, 2593, 20, 13, 144, 23, 14, 39, 22 },
							{ 40, 0.0032, 9, nil, nil, nil, 4, 9, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 1020, 15, 942, 20, 13, 58, 23, 14, 17, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 39, 1, 294, nil, nil, nil, 16, 258, 23, 2, 28, 22 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 0.9804, 1704, 1, 1641, 9, 2, 43, 9, 3, 12, 8 },
							{ 40, 0.0196, 34, nil, nil, nil, 4, 34, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 0.996, 25821, 5, 22979, 21, 6, 1606, 21, 7, 667, 23 },
							{ 40, 0.004, 103, nil, nil, nil, 4, 103, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 0.9991, 10423, 8, 9134, 21, 2, 846, 21, 9, 278, 23 },
							{ 40, 0.0009, 9, nil, nil, nil, 4, 9, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 39, 1, 3480, 10, 2914, 22, 11, 379, 24, 12, 63, 24 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 420, 36, 376, 281840, 39, 44, 261127 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 79, nil, nil, nil, 36, 69, 260513 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 73, nil, nil, nil, 36, 70, 295650 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 420, 36, 376, 281840, 39, 44, 261127 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 79, nil, nil, nil, 36, 69, 260513 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 73, nil, nil, nil, 36, 70, 295650 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 564, 3, 249, 264833, 36, 250, 280372, 39, 26, 252079 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 100, nil, nil, nil, 3, 60, 254276, 36, 32, 261038 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 95, nil, nil, nil, 3, 45, 277731, 36, 47, 282925 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 217, nil, nil, nil, 42, 187, 323123, 43, 27, 280661 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 31, nil, nil, nil, 36, 19, 287436, 44, 12, 275986 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 35, nil, nil, nil, 45, 35, 331271 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 1580, 36, 1273, 428654, 39, 262, 418516, 41, 16, 414387 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 269, 36, 213, 403711, 39, 46, 406420 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 243, 36, 210, 446510, 46, 33, 463567 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 758, 36, 633, 264358, 39, 73, 242312, 41, 24, 258942 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 121, nil, nil, nil, 36, 100, 234255, 39, 17, 224690 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 128, 36, 111, 279851, 37, 14, 294256 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 822, 36, 724, 261004, 39, 80, 245876 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 152, 36, 125, 242709, 39, 23, 226010 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 125, 36, 109, 269247, 39, 16, 271524 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 1852, 36, 1557, 244513, 39, 251, 237053, 40, 17, 306935 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 319, 36, 268, 220774, 39, 51, 225874 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 342, 36, 300, 247371, 37, 42, 266152 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 1829, 36, 1539, 573211, 39, 281, 562804 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 312, 36, 265, 541639, 37, 47, 537440 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 337, 36, 278, 585430, 47, 59, 590418 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 740, 36, 639, 237459, 39, 69, 224677, 41, 17, 224685 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 132, nil, nil, nil, 36, 110, 214264, 39, 18, 209908 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 129, 36, 122, 256296 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 8971, 36, 7213, 249037, 39, 1170, 237712, 3, 306, 263197 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 1691, 36, 1309, 228632, 39, 274, 227417, 3, 75, 251176 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 1692, 36, 1391, 261558, 37, 216, 268302, 3, 59, 279085 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 238, nil, nil, nil, 36, 187, 283490, 37, 51, 276255 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 40, nil, nil, nil, 38, 35, 268236 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 36, nil, nil, nil, 36, 36, 287845 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 238, nil, nil, nil, 36, 187, 283490, 37, 51, 276255 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 40, nil, nil, nil, 38, 35, 268236 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 36, nil, nil, nil, 36, 36, 287845 },
								},
							},
						},
					},
				},
			},
		},
		["63"] = {
			["prefix"] = "C8DAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"YGGLzMzswMzIzMzAAAwABMzMNLbbzAAsZmZsNzMzMWAAAAAwiZmZGAAYGjZmZGzMLDAzMEGDYGGD",
				"YGGLzMzsgZGZmZGAAAGIgZmpZZbZGAgNzMjtZmZmxGAAAAA2MzYmBAAzYMzMzYmZZAYmhMGDYGGD",
				"MzwYZmZmFMzIzMzMAAAGIgZmpZZbbGAgNzMjtZmZmxGAAAAAWMzMzAAAzYMzMzYmZbAYmhwYAzwYA",
				"MzwYZmZmFegZGZmZGAAAGIgZmpZZbZGAgNzMjtZmZmxGAAAAA2MzMzAAAzYMzMzYmZbAYmhwYAzwYA",
				"YGGLzMzsgZGZmxAAAwABMzMNbbbzAAsZmZmtZmZmZ2AAAAAwiZmZmBAAzYMzYGzMbAYmhMGDAGD",
				"MzgZZmZmFMzIzMzMAAAGIgZmpZZbbGAgNzMjtZmZmxCAAAAAWMzMzAAAzYMzMzYmZZAYmhwYAzwYA",
				"MzwMLzMzsgZGZmZGAAAGIgZmpZZbbGAgNzMjtZmZmxGAAAAAWMzMzAAAzYMzMzYmZZAYmhwYAzwYA",
				"MzwMLzMzsgZGZmZGAAAGIgZmpZZbZGAgNzMjtZmZmxGAAAAAWMzMzAAAzYMzMzYmZbAYmhwYAzwYA",
				"MzwMLzMzsgZGZmxAAAwABMzMNbbLzAAsZmZmtZmZmZ2AAAAAwmZmZmHAAAzYMzYGzMbAYmhwYAwYA",
				"MzwMLzMzsgZGZmZGAAAGIgZmpZZbbGAgNzMjtZmZmxGAAAAAWMzMzAAAzYMzMzYmZbAYmhwYAzwYA",
				"MzwMLzMzsgZGZmZGAAAGIgZmpZZbZGAgNzMjtZmZmxGAAAAA2MzMzAAAzYMzMzYmZbAYmhwYAzwYA",
				"MzwYZmZmFMzIzMzMAAAGIgZmpZZbbGAgNzMjtZmZmxGAAAAAWMzMzAAAzYMzMzYmZZAYmhwYAzwYA",
				"MzwYZmZmFMzIzMzMAAAGIgZmpZZbbGAgNzMjtZmZmxCAAAAAWMzMzAAAzYMzMzYmZZAYmhwYAzwYA",
				"YGGLzMzsgZGZmZGAAAABMzMNLbLzAAsZmZsNzMzM2AAAAAwmZGzMAAYGjZmZGzMLDAzM0MGDYGGD",
				"MzgZZmZmFMzIzMzAAAwABMzMNLbLzAAsZmZmtZmZmZ2AAAAAwiZGzMAAYGjZGzYmZDAzMEGDAGD",
				"MzgZZmZmFMzIzMzMAAAGIgZmpZZbbGAgNzMjtZmZmxGAAAAAWMzMzAAAzYMzMzYmZbAYmhwYAzwYA",
				"YGGLzMzswMDZmZGAAAGIgZmpZZbZGAgNzMjtZmZmBAAAAAsYmZmZAAwMGzMzMmZWGAmZIMGwMMGA",
				"YGGLzMzswMzIzMzAAAwMLz0MzysABAAsYmhtZmZmxCAAAAAWMzYGAAYmhZmZmZmZBYmBkxYMYwYA",
				"MzwYZmZmFMzIzMzAAAwMLz0MzysABAAsYmZsNzMzMzGAAAAAWMzMzAAAzYMzMzYmZBYmBkxYADGD",
			},
			["heroTrees"] = {
				["39"] = {
					["name"] = "Sunfury",
					["slug"] = "sunfury",
				},
				["41"] = {
					["name"] = "Frostfire",
					["slug"] = "frostfire",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 9, nil, nil, nil, 12, 9, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 1, 124, nil, nil, nil, 16, 97, 16, 14, 21, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 6, nil, nil, nil, 3, 6, 17 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 10, nil, nil, nil, 14, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 1, 82, nil, nil, nil, 15, 3, 18, 1, 65, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 10, nil, nil, nil, 3, 10, 18 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 7, nil, nil, nil, 3, 7, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 1, 112, nil, nil, nil, 16, 99, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 4, nil, nil, nil, 3, 4, 18 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 18, nil, nil, nil, 3, 18, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 1, 148, nil, nil, nil, 9, 6, 15, 10, 114, 14, 11, 24, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 8, nil, nil, nil, 12, 8, 18 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 14, nil, nil, nil, 3, 11, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 1, 134, nil, nil, nil, 5, 3, 23, 10, 99, 18, 11, 28, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 8, nil, nil, nil, 3, 8, 18 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 8, nil, nil, nil, 3, 8, 7 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 1, 132, nil, nil, nil, 7, 110, 21, 8, 18, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 5, nil, nil, nil, 3, 5, 19 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 8, nil, nil, nil, 12, 5, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 1, 126, nil, nil, nil, 9, 5, 19, 11, 25, 18, 13, 89, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 11, nil, nil, nil, 11, 3, 19 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 3, nil, nil, nil, 3, 3, 6 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 1, 170, nil, nil, nil, 8, 26, 17, 1, 137, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 10, nil, nil, nil, 3, 10, 17 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 39, 1, 151, nil, nil, nil, 1, 106, 9, 2, 33, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 39, 1, 1349, 3, 979, 13, 4, 242, 19, 5, 19, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 39, 1, 148, nil, nil, nil, 5, 4, 23, 6, 137, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 39, 1, 5, nil, nil, nil, 7, 5, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 15, nil, nil, nil, 1, 8, 237612 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 5, nil, nil, nil, 1, 5, 214918 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 15, nil, nil, nil, 1, 8, 237612 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 5, nil, nil, nil, 1, 5, 214918 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 21, nil, nil, nil, 1, 13, 264153 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 6, nil, nil, nil, 1, 6, 235966 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 3, nil, nil, nil, 1, 3, 283544 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 8, nil, nil, nil, 1, 8, 272469 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 5, nil, nil, nil, 1, 5, 266636 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 55, nil, nil, nil, 1, 43, 413224, 17, 12, 411346 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 12, nil, nil, nil, 1, 12, 398829 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 6, nil, nil, nil, 1, 6, 456899 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 38, nil, nil, nil, 1, 26, 250375, 17, 12, 257158 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 6, nil, nil, nil, 1, 6, 212872 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 6, nil, nil, nil, 17, 3, 259304 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 27, nil, nil, nil, 1, 20, 251617 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 8, nil, nil, nil, 1, 8, 241943 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 57, nil, nil, nil, 1, 47, 238136 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 11, nil, nil, nil, 1, 11, 218383 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 6, nil, nil, nil, 1, 6, 267550 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 13, nil, nil, nil, 1, 9, 521899 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 4, nil, nil, nil, 1, 4, 497477 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 34, nil, nil, nil, 1, 23, 231826 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 7, nil, nil, nil, 1, 7, 211613 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 300, nil, nil, nil, 1, 218, 240815, 17, 82, 232717 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 39, 1, 84, nil, nil, nil, 1, 69, 233128, 17, 15, 225872 },
								},
							},
							["median"] = {
								["all"] = {
									{ 39, 1, 48, nil, nil, nil, 1, 29, 269542, 17, 19, 237375 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 39, 0.9818, 2100, 1, 1735, 210479, 17, 324, 192483, 15, 37, 243851 },
									{ 41, 0.0182, 39, nil, nil, nil, 18, 20, 251511, 19, 19, 244705 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 4, nil, nil, nil, 1, 4, 264484 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 39, 1, 4, nil, nil, nil, 1, 4, 264484 },
								},
							},
						},
					},
				},
			},
		},
		["64"] = {
			["prefix"] = "CAEAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"MzwYZmZmFMzEzMmZmZmZWMzMzMzMzsMTzMbzCAAAaBAAWAAAAAYbZMzMDmtZMzM2WAAAAzMYmMGwAYA",
				"YGGLzMzsMmZmYmZGzMzMWMzMzMzYmlZamZZWAAAQLAAAAAAwCAbbjZmZwsNjZmx2CAAAYmBzEGwMAD",
				"MzwMLzMzsMMzEzMGzMzMzmZmZmZmZmlZamZbWAAAQLAAwGAAAAAbLjZmZwsNjZmx2CAAAYmBzEGwAYA",
				"YGGLzMzsMmZmYGGzMzMziZmZMjZgAAAzMzssMz0GAAsBAAAWAYbbMzMDmthxMsBAAwMbAzkxAmBDD",
				"MzwYZmZmFegZmYmxMzMzMziZmhZMDEAAYmZmllZm2AAgFAAAwCAbLjZMDmthxMjFAAAmZDYmMGwMYYA",
				"YGGLzMzsMmZmYmZGzMzMziZmZMjZgAAAzMzssMz0GAAAAAAsBw2yYmZGMbDjZYBAAgZ2AmJMgZwwA",
				"MzwMLzMzsgZmYmxYmZmZWMzMzMzMzsMTzMbzCAAAaBAA2AAAAAYbZMzMDmtZMzM2WAAAAzMYmMGwAYA",
				"YGGLzMzsMmZmYmZGzMzMWMzMzMzYmlZamZbWAAAQLAAAAAAwCAbbjZmZwsNjZmx2CAAAYmBzEGwMAD",
				"MzwYZmZmFmZmYGmZmZmZWMzMMjZgAAAzMzssMz0GAAsAAAAWAYbbMzMDmthxMjNAAAmZDYmMGwMYA",
				"YGmZZmZmlxDMzEzwYmZmZWMzMjZMDEAAYmZmllZm2AAgNAAAwCAbbjZmZwsNMmhNAAAmZDYmMGwMYYA",
				"MzwYZmZmlxMzEzwYmZmZWMzMjZMDEAAYmZmllZm2AAgNAAAwGAbbjZmZwsNMmhNAAAmZDYmwAmBDD",
				"MzwMLzMzsMMzEzMGzMzMzmZmZmZmZmlZamZZWAAAQLAAwGAAAAAbLjZmZwsNjZmx2CAAAYmBzEGwAYA",
				"YGMLzMzsMmZmYGGzMzMziZmZMjZgAAAzMzssMz0GAAsBAAAWAYbbMzMDmthxMsBAAwMbAzkxAmBDD",
				"MzwYZmZmFmZmYGmZmZmZWMzMMjZgAAAzMzssMz0GAAsBAAAWAYbbMzMDmthxMjNAAAmZDYmMGwMYA",
				"MzwMLzMzsgZmYmxYmZmZ2MzMzMzMzsMTzMbzCAAAaBAA2AAAAAYbZMzMDmtZMzM2WAAAAzMYmMGwAYA",
				"MzwYZmZmFMzEzMmZmZmZWMzMjZMDEAAYmZmllZm2AAgFAAAwCAbbjZmZwsNMmhFAAAmZDYmMGwMYYA",
				"YGmZZmZmlhZmYmZGzMzMziZmhZMDEAAYmZmllZm2AAgNAAAwCAbbjZmZwsNMmZsBAAwMbAzkxAmBDA",
				"YGmZZmZmFMzEzMGzMzMziZmZmZmZmlZamZbWAAAQLAAwGAAAAAbLjZmZGmtZMzM2WAAAAzMYmwAGAD",
				"MzwYZmZmFMzEzMGzMzMWMzMzMGzsMTzMLzCAAAaBAA2AAAALAstMmZm5BYMjxM2WAAAAzMYmMGwADD",
				"MzwMLzMzsgZmYmZGzMzMziZmZmZmZmlZamZbWAAAQLAAwGAAAAAbLjZmZwsNjZmx2CAAAYmBzEGwAYA",
				"MzwYZmZmFMzEzMmZmZmZWMzMzMzMzsMTzMbzCAAAaBAA2AAAAAYbZMzMDmtZMzM2WAAAAzMYmMGwAYA",
				"MzwYZmZmFMzEzMmZmZmZWMzMjZMDEAAYmZmllZm2AAgFAAAwCAbLjZmZwsNMmhFAAAmZDYmMGwMYYA",
				"MzwMLzMzsMMzEzMGzMzMziZmhZMDEAAYmZmllZm2AAgNAAAwCAbbjZmZwsNMmZsBAAwMbAzEGwMYYA",
				"MzwMLzMzsgZmYmxMzMzMziZmZmZmZmlZamZbWAAAQLAAwCAAAAAbLjZmZwsNjZmx2CAAAYmBzEGwAYA",
				"MzwYZmZmlxMzEzwYmZmZWMzMjZMDEAAYmZmllZm2AAgNAAAwCAbbjZmZwsNMmhNAAAmZDYmwAmBDD",
				"MzwMLzMzsMMzEzMGzMzMziZmZmZmZmlZamZbWAAAQLAAwGAAAAAbLjZmZwsNjZmx2CAAAYmBzEGwAYA",
				"MzwYZmZmFMzEzMmZmZmZWMzMjZMDEAAYmZmllZm2AAgFAAAwCAbLjZmZwsNMmhNAAAmZDYmMGwMYYA",
				"YGmZZmZmFMjYmxMzMzMziZmZmZmZmlZamZbWAAAQLAAwGAAAAAbLjZmZGmtZMzM2WAAAAzMYmwAGAD",
				"MzwMLzMzsMMzEzMGzMzMzmZmZmZmZmlZamZbWAAAQLAAwGAAAAAbLjZMDmtZMzM2WAAAAzMYmYGwAYA",
				"MzwMLzMzsgZmYmxYmZmZWMzMzMzMzsMTzMbzCAAAaBAAWAAAAAYbZMzMDmtZMzM2WAAAAzMYmMGwAYA",
				"MzwYZmZmFMzEzMmZmZmZWMzMjZMDEAAYmZmllZm2AAgNAAAwCAbLjZmZwsNMmhFAAAmZDYmMGwMYYA",
				"YGGLzMzsMmZEzMzYMjZWMzMzMjZgAAAzMzssMz0GAAAAAAsBw2yYmZmBbzYmZYBAAgZ2AmJMgBGA",
				"YGGLzMzsMmZmYmZGzYmZWMzMzMMzsMTzMLzCAAAaBAAWAAAAAYbZMzMDmtZMzM2WAAAAzMYmwAG4DA",
				"YGGLzMzsMmZEzMGzMzMziZmZmZmZmlZamZbWAAAQLAAAAAAAA2WGzMzMMbzYmZstAAAAmZwMhBMAGA",
				"YGGLzMzsMmZEzMGzMzMziZmZmZmZmlZamZZWAAAQLAAAAAAAA2WGzMzMMbzYmZstAAAAmZwMhBMAGA",
				"YGGLzMzsMmZmYmZGjZMziZmZmZMDEAAYmZmllZm2AAAAAAgNA2WGzMzAbzYmZYBAAgZ2AmJMgBGGA",
				"YGGLzMzsMmZmYmZGjZMziZmZmZMDEAAYmZmllZm2AAAAAAgNA22GzMzgZbeAjZYBAAgZ2AmJMgZwwA",
				"YGGLzMzsMmZmYmZGzYmZWMzMzMMzsMTzMLzCAAAaBAAAAAAAw2yYmZGMbzYmZstAAAAmZwMhBMwHwA",
				"YGGLzMzsMmZmYmxYmZmZWMzMzMzMzsMTzMbzCAAAaBAAAAAAAw2yYmZGMbzYmZstAAAAmZwMZMgBwA",
			},
			["heroTrees"] = {
				["40"] = {
					["name"] = "Spellslinger",
					["slug"] = "spellslinger",
				},
				["41"] = {
					["name"] = "Frostfire",
					["slug"] = "frostfire",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 41, 0.8776, 43, nil, nil, nil, 1, 35, 9 },
							{ 40, 0.1224, 6, nil, nil, nil, 4, 6, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 41, 0.7576, 325, 1, 250, 13, 3, 28, 17, 8, 24, 13 },
							{ 40, 0.2424, 104, nil, nil, nil, 31, 61, 17, 9, 29, 14, 6, 14, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 41, 0.8519, 46, nil, nil, nil, 26, 42, 20 },
							{ 40, 0.1481, 8, nil, nil, nil, 4, 5, 18 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 41, 0.7143, 30, nil, nil, nil, 1, 24, 9 },
							{ 40, 0.2857, 12, nil, nil, nil, 22, 5, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 41, 0.7467, 336, 1, 263, 14, 29, 37, 18, 8, 23, 12 },
							{ 40, 0.2533, 114, nil, nil, nil, 25, 74, 17, 23, 30, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 41, 0.8983, 53, nil, nil, nil, 29, 10, 22, 30, 43, 21 },
							{ 40, 0.1017, 6, nil, nil, nil, 4, 6, 16 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 41, 0.7959, 39, nil, nil, nil, 2, 4, 9, 1, 26, 8 },
							{ 40, 0.2041, 10, nil, nil, nil, 22, 5, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 41, 0.7588, 343, 1, 258, 14, 29, 29, 18 },
							{ 40, 0.2412, 109, nil, nil, nil, 14, 37, 17, 25, 53, 16, 6, 19, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 41, 0.8608, 68, nil, nil, nil, 29, 13, 22, 24, 45, 20 },
							{ 40, 0.1392, 11, nil, nil, nil, 25, 8, 17 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 41, 0.8197, 50, nil, nil, nil, 1, 36, 9, 8, 14, 8 },
							{ 40, 0.1803, 11, nil, nil, nil, 9, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 41, 0.7767, 407, 1, 311, 14, 3, 38, 16, 19, 14, 15 },
							{ 40, 0.2233, 117, nil, nil, nil, 16, 65, 18, 14, 40, 17, 6, 12, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 41, 0.9487, 74, nil, nil, nil, 3, 6, 22, 20, 65, 20 },
							{ 40, 0.0513, 4, nil, nil, nil, 9, 4, 15 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 41, 1, 4, nil, nil, nil, 3, 4, 23 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 41, 0.6349, 40, nil, nil, nil, 1, 33, 8 },
							{ 40, 0.3651, 23, nil, nil, nil, 27, 16, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 41, 0.7952, 334, 1, 258, 14, 3, 30, 18 },
							{ 40, 0.2048, 86, nil, nil, nil, 25, 47, 18, 14, 28, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 41, 0.9333, 56, nil, nil, nil, 28, 41, 21 },
							{ 40, 0.0667, 4, nil, nil, nil, 14, 4, 17 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 41, 0.7556, 34, nil, nil, nil, 21, 28, 9 },
							{ 40, 0.2444, 11, nil, nil, nil, 22, 6, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 41, 0.7652, 339, 1, 241, 13, 3, 37, 16 },
							{ 40, 0.2348, 104, nil, nil, nil, 4, 61, 15, 23, 32, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 41, 0.9048, 57, nil, nil, nil, 12, 6, 22, 24, 45, 20 },
							{ 40, 0.0952, 6, nil, nil, nil, 4, 6, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 41, 1, 3, nil, nil, nil, 24, 3, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 41, 0.6818, 45, nil, nil, nil, 1, 36, 8 },
							{ 40, 0.3182, 21, nil, nil, nil, 9, 9, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 41, 0.7789, 317, 1, 222, 13, 15, 32, 22, 12, 13, 16 },
							{ 40, 0.2211, 90, nil, nil, nil, 17, 32, 17, 25, 50, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 41, 0.9318, 41, nil, nil, nil, 26, 26, 21 },
							{ 40, 0.0682, 3, nil, nil, nil, 9, 3, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 41, 1, 3, nil, nil, nil, 3, 3, 20 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 41, 0.7333, 33, nil, nil, nil, 7, 26, 9 },
							{ 40, 0.2667, 12, nil, nil, nil, 4, 12, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 41, 0.73, 319, 1, 235, 13, 15, 28, 19, 8, 24, 13 },
							{ 40, 0.27, 118, nil, nil, nil, 16, 74, 18, 17, 34, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 41, 0.9333, 56, nil, nil, nil, 18, 39, 19 },
							{ 40, 0.0667, 4, nil, nil, nil, 4, 4, 16 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 41, 0.7145, 398, 1, 286, 9, 2, 19, 9, 3, 18, 9 },
							{ 40, 0.2855, 159, nil, nil, nil, 4, 92, 9, 5, 55, 9, 6, 12, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 41, 0.7448, 3260, 7, 2354, 16, 3, 316, 16, 8, 214, 13 },
							{ 40, 0.2552, 1117, 9, 351, 13, 10, 613, 20, 11, 127, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 41, 0.8183, 644, 1, 491, 17, 3, 78, 19, 12, 38, 17 },
							{ 40, 0.1817, 143, nil, nil, nil, 13, 86, 20, 14, 54, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 41, 0.9455, 52, nil, nil, nil, 1, 38, 22, 3, 14, 22 },
							{ 40, 0.0545, 3, nil, nil, nil, 4, 3, 23 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.8438, 27, nil, nil, nil, 6, 21, 295928 },
									{ 41, 0.1563, 5, nil, nil, nil, 34, 5, 314356 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 1, 3, nil, nil, nil, 6, 3, 268990 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.7058, 451, 6, 345, 218579, 22, 46, 262512, 36, 19, 235009 },
									{ 41, 0.2942, 188, 1, 154, 266882 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 0.8506, 74, 6, 65, 188752 },
									{ 41, 0.1494, 13, nil, nil, nil, 1, 10, 186862 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 0.7179, 56, nil, nil, nil, 6, 56, 264731 },
									{ 41, 0.2821, 22, nil, nil, nil, 1, 22, 264558 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 40, 1, 7, nil, nil, nil, 6, 7, 285361 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.8438, 27, nil, nil, nil, 6, 21, 295928 },
									{ 41, 0.1563, 5, nil, nil, nil, 34, 5, 314356 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 1, 3, nil, nil, nil, 6, 3, 268990 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.7058, 451, 6, 345, 218579, 22, 46, 262512, 36, 19, 235009 },
									{ 41, 0.2942, 188, 1, 154, 266882 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 0.8506, 74, 6, 65, 188752 },
									{ 41, 0.1494, 13, nil, nil, nil, 1, 10, 186862 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 0.7179, 56, nil, nil, nil, 6, 56, 264731 },
									{ 41, 0.2821, 22, nil, nil, nil, 1, 22, 264558 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 40, 1, 7, nil, nil, nil, 6, 7, 285361 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 40, 1, 34, nil, nil, nil, 32, 25, 266037 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 1, 5, nil, nil, nil, 32, 5, 256468 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 1, 6, nil, nil, nil, 36, 6, 275961 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.8579, 688, 6, 373, 223305, 32, 215, 216664, 37, 36, 237411 },
									{ 41, 0.1421, 114, nil, nil, nil, 1, 83, 261559, 33, 16, 225912 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 0.9357, 131, 6, 80, 200158, 32, 41, 188877 },
									{ 41, 0.0643, 9, nil, nil, nil, 39, 9, 205254 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 0.8714, 122, 6, 79, 257643, 32, 36, 235436 },
									{ 41, 0.1286, 18, nil, nil, nil, 1, 11, 256879 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.8224, 88, nil, nil, nil, 6, 48, 201824, 36, 21, 265444 },
									{ 41, 0.1776, 19, nil, nil, nil, 1, 16, 239267 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 1, 6, nil, nil, nil, 6, 6, 143230 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 1, 16, nil, nil, nil, 6, 12, 254024 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 41, 0.9845, 191, 33, 191, 317741 },
									{ 40, 0.0155, 3, nil, nil, nil, 6, 3, 326873 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 41, 1, 32, nil, nil, nil, 33, 32, 279408 },
								},
							},
							["median"] = {
								["all"] = {
									{ 41, 1, 26, nil, nil, nil, 33, 26, 334297 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 41, 0.7036, 952, 33, 813, 272834, 1, 107, 318920 },
									{ 40, 0.2964, 401, 6, 304, 282916, 22, 44, 299694, 36, 23, 290113 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 41, 0.7076, 196, 33, 182, 248868, 1, 14, 255567 },
									{ 40, 0.2924, 81, 6, 65, 252702 },
								},
							},
							["median"] = {
								["all"] = {
									{ 41, 0.7045, 155, 33, 135, 341045, 1, 20, 341292 },
									{ 40, 0.2955, 65, nil, nil, nil, 6, 57, 337454 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.5577, 58, nil, nil, nil, 6, 45, 281384 },
									{ 41, 0.4423, 46, nil, nil, nil, 1, 21, 324383, 33, 19, 276051 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 41, 0.6, 6, nil, nil, nil, 33, 6, 179499 },
									{ 40, 0.4, 4, nil, nil, nil, 6, 4, 191788 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 0.5294, 9, nil, nil, nil, 6, 9, 297069 },
									{ 41, 0.4706, 8, nil, nil, nil, 33, 5, 300710 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 40, 1, 129, 6, 129, 432753 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 1, 19, nil, nil, nil, 6, 19, 402299 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 1, 23, nil, nil, nil, 6, 23, 454458 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.816, 967, 6, 787, 313516, 36, 44, 342137, 22, 68, 357283 },
									{ 41, 0.184, 218, 1, 144, 350468, 8, 19, 337540, 33, 30, 298431 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 0.8817, 164, 6, 150, 280048 },
									{ 41, 0.1183, 22, nil, nil, nil, 33, 8, 283264, 1, 14, 297050 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 0.9162, 164, 6, 146, 346140 },
									{ 41, 0.0838, 15, nil, nil, nil, 1, 12, 362674 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.8333, 65, nil, nil, nil, 6, 49, 284972 },
									{ 41, 0.1667, 13, nil, nil, nil, 1, 13, 282390 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 1, 10, nil, nil, nil, 6, 7, 239848 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 1, 8, nil, nil, nil, 6, 8, 307755 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.953, 142, 6, 142, 276832 },
									{ 41, 0.047, 7, nil, nil, nil, 33, 7, 325899 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 1, 17, nil, nil, nil, 6, 17, 232790 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 1, 18, nil, nil, nil, 6, 18, 287626 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.816, 102, 6, 66, 285327, 36, 15, 255963 },
									{ 41, 0.184, 23, nil, nil, nil, 1, 23, 254952 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 0.75, 18, nil, nil, nil, 6, 13, 242706 },
									{ 41, 0.25, 6, nil, nil, nil, 1, 6, 219166 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 0.8421, 16, nil, nil, nil, 6, 13, 321273 },
									{ 41, 0.1579, 3, nil, nil, nil, 1, 3, 326089 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.766, 36, nil, nil, nil, 6, 36, 265632 },
									{ 41, 0.234, 11, nil, nil, nil, 35, 11, 258282 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 41, 1, 3, nil, nil, nil, 35, 3, 250171 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.8151, 97, 6, 66, 195022, 36, 12, 180449 },
									{ 41, 0.1849, 22, nil, nil, nil, 1, 19, 207238 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 0.8421, 16, nil, nil, nil, 6, 12, 173848 },
									{ 41, 0.1579, 3, nil, nil, nil, 1, 3, 173404 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 1, 20, nil, nil, nil, 6, 16, 223266 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 40, 1, 116, 6, 113, 244612 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 1, 17, nil, nil, nil, 6, 17, 223782 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 1, 12, nil, nil, nil, 6, 12, 257649 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.8407, 95, 6, 62, 205867, 36, 14, 230222 },
									{ 41, 0.1593, 18, nil, nil, nil, 1, 18, 207109 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 1, 9, nil, nil, nil, 6, 9, 157740 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 0.7273, 16, nil, nil, nil, 6, 12, 231438 },
									{ 41, 0.2727, 6, nil, nil, nil, 1, 6, 224053 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 41, 0.7442, 32, nil, nil, nil, 34, 32, 567481 },
									{ 40, 0.2558, 11, nil, nil, nil, 6, 11, 559233 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 41, 0.7, 7, nil, nil, nil, 34, 7, 530825 },
									{ 40, 0.3, 3, nil, nil, nil, 6, 3, 543166 },
								},
							},
							["median"] = {
								["all"] = {
									{ 41, 0.6667, 6, nil, nil, nil, 34, 6, 585342 },
									{ 40, 0.3333, 3, nil, nil, nil, 6, 3, 583642 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.7719, 897, 6, 735, 438950, 36, 39, 475320, 22, 66, 451847 },
									{ 41, 0.2281, 265, 1, 196, 464663, 8, 21, 462023, 33, 19, 438724 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 0.8446, 163, 6, 148, 414073 },
									{ 41, 0.1554, 30, nil, nil, nil, 1, 24, 433192 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 0.8148, 154, 6, 130, 472769, 22, 14, 500213 },
									{ 41, 0.1852, 35, nil, nil, nil, 1, 27, 494532 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.75, 51, nil, nil, nil, 6, 38, 351868 },
									{ 41, 0.25, 17, nil, nil, nil, 1, 17, 359201 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 1, 6, nil, nil, nil, 6, 6, 301110 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 1, 10, nil, nil, nil, 6, 7, 368127 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 41, 0.8451, 240, 38, 236, 231935 },
									{ 40, 0.1549, 44, nil, nil, nil, 6, 41, 249347 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 41, 1, 40, nil, nil, nil, 38, 40, 202314 },
								},
							},
							["median"] = {
								["all"] = {
									{ 41, 1, 31, nil, nil, nil, 38, 31, 255009 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.7438, 90, 6, 60, 195711 },
									{ 41, 0.2562, 31, nil, nil, nil, 1, 21, 208378 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 1, 7, nil, nil, nil, 6, 7, 114359 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 0.6471, 11, nil, nil, nil, 6, 11, 225247 },
									{ 41, 0.3529, 6, nil, nil, nil, 1, 6, 226943 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.53, 610, 6, 571, 264430, 32, 26, 266037 },
									{ 41, 0.47, 541, 33, 479, 261091, 34, 43, 522769, 35, 15, 257925 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 0.5, 103, nil, nil, nil, 6, 97, 230668 },
									{ 41, 0.5, 103, nil, nil, nil, 33, 91, 219261 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 0.5568, 98, 6, 92, 283735 },
									{ 41, 0.4432, 78, nil, nil, nil, 33, 70, 263823 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 40, 0.7444, 699, 6, 446, 194702, 36, 101, 231554, 37, 45, 223868 },
									{ 41, 0.2556, 240, nil, nil, nil, 1, 156, 196435, 33, 45, 204442, 8, 14, 259271 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 40, 0.7328, 96, nil, nil, nil, 6, 81, 147356 },
									{ 41, 0.2672, 35, nil, nil, nil, 1, 27, 174287 },
								},
							},
							["median"] = {
								["all"] = {
									{ 40, 0.7487, 146, 6, 100, 228778, 36, 18, 245784 },
									{ 41, 0.2513, 49, nil, nil, nil, 1, 34, 230123 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 40, 1, 5, nil, nil, nil, 6, 5, 294082 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 40, 1, 5, nil, nil, nil, 6, 5, 294082 },
								},
							},
						},
					},
				},
			},
		},
		["65"] = {
			["prefix"] = "CEEAAAAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"gZBAmBAA2GzMzMjZmZBmZYZsZmFjmYWmxMzwY2yAwAwGYjlZmZWmtZmZrBAAEwCYGsBMMYGAAzMMjxoB",
				"ALAwMAADWGzMzMjZmZBGDLjNzsYmmYYMzMMmtMAMAsB2YZmZmlZbmZ2aAAABsAMYzAzYGmBAwMDzYMaA",
				"ALAwMAAw2MzMjZMzYxYmZYZwMLmpJGGzMDjZLDADYYDsxyMmZZ2mZmtGAAQALAwmhxMmhZAAMzwMGjGA",
				"ALAwMAAwyAmZWmZmlZMjhFzmZWMTTMLzYmZGjZLDADAbgN2MzAgAAmZWWWaZmhN2GGsBMz2AAMzAwMGjGA",
				"ALAwMAADWGwMz2MzsMjZMsY2MziZaihxMzwY2yAwAwGYjFzMAIAgZmlllWmZYjthBbGYGzAAmZAYGjRDA",
				"gZBAmBAAWGwMzyMzsMjZMsY2MziZaiZxYmZGjZLDADAbgN2MzAgAAmZWWWaZmhN2GGsBMz2AAMzAwMGjGA",
				"ALAwMAAwyAmZ2mZmlZMjhFzmZWMTTMLzYmZGjZLDADAbgN2MzAgAAmZWWWaZmhN2GGsBMz2AAMzAwMGjGA",
				"AbAwMAADWGwMzyMzsMjZMsY2MziZaihxMzwY2yAwMA2AbsYmBABAMzsst0yMDbsNGstBMDDAYmBgZMGNA",
				"ALAwMAAD2GzMzMjZmZBmZYZsZmFjmYYMzMMmtMAMAsB2YbmZmlZbmZ2aAAABsAMYzAzYGmBAwMDzYMaA",
				"ALAwMAAD2GGmZWmZsYMzMsMPwmZWMaiZxYmZYMbZAYAYDsxmZmZZ2mZmtGAAQALsxMYDYmNYGAAzMMjxoB",
				"gZBAmBAAWGwMzyMzsMjZMsY2MziZaiZxYmZGjZLDADAbgNWMzAgAAmZWWWaZmhN2GGsBMz2AAMzAwMGjGA",
				"ALAwMAAw2MzMjZMzYxYmZYZwMLmpJGGzMDjZLDADYYDsx2MmZZ2mZmtGAAQALAwmhxMmhZAAMzwMGjGA",
				"ALAwMAAD2GzMzMjZmZBmZYZsZmFjmYYMzMMmtMAMAsB2YZmZmlZbmZ2aAAABsAMYzAzYGmBAwMDzYMaA",
				"gZBAmBAAWGwMzyMzsMjZMsY2MziZaihxMzMGzWGAGA2AbsZmBABAMzsss0yMDbsNmBbAzYAAmZAYGjRDA",
				"gZBAmBAAWGwMz2MzsMjZMsY2MziZaihxMzMGzWGAGA2AbsZmBABAMzsss0yMDbsNmBbAzYAAmZAYGjRDA",
				"AbAwMAADWGwMzyMzsMjZMsY2MziZaihxMzMGzWGAGA2AbsZmBABAMzsst0yMDbsNmBbAzwAAmZAYGjRDA",
				"gZBAmBAA2GzMzMjZmZBmZYZsZmFjmYWmxMzwY2yAwAwGYjtZmZWmtZmZrBAAEwCYGsBMMYGAAzMMjxoB",
				"ALAwMAAwyAmZ2mZmlZMjhFzmZWMTTMLzYmZGjZLDADAbgNWMzAgAAmZWWWaZmhN2GGsBMz2AAMzAwMGjGA",
				"ALAwMAADWGwMzyMzsMjZMsY2MziZaixMmZGGzWGAGA2AbsZmBABAMzsss0yMDbsxDMYjBzwgBwMDAzYMaA",
				"ALAwAAA2mZmZMjZGLGzMDLDmZxMNxYGzMDjZLDADYYDsxyMmZZ2mZmtGAAQALAwmhxMmhZAAMzwMGjGA",
				"gZBAmBAAWGwMzyMzsMjZMsY2MziZaihxMzMGzWGAGA2AbsZmBABAMzsst0yMDbsNmBbeAYGDAwMDAGjRDA",
				"ALAwMAAD2GGmZWmZsYMzMsMPwmZWMaiZxYmZYMbZAYAYDsxiZmZZ2mZmtGAAQALsxMYDYmNYGAAzMMjxoB",
				"ALAwMAAwyAmZWmZmlZMjhFzmZWMTTMLzYmZGjZLDADAbgNWMzAgAAmZWWWaZmhN2GGsBMz2AAMzAwMGjGA",
				"ALAwMAAwyAmZ2mZmlZMjhFzmZWMTTMLGzMDjZLDADAbgN2MzAgAAmZWWWaZmhN2GGsZgZ2GAgZGAmxY0A",
				"ALAwMAADWGwMzyMzsMjZMsY2MziZaihxMzMGzWGAGA2AbsZmBABAMzsss0yMDbsxMYDYGDMAmZAYGjRDA",
				"ALAwMAADWGzMzMjZmZBGDLjNzsY0EDjZmhxslBgBgNwGLzMzsMbzMzWDAAIgFWYGs5BgZMYGAAzMMjxoB",
				"gZBAmBAAWGwMzyMzsMjZMsY2MziZaiZZGzMzYMbZAYAYDsxiZGAEAwMzyySLzMsx2wgNgZMAAzMAMjxoB",
				"AbAwMAADWGwMzyMzsMjZMsY2MziZaihxMzMGzWGAGA2AbsYmBABAMzsst0yMDbsNmBbAzwAAmZAYGjRDA",
				"ALAwAAA2mZmZMjZGLGzMDLDmZxMNxYGzMDjZLDADYYDsx2MmZZ2mZmtGAAQALAwmZMmhhZAAMzwMGjGA",
				"ALAwMAAwyAmZWmZmlZMjhFzmZWMTTMLGzMDjZLDADAbgNWMzAgAAmZWWWaZmhN2GGsZgZ2GAgZGAmxY0A",
				"gZBAmBAAWGwMz2MzsMjZMsY2MziZaiZZGzMzYMbZAYAYDsxmZGAEAwMzyySLzMsx2wgNgZMAAzMAMjxoB",
				"ALAwMAADWGwMzyMzsMjZMsY2MziZaihxMzwY2yAwAwGYjNzMAIAgZmlllWmZYjNmBbMYGGMAmZAYGjRDA",
				"ALAwMAADWGzMzMjZmZBGDLjNzsYmmYYMzMMmtMAMAsB2YbmZmlZbmZ2aAAABsAMYzAzYGmBAwMDzYMaA",
				"ALAwMAAD2mZGmZWmZsAzMsM2MziRTMMmZGGzWGAGA2AbsNzMzysNzMbNAAgAWYDD2MDmxgZAAMzwMGjGA",
				"ALAwMAAD2GzMzMjZmZBGDLjNzsYmmYYMzMMmtMAMAsB2YZmZmlZbmZ2aAAABsAMYzAzYGmBAwMDzYMaA",
				"ALAwMAAwyAmZWmZmlZMjhFzmZWMTTMmxMzMGzWGAmBwGYjFzMAIAgZmlllWmZYjthhtNgZMAAzMAMjxoB",
				"ALAwMAADWGwMzyMzsMjZMsY2MziZaihxMzwY2yAwAwGYjFzMAIAgZmlllWmZYjNmBbMYGGMAmZAYGjRDA",
				"ALAwMAAwyAmZWmZmlZMjhFzmZWMTTMLGzMzYMbZAYAYDsxiZGAEAwMzyySLzMsx2YGsBMjBAYmBgZMGNA",
				"ALAwMAADWGwMzyMzsMjZMsY2MziZaihxMzMGzWGAGA2AbsYmBABAMzsss0yMDbsxMYDYGDMAmZAYGjRDA",
				"ALAwMAAwyAmZWmZmlZMjhFzmZWMTTMLGzMzYMbZAYAYDsxiZGAEAwMzy2SLzMsx2YGsBMjBAYmBgZMGNA",
				"ALAwMAAw2MzMjZMzgZGzYWGMzyMaihxMzwY2yAwAG2AbsMMzysNzMbNAAgAWAgNDjZMDzAAYmhZMGNA",
				"ALAwMAAw2MzMjZMzYxYmZYZwMLzoJGGzMDjZLDADYYDsxyMmZZ2mZmtGAAQALAwmhxMmhZAAMzwMGjGA",
				"ALAwAAA2mZmZMjZGMzYGzygZWMTTMmxMzwY2yAwAG2AbsMMzysNzMbNAAgAWAgNDjZMDzAAYmhZMGNA",
				"gZBAmBAAWGwMzyMzsMjZMsY2MziZaihxMzMGzWGAGA2AbsYmBABAMzsss0yMDbsNmBbAzYAAmZAYGjRDA",
				"ALAwMAAw2MzMjZWmZsYMmhlBzsYmmYYMzMMmtMAMghNwmZZGzsMbzMzWDAAIgFAYzwYGDmBAwMDzYMaA",
				"ALAwMAAw2MzMjZMzYxwMDLDmZxMNxwYmZYMbZAYADbgNWmxMLz2Mzs1AAACYhFAbGGzYGmBAwMDzYMaA",
				"ALAwMAAwyMzMjZMzYxYmZYZwMLmpJGGzMDjZLDADYYDsxyMmZZ2mZmtGAAQALAwmhxMmhZAAMzwMGjGA",
				"AbAwMAAw2MzMjZ2mZsYMzMsMYmFz0EDjZmhxslBgBMsB2YZGDACAYmZZZptZG2AgNDjZMDDAzMAMjxoB",
				"ALAwMAAw2AmZWmZmlZMjhFzmZWMTTMLzYmZGjZLDADAbgN2MzAgAAmZWWWaZmhN2GGsBMz2AAMzAwMGjGA",
				"ALAwAAAWGzMjZMzMbMGjZZsNzsYmmYMjZmhxslBgBMsB2YZGzsMbzMzWDAAIgFAYzwYGzAAAmZYGjRDA",
			},
			["heroTrees"] = {
				["49"] = {
					["name"] = "Lightsmith",
					["slug"] = "lightsmith",
				},
				["50"] = {
					["name"] = "Herald of the Sun",
					["slug"] = "herald-of-the-sun",
				},
			},
			["weaponConfigOrder"] = {
				"all",
				"4",
				"3",
				"5",
			},
			["weaponConfigs"] = {
				["3"] = {
					["label"] = "2H",
					["shape"] = "two-hand",
				},
				["4"] = {
					["label"] = "1H + Shield",
					["shape"] = "one-hand-shield",
				},
				["5"] = {
					["label"] = "1H + Off-Hand",
					["shape"] = "one-hand-offhand",
				},
			},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.553, 73, nil, nil, nil, 35, 3, 9, 1, 31, 8, 2, 22, 8 },
							{ 49, 0.447, 59, nil, nil, nil, 4, 59, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.7598, 1645, 36, 1567, 22, 8, 24, 23, 37, 28, 22 },
							{ 50, 0.2402, 520, 9, 294, 18, 2, 79, 13, 22, 32, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.8778, 955, 36, 923, 22, 8, 14, 23 },
							{ 50, 0.1222, 133, nil, nil, nil, 22, 12, 20, 9, 100, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 0.9771, 513, 36, 502, 23 },
							{ 50, 0.0229, 12, nil, nil, nil, 9, 12, 20 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 49, 0.52, 65, nil, nil, nil, 4, 65, 9 },
							{ 50, 0.48, 60, nil, nil, nil, 22, 3, 9, 2, 24, 8, 13, 24, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.7637, 1716, 11, 1630, 23, 18, 15, 23, 28, 34, 22 },
							{ 50, 0.2363, 531, 9, 297, 18, 2, 72, 14, 12, 55, 19 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.8767, 1017, 23, 991, 22, 28, 17, 22 },
							{ 50, 0.1233, 143, nil, nil, nil, 34, 3, 21, 10, 18, 20, 9, 88, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 0.9839, 613, 23, 610, 22 },
							{ 50, 0.0161, 10, nil, nil, nil, 13, 10, 21 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.6098, 75, nil, nil, nil, 3, 10, 9, 1, 31, 8, 2, 25, 8 },
							{ 49, 0.3902, 48, nil, nil, nil, 30, 48, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.7335, 1569, 38, 1490, 22, 39, 16, 23, 40, 32, 21 },
							{ 50, 0.2665, 570, 9, 315, 17, 2, 71, 13, 22, 32, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.8448, 942, 38, 917, 22, 40, 19, 21 },
							{ 50, 0.1552, 173, nil, nil, nil, 10, 17, 20, 13, 115, 18, 2, 13, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 0.9796, 528, 38, 528, 22 },
							{ 50, 0.0204, 11, nil, nil, nil, 13, 11, 21 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.5897, 69, nil, nil, nil, 1, 28, 9, 2, 25, 8 },
							{ 49, 0.4103, 48, nil, nil, nil, 4, 45, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.7663, 1889, 11, 1787, 23, 18, 14, 24, 19, 24, 22 },
							{ 50, 0.2337, 576, 9, 319, 18, 2, 77, 12, 20, 54, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.8827, 1144, 11, 1113, 23, 21, 19, 22 },
							{ 50, 0.1173, 152, 9, 102, 19, 22, 27, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 0.9841, 683, 23, 678, 23 },
							{ 50, 0.0159, 11, nil, nil, nil, 9, 11, 20 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.5812, 68, nil, nil, nil, 1, 31, 9, 2, 24, 8 },
							{ 49, 0.4188, 49, nil, nil, nil, 30, 49, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.7561, 1665, 6, 1584, 22, 31, 22, 24, 16, 28, 21 },
							{ 50, 0.2439, 537, 9, 283, 18, 2, 67, 13, 12, 55, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.8824, 1073, 6, 1029, 22, 21, 18, 21, 32, 12, 21 },
							{ 50, 0.1176, 143, nil, nil, nil, 12, 10, 21, 10, 14, 20, 33, 14, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 0.9844, 630, 4, 610, 22 },
							{ 50, 0.0156, 10, nil, nil, nil, 9, 10, 20 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.5111, 46, nil, nil, nil, 2, 20, 8, 13, 16, 8 },
							{ 49, 0.4889, 44, nil, nil, nil, 6, 40, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.771, 1754, 6, 1646, 22, 24, 20, 23, 16, 45, 21 },
							{ 50, 0.229, 521, 9, 292, 18, 2, 61, 14, 10, 35, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.868, 1124, 4, 1072, 22, 25, 16, 24, 16, 25, 21 },
							{ 50, 0.132, 171, nil, nil, nil, 10, 17, 21, 12, 15, 20, 9, 109, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 0.9847, 710, 4, 696, 23 },
							{ 50, 0.0153, 11, nil, nil, nil, 9, 6, 21 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.5714, 44, nil, nil, nil, 26, 5, 9, 13, 17, 8, 2, 16, 8 },
							{ 49, 0.4286, 33, nil, nil, nil, 4, 30, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.7327, 1510, 27, 1419, 22, 28, 39, 22, 19, 31, 21 },
							{ 50, 0.2673, 551, 9, 290, 17, 2, 70, 13, 29, 63, 19 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.8632, 896, 27, 867, 22, 28, 17, 23 },
							{ 50, 0.1368, 142, nil, nil, nil, 22, 21, 20, 9, 95, 19, 29, 15, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 0.9906, 527, 27, 527, 22 },
							{ 50, 0.0094, 5, nil, nil, nil, 9, 5, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.5682, 50, nil, nil, nil, 13, 19, 9, 2, 18, 8 },
							{ 49, 0.4318, 38, nil, nil, nil, 4, 38, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.7494, 1764, 14, 1680, 22, 15, 20, 22, 16, 28, 21 },
							{ 50, 0.2506, 590, 9, 332, 17, 2, 88, 13, 10, 39, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.8767, 1003, 6, 980, 22, 16, 12, 21 },
							{ 50, 0.1233, 141, nil, nil, nil, 17, 95, 20, 10, 18, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 0.9766, 585, 4, 581, 22 },
							{ 50, 0.0234, 14, nil, nil, nil, 10, 4, 21 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["3"] = {
							{ 50, 1, 3, nil, nil, nil, 2, 3, 8 },
						},
						["4"] = {
							{ 50, 0.5344, 551, 1, 211, 9, 2, 171, 8, 3, 68, 9 },
							{ 49, 0.4656, 480, 4, 453, 9, 5, 18, 9 },
						},
						["all"] = {
							{ 50, 0.536, 559, 1, 213, 9, 2, 176, 8, 3, 69, 9 },
							{ 49, 0.464, 484, 4, 456, 9, 5, 19, 9 },
						},
					},
					["10-99"] = {
						["4"] = {
							{ 49, 0.7624, 15259, 6, 14072, 22, 7, 222, 24, 8, 406, 23 },
							{ 50, 0.2376, 4755, 9, 2457, 18, 10, 310, 18, 3, 502, 14 },
						},
						["5"] = {
							{ 50, 1, 4, nil, nil, nil, 1, 4, 14 },
						},
						["all"] = {
							{ 49, 0.7617, 15273, 6, 14086, 22, 7, 222, 24, 8, 406, 23 },
							{ 50, 0.2383, 4777, 9, 2472, 18, 10, 310, 18, 3, 503, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.8728, 9562, 11, 9020, 23, 7, 90, 24, 8, 215, 23 },
							{ 50, 0.1272, 1393, 9, 803, 19, 10, 144, 20, 12, 130, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 0.9738, 5650, 6, 5481, 23, 7, 67, 24, 8, 56, 23 },
							{ 50, 0.0262, 152, nil, nil, nil, 9, 98, 21, 10, 36, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 150, 3, 140, 292629 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 23, nil, nil, nil, 3, 20, 268899 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 31, nil, nil, nil, 3, 31, 302700 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9207, 1022, 3, 869, 247168, 47, 14, 249725, 13, 39, 304530 },
									{ 49, 0.0793, 88, nil, nil, nil, 4, 88, 252821 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9722, 140, 3, 128, 196983 },
									{ 49, 0.0278, 4, nil, nil, nil, 4, 4, 219611 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9521, 179, 3, 163, 264632 },
									{ 49, 0.0479, 9, nil, nil, nil, 30, 9, 270118 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 11, nil, nil, nil, 3, 11, 286787 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 150, 3, 140, 292629 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 23, nil, nil, nil, 3, 20, 268899 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 31, nil, nil, nil, 3, 31, 302700 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9207, 1022, 3, 869, 247168, 47, 14, 249725, 13, 39, 304530 },
									{ 49, 0.0793, 88, nil, nil, nil, 4, 88, 252821 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9722, 140, 3, 128, 196983 },
									{ 49, 0.0278, 4, nil, nil, nil, 4, 4, 219611 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9521, 179, 3, 163, 264632 },
									{ 49, 0.0479, 9, nil, nil, nil, 30, 9, 270118 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 11, nil, nil, nil, 3, 11, 286787 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["3"] = {
									{ 50, 1, 4, nil, nil, nil, 45, 4, 284784 },
								},
								["4"] = {
									{ 50, 1, 194, 3, 159, 273201 },
								},
								["all"] = {
									{ 50, 1, 198, 3, 159, 273201 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 26, nil, nil, nil, 3, 26, 255186 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 41, nil, nil, nil, 3, 33, 281948 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9613, 1414, 3, 1228, 233249, 13, 36, 258004, 41, 46, 218701 },
									{ 49, 0.0387, 57, nil, nil, nil, 4, 57, 248487 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 240, 3, 236, 205212 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9746, 269, 3, 252, 262374 },
									{ 49, 0.0254, 7, nil, nil, nil, 4, 7, 256010 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 131, 3, 114, 195109 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 18, nil, nil, nil, 3, 18, 143882 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 16, nil, nil, nil, 3, 16, 258231 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["3"] = {
									{ 50, 1, 4, nil, nil, nil, 45, 4, 308051 },
								},
								["4"] = {
									{ 50, 1, 130, 3, 110, 322400 },
								},
								["all"] = {
									{ 50, 1, 134, 3, 110, 322400 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 12, nil, nil, nil, 3, 12, 299848 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 20, nil, nil, nil, 3, 17, 333401 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9584, 1430, 3, 1254, 302089, 42, 17, 270653, 13, 36, 351578 },
									{ 49, 0.0416, 62, nil, nil, nil, 4, 62, 310915 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 219, 3, 216, 265516 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9542, 271, 3, 254, 342151 },
									{ 49, 0.0458, 13, nil, nil, nil, 4, 13, 342718 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 119, 3, 102, 278268 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 15, nil, nil, nil, 3, 15, 199358 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 25, nil, nil, nil, 3, 25, 298277 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9903, 614, 3, 540, 432471, 42, 21, 432161 },
									{ 49, 0.0097, 6, nil, nil, nil, 44, 6, 462313 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 101, 3, 101, 404154 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 112, 3, 107, 455648 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9546, 2838, 3, 2478, 325896, 13, 59, 334310, 42, 28, 301655 },
									{ 49, 0.0454, 135, 4, 132, 339063 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9846, 510, 3, 464, 296806, 13, 12, 299833 },
									{ 49, 0.0154, 8, nil, nil, nil, 4, 8, 298815 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9797, 530, 3, 505, 360366 },
									{ 49, 0.0203, 11, nil, nil, nil, 11, 11, 365018 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 115, 3, 101, 288297 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 13, nil, nil, nil, 3, 13, 230102 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 14, nil, nil, nil, 3, 14, 311004 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["3"] = {
									{ 50, 1, 5, nil, nil, nil, 45, 5, 260320 },
								},
								["4"] = {
									{ 50, 1, 306, 3, 266, 269577, 42, 14, 250445 },
								},
								["all"] = {
									{ 50, 1, 311, 3, 266, 269577, 42, 14, 250445 },
								},
							},
							["fast"] = {
								["3"] = {
									{ 50, 1, 3, nil, nil, nil, 45, 3, 256967 },
								},
								["4"] = {
									{ 50, 1, 47, nil, nil, nil, 3, 44, 239615 },
								},
								["all"] = {
									{ 50, 1, 50, nil, nil, nil, 3, 44, 239615 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 48, nil, nil, nil, 3, 42, 283657 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["3"] = {
									{ 50, 1, 3, nil, nil, nil, 3, 3, 278982 },
								},
								["4"] = {
									{ 50, 0.9683, 1957, 3, 1654, 239035, 13, 68, 253819, 47, 35, 249322 },
									{ 49, 0.0317, 64, nil, nil, nil, 4, 64, 240700 },
								},
								["all"] = {
									{ 50, 0.9626, 1983, 3, 1670, 239129, 13, 72, 257178, 47, 37, 249558 },
									{ 49, 0.0374, 77, nil, nil, nil, 4, 77, 260608 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9794, 333, 3, 312, 212172 },
									{ 49, 0.0206, 7, nil, nil, nil, 4, 7, 210712 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9864, 363, 3, 334, 279596 },
									{ 49, 0.0136, 5, nil, nil, nil, 4, 5, 276571 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 142, 3, 126, 295158 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 26, nil, nil, nil, 3, 26, 242474 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 20, nil, nil, nil, 3, 20, 332797 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["3"] = {
									{ 50, 1, 5, nil, nil, nil, 45, 5, 263376 },
								},
								["4"] = {
									{ 50, 1, 292, 3, 254, 263754, 42, 13, 251739 },
								},
								["all"] = {
									{ 50, 1, 297, 3, 254, 263754, 42, 13, 251739 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 51, nil, nil, nil, 3, 45, 241578 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 49, nil, nil, nil, 3, 41, 273662 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9644, 1978, 3, 1668, 214607, 13, 69, 226557, 47, 36, 211583 },
									{ 49, 0.0356, 73, nil, nil, nil, 4, 73, 207120 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9733, 328, 3, 303, 193174 },
									{ 49, 0.0267, 9, nil, nil, nil, 4, 9, 191081 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9814, 370, 3, 331, 240986 },
									{ 49, 0.0186, 7, nil, nil, nil, 4, 7, 227823 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 129, 3, 116, 210503 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 22, nil, nil, nil, 3, 22, 180009 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 23, nil, nil, nil, 3, 23, 234004 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["3"] = {
									{ 50, 1, 5, nil, nil, nil, 45, 5, 267823 },
								},
								["4"] = {
									{ 50, 0.9901, 603, 3, 516, 246084, 42, 20, 241691 },
									{ 49, 0.0099, 6, nil, nil, nil, 44, 6, 280621 },
								},
								["all"] = {
									{ 50, 0.9902, 608, 3, 516, 246084, 42, 20, 241691 },
									{ 49, 0.0098, 6, nil, nil, nil, 44, 6, 280621 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 95, 3, 91, 223624 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 98, 3, 81, 264559 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["3"] = {
									{ 50, 1, 5, nil, nil, nil, 3, 5, 276990 },
								},
								["4"] = {
									{ 50, 0.9591, 2976, 3, 2531, 223322, 13, 104, 240169, 47, 30, 247815 },
									{ 49, 0.0409, 127, 4, 118, 229849 },
								},
								["all"] = {
									{ 50, 0.956, 3001, 3, 2541, 223313, 13, 108, 240169, 47, 35, 248151 },
									{ 49, 0.044, 138, 4, 129, 229849 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9796, 528, 3, 482, 207260, 42, 12, 186157, 9, 16, 204440 },
									{ 49, 0.0204, 11, nil, nil, nil, 4, 11, 207201 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9528, 545, 3, 480, 249017, 13, 26, 248748 },
									{ 49, 0.0472, 27, nil, nil, nil, 4, 27, 249792 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9753, 158, 3, 136, 226100, 13, 14, 236369 },
									{ 49, 0.0247, 4, nil, nil, nil, 4, 4, 197618 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 16, nil, nil, nil, 3, 16, 143679 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 30, nil, nil, nil, 3, 30, 231699 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["3"] = {
									{ 50, 1, 3, nil, nil, nil, 45, 3, 555586 },
								},
								["4"] = {
									{ 50, 1, 580, 3, 514, 569665, 42, 17, 571241 },
								},
								["all"] = {
									{ 50, 1, 589, 3, 519, 569684, 42, 17, 571241 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 102, 3, 94, 535830 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 74, 3, 70, 587273 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9551, 2594, 3, 2268, 446383, 13, 54, 446193, 47, 23, 454377 },
									{ 49, 0.0449, 122, nil, nil, nil, 4, 119, 477247 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9902, 406, 3, 377, 427347, 13, 12, 438175 },
									{ 49, 0.0098, 4, nil, nil, nil, 4, 4, 426609 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9895, 472, 3, 439, 476407 },
									{ 49, 0.0105, 5, nil, nil, nil, 4, 5, 477840 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 110, 3, 101, 344711 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 11, nil, nil, nil, 3, 11, 211401 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 10, nil, nil, nil, 3, 10, 367636 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["3"] = {
									{ 50, 1, 5, nil, nil, nil, 45, 5, 233165 },
								},
								["4"] = {
									{ 50, 0.9904, 309, 3, 261, 248327, 42, 14, 225093 },
									{ 49, 0.0096, 3, nil, nil, nil, 44, 3, 250959 },
								},
								["all"] = {
									{ 50, 0.9905, 314, 3, 261, 248327, 42, 14, 225093 },
									{ 49, 0.0095, 3, nil, nil, nil, 44, 3, 250959 },
								},
							},
							["fast"] = {
								["3"] = {
									{ 50, 1, 3, nil, nil, nil, 45, 3, 230094 },
								},
								["4"] = {
									{ 50, 1, 44, nil, nil, nil, 3, 37, 218179 },
								},
								["all"] = {
									{ 50, 1, 47, nil, nil, nil, 3, 37, 218179 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 43, nil, nil, nil, 3, 34, 258914 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["3"] = {
									{ 50, 1, 3, nil, nil, nil, 2, 3, 172627 },
								},
								["4"] = {
									{ 50, 0.9664, 2016, 3, 1702, 207634, 13, 64, 231790, 47, 32, 226719 },
									{ 49, 0.0336, 70, nil, nil, nil, 4, 64, 198670 },
								},
								["all"] = {
									{ 50, 0.9626, 2034, 3, 1709, 207317, 13, 66, 232345, 47, 36, 226719 },
									{ 49, 0.0374, 79, nil, nil, nil, 4, 73, 196888 },
								},
							},
							["fast"] = {
								["3"] = {
									{ 50, 1, 3, nil, nil, nil, 2, 3, 172627 },
								},
								["4"] = {
									{ 50, 0.9691, 251, 3, 225, 171009 },
									{ 49, 0.0309, 8, nil, nil, nil, 4, 8, 168146 },
								},
								["all"] = {
									{ 50, 0.9698, 257, 3, 228, 171123 },
									{ 49, 0.0302, 8, nil, nil, nil, 4, 8, 168146 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9828, 401, 3, 367, 224953, 1, 12, 236075 },
									{ 49, 0.0172, 7, nil, nil, nil, 4, 7, 221829 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 138, 3, 124, 179763 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 19, nil, nil, nil, 3, 19, 109551 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 25, nil, nil, nil, 3, 25, 214529 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["3"] = {
									{ 50, 1, 34, nil, nil, nil, 45, 34, 236235 },
								},
								["4"] = {
									{ 50, 0.9934, 3322, 3, 2810, 253679, 42, 124, 227807, 43, 63, 254548 },
									{ 49, 0.0066, 22, nil, nil, nil, 44, 22, 250959 },
								},
								["all"] = {
									{ 50, 0.9935, 3361, 3, 2813, 253679, 42, 124, 227807, 43, 65, 254619 },
									{ 49, 0.0065, 22, nil, nil, nil, 44, 22, 250959 },
								},
							},
							["fast"] = {
								["3"] = {
									{ 50, 1, 11, nil, nil, nil, 45, 11, 233165 },
								},
								["4"] = {
									{ 50, 1, 558, 3, 503, 231544, 42, 24, 224840, 46, 14, 226950 },
								},
								["all"] = {
									{ 50, 1, 570, 3, 504, 231544, 42, 24, 224840, 46, 14, 226950 },
								},
							},
							["median"] = {
								["3"] = {
									{ 50, 1, 9, nil, nil, nil, 45, 9, 271559 },
								},
								["4"] = {
									{ 50, 0.9868, 596, 3, 508, 268501, 42, 28, 258400, 43, 17, 278749 },
									{ 49, 0.0132, 8, nil, nil, nil, 44, 8, 262183 },
								},
								["all"] = {
									{ 50, 0.987, 606, 3, 509, 268551, 42, 28, 258400, 43, 17, 278749 },
									{ 49, 0.013, 8, nil, nil, nil, 44, 8, 262183 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["3"] = {
									{ 50, 1, 28, nil, nil, nil, 3, 17, 255135 },
								},
								["4"] = {
									{ 50, 0.9559, 18023, 3, 15111, 217263, 13, 487, 234351, 47, 222, 234908 },
									{ 49, 0.0441, 831, 4, 769, 216686, 48, 17, 236444, 49, 29, 202152 },
								},
								["all"] = {
									{ 50, 0.9526, 18170, 3, 15187, 217168, 13, 509, 234351, 47, 235, 237058 },
									{ 49, 0.0474, 904, 4, 842, 216686, 48, 17, 236444, 49, 29, 202152 },
								},
							},
							["fast"] = {
								["3"] = {
									{ 50, 1, 4, nil, nil, nil, 2, 4, 172627 },
								},
								["4"] = {
									{ 50, 0.9747, 3159, 3, 2754, 199473, 42, 59, 173885, 13, 77, 207532 },
									{ 49, 0.0253, 82, nil, nil, nil, 4, 82, 190916 },
								},
								["all"] = {
									{ 50, 0.9736, 3172, 3, 2763, 199439, 42, 59, 173885, 13, 77, 207532 },
									{ 49, 0.0264, 86, nil, nil, nil, 4, 86, 190916 },
								},
							},
							["median"] = {
								["3"] = {
									{ 50, 1, 4, nil, nil, nil, 3, 4, 253197 },
								},
								["4"] = {
									{ 50, 0.9616, 3684, 3, 3182, 243687, 13, 96, 246044, 50, 28, 243687 },
									{ 49, 0.0384, 147, nil, nil, nil, 4, 141, 241921 },
								},
								["all"] = {
									{ 50, 0.9579, 3705, 3, 3193, 243761, 13, 100, 243964, 50, 28, 243687 },
									{ 49, 0.0421, 163, nil, nil, nil, 4, 157, 241530 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9837, 1088, 3, 922, 192486, 13, 68, 201535, 2, 36, 203541 },
									{ 49, 0.0163, 18, nil, nil, nil, 4, 18, 202813 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 170, 3, 160, 129317 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 205, 3, 177, 234624, 13, 15, 236209 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 68, nil, nil, nil, 3, 60, 280356 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 8, nil, nil, nil, 3, 8, 271637 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 7, nil, nil, nil, 3, 7, 291581 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9617, 2608, 3, 2240, 244813, 13, 79, 261812, 41, 61, 210543 },
									{ 49, 0.0383, 104, nil, nil, nil, 4, 101, 255826 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9896, 478, 3, 439, 218168 },
									{ 49, 0.0104, 5, nil, nil, nil, 4, 5, 238974 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9627, 491, 3, 442, 265209, 13, 12, 268220 },
									{ 49, 0.0373, 19, nil, nil, nil, 4, 19, 262827 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 39, nil, nil, nil, 3, 39, 207468 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 6, nil, nil, nil, 3, 6, 162120 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 3, nil, nil, nil, 3, 3, 220361 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 68, nil, nil, nil, 3, 60, 280356 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 8, nil, nil, nil, 3, 8, 271637 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 7, nil, nil, nil, 3, 7, 291581 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9617, 2608, 3, 2240, 244813, 13, 79, 261812, 41, 61, 210543 },
									{ 49, 0.0383, 104, nil, nil, nil, 4, 101, 255826 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9896, 478, 3, 439, 218168 },
									{ 49, 0.0104, 5, nil, nil, nil, 4, 5, 238974 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9627, 491, 3, 442, 265209, 13, 12, 268220 },
									{ 49, 0.0373, 19, nil, nil, nil, 4, 19, 262827 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 39, nil, nil, nil, 3, 39, 207468 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 6, nil, nil, nil, 3, 6, 162120 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 3, nil, nil, nil, 3, 3, 220361 },
								},
							},
						},
					},
				},
			},
		},
		["66"] = {
			["prefix"] = "CIEAAAAAAAAAAAAAAAAAAAAAAs",
			["builds"] = {
				"ZYWGzYmZmZWWGjZZWmlZMAADAAAAAAaamZZmxMDDbtBgBGwMYDAAgAMzsst0yMjFLLMDgBzshBAzMAYmBZsA",
				"ZsNLjZMjZmZZbMmlZZWmxAAMAAAAAAopZGmxMDjZrNAMwAmBbDAAgAMzstt0yMjFLLYAAzwYAwMDAzMDyYB",
				"ZsMLjZMzMzMLbjxsMmlZMAADAAAAAAaamhZMzwY2aDADMgZw2AAAIAzMLbLtMzYxyCGAMmhxAgZGAMzgMWA",
				"ZeAzyYGzYmZWWGjZZWmlZMAADAAAAAAaamhZMzwY2aDADMgZw2AAAzMtNzsMDQgNLLYAAzwYAAWmBMzMIjF",
				"ZsMLjZMzMzMLbjxsMmlZMAAAAAAAAQTzMMjZGGzWbAYgBMD2GAAYmptZmlZACsZZBDAGzwYAAWmBMzMIjF",
				"ZYWGzYmZmZWWGjZZWmlZMAADAAAAAAaamhZMzwY2aDADMgZw2AAAzMtNzsMDQgNLLYAAzwYAAWmBMzMIjF",
				"ZYWGzYmZmZW2GjZZWmlZMAADAAAAAAaamZZmxMDjHYrNAMwAGYDAAgAMzsst0yMjFLLMDgBzshBAzMAYmBZsA",
				"ZYWGzYmZmZWWGjZZWmlZMAADAAAAAAaamZZmxMDjHYrNAMwAmBbAAAEgZmltlWmZsYZhZAAzshBAzMAYmBZsA",
				"ZYWGzMzMzMWWGjZZMLzYAAGAAAAAA00MzyMjZGGzWbAYgBA2AAAIAzMLbLtMzYxyCzAYwMMGAMzAgZGkxC",
				"ZYWGzYmZmZWWGjZZWmlZMAADAAAAAAaamZZmxMDjHYrNAMwAGYDAAgAMzsst0yMjFLLMDgBzshBAzMAYmBZsA",
				"ZYWGzYmZmZW2GjZZWmlZMAADAAAAAAaamZZmxMDDbtBgBGwMYDAAgAMzsst0yMjFLLMDgBzshBAzMAYmBZsA",
				"ZeAzyYGzYmZWWGjZZWmlZMAADAAAAAAaamhZMzwY2aDADMgZw2AAAzMtNzsMDQgNLLYAAzwYAAWmBMzMIjN",
				"ZYWGzYmZmZW2GjZZWmlZMAADAAAAAAaamZZmxMDjHYrNAMwAGYDAAgAMzsst0yMjFLLMDAGzshBAzMAYmBZsA",
				"ZYWGzYmZmZWWGjZZWmlZMAADAAAAAAaamZZmxMzYYrNAMwAGYDAAgAMzsst0yMjFLLMDgBzshBAzMAYmBZsA",
				"ZeAzyYGzYmZWWGjZZWmlZMAADAAAAAAaamhZMzwY2aDADMgZw2AAAIAzMbbLtMzYxyCGAwMMGAMzAwMzgMWA",
				"ZYWGzYmZmZW2GjZZWmlZMAADAAAAAAaamZZmxMDjHYrNAMwAmBbAAAEgZmltlWmZsYZhZAAzshBAzMAYmBZsA",
				"ZYWGzYmZmZWWGjZZWmlZMAADAAAAAAaamZZmxMDDbtBgBGwMYDAAgAMzsst0yMjFLLYAMYmNjBAzMAYmBZsA",
				"ZYWGz8AzMzMzyyYMLjZZGDAwAAAAAAgmmZWmZMzwY2aDADMgB2AAAIAzMLbLtMzYxyCGADmhxAgZGAMzgMWA",
				"ZYWGzYmZmZW2GjZZWmlZMAADAAAAAAaamZZmxMDjZrNAMwAmBbAAAEgZmltlWmZsYZBDAYGGDAmZAwMDyYB",
				"ZYWGzYmZmZW2GjZZWmlZMAADAAAAAAaamZZmxMDDbtBgBGwMYDAAgAMzsst0yMjFLLYAMYmNjBAzMAYmBZsA",
				"ZYWGz8AzMzMzyyYMLjZZGDAwAAAAAAgmmZWmZMzwY2aDADMgB2AAAIAzMLbLtMzYxyCzAAmhxAgZGAMzgMWA",
				"ZYWGzYmZmZW2GjZZWmlZMAADAAAAAAaamxMjZGGzWbAYgBMwGAAABYmZZbplZGLWWYGADmhxAgZGAMzgMWA",
				"ZsNLjZMzMzMLLjxYWmlZMAADAAAAAAaamZZmxMDjZrNAMwAGYDAAgAMzsst0yMjFLLMDAYmNMAYmBAzMIjF",
				"NDzy8Az8AzYmZ2WGDLzilZMAAAAAAAAQTzMMjZGGzWbAYADMD2GAAABYmZZbplZGLW2YGAMmhxAgZGAMzgMWA",
				"NDzyYmZmZmx2yYYZMLzYAAGAAAAAAkmZWmZMzwY2aDADMgZw2AAAIAzMLbLtMzYxyGGAjxMMGAMzAADkxC",
				"NDzyYmHYmZmx2yYMLzithBAYAAAAAAQamZxMmZYMbtBgBMwMYbAAAEgZmttlWmZsYZjZAwYGGDAmZAwMDyYB",
				"NzYWmZYGzM2WGDLzithBAYAAAAAAQamZxMmZGjZrNAMgBMYbAAgZm2mZWmBIwmlNmBAjZYMAAbzAMzgM2A",
				"NDzyMzMzMzMsMGWGWmxAAMAAAAAAopZmlZGzMjZmt2AwAAzgNAAACwMzy2SLzMWsthBwgZYMAYmBAGIjF",
				"NDz2YGzMzMz2yYMLzilZMAAAAAAAAQamZZmxMDjZrNAMwAmBbAAAEgZmttlWmZsYZjZAegxYYGDAmZAgByYB",
				"NDzy8Az8AzMzM2WGDLzilZMAADAAAAAAaamxMjZGGzWbAYAgB2AAAIAzMLbLtMzYxyGzAYwMMzAgZGAMzgMWA",
				"ZYWGzYmZmZ2WGjZZWmlZMAADAAAAAASzMLzMmBzMbtBgBGgBbAAAEgZmltlWmZsYZhZAegBzwYAwMDAjByYB",
				"NDzyYmHYGzMz2yYYZWmlZMAAAAAAAAQTzMMjZGGzWbAYADMD2GAAABYmZZbplZGLW2YGAMmhxAgZGAMzgMWA",
				"NDzyMzMzMzMsMGWGWmxAAMAAAAAAINzsMzYmZMzs1GAGAYGsBAAQAmZW2WaZmxitNmBwgZYMAYmBAGIjF",
				"NzYWmZmZGzMswwywywAAMAAAAAAopZGzMmZYMbBADMgZwGAAABYmZZbplZGL22YGADmhZGAMzAgZGkxC",
				"NDzyYmHYmZmx2yYMLzilhBAYAAAAAAQTzMLzMmZGjZrNAMAwAbAAAEgZmttlWmZsYbjZAwYGGDAmZAwMDyYB",
				"ZYWGzYmZmZWWGjZZWmlZMAADAAAAAAaamZZmxMDjHYrNAMAwMYbAAAEgZmltlWmZsYZhZAAzshBAzMAYmBZsA",
				"NDzyYGzMzMz2yYMLzilZMAADAAAAAAaamhZMzwY2aDADMgZw2AAAIAzMLbLtMzYxyGGAMmhxAgZGAMzgMWA",
				"ZYWmHYmHYmZmx2yYMLzilhBAYAAAAAAQTzMLzMmBjZrNAMwAGYDAAgAMzsst0yMjFLbMDgxYGGDAmZAwMDyYB",
				"NDj5BmxMzMjtlxYWmFLDDAAAAAAAA00MzyMjZmxY2aDADMgB2AAAIAzMLLLtMzYxyGzAYwMMzAgZGAMzgMWA",
				"ZYWGzYmZmZ2WGjZZWmlZMAAAAAAAAQamxMjZmxY2aDADYgB2AAAIAzMLLLtMzYxyCzAYMmhxAgZGAMzgMWA",
				"ZsNLjZMzMzMbLjxsMLWmxAAMAAAAAAopZGzMmZGjZrNAMAwAbAAAEgZmlllWmZsYZhZAAzwMDAmZAwMDyYB",
				"ZYWGzYmZmZ2WGjZZWmlZMAAAAAAAAQamxMjZmxY2aDADYgZwGAAABYmZZbplZGLWWYGwYMmhxAgZGAYgMWA",
				"NDzyMz8AzMzMsMGzywywAAMAAAAAAopZGzMmZYMbtBgBGwMYDAAgAMzsst0yMjFbbYAMYGmZAwMDAmZQGL",
			},
			["heroTrees"] = {
				["48"] = {
					["name"] = "Templar",
					["slug"] = "templar",
				},
				["49"] = {
					["name"] = "Lightsmith",
					["slug"] = "lightsmith",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 49, 0.8417, 117, nil, nil, nil, 1, 48, 9, 3, 20, 9, 2, 26, 8 },
							{ 48, 0.1583, 22, nil, nil, nil, 5, 7, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.8909, 1462, 10, 561, 17, 11, 301, 16, 2, 160, 14 },
							{ 48, 0.1091, 179, 4, 90, 14, 5, 35, 13, 6, 25, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.9425, 377, 1, 189, 18, 22, 91, 21 },
							{ 48, 0.0575, 23, nil, nil, nil, 5, 4, 18, 4, 15, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 1, 31, nil, nil, nil, 16, 9, 22, 17, 22, 21 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 49, 0.8493, 124, nil, nil, nil, 8, 46, 9, 3, 26, 9, 11, 20, 9 },
							{ 48, 0.1507, 22, nil, nil, nil, 5, 6, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.9109, 1605, 1, 602, 16, 11, 335, 15, 2, 150, 14 },
							{ 48, 0.0891, 157, 4, 86, 13, 6, 21, 14, 5, 29, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.97, 420, 1, 219, 19, 20, 93, 21, 21, 12, 21 },
							{ 48, 0.03, 13, nil, nil, nil, 4, 13, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 1, 53, nil, nil, nil, 8, 44, 22 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 49, 0.7877, 115, nil, nil, nil, 8, 40, 9, 2, 29, 9, 3, 20, 9 },
							{ 48, 0.2123, 31, nil, nil, nil, 5, 12, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.8843, 1597, 1, 647, 17, 11, 301, 16, 15, 105, 15 },
							{ 48, 0.1157, 209, 4, 92, 13, 6, 34, 13, 5, 45, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.9696, 446, 1, 230, 18, 23, 17, 22, 16, 97, 20 },
							{ 48, 0.0304, 14, nil, nil, nil, 4, 9, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 1, 24, nil, nil, nil, 17, 18, 23 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 49, 0.8364, 138, nil, nil, nil, 1, 37, 9, 2, 34, 9, 7, 20, 9 },
							{ 48, 0.1636, 27, nil, nil, nil, 5, 12, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.8949, 1942, 8, 793, 19, 15, 119, 16, 11, 380, 15 },
							{ 48, 0.1051, 228, 4, 110, 14, 5, 40, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.9531, 508, 1, 268, 18, 11, 98, 18 },
							{ 48, 0.0469, 25, nil, nil, nil, 12, 3, 19, 4, 14, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 1, 57, nil, nil, nil, 17, 48, 24 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 49, 0.8227, 116, nil, nil, nil, 11, 22, 9, 2, 37, 8, 1, 37, 8 },
							{ 48, 0.1773, 25, nil, nil, nil, 4, 9, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.8977, 1570, 8, 624, 18, 15, 94, 16, 11, 293, 15 },
							{ 48, 0.1023, 179, 4, 88, 14, 5, 28, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.9517, 493, 1, 238, 18, 18, 16, 22, 19, 89, 21 },
							{ 48, 0.0483, 25, nil, nil, nil, 5, 4, 18, 4, 18, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 1, 40, nil, nil, nil, 8, 34, 23 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 49, 0.7883, 108, nil, nil, nil, 11, 11, 9, 1, 36, 8, 2, 28, 8 },
							{ 48, 0.2117, 29, nil, nil, nil, 5, 10, 9, 4, 12, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.8989, 1574, 10, 604, 17, 11, 351, 16, 2, 151, 15 },
							{ 48, 0.1011, 177, 4, 90, 14, 5, 28, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.9612, 471, 1, 215, 18, 7, 122, 20, 9, 18, 20 },
							{ 48, 0.0388, 19, nil, nil, nil, 5, 3, 19, 4, 16, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 1, 61, nil, nil, nil, 9, 7, 23, 16, 27, 22, 8, 27, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 49, 0.8639, 127, nil, nil, nil, 8, 47, 9, 3, 19, 9, 2, 39, 8 },
							{ 48, 0.1361, 20, nil, nil, nil, 4, 7, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.8775, 1497, 1, 607, 16, 15, 91, 16, 11, 298, 15 },
							{ 48, 0.1225, 209, 4, 101, 13, 5, 40, 13, 6, 26, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.9536, 411, 1, 199, 18, 16, 93, 20 },
							{ 48, 0.0464, 20, nil, nil, nil, 4, 13, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 1, 41, nil, nil, nil, 10, 34, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 49, 0.8827, 143, nil, nil, nil, 8, 56, 9, 11, 24, 9, 2, 29, 8 },
							{ 48, 0.1173, 19, nil, nil, nil, 6, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.8889, 1800, 10, 658, 17, 11, 398, 15, 15, 91, 15 },
							{ 48, 0.1111, 225, 4, 119, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.956, 500, 1, 226, 18, 16, 125, 20, 9, 16, 20 },
							{ 48, 0.044, 23, nil, nil, nil, 4, 20, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 1, 30, nil, nil, nil, 17, 14, 23, 16, 16, 22 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 49, 0.833, 1152, 1, 391, 9, 2, 249, 9, 3, 172, 9 },
							{ 48, 0.167, 231, 4, 74, 9, 5, 64, 9, 6, 57, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 49, 0.9004, 15059, 7, 2984, 19, 8, 5582, 18, 9, 760, 17 },
							{ 48, 0.0996, 1666, 4, 784, 14, 5, 280, 13, 6, 234, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 49, 0.9603, 4552, 10, 2035, 19, 11, 955, 18, 3, 109, 18 },
							{ 48, 0.0397, 188, 4, 118, 17, 5, 27, 18, 12, 15, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 49, 1, 465, nil, nil, nil, 13, 132, 23, 14, 291, 22, 9, 18, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 1, 19, nil, nil, nil, 43, 5, 284157 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8648, 371, 25, 43, 229491, 2, 41, 253117, 26, 35, 223705 },
									{ 48, 0.1352, 58, nil, nil, nil, 4, 22, 239103 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.8889, 48, nil, nil, nil, 25, 9, 186862 },
									{ 48, 0.1111, 6, nil, nil, nil, 4, 6, 224428 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.9464, 53, nil, nil, nil, 26, 11, 224574, 1, 15, 263072 },
									{ 48, 0.0536, 3, nil, nil, nil, 4, 3, 251544 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 2, 3, 256205 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 1, 19, nil, nil, nil, 43, 5, 284157 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8648, 371, 25, 43, 229491, 2, 41, 253117, 26, 35, 223705 },
									{ 48, 0.1352, 58, nil, nil, nil, 4, 22, 239103 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.8889, 48, nil, nil, nil, 25, 9, 186862 },
									{ 48, 0.1111, 6, nil, nil, nil, 4, 6, 224428 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.9464, 53, nil, nil, nil, 26, 11, 224574, 1, 15, 263072 },
									{ 48, 0.0536, 3, nil, nil, nil, 4, 3, 251544 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 2, 3, 256205 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 1, 35, nil, nil, nil, 24, 9, 281015 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8306, 500, 25, 67, 232052, 26, 60, 227017, 1, 101, 239480 },
									{ 48, 0.1694, 102, nil, nil, nil, 4, 34, 235294, 27, 27, 225440, 6, 13, 238264 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.7978, 71, nil, nil, nil, 25, 12, 191553, 26, 12, 204420 },
									{ 48, 0.2022, 18, nil, nil, nil, 27, 10, 204365 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.9111, 82, nil, nil, nil, 25, 16, 256680, 26, 13, 262880 },
									{ 48, 0.0889, 8, nil, nil, nil, 4, 5, 265227 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8125, 65, nil, nil, nil, 26, 13, 235124, 1, 15, 181464 },
									{ 48, 0.1875, 15, nil, nil, nil, 27, 7, 183840 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 25, 3, 153229 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 7, nil, nil, nil, 37, 4, 256910 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 1, 49, nil, nil, nil, 38, 18, 329468, 24, 12, 312304 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 24, 3, 302303 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 38, 3, 322168 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8603, 462, 25, 63, 301510, 1, 91, 322935, 26, 48, 309219 },
									{ 48, 0.1397, 75, nil, nil, nil, 4, 24, 318339, 27, 19, 307150, 6, 14, 313265 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.8519, 46, nil, nil, nil, 25, 10, 257495 },
									{ 48, 0.1481, 8, nil, nil, nil, 27, 4, 272960 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.8625, 69, nil, nil, nil, 25, 14, 339782, 26, 12, 339736 },
									{ 48, 0.1375, 11, nil, nil, nil, 4, 4, 342054 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.7821, 61, nil, nil, nil, 26, 13, 300710 },
									{ 48, 0.2179, 17, nil, nil, nil, 4, 7, 352719 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 15, 3, 189645 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 7, nil, nil, nil, 26, 4, 300742 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 1, 87, nil, nil, nil, 29, 36, 431127, 39, 16, 505747 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 6, nil, nil, nil, 29, 6, 400759 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 5, nil, nil, nil, 29, 5, 455116 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8783, 909, 25, 106, 323108, 1, 222, 345574, 26, 84, 333595 },
									{ 48, 0.1217, 126, nil, nil, nil, 4, 46, 332461, 27, 27, 339299, 6, 14, 368824 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.8968, 139, nil, nil, nil, 25, 27, 295831, 1, 33, 302213, 33, 15, 298318 },
									{ 48, 0.1032, 16, nil, nil, nil, 4, 9, 306579 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.8686, 119, nil, nil, nil, 26, 23, 360206, 1, 22, 359297, 25, 17, 360886 },
									{ 48, 0.1314, 18, nil, nil, nil, 27, 8, 363728 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8118, 69, nil, nil, nil, 26, 11, 243950 },
									{ 48, 0.1882, 16, nil, nil, nil, 27, 7, 276302 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 7, nil, nil, nil, 26, 4, 228171 },
								},
							},
							["median"] = {
								["all"] = {
									{ 48, 0.5, 3, nil, nil, nil, 4, 3, 310712 },
									{ 49, 0.5, 3, nil, nil, nil, 26, 3, 306538 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.9464, 53, nil, nil, nil, 28, 13, 253879 },
									{ 48, 0.0536, 3, nil, nil, nil, 27, 3, 363919 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 28, 3, 247692 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.851, 691, 25, 98, 245218, 26, 78, 245028, 1, 139, 261009 },
									{ 48, 0.149, 121, nil, nil, nil, 4, 43, 239793, 27, 32, 234311, 6, 14, 246774 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.8125, 91, nil, nil, nil, 25, 13, 213201, 26, 13, 200824, 1, 14, 224674 },
									{ 48, 0.1875, 21, nil, nil, nil, 4, 11, 225414 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.8671, 124, nil, nil, nil, 1, 39, 279450, 26, 19, 286222, 25, 15, 279459 },
									{ 48, 0.1329, 19, nil, nil, nil, 4, 9, 288547 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8609, 99, nil, nil, nil, 26, 20, 271656, 25, 15, 289368, 1, 22, 308711 },
									{ 48, 0.1391, 16, nil, nil, nil, 27, 8, 330548 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 18, nil, nil, nil, 26, 6, 246898 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 8, nil, nil, nil, 25, 5, 326911 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 1, 56, nil, nil, nil, 24, 7, 256561 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8561, 708, 25, 98, 218581, 26, 76, 220594, 1, 137, 231673 },
									{ 48, 0.1439, 119, nil, nil, nil, 4, 43, 230198, 27, 31, 220287, 6, 15, 214493 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.8679, 92, nil, nil, nil, 25, 15, 196076, 26, 12, 204609, 36, 17, 189311 },
									{ 48, 0.1321, 14, nil, nil, nil, 27, 6, 198354 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.8442, 130, nil, nil, nil, 26, 21, 240805, 25, 16, 243466, 2, 14, 246945 },
									{ 48, 0.1558, 24, nil, nil, nil, 4, 11, 249678 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8091, 89, nil, nil, nil, 26, 16, 183995, 1, 22, 223802 },
									{ 48, 0.1909, 21, nil, nil, nil, 27, 7, 237003 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 13, nil, nil, nil, 26, 6, 181251 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 12, nil, nil, nil, 1, 8, 224076 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.9744, 114, nil, nil, nil, 30, 15, 305888, 33, 16, 247984, 29, 12, 255303 },
									{ 48, 0.0256, 3, nil, nil, nil, 27, 3, 305334 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 34, 3, 234822 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 17, nil, nil, nil, 29, 6, 258814 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8633, 1042, 25, 137, 230582, 26, 108, 231850, 1, 223, 228858 },
									{ 48, 0.1367, 165, 4, 61, 237561, 27, 34, 227464, 6, 19, 247158 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.9161, 131, nil, nil, nil, 25, 20, 206552, 1, 37, 208961, 26, 15, 208661 },
									{ 48, 0.0839, 12, nil, nil, nil, 27, 7, 208338 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.8564, 167, nil, nil, nil, 25, 27, 248754, 26, 18, 252323, 1, 37, 254694 },
									{ 48, 0.1436, 28, nil, nil, nil, 4, 13, 261016 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.822, 97, nil, nil, nil, 26, 19, 228178, 25, 14, 199373, 1, 22, 220817 },
									{ 48, 0.178, 21, nil, nil, nil, 4, 6, 218474 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 6, nil, nil, nil, 26, 3, 160831 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 26, 3, 231151 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 1, 78, nil, nil, nil, 40, 16, 557836, 41, 14, 594139, 42, 17, 570141 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 6, nil, nil, nil, 40, 6, 544284 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 4, nil, nil, nil, 40, 4, 585852 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8725, 931, 25, 107, 446618, 1, 206, 453460, 26, 85, 443300 },
									{ 48, 0.1275, 136, 4, 53, 456499, 27, 26, 449730, 6, 15, 467587 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.9054, 134, nil, nil, nil, 25, 21, 432742, 1, 29, 422441, 33, 19, 430106 },
									{ 48, 0.0946, 14, nil, nil, nil, 4, 6, 437387 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.8296, 112, nil, nil, nil, 25, 19, 482820, 1, 24, 469491, 33, 13, 476030 },
									{ 48, 0.1704, 23, nil, nil, nil, 4, 10, 495549 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8077, 63, nil, nil, nil, 26, 11, 354847 },
									{ 48, 0.1923, 15, nil, nil, nil, 27, 7, 332528 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.9492, 56, nil, nil, nil, 24, 9, 245134 },
									{ 48, 0.0508, 3, nil, nil, nil, 27, 3, 289136 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 7, nil, nil, nil, 31, 4, 214765 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 35, 3, 272342 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8493, 744, 25, 106, 219154, 26, 89, 216926, 1, 150, 223250 },
									{ 48, 0.1507, 132, nil, nil, nil, 4, 50, 214612, 27, 34, 216106, 6, 13, 204328 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.8713, 88, nil, nil, nil, 25, 11, 183032, 33, 13, 149885, 1, 14, 184286 },
									{ 48, 0.1287, 13, nil, nil, nil, 27, 7, 167607 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.8897, 121, nil, nil, nil, 25, 20, 226432, 1, 31, 224516, 26, 14, 217500 },
									{ 48, 0.1103, 15, nil, nil, nil, 27, 6, 226024 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.7523, 82, nil, nil, nil, 25, 12, 154056, 1, 19, 157803 },
									{ 48, 0.2477, 27, nil, nil, nil, 27, 5, 150814 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 25, 3, 124997 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 11, nil, nil, nil, 2, 5, 223303 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.9737, 666, nil, nil, nil, 24, 67, 248122, 29, 55, 289456, 30, 50, 296535 },
									{ 48, 0.0263, 18, nil, nil, nil, 27, 11, 285417 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 68, nil, nil, nil, 31, 13, 214765 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 80, nil, nil, nil, 29, 12, 259363, 32, 12, 263988 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8654, 6691, 25, 799, 227643, 26, 629, 230616, 1, 1363, 230723 },
									{ 48, 0.1346, 1041, 4, 354, 223318, 27, 230, 222233, 6, 117, 214406 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.8753, 1046, 25, 129, 200024, 1, 203, 209880, 26, 82, 206932 },
									{ 48, 0.1247, 149, nil, nil, nil, 4, 53, 210042, 27, 53, 185130, 6, 17, 188045 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.858, 1160, 25, 144, 250292, 26, 142, 248160, 1, 249, 245857 },
									{ 48, 0.142, 192, nil, nil, nil, 4, 63, 254015, 27, 46, 252641, 6, 22, 255907 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.7817, 691, nil, nil, nil, 26, 127, 201270, 25, 83, 172802, 1, 143, 204225 },
									{ 48, 0.2183, 193, nil, nil, nil, 27, 54, 150814, 4, 43, 226639, 6, 27, 223532 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.8435, 97, nil, nil, nil, 25, 23, 158430, 26, 20, 168004, 11, 12, 160480 },
									{ 48, 0.1565, 18, nil, nil, nil, 27, 14, 150814 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.8367, 123, nil, nil, nil, 26, 24, 230994, 25, 17, 226088, 2, 14, 224188 },
									{ 48, 0.1633, 24, nil, nil, nil, 4, 11, 234237 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 1, 18, nil, nil, nil, 24, 9, 295332 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 24, 3, 294740 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8961, 638, 25, 76, 249086, 1, 151, 257196, 26, 63, 242840 },
									{ 48, 0.1039, 74, nil, nil, nil, 4, 30, 251777, 27, 17, 258215, 6, 13, 268248 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.9402, 110, nil, nil, nil, 25, 16, 226854, 26, 12, 205249, 28, 24, 225302 },
									{ 48, 0.0598, 7, nil, nil, nil, 4, 7, 246042 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.8525, 104, nil, nil, nil, 25, 21, 266641, 1, 28, 265091, 11, 14, 266767 },
									{ 48, 0.1475, 18, nil, nil, nil, 4, 9, 263006 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.6471, 11, nil, nil, nil, 25, 4, 148801 },
									{ 48, 0.3529, 6, nil, nil, nil, 27, 3, 241412 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 25, 3, 138368 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 49, 1, 18, nil, nil, nil, 24, 9, 295332 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 24, 3, 294740 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.8961, 638, 25, 76, 249086, 1, 151, 257196, 26, 63, 242840 },
									{ 48, 0.1039, 74, nil, nil, nil, 4, 30, 251777, 27, 17, 258215, 6, 13, 268248 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 0.9402, 110, nil, nil, nil, 25, 16, 226854, 26, 12, 205249, 28, 24, 225302 },
									{ 48, 0.0598, 7, nil, nil, nil, 4, 7, 246042 },
								},
							},
							["median"] = {
								["all"] = {
									{ 49, 0.8525, 104, nil, nil, nil, 25, 21, 266641, 1, 28, 265091, 11, 14, 266767 },
									{ 48, 0.1475, 18, nil, nil, nil, 4, 9, 263006 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 49, 0.6471, 11, nil, nil, nil, 25, 4, 148801 },
									{ 48, 0.3529, 6, nil, nil, nil, 27, 3, 241412 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 49, 1, 3, nil, nil, nil, 25, 3, 138368 },
								},
							},
						},
					},
				},
			},
		},
		["70"] = {
			["prefix"] = "CYEAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"woZbbmZWGzMzAAAAAAYmyYGmZsNmthZ2mxYMGmxCbAYWmtZmZrBBAAsAYAwYGGYGzMbAzMDjZMYA",
				"woZZbmZWGzYGAAAAAAzUmlZYmZ2Gz2wMbzYMGDzYhNAMLz2Mzs1gAAAWAMAgZ2AmxMzGwMzwYGDG",
				"ANbbzMzywMDAAAAAAzUGzwMjtxsNMz2MGjxwMWYbAYWmtZmZrBBAAsAYAwYGmBzYmZDYmZYMjBD",
				"woZbbmZWGzMzAAAAAAYmyYGmZsNmthZ2mxYMGmxGbAAAZmptZmtZAAbAGAMmhBmxMzGWmBDjZMYA",
				"woZbbmZWGzMzMAAAAAAzUGGmZsNmthZ2mxYMGmxGbYAAIzMtNzsNDAYDwAgxMMwMzwGWmBDjZMYA",
				"woZbbmZWGjZmBAAAAAYmyYGMjtZmthZ2mxYMzwM2YDAAIzMtNzsNDAYDwAAmhBmxM2wyMYMjZMYA",
				"woZbbmZWGzMzAAAAAAYmysMDzM2Gz2wMbzYMGDzYhNAMLz2Mzs1gAAAWAMAYMzGwMmZ2AmZGGDDG",
				"woZZbmZWGzYGAAAAAAzUmlZYmx2Y2GmZbGjxYYGLsBgZZ2mZmtGEAAwCgBAjZ2AmxMzGwMzwYGDG",
				"woZZbmZWGzYGAAAAAAzUmlZYmx2Y2GmZbGjxYYGLsBgZb2mZmtGEAAwCgBAjZ2AmxMzGwMzwYGDG",
				"woZbbmZWGzMzMAAAAAAzUGzwMjtxsNMz2MGjxwM2YDAAIzMtNzsNDAYDwAgxMMwMmxGWmBDjZMYA",
				"woZbbmZWGzYGAAAAAAzUmlZYmZ2Gz2wMbzYMGDzYhNAMLz2Mzs1gAAAWAMAYMzGwMmZ2AmZGGDDG",
				"woZZbmZWGzMzAAAAAAYmysMDzM2Gz2wMbzYMGDzYhNAMbz2Mzs1gAAAWAMAgZ2AmxMzGwMzwYGDG",
				"woZbbmZWGzMzMAAAAAAzUGzwMjtxsNMz2MGjxwM2YDAAIzMtNzsNDAYDwAgxMMwMzwGWmBDjZMYA",
				"woZbbmZWGzYGAAAAAAzUmlZYmx2Y2GmZbGjxYYGLsBgZZ2mZmtGEAAwCgBAjZ2AmxMzGwMzwYGDG",
				"ANbbzMzyYmZmBAAAAAYmywwMjtxsNMz2MGjxwM2YDDAAZmptZmtZAAbAGAMmhZwMmxGWmBDjZMYA",
				"woZbbmZWGzYGAAAAAAzUmlZYmx2Y2GmZbGjxYYGLsBgZZ2mZmtGEAAwCgBAjZYgZMzsBMzMMmxgB",
				"ANbbzMzywMDAAAAAAzUGzwMjtxsNMz2MGjxwMWYbAAAZmptZmtZAAbAGAMmhZwMmZ2w2MYYMjBD",
				"woZZbmZWGzYGAAAAAAzUGzwMjtxsNMz2MmZMGmxCbAYWmtZmZrBBAAsAYAwYGGYGzMbAzMDjZMYA",
				"woZbbmZWGzYmBAAAAAYmysMDzM2Gz2wMbzYMGDzYhNAMLz2Mzs1gAAAWAMAYMzGwMmxGwMzwYGDG",
				"woZZbmZWGzYGAAAAAAzUmlZYmx2Y2GmZbGjxYYGLsBgZZ2mZmtGEAAwCgBAjZYgZMzsBMzMMmxgB",
				"woZbbmZWGzMzAAAAAAYmysMDzM2Gz2wMbzYMGDzYjNAAgMz02Mz2MAgNADAGzwAzYmZDLzghxwgB",
				"woZZbmZWGzYGAAAAAAzUmlZYmZ2Gz2wMbzYMGDzYhNAMLz2Mzs1gAAAWAMAgZ2MwMmZ2AmZGGDDG",
				"woZbbmZWGmZAAAAAAYmyYGmZsNmthZ2mxYMGmxCbDAzysNzMbNIAAgFADAGzwAzYmZDYmZYMjBD",
				"woZbbmZWGzMzAAAAAAYmysMDzM2Gz2wMbzYMGDzYhNAMLz2Mzs1gAAAWAMAYMDDMjZmNgZmhxwgB",
				"ANbbzMzywMDAAAAAAjyYGmZsNmthZ2mxYMzwM2YbYAAIzMtNzsNDAYDwAgxMMDmxY2wyMYYMjBD",
				"ANbbzMzywMDAAAAAAzUGzwMjtxsNMz2MGjZGmxCbDAAIzMtNzsNDAYDwAgxMMDmxY2w2MYYMjBD",
				"woZbbmZWGmZAAAAAAYmyYGmZsNmthZ2mxYMGmxCbDAzysNzMbNIAAgFADAGzwMYGzMbAzMDjhBD",
				"woZbbmZWGGDAAAAAAjysMDzM2Gz2wMbzYmxMDzYhtBAAkZm2mZ2mBAsBYAwYGmBzYMbYbGMMGGMA",
				"woZbbmZWGzMDAAAAAAjysMDzM2Gz2wMbzYMGDzYhtBgZZ2mZmtGEAAwCgBAMzmZwMGzGwMzwYYwA",
				"woZZbmZWGzMzAAAAAAYUGzwMjtxsNMz2MmZMGmxCbAYWmtZmZrBBAAsAYAwYGzAzYmZDYmZYMMYA",
				"woZbbmZWGmZAAAAAAYUmlZYmx2Y2GmZbGjxMDzYhtBgZZ2mZmtGEAAwCgBAMzmZwMGzGwMzwYYwA",
				"ANbbzMzyYmZGAAAAAAzUGzwMjtxsNMz2MGjxwMWYDAzysNzMbNIAAgFADAGzwMYGzMbAzMDjZMYA",
			},
			["heroTrees"] = {
				["48"] = {
					["name"] = "Templar",
					["slug"] = "templar",
				},
				["50"] = {
					["name"] = "Herald of the Sun",
					["slug"] = "herald-of-the-sun",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.7622, 141, 14, 117, 9, 8, 20, 9 },
							{ 48, 0.2378, 44, nil, nil, nil, 4, 36, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 50, 0.91, 2942, 14, 2473, 18, 8, 407, 18, 9, 16, 15 },
							{ 48, 0.09, 291, 4, 199, 13, 15, 22, 15, 5, 33, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 50, 0.9777, 1183, 2, 183, 21, 14, 991, 20 },
							{ 48, 0.0223, 27, nil, nil, nil, 4, 18, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 50, 1, 269, 14, 212, 22, 18, 57, 24 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.8526, 162, 14, 140, 9, 8, 16, 9 },
							{ 48, 0.1474, 28, nil, nil, nil, 5, 5, 9, 4, 23, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 50, 0.9095, 2725, 8, 428, 19, 14, 2249, 18, 9, 16, 18 },
							{ 48, 0.0905, 271, 4, 172, 13, 5, 36, 15, 15, 16, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 50, 0.9781, 1118, 8, 193, 20, 14, 921, 19 },
							{ 48, 0.0219, 25, nil, nil, nil, 21, 17, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 50, 1, 261, 14, 200, 21, 22, 61, 24 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.7686, 176, 1, 154, 9, 2, 18, 9 },
							{ 48, 0.2314, 53, nil, nil, nil, 6, 3, 9, 4, 35, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 50, 0.9109, 3037, 14, 2526, 18, 8, 453, 18, 23, 23, 18 },
							{ 48, 0.0891, 297, 4, 206, 13, 5, 23, 14, 10, 25, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 50, 0.9773, 1208, 24, 1014, 20, 8, 190, 20 },
							{ 48, 0.0227, 28, nil, nil, nil, 21, 25, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 50, 1, 255, 14, 201, 21, 20, 54, 23 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.7783, 165, 1, 139, 9, 2, 19, 8 },
							{ 48, 0.2217, 47, nil, nil, nil, 5, 3, 9, 4, 33, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 50, 0.9227, 3547, 16, 2927, 19, 2, 558, 19 },
							{ 48, 0.0773, 297, 4, 192, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 50, 0.9792, 1460, 2, 238, 21, 14, 1216, 20 },
							{ 48, 0.0208, 31, nil, nil, nil, 4, 27, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 50, 1, 403, 14, 318, 21, 8, 85, 22 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.8233, 177, 1, 146, 8, 8, 28, 9 },
							{ 48, 0.1767, 38, nil, nil, nil, 4, 27, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 50, 0.9174, 2875, 14, 2396, 18, 8, 426, 18, 3, 15, 14 },
							{ 48, 0.0826, 259, 4, 174, 13, 10, 18, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 50, 0.9656, 1234, 8, 195, 20, 14, 1034, 19 },
							{ 48, 0.0344, 44, nil, nil, nil, 4, 34, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 50, 1, 285, 14, 240, 21, 20, 45, 23 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.8075, 130, 14, 109, 9, 2, 18, 9 },
							{ 48, 0.1925, 31, nil, nil, nil, 17, 3, 9, 4, 23, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 50, 0.9222, 3107, 2, 517, 19, 14, 2540, 18 },
							{ 48, 0.0778, 262, 4, 179, 14, 13, 31, 14, 10, 26, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 50, 0.9786, 1329, 2, 224, 21, 14, 1093, 20 },
							{ 48, 0.0214, 29, nil, nil, nil, 4, 29, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 50, 1, 359, 14, 284, 22, 18, 75, 24 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.7704, 151, 1, 125, 8, 8, 21, 9 },
							{ 48, 0.2296, 45, nil, nil, nil, 4, 33, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 50, 0.913, 2718, 14, 2226, 18, 8, 435, 18, 19, 26, 17 },
							{ 48, 0.087, 259, 4, 164, 13, 15, 24, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 50, 0.9699, 1062, 14, 870, 20, 8, 186, 20 },
							{ 48, 0.0301, 33, nil, nil, nil, 4, 29, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 50, 1, 235, 14, 190, 22, 18, 45, 24 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.7596, 158, 1, 130, 9, 2, 25, 9 },
							{ 48, 0.2404, 50, nil, nil, nil, 4, 35, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 50, 0.9186, 3080, 14, 2531, 18, 8, 480, 18 },
							{ 48, 0.0814, 273, 4, 193, 13, 15, 15, 15, 5, 32, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 50, 0.9786, 1188, 8, 194, 21, 14, 987, 20 },
							{ 48, 0.0214, 26, nil, nil, nil, 4, 21, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 50, 1, 279, 14, 209, 21, 8, 70, 22 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 50, 0.7653, 1386, 1, 1154, 9, 2, 179, 9, 3, 28, 9 },
							{ 48, 0.2347, 425, 4, 249, 9, 5, 40, 9, 6, 24, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 50, 0.9091, 25647, 7, 20803, 20, 8, 4071, 18, 9, 181, 18 },
							{ 48, 0.0909, 2564, 4, 1561, 13, 5, 286, 13, 10, 220, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 50, 0.9739, 10681, 11, 8666, 20, 8, 1853, 20, 12, 91, 20 },
							{ 48, 0.0261, 286, 4, 216, 18, 13, 42, 18, 10, 22, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 50, 1, 2631, 8, 585, 22, 14, 2033, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 208, 1, 190, 293878 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 14, nil, nil, nil, 1, 14, 262621 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 30, nil, nil, nil, 1, 30, 296053 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.8901, 2769, 1, 2120, 233804, 3, 301, 228329, 8, 250, 250702 },
									{ 48, 0.1099, 342, 4, 98, 254685, 17, 90, 261391, 6, 34, 260712 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9312, 541, 1, 423, 192570, 3, 52, 186975, 8, 44, 226946 },
									{ 48, 0.0688, 40, nil, nil, nil, 4, 13, 234505 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9089, 479, 1, 367, 261061, 3, 67, 233984, 8, 39, 273454 },
									{ 48, 0.0911, 48, nil, nil, nil, 17, 17, 270131, 4, 16, 265665 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.88, 22, nil, nil, nil, 1, 19, 224452 },
									{ 48, 0.12, 3, nil, nil, nil, 4, 3, 213764 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 5, nil, nil, nil, 1, 5, 189783 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 3, nil, nil, nil, 1, 3, 308586 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 208, 1, 190, 293878 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 14, nil, nil, nil, 1, 14, 262621 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 30, nil, nil, nil, 1, 30, 296053 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.8901, 2769, 1, 2120, 233804, 3, 301, 228329, 8, 250, 250702 },
									{ 48, 0.1099, 342, 4, 98, 254685, 17, 90, 261391, 6, 34, 260712 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9312, 541, 1, 423, 192570, 3, 52, 186975, 8, 44, 226946 },
									{ 48, 0.0688, 40, nil, nil, nil, 4, 13, 234505 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9089, 479, 1, 367, 261061, 3, 67, 233984, 8, 39, 273454 },
									{ 48, 0.0911, 48, nil, nil, nil, 17, 17, 270131, 4, 16, 265665 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.88, 22, nil, nil, nil, 1, 19, 224452 },
									{ 48, 0.12, 3, nil, nil, nil, 4, 3, 213764 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 5, nil, nil, nil, 1, 5, 189783 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 3, nil, nil, nil, 1, 3, 308586 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9756, 200, nil, nil, nil, 27, 91, 271776, 1, 74, 280882, 31, 32, 255854 },
									{ 48, 0.0244, 5, nil, nil, nil, 28, 5, 278243 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 25, nil, nil, nil, 27, 17, 251285 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.8182, 18, nil, nil, nil, 27, 10, 282456 },
									{ 48, 0.1818, 4, nil, nil, nil, 28, 4, 278243 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9108, 3511, 1, 1865, 230478, 3, 888, 226157, 8, 242, 240616 },
									{ 48, 0.0892, 344, 17, 119, 244460, 4, 76, 252168, 25, 31, 253710 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9503, 555, 1, 329, 205508, 3, 145, 202386, 8, 42, 219230 },
									{ 48, 0.0497, 29, nil, nil, nil, 17, 18, 201734 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.907, 556, 1, 318, 261820, 3, 138, 259571, 8, 38, 260520 },
									{ 48, 0.093, 57, nil, nil, nil, 4, 19, 257732, 17, 14, 264627 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.7641, 230, 1, 151, 177531, 3, 68, 203169 },
									{ 48, 0.2359, 71, nil, nil, nil, 17, 31, 243712, 4, 14, 273662 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 37, nil, nil, nil, 1, 26, 141076 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.7241, 42, nil, nil, nil, 1, 26, 227375, 3, 16, 250758 },
									{ 48, 0.2759, 16, nil, nil, nil, 17, 13, 259085 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 180, 1, 180, 327111 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 26, nil, nil, nil, 32, 26, 269249 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 21, nil, nil, nil, 1, 21, 332492 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9253, 3604, 1, 2904, 297232, 3, 296, 307484, 8, 322, 300032 },
									{ 48, 0.0747, 291, 17, 96, 320047, 4, 83, 315948, 6, 19, 347971 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9552, 619, 1, 525, 257595, 3, 40, 248420, 8, 50, 268533 },
									{ 48, 0.0448, 29, nil, nil, nil, 17, 9, 279680 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9224, 594, 1, 501, 341599, 3, 45, 326419, 8, 43, 346452 },
									{ 48, 0.0776, 50, nil, nil, nil, 17, 20, 348744, 4, 17, 337988 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.7331, 217, 1, 159, 261885, 3, 50, 290269 },
									{ 48, 0.2669, 79, nil, nil, nil, 17, 36, 312278, 4, 16, 304241 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.7879, 26, nil, nil, nil, 1, 22, 201509 },
									{ 48, 0.2121, 7, nil, nil, nil, 4, 4, 261638 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.7463, 50, nil, nil, nil, 1, 37, 297069, 3, 13, 295661 },
									{ 48, 0.2537, 17, nil, nil, nil, 17, 11, 310001 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9954, 646, 14, 610, 433422, 8, 30, 576170 },
									{ 48, 0.0046, 3, nil, nil, nil, 4, 3, 418424 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 97, nil, nil, nil, 1, 97, 401580 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 90, nil, nil, nil, 1, 87, 452469 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9273, 8267, 1, 6338, 324973, 3, 814, 330192, 8, 880, 333881 },
									{ 48, 0.0727, 648, 17, 234, 338413, 4, 160, 342185, 25, 45, 342775 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9594, 1418, 1, 1133, 291171, 3, 134, 289834, 8, 128, 311373 },
									{ 48, 0.0406, 60, nil, nil, nil, 17, 27, 305359, 4, 20, 301239 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9167, 1419, 1, 1065, 358855, 3, 178, 358306, 8, 159, 365479 },
									{ 48, 0.0833, 129, 17, 53, 359421, 4, 35, 361860 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.7453, 199, 1, 151, 274883, 3, 39, 289184 },
									{ 48, 0.2547, 68, nil, nil, nil, 17, 31, 290496, 4, 15, 302410 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.7556, 34, nil, nil, nil, 1, 28, 228323 },
									{ 48, 0.2444, 11, nil, nil, nil, 17, 8, 230885 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.7838, 29, nil, nil, nil, 1, 18, 311143 },
									{ 48, 0.2162, 8, nil, nil, nil, 17, 8, 306772 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 434, 1, 371, 269948, 3, 36, 274516, 29, 13, 282854 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 53, nil, nil, nil, 1, 50, 233845 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 50, nil, nil, nil, 1, 44, 287215 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9066, 5038, 1, 3480, 237321, 3, 720, 240294, 8, 569, 238846 },
									{ 48, 0.0934, 519, 17, 187, 261440, 4, 110, 269824, 25, 42, 266124 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9444, 832, 1, 573, 207867, 3, 134, 203420, 8, 97, 220435 },
									{ 48, 0.0556, 49, nil, nil, nil, 17, 25, 219941, 4, 14, 218523 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.8985, 832, 1, 576, 279211, 3, 155, 280337, 8, 80, 265083 },
									{ 48, 0.1015, 94, 17, 48, 289406, 4, 19, 288061 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.7333, 275, 1, 189, 299433, 3, 72, 284993, 8, 14, 260837 },
									{ 48, 0.2667, 100, 17, 48, 301486, 4, 19, 287195, 25, 13, 312121 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.8261, 57, nil, nil, nil, 1, 37, 246531, 3, 16, 215868 },
									{ 48, 0.1739, 12, nil, nil, nil, 17, 8, 240847 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.7213, 44, nil, nil, nil, 1, 33, 324763 },
									{ 48, 0.2787, 17, nil, nil, nil, 17, 10, 332697 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9802, 396, 1, 363, 269869, 3, 15, 275331, 30, 12, 292000 },
									{ 48, 0.0198, 8, nil, nil, nil, 4, 4, 291508 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 51, nil, nil, nil, 1, 51, 242349 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 45, nil, nil, nil, 1, 42, 276086 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9047, 4984, 1, 3594, 211334, 3, 614, 211843, 8, 583, 205967 },
									{ 48, 0.0953, 525, 17, 181, 220646, 4, 127, 232168, 25, 39, 227558 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9412, 929, 1, 675, 190648, 3, 123, 186681, 8, 106, 192271 },
									{ 48, 0.0588, 58, nil, nil, nil, 17, 27, 201107, 4, 13, 201841 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9084, 853, 1, 637, 241055, 3, 110, 241316, 8, 88, 219460 },
									{ 48, 0.0916, 86, nil, nil, nil, 17, 31, 249071, 4, 24, 241476 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.7143, 255, 1, 181, 195787, 3, 67, 198213 },
									{ 48, 0.2857, 102, 17, 46, 198638, 4, 19, 205695 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.8594, 55, nil, nil, nil, 1, 39, 173776, 3, 16, 167829 },
									{ 48, 0.1406, 9, nil, nil, nil, 17, 9, 186297 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.5968, 37, nil, nil, nil, 1, 21, 224444, 3, 16, 228166 },
									{ 48, 0.4032, 25, nil, nil, nil, 17, 14, 223376 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9726, 889, 1, 749, 256019, 3, 59, 251636, 8, 53, 274053 },
									{ 48, 0.0274, 25, nil, nil, nil, 17, 12, 242422 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 101, nil, nil, nil, 1, 98, 224657 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 111, nil, nil, nil, 1, 98, 260470 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.8994, 7125, 1, 5143, 221245, 3, 915, 221069, 8, 774, 220259 },
									{ 48, 0.1006, 797, 17, 277, 233010, 4, 171, 233577, 25, 64, 238663 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9321, 1345, 1, 1001, 204960, 3, 170, 206335, 8, 126, 208688 },
									{ 48, 0.0679, 98, nil, nil, nil, 17, 40, 208039, 4, 23, 213374 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9054, 1331, 1, 1007, 250898, 3, 181, 250741, 8, 114, 236313 },
									{ 48, 0.0946, 139, 17, 55, 255049, 4, 35, 247618 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.7474, 293, 1, 214, 191573, 3, 65, 210378 },
									{ 48, 0.2526, 99, 17, 49, 232215, 4, 22, 239763, 25, 14, 260608 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.8913, 41, nil, nil, nil, 1, 36, 143464 },
									{ 48, 0.1087, 5, nil, nil, nil, 17, 5, 165493 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.6957, 48, nil, nil, nil, 1, 30, 226827, 3, 14, 240025 },
									{ 48, 0.3043, 21, nil, nil, nil, 17, 15, 234831 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 618, 1, 586, 572871, 8, 32, 590173 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 73, nil, nil, nil, 1, 73, 535282 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 88, nil, nil, nil, 1, 83, 584591 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9259, 7686, 1, 5973, 443547, 3, 709, 446764, 8, 814, 452494 },
									{ 48, 0.0741, 615, 17, 215, 457531, 4, 156, 448716, 25, 47, 454960 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9502, 1297, 1, 1031, 425831, 3, 123, 424196, 8, 131, 436875 },
									{ 48, 0.0498, 68, nil, nil, nil, 4, 30, 428926, 17, 21, 430380 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9149, 1280, 1, 986, 474124, 3, 151, 474049, 8, 128, 493511 },
									{ 48, 0.0851, 119, 17, 50, 477387, 4, 32, 479005, 6, 13, 470605 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.7754, 183, 1, 139, 349635, 3, 41, 354952 },
									{ 48, 0.2246, 53, nil, nil, nil, 17, 27, 379737, 4, 13, 391066 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 20, nil, nil, nil, 1, 15, 204212 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.6667, 22, nil, nil, nil, 1, 19, 372033 },
									{ 48, 0.3333, 11, nil, nil, nil, 17, 7, 368913 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9943, 525, 1, 495, 253119, 8, 21, 294616 },
									{ 48, 0.0057, 3, nil, nil, nil, 4, 3, 240441 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 52, nil, nil, nil, 1, 52, 213670 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 74, nil, nil, nil, 1, 74, 260397 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9135, 5291, 1, 4095, 197547, 3, 440, 208469, 8, 607, 207833 },
									{ 48, 0.0865, 501, 17, 155, 215064, 4, 132, 207684, 25, 38, 205602 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9505, 1036, 1, 853, 165861, 8, 108, 170103, 3, 56, 155557 },
									{ 48, 0.0495, 54, nil, nil, nil, 17, 17, 173012, 4, 16, 177173 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9144, 908, 1, 716, 224495, 3, 91, 224595, 8, 85, 221806 },
									{ 48, 0.0856, 85, nil, nil, nil, 17, 29, 227009, 4, 26, 228105 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.744, 250, 1, 194, 161578, 3, 46, 204480 },
									{ 48, 0.256, 86, nil, nil, nil, 17, 39, 210568, 4, 20, 239515 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 33, nil, nil, nil, 1, 28, 107918 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.7813, 50, nil, nil, nil, 1, 41, 197855 },
									{ 48, 0.2188, 14, nil, nil, nil, 17, 10, 227124 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9855, 4637, 1, 3994, 258358, 3, 251, 255960, 8, 229, 276957 },
									{ 48, 0.0145, 68, nil, nil, nil, 4, 21, 259708, 17, 24, 250080, 26, 12, 311749 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9941, 669, 1, 622, 227423, 3, 41, 239788 },
									{ 48, 0.0059, 4, nil, nil, nil, 17, 4, 228175 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9945, 719, 1, 645, 263206, 27, 36, 281948, 8, 28, 274391 },
									{ 48, 0.0055, 4, nil, nil, nil, 28, 4, 278243 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.9152, 48573, 1, 35053, 211554, 3, 5646, 218240, 8, 5194, 215645 },
									{ 48, 0.0848, 4499, 17, 1517, 223171, 4, 1056, 226888, 25, 325, 226734 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9444, 9240, 1, 6853, 190924, 3, 979, 199793, 8, 1004, 197326 },
									{ 48, 0.0556, 544, 17, 184, 196844, 4, 137, 199529, 25, 35, 200761 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9117, 9110, 1, 6661, 245484, 3, 1156, 249766, 8, 918, 227748 },
									{ 48, 0.0883, 882, 17, 317, 254493, 4, 217, 245405, 25, 56, 251721 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.746, 2094, 1, 1490, 177700, 3, 494, 202554, 2, 85, 250217 },
									{ 48, 0.254, 713, 17, 315, 203757, 4, 138, 225491, 25, 76, 198512 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.8383, 368, 1, 270, 139314, 3, 81, 155412, 8, 17, 138547 },
									{ 48, 0.1617, 71, nil, nil, nil, 17, 38, 180065, 4, 16, 205192 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.7053, 383, 1, 279, 227762, 3, 98, 234831 },
									{ 48, 0.2947, 160, 17, 88, 231727, 4, 28, 231983, 25, 19, 243268 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 61, nil, nil, nil, 1, 61, 276944 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 5, nil, nil, nil, 1, 5, 273564 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.923, 5696, 1, 4159, 243420, 3, 690, 249804, 8, 596, 252443 },
									{ 48, 0.077, 475, 17, 139, 257623, 4, 118, 255450, 25, 33, 259097 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9462, 985, 1, 802, 218367, 3, 99, 215572, 8, 68, 227826 },
									{ 48, 0.0538, 56, nil, nil, nil, 17, 20, 221988, 4, 15, 226732 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9192, 1001, 1, 742, 265005, 3, 131, 263416, 8, 100, 264850 },
									{ 48, 0.0808, 88, nil, nil, nil, 4, 28, 263400, 17, 26, 267543 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.7209, 62, nil, nil, nil, 1, 48, 153680, 3, 14, 220636 },
									{ 48, 0.2791, 24, nil, nil, nil, 17, 11, 232249 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 10, nil, nil, nil, 1, 10, 117541 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 16, nil, nil, nil, 1, 12, 187295 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 50, 1, 61, nil, nil, nil, 1, 61, 276944 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 5, nil, nil, nil, 1, 5, 273564 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.923, 5696, 1, 4159, 243420, 3, 690, 249804, 8, 596, 252443 },
									{ 48, 0.077, 475, 17, 139, 257623, 4, 118, 255450, 25, 33, 259097 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 0.9462, 985, 1, 802, 218367, 3, 99, 215572, 8, 68, 227826 },
									{ 48, 0.0538, 56, nil, nil, nil, 17, 20, 221988, 4, 15, 226732 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 0.9192, 1001, 1, 742, 265005, 3, 131, 263416, 8, 100, 264850 },
									{ 48, 0.0808, 88, nil, nil, nil, 4, 28, 263400, 17, 26, 267543 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 50, 0.7209, 62, nil, nil, nil, 1, 48, 153680, 3, 14, 220636 },
									{ 48, 0.2791, 24, nil, nil, nil, 17, 11, 232249 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 50, 1, 10, nil, nil, nil, 1, 10, 117541 },
								},
							},
							["median"] = {
								["all"] = {
									{ 50, 1, 16, nil, nil, nil, 1, 12, 187295 },
								},
							},
						},
					},
				},
			},
		},
		["71"] = {
			["prefix"] = "CcEAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"gZmZmFzYmZGAAAghphxYmZzMzMzYmxMDAAAAgxyMDMhxy2ALgBMDTIzgNwMDDDmlZ2GgZGAMDDA",
				"gZmZmFzYmZGAAAghphxYmZzMzMzYmxMDAAAAgxyMDMhxy2AbgBMDTIzgNwMDDDmlZ2GgZGAMDDA",
				"AzMzsMzMmZGAAAghphxYmxyMzMzgxMDAAAAgZWmZAhxyyALgBMDTIzgNwMjtx2ALzsMAzMAYGGA",
				"gZmxsMzMzYGAAAghphxYmZzMzMzYmxMDAAAAgxmZgJLAbmxwCMwMajGDWAzMMMGzmZbwMDAwMMA",
				"gZmZmFzYmZGAAAghphZGmZzMzMzwMmZAAAAAMWmZgJMW2GYBMgZYCZGsBmZsMMYWmZbAmZAwMMA",
				"gZmZmFzYmZGAAAghphZGzMbmZmZGmxMDAAAAgxyMDMhxy2AbgBMDTIzgNwMDDDmlZ2GgZGAMDDA",
				"AzMzsMzYmZGAAAghphZGzMWmZmZGMmZAAAAAMzyMDMhxy2ALgBMDTIzgNwMDjtBWmZbAmZAwMMA",
				"gZmZmFzMzYGAAAghphxYmZzMzMzYmxMDAAAAgxmZgJAWMjhNYgZ0GNGsAmZYsNDz2MbDmZAAMMA",
				"gZmZmFzYmZGAAAghphZGmZxMzMzYmxMDAAAAgxyDMDMZxYZbgFwAmhJkZwGYmhhBzyMbDwMDAmhBA",
				"gZmZmFzYmZGAAAghphZGzMbmZmZGmxMDAAAAgxyMDMhxy2ALgBMDTIzgNwMDDDmlZ2GgZGAMDDA",
				"gZmZmFzYmZGAAAghphxYmZbZmZmZYGzMAAAAAGLzMwEGLbDsAGwMMhMD2AzMMMYWmZbAmZAwMMA",
				"gZmZmFzYmZGAAAghphZGmZzMzMzYmxMDAAAAgxyDMDMZxYZbgFwAmhJkZwGYmhhBzyMbDwMDAmhBA",
				"gZmZmFzYmZGAAAghphZGmZbZmZmZYGzMAAAAAGLzMwEGLbDsAGwMMhMD2AzMMMYWmZbAmZAwMMA",
				"gZmZmFzYmZGAAAghphZGmZzMzMzYmxMDAAAAgxyMDMhxy2AbgBMDTIzgNwMDDDmlZ2GgZGAMDDA",
				"gZmZmFzYmZGAAAghphxYmZbZmZmZYGzMAAAAAGLPwMwkFjltBWADYGmQmBbgZGGGMLzsNAzMAYGGA",
				"gZmZmFzYmZGAAAghphZGmZzMzMzYmxMDAAAAgxyMDMhxy2ALgBMDTIzgNwMDDDmlZ2GgZGAMDDA",
				"gZmZmFzYmZGAAAghphxYmZzMzMzwMmZAAAAAMWegZgJLGLbDsAGwMMhMD2AzMMWGMLzsNAzMAYGGA",
				"gZmZmFzYGzAAAAMMNMGzMbmZmZGzMmZAAAAAMzyMDMhxy2ALgBMDTIzgNwMDDDmlZ2GgZGAMDDA",
				"gZmZmFzYmZGAAAghphxwMbLzMzMjZGzMAAAAAGLPwMwkFjltBWADYGmQmBbgZGGGMLzsNAzMAYGGA",
				"gZmZmFzYmZGAAAghphZGzMLmZmZGmxMDAAAAgxyMDMhxy2ALgBMDTIzgNwMDDDmlZ2GgZGAMDDA",
				"gZmZmFzYmZGAAAghphxwMLLzMzMjZGzMAAAAAGLPwMwkFjltBWADYGmQmBbgZGGGMLzsNAzMAYGGA",
				"gZmZmFzYGzAAAAMMNMzYmZzMzMzwMmZAAAAAMzyMDMhxy2ALgBMDTIzgNwMDDDmlZ2GgZGAMDDA",
				"gZmZmFzYmZGAAAghphZGzMWmZmZGMmZAAAAAMWmZgJMW2GYBMgZYCZGsBmZYsNYWmZbAmZAwMMA",
				"AzMzsMzMmZGAAAghphZGzMWmZmZGMmZAAAAAMzyMDIMWWGYBMgZYCZGsBmZYsNwyMLDwMDAmhBA",
				"gZmZmFzYmZGAAAghphZYmZbZmZmZwYmBAAAAwYZmBmwYZbgFwAmhJkZwGYmhx2gZZmtBYmBAzwA",
				"AzMzsMz8AmZGAAAghphZGzMWmZmZGMmZAAAAAMzyMDMhxyyALgBMDTIzgNwMDjtBWmZbAmZAwMMA",
				"AzMzsMzYmZGAAAghphZGzMWmZmZGMmZAAAAAMzyMDMhxy2AbgBMDTIzgNwMDjtBWmZbAmZAwMMA",
				"AzMzsMzYmZGAAAghphxYmxyMzMzgxMDAAAAgZWmZgJMW2GYBMgZYCZGsBmZsN2GYZmtBYmBAzwA",
				"gZmZmFzYmZGAAAghphZGzMWmZmZGMmZAAAAAMzyMDMhxy2ALgBMDTIzgNwMDjtBWmZbAmZAwMMA",
				"AzMzsMzMmZGAAAghphZGzMWmZmZGMmZAAAAAMzyMDIMWWGYDMgZYCZGsBmZYsNwyMLDwMDAmhBA",
				"AzMzsMzYmZGAAAghphxYmxyMzMzwMmZAAAAAMzyMDMhxy2ALgBMDTIzgNwMDjtBWmZbAmZAwMMA",
				"AzMzsMzYmZGAAAghphZGzMWmZmZGmxMDAAAAgZWmZgJMW2GYBMgZYCZgNwMDjlBWmZbAmZAwMMA",
				"AzMzsMzYmZGAAAghphBzMWmZmZGzMmZAAAAAMzyMDMhxy2ALgBMDTIzgNwMDjtBWmZbAmZAwMMA",
				"AzMzsMz8AmZGAAAghphZwMLLzMzMjZGzMAAAAAmZZmBmwYZZgNwAmhJkZwGYmhhBWmZbAmZAwMMA",
				"AzMzsMzYmZGAAAghphBzMWmZmZGzMmZAAAAAMzyMDMhxyyALgBMDTIzgNwMDjtBWmZbAmZAwMMA",
				"gZmZmFzYmZGAAAghphZYmZbZmZmZwYmBAAAAwYZmBmwYZbgNwAmhJkZwGYmhx2gZZmtBYmBAzwA",
				"AzMzsMz8AmZGAAAghphxYmZbZmZmZwYmBAAAAwMLzMwEGLLDsAGwMMhMD2AzMM2GYZmtBYmBAzwA",
			},
			["heroTrees"] = {
				["60"] = {
					["name"] = "Slayer",
					["slug"] = "slayer",
				},
				["62"] = {
					["name"] = "Colossus",
					["slug"] = "colossus",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 1, 133, nil, nil, nil, 1, 91, 9, 2, 37, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.999, 2868, 20, 2352, 22, 2, 356, 16, 21, 57, 23 },
							{ 62, 0.001, 3, nil, nil, nil, 4, 3, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 1, 1576, 10, 1390, 22, 2, 132, 20, 22, 23, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 1, 904, 10, 846, 23, 22, 12, 23, 12, 12, 23 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 1, 111, nil, nil, nil, 1, 76, 9, 2, 35, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.999, 2867, 16, 2352, 21, 2, 397, 16, 12, 41, 23 },
							{ 62, 0.001, 3, nil, nil, nil, 4, 3, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 1, 1546, 10, 1351, 22, 2, 145, 20, 12, 22, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 1, 882, 10, 807, 23, 2, 56, 21 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 1, 140, nil, nil, nil, 10, 106, 9, 2, 34, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.9984, 3035, 11, 2466, 22, 2, 391, 16, 12, 61, 23 },
							{ 62, 0.0016, 5, nil, nil, nil, 4, 5, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 1, 1656, 10, 1434, 22, 2, 133, 20, 19, 41, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 1, 930, 10, 834, 23, 14, 47, 23, 19, 23, 23 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 0.9744, 152, nil, nil, nil, 10, 117, 9, 2, 32, 8 },
							{ 62, 0.0256, 4, nil, nil, nil, 4, 4, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.9987, 3151, 16, 2600, 22, 2, 403, 16, 17, 56, 23 },
							{ 62, 0.0013, 4, nil, nil, nil, 4, 4, 11 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 1, 1785, 10, 1591, 22, 2, 142, 20, 18, 27, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 1, 1103, 16, 1014, 23, 12, 12, 23, 6, 63, 22 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 1, 125, nil, nil, nil, 1, 82, 9, 2, 43, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 1, 2720, 11, 2248, 22, 2, 360, 16, 12, 45, 22 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 1, 1589, 10, 1368, 22, 2, 160, 19, 12, 31, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 1, 853, 10, 783, 23, 14, 46, 23, 12, 12, 22 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 1, 146, nil, nil, nil, 16, 108, 9, 2, 35, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 1, 3070, 11, 2568, 22, 2, 386, 16, 19, 39, 22 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 1, 1766, 10, 1562, 22, 2, 158, 20, 19, 22, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 1, 1030, 10, 940, 23, 14, 62, 23, 19, 21, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 1, 135, nil, nil, nil, 1, 94, 9, 2, 37, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.9973, 2577, 5, 2102, 22, 2, 366, 15, 12, 35, 23 },
							{ 62, 0.0027, 7, nil, nil, nil, 4, 7, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 1, 1371, 5, 1208, 23, 2, 127, 20, 12, 21, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 1, 755, 5, 697, 23, 14, 43, 23 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 0.982, 164, 2, 42, 8, 1, 117, 9 },
							{ 62, 0.018, 3, nil, nil, nil, 4, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 1, 3367, 11, 2764, 22, 2, 421, 16, 12, 59, 22 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 1, 1620, 13, 1394, 22, 2, 157, 20, 12, 35, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 1, 875, 13, 789, 23, 14, 51, 23, 15, 21, 23 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 0.9904, 1244, 1, 855, 9, 2, 307, 9, 3, 29, 9 },
							{ 62, 0.0096, 12, nil, nil, nil, 4, 12, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.9988, 24761, 5, 20049, 22, 6, 3179, 19, 7, 203, 13 },
							{ 62, 0.0012, 29, nil, nil, nil, 8, 4, 14, 4, 25, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 1, 13667, 5, 11786, 23, 2, 1207, 20, 9, 272, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 1, 7770, 10, 6987, 23, 2, 453, 21, 9, 165, 23 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 230, nil, nil, nil, 7, 118, 278237, 23, 50, 278757, 37, 22, 259739 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 38, nil, nil, nil, 7, 19, 269728 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 15, nil, nil, nil, 7, 15, 300002 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9973, 1853, 7, 695, 215259, 10, 479, 238313, 3, 254, 214066 },
									{ 62, 0.0027, 5, nil, nil, nil, 4, 5, 273590 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 358, 7, 158, 189620, 10, 64, 200413, 3, 53, 181242 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 314, 7, 133, 225049, 10, 86, 267834, 2, 17, 219472 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 8, nil, nil, nil, 3, 5, 262327 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 230, nil, nil, nil, 7, 118, 278237, 23, 50, 278757, 37, 22, 259739 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 38, nil, nil, nil, 7, 19, 269728 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 15, nil, nil, nil, 7, 15, 300002 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9973, 1853, 7, 695, 215259, 10, 479, 238313, 3, 254, 214066 },
									{ 62, 0.0027, 5, nil, nil, nil, 4, 5, 273590 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 358, 7, 158, 189620, 10, 64, 200413, 3, 53, 181242 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 314, 7, 133, 225049, 10, 86, 267834, 2, 17, 219472 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 8, nil, nil, nil, 3, 5, 262327 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 418, 24, 344, 271335, 30, 30, 267984, 7, 31, 284852 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 80, nil, nil, nil, 24, 72, 248935 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 62, nil, nil, nil, 24, 49, 280931 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9986, 2820, 24, 1320, 216740, 7, 613, 232614, 10, 456, 243007 },
									{ 62, 0.0014, 4, nil, nil, nil, 4, 4, 270841 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 442, 24, 231, 195758, 7, 111, 200695, 10, 53, 212482 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 447, 24, 215, 255545, 7, 117, 259332, 2, 22, 264935 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 193, 3, 79, 254177, 7, 49, 171854, 2, 16, 171878 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 40, nil, nil, nil, 24, 18, 134967 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 31, nil, nil, nil, 3, 16, 284036 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 291, nil, nil, nil, 31, 272, 303154 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 48, nil, nil, nil, 31, 48, 278983 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 28, nil, nil, nil, 32, 28, 333587 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9986, 2857, 7, 1654, 279893, 10, 525, 306501, 2, 119, 304374 },
									{ 62, 0.0014, 4, nil, nil, nil, 4, 4, 284527 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 589, 7, 415, 253319, 10, 77, 265139, 3, 36, 231765 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 419, 7, 264, 293035, 2, 23, 309896, 1, 88, 342796 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 180, 7, 82, 226130, 3, 38, 325173, 2, 17, 277067 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 21, nil, nil, nil, 7, 18, 192603 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 31, nil, nil, nil, 7, 20, 299720 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 1198, 33, 974, 435707, 34, 27, 425988, 35, 37, 458401 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 191, nil, nil, nil, 31, 173, 402721 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 160, nil, nil, nil, 33, 149, 454925 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9987, 6692, 7, 2826, 316762, 10, 1339, 335301, 3, 610, 327233 },
									{ 62, 0.0013, 9, nil, nil, nil, 4, 9, 347027 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 1243, 7, 633, 283781, 10, 211, 305314, 3, 94, 298501 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 1203, 7, 515, 357210, 10, 260, 364739, 3, 118, 359990 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 155, 7, 86, 271556, 3, 28, 280801, 2, 12, 290497 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 22, nil, nil, nil, 7, 17, 223079 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 25, nil, nil, nil, 7, 14, 310125 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 656, 7, 487, 264716, 26, 72, 254945, 25, 33, 254616 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 89, nil, nil, nil, 7, 79, 230982 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 87, nil, nil, nil, 7, 75, 286836, 26, 12, 285087 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9987, 3791, 7, 1613, 228051, 3, 576, 242329, 10, 800, 246920 },
									{ 62, 0.0013, 5, nil, nil, nil, 4, 5, 305565 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 678, 7, 352, 207132, 3, 114, 207853, 13, 109, 220359 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 642, 7, 293, 279605, 10, 141, 267679, 3, 94, 277203 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 194, 7, 73, 296456, 3, 60, 287901, 2, 14, 315135 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 27, nil, nil, nil, 3, 12, 250076 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 46, nil, nil, nil, 7, 16, 326039, 3, 14, 321273 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 544, 23, 249, 258067, 7, 163, 266626, 29, 71, 261288 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 78, nil, nil, nil, 23, 38, 241639, 7, 27, 250773 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 80, nil, nil, nil, 23, 43, 272275, 7, 23, 281696 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9983, 3588, 7, 1304, 205248, 3, 471, 211955, 10, 999, 208587 },
									{ 62, 0.0017, 6, nil, nil, nil, 4, 6, 245286 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 689, 7, 291, 178930, 3, 92, 179744, 10, 172, 192761 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 598, 7, 228, 234451, 10, 161, 218020, 3, 78, 243986 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 186, 7, 66, 191995, 3, 59, 209074, 2, 15, 199534 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 37, nil, nil, nil, 7, 16, 168436 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 34, nil, nil, nil, 7, 17, 221803, 3, 14, 225232 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 1279, 7, 693, 245830, 26, 162, 237430, 24, 103, 237009 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 215, nil, nil, nil, 7, 107, 220065, 26, 39, 226237, 24, 27, 219753 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 185, 7, 123, 259325, 26, 30, 258304, 25, 17, 267197 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9975, 5121, 7, 1986, 215183, 3, 802, 218785, 10, 1185, 223474 },
									{ 62, 0.0025, 13, nil, nil, nil, 4, 9, 286218 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 1016, 7, 442, 204337, 3, 170, 207301, 10, 188, 207382 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.9967, 920, 7, 394, 240726, 3, 155, 244566, 10, 229, 235124 },
									{ 62, 0.0033, 3, nil, nil, nil, 4, 3, 272223 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 195, nil, nil, nil, 7, 71, 195195, 3, 50, 260476, 1, 57, 247758 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 30, nil, nil, nil, 7, 18, 138845 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 27, nil, nil, nil, 7, 13, 228241 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 1134, 25, 1012, 571856, 29, 29, 551411, 36, 38, 581473 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 181, 25, 168, 536066 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 176, 25, 168, 586912 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9984, 6081, 7, 1869, 439970, 10, 1433, 449519, 3, 501, 445464 },
									{ 62, 0.0016, 10, nil, nil, nil, 4, 7, 449493 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 1162, 7, 407, 425208, 10, 269, 434695, 3, 84, 424173 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 1096, 7, 321, 471384, 10, 295, 483255, 3, 90, 475939 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 135, nil, nil, nil, 7, 51, 323108, 3, 32, 389845, 2, 13, 326318 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 22, nil, nil, nil, 7, 15, 116880 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 16, nil, nil, nil, 7, 6, 364781 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 762, 7, 679, 238397, 23, 45, 224761, 27, 19, 227837 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 137, 7, 127, 218013 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 114, 7, 111, 256711 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9982, 3824, 7, 2020, 180879, 10, 843, 196883, 2, 174, 200046 },
									{ 62, 0.0018, 7, nil, nil, nil, 4, 7, 210945 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 830, 7, 536, 155023, 10, 139, 178361, 2, 34, 174543 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 665, 7, 390, 200439, 10, 152, 223962, 2, 37, 223487 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 189, 7, 69, 136292, 3, 36, 213383, 2, 18, 131066 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 31, nil, nil, nil, 7, 19, 112571 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 27, nil, nil, nil, 3, 8, 229723, 28, 12, 230324 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 7176, 7, 3652, 241354, 23, 1685, 282110, 24, 533, 262585 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 1311, 7, 708, 221456, 23, 263, 244733, 24, 111, 235701 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 1206, 7, 676, 259332, 25, 299, 585005, 24, 83, 274950 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9983, 37111, 7, 14312, 205051, 3, 5025, 217461, 10, 7885, 216724 },
									{ 62, 0.0017, 63, nil, nil, nil, 4, 51, 250140 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.9991, 7606, 7, 3425, 186503, 3, 999, 194410, 10, 1365, 194477 },
									{ 62, 0.0009, 7, nil, nil, nil, 4, 7, 297344 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.9984, 6916, 7, 2761, 236888, 3, 918, 251221, 10, 1538, 236607 },
									{ 62, 0.0016, 11, nil, nil, nil, 4, 11, 258025 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9942, 1549, 7, 576, 172295, 3, 392, 216469, 2, 137, 172953 },
									{ 62, 0.0058, 9, nil, nil, nil, 4, 9, 232248 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 309, 7, 135, 124374, 3, 60, 197155, 2, 24, 101502 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 292, 7, 106, 229149, 3, 91, 234831, 2, 22, 234743 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 107, nil, nil, nil, 7, 75, 279597 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 9, nil, nil, nil, 7, 9, 270078 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 16, nil, nil, nil, 7, 16, 289566 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9985, 4638, 7, 1754, 239396, 10, 1076, 249825, 3, 651, 242853 },
									{ 62, 0.0015, 7, nil, nil, nil, 4, 7, 258336 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 841, 7, 350, 213898, 3, 133, 200764, 10, 188, 232749 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 854, 7, 358, 262870, 10, 213, 264548, 3, 134, 258190 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 31, nil, nil, nil, 3, 12, 208002, 7, 13, 193979 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 6, nil, nil, nil, 2, 3, 141652 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 107, nil, nil, nil, 7, 75, 279597 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 9, nil, nil, nil, 7, 9, 270078 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 16, nil, nil, nil, 7, 16, 289566 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9985, 4638, 7, 1754, 239396, 10, 1076, 249825, 3, 651, 242853 },
									{ 62, 0.0015, 7, nil, nil, nil, 4, 7, 258336 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 841, 7, 350, 213898, 3, 133, 200764, 10, 188, 232749 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 854, 7, 358, 262870, 10, 213, 264548, 3, 134, 258190 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 31, nil, nil, nil, 3, 12, 208002, 7, 13, 193979 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 6, nil, nil, nil, 2, 3, 141652 },
								},
							},
						},
					},
				},
			},
		},
		["72"] = {
			["prefix"] = "CgEAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgGD",
			["builds"] = {
				"jxMzmZmZmZmZMzMzMzYmlZMmZMbmZmBAAixy2ALgJYGmAzwGwMzmBAAYmhxsMwgxA",
				"jxMzmZmZmZmZMzMzMzMzDsMjxMjZzMzMAAQMW2GYBMBzwEYG2AmZYAAAmZYMLDjBjB",
				"jZMz2yMzMjZmxMzMzMjZWmZmZmxsYmZGAAIMwGssY0YGQmFMjFAzgBAMzAwwiZAGD",
				"jZMz2yMzMzMmxMzMzMzMzyMzYmxsMmZGAAIMwGssY0YGQmFMjFAzgBAMzAYwiZAGD",
				"zMmZ2MzMzMjZMzMzMzMzDsMjxMjZzMzMAAQMW2GYBMBzwEYG2AmZYAAAmZYMLDjBjB",
				"jxMzmZmZmZmZMzMzMzYmlZMmZMbmZmBAAixy2ALgJYGmAzwGwMDDAAwMDjZZYMYM",
				"jZMz2yMzMjZmxMzMzMzMzyMDzMmlxMzAAAhB2glFjGzAysgZsAYGMAgZGADWMDDGD",
				"zMmZ2WmxMzMmxMzMzMjZWmxYmxsZmZGAAIGLbDsAmgZYCMDbAzMMAAAzMMmlhxgxA",
				"zYMz2yMzMzMmxMzMzMjZWmZGzMmlxMzAAAhB2glFjGzAysgZsAYGMAgZGADWMDDGD",
				"jxMz2yMzMzMmxMzMzMjZWmxYmxsZmZGAAIGLbDsAmgZYCMDbAzMMAAAzMMmlhxgxA",
				"jxMz2yMzMzMmxMzMzMzMPwyMGzMmNzMzAAAxYZbgFwEMDTgZYDYmhBAAYmhxsMMGMG",
				"jZMz2yMzMjZmxMzMzMzMzyMzYmxsMmZGAAIMwGssY0YGQmFMjFAzgBAMzAYwiZAGD",
				"jZMz2yMzMzMmxMzMzMjZWmZGzMmlxMzAAAhB2glFjGzAysgZsAYGMAgZGADWMDDGD",
				"jhZ2WmZmZmZmxMzMzMzMPwyMGzMmNzMzAAAxYZbgFwEMDTgZYDYmhBAAYmhxsMMGMG",
				"jxMz2yMzMzMzMmZmZmZm5BWmxYmxsZmZGAAIGLbDsAmgZYCMDbAzMMAAAzMMmlBGMG",
				"zMMzmZmZmZmZMzMzMzMzDsMjxMjZzMzMAAQMW2GYBMBzwEYG2AmZYAAAmZYMLDjBjB",
				"jZMzmZmZmZmZMzMzMzMzsMzMmZMLjZmBAACDsBLLGNmBkZBzYBwMYAAzMAGsYGgxA",
				"zMMzmZmZmZmZMzMzMzYmlZMmZMbmZmBAAixy2ALgJYGmAzwGwMDDAAwMDjZZYMYM",
				"zwMz2yMzMzMMmZmZmZMzyMzYmxsZmZGAAIGLbDsAmgZYCMDbAzMM2AAgZGGjhxgxA",
				"zMmZ2MzMzMDjZmZGzMzsMzMmZmZzYmBAAixy2ALgJYGmAzwGwMDjNAAYmhxYYMYM",
				"jxMzmZmZmZYMzMzMzYmlZMmZMbmZmBAAixy2ALgJYGmAzwGwMzmxGAAMzwYWGGDGD",
				"zMmZ2MzMzMDjZmZGzYmlZmxMzMbmZmBAAixy2ALgJYGmAzwGwMDjNAAYmhxYYMYM",
				"zMmZsMzMzMDjZmZmZGzsMzMmZMbmZmBAAixy2ALgJYGmAzwGwMDjNAAYmhxYYMYM",
				"DjZsMzMzMjZMzMzMzYmlZmxMjZZMzMAAQYgNYZxoxMgMLYGLAmBzCAMzAYwiZGDGD",
				"zMmZsMzMzMDjZmZGzYmlZmxMzMbmZmBAAixy2ALgJYGmAzwGwMDjNAAYmhxYYMYM",
				"DjZ2WmZmZmxMmZmZmZMzyMzYmxsMmZGAAIMwGssY0YGQmFMjFAzgBAMzAYwiZGDGD",
				"zMjZ2WmZmZmhxMzMzMzMzyMDzMmlxMzAAAhB2glFjGzAysgZsAYGMAgZGADWMDDGD",
				"DjZ2WmZmZmxMmZmZmZMzyMzYmxsMmZGAAIMwGssY0YGQmFMjFAzgBAMzAMDYmxgxA",
				"zMmZWMzMzMjZMzMzMzYmlZmxMjZzMzMAAQMW2GYBMBzwEYG2AmZYAAAmZYMGGDGD",
				"DmZsMzMzMzMjZmZGzYmlZmxMzMbmZmBAAixy2ALgJYGmAzwGwMDjNAAYmhxYYMYM",
				"DmZsMzMzMzMjZmZmZGzsMzMmZMbmZmBAAixy2ALgJYGmAzwGwMDjNAAYmhxYYMYM",
				"zwMz2yMzMzMMmZmZmZmZWmxYmxsZmZGAAIGLbDsAmgZYCMDbAzMM2AAgZGGjhxgxA",
			},
			["heroTrees"] = {
				["60"] = {
					["name"] = "Slayer",
					["slug"] = "slayer",
				},
				["61"] = {
					["name"] = "Mountain Thane",
					["slug"] = "mountain-thane",
				},
			},
			["weaponConfigOrder"] = {
				"all",
				"2",
				"1",
			},
			["weaponConfigs"] = {
				["1"] = {
					["label"] = "1H Dual Wield",
					["shape"] = "dual-wield",
				},
				["2"] = {
					["label"] = "2H Dual Wield",
					["shape"] = "dual-wield-2h",
				},
			},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 0.6981, 37, nil, nil, nil, 1, 20, 9, 11, 17, 9 },
							{ 61, 0.3019, 16, nil, nil, nil, 4, 3, 9, 3, 13, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.7413, 364, 2, 255, 17, 1, 105, 13 },
							{ 61, 0.2587, 127, 3, 74, 13, 12, 35, 18, 13, 12, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 0.8548, 106, 2, 91, 19, 18, 15, 20 },
							{ 61, 0.1452, 18, nil, nil, nil, 12, 11, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 1, 7, nil, nil, nil, 2, 7, 22 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 0.7429, 26, nil, nil, nil, 2, 12, 9, 1, 14, 8 },
							{ 61, 0.2571, 9, nil, nil, nil, 3, 9, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.7545, 378, 2, 291, 17, 10, 82, 20 },
							{ 61, 0.2455, 123, 3, 73, 14, 4, 44, 19 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 0.7375, 118, 2, 103, 20, 10, 15, 20 },
							{ 61, 0.2625, 42, nil, nil, nil, 17, 24, 21, 3, 14, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 0.7619, 16, nil, nil, nil, 2, 16, 20 },
							{ 61, 0.2381, 5, nil, nil, nil, 4, 5, 21 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 0.7164, 48, nil, nil, nil, 1, 27, 8, 2, 21, 8 },
							{ 61, 0.2836, 19, nil, nil, nil, 3, 19, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.7525, 383, 2, 275, 17, 1, 105, 12 },
							{ 61, 0.2475, 126, 3, 64, 14, 4, 34, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 0.7885, 123, 2, 108, 19, 10, 15, 20 },
							{ 61, 0.2115, 33, nil, nil, nil, 4, 17, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 1, 23, nil, nil, nil, 5, 23, 21 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 0.7255, 37, nil, nil, nil, 1, 22, 9, 2, 15, 9 },
							{ 61, 0.2745, 14, nil, nil, nil, 3, 11, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.7575, 453, 2, 320, 15, 1, 120, 14 },
							{ 61, 0.2425, 145, 3, 78, 13, 4, 45, 18, 13, 16, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 0.7661, 131, 2, 108, 19, 10, 23, 20 },
							{ 61, 0.2339, 40, nil, nil, nil, 4, 23, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 0.7619, 16, nil, nil, nil, 11, 16, 24 },
							{ 61, 0.2381, 5, nil, nil, nil, 4, 5, 21 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 0.6719, 43, nil, nil, nil, 2, 22, 9, 1, 21, 8 },
							{ 61, 0.3281, 21, nil, nil, nil, 3, 16, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.7349, 377, 2, 256, 17, 1, 116, 13 },
							{ 61, 0.2651, 136, 3, 69, 13, 4, 58, 19 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 0.7541, 138, nil, nil, nil, 16, 118, 22, 10, 20, 20 },
							{ 61, 0.2459, 45, nil, nil, nil, 4, 29, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 0.84, 21, nil, nil, nil, 11, 21, 23 },
							{ 61, 0.16, 4, nil, nil, nil, 4, 4, 21 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 0.7778, 35, nil, nil, nil, 11, 18, 9, 1, 17, 8 },
							{ 61, 0.2222, 10, nil, nil, nil, 3, 10, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.7317, 379, 2, 262, 18, 1, 117, 12 },
							{ 61, 0.2683, 139, 3, 67, 12, 12, 49, 18, 9, 20, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 0.7516, 115, 2, 99, 20, 10, 16, 20 },
							{ 61, 0.2484, 38, nil, nil, nil, 4, 21, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 0.8077, 21, nil, nil, nil, 14, 21, 23 },
							{ 61, 0.1923, 5, nil, nil, nil, 4, 5, 20 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 0.766, 36, nil, nil, nil, 2, 19, 9, 1, 17, 8 },
							{ 61, 0.234, 11, nil, nil, nil, 3, 11, 7 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.7351, 369, 11, 272, 17, 1, 97, 12 },
							{ 61, 0.2649, 133, 3, 64, 13, 12, 45, 19, 13, 14, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 0.806, 108, nil, nil, nil, 15, 90, 21, 10, 18, 20 },
							{ 61, 0.194, 26, nil, nil, nil, 12, 11, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 1, 12, nil, nil, nil, 2, 12, 22 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 60, 0.7843, 40, nil, nil, nil, 1, 25, 9, 11, 15, 9 },
							{ 61, 0.2157, 11, nil, nil, nil, 3, 11, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.7229, 407, 2, 258, 17, 1, 141, 12 },
							{ 61, 0.2771, 156, 3, 79, 13, 9, 17, 18, 4, 53, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 0.7439, 122, 2, 101, 19, 10, 21, 20 },
							{ 61, 0.2561, 42, nil, nil, nil, 12, 19, 20, 3, 13, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 0.7692, 10, nil, nil, nil, 2, 10, 21 },
							{ 61, 0.2308, 3, nil, nil, nil, 4, 3, 21 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["1"] = {
							{ 60, 1, 3, nil, nil, nil, 1, 3, 8 },
						},
						["2"] = {
							{ 60, 0.7445, 341, 1, 184, 9, 2, 147, 9 },
							{ 61, 0.2555, 117, 3, 99, 8, 4, 15, 9 },
						},
						["all"] = {
							{ 60, 0.7495, 353, 1, 191, 9, 2, 152, 9 },
							{ 61, 0.2505, 118, 3, 100, 8, 4, 15, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 60, 0.7168, 3440, 5, 2263, 17, 6, 1026, 15 },
							{ 61, 0.2832, 1359, 4, 424, 18, 3, 597, 14, 7, 46, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 60, 0.7578, 1089, 2, 883, 19, 8, 206, 21 },
							{ 61, 0.2422, 348, 4, 179, 20, 3, 83, 18, 9, 60, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 60, 0.8779, 187, nil, nil, nil, 5, 164, 22, 10, 23, 21 },
							{ 61, 0.1221, 26, nil, nil, nil, 4, 26, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 4, nil, nil, nil, 21, 4, 308704 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.811, 412, 2, 120, 228449, 20, 56, 246787, 21, 127, 247132 },
									{ 61, 0.189, 96, 3, 67, 256364, 4, 17, 241809 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.8154, 53, nil, nil, nil, 2, 19, 190101, 23, 12, 196958, 1, 13, 227364 },
									{ 61, 0.1846, 12, nil, nil, nil, 3, 9, 187036 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8571, 84, nil, nil, nil, 20, 14, 215540, 2, 24, 219123, 21, 30, 260573 },
									{ 61, 0.1429, 14, nil, nil, nil, 3, 14, 267507 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 4, nil, nil, nil, 21, 4, 308704 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.811, 412, 2, 120, 228449, 20, 56, 246787, 21, 127, 247132 },
									{ 61, 0.189, 96, 3, 67, 256364, 4, 17, 241809 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.8154, 53, nil, nil, nil, 2, 19, 190101, 23, 12, 196958, 1, 13, 227364 },
									{ 61, 0.1846, 12, nil, nil, nil, 3, 9, 187036 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8571, 84, nil, nil, nil, 20, 14, 215540, 2, 24, 219123, 21, 30, 260573 },
									{ 61, 0.1429, 14, nil, nil, nil, 3, 14, 267507 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 43, nil, nil, nil, 20, 30, 265526, 30, 13, 256872 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 13, nil, nil, nil, 20, 7, 261288 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 7, nil, nil, nil, 20, 7, 286326 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.8805, 604, 20, 217, 227666, 2, 112, 234697, 21, 115, 243161 },
									{ 61, 0.1195, 82, 3, 53, 246277, 4, 24, 231649 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.9091, 100, nil, nil, nil, 20, 51, 201455, 2, 14, 209885, 22, 13, 210258 },
									{ 61, 0.0909, 10, nil, nil, nil, 3, 6, 213926 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8148, 88, nil, nil, nil, 20, 35, 241809, 2, 24, 259042, 21, 17, 264009 },
									{ 61, 0.1852, 20, nil, nil, nil, 3, 14, 262036 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.925, 74, nil, nil, nil, 20, 23, 202469, 21, 26, 222014, 2, 14, 283296 },
									{ 61, 0.075, 6, nil, nil, nil, 3, 6, 258426 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 3, nil, nil, nil, 20, 3, 152793 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 7, nil, nil, nil, 20, 7, 251503 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 11, nil, nil, nil, 24, 11, 326293 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 3, nil, nil, nil, 24, 3, 333228 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.7604, 422, 2, 112, 311148, 21, 156, 299265, 20, 44, 329784 },
									{ 61, 0.2396, 133, nil, nil, nil, 3, 46, 330144, 4, 30, 318512, 24, 25, 314447 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.7857, 44, nil, nil, nil, 21, 22, 267991 },
									{ 61, 0.2143, 12, nil, nil, nil, 3, 5, 241337 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.7978, 71, nil, nil, nil, 2, 31, 327074, 21, 23, 280644 },
									{ 61, 0.2022, 18, nil, nil, nil, 3, 11, 341310 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.875, 70, nil, nil, nil, 21, 32, 282665, 20, 16, 264585 },
									{ 61, 0.125, 10, nil, nil, nil, 3, 10, 335167 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.7222, 13, nil, nil, nil, 20, 5, 306493 },
									{ 61, 0.2778, 5, nil, nil, nil, 3, 5, 331598 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 29, nil, nil, nil, 31, 24, 419340 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 4, nil, nil, nil, 31, 4, 403638 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.8388, 1124, 2, 246, 331641, 20, 157, 335756, 21, 336, 330294 },
									{ 61, 0.1612, 216, 3, 122, 329658, 4, 61, 336688, 27, 18, 347245 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.8724, 171, nil, nil, nil, 21, 48, 294313, 2, 40, 297188, 23, 36, 285481 },
									{ 61, 0.1276, 25, nil, nil, nil, 3, 19, 301358 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8403, 200, nil, nil, nil, 20, 38, 361015, 2, 47, 360717, 21, 58, 362052 },
									{ 61, 0.1597, 38, nil, nil, nil, 3, 21, 363154, 4, 17, 362323 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.8701, 67, nil, nil, nil, 20, 26, 280230, 21, 19, 312085, 2, 12, 292991 },
									{ 61, 0.1299, 10, nil, nil, nil, 3, 10, 303175 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 5, nil, nil, nil, 20, 5, 238051 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8, 12, nil, nil, nil, 20, 5, 305816 },
									{ 61, 0.2, 3, nil, nil, nil, 3, 3, 311147 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 34, nil, nil, nil, 25, 8, 244509, 19, 18, 284038 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 3, nil, nil, nil, 25, 3, 234480 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 3, nil, nil, nil, 19, 3, 289099 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.8737, 830, 20, 152, 243648, 2, 153, 246649, 21, 235, 242443 },
									{ 61, 0.1263, 120, 3, 66, 274219, 4, 28, 237414 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.9708, 133, nil, nil, nil, 20, 21, 218313, 21, 41, 221256, 22, 21, 206815 },
									{ 61, 0.0292, 4, nil, nil, nil, 4, 4, 218456 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8671, 137, nil, nil, nil, 2, 42, 273824, 20, 28, 277855, 21, 32, 281888 },
									{ 61, 0.1329, 21, nil, nil, nil, 3, 15, 274699 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.8899, 97, nil, nil, nil, 20, 23, 301222, 21, 25, 304003, 2, 24, 308284 },
									{ 61, 0.1101, 12, nil, nil, nil, 3, 12, 314715 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 14, nil, nil, nil, 20, 7, 248321 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 3, nil, nil, nil, 21, 3, 332394 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 44, nil, nil, nil, 23, 35, 251657 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 5, nil, nil, nil, 23, 5, 244902 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 3, nil, nil, nil, 29, 3, 281738 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.8735, 808, 21, 273, 216610, 2, 158, 219598, 20, 97, 217082 },
									{ 61, 0.1265, 117, 3, 70, 212302, 4, 32, 213177 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.8913, 123, nil, nil, nil, 21, 41, 191709, 23, 31, 184215, 2, 24, 199379 },
									{ 61, 0.1087, 15, nil, nil, nil, 3, 10, 178925 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8488, 146, nil, nil, nil, 2, 30, 220395, 20, 24, 237067, 21, 44, 245658 },
									{ 61, 0.1512, 26, nil, nil, nil, 3, 19, 246990 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.8952, 94, nil, nil, nil, 20, 24, 203297, 21, 22, 216689, 2, 25, 200290 },
									{ 61, 0.1048, 11, nil, nil, nil, 3, 11, 235844 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 10, nil, nil, nil, 20, 7, 177518 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.6667, 12, nil, nil, nil, 21, 5, 233638 },
									{ 61, 0.3333, 6, nil, nil, nil, 3, 6, 220789 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9344, 57, nil, nil, nil, 23, 43, 244612 },
									{ 61, 0.0656, 4, nil, nil, nil, 3, 4, 269616 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 5, nil, nil, nil, 23, 5, 216992 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 8, nil, nil, nil, 23, 8, 262795 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.8649, 1242, 20, 198, 227659, 21, 407, 231398, 2, 253, 236642 },
									{ 61, 0.1351, 194, 3, 112, 233456, 4, 42, 217076, 27, 18, 203548 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.8787, 210, nil, nil, nil, 23, 55, 203649, 20, 26, 208457, 21, 78, 202741 },
									{ 61, 0.1213, 29, nil, nil, nil, 3, 17, 209855 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8621, 200, nil, nil, nil, 21, 63, 251146, 20, 31, 243830, 2, 43, 239480 },
									{ 61, 0.1379, 32, nil, nil, nil, 3, 24, 252059 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.9009, 100, nil, nil, nil, 20, 26, 209870, 21, 30, 221769, 23, 12, 183648 },
									{ 61, 0.0991, 11, nil, nil, nil, 3, 11, 291315 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 3, nil, nil, nil, 23, 3, 161872 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 16, nil, nil, nil, 1, 8, 229767 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.5294, 18, nil, nil, nil, 24, 18, 567230 },
									{ 60, 0.4706, 16, nil, nil, nil, 32, 10, 582336 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 4, nil, nil, nil, 24, 4, 508487 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 5, nil, nil, nil, 24, 5, 586870 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.8337, 1033, 2, 245, 446421, 21, 360, 447120, 20, 122, 447980 },
									{ 61, 0.1663, 206, 3, 115, 451966, 4, 44, 447570, 24, 16, 450443 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.8919, 165, nil, nil, nil, 2, 48, 435131, 21, 63, 431171, 20, 23, 425109 },
									{ 61, 0.1081, 20, nil, nil, nil, 3, 15, 433158 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.7905, 166, nil, nil, nil, 2, 43, 475856, 21, 66, 476077, 20, 18, 474012 },
									{ 61, 0.2095, 44, nil, nil, nil, 3, 24, 470822, 4, 14, 466126 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.871, 54, nil, nil, nil, 20, 20, 362907, 21, 15, 396140 },
									{ 61, 0.129, 8, nil, nil, nil, 3, 8, 397447 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.5, 3, nil, nil, nil, 20, 3, 385769 },
									{ 61, 0.5, 3, nil, nil, nil, 3, 3, 393984 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.6786, 19, nil, nil, nil, 28, 8, 240870 },
									{ 60, 0.3214, 9, nil, nil, nil, 21, 6, 236848 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.7711, 667, 21, 265, 208233, 2, 165, 200931, 20, 62, 208517 },
									{ 61, 0.2289, 198, 3, 88, 214676, 4, 39, 198629, 28, 29, 184038 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.7917, 76, nil, nil, nil, 21, 31, 167190, 2, 24, 176300 },
									{ 61, 0.2083, 20, nil, nil, nil, 3, 9, 154456 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8176, 121, nil, nil, nil, 21, 41, 228157, 2, 42, 224498, 20, 14, 248445 },
									{ 61, 0.1824, 27, nil, nil, nil, 3, 15, 224343 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.8932, 92, nil, nil, nil, 20, 17, 194699, 2, 25, 202277, 21, 32, 177220 },
									{ 61, 0.1068, 11, nil, nil, nil, 3, 11, 241294 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 16, nil, nil, nil, 2, 6, 206825 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.8473, 383, nil, nil, nil, 23, 174, 248936, 21, 57, 261412, 20, 40, 265526 },
									{ 61, 0.1527, 69, nil, nil, nil, 24, 36, 335897, 3, 16, 279094 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.7654, 62, nil, nil, nil, 23, 25, 220605, 25, 13, 228496 },
									{ 61, 0.2346, 19, nil, nil, nil, 24, 16, 395280 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8462, 44, nil, nil, nil, 23, 24, 262795 },
									{ 61, 0.1538, 8, nil, nil, nil, 24, 8, 334328 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.825, 7194, 20, 1125, 225594, 2, 1473, 220155, 21, 2227, 223395 },
									{ 61, 0.175, 1526, 3, 718, 224995, 4, 316, 218451, 24, 88, 298406 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.8789, 1256, 20, 176, 204698, 21, 399, 200121, 2, 245, 198833 },
									{ 61, 0.1211, 173, nil, nil, nil, 3, 83, 199682, 4, 43, 197267, 26, 12, 232645 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8171, 1376, 2, 314, 245787, 20, 235, 250514, 21, 417, 245658 },
									{ 61, 0.1829, 308, 3, 150, 247562, 4, 94, 233694, 27, 29, 252273 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 0.8817, 693, 20, 175, 206872, 21, 225, 203169, 2, 151, 191872 },
									{ 61, 0.1183, 93, nil, nil, nil, 3, 90, 235343 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 87, nil, nil, nil, 20, 28, 170118, 2, 22, 147783, 1, 19, 151522 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8333, 135, nil, nil, nil, 20, 36, 244743, 21, 48, 237276, 2, 29, 215235 },
									{ 61, 0.1667, 27, nil, nil, nil, 3, 27, 234842 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 5, nil, nil, nil, 19, 5, 289818 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 60, 1, 3, nil, nil, nil, 20, 3, 270418 },
								},
								["2"] = {
									{ 60, 0.8526, 972, 2, 277, 253857, 20, 127, 247106, 21, 269, 252685 },
									{ 61, 0.1474, 168, 3, 102, 253706, 4, 33, 252555, 9, 13, 261494 },
								},
								["all"] = {
									{ 60, 0.8491, 996, 2, 290, 254000, 20, 131, 247927, 21, 270, 252685 },
									{ 61, 0.1509, 177, 3, 108, 252734, 4, 36, 248262, 9, 13, 261494 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.9108, 143, nil, nil, nil, 2, 41, 229915, 20, 24, 231952, 21, 38, 226528 },
									{ 61, 0.0892, 14, nil, nil, nil, 3, 10, 227508 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8643, 172, 2, 64, 263006, 20, 30, 264446, 22, 21, 267538 },
									{ 61, 0.1357, 27, nil, nil, nil, 3, 21, 264305 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 25, nil, nil, nil, 2, 10, 194166 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 3, nil, nil, nil, 2, 3, 126101 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 3, nil, nil, nil, 20, 3, 245954 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 5, nil, nil, nil, 19, 5, 289818 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 60, 1, 3, nil, nil, nil, 20, 3, 270418 },
								},
								["2"] = {
									{ 60, 0.8526, 972, 2, 277, 253857, 20, 127, 247106, 21, 269, 252685 },
									{ 61, 0.1474, 168, 3, 102, 253706, 4, 33, 252555, 9, 13, 261494 },
								},
								["all"] = {
									{ 60, 0.8491, 996, 2, 290, 254000, 20, 131, 247927, 21, 270, 252685 },
									{ 61, 0.1509, 177, 3, 108, 252734, 4, 36, 248262, 9, 13, 261494 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 0.9108, 143, nil, nil, nil, 2, 41, 229915, 20, 24, 231952, 21, 38, 226528 },
									{ 61, 0.0892, 14, nil, nil, nil, 3, 10, 227508 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 0.8643, 172, 2, 64, 263006, 20, 30, 264446, 22, 21, 267538 },
									{ 61, 0.1357, 27, nil, nil, nil, 3, 21, 264305 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 60, 1, 25, nil, nil, nil, 2, 10, 194166 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 60, 1, 3, nil, nil, nil, 2, 3, 126101 },
								},
							},
							["median"] = {
								["all"] = {
									{ 60, 1, 3, nil, nil, nil, 20, 3, 245954 },
								},
							},
						},
					},
				},
			},
		},
		["73"] = {
			["prefix"] = "CkEAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"kBAAGzYmZmZmxsZmZZGjxImxwyMzMzYGmZAAAAwyMDwMGgB2glFjGzAYWiZ2AmZGGbAwMDAAzAjB",
				"0yAAAjZYmZmZGziZmlZMGz0YGDLmZmZMDzMAAAAYZAYGDwAbw2iRjZAMLxMbwMzMDjFAYmBAgBMG",
				"0yAAAjZmxMzMDziZmlZMGjGzYYxMzMjZYmBAAAALzMAGDwALw2iRjZAMLxMbwYmZYsBAzMAAMDMG",
				"0yAAAjZYmZmZGzmZmlZMGz0YGzYZMzMDzYmBAAAALDAzYAgNzYYjMwMsQjZWgZGzgZDAwMDAYAjB",
				"kBAAGzwMzMzMmNzMLzYMGNmxwiZmZGzwMDAAAAWmZAmxAMwGssY0YGAzSMzGMmZGMbAwMDAAzAjB",
				"kBAAGzYmZmZmxsZmZZGjxoxMGWMzMzYGmZAAAAwyMDwMGgB2glFjGzAYWiZ2AmZGMbAwMDAAzAjB",
				"0CAAYMjxMzMzY2MzsMjxY0MzYmNmZmZMDzMAAAAYZmBYGDAsZGDbkBmhFaMzCMmZGGAAMzAAMwYA",
				"0yAAAjZmxMzMDzmZmlZMGjGzYstYmZmxMMzAAAAglZGAjBYgFYbxoxMAmlYmNYMzMMAAzMAAMDMG",
				"0yAAAjZMzMzMDzmZmlZMGjGzYYxMzMjZYmBAAAALzMAGDwALw2iRjZAMLxMbwYmZYsAAzMAAMDMG",
				"0yAAAjZmZmZmZY2MzsMjxY0YGDLmZmZMDzMAAAAYZmBwYAGYBWWMaMDgZJmZDGmZYsBAzMAAMDMG",
				"0yAAAjZMzMzMDzmZmlZMGjGzYYxMzMjZYmBAAAALzMAGDwAbw2iRjZAMLxMbwYmZYsAAzMAAMDMG",
				"0yAAAjZmxMzMDzmZmlZMGjGzYYxMzMjZYmBAAAALzMAGDwALw2iRjZAMLxMbwYmZYsBAzMAAMDMG",
				"0yAAAjZMzMzMDzmZmlZMGjGzYYxMzMjZYmBAAAALzMAGDwALw2iRjZAMLxMbwYmZYsBAzMAAMDMG",
				"0yAAAjZGzMzYGzmZmlZMGjGzYGLzMzMDzYmBAAAALDAzYAGYD2WMaMDgZJmZDmZMDmFAYmBAgBMG",
				"0yAAAjZmxMzMDziZmlZMGjGzYstYmZmxMMzAAAAglZGAjBYgFYbxoxMAmlYmNYMzMMAAzMAAMDMG",
				"0yAAAjZmZmZGDzmZmlZMGjGzYYxMzMjZYmBAAAALzMAGDwAbwyiRjZAMLxMbwYmZYsBAzMAAMDMG",
				"0yAAAjZmZmZmZY2MzsMjxY0YGDLmZmZMDzMAAAAYZmBwYAGYB2WMaMDgZJmZDGmZYsBAzMAAMDMG",
				"0yAAAjZmxMzMDziZmlZMGjGzYYxMzMjZYmBAAAALzMAGDwALw2iRjZAMLxMbwYmZYsAAzMAAMDMG",
				"kBAAGzYmZmZmxsZmZZGjxoxMGWmxMzYGmZAAAAwyMDwMGgB2glFjGzAYWiZ2AmZGGbAwMDAAzAjB",
				"kBAAGzwMzMzMmNzMLzYMGNmxwiZmZGzwMDAAAAWmZAmxAMwGssY0YGAzSMzGMmZGGLAwMDAAzAjB",
				"0yAAAjZmZmZGDzmZmlZMGjGzYstYmZmxMMzAAAAglZGAjBYgNYZxoxMAmlYmNYMzMMAAzMAAMDMG",
				"EAAwYGmZmZmxsZmZZYMGNMzMLmxMzYmxMDAAAAWmZAmxAAbmxwCZgZYhGzsgZmZGYAAYmBAMDMG",
				"0yAAAjZmZmZmZY2MzsMjxY0wYstMzMzMMjZGAAAAsMzAYMADsAbLGNmBwsEzsBDzMMAAzMAAMDMG",
				"0yAAAjZmZmZmZY2MzsMjxY0YGDLzYmZMDzMAAAAYZmBwYAGYDWWMaMDgZJmZDMmZwsBAzMAAMDMG",
				"kBAAGzwMzMzMmNzMLzYMGNmxwiZmZGzwMDAAAAWmZAmxAMwGssY0YGAzSMzGMmZGMLAwMDAAzAjB",
				"0yAAAjZmZmZmZY2MzsMMGjGzYYxMzMjZYmBAAAALzMAGDwAbw2iRjZAMLxMbwYmZwsBAzMAAMDMG",
				"kBAAGzMmZmxMmFzMLDjxohZGbLzMzMDDzMAAAAYZmBYmlBYgNYZxoxMAmtYmNYMzMYAAzMAAMDMG",
				"0yAAAzMzYmZGzY2MzsMjxYmGmZYZMzMDzYmBAAAAbDAzYAGYD2WMaMDgZLmZDmxMDmNAYmBAgBMG",
				"02AAAzMDzMzMzMz2MGDjxohZmZbZmZmZwYmBAAAALDAzYAgNzYYjMwMsQjZWYMDzwMAAMzAAMwYA",
				"02AAAzMjZmZmZmZ2MmlhxY0MmZmNzMzMDGzMAAAAYZAYGDAsYGDbkBmhFaMzCDDzwMAAMzAAMwYA",
				"02AAAzMDzMzMzMzmxsMMGz0wYYZmZmZwYmBAAAALDAzYAgFzYYjMwMsQjZWYMjZGMbAAmZAAzAjB",
				"02AAAzMzYmZGzMz2MGDjxohZmxyMzMzgxMDAAAAWGAmxAMwGssY0YGAzWMzGjZYGmZDAmZAAwAjB",
				"02AAAzMDzMzMzY2MmlhHwYmGzYGLzMzMDDzMAAAAYZMAzYAGYDWWMaMDgZLmZDzMmZwsBAzMAAMgxA",
				"02AAAzMzYmZGmZ2mxsMMGjGmZmllZmZmBjZGAAAAsMAMjBA2MjhNyAzwCNmZhxMMDGAAmZAAzAjB",
				"02AAAzMzwMzYmZ2mxsMMGjGmZmllZmZmBjZGAAAAsMGgZMADsBLLGNmBwsFzsxwwMMDAYmBAADMG",
				"02AAAzMDzMzMmZ2mxsMMGz0wYstMzMzMYMzAAAAglBgZMAwiZMsRGYGWoxMLMmxMDGAAmZAAzAjB",
				"02AAAzMzYmZGmZ2mxsMMGjmxYGLzMzMDGzMAAAAYZAYGDAsYGDbkBmhFaMzCjZYGMbAAmZAAzAjB",
				"02AAAzMDzMzMzMzmxsMMGjGmZGLzMzMDGzMAAAAYZAYGDAsZGDbkBmhFaMzCjZYGMbAAmZAAzAjB",
				"02AAAzMDzMzMzMz2MGDjxohZGWmZmZGMmZAAAAwyAwMGAYzMG2IDMDL0YmFGzYmBzGAgZGAwMwYA",
				"02AAAzMjZmZmZmZ2mxYYMGNjZmZzMzMzgxMDAAAAWGAmxAALmxwGZgZYhGzswwwMMDAAzMAADMG",
				"02AAAzMzMzMzYmZ2MGDjxohZmZbZmZmZwYmBAAAALDAzYAgFzYYjMwMsQjZWYMDzgBAgZGAwMwYA",
				"02AAAzMjZmZmZmZ2MGDjxohZmZbZmZmZwYmBAAAALDAzYAgNzYYjMwMsQjZWYMDzwMAAMzAAMwYA",
				"02AAAzMjZmZmZmZ2MGDjxoZMzMbmZmZGMmZAAAAwyAwMGAYxMG2IDMDL0YmFGzwMMDAAzMAADMG",
				"02AAAzMjZmZmZmZ2MGDjxMNMzMbLzMzMDGzMAAAAYZAYGDAsZGDbkBmhFaMzCjZYGMAAMzAAGwYA",
				"02AAAzMzYmZGzMz2MmlhxY0YmZmNzMzMjZYmBAAAALjBYGDwAbwyiRjZAMLxMbghZwAAmZAAYAjB",
				"02AAAzMzYmZGzMz2MGDjxohZGWmZmZGMmZAAAAwyAwMGgB2glFjGzAY2iZ2YMjZGMbAwMDAAzAjB",
				"02AAAzMDzMzMmZ2mxsMMGjGmZmNzMzMDGzMAAAAYZMAzYAgFzYYjMwMsQjZWgZYGMbAAmZAAzAjB",
				"02AAAzMzwMzYmZ2mxsMMGjGmZstMzMzMYMzAAAAglxAMjBYgNYZxoxMAmlYmNGGzMYAAzMAAMDMG",
				"0yAAAzMzYmZGzYWMzsMMGz0wMjlFzMzMmhZGAAAAsMzAMjBYgNYZxoxMAmtYsBDzMYAAzMAAMDMG",
				"02AAAzMDzMzMmZ2mxsMMGjGmZmtlZmZmBjZGAAAAsMAMjBA2MjhNyAzwCNmZhxMMDGAAmZAAzAjB",
				"02AAAzMzYmZGmZ2mxsMMGjmxMzsZmZmZAzMAAAAYZMAzYAgFzYYjMwMsQjZWgZYGMbAAmZAAzAjB",
			},
			["heroTrees"] = {
				["61"] = {
					["name"] = "Mountain Thane",
					["slug"] = "mountain-thane",
				},
				["62"] = {
					["name"] = "Colossus",
					["slug"] = "colossus",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 61, 1, 105, nil, nil, nil, 1, 60, 9, 3, 19, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 61, 1, 689, 3, 80, 15, 1, 250, 13, 25, 70, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 61, 1, 115, nil, nil, nil, 26, 3, 22, 6, 27, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 61, 1, 4, nil, nil, nil, 12, 4, 23 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 61, 1, 79, nil, nil, nil, 24, 13, 9, 1, 40, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 61, 1, 752, 3, 69, 15, 2, 50, 13, 1, 293, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 61, 1, 122, nil, nil, nil, 24, 5, 23, 5, 21, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 61, 1, 3, nil, nil, nil, 12, 3, 21 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 61, 1, 82, nil, nil, nil, 6, 47, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 61, 1, 697, 6, 271, 16, 8, 25, 22, 25, 70, 19 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 61, 1, 127, nil, nil, nil, 8, 14, 22, 25, 19, 21 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 61, 1, 84, nil, nil, nil, 1, 42, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 61, 1, 833, 3, 96, 14, 1, 317, 13, 16, 15, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 61, 1, 137, nil, nil, nil, 17, 4, 23, 18, 24, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 61, 1, 4, nil, nil, nil, 12, 4, 22 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 61, 0.9667, 87, nil, nil, nil, 1, 52, 9, 2, 14, 8 },
							{ 62, 0.0333, 3, nil, nil, nil, 4, 3, 7 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 61, 0.9956, 680, 6, 261, 14, 3, 63, 14, 12, 25, 18 },
							{ 62, 0.0044, 3, nil, nil, nil, 22, 3, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 61, 1, 107, nil, nil, nil, 23, 3, 22, 15, 15, 21, 12, 12, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 61, 1, 3, nil, nil, nil, 12, 3, 22 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 61, 1, 67, nil, nil, nil, 19, 42, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 61, 1, 719, 6, 254, 14, 2, 60, 13, 20, 55, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 61, 1, 107, nil, nil, nil, 17, 4, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 61, 1, 12, nil, nil, nil, 13, 6, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 61, 1, 86, nil, nil, nil, 1, 45, 9, 2, 14, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 61, 1, 700, 3, 82, 15, 1, 243, 12, 9, 13, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 61, 1, 106, nil, nil, nil, 21, 5, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 61, 1, 6, nil, nil, nil, 3, 3, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 61, 1, 106, nil, nil, nil, 14, 7, 9, 1, 53, 8, 2, 17, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 61, 1, 897, 6, 307, 15, 3, 74, 15, 9, 15, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 61, 1, 132, nil, nil, nil, 9, 8, 22, 15, 19, 21 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 61, 0.9896, 858, 1, 410, 9, 2, 98, 8, 3, 79, 9 },
							{ 62, 0.0104, 9, nil, nil, nil, 4, 9, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 61, 0.9967, 7262, 5, 651, 17, 6, 2320, 15, 3, 579, 14 },
							{ 62, 0.0033, 24, nil, nil, nil, 7, 4, 18, 4, 13, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 61, 0.9978, 1370, nil, nil, nil, 8, 72, 22, 9, 56, 22, 10, 19, 22 },
							{ 62, 0.0022, 3, nil, nil, nil, 7, 3, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 61, 1, 112, nil, nil, nil, 11, 7, 23, 12, 24, 22, 13, 20, 22 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 15, nil, nil, nil, 33, 5, 277723 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 3, nil, nil, nil, 33, 3, 277698 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8812, 304, 28, 58, 219378, 3, 22, 242444, 32, 21, 230202 },
									{ 62, 0.1188, 41, nil, nil, nil, 43, 12, 219958 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 0.6286, 22, nil, nil, nil, 28, 11, 191295 },
									{ 62, 0.3714, 13, nil, nil, nil, 43, 8, 210186 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 43, nil, nil, nil, 28, 9, 220886 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 5, nil, nil, nil, 28, 5, 297068 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 15, nil, nil, nil, 33, 5, 277723 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 3, nil, nil, nil, 33, 3, 277698 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8812, 304, 28, 58, 219378, 3, 22, 242444, 32, 21, 230202 },
									{ 62, 0.1188, 41, nil, nil, nil, 43, 12, 219958 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 0.6286, 22, nil, nil, nil, 28, 11, 191295 },
									{ 62, 0.3714, 13, nil, nil, nil, 43, 8, 210186 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 43, nil, nil, nil, 28, 9, 220886 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 5, nil, nil, nil, 28, 5, 297068 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8333, 20, nil, nil, nil, 33, 8, 269177 },
									{ 62, 0.1667, 4, nil, nil, nil, 41, 4, 253186 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 3, nil, nil, nil, 35, 3, 261945 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.7924, 416, 28, 105, 235573, 1, 68, 263144, 32, 26, 214518 },
									{ 62, 0.2076, 109, nil, nil, nil, 42, 42, 263404, 36, 18, 253706, 43, 12, 243927 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 0.9245, 49, nil, nil, nil, 28, 16, 215090 },
									{ 62, 0.0755, 4, nil, nil, nil, 44, 4, 205198 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.9189, 68, nil, nil, nil, 28, 19, 257614 },
									{ 62, 0.0811, 6, nil, nil, nil, 43, 3, 268916 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8974, 35, nil, nil, nil, 28, 15, 236961 },
									{ 62, 0.1026, 4, nil, nil, nil, 31, 4, 294367 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 3, nil, nil, nil, 28, 3, 286729 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 10, nil, nil, nil, 45, 7, 336890 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 3, nil, nil, nil, 45, 3, 334793 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8785, 412, 28, 89, 291253, 46, 64, 290858, 1, 62, 307719 },
									{ 62, 0.1215, 57, nil, nil, nil, 29, 13, 297615, 36, 12, 275475 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 35, nil, nil, nil, 28, 15, 254577 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.8833, 53, nil, nil, nil, 28, 14, 337923 },
									{ 62, 0.1167, 7, nil, nil, nil, 36, 7, 341694 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.9118, 31, nil, nil, nil, 28, 18, 294998 },
									{ 62, 0.0882, 3, nil, nil, nil, 31, 3, 342029 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 9, nil, nil, nil, 28, 6, 294998 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.9524, 60, nil, nil, nil, 32, 10, 422369 },
									{ 62, 0.0476, 3, nil, nil, nil, 47, 3, 466434 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 3, nil, nil, nil, 48, 3, 395203 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 3, nil, nil, nil, 49, 3, 464074 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8301, 777, 28, 169, 328241, 1, 155, 347323, 32, 48, 331810 },
									{ 62, 0.1699, 159, nil, nil, nil, 29, 39, 346430, 50, 28, 348141, 36, 24, 322360 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 0.8947, 68, nil, nil, nil, 28, 22, 281181, 6, 17, 299871 },
									{ 62, 0.1053, 8, nil, nil, nil, 31, 5, 308977 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.8188, 113, nil, nil, nil, 28, 33, 357931, 19, 27, 362108 },
									{ 62, 0.1812, 25, nil, nil, nil, 50, 6, 359006 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 27, nil, nil, nil, 28, 10, 264766 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 7, nil, nil, nil, 14, 4, 310704 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.9286, 39, nil, nil, nil, 32, 10, 239966 },
									{ 62, 0.0714, 3, nil, nil, nil, 34, 3, 283279 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 3, nil, nil, nil, 35, 3, 231450 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8149, 559, 28, 133, 243959, 32, 55, 239519, 1, 91, 272528 },
									{ 62, 0.1851, 127, nil, nil, nil, 29, 42, 296451, 31, 19, 248223, 36, 17, 259930 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 0.8947, 51, nil, nil, nil, 28, 21, 205926, 32, 13, 218523 },
									{ 62, 0.1053, 6, nil, nil, nil, 39, 6, 202266 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.9223, 95, nil, nil, nil, 28, 22, 286686, 32, 12, 288318, 19, 15, 274734 },
									{ 62, 0.0777, 8, nil, nil, nil, 36, 5, 262409 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.9206, 58, nil, nil, nil, 28, 17, 278602, 1, 14, 310941 },
									{ 62, 0.0794, 5, nil, nil, nil, 31, 5, 298335 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 6, nil, nil, nil, 28, 6, 220843 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 4, nil, nil, nil, 32, 4, 333050 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.9032, 28, nil, nil, nil, 32, 10, 256803 },
									{ 62, 0.0968, 3, nil, nil, nil, 34, 3, 278167 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 4, nil, nil, nil, 32, 4, 247953 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 6, nil, nil, nil, 32, 3, 272699 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8864, 585, 28, 136, 218159, 32, 47, 209041, 1, 91, 224413 },
									{ 62, 0.1136, 75, nil, nil, nil, 31, 20, 209978, 36, 18, 200309, 29, 14, 225825 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 0.8873, 63, nil, nil, nil, 28, 19, 191340, 32, 12, 193814, 19, 17, 193979 },
									{ 62, 0.1127, 8, nil, nil, nil, 36, 5, 200309 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.9605, 73, nil, nil, nil, 28, 27, 243065, 19, 13, 237959 },
									{ 62, 0.0395, 3, nil, nil, nil, 37, 3, 240891 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.9138, 53, nil, nil, nil, 28, 18, 212072, 1, 12, 207951 },
									{ 62, 0.0862, 5, nil, nil, nil, 31, 5, 223112 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 3, nil, nil, nil, 28, 3, 174937 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.6, 6, nil, nil, nil, 28, 3, 225557 },
									{ 62, 0.4, 4, nil, nil, nil, 31, 4, 226546 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.9589, 70, nil, nil, nil, 32, 18, 233411 },
									{ 62, 0.0411, 3, nil, nil, nil, 34, 3, 265943 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 5, nil, nil, nil, 32, 5, 212481 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8648, 838, 28, 183, 222202, 32, 76, 220169, 1, 142, 233984 },
									{ 62, 0.1352, 131, nil, nil, nil, 31, 34, 235671, 38, 30, 209809, 36, 20, 201770 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 0.8947, 102, nil, nil, nil, 28, 31, 210118, 32, 16, 205330, 6, 21, 206836 },
									{ 62, 0.1053, 12, nil, nil, nil, 38, 9, 192587 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.8219, 120, nil, nil, nil, 28, 31, 242002, 32, 15, 244638, 1, 16, 255782 },
									{ 62, 0.1781, 26, nil, nil, nil, 31, 7, 255449 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.9322, 55, nil, nil, nil, 28, 16, 209764, 1, 16, 230247 },
									{ 62, 0.0678, 4, nil, nil, nil, 31, 4, 250342 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 3, nil, nil, nil, 28, 3, 175194 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 6, nil, nil, nil, 14, 3, 223624 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.9412, 48, nil, nil, nil, 27, 17, 528615 },
									{ 62, 0.0588, 3, nil, nil, nil, 51, 3, 593813 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 10, nil, nil, nil, 27, 5, 522312 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 5, nil, nil, nil, 27, 5, 585038 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8663, 797, 28, 169, 442729, 1, 144, 451142, 32, 40, 441454 },
									{ 62, 0.1337, 123, nil, nil, nil, 36, 39, 435594, 31, 18, 458380, 29, 16, 454702 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 0.92, 92, nil, nil, nil, 28, 34, 425198, 19, 15, 431764 },
									{ 62, 0.08, 8, nil, nil, nil, 36, 8, 436483 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.9137, 127, nil, nil, nil, 28, 24, 474025, 19, 30, 478361 },
									{ 62, 0.0863, 12, nil, nil, nil, 36, 9, 438167 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 27, nil, nil, nil, 1, 9, 355872 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 7, nil, nil, nil, 1, 4, 365968 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 39, nil, nil, nil, 32, 12, 227209 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 7, nil, nil, nil, 32, 4, 216481 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 4, nil, nil, nil, 33, 4, 273454 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8853, 625, 28, 159, 210132, 32, 55, 207348, 1, 93, 203580 },
									{ 62, 0.1147, 81, nil, nil, nil, 36, 18, 178266, 31, 14, 194096, 40, 13, 182032 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 0.8313, 69, nil, nil, nil, 28, 19, 184929, 1, 12, 185310 },
									{ 62, 0.1687, 14, nil, nil, nil, 37, 6, 162858 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.9434, 100, nil, nil, nil, 28, 31, 226038, 1, 23, 223679 },
									{ 62, 0.0566, 6, nil, nil, nil, 40, 3, 226995 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.92, 46, nil, nil, nil, 28, 15, 211296, 1, 14, 192195 },
									{ 62, 0.08, 4, nil, nil, nil, 31, 4, 214813 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 1, 6, nil, nil, nil, 28, 3, 211296 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.9247, 430, nil, nil, nil, 32, 73, 230787, 27, 47, 253941, 33, 42, 246691 },
									{ 62, 0.0753, 35, nil, nil, nil, 34, 12, 272642 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 76, nil, nil, nil, 32, 19, 211950, 35, 17, 224437 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.902, 46, nil, nil, nil, 27, 16, 271726 },
									{ 62, 0.098, 5, nil, nil, nil, 34, 5, 276987 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.859, 5787, 28, 1158, 218863, 32, 448, 210325, 1, 901, 219497 },
									{ 62, 0.141, 950, nil, nil, nil, 36, 166, 201247, 31, 146, 213159, 29, 165, 212283 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 0.8642, 789, 28, 190, 196821, 32, 85, 191953, 1, 117, 193682 },
									{ 62, 0.1358, 124, nil, nil, nil, 36, 30, 190479, 31, 19, 193333, 37, 14, 162858 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.8584, 1000, 28, 212, 244227, 32, 82, 235520, 1, 167, 248638 },
									{ 62, 0.1416, 165, nil, nil, nil, 36, 43, 249716, 31, 23, 247776, 29, 19, 238122 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.9308, 390, nil, nil, nil, 28, 116, 202165, 1, 104, 241643, 14, 54, 183766 },
									{ 62, 0.0692, 29, nil, nil, nil, 31, 29, 212905 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 1, 38, nil, nil, nil, 28, 17, 163283, 14, 13, 137558 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.8738, 90, nil, nil, nil, 32, 23, 242484, 28, 21, 232078, 14, 15, 236431 },
									{ 62, 0.1262, 13, nil, nil, nil, 31, 13, 223112 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 5, nil, nil, nil, 27, 5, 285519 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8387, 603, 28, 119, 248049, 1, 102, 246538, 3, 31, 248991 },
									{ 62, 0.1613, 116, nil, nil, nil, 29, 31, 248074, 30, 27, 232242, 31, 16, 247548 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 0.8621, 75, nil, nil, nil, 28, 22, 211953, 1, 13, 228128 },
									{ 62, 0.1379, 12, nil, nil, nil, 29, 5, 231943 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.9159, 98, nil, nil, nil, 28, 30, 261028, 1, 19, 266597 },
									{ 62, 0.0841, 9, nil, nil, nil, 29, 5, 268750 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 12, nil, nil, nil, 1, 5, 224654 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 5, nil, nil, nil, 27, 5, 285519 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 61, 0.8387, 603, 28, 119, 248049, 1, 102, 246538, 3, 31, 248991 },
									{ 62, 0.1613, 116, nil, nil, nil, 29, 31, 248074, 30, 27, 232242, 31, 16, 247548 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 61, 0.8621, 75, nil, nil, nil, 28, 22, 211953, 1, 13, 228128 },
									{ 62, 0.1379, 12, nil, nil, nil, 29, 5, 231943 },
								},
							},
							["median"] = {
								["all"] = {
									{ 61, 0.9159, 98, nil, nil, nil, 28, 30, 261028, 1, 19, 266597 },
									{ 62, 0.0841, 9, nil, nil, nil, 29, 5, 268750 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 61, 1, 12, nil, nil, nil, 1, 5, 224654 },
								},
							},
						},
					},
				},
			},
		},
		["102"] = {
			["prefix"] = "CYGAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"WoMbNMmZgxsMzMzMLMgZZmlZWYmxGLzsMGzM2wAgx22MDGz2IwEAAAgFmZmZwmxMGDAAzMYZA",
				"WoMbNjxMDwsMzMzMYwYWmZZmFmZsxyMLjZGjNMMAjttZGMmtRgJAAAALMzMzgNjZMGAAmZwyA",
				"WoMbNMmZgxsMzMzMLMgxMLzswMzswyMLjxMjNMAYssNzgxsNCMBAAAYhZmZgNjZMmBAwMDWGA",
				"WoMbNMmZgxsMzMzMLMgZZmlx2MmxGLzYmZGmFMAYAW2GLYamZbEAAAgNmZmZwmxMGzAYmBAGA",
				"WoMbNjxMDwsYmZmZhBjZZmlZWYmxGLzsMmZM2wwAM22mZwY2GBmAAAAsYmZmZwmhxYAAYmBLDA",
				"WoMbNMmZgxsMzMzMLMgxMLzsYmZswyMLjxMjNMAYstNzgxsNCMBAAAYhZmZGsZMjxAAwMDWGA",
				"WoMbNjxMDwsMzMzMYYGjZWmhxMWYZmlZGjZ2wAgx2yMDGz2IwEAAAgFzMzMD2MMGzAAYmBLDA",
				"WoMbNjxMDwsMzMzMMDzY2mZZsMMjNzyMLjZmhNMMADw22YDTzMLjAAAAsxMzMD2MwYGAzMAwA",
				"WoMbNMmZgxsMzMzMLMwDMbzsMWmxMWYZGjxMjFMAYAW2GLYamZZEAAAgNzMPwMD2MmxYGAzMAwA",
				"WoMbNjxMDwsYmZmZhBMLzsMzCzM2YZmlxMjxGGGgx22MDGz2IwEAAAgFzMzMD2MmxYAAYmBLDA",
				"WoMbNjxMDwsMzMzMLMgxMLzsYmZsxyMLjZGjFMMAjttZGMmtRgJAAAALmZmZGsZYMGAAmZwyA",
				"WoMbNjxMDwsYmZmBDGzyMLzswMjNWmZZMzYshhBYstNzgxsNCMBAAAYxMzMzgNjZMGAAmZwyA",
				"WoMbNjxMDwsMzMzMLMgxMLzsYmZsxyMLjZGjFMMAjttZGMmtRgJAAAALMzMzgNjZMGAAmZwyA",
				"WoMbNjxMDwsYmZmZhhZMLzsMzCzM2YZmlxMjxGGGgx22MDGz2IwEAAAgFmZmZwmhxYAAYmBLDA",
				"WoMbNjxMDwsYmZmZhBjxMLzsYmZsxyMLjZGjFMMAjttZGMmtRgJAAAALmZmZGsZYMGAAmZwyA",
				"WoMbNjxMDwsYmZmZhBjZZmlZWYmxGLzsMmZM2wwAM22mZwY2GBmAAAAswMzMD2MmxYAAYmBLDA",
				"WoMbNMmZgHwsMzMzMLMYMmZZmFzMjFWmZZMmZshBAjttZGMmtRgJAAAALMzMzgNjZMGAAmZwyA",
				"WoMbNjxMDwsMzMzMLMYMLzsMzCzM2YZmlxMjxGGGgx22MDGz2IwEAAAgFmZmZwmhxYAAYmBLDA",
				"WoMbZMmZgHwsYmZmBDGzyMLzswMjNWmZZMzYshhBYstNzgxsNCMBAAAYxMzMzgNjZMGAAmZwyA",
				"WoMbNjxMDwsMzMzMYYGz2MLjlhZsZWmZZMzMshhBYA22GbYamZZEAAAgNmZmZwmhxYGAzMAwA",
				"WoMbNjxMDwsMzMzMLMgZZmlZWYmxGLzsMmZM2wwAM22mZwY2GBmAAAAswMzMD2MmxYAAYmBLDA",
				"WoMbNjxMDwsMzMzMLMYMmZZmFzMjNWmZZMzYsghBYstNzgxsNCMBAAAYhZmZGsZYMGAAmZwyA",
				"WoMbNjxMDwsMzMzMYAzyMLzswMjNWmZZMzYshhBYstNzgxsNCMBAAAYxMzMzgNjZMGAAmZwyA",
				"WoMLNjxMDwsMzMzMYYGjZWmZxMzYhlZWGjZGLYYAGbbzMYMbjATAAAAWYmZmBbGGjZAAMzADA",
				"WoMbNjxMDwsMzMzMYYGjZWmZxMzYjlZWGjZGLYYAGbbzMYMbjATAAAAWYmZmBbGGjZAAMzADA",
				"WoMbNjxMD8AmFzMzMYYGjZWmZxMzYjlZWGjZGLYYAGbbzMYMbjATAAAAWMzMzMYzAjZAAMzADA",
				"WoMaGjZGgZZmZmZYGGmtZWGLDzYxsMzyYmZYDDDwAstN2w0MzyIAAAAbMzMzgNjZMmBwMDAMA",
				"2oMbNjxMDwsMzMzMYYGjZWmZxMzYhlZWGjZGLYYAGbbzMYMbjATAAAAWYmZmBbGGjZAAMzADA",
				"WoMbNjxMDwsMzMzMYYYMzyMbmZGLsMzyYMzYBDAGbbzMYMbjATAAAAWMzMzMYzYGjZAAMzADA",
				"WoMbNjxMDwsYmZmBDzY2mZZsNjZsZWmxYmZGbYYAGgttxGmmZWGBAAAYzMzMzgNDjxAwMDAMA",
				"WoMbZMmZgxsMzMzMYYGWmZbGzYGLmlZMzYMzGGGgBYZbsgpZmlRAAAA2YmZmBbGYMDgZGAYA",
				"WoMbNjxMDwsMzMzMYYGjZWmZxMzYhlZWGjZGLYYAGbbzMYMbjATAAAAWYmZmBbGGjZAAMzADA",
				"WoMbNjxMDMmlZmZmBYYWmZbYGzYjlZMzMjZ2wAgBYZbshpZmlRAAAA2MzMzMYzYYMDgZGAYA",
				"WoMbNjxMDwswMzMYYGjZWmZxMzYhlZWGjZGLYYAGbbzMYMbjATAAAAWMzMzMYzYGjZAAMzADA",
				"WoMbNjxMDMmFzMzMAzYMzyMLmZGbsMzyYMzYBDDwYbbmBjZbEYCAAAwCzMzMYzYYMDAgZGYA",
				"2oMbNjxMDwsNmZmBDzYMzyMLmZGbsMzyYMzYBDDwYbbmBjZZEYCAAAwiZmZmBbGGjZAAMzADA",
				"WoMbNjxMDwsYmZmBDzYMzyMbmZGbsMzyYMzYBDDwYbbmBjZbEYCAAAwiZmZmBbGGjZAAMzADA",
				"WoMbNjxMD8AmFzMzMYYGjZWGbzYGbsMzyYmZGLYYAGgltxGmmZWGBAAAYzMzMzgNDMmBwMDAMA",
				"WoMbNjxMDMmlZmZmBYGjZWmZxMzYhlZWGjZGLYYAGbbzMYMbjATAAAAWYmZmBbGYMDAgZGYA",
				"WoMbNjxMDwsYmZmBDzYMzyMLmZGLsMzyYMzYBDDwYbbmBjZbEYCAAAwiZmZmBbGGjZAAMzADA",
				"WoMbNjxMD8AmFzMzMYYGjZWmZhZGbsMzyYMzYBDDwYbbmBjZbEYCAAAwiZmZmBbGYMDAgZGsMA",
				"WoMbNjxMDMmFzMzMAzYMzyMLmZGbsMzyYMzYBDDwYbbmBjZbEYCAAAwiZmZmBbGYMDAgZGYA",
				"WoMbNjxMDwsMmZmBDzYMzyMLmZGLsMzyYMzYBDDwYbbmBjZbEYCAAAwCzMzMYzYGjZAAMzADA",
				"WoMaGjZGYMLzMzMDGmxsNzyYbYGbmlZMmZmxGGGgBYbbshpZmlRAAAA2YmZmBbGYMDgZGAYA",
				"WoMbNjxMD8AmFzMzMYYGjZWmZzMzYhlZWGjZGbYYAGbbzMYMbjATAAAAWMzMzMYzAjZAAMzADA",
				"WoMbZMmZgxsYmZmBDzgZ2mxMmxyMLzYmxYmNMMADwy2YBTzMLjAAAAsZmZmZwmBGzAYmBAGA",
				"WoMbNjxMD8AmlZmZmBDzgZ2mxMmxyMLzYmxYmNMAYAW2GLYamZZEAAAgNzMzMD2MwYGAzMAwA",
				"WoMbNjxMDwsYmZmZhhZMmZZmFzMjNWmZZMmZsghBYstNzgxsNCMBAAAYhZmZGsZYMmBAwMDMA",
				"WoMbNjxMDwsNzMzMLMMMmZZmFzMjFWmZZMmZsghBYstNzgxsNCMBAAAYhZmZGsZYMGAAmZwyA",
				"WoMbNjxMDwsMmZmZhhZMmZZmFzMjFWmZZMmZsghBYstNzgxsNCMBAAAYhZmZGsZYMmBAwMDMA",
				"2oMbNjxMDwsMzMzMYYGjZWmZxMzYhlZWGjZGLYYAGbbzMYMLjATAAAAWYmZmBbGGjZAAMzADA",
				"2oMbZMmZgxsMzMzMYYGjZWmZxMzYjlZWGjZGLYYAGbbzMYMbjATAAAAWYmZmBbGYMDAgZGYA",
				"WoMbNjxMD8AmFzMzMYYGzyMLjlhZsZWmZZMzMshhBYA22GbYamZZEAAAgNzMzMD2MwYGAzMAwA",
				"WoMbNjxMD8AmlZmZmBDzYMzyMLMzYjlZWGzMzYDDDwYbbmBjZbEYCAAAwCzMzMYzAjBAgZGsMA",
				"WoMbNjxMDwsYmZmBDzY2mZZsMjZsZWmxYmZGbYYAGgttxGmmZWGBAAAYzMzMzgNDjxAwMDAMA",
				"WoMbNjxMD8AmlxMzMYYY2mZZsMMjtZWmxYmZGbYYAGgltxGmmZWGBAAAYzMzMzgNjhxAwMDAMA",
				"WoMbNjxMDwsYmZmBDzY2mZZsMjZsZWmxYmZGbYYAGgttxCmmZWGBAAAYzMzMzgNDjxAwMDAMA",
				"WoMbNjxMDwsMzMzMYYY2mZZsMMjtZWmZZMzgNMMADw22YDTzMLjAAAAsZmZmZwmhxYGAzMAwA",
			},
			["heroTrees"] = {
				["23"] = {
					["name"] = "Keeper of the Grove",
					["slug"] = "keeper-of-the-grove",
				},
				["24"] = {
					["name"] = "Elune's Chosen",
					["slug"] = "elunes-chosen",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 60, nil, nil, nil, 18, 26, 9, 1, 16, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 657, 10, 417, 17, 1, 84, 13, 22, 16, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 181, nil, nil, nil, 21, 141, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 16, nil, nil, nil, 5, 10, 21 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 50, nil, nil, nil, 1, 18, 9, 2, 18, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 0.9955, 665, 5, 408, 17, 1, 83, 12 },
							{ 23, 0.0045, 3, nil, nil, nil, 20, 3, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 166, nil, nil, nil, 21, 141, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 14, nil, nil, nil, 5, 14, 21 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 62, nil, nil, nil, 5, 15, 9, 1, 23, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 709, 5, 427, 17, 1, 107, 13, 22, 14, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 181, nil, nil, nil, 23, 154, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 14, nil, nil, nil, 5, 14, 20 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 76, nil, nil, nil, 5, 31, 9, 1, 24, 9, 3, 12, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 789, 5, 523, 17, 1, 89, 13, 15, 12, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 206, 5, 186, 18, 1, 13, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 22, nil, nil, nil, 5, 22, 21 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 43, nil, nil, nil, 2, 8, 9, 1, 20, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 635, 18, 409, 17, 1, 86, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 155, nil, nil, nil, 19, 145, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 9, nil, nil, nil, 5, 9, 21 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 46, nil, nil, nil, 10, 16, 9, 1, 15, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 0.9954, 655, 5, 442, 16, 1, 84, 12, 6, 27, 16 },
							{ 23, 0.0046, 3, nil, nil, nil, 9, 3, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 177, nil, nil, nil, 15, 4, 21, 12, 151, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 12, nil, nil, nil, 16, 12, 21 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 57, nil, nil, nil, 5, 24, 9, 1, 22, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 636, 5, 377, 17, 1, 94, 12, 17, 46, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 168, nil, nil, nil, 10, 129, 20, 6, 15, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 14, nil, nil, nil, 16, 14, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 71, nil, nil, nil, 2, 31, 9, 1, 26, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 779, 5, 480, 16, 1, 101, 12, 13, 14, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 147, nil, nil, nil, 14, 123, 20, 6, 13, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 8, nil, nil, nil, 5, 8, 21 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 0.9828, 572, 1, 164, 9, 2, 196, 9, 3, 63, 9 },
							{ 23, 0.0172, 10, nil, nil, nil, 4, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 0.9907, 6253, 5, 3697, 17, 6, 372, 14, 7, 106, 14 },
							{ 23, 0.0093, 59, nil, nil, nil, 8, 26, 16, 9, 15, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 1595, 10, 1273, 19, 11, 44, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 177, nil, nil, nil, 12, 163, 23, 11, 14, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 23, 0.9052, 210, 55, 142, 273289, 56, 26, 280749, 57, 12, 278413 },
									{ 24, 0.0948, 22, nil, nil, nil, 7, 6, 288407 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 23, 1, 49, nil, nil, nil, 55, 39, 252797 },
								},
							},
							["median"] = {
								["all"] = {
									{ 23, 1, 29, nil, nil, nil, 55, 21, 295650 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.778, 806, 7, 225, 236380, 26, 137, 220498, 1, 54, 264047 },
									{ 23, 0.222, 230, 55, 94, 207393, 58, 35, 196503, 56, 40, 252286 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.7448, 143, nil, nil, nil, 7, 46, 181738, 26, 41, 215494, 34, 32, 194361 },
									{ 23, 0.2552, 49, nil, nil, nil, 55, 20, 188931 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.8219, 120, nil, nil, nil, 7, 34, 237108, 26, 30, 223705, 18, 26, 264111 },
									{ 23, 0.1781, 26, nil, nil, nil, 55, 17, 210607 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 23, 0.9052, 210, 55, 142, 273289, 56, 26, 280749, 57, 12, 278413 },
									{ 24, 0.0948, 22, nil, nil, nil, 7, 6, 288407 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 23, 1, 49, nil, nil, nil, 55, 39, 252797 },
								},
							},
							["median"] = {
								["all"] = {
									{ 23, 1, 29, nil, nil, nil, 55, 21, 295650 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.778, 806, 7, 225, 236380, 26, 137, 220498, 1, 54, 264047 },
									{ 23, 0.222, 230, 55, 94, 207393, 58, 35, 196503, 56, 40, 252286 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.7448, 143, nil, nil, nil, 7, 46, 181738, 26, 41, 215494, 34, 32, 194361 },
									{ 23, 0.2552, 49, nil, nil, nil, 55, 20, 188931 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.8219, 120, nil, nil, nil, 7, 34, 237108, 26, 30, 223705, 18, 26, 264111 },
									{ 23, 0.1781, 26, nil, nil, nil, 55, 17, 210607 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 23, 0.9568, 288, 31, 164, 268478, 46, 103, 272697 },
									{ 24, 0.0432, 13, nil, nil, nil, 7, 9, 267218 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 23, 1, 57, nil, nil, nil, 31, 38, 252745, 47, 15, 239638 },
								},
							},
							["median"] = {
								["all"] = {
									{ 23, 1, 36, nil, nil, nil, 31, 19, 281703, 46, 14, 278424 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.867, 1160, 7, 663, 223873, 26, 126, 230649, 1, 35, 256909 },
									{ 23, 0.133, 178, 31, 125, 231626, 46, 23, 231261 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.8852, 185, 7, 142, 196843, 26, 16, 196291, 34, 17, 184916 },
									{ 23, 0.1148, 24, nil, nil, nil, 31, 21, 201972 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.8426, 166, 7, 113, 247127, 26, 13, 263928 },
									{ 23, 0.1574, 31, nil, nil, nil, 31, 31, 263849 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.937, 119, 7, 76, 225696, 34, 20, 187101 },
									{ 23, 0.063, 8, nil, nil, nil, 31, 8, 130995 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.625, 5, nil, nil, nil, 7, 5, 140980 },
									{ 23, 0.375, 3, nil, nil, nil, 31, 3, 119593 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 16, nil, nil, nil, 7, 13, 263550 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 211, 48, 157, 317380, 49, 17, 294542, 50, 37, 335289 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 35, nil, nil, nil, 48, 27, 279567 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 24, nil, nil, nil, 48, 21, 333059 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9874, 1250, 7, 276, 303695, 26, 449, 280415, 32, 264, 273443 },
									{ 23, 0.0126, 16, nil, nil, nil, 33, 6, 325797 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 225, nil, nil, nil, 7, 39, 256408, 26, 91, 251077, 32, 61, 241327 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 194, 7, 55, 338923, 26, 70, 338961, 32, 43, 341544 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 90, nil, nil, nil, 7, 55, 300731, 34, 14, 273872, 48, 12, 263579 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 3, nil, nil, nil, 7, 3, 202163 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 16, nil, nil, nil, 7, 10, 291339 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 876, 28, 562, 424298, 36, 66, 584093, 51, 56, 429873 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 141, nil, nil, nil, 28, 117, 401048, 51, 12, 415748, 52, 12, 414529 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 115, nil, nil, nil, 28, 89, 455065, 52, 14, 459250 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9833, 2185, 7, 542, 323162, 26, 514, 317674, 32, 662, 308528 },
									{ 23, 0.0167, 37, nil, nil, nil, 8, 11, 340424 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 417, 7, 107, 280088, 26, 108, 288056, 28, 143, 280304 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 371, 7, 118, 359645, 32, 114, 352272, 26, 83, 363017 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 79, nil, nil, nil, 7, 40, 286546, 32, 18, 292485 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 4, nil, nil, nil, 7, 4, 251210 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 8, nil, nil, nil, 7, 8, 318691 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 429, 26, 207, 255737, 39, 212, 253262 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 69, nil, nil, nil, 26, 33, 247807, 39, 36, 239843 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 56, nil, nil, nil, 26, 33, 283595, 40, 23, 281724 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.978, 1820, 7, 471, 236817, 26, 493, 228031, 1, 52, 279893 },
									{ 23, 0.022, 41, nil, nil, nil, 33, 10, 218825 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.9912, 337, 7, 88, 204408, 26, 103, 207288, 34, 98, 209317 },
									{ 23, 0.0088, 3, nil, nil, nil, 33, 3, 212944 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 273, 7, 103, 279775, 26, 58, 282243, 18, 27, 271612 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 125, 7, 65, 309037, 34, 24, 267825 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 16, nil, nil, nil, 7, 9, 206728 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 19, nil, nil, nil, 7, 19, 319778 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 23, 0.6036, 204, 30, 161, 260620, 44, 26, 258657 },
									{ 24, 0.3964, 134, nil, nil, nil, 45, 38, 263485, 7, 30, 254935, 32, 36, 243443 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 23, 0.7164, 48, nil, nil, nil, 30, 38, 240736 },
									{ 24, 0.2836, 19, nil, nil, nil, 32, 9, 239016 },
								},
							},
							["median"] = {
								["all"] = {
									{ 23, 0.6349, 40, nil, nil, nil, 30, 36, 273665 },
									{ 24, 0.3651, 23, nil, nil, nil, 45, 11, 274189 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9461, 1668, 7, 504, 210839, 26, 335, 206275, 1, 55, 233703 },
									{ 23, 0.0539, 95, 30, 54, 195810, 44, 13, 196271 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.9214, 293, 7, 97, 184277, 26, 77, 188001, 32, 62, 171990 },
									{ 23, 0.0786, 25, nil, nil, nil, 30, 16, 168925 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.948, 237, 7, 98, 241067, 26, 33, 242711, 32, 43, 227748 },
									{ 23, 0.052, 13, nil, nil, nil, 30, 13, 210507 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 122, 7, 63, 197359, 28, 26, 201465 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 21, nil, nil, nil, 7, 13, 172084 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 6, nil, nil, nil, 7, 6, 230354 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.992, 869, 29, 266, 247683, 35, 158, 236211, 36, 48, 280836 },
									{ 23, 0.008, 7, nil, nil, nil, 20, 7, 287925 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 132, nil, nil, nil, 29, 42, 227932, 35, 21, 219007, 37, 33, 225102 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 117, nil, nil, nil, 29, 41, 262342, 35, 20, 262522, 37, 16, 268720 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9699, 2418, 7, 711, 221020, 26, 414, 219512, 29, 188, 216496 },
									{ 23, 0.0301, 75, nil, nil, nil, 38, 12, 222299 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.981, 465, 7, 146, 202605, 26, 84, 204641, 32, 90, 181749 },
									{ 23, 0.019, 9, nil, nil, nil, 38, 5, 222299 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 399, 7, 124, 250764, 26, 70, 244140, 1, 18, 254196 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 121, 7, 59, 209147, 34, 24, 167296 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 12, nil, nil, nil, 7, 8, 162555 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 15, nil, nil, nil, 7, 12, 231285 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 23, 0.9542, 1125, 8, 968, 573128, 27, 74, 566570, 53, 44, 590308 },
									{ 24, 0.0458, 54, nil, nil, nil, 54, 38, 543431 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 23, 0.9635, 185, 8, 168, 540756 },
									{ 24, 0.0365, 7, nil, nil, nil, 54, 7, 521533 },
								},
							},
							["median"] = {
								["all"] = {
									{ 23, 1, 206, 8, 169, 584893, 27, 21, 586345 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9536, 2135, 7, 470, 445934, 26, 729, 439067, 32, 437, 431400 },
									{ 23, 0.0464, 104, nil, nil, nil, 27, 32, 439837, 8, 52, 441210 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.9479, 382, 7, 77, 397239, 26, 165, 425732, 32, 92, 401285 },
									{ 23, 0.0521, 21, nil, nil, nil, 27, 10, 435825 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.9449, 326, 7, 85, 476496, 26, 96, 471298, 32, 68, 471621 },
									{ 23, 0.0551, 19, nil, nil, nil, 27, 10, 493618 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 68, nil, nil, nil, 7, 43, 361462, 32, 13, 347318 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 5, nil, nil, nil, 7, 5, 300487 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 14, nil, nil, nil, 7, 11, 377580 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 471, 26, 278, 232163, 32, 153, 239397, 41, 14, 241853 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 87, nil, nil, nil, 26, 53, 216869, 40, 34, 209718 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 72, nil, nil, nil, 42, 50, 258141, 39, 15, 257493 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9861, 1922, 7, 374, 201043, 26, 644, 186310, 1, 70, 199895 },
									{ 23, 0.0139, 27, nil, nil, nil, 33, 7, 186112 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.9934, 455, 26, 185, 166856, 7, 62, 162125, 43, 121, 159790 },
									{ 23, 0.0066, 3, nil, nil, nil, 33, 3, 171031 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.991, 331, 7, 90, 228935, 26, 104, 224609, 1, 16, 223355 },
									{ 23, 0.009, 3, nil, nil, nil, 8, 3, 225586 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 140, nil, nil, nil, 7, 60, 188240, 26, 14, 136793, 34, 27, 137115 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 15, nil, nil, nil, 26, 5, 125142 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 11, nil, nil, nil, 7, 7, 191185 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.679, 3555, 28, 1324, 418629, 26, 1149, 245457, 29, 308, 247898 },
									{ 23, 0.321, 1681, 8, 1008, 571377, 30, 163, 260776, 31, 172, 268510 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.6788, 651, 28, 288, 399044, 26, 205, 221136, 29, 53, 227932 },
									{ 23, 0.3212, 308, 8, 173, 540756, 30, 39, 240837, 31, 40, 252745 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.6448, 532, nil, nil, nil, 26, 176, 258920, 28, 216, 453885, 29, 43, 263369 },
									{ 23, 0.3552, 293, 8, 176, 584818, 30, 37, 272178, 27, 21, 586345 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9567, 16245, 7, 4193, 217326, 26, 4214, 202514, 32, 3247, 217318 },
									{ 23, 0.0433, 735, 31, 173, 233021, 30, 70, 196039, 33, 63, 192036 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.9685, 3349, 7, 832, 192451, 26, 1022, 182622, 32, 813, 181794 },
									{ 23, 0.0315, 109, nil, nil, nil, 30, 19, 169980, 33, 16, 186112, 31, 30, 203658 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.9613, 2906, 7, 847, 244723, 26, 724, 234402, 32, 570, 246429 },
									{ 23, 0.0387, 117, nil, nil, nil, 30, 16, 215258, 31, 40, 264213, 27, 14, 365090 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.987, 987, 7, 484, 192020, 26, 90, 172927, 34, 202, 140935 },
									{ 23, 0.013, 13, nil, nil, nil, 31, 13, 132151 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.958, 137, nil, nil, nil, 7, 64, 162555, 34, 36, 123322, 26, 23, 128481 },
									{ 23, 0.042, 6, nil, nil, nil, 31, 6, 122566 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 189, 7, 98, 235898, 1, 14, 233878, 34, 35, 273462 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 101, nil, nil, nil, 24, 79, 272010, 25, 12, 282620 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 25, nil, nil, nil, 24, 22, 268091 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 14, nil, nil, nil, 24, 11, 280964 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9851, 1719, 7, 373, 246927, 24, 538, 232463, 26, 363, 235833 },
									{ 23, 0.0149, 26, nil, nil, nil, 27, 7, 256610 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 320, 7, 54, 193857, 26, 95, 220424, 24, 128, 206918 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 276, 7, 81, 262981, 24, 81, 262960, 26, 42, 266648 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 15, nil, nil, nil, 7, 8, 195995 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 3, nil, nil, nil, 7, 3, 126640 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 101, nil, nil, nil, 24, 79, 272010, 25, 12, 282620 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 25, nil, nil, nil, 24, 22, 268091 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 14, nil, nil, nil, 24, 11, 280964 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9851, 1719, 7, 373, 246927, 24, 538, 232463, 26, 363, 235833 },
									{ 23, 0.0149, 26, nil, nil, nil, 27, 7, 256610 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 320, 7, 54, 193857, 26, 95, 220424, 24, 128, 206918 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 276, 7, 81, 262981, 24, 81, 262960, 26, 42, 266648 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 15, nil, nil, nil, 7, 8, 195995 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 3, nil, nil, nil, 7, 3, 126640 },
								},
							},
						},
					},
				},
			},
		},
		["103"] = {
			["prefix"] = "CcGAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"gZmZ2YmZmxY2M2mZZGzMmZAAAAYJY2M8AmZUzYWMzMzsMmhBAAAAAwADAAAgmZZWmZmBEYBmZGgFGMAAAmZDD",
				"gZmZ2YmZmxY2M2mZbGzMmZAAAAYLY2M8AmZUzYWMzMzsMmxAAAAAAwADAAAgmZZWmZmBEYBmZGgFGMAAAmZDD",
				"gZmZ2YmZmxY2MPw2YbGzMmZAAAAYLY2MwMzUzYWMzMzsMmxAAAAAAwADAAAgmZZWmZmBEYBmZGgFGMAAAmZDD",
				"gZmZ2YmZmxY2MPw2YbGzMmZAAAAYJY2gxMjaGzCzMzsMmZGAAAAAAADAAAgAgZbmlmlZW2AzMALMDDAgZGAMA",
				"gZmZ2MzMzMGzmx2YbGzMmZAAAAYJY2M8AmZUzYWMzMzsMmhBAAAAAwADAAAgmZZWmZmBEYBmZGgFGMAAAmZDD",
				"gZmZ2MzMzMGzmx2YbGzMmZAAAAYJY2MwMzUzYWMzMzsMmhBAAAAAwADAAAgAgZbmlmlZW2gZmBYhBDAgZGAMA",
				"gZmZ2YmZmxY2M2mZZGzMmZAAAAYJY2M8AmZUzYWMzMzsMmhBAAAAAwADAAAgAgZbmlmlZW2gZmBYhBDAgZGAMA",
				"gZmZYmZmZMmNjtZWmxMjZGAAAAWCmNDPgZG1MmFzMzMLjZYAAAAAAMwAAAAoZWmlZmZABWgZmBYhBDAAgZ2wA",
				"gZmZ2YmZmxY2M2mZbGzMmZAAAAYLY2M8AmZUzYWMzMzsMmhBAAAAAwADAAAgmZZWmZmBEYBmZGgFGMAAAmZDD",
				"gZmZ2MzMzMGzmx2YbGzMmZAAAAYLY2M8AmZUzYWMzMzsMmhBAAAAAwADAAAgmZZWmZmBEYBmZGgFGMAAAmZDD",
				"gZmZ2YmZmxY2M2mZZGzMmZAAAAYJY2MwMzUzYWMzMzsMmhBAAAAAwADAAAgmZZWmZmBEYBmZGgFGMAAAmZDD",
				"gZmZ2YmZmxY2M2mZZGzMmZAAAAYLY2M8AmZUzYWMzMzsMmhBAAAAAwADAAAgmZZWmZmBEYBmZGgFGMAAAmZDD",
				"gZmZ2YmZmxY2M2mZbGzMmZAAAAYJY2M8AmZUzYWMzMzsMmhBAAAAAwADAAAgmZZWmZmBEYBmZGgFGMAAAmZDD",
				"gZmZYmZmZMmNjtZWmxMjZGAAAA2CmNDPgZG1MmFzMzMLjZYAAAAAAMwAAAAoZWmlZmZABWgZmBYhBDAAgZ2wA",
				"AjZ2YmZmxY2WYZmtZmZmHYmBAAAglgZzwYmRNjZhZmZMmxAAAAAAwADAAAgAgZbmlmlZW2AzMALmZYAAMzAgB",
				"wYMjxYmZMmtFWGbzMzYmZAAAAYJY2MMmZUzYWmZmZGjZMAAAAAAMwAAAAIAY2mZpZZmlNwMPAwiZwAAYmBAD",
				"AjZ2MzMzMGzmxyYbmZm5BmZAAAAYJY2gxMjaGzCzMzYMjZAAAAAAMwAAAAIAY2mZpZZmlNYmZAWMDGAAzMAYA",
				"wghxYmZmxsxDsMz2MzMmZGAAAAWCmNYMzomxswMzMGzMDAAAAAAgBAAAQzsMLzMzACsAmZAWMzwAAAYmNMA",
				"wYMjxYmZMmtFWGbzMzYmZAAAAYJY2MMmZUzYWGzMzYMjZAAAAAAMwAAAAIAY2mZpZZmlNwMPAwiZwAAYmBAD",
				"AjZWYmZmxY2WmBbzMzYmZAAAAYJY2MMmZUzYWmZmZGjZMDAAAAAAwAAAAIAY2mZpZZmtNwMPAwiZwAAYmBAD",
				"AzMzmZmZmxY2M2GbzYm5BmZAAAAYJY2gxMjaGz2MzMzYMjZAAAAAAAGAAAABAz2MLNLzssBmZAWMDGAAzMAYA",
				"wYMjxYmZMmtFWGbzMzYmZAAAAYJY2gxMjaGzCzMzYMzMAAAAAAAGAAAABAz2MLNLzssBmZAWMzwAAYmBAD",
				"AjZ2YmZmxY2WGLjtZmZmHYmBAAAglgZzwYmRNjZhZmZMmxAAAAAAwADAAAgAgZbmlmlZW2AzMALmZYAAMzAgB",
				"gZMzGzMzMGz2yYZsNjZmHYmBAAAgtgZzwYmRNjZZmZmZMmxAAAAAAwADAAAgAgZbmlmlZW2Az8AALmBDAgZGAMA",
				"wYMjxYmZMmtFWGbzMzYmZAAAAYLY2MMmZUzYWmZmZGjZMAAAAAAMwAAAAIAY2mZpZZmlNwMPAwiZwAAYmBAD",
				"AjZWYmZmxY2WmBbzMzYmZAAAAYJY2MMmZUzYWmZmZGjZMDAAAAAAwAAAAIAY2mZpZZmlNwMPAwiZwAAYmBAD",
				"AjZ2MzMzMzY2wyMLzYm5BmZAAAAYLY2MMmZUzYWGzMzYMjBAAAAAgBGAAAABAz2MLNLzssBm5BAWMzwAAYmBAD",
				"AzMzmZmZmxY2MWGbzYm5BmZAAAAYJY2MMmZUzYWYmZGjZYAAAAAAMwAAAAIAY2mZpZZmlNYmZAWMDGAAzMAYA",
				"gZMzGzMzMGz2ywMLzMzMmZAAAAYLYYYMzomxswMzMLjZMDAAAAAgBGAAAABAz2MLNLzssBmZAWMDGAAzMAYA",
				"AjZ2YmZmxY2WGLjtZmZMzMAAAAsEMbGGzMqZMLjZmZMmxMAAAAAAGYAAAAEAMbzs0sMzyGYmHAYxMYAAMzAgB",
			},
			["heroTrees"] = {
				["21"] = {
					["name"] = "Druid of the Claw",
					["slug"] = "druid-of-the-claw",
				},
				["22"] = {
					["name"] = "Wildstalker",
					["slug"] = "wildstalker",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 21, 0.7308, 19, nil, nil, nil, 1, 13, 9 },
							{ 22, 0.2692, 7, nil, nil, nil, 4, 7, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 21, 0.9431, 381, 12, 312, 19, 13, 24, 18, 5, 20, 16 },
							{ 22, 0.0569, 23, nil, nil, nil, 4, 23, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 21, 1, 155, 1, 143, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 21, 1, 45, nil, nil, nil, 12, 45, 22 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 21, 0.8462, 33, nil, nil, nil, 1, 28, 8 },
							{ 22, 0.1538, 6, nil, nil, nil, 4, 6, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 21, 0.8901, 332, 1, 265, 18, 13, 27, 15, 5, 16, 14 },
							{ 22, 0.1099, 41, nil, nil, nil, 4, 41, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 21, 0.9444, 136, 1, 124, 20 },
							{ 22, 0.0556, 8, nil, nil, nil, 4, 8, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 21, 1, 35, nil, nil, nil, 1, 35, 22 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 21, 0.8571, 24, nil, nil, nil, 1, 11, 9 },
							{ 22, 0.1429, 4, nil, nil, nil, 4, 4, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 21, 0.9201, 380, 1, 290, 18, 14, 39, 21, 5, 24, 17 },
							{ 22, 0.0799, 33, nil, nil, nil, 4, 33, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 21, 1, 143, 1, 103, 20, 14, 27, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 21, 1, 43, nil, nil, nil, 12, 29, 22, 14, 14, 22 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 21, 0.7805, 32, nil, nil, nil, 1, 24, 9 },
							{ 22, 0.2195, 9, nil, nil, nil, 4, 9, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 21, 0.9168, 485, 1, 365, 18, 10, 37, 21 },
							{ 22, 0.0832, 44, nil, nil, nil, 4, 44, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 21, 0.9663, 172, 1, 133, 21, 5, 17, 21 },
							{ 22, 0.0337, 6, nil, nil, nil, 4, 6, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 21, 1, 50, nil, nil, nil, 1, 40, 22 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 21, 1, 23, nil, nil, nil, 12, 14, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 21, 0.9282, 375, 1, 281, 18, 8, 31, 22, 13, 28, 18 },
							{ 22, 0.0718, 29, nil, nil, nil, 4, 29, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 21, 0.9748, 155, 1, 114, 20, 8, 24, 22 },
							{ 22, 0.0252, 4, nil, nil, nil, 4, 4, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 21, 1, 48, nil, nil, nil, 8, 12, 23, 1, 36, 21 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 21, 0.8824, 30, nil, nil, nil, 1, 22, 8 },
							{ 22, 0.1176, 4, nil, nil, nil, 4, 4, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 21, 0.9132, 442, 1, 352, 19, 8, 15, 18, 5, 28, 17 },
							{ 22, 0.0868, 42, nil, nil, nil, 4, 36, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 21, 0.9519, 198, 1, 172, 20 },
							{ 22, 0.0481, 10, nil, nil, nil, 4, 10, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 21, 1, 64, nil, nil, nil, 11, 64, 23 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 21, 0.8684, 33, nil, nil, nil, 1, 25, 9 },
							{ 22, 0.1316, 5, nil, nil, nil, 4, 5, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 21, 0.9005, 362, 1, 288, 17, 8, 14, 18, 5, 13, 17 },
							{ 22, 0.0995, 40, nil, nil, nil, 7, 5, 14, 4, 35, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 21, 0.9542, 125, 1, 106, 20 },
							{ 22, 0.0458, 6, nil, nil, nil, 4, 6, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 21, 1, 35, nil, nil, nil, 12, 35, 22 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 21, 0.7368, 28, nil, nil, nil, 9, 6, 9, 1, 22, 8 },
							{ 22, 0.2632, 10, nil, nil, nil, 4, 10, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 21, 0.9025, 426, 1, 333, 18, 8, 14, 18, 5, 24, 17 },
							{ 22, 0.0975, 46, nil, nil, nil, 4, 41, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 21, 0.9639, 160, 1, 138, 20 },
							{ 22, 0.0361, 6, nil, nil, nil, 4, 6, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 21, 1, 39, nil, nil, nil, 1, 34, 22 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 21, 0.8436, 275, 1, 171, 9, 2, 60, 9, 3, 22, 9 },
							{ 22, 0.1564, 51, nil, nil, nil, 4, 51, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 21, 0.9076, 3731, 1, 2734, 18, 5, 224, 18, 2, 260, 12 },
							{ 22, 0.0924, 380, 4, 307, 13, 6, 12, 16, 7, 36, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 21, 0.9718, 1481, 1, 1183, 20, 8, 92, 21 },
							{ 22, 0.0282, 43, nil, nil, nil, 4, 43, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 21, 1, 444, 1, 368, 22, 8, 37, 22, 5, 23, 22 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 9, nil, nil, nil, 16, 9, 315937 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.5, 157, nil, nil, nil, 22, 123, 222124 },
									{ 21, 0.5, 157, nil, nil, nil, 1, 53, 248722, 18, 54, 240662 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.6735, 33, nil, nil, nil, 22, 30, 183611 },
									{ 21, 0.3265, 16, nil, nil, nil, 18, 7, 221841 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.5111, 23, nil, nil, nil, 19, 16, 223866 },
									{ 21, 0.4889, 22, nil, nil, nil, 18, 11, 269143 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 21, 1, 3, nil, nil, nil, 1, 3, 285361 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 9, nil, nil, nil, 16, 9, 315937 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.5, 157, nil, nil, nil, 22, 123, 222124 },
									{ 21, 0.5, 157, nil, nil, nil, 1, 53, 248722, 18, 54, 240662 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.6735, 33, nil, nil, nil, 22, 30, 183611 },
									{ 21, 0.3265, 16, nil, nil, nil, 18, 7, 221841 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.5111, 23, nil, nil, nil, 19, 16, 223866 },
									{ 21, 0.4889, 22, nil, nil, nil, 18, 11, 269143 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 21, 1, 3, nil, nil, nil, 1, 3, 285361 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 25, nil, nil, nil, 19, 25, 273211 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 4, nil, nil, nil, 19, 4, 257454 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 6, nil, nil, nil, 19, 6, 277363 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.6841, 418, 19, 319, 212069, 4, 15, 276571, 24, 14, 260906 },
									{ 21, 0.3159, 193, 18, 86, 238530, 1, 71, 242460 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.7093, 61, nil, nil, nil, 19, 61, 196802 },
									{ 21, 0.2907, 25, nil, nil, nil, 18, 16, 215740 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.7229, 60, nil, nil, nil, 22, 38, 263311 },
									{ 21, 0.2771, 23, nil, nil, nil, 18, 10, 265746 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.6486, 24, nil, nil, nil, 19, 17, 219504 },
									{ 21, 0.3514, 13, nil, nil, nil, 18, 10, 175615 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 21, 1, 3, nil, nil, nil, 18, 3, 141540 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 8, nil, nil, nil, 29, 4, 300334 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.6236, 280, nil, nil, nil, 29, 71, 265728, 19, 101, 311527, 24, 18, 340856 },
									{ 21, 0.3764, 169, 18, 56, 297005, 1, 77, 288384, 2, 12, 313793 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.6071, 34, nil, nil, nil, 29, 23, 253470 },
									{ 21, 0.3929, 22, nil, nil, nil, 18, 10, 260750, 1, 12, 260914 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.6133, 46, nil, nil, nil, 19, 27, 337359, 29, 12, 324648 },
									{ 21, 0.3867, 29, nil, nil, nil, 18, 12, 350958, 1, 17, 307915 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.7407, 20, nil, nil, nil, 24, 10, 300143 },
									{ 21, 0.2593, 7, nil, nil, nil, 18, 7, 279065 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 3, nil, nil, nil, 24, 3, 359155 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 17, nil, nil, nil, 19, 9, 420025 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.6486, 659, 22, 273, 333161, 23, 37, 291742, 30, 110, 295195 },
									{ 21, 0.3514, 357, 18, 130, 332762, 1, 136, 337137, 2, 15, 331353 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.7528, 134, nil, nil, nil, 23, 22, 285543, 19, 53, 304527, 30, 22, 280492 },
									{ 21, 0.2472, 44, nil, nil, nil, 18, 19, 303434, 1, 19, 303617 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.7181, 107, nil, nil, nil, 22, 58, 360385, 30, 12, 312650 },
									{ 21, 0.2819, 42, nil, nil, nil, 18, 17, 359988, 1, 15, 355728 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.5357, 15, nil, nil, nil, 25, 10, 312672 },
									{ 21, 0.4643, 13, nil, nil, nil, 18, 13, 250114 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 21, 1, 4, nil, nil, nil, 18, 4, 224921 },
								},
							},
							["median"] = {
								["all"] = {
									{ 21, 1, 3, nil, nil, nil, 18, 3, 314061 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 29, nil, nil, nil, 19, 19, 286449 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.6137, 429, 22, 306, 231118, 4, 16, 271491, 24, 16, 273799 },
									{ 21, 0.3863, 270, 18, 114, 267483, 1, 94, 264697, 5, 18, 265918 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.7636, 84, nil, nil, nil, 22, 71, 206815 },
									{ 21, 0.2364, 26, nil, nil, nil, 18, 16, 215698 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.5294, 45, nil, nil, nil, 22, 35, 285694 },
									{ 21, 0.4706, 40, nil, nil, nil, 18, 23, 279178, 1, 14, 279577 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.6304, 29, nil, nil, nil, 25, 20, 276146 },
									{ 21, 0.3696, 17, nil, nil, nil, 18, 17, 312227 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 12, nil, nil, nil, 25, 9, 251330 },
								},
							},
							["median"] = {
								["all"] = {
									{ 21, 1, 4, nil, nil, nil, 18, 4, 325323 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 24, nil, nil, nil, 27, 8, 271850, 28, 13, 260306 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.606, 406, 22, 192, 209667, 24, 30, 228129, 4, 18, 227455 },
									{ 21, 0.394, 264, 18, 105, 219110, 1, 98, 222304, 5, 12, 211088 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.6465, 64, nil, nil, nil, 22, 35, 189378 },
									{ 21, 0.3535, 35, nil, nil, nil, 18, 17, 202725, 1, 18, 191728 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.5484, 51, nil, nil, nil, 22, 37, 239967 },
									{ 21, 0.4516, 42, nil, nil, nil, 18, 20, 239509, 1, 16, 233093 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.5745, 27, nil, nil, nil, 25, 18, 189195 },
									{ 21, 0.4255, 20, nil, nil, nil, 18, 17, 237497 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 4, nil, nil, nil, 19, 4, 178681 },
								},
							},
							["median"] = {
								["all"] = {
									{ 21, 1, 4, nil, nil, nil, 18, 4, 235993 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.8776, 43, nil, nil, nil, 19, 43, 228473 },
									{ 21, 0.1224, 6, nil, nil, nil, 18, 3, 262847 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 5, nil, nil, nil, 19, 5, 225591 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.6478, 631, 22, 441, 224113, 24, 32, 239624, 4, 29, 248469 },
									{ 21, 0.3522, 343, 18, 135, 226204, 1, 122, 225922, 2, 16, 264627 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.6644, 99, nil, nil, nil, 22, 78, 205174 },
									{ 21, 0.3356, 50, nil, nil, nil, 18, 22, 209035, 1, 23, 208537 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.6743, 118, nil, nil, nil, 22, 91, 248943 },
									{ 21, 0.3257, 57, nil, nil, nil, 18, 31, 252941, 1, 22, 246673 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.5294, 27, nil, nil, nil, 25, 17, 209038 },
									{ 21, 0.4706, 24, nil, nil, nil, 18, 21, 221535 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 21, 1, 5, nil, nil, nil, 18, 5, 161845 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 3, nil, nil, nil, 19, 3, 239478 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 11, nil, nil, nil, 21, 11, 551783 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 3, nil, nil, nil, 21, 3, 535640 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.6561, 746, 17, 293, 438474, 22, 226, 443936, 21, 73, 442740 },
									{ 21, 0.3439, 391, 18, 129, 449953, 1, 154, 443843, 5, 19, 450587 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.6185, 107, nil, nil, nil, 17, 52, 416304, 22, 34, 434793, 21, 13, 419505 },
									{ 21, 0.3815, 66, nil, nil, nil, 18, 24, 425050, 1, 29, 425664 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.6534, 115, nil, nil, nil, 17, 49, 460111, 21, 19, 470339, 22, 35, 468721 },
									{ 21, 0.3466, 61, nil, nil, nil, 1, 41, 469840, 18, 17, 489100 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.5417, 13, nil, nil, nil, 25, 9, 419696 },
									{ 21, 0.4583, 11, nil, nil, nil, 18, 11, 349067 },
								},
							},
							["median"] = {
								["all"] = {
									{ 21, 1, 3, nil, nil, nil, 18, 3, 364385 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 21, nil, nil, nil, 20, 17, 240934 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 4, nil, nil, nil, 20, 4, 210493 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.5904, 382, 26, 72, 190960, 20, 48, 175584, 22, 126, 208135 },
									{ 21, 0.4096, 265, 1, 120, 202530, 18, 83, 203634, 2, 16, 233449 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.5934, 54, nil, nil, nil, 26, 11, 164291, 22, 21, 162717 },
									{ 21, 0.4066, 37, nil, nil, nil, 1, 22, 173859, 18, 12, 168711 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.5714, 60, nil, nil, nil, 24, 9, 227862, 22, 19, 230716, 26, 12, 230608 },
									{ 21, 0.4286, 45, nil, nil, nil, 1, 24, 225125, 18, 16, 222254 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.7273, 24, nil, nil, nil, 24, 9, 192554 },
									{ 21, 0.2727, 9, nil, nil, nil, 18, 9, 150814 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 21, 1, 3, nil, nil, nil, 18, 3, 135955 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9372, 224, nil, nil, nil, 19, 125, 265395, 20, 18, 240934, 21, 13, 535640 },
									{ 21, 0.0628, 15, nil, nil, nil, 1, 9, 272615 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 23, nil, nil, nil, 19, 15, 225919 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 9, nil, nil, nil, 19, 9, 280420 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.6517, 4663, 22, 2294, 221255, 17, 526, 314900, 4, 200, 247091 },
									{ 21, 0.3483, 2492, 18, 874, 220709, 1, 919, 226049, 2, 136, 232317 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.7018, 852, 22, 439, 203437, 17, 79, 342491, 23, 46, 192249 },
									{ 21, 0.2982, 362, 18, 148, 202501, 1, 152, 198704, 5, 17, 207531 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.6593, 803, 22, 418, 252416, 17, 107, 359542, 24, 46, 242145 },
									{ 21, 0.3407, 415, 18, 157, 248926, 1, 173, 242417, 2, 24, 236666 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.5581, 192, nil, nil, nil, 24, 53, 192188, 25, 115, 209563, 4, 24, 218260 },
									{ 21, 0.4419, 152, nil, nil, nil, 18, 113, 224398, 1, 39, 155142 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.5962, 31, nil, nil, nil, 19, 24, 172358 },
									{ 21, 0.4038, 21, nil, nil, nil, 18, 18, 147881 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.6667, 36, nil, nil, nil, 24, 10, 244579, 19, 18, 226314 },
									{ 21, 0.3333, 18, nil, nil, nil, 18, 18, 257297 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 3, nil, nil, nil, 15, 3, 296125 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.6135, 481, 16, 348, 239352, 4, 30, 252392, 17, 16, 243380 },
									{ 21, 0.3865, 303, 18, 139, 243192, 1, 113, 252566, 5, 19, 258138 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.6064, 57, nil, nil, nil, 16, 45, 201301 },
									{ 21, 0.3936, 37, nil, nil, nil, 18, 21, 220831, 1, 16, 240292 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.5385, 63, nil, nil, nil, 19, 46, 264169 },
									{ 21, 0.4615, 54, nil, nil, nil, 1, 27, 260341, 18, 20, 267614 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 21, 1, 4, nil, nil, nil, 18, 4, 282736 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 3, nil, nil, nil, 15, 3, 296125 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.6135, 481, 16, 348, 239352, 4, 30, 252392, 17, 16, 243380 },
									{ 21, 0.3865, 303, 18, 139, 243192, 1, 113, 252566, 5, 19, 258138 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.6064, 57, nil, nil, nil, 16, 45, 201301 },
									{ 21, 0.3936, 37, nil, nil, nil, 18, 21, 220831, 1, 16, 240292 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.5385, 63, nil, nil, nil, 19, 46, 264169 },
									{ 21, 0.4615, 54, nil, nil, nil, 1, 27, 260341, 18, 20, 267614 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 21, 1, 4, nil, nil, nil, 18, 4, 282736 },
								},
							},
						},
					},
				},
			},
		},
		["104"] = {
			["prefix"] = "CgGAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgZm",
			["builds"] = {
				"xsYmZMziZxMmZZZgZzwoJamZWmZmZmlxMAAAAAAMjNDYZbmBjZZAMFAAAYDzMALGDDYxCAzMAG",
				"xsYmZMziZxMmZZZgZzwoJamZWmZmZmlxMAAAAAAMjNDYZbmBjZbAMFAAAYDzMALGDDYxCAzMAG",
				"xsMzMjZWMLGmZZZgZzwoJamZWmZmZmlxMAAAAAAMjFDYbbmBjZZAMFAAAYDzMALmBDYxCAzMAG",
				"xsMmZMziZZGmZZZgZzwoJamZWmZmZmlxMMAAAAAgZsMDAAAA1MLzyMzMAAWwMPAwiZwA2sAAmZDG",
				"xsYmZMziZxMmZZZgZzwoJamZWmZmZmlxMAAAAAAMjNDYbbmBjZbAMFAAAYDzMALGDDYxCAzMAG",
				"xsMmZMziZZGmZZZgZzwoJamZWmZmZmlxMAAAAAAMzsMDAAAA1MLzyMzMAAWwMPAwiZwA2sAAmZDG",
				"xsYmZMziZxMmZZZgZzwoJamZWmZmZmlxMAAAAAAMjNDYbbmBjZZAMFAAAYDzMALGDDYxCAzMAG",
				"Zml5BmZMziZxwMLLDMbGGNRzMzyMzMzsMmBAAAAAgZmFDYbbmBjZbAMFAAAYDz8AALmBDYzCAzMAG",
				"xsYmZMziZxMmZZZgZzwoJamZWmZmZmlxMMAAAAAgZsZAbbzMYMbDgpAAAAbYmBYxADYxCAzMAG",
				"xsYmZMziZxMmZZZgZzwoJamZWmZmZmlxMMAAAAAgZsZALbzMYMLDgpAAAAbYmHAYxMYALWAYmBwA",
				"xsYmZMziZxMmZZZgZzwoJamZWmZmZmlxMMAAAAAgZsZALbzMYMLDgpAAAAbYmBYxADYxCAzMAG",
				"xsYmZMziZxMmZZZgZzwoJamZWmZmZmlxMGAAAAAgZsZALbzMYMbDgpAAAAbYmBYxADYxCAzMAG",
				"xsYmZMziZxMmZZZgZzwoJamZWmZmZmlxMAAAAAAMzsZAbbzMYMLDgpAAAAbYmHAYxYYALWAYmBwA",
				"xsYmZMziZxMmZZZgZzMGNRmZWmZmZmlxMAAAAAAMjNDYZbmBjZZAMFAAAYDzMALGDDYxCAzMAG",
				"xsYGjZ2MLGMLLDMbwoJamZWmZmZGjZMDAAAAAYGbzAW2mZwY2GATBAAA2wMDwiZwA2ssNAzMAG",
				"xsMPwYMzmZZGMWGY2gRT0MzsMzMzMGzYGAAAAAwMWmBAAAgamlZZmZGAALYmBYxMYAbW2GAMzGMA",
				"xsYGjZ2mZxgZZZgZDGNRzMzyMzMzYMjZAAAAAAzMbzA22mZwY2GATBAAA2wMDwiBGwiFDwMDgB",
				"xsYGjZ2MLGMLLDMbwoJamZWmZmZGjZMDAAAAAYGbzA22mZwY2GATBAAA2wMDwiZwA2ssNAzMAG",
				"xsYmZMziZxMmZZZgZzwoJamZWmZmZmlxMAAAAAAMzsZALbzMYMbDgpAAAAbYmHAYxYYALWAYmBwA",
				"xs4BGjZ2MLzgZZZgZDGNRzMzyMzMzYMjZAAAAAAzYZGAAAAqZWmlZmZAAsgZGgFzgBsZZbAwMbwA",
				"xsMPwYMzmZZGMLLDMbwoJamZWmZmZGjZMDAAAAAYGLzAAAAQNzysMzMDAgFMzAsYGMgNLGAMzGMA",
				"xsYGjZ2MLGMLLDMbwoJamZWmZmZGjZMDAAAAAYGLzAW2mZwY2GATBAAA2wMDwiZwA2ssNAzMAG",
				"xsYGjZ2MLGMLLDMbwoJamZWmZmZGjZMAAAAAAzMbzAW2mZwY2GATBAAA2wMDwiZwAWssNAzMAG",
				"xsYGjZ2MLGMLLDMbMGNRzMzyMzMzYMDDAAAAAYmZbGwy2MDGz2AYKAAAwGmxAWMDGwmltBYmBwA",
			},
			["heroTrees"] = {
				["21"] = {
					["name"] = "Druid of the Claw",
					["slug"] = "druid-of-the-claw",
				},
				["24"] = {
					["name"] = "Elune's Chosen",
					["slug"] = "elunes-chosen",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 96, nil, nil, nil, 14, 42, 9, 2, 13, 9, 3, 16, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 2575, 5, 178, 21, 1, 1233, 20, 2, 538, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 1305, 7, 138, 22, 5, 107, 22, 1, 655, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 647, 1, 311, 22, 2, 155, 22, 7, 88, 22 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 97, 1, 41, 8, 3, 15, 8, 7, 15, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 2543, 7, 280, 21, 5, 185, 21, 1, 1186, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 1334, 7, 147, 22, 5, 112, 22, 1, 632, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 660, 1, 295, 22, 2, 177, 22, 9, 50, 23 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 102, 1, 52, 9, 2, 16, 8, 3, 14, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 2634, 7, 297, 21, 5, 193, 21, 1, 1239, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 1376, 1, 660, 21, 2, 319, 21, 7, 165, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 631, 1, 293, 22, 2, 145, 22, 7, 88, 22 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 113, nil, nil, nil, 10, 50, 9, 2, 13, 9, 7, 14, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 3200, 7, 354, 21, 1, 1557, 20, 2, 620, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 1661, 1, 802, 21, 2, 390, 21, 7, 187, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 814, 1, 385, 22, 2, 212, 22, 7, 90, 22 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 83, nil, nil, nil, 1, 30, 9, 12, 15, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 2412, 7, 265, 21, 1, 1132, 20, 2, 508, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 1301, 7, 134, 22, 1, 634, 21, 2, 312, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 614, 1, 289, 22, 2, 157, 22, 13, 68, 23 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 89, nil, nil, nil, 2, 16, 9, 1, 38, 8, 3, 13, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 2796, 7, 325, 21, 5, 199, 21, 1, 1325, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 1600, 7, 185, 22, 1, 779, 21, 2, 379, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 831, 1, 426, 22, 2, 200, 22, 7, 93, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 82, nil, nil, nil, 11, 40, 9, 12, 17, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 2579, 7, 304, 21, 5, 179, 21, 1, 1242, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 1338, 7, 164, 22, 1, 682, 21, 2, 297, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 636, 1, 316, 22, 2, 132, 22, 7, 101, 22 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 1, 108, nil, nil, nil, 3, 14, 9, 1, 37, 8, 8, 16, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 1, 2839, 1, 1372, 20, 2, 573, 20, 7, 324, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 1388, 1, 695, 21, 2, 325, 21, 7, 152, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 652, 1, 317, 22, 2, 169, 22, 9, 51, 23 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 24, 0.9962, 1052, 1, 411, 9, 2, 149, 9, 3, 109, 9 },
							{ 21, 0.0038, 4, nil, nil, nil, 4, 4, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 24, 0.9992, 23747, 5, 1622, 21, 1, 10835, 20, 2, 4741, 20 },
							{ 21, 0.0008, 19, nil, nil, nil, 6, 14, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 24, 1, 12632, 7, 1536, 22, 5, 992, 22, 1, 5999, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 24, 1, 6097, 1, 2813, 22, 2, 1474, 22, 7, 910, 22 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 20, nil, nil, nil, 24, 10, 314215 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9812, 573, 1, 148, 249739, 15, 164, 233065, 22, 71, 236354 },
									{ 21, 0.0188, 11, nil, nil, nil, 16, 6, 223370 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 59, nil, nil, nil, 1, 15, 201709, 15, 22, 190164 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 91, nil, nil, nil, 1, 35, 263915, 15, 29, 225265 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 20, nil, nil, nil, 24, 10, 314215 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9812, 573, 1, 148, 249739, 15, 164, 233065, 22, 71, 236354 },
									{ 21, 0.0188, 11, nil, nil, nil, 16, 6, 223370 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 59, nil, nil, nil, 1, 15, 201709, 15, 22, 190164 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 91, nil, nil, nil, 1, 35, 263915, 15, 29, 225265 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 36, nil, nil, nil, 15, 17, 264941 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 3, nil, nil, nil, 15, 3, 260782 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 8, nil, nil, nil, 15, 5, 285587 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9763, 742, 1, 185, 232083, 15, 242, 221516, 22, 90, 228705 },
									{ 21, 0.0237, 18, nil, nil, nil, 16, 18, 220454 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.9505, 96, nil, nil, nil, 1, 35, 207199, 15, 31, 192951, 22, 14, 205254 },
									{ 21, 0.0495, 5, nil, nil, nil, 16, 5, 205643 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.9735, 110, nil, nil, nil, 1, 40, 263550, 15, 45, 259147 },
									{ 21, 0.0265, 3, nil, nil, nil, 16, 3, 224433 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 40, nil, nil, nil, 1, 14, 258213 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 3, nil, nil, nil, 22, 3, 150800 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 3, nil, nil, nil, 1, 3, 201103 },
								},
							},
						},
					},
					["3421"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9725, 636, 1, 128, 309852, 15, 216, 298713, 22, 82, 305416 },
									{ 21, 0.0275, 18, nil, nil, nil, 16, 14, 302864 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 55, nil, nil, nil, 1, 15, 270604, 15, 25, 242225 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.945, 103, nil, nil, nil, 1, 28, 343867, 15, 45, 337875 },
									{ 21, 0.055, 6, nil, nil, nil, 16, 6, 279875 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 35, nil, nil, nil, 1, 15, 287968 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 3, nil, nil, nil, 22, 3, 202072 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 6, nil, nil, nil, 22, 3, 330077 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 58, nil, nil, nil, 15, 34, 421057 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 11, nil, nil, nil, 15, 8, 403427 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 7, nil, nil, nil, 15, 7, 445620 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9735, 1140, 1, 310, 327063, 15, 315, 319371, 2, 110, 337533 },
									{ 21, 0.0265, 31, nil, nil, nil, 16, 24, 328197 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.9825, 168, 1, 45, 297728, 15, 53, 290321, 22, 14, 290593 },
									{ 21, 0.0175, 3, nil, nil, nil, 16, 3, 314890 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.9732, 145, nil, nil, nil, 1, 41, 361846, 15, 36, 358698, 2, 25, 359699 },
									{ 21, 0.0268, 4, nil, nil, nil, 16, 4, 354280 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 35, nil, nil, nil, 1, 8, 254278 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 9, nil, nil, nil, 1, 6, 228747 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 57, nil, nil, nil, 15, 41, 278117 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 3, nil, nil, nil, 15, 3, 241769 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 6, nil, nil, nil, 15, 6, 289373 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9643, 945, 1, 261, 239600, 15, 261, 231619, 2, 70, 262962 },
									{ 21, 0.0357, 35, nil, nil, nil, 16, 27, 234864 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.9609, 123, nil, nil, nil, 1, 41, 208785, 15, 35, 203285 },
									{ 21, 0.0391, 5, nil, nil, nil, 16, 5, 230205 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.9477, 145, nil, nil, nil, 1, 44, 280813, 15, 48, 272988, 2, 19, 282142 },
									{ 21, 0.0523, 8, nil, nil, nil, 16, 5, 285362 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9455, 52, nil, nil, nil, 1, 15, 225758 },
									{ 21, 0.0545, 3, nil, nil, nil, 16, 3, 329071 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 9, nil, nil, nil, 1, 5, 205207 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 7, nil, nil, nil, 1, 4, 319486 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 57, nil, nil, nil, 15, 41, 265084 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 3, nil, nil, nil, 15, 3, 267842 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9687, 898, 1, 255, 211349, 15, 243, 207836, 2, 64, 235377 },
									{ 21, 0.0313, 29, nil, nil, nil, 16, 22, 207772 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.9701, 130, 1, 49, 189356, 15, 34, 176882 },
									{ 21, 0.0299, 4, nil, nil, nil, 16, 4, 199463 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.9763, 165, nil, nil, nil, 1, 50, 235955, 15, 51, 237146, 2, 17, 245826 },
									{ 21, 0.0237, 4, nil, nil, nil, 16, 4, 244880 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 51, nil, nil, nil, 1, 16, 181839 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 5, nil, nil, nil, 1, 5, 162976 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 104, nil, nil, nil, 15, 48, 236889, 17, 12, 237688 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 8, nil, nil, nil, 15, 5, 213429 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 16, nil, nil, nil, 15, 10, 256507 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9682, 1277, 1, 365, 223793, 15, 322, 224604, 2, 104, 231102 },
									{ 21, 0.0318, 42, nil, nil, nil, 16, 33, 225846 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 210, 1, 71, 209931, 15, 59, 200306, 22, 13, 203136 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.9442, 220, 1, 50, 244918, 15, 71, 248249, 2, 21, 248379 },
									{ 21, 0.0558, 13, nil, nil, nil, 16, 10, 205784 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9286, 52, nil, nil, nil, 1, 18, 191795, 15, 13, 220275 },
									{ 21, 0.0714, 4, nil, nil, nil, 16, 4, 222432 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 3, nil, nil, nil, 15, 3, 150800 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 10, nil, nil, nil, 22, 4, 251250 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 49, nil, nil, nil, 17, 16, 565899 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 4, nil, nil, nil, 18, 4, 545216 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9839, 1531, 1, 402, 446611, 15, 302, 447113, 2, 168, 452089 },
									{ 21, 0.0161, 25, nil, nil, nil, 16, 16, 447175 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 195, 1, 57, 432255, 15, 42, 409796, 2, 27, 433510 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.9858, 277, 1, 80, 476230, 23, 43, 458921, 15, 55, 470546 },
									{ 21, 0.0142, 4, nil, nil, nil, 16, 4, 459850 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 24, nil, nil, nil, 1, 7, 385075 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 6, nil, nil, nil, 15, 3, 369410 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 68, nil, nil, nil, 15, 42, 255127 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 10, nil, nil, nil, 15, 7, 255127 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9662, 944, 1, 251, 205052, 15, 255, 197291, 2, 85, 218861 },
									{ 21, 0.0338, 33, nil, nil, nil, 16, 27, 194974 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.9571, 134, nil, nil, nil, 1, 36, 176883, 15, 53, 160300, 2, 12, 184651 },
									{ 21, 0.0429, 6, nil, nil, nil, 16, 6, 176657 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 149, nil, nil, nil, 1, 46, 222183, 15, 52, 221656, 22, 13, 225119 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 49, nil, nil, nil, 1, 18, 156302 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 582, nil, nil, nil, 15, 276, 248131, 17, 66, 235209, 18, 50, 249957 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 57, nil, nil, nil, 15, 25, 236393, 17, 16, 224369 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 103, nil, nil, nil, 15, 52, 257816, 18, 12, 263328, 19, 12, 281168 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9724, 9243, 1, 2390, 217625, 15, 2327, 210259, 2, 834, 230202 },
									{ 21, 0.0276, 262, nil, nil, nil, 16, 181, 201334, 20, 32, 249294, 21, 25, 224636 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 0.9804, 1448, 1, 390, 198285, 15, 445, 196901, 22, 96, 196699 },
									{ 21, 0.0196, 29, nil, nil, nil, 16, 26, 183986 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.9702, 1758, 1, 448, 243485, 15, 499, 237998, 2, 158, 252091 },
									{ 21, 0.0298, 54, nil, nil, nil, 16, 38, 229610 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9586, 394, nil, nil, nil, 1, 118, 160083, 15, 62, 194826, 22, 62, 187770 },
									{ 21, 0.0414, 17, nil, nil, nil, 16, 17, 213231 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 52, nil, nil, nil, 22, 20, 159282, 1, 17, 157303 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 1, 68, nil, nil, nil, 1, 19, 238062, 15, 16, 239492, 22, 12, 251250 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9873, 1010, 1, 297, 250238, 15, 241, 243805, 2, 119, 253890 },
									{ 21, 0.0127, 13, nil, nil, nil, 16, 10, 243881 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 134, nil, nil, nil, 1, 43, 226333, 7, 13, 206453, 15, 29, 219653 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.9829, 172, 1, 61, 265001, 15, 51, 239674, 7, 20, 264248 },
									{ 21, 0.0171, 3, nil, nil, nil, 16, 3, 235254 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 4, nil, nil, nil, 1, 4, 229604 },
								},
							},
						},
					},
					["all"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 24, 0.9873, 1010, 1, 297, 250238, 15, 241, 243805, 2, 119, 253890 },
									{ 21, 0.0127, 13, nil, nil, nil, 16, 10, 243881 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 24, 1, 134, nil, nil, nil, 1, 43, 226333, 7, 13, 206453, 15, 29, 219653 },
								},
							},
							["median"] = {
								["all"] = {
									{ 24, 0.9829, 172, 1, 61, 265001, 15, 51, 239674, 7, 20, 264248 },
									{ 21, 0.0171, 3, nil, nil, nil, 16, 3, 235254 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 24, 1, 4, nil, nil, nil, 1, 4, 229604 },
								},
							},
						},
					},
				},
			},
		},
		["105"] = {
			["prefix"] = "CkGAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"MMmZZMjZmxsNMMzsMsZbGAAAAAAAAAAsMoZzw0MjZwsYmZmZZm8AzAAAAAAAgBAgAAAmtZ2a2mZxGjZGYmFQzAAMzAwA",
				"MMmZZMjZmxsN8AMzsMjNbzAAAAAAAAAAglBNbGmmZMDmFzMzMLzkxAAAAAAAgBAgAAAmlZ2a2mZxGjZGYmFQzAAMzAwA",
				"MMmZZMjZmxsNMMmlZsZbGAAAAAAAAAAsMoZzw0MjZwsYmZmZZm8AzAAAAAAAgBAgAAAmtZ2a2mZxGjZGYmFQzAAMzAwA",
				"MMmZZMjZmxsNMMmlZsZbGAAAAAAAAAAsMoZzw0MjZwsYmZmZZmMGAAAAAAAMgtlxCmmZWGAAgAWYMzAzsBaGAMzAAGA",
				"MMmZZMjZmxsNMDmNjNbzAAAAAAAAAAgFDNbzw0MDwswMzYxkHYAAAAAYAAmBAgAAAmtZ2a2mZzGzMzMMzshRzAAMzAwA",
				"MMmZZMjZmxsNMDmNjNbzAAAAAAAAAAgNDNbzw0MDMmFzMzgJPwAAAAAwAAMDYbbsgpZmlBAAIgFmZGDzMbG0MAYmBAMA",
				"MMmZZMjZmxsN8AMmNzsZbGAAAAAAAAAAsZoZbmx0MDwsYmZmhJzAAAAAwAAMDYbbsgpZmlBAAIgFmZGDzMbgmBAzMAgB",
				"MMmZZMjZmxsNzgxsZsZbGAAAAAAAAAAsYoZzMmmZAmFmZmZxkBAAAAADYAMgttxCmmZWGAAgAWYmZmhZmNQzAgZGAwA",
				"MMmZZMjZmxsNMDmNjNbzAAAAAAAAAAgNDNbzw0MDwswMzYxEzAAAAAYAAmBAgAAAmtZ2a2mZzGzMzMMzshRzAAMzAwA",
				"MMmZZMjZmxsNMMmFmNbzAAAAAAAAAAglBNbmx0MjZ8AmFzMzMLzkHYGAAAAAAAMAAEAAwsNzWz2ML2YMDMzsAaGAgZGAGA",
				"MMmZZMjZmxsNMMmFmFbzAAAAAAAAAAgNDNbzw0MDwswMzMLmMDAAAAADAwMAAEAAwsNzWz2Mb2YMzgZmNMaGAgZGAGA",
				"MMmZZMjZmxsNMDmNjNbzAAAAAAAAAAgNDNbzw0MDwswMzYxkHYAAAAAYAAmBAgAAAmtZ2a2mZzGzMzMMzshRzAAMzAwA",
				"MMmZZMjZmxsNzMwshNbzAAAAAAAAAAgNDNbzw0MDwsYmZGMZGAAAAAGAgZAAIAAgZbmtmtZ2sxMzMDzMbgmBAYmBgB",
				"MMmZZMjZmxsNz8AwsxsZbGAAAAAAAAAAsYoZbmx0MDwsMzMzMLmwAAAAAYAAmBAgAAAmtZ2a2mZxGzMjhZmNQzAAMzAwA",
				"MMmZZMjZmxsN8AMzsMjNbzAAAAAAAAAAglBNbGmmZMDmFzMzMLzkZAAAAAAAgBAgAAAmlZ2a2mZxGjZGYmFQzAAMzAwA",
				"MMmZZMjZmxsNMMmNmNbzAAAAAAAAAAgNDNbzw0MDwswMzMLmMDAAAAADAwMAAEAAwsNzWz2Mb2YMzgZmNMaGAgZGAGA",
				"YMmZZmZMzMmthZwsZsNmBAAAAAAAAAALGa2MjpZGgZZmZmZWMZGAAAAAGAAAAIAAgZbmlmtZ2sxYmZwMANDAwMDADA",
				"YMmZZmZMzMmthHYYmNjtxMAAAAAAAAAAYbQzGjpZGDPgZZmZmZYyMAAAAAAAAAACAAY2mZpZbmNbMmZGMDMaGAgZGAGA",
				"YMmZZmZMzMmthZwsZsNmBAAAAAAAAAAbDa2YMNzY4BMLzMzMDTmBAAAAAAAAAQAAAz2MLNbzsZjxMzgZgRzAAMzAwA",
				"MjxMLzMjZmxsN8ADzsYsxMAAAAAAAAAAYbQzGjpZGDPgZZmZmZYyMAAAAAAAAw22YBTzMLDAAQALMmZGmZgRzAgZGAwA",
				"YMmZZmZMzMmthZwsZsNGAAAAAAAAAAYzQzmZMNzAMLzMzMDTmBAAAAgBAMAAQAAAz2MLNbzsZjxMzgZgRzAAMzAwA",
				"YMmZZmZMzMmthHYYmNjtxMAAAAAAAAAAYZQzGjpZGDPgZZmZmZYyMAAAAAAAAAACAAY2mZpZbmNbMmZGMDMaGAgZGAGA",
				"YMmZbmZMzMmthZwsZsNmBAAAAAAAAAALGa2MjpZGgZZMzMziJzAAAAAwAAAAABAAMbzs0sNzmNGzMDmZD0MAAzMAMA",
				"MjxMLzMjZmxsNMYmNjNmBAAAAAAAAAAbDa2YMNzY4BMLzMzMDTmBAAAAAAAAAQAAAz2MLNbzsZjxMzwMDMaGAgZGAGA",
				"MjxMLzMjZmxsNMDmNjNmBAAAAAAAAAAbGa2MjpZGgZxMzMDTmBAAAAgBAAw22YDTzMLDAAQALMmZGmZ2MoZAwMDAYA",
				"MjxMLzMjZmxsNMDmFjNmBAAAAAAAAAAbDa2YMNzY4BMLzMzMDTmBAAAAAAAA22GLYamZZAAACYhxMzwMDMaGAMzAAGA",
				"MjxMLzMjZmxsNMDmNjNmBAAAAAAAAAAbQzmZMNzAjZZmZmZYyMAAAAAAAAAACAAY2mZpZbmNbMmZGmZgRzAAMzAwA",
				"MjxMLzMjZmxsNMDmFjNmBAAAAAAAAAALDa2YMNzY4BMLzMzMDTmBAAAAAAAA22GbYamZZAAACYhxMzwMDMaGAMzAAGA",
				"YMmZZmZMzMmthZwsZsNmBAAAAAAAAAALGa2MjpZGgZZmZmZYyMAAAAAMAAAAQAAAz2MLNbzsZjxMzgZgRzAAMzAwA",
				"YMmZZmZMzMmthZwsZsNmBAAAAAAAAAALzQzGjpZGDMLzMzMDTmBAAAAgBAAAACAAY2mZpZbmNbMm5BGMzCoZAAmZAYA",
				"YMmZZmZMzMmthZwsZsNmBAAAAAAAAAAbDaWYMNzY4BMLzMzMDTmBAAAAAAAAAQAAAz2MLNbzsZjxMzgZgRzAAMzAwA",
				"YMmZZmZMzMmthZwsZsNmBAAAAAAAAAAbGa2MjpZGgZZmZmZYyMAAAAAMAAAAQAAAz2MLNbzsZjxMzgZgRzAAMzAwA",
				"YMmZbmZMzMmthZwsZsNmBAAAAAAAAAALGa2MjpZGgZZMzMDTmBAAAAgBAAAACAAY2mZpZbmNbMzMzgZgRzAAMzAwA",
				"YMmZZmZMzMmthZwsZsNmBAAAAAAAAAALGa2YMNzAPgZZmZmZYyMAAAAAMAAAAQAAAz2MLNbzsZjxMzgZgRzAAMzAwA",
				"YMmZZmZMzMmthBzsZsNmBAAAAAAAAAAbDa2YMNzY4BMLzMzMDTmBAAAAAAAAAQAAAz2MLNbzsZjxMzgZgRzAAMzAwA",
			},
			["heroTrees"] = {
				["22"] = {
					["name"] = "Wildstalker",
					["slug"] = "wildstalker",
				},
				["23"] = {
					["name"] = "Keeper of the Grove",
					["slug"] = "keeper-of-the-grove",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 22, 0.9474, 54, nil, nil, nil, 1, 8, 9, 2, 23, 8, 3, 12, 8 },
							{ 23, 0.0526, 3, nil, nil, nil, 4, 3, 7 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 22, 0.9571, 379, 1, 108, 13, 2, 63, 12, 12, 28, 18 },
							{ 23, 0.0429, 17, nil, nil, nil, 7, 9, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 22, 1, 47, nil, nil, nil, 12, 7, 21, 1, 12, 17 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 22, 0.9167, 55, nil, nil, nil, 2, 21, 9, 1, 16, 8 },
							{ 23, 0.0833, 5, nil, nil, nil, 4, 5, 7 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 22, 0.9681, 485, 1, 138, 14, 2, 86, 12, 16, 13, 20 },
							{ 23, 0.0319, 16, nil, nil, nil, 7, 3, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 22, 1, 46, nil, nil, nil, 5, 12, 19, 1, 19, 17 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 22, 0.9516, 59, nil, nil, nil, 2, 18, 9, 1, 18, 8 },
							{ 23, 0.0484, 3, nil, nil, nil, 4, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 22, 0.9499, 379, 1, 121, 15, 2, 62, 13, 12, 43, 17 },
							{ 23, 0.0501, 20, nil, nil, nil, 4, 9, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 22, 1, 60, nil, nil, nil, 5, 14, 21, 1, 22, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 22, 1, 3, nil, nil, nil, 5, 3, 21 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 22, 1, 61, nil, nil, nil, 1, 20, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 22, 0.9688, 528, 1, 152, 14, 2, 82, 12 },
							{ 23, 0.0312, 17, nil, nil, nil, 7, 8, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 22, 1, 65, nil, nil, nil, 14, 3, 20, 5, 12, 19 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 22, 0.95, 57, nil, nil, nil, 2, 15, 9 },
							{ 23, 0.05, 3, nil, nil, nil, 4, 3, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 22, 0.9847, 450, 1, 128, 14, 2, 67, 12, 12, 34, 21 },
							{ 23, 0.0153, 7, nil, nil, nil, 4, 4, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 22, 1, 66, nil, nil, nil, 13, 3, 23, 12, 14, 21, 1, 22, 18 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 22, 1, 44, nil, nil, nil, 2, 11, 9, 1, 13, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 22, 0.9463, 388, 1, 99, 14, 12, 24, 22, 15, 64, 18 },
							{ 23, 0.0537, 22, nil, nil, nil, 4, 14, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 22, 1, 42, nil, nil, nil, 1, 11, 18 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 22, 1, 55, nil, nil, nil, 1, 20, 9, 2, 14, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 22, 0.9576, 429, 1, 119, 14, 2, 72, 12 },
							{ 23, 0.0424, 19, nil, nil, nil, 6, 13, 24 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 22, 1, 43, nil, nil, nil, 5, 4, 23, 1, 19, 17 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 22, 1, 44, nil, nil, nil, 11, 3, 9, 1, 14, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 22, 0.9569, 444, 1, 130, 14, 2, 76, 13, 12, 41, 20 },
							{ 23, 0.0431, 20, nil, nil, nil, 4, 7, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 22, 0.9091, 50, nil, nil, nil, 13, 6, 23, 12, 13, 20, 1, 13, 17 },
							{ 23, 0.0909, 5, nil, nil, nil, 4, 5, 17 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 22, 0.9642, 539, 1, 139, 9, 2, 129, 9, 3, 75, 9 },
							{ 23, 0.0358, 20, nil, nil, nil, 4, 20, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 22, 0.9486, 4246, 5, 323, 16, 1, 1087, 14, 3, 376, 14 },
							{ 23, 0.0514, 230, nil, nil, nil, 6, 48, 24, 7, 37, 15, 8, 17, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 22, 0.9717, 652, 1, 164, 17, 9, 96, 21, 10, 36, 21 },
							{ 23, 0.0283, 19, nil, nil, nil, 7, 7, 20, 4, 12, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 22, 1, 39, nil, nil, nil, 5, 29, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 79, nil, nil, nil, 17, 58, 276959 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 3, nil, nil, nil, 17, 3, 252177 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 3, nil, nil, nil, 34, 3, 306571 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9869, 678, 18, 170, 259295, 17, 349, 232715, 35, 24, 271601 },
									{ 23, 0.0131, 9, nil, nil, nil, 20, 5, 322526 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 84, nil, nil, nil, 18, 20, 210964, 17, 54, 200558 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 106, nil, nil, nil, 18, 31, 269553, 17, 51, 263996 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 6, nil, nil, nil, 18, 6, 342958 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 79, nil, nil, nil, 17, 58, 276959 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 3, nil, nil, nil, 17, 3, 252177 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 3, nil, nil, nil, 34, 3, 306571 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9869, 678, 18, 170, 259295, 17, 349, 232715, 35, 24, 271601 },
									{ 23, 0.0131, 9, nil, nil, nil, 20, 5, 322526 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 84, nil, nil, nil, 18, 20, 210964, 17, 54, 200558 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 106, nil, nil, nil, 18, 31, 269553, 17, 51, 263996 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 6, nil, nil, nil, 18, 6, 342958 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 82, nil, nil, nil, 17, 67, 268363 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 9, nil, nil, nil, 29, 9, 260461 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 3, nil, nil, nil, 17, 3, 290914 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9878, 887, 18, 208, 245736, 17, 517, 227090, 24, 30, 259501 },
									{ 23, 0.0122, 11, nil, nil, nil, 20, 6, 270504 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 110, nil, nil, nil, 18, 28, 214302, 17, 71, 199621 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.9747, 154, nil, nil, nil, 18, 34, 263231, 19, 98, 262669 },
									{ 23, 0.0253, 4, nil, nil, nil, 20, 4, 270575 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 83, nil, nil, nil, 18, 50, 274518, 17, 22, 291662 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 10, nil, nil, nil, 18, 7, 275503 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 53, nil, nil, nil, 17, 41, 308757 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 8, nil, nil, nil, 17, 8, 282297 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 5, nil, nil, nil, 17, 5, 330456 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9872, 770, 18, 168, 313052, 17, 455, 302431, 24, 26, 329507 },
									{ 23, 0.0128, 10, nil, nil, nil, 20, 6, 324463 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 107, nil, nil, nil, 18, 32, 269186, 17, 68, 256336 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 136, nil, nil, nil, 18, 42, 346721, 17, 83, 333378 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 82, nil, nil, nil, 18, 49, 314568, 17, 16, 331287 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 11, nil, nil, nil, 18, 11, 339566 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 271, nil, nil, nil, 17, 218, 444102, 21, 22, 434435, 18, 14, 435749 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 15, nil, nil, nil, 29, 15, 405312 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 31, nil, nil, nil, 19, 25, 453911 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9953, 1899, 18, 317, 333435, 19, 1056, 330225, 33, 105, 352465 },
									{ 23, 0.0047, 9, nil, nil, nil, 26, 5, 355460 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 231, 18, 57, 298003, 19, 144, 306479 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 332, 18, 70, 361823, 19, 201, 362121, 33, 16, 364362 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 81, nil, nil, nil, 18, 41, 276753, 19, 29, 265161 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 17, nil, nil, nil, 18, 8, 221581 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 11, nil, nil, nil, 18, 8, 301153 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 136, nil, nil, nil, 17, 100, 258050 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 21, nil, nil, nil, 17, 21, 235534 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 14, nil, nil, nil, 17, 10, 288431 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9874, 1254, 18, 284, 246978, 17, 700, 242304, 24, 50, 261975 },
									{ 23, 0.0126, 16, nil, nil, nil, 20, 8, 272917 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 170, nil, nil, nil, 18, 55, 218212, 19, 96, 212472 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.9821, 220, 18, 62, 285304, 19, 118, 280767, 24, 13, 286247 },
									{ 23, 0.0179, 4, nil, nil, nil, 20, 4, 284205 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 116, 18, 73, 287291, 17, 27, 289019 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 27, nil, nil, nil, 18, 16, 233710 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 16, nil, nil, nil, 18, 13, 331010 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 130, nil, nil, nil, 17, 103, 255849 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 15, nil, nil, nil, 17, 15, 246003 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 7, nil, nil, nil, 32, 7, 282320 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9895, 1221, 18, 294, 230702, 17, 670, 215398, 24, 46, 225465 },
									{ 23, 0.0105, 13, nil, nil, nil, 20, 8, 226924 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 169, nil, nil, nil, 18, 48, 194908, 19, 103, 185362 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 209, 18, 60, 245883, 17, 115, 241857 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 114, 18, 71, 197692, 17, 24, 208782 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 21, nil, nil, nil, 18, 14, 171636 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 17, nil, nil, nil, 18, 17, 229924 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 266, nil, nil, nil, 17, 205, 246124, 21, 19, 254826, 18, 24, 282195 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 18, nil, nil, nil, 17, 18, 228891 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 19, nil, nil, nil, 21, 6, 262811, 17, 13, 274564 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9869, 1804, 18, 429, 234234, 17, 983, 220807, 24, 77, 242460 },
									{ 23, 0.0131, 24, nil, nil, nil, 20, 12, 256499 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 271, 18, 76, 212643, 17, 158, 205723 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.9902, 302, 18, 95, 254799, 17, 173, 247936 },
									{ 23, 0.0098, 3, nil, nil, nil, 20, 3, 270737 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 138, 18, 75, 234445, 19, 40, 217088 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 7, nil, nil, nil, 18, 4, 157145 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 29, nil, nil, nil, 18, 18, 235843 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 275, nil, nil, nil, 17, 232, 557150, 21, 17, 570436, 18, 12, 572124 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 30, nil, nil, nil, 17, 30, 542344 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 17, nil, nil, nil, 17, 17, 585005 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9951, 2020, 18, 348, 454055, 19, 1139, 449052, 33, 106, 475086 },
									{ 23, 0.0049, 10, nil, nil, nil, 20, 5, 435657 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 291, nil, nil, nil, 18, 45, 430042, 19, 178, 431805, 27, 32, 431363 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 330, 19, 211, 479247, 18, 59, 477858, 33, 22, 496573 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 77, nil, nil, nil, 18, 41, 375213, 19, 26, 364551 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 3, nil, nil, nil, 29, 3, 118651 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 12, nil, nil, nil, 18, 9, 375213 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 165, nil, nil, nil, 17, 122, 248586, 21, 13, 234058, 18, 12, 257144 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 16, nil, nil, nil, 29, 13, 211725 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 6, nil, nil, nil, 30, 6, 256065 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9854, 1215, 18, 305, 216230, 17, 661, 209660, 24, 45, 211396 },
									{ 23, 0.0146, 18, nil, nil, nil, 20, 9, 239540 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 165, nil, nil, nil, 18, 41, 171199, 19, 104, 174167 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 196, 18, 63, 236902, 17, 103, 223352 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 92, nil, nil, nil, 18, 55, 219337, 17, 22, 227841 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 3, nil, nil, nil, 31, 3, 129026 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 16, nil, nil, nil, 18, 13, 231004 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 1889, nil, nil, nil, 17, 1539, 248586, 21, 94, 242198, 18, 111, 265876 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 270, nil, nil, nil, 17, 239, 231241, 21, 17, 225081, 22, 14, 238945 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 228, nil, nil, nil, 17, 182, 278410, 21, 16, 263987, 23, 12, 261418 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9793, 12427, 18, 2408, 225812, 17, 6950, 213673, 24, 369, 223034 },
									{ 23, 0.0207, 263, nil, nil, nil, 25, 100, 245158, 20, 58, 233282, 26, 47, 219223 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 0.9904, 1958, 18, 399, 199208, 17, 1144, 202819, 27, 39, 363214 },
									{ 23, 0.0096, 19, nil, nil, nil, 28, 10, 176108 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 0.9791, 2290, 18, 504, 248789, 17, 1346, 240837, 24, 76, 248024 },
									{ 23, 0.0209, 49, nil, nil, nil, 25, 24, 276516, 20, 19, 250000 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 901, 18, 457, 198740, 17, 272, 211656, 24, 49, 196106 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 123, nil, nil, nil, 18, 51, 170307, 29, 59, 107261 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 190, 18, 103, 233821, 17, 51, 246136, 24, 15, 234050 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 26, nil, nil, nil, 17, 17, 292902 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 8, nil, nil, nil, 17, 4, 294048 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9904, 1335, 18, 250, 254061, 19, 873, 248079, 1, 24, 257932 },
									{ 23, 0.0096, 13, nil, nil, nil, 20, 7, 260945 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 211, nil, nil, nil, 17, 150, 224311, 18, 45, 229552 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 207, 18, 59, 266683, 17, 128, 264348 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 14, nil, nil, nil, 18, 8, 217809 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 26, nil, nil, nil, 17, 17, 292902 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 8, nil, nil, nil, 17, 4, 294048 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 22, 0.9904, 1335, 18, 250, 254061, 19, 873, 248079, 1, 24, 257932 },
									{ 23, 0.0096, 13, nil, nil, nil, 20, 7, 260945 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 22, 1, 211, nil, nil, nil, 17, 150, 224311, 18, 45, 229552 },
								},
							},
							["median"] = {
								["all"] = {
									{ 22, 1, 207, 18, 59, 266683, 17, 128, 264348 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 22, 1, 14, nil, nil, nil, 18, 8, 217809 },
								},
							},
						},
					},
				},
			},
		},
		["250"] = {
			["prefix"] = "CoPAAAAAAAAAAAAAAAAAAAAAAw",
			["builds"] = {
				"MzyMzwMmZmhZbmZmmZZmZMzMAAAAAmhZmZmZMzYAAzMzMzAAAYgBmxiGLbgsNgNAzYAAAmZAMA",
				"MzyMzMmxMzMMLzMz0MLGjxMGAAAAwMmZmZmZYGDAYmZmZGAAADMwMW0YZBklBsBYGzAAAmZghB",
				"MzyMzwMmZmhZZmZmmZxYmxMGAAAAwMmZmZmZYGjBAjZmZGAAADMwMW0YZBklBsBYGzAAAmZghB",
				"MzyMzMmxMzMMbzMz0MLGjxMGAAAAwMmZmZmZYGDAYmZmZGAAgxsNwAWCWGmADLAmxMAAMzAYYA",
				"MzyMzMmxMzMMLzMz0MLGjxMGAAAAwMmZmZmZYGjBAjZmZGAAgxsNwAWC2GmADLAmxMAAMzAYYA",
				"MzyMzMmxMGMLzMz0MLzMjZmBAAAAwgZmZmZMzMjBAzMzMzAAAMmtBGwSwywEYYBwMGAAMzAwYA",
				"MzyYGmxMzMMbzMz0MLzMjZmBAAAAwMMzMzMjZGDAYmZmZGAAADMwMW0YZDktBsBYGDAAwMDYMA",
				"MzyYGmxMzMMbzMz0MLzMjZmBAAAAwMMzMzMjZGDAYmZmZGAAADMwMW0YZBktBsBYGDAAwMDYMA",
				"MzyYmxMmZmhxMzMNzyMzYmZAAAAAMDzMzMzMPgZGAwMzMzMAAAGYgZsoxyCIbDYDwMGAAgZGwYA",
				"MzyMzMmxMzMMLzMz0MLGjxMGAAAAwMmZmZmZYGDAYmZmZGAAgxsNwAWCWGmADLAmxMAAMzAYYA",
				"MzyMzwMmZmhZbmZmmZxMjZmBAAAAwgZmZmZMzMjBAzMzMzAAAMmtBGwSwywEYYBwMGAAMzAYYA",
				"MzyMzMmxMzMMbzMz0MLmZMzMAAAAAmhZmZmZMzYAAzMzMzAAAMmtBGwSwywEYYBwMGAAMzAAD",
				"MzyMzwMmZmZMmZmpZWmZGzMDAAAAgZYmZmZGzMGAwMzMzMAAAGYgZsoxyGIbDYDwMGAAgZGAD",
				"MzyYGmxMzMjZbmZmmZZmZMzMAAAAAmhZmZmZmHwMDAYmZmZGAAADMwMW0YZDktBsBYGDAAwMDgB",
				"MzyMzwMmZmhZbmZmmZZmZMzMAAAAAmhZmZmZMzYAAzMzMzAAAMmtBGwSwywEYYBwMGAAMzAAD",
				"MzyMzwMmZmhZbmZmmZZmZMzMAAAAAmhZmZmZmHwMDAYmZmZGAAADMwMW0YZDktBsBYGDAAwMDgB",
				"MzyYGmxMzMjxMzMNzyMzYmZAAAAAMDzMzMzMPgZGAwMzMzMAAAGYgZsoxyCIbDYDwMGAAgZGwYA",
				"MzyMzwMmZmhZbmZmmZxMjZmxAAAAAGMzMzMjZmZMAYmZmZGAAgxsNwAWCWGmADLAmxAAgZGAYA",
				"MzyYGmxMzMMbzMz0MLzMjZmBAAAAwMMzMzMz8AmZAAzMzMzAAAYgBmxiGLLgsNgNAzYAAAmZAjB",
				"MzyMzMmxMGMbzMz0MLzMjZmBAAAAwgZmZmZMzMjBAzMzMzAAAMmtBGwSwywEYYBwMGAAMzAwYA",
				"MzyYGmxMzMMbzMz0MLzMjZmBAAAAwMMzMzMjHYmZAAzMzMzAAAYgBmxiGLbgsNgNAzYAAAmZAjB",
				"MzyMzwMmZmhZbmZmmZxMjZmxAAAAAmhZmZmZMzYAAzMzMzAAAYgBmxiGLbgsNgNAzYAAAmZAMA",
				"MzyMzwMmZmhZbmZmmZZmZMzMAAAAAmhZmZmZMzYAAzMzMzAAAYgBmxiGLLgsNgNAzYAAAmZAMA",
				"MzyMzwMmZmhZZmZmmZxYmZmxAAAAAmxMzMzMDzYMAYMzMzAAAMmtBGwSw2wEYYBwMmBAgZGAYA",
				"MzyMzwMmZmhZbmZmmZxMjZmxAAAAAmhZmZmZMzYAAzMzMzAAAMmtBGwSwywEYYBwMGAAMzAAD",
				"MzyMzwMmZmhZbmZmmZZmZMzMAAAAAGMzMzMjZmZMAYmZmZGAAADMwMW0YZDktBsBYGDAAwMDgB",
				"YWmZGmxMzMMLzMz0MLGzMzMGAAAAwMzMzMzMDzYMAYMzMzAAAMmtBGwSw2wEYYBwMmBAgZGAYA",
				"MzyMzwMmZmZMmZmpZWmZGzMDAAAAgZYmZmZm5BMzAAmZmZmBAAwADMjFNW2AZbAbAmxAAAMzAYA",
				"MzyMzwMmZmhZZmZmmZxMjZmxAAAAAmhZmZmZMzYAAzMzMzAAAMmtBGwSwywEYYBwMGAAMzAAD",
				"MzyMzwMmZmhZbmZmmZZmZMzMAAAAAmhZmZmZ8AzMDAYmZmZGAAADMwMW0YZDktBsBYGDAAwMDgB",
				"YWGzMmxMjhZbmZmmZxMjxMGAAAAwMzMzMzMDzYMAYMzMzAAAYgBmxiGLbgsNgNAzYGAAwMDmhB",
				"YWGzwMmZMMbzMz0MLzMjxMGAAAAwMzMzMzMDzYAAzMzMzAAAMmtBGwSwywEYYBwMmBAgZGgxYA",
				"YWGzMmxMzMMbzMz0MLmZMmxAAAAAmZmZmZmZYGjBAjZmZGAAADMwMW0YZDktBsBYGzAAAmZghB",
				"YWmZmxMmZmhZZmZmmZxYMmxAAAAAmZmZmZmZYGjZAYMzMzAAAYgBmxiGLLgsMgNAzwAAAmZghB",
				"YWmZmxMmZmhZbmZmmZxMjxMAAAAAmZmZmZmZYGjBAjZmZGAAgxsNwAWCWGmADLAmxMAAMzAYYA",
				"YWGzMmxMjhZbmZmmZZGjxMGAAAAwwMzMzMjZGjBAzMzMzAAAMmtBGwSw2wEYYBwMmBAgZGAzYA",
				"YWmZGmxMzMMLzMz0MLGzMmxAAAAAmZmZmZmZYGjBAjZmZGAAADMwMW0YZBklBsBYGzAAAmZghB",
				"YWGzMmxMjhZbmZmmZZmZMmBAAAAwMzMzMzMDzMDAYMzMzAAAYgBmxiGLbgsNgNAzYGAAwMDGjB",
				"YWGzMmxMjhZbmZmmZxMjxMmBAAAAmZmZmZmZYGDAYmZmZGAAADMwMW0YZDktBsBYGzAAAmZghB",
				"YWmZmxMmZMMbzMz0MLzYMmxAAAAAmZmZmZmZYGjBAjZmZGAAgxsNwAWCWGmADLAmxMAAMzAYYA",
				"MzyYmxMmZMMbzMz0MbmZMmxAAAAAGMzMzMjZmZMAYmZmZmBAAMmtBGwSwywEYYBwMAAgZGgZYA",
				"MzyYmxMmZMMbzMz0MLmZMzMGAAAAwgZmZmZMzMjBAzMzMzMAAADMwMW0YZDktBsBYGAAAmZghB",
				"YWGzMmxMzMMbzMz0MLmZMmxAAAAAmZmZmZmZYGjBAjZmZGAAgxsNwAWCWGmADLAmxMAAMzAYYA",
				"YWmZGmxMmhZbmZmmZxMjZmxAAAAAmZmZmZmZYGDAYmZmZGAAgxsNwAWCWGmADLAmxMAAMzAYYA",
				"YWGzMmxMjhZZmZmmZxYmxMmBAAAAmZmZmZmZYGjZAYMzMzAAAMmtBGwSwywEYYBwMMAAMzAYYA",
				"YWGzMmxMzMMbzMz0MLmZMmxAAAAAmZmZmZmZYGjBAjZmZGAAgxsNwAWCWGmADLAmxMAAMzAMYA",
				"YWmZmxMGzMMbzMz0MLmZMmxAAAAAmZmZmZmZYGDAYmZmZGAAgxsNwAWCWGmADLAmxMAAMzAYYA",
				"YWGzwMmZMMbzMz0MLzMjxMGAAAAwMzMzMzMDzYAAzMzMzAAAYgBmxiGLbgsNgNAzYGAAwMDGjB",
				"YWGzMmxMzMMbzMz0MbGjxMGAAAAwMzMzMzMDzYMAYMzMzAAAMmtBGwSwywEYYBwMmBAgZGgZYA",
				"YWmZmxMmZMMbzMz0MbGzMmxAAAAAmZmZmZmZYGDAYmZmZGAAgxsNwAWCWGmADLAmxMAAMzAYYA",
				"YWmZmxMmZMMbzMz0MLmZMmxAAAAAmZmZmZmZYGDAYmZmZGAAADMwMW0YZDktBsBYGzAAAmZghB",
				"YWGzMmxMjhZbmZmmZxMjZmxMAAAAwMzMzMzMDzYMAYMzMzAAAYgBmxiGLbgsNgNAzYGAAwMDgB",
				"YWGzMmxMzMMbzMz0MbGjxMmBAAAAmxMzMzMDzMjBAjZmZGAAgxsNwAWCWGmADLAmxMAAMzAMYA",
				"YWGzMmxMjhZbmZmmZxMjxMmBAAAAmZmZmZmZYGjBAjZmZGAAADMwMW0YZDktBsBYGzAAAmZghB",
				"YWGzMmxMzMMbzMz0MbmZMmxAAAAAmZmZmZmZYGjBAjZmZGAAgxsNwAWCWGmADLAmxMAAMzAYYA",
				"YWmZmxMmZMMbzMz0MLmZMmxAAAAAmZmZmZmZYGjBAjZmZGAAADMwMW0YZDktBsBYGzAAAmZghB",
				"YWmZmxMmZMMbzMz0MLmZMmxMAAAAwMzMzMzMDzYMAYMzMzAAAYgBmxiGLbgsNgNAzYGAAwMDgB",
				"YWGzMmxMjhZbmZmmZbmZMmxMAAAAwMzMzMzMDzYMAYMzMzAAAMmtBGwSwywEYYBwMmBAgZGAYA",
				"YWGzMmxMjhZbmZmmZxMjxMGAAAAwMzMzMzMDzYMAYmZmZGAAADMwMW0YZDktBsBYGGAAwMDmhB",
				"YWGzMmxMjhZbmZmmZzMjxMmBAAAAmZmZmZmZYGDAYmZmZGAAgxsNwAWCWGmADLAmxMAAMzAYYA",
				"MzyYmhxMzMMbzMz0MbmZMmxMAAAAwMzMzMzMDzMDAYMzMzAAAYgBmxiGLbgsNgNAzwAAAmZwgB",
				"MzyYmxMmZMMbzMz0MLmZMmxAAAAAGMzMzMjZmZMAYmZmZmBAAYgBmxiGLbgsNgNAzAAAwMDmhB",
				"YWGzwMmZMMbzMz0MLmZMzMmBAAAAmZmZmZmZYGDAYmZmZGAAgxsNwAWCWGmADLAmxMAAMzAYYA",
				"YWGzwMmxMMbzMz0MbmZMzMGAAAAwMzMzMzMDzYAAzMzMzMAAgxsNwAWCWGmADLDwMMAAMzAYYA",
				"YWGzMmxMjhZbmZmmZzMjxMmBAAAAmZmZmZmZYGjBAjZmZGAAADMwMW0YZDktBsBYGzAAAmZghB",
				"YWGzMmxMzMMbzMz0MbGjxMmBAAAAmZmZmZmZYGjBAjZmZGAAgxsNwAWCWGmADLAmxMAAMzAMYA",
			},
			["heroTrees"] = {
				["31"] = {
					["name"] = "San'layn",
					["slug"] = "sanlayn",
				},
				["33"] = {
					["name"] = "Deathbringer",
					["slug"] = "deathbringer",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.8795, 73, nil, nil, nil, 1, 45, 9, 2, 14, 7 },
							{ 33, 0.1205, 10, nil, nil, nil, 10, 10, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.9548, 1857, 13, 1329, 23, 2, 105, 14, 3, 61, 12 },
							{ 33, 0.0452, 88, 10, 56, 14, 5, 13, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.985, 919, 13, 744, 23, 28, 66, 24, 17, 27, 23 },
							{ 33, 0.015, 14, nil, nil, nil, 10, 10, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 449, 1, 379, 22, 28, 44, 24 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.8257, 90, nil, nil, nil, 1, 44, 9 },
							{ 33, 0.1743, 19, nil, nil, nil, 27, 3, 9, 10, 16, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.9459, 2009, 7, 1448, 22, 2, 116, 13, 3, 56, 12 },
							{ 33, 0.0541, 115, 10, 59, 15, 6, 15, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9787, 963, 7, 771, 23, 16, 63, 24, 23, 42, 22 },
							{ 33, 0.0213, 21, nil, nil, nil, 10, 13, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 483, 1, 391, 23, 16, 51, 24, 23, 16, 23 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.8866, 86, nil, nil, nil, 13, 46, 9 },
							{ 33, 0.1134, 11, nil, nil, nil, 10, 8, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.9486, 2103, 7, 1544, 22, 2, 88, 14, 3, 61, 12 },
							{ 33, 0.0514, 114, 10, 66, 14, 29, 21, 19, 18, 12, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9791, 1030, 1, 826, 22, 30, 20, 24, 16, 56, 23 },
							{ 33, 0.0209, 22, nil, nil, nil, 12, 3, 18, 10, 16, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 500, 1, 405, 23, 16, 43, 24, 30, 15, 24 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.8559, 95, nil, nil, nil, 1, 53, 9, 2, 23, 8 },
							{ 33, 0.1441, 16, nil, nil, nil, 10, 13, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.9481, 2393, 7, 1742, 22, 2, 103, 14, 3, 68, 13 },
							{ 33, 0.0519, 131, 10, 83, 14, 20, 17, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.98, 1179, 1, 950, 22, 16, 59, 24, 21, 13, 24 },
							{ 33, 0.02, 24, nil, nil, nil, 20, 9, 20, 10, 12, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 575, 1, 493, 23, 16, 37, 24, 19, 21, 24 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.9029, 93, nil, nil, nil, 1, 59, 9, 2, 21, 8 },
							{ 33, 0.0971, 10, nil, nil, nil, 5, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.946, 2101, 7, 1560, 22, 2, 99, 13, 3, 57, 13 },
							{ 33, 0.054, 120, 10, 72, 14, 15, 12, 21, 20, 17, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9916, 1066, 7, 889, 23, 16, 50, 24, 26, 12, 23 },
							{ 33, 0.0084, 9, nil, nil, nil, 10, 9, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 534, 1, 454, 23, 16, 39, 24 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.8788, 87, nil, nil, nil, 22, 51, 9, 2, 17, 9 },
							{ 33, 0.1212, 12, nil, nil, nil, 10, 9, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.9519, 1920, 7, 1384, 22, 2, 87, 15, 23, 93, 23 },
							{ 33, 0.0481, 97, 10, 58, 13, 20, 14, 20, 24, 12, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9881, 994, 7, 781, 23, 16, 63, 23, 23, 47, 23 },
							{ 33, 0.0119, 12, nil, nil, nil, 10, 9, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 517, 1, 422, 23, 16, 43, 24, 19, 15, 24 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.9291, 131, 1, 79, 9, 2, 21, 8, 3, 14, 8 },
							{ 33, 0.0709, 10, nil, nil, nil, 10, 7, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.9447, 1778, 7, 1268, 22, 2, 105, 13, 16, 84, 23 },
							{ 33, 0.0553, 104, 10, 54, 14, 25, 13, 18, 6, 18, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9799, 830, 1, 673, 22, 16, 59, 24, 23, 31, 22 },
							{ 33, 0.0201, 17, nil, nil, nil, 25, 3, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 396, 1, 330, 23, 16, 36, 24, 23, 15, 22 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.898, 88, nil, nil, nil, 13, 50, 9, 2, 17, 9 },
							{ 33, 0.102, 10, nil, nil, nil, 10, 10, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.948, 2134, 7, 1561, 22, 2, 116, 13, 3, 63, 12 },
							{ 33, 0.052, 117, 10, 76, 13, 18, 14, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9832, 995, 1, 821, 22, 16, 61, 24, 19, 32, 23 },
							{ 33, 0.0168, 17, nil, nil, nil, 10, 13, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 507, 1, 414, 23, 16, 48, 24, 19, 14, 23 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.857, 899, 1, 493, 9, 2, 151, 9, 3, 85, 9 },
							{ 33, 0.143, 150, nil, nil, nil, 4, 87, 9, 5, 19, 9, 6, 14, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.9383, 18280, 7, 12776, 22, 8, 772, 19, 9, 616, 18 },
							{ 33, 0.0617, 1203, 10, 550, 13, 11, 220, 22, 12, 137, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9739, 9014, 13, 7032, 23, 2, 140, 17, 14, 554, 24 },
							{ 33, 0.0261, 242, nil, nil, nil, 11, 60, 22, 15, 40, 20, 10, 112, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 4407, 1, 3552, 23, 16, 392, 24, 17, 124, 24 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9224, 107, nil, nil, nil, 33, 58, 286406, 1, 30, 307431 },
									{ 33, 0.0776, 9, nil, nil, nil, 64, 5, 276109 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 7, nil, nil, nil, 65, 4, 242591 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.7, 7, nil, nil, nil, 33, 4, 297951 },
									{ 33, 0.3, 3, nil, nil, nil, 66, 3, 304231 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8881, 643, 1, 256, 246413, 33, 222, 205866, 2, 33, 250492 },
									{ 33, 0.1119, 81, nil, nil, nil, 35, 54, 208791, 36, 12, 168032 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.7222, 78, nil, nil, nil, 33, 37, 183898, 1, 27, 218494 },
									{ 33, 0.2778, 30, nil, nil, nil, 36, 12, 168032, 58, 18, 181820 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9528, 101, nil, nil, nil, 1, 43, 267528, 31, 35, 223934 },
									{ 33, 0.0472, 5, nil, nil, nil, 10, 5, 266681 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 1, 6, nil, nil, nil, 33, 3, 231311 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9224, 107, nil, nil, nil, 33, 58, 286406, 1, 30, 307431 },
									{ 33, 0.0776, 9, nil, nil, nil, 64, 5, 276109 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 7, nil, nil, nil, 65, 4, 242591 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.7, 7, nil, nil, nil, 33, 4, 297951 },
									{ 33, 0.3, 3, nil, nil, nil, 66, 3, 304231 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8881, 643, 1, 256, 246413, 33, 222, 205866, 2, 33, 250492 },
									{ 33, 0.1119, 81, nil, nil, nil, 35, 54, 208791, 36, 12, 168032 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.7222, 78, nil, nil, nil, 33, 37, 183898, 1, 27, 218494 },
									{ 33, 0.2778, 30, nil, nil, nil, 36, 12, 168032, 58, 18, 181820 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9528, 101, nil, nil, nil, 1, 43, 267528, 31, 35, 223934 },
									{ 33, 0.0472, 5, nil, nil, nil, 10, 5, 266681 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 1, 6, nil, nil, nil, 33, 3, 231311 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.7288, 86, nil, nil, nil, 31, 53, 261023 },
									{ 33, 0.2712, 32, nil, nil, nil, 49, 16, 333755 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 10, nil, nil, nil, 31, 10, 246553 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8107, 758, 33, 290, 223094, 1, 183, 238024, 34, 88, 231314 },
									{ 33, 0.1893, 177, nil, nil, nil, 55, 90, 271679, 45, 17, 256755, 36, 13, 266566 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.9646, 109, nil, nil, nil, 33, 51, 209442, 34, 15, 208051, 1, 23, 209568 },
									{ 33, 0.0354, 4, nil, nil, nil, 47, 4, 184654 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9275, 128, nil, nil, nil, 33, 58, 258716, 1, 28, 259640, 34, 18, 265108 },
									{ 33, 0.0725, 10, nil, nil, nil, 45, 4, 267185 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9302, 80, nil, nil, nil, 34, 18, 202812, 37, 14, 237901, 33, 29, 183602 },
									{ 33, 0.0698, 6, nil, nil, nil, 45, 3, 183079 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 4, nil, nil, nil, 1, 4, 111625 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 12, nil, nil, nil, 34, 6, 232396 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9241, 73, nil, nil, nil, 56, 44, 320659 },
									{ 33, 0.0759, 6, nil, nil, nil, 40, 6, 372070 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 8, nil, nil, nil, 57, 8, 288422 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8712, 771, 33, 348, 285996, 1, 180, 298430, 34, 71, 305424 },
									{ 33, 0.1288, 114, nil, nil, nil, 45, 13, 343355, 46, 50, 311274, 36, 13, 269293 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.9417, 113, nil, nil, nil, 33, 56, 238084, 1, 29, 267034 },
									{ 33, 0.0583, 7, nil, nil, nil, 58, 4, 236066 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.8837, 114, nil, nil, nil, 31, 61, 336785, 1, 28, 322810 },
									{ 33, 0.1163, 15, nil, nil, nil, 45, 5, 352880 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9277, 77, nil, nil, nil, 34, 17, 282665, 37, 12, 338054, 33, 26, 282840 },
									{ 33, 0.0723, 6, nil, nil, nil, 10, 6, 358480 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 8, nil, nil, nil, 1, 5, 191440 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 6, nil, nil, nil, 34, 6, 297403 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9074, 451, 31, 269, 413190, 48, 55, 585934, 59, 26, 430361 },
									{ 33, 0.0926, 46, nil, nil, nil, 60, 19, 586077, 40, 21, 515920 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 55, nil, nil, nil, 31, 45, 399948 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 59, nil, nil, nil, 31, 38, 454999, 38, 12, 448254 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8459, 1954, 1, 559, 338795, 33, 509, 319167, 34, 159, 326719 },
									{ 33, 0.1541, 356, nil, nil, nil, 44, 112, 313939, 46, 115, 326736, 10, 24, 347698 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.9298, 265, nil, nil, nil, 1, 63, 293703, 33, 85, 271948, 34, 33, 291679 },
									{ 33, 0.0702, 20, nil, nil, nil, 46, 14, 257091 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9292, 302, 1, 84, 359575, 61, 47, 364677, 33, 85, 350565 },
									{ 33, 0.0708, 23, nil, nil, nil, 44, 15, 358912 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9294, 79, nil, nil, nil, 34, 22, 279905, 33, 29, 277628, 37, 12, 265760 },
									{ 33, 0.0706, 6, nil, nil, nil, 45, 6, 286983 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 21, nil, nil, nil, 34, 5, 221131 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 9, nil, nil, nil, 34, 6, 304804 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8955, 180, nil, nil, nil, 31, 115, 254749, 51, 20, 258050 },
									{ 33, 0.1045, 21, nil, nil, nil, 49, 17, 326723 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 18, nil, nil, nil, 31, 18, 222370 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.85, 17, nil, nil, nil, 52, 14, 268499 },
									{ 33, 0.15, 3, nil, nil, nil, 53, 3, 285584 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8549, 1102, 33, 408, 230159, 1, 290, 242201, 34, 132, 245667 },
									{ 33, 0.1451, 187, nil, nil, nil, 45, 21, 264402, 10, 19, 275445, 35, 91, 270623 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 158, nil, nil, nil, 33, 78, 203001, 1, 39, 220068, 34, 21, 218347 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9162, 164, nil, nil, nil, 33, 74, 275153, 1, 41, 269734, 34, 13, 285362 },
									{ 33, 0.0838, 15, nil, nil, nil, 45, 4, 287213 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9362, 88, nil, nil, nil, 34, 24, 306739, 33, 23, 238220, 37, 12, 248101 },
									{ 33, 0.0638, 6, nil, nil, nil, 10, 3, 329101 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 16, nil, nil, nil, 33, 6, 231684 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 10, nil, nil, nil, 34, 7, 322196 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8765, 149, nil, nil, nil, 33, 109, 256311 },
									{ 33, 0.1235, 21, nil, nil, nil, 49, 17, 297797 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 24, nil, nil, nil, 33, 21, 241379 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 13, nil, nil, nil, 52, 8, 267767 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8576, 1102, 33, 413, 206264, 1, 296, 211707, 34, 128, 218927 },
									{ 33, 0.1424, 183, nil, nil, nil, 45, 23, 241356, 10, 16, 245238, 46, 92, 205030 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.9005, 181, nil, nil, nil, 33, 72, 174419, 1, 51, 194310, 34, 19, 196442 },
									{ 33, 0.0995, 20, nil, nil, nil, 46, 13, 187129 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9439, 185, nil, nil, nil, 33, 73, 238701, 1, 51, 230785, 34, 21, 241917 },
									{ 33, 0.0561, 11, nil, nil, nil, 36, 5, 245084 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8819, 112, nil, nil, nil, 34, 26, 227179, 33, 31, 204479, 1, 22, 230449 },
									{ 33, 0.1181, 15, nil, nil, nil, 10, 9, 233038 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 14, nil, nil, nil, 34, 6, 170925 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 13, nil, nil, nil, 34, 10, 235158 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9072, 469, 31, 262, 230471, 1, 35, 252847, 48, 56, 282798 },
									{ 33, 0.0928, 48, nil, nil, nil, 32, 18, 281361, 49, 26, 284838 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 62, nil, nil, nil, 31, 50, 222260 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.873, 55, nil, nil, nil, 33, 40, 249210 },
									{ 33, 0.127, 8, nil, nil, nil, 32, 8, 278088 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8763, 1601, 1, 434, 224167, 33, 557, 216260, 34, 184, 228357 },
									{ 33, 0.1237, 226, nil, nil, nil, 50, 35, 243610, 10, 24, 237615, 45, 23, 256425 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.912, 228, 33, 110, 197244, 1, 57, 208881, 34, 32, 208078 },
									{ 33, 0.088, 22, nil, nil, nil, 46, 12, 168635 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9483, 275, 1, 82, 239605, 33, 103, 251902, 34, 36, 249788 },
									{ 33, 0.0517, 15, nil, nil, nil, 10, 5, 261057 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9, 99, nil, nil, nil, 34, 26, 226055, 1, 19, 182367, 33, 27, 202638 },
									{ 33, 0.1, 11, nil, nil, nil, 10, 4, 198175 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 11, nil, nil, nil, 1, 4, 165778 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 5, nil, nil, nil, 34, 5, 229767 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9501, 648, 31, 290, 573423, 38, 55, 566186, 62, 81, 549919 },
									{ 33, 0.0499, 34, nil, nil, nil, 60, 18, 596571 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 85, nil, nil, nil, 31, 48, 541599, 62, 18, 540897, 39, 12, 558272 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9439, 101, nil, nil, nil, 31, 53, 588198, 38, 14, 585035, 48, 24, 590024 },
									{ 33, 0.0561, 6, nil, nil, nil, 32, 6, 591885 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8583, 1920, 1, 548, 451042, 33, 482, 449832, 34, 161, 448618 },
									{ 33, 0.1417, 317, nil, nil, nil, 63, 58, 425170, 46, 133, 457858, 10, 27, 480843 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.914, 255, nil, nil, nil, 1, 73, 432518, 61, 31, 435783, 34, 25, 423319 },
									{ 33, 0.086, 24, nil, nil, nil, 46, 13, 401515 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9012, 292, 1, 92, 471530, 61, 44, 495614, 33, 74, 464307 },
									{ 33, 0.0988, 32, nil, nil, nil, 10, 8, 481102, 46, 12, 488884 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8846, 69, nil, nil, nil, 34, 23, 359043, 33, 21, 385512, 37, 12, 387969 },
									{ 33, 0.1154, 9, nil, nil, nil, 45, 6, 326394 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 9, nil, nil, nil, 34, 5, 295691 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 8, nil, nil, nil, 34, 5, 371039 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9052, 210, nil, nil, nil, 31, 139, 239798 },
									{ 33, 0.0948, 22, nil, nil, nil, 49, 18, 263771 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 28, nil, nil, nil, 31, 25, 201091 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.7857, 22, nil, nil, nil, 54, 16, 261938 },
									{ 33, 0.2143, 6, nil, nil, nil, 53, 3, 261839 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8631, 1097, 33, 417, 195810, 1, 287, 203794, 34, 115, 206194 },
									{ 33, 0.1369, 174, nil, nil, nil, 45, 22, 240787, 10, 16, 206888, 46, 80, 179330 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.7682, 169, nil, nil, nil, 33, 90, 155681, 1, 34, 177498, 34, 12, 183371 },
									{ 33, 0.2318, 51, nil, nil, nil, 46, 33, 139871 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9425, 164, nil, nil, nil, 1, 45, 222434, 31, 64, 230057, 34, 23, 234134 },
									{ 33, 0.0575, 10, nil, nil, nil, 45, 6, 255336 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9263, 88, nil, nil, nil, 34, 20, 167564, 37, 15, 225045, 33, 28, 154553 },
									{ 33, 0.0737, 7, nil, nil, nil, 4, 7, 237274 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 15, nil, nil, nil, 1, 5, 111262 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 11, nil, nil, nil, 34, 5, 205700 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8976, 2979, 31, 1574, 244224, 38, 144, 260934, 39, 420, 304455 },
									{ 33, 0.1024, 340, nil, nil, nil, 40, 171, 263126, 32, 77, 281361, 41, 31, 255897 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.9883, 506, nil, nil, nil, 31, 334, 225509, 42, 40, 211196, 38, 22, 232841 },
									{ 33, 0.0117, 6, nil, nil, nil, 43, 6, 235907 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9146, 439, nil, nil, nil, 31, 242, 270489, 38, 41, 277532, 39, 74, 281101 },
									{ 33, 0.0854, 41, nil, nil, nil, 32, 15, 280836, 40, 18, 262823 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8373, 11444, 1, 3010, 226940, 33, 3725, 209146, 34, 1115, 219992 },
									{ 33, 0.1627, 2223, nil, nil, nil, 44, 571, 242658, 45, 180, 240310, 10, 147, 238442 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.8686, 1897, 33, 709, 185284, 1, 481, 199593, 34, 175, 195924 },
									{ 33, 0.1314, 287, nil, nil, nil, 46, 176, 167135, 47, 46, 136886, 10, 20, 191692 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.8598, 2049, 1, 560, 240310, 33, 711, 245947, 34, 202, 250599 },
									{ 33, 0.1402, 334, nil, nil, nil, 44, 65, 290867, 45, 33, 255678, 10, 32, 249316 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8782, 800, 34, 188, 202951, 33, 239, 193183, 37, 104, 213684 },
									{ 33, 0.1218, 111, nil, nil, nil, 45, 28, 220290, 10, 45, 207531, 27, 13, 176153 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 148, nil, nil, nil, 34, 32, 188027, 1, 30, 111407, 33, 53, 136790 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.931, 135, nil, nil, nil, 34, 50, 235663, 37, 18, 233048, 33, 32, 242361 },
									{ 33, 0.069, 10, nil, nil, nil, 4, 6, 225802 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.7027, 26, nil, nil, nil, 31, 19, 286183 },
									{ 33, 0.2973, 11, nil, nil, nil, 32, 11, 375249 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 3, nil, nil, nil, 32, 3, 370198 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8944, 1431, 1, 563, 250073, 33, 358, 235320, 34, 106, 254877 },
									{ 33, 0.1056, 169, nil, nil, nil, 35, 91, 257150, 10, 19, 259030, 36, 13, 226953 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.9353, 188, 1, 79, 221331, 33, 59, 197444, 2, 14, 224958 },
									{ 33, 0.0647, 13, nil, nil, nil, 36, 7, 225801 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9457, 209, 1, 108, 266069, 33, 61, 265079, 34, 12, 267721 },
									{ 33, 0.0543, 12, nil, nil, nil, 10, 5, 270430 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 1, 12, nil, nil, nil, 37, 5, 218556 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.7027, 26, nil, nil, nil, 31, 19, 286183 },
									{ 33, 0.2973, 11, nil, nil, nil, 32, 11, 375249 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 3, nil, nil, nil, 32, 3, 370198 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8944, 1431, 1, 563, 250073, 33, 358, 235320, 34, 106, 254877 },
									{ 33, 0.1056, 169, nil, nil, nil, 35, 91, 257150, 10, 19, 259030, 36, 13, 226953 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.9353, 188, 1, 79, 221331, 33, 59, 197444, 2, 14, 224958 },
									{ 33, 0.0647, 13, nil, nil, nil, 36, 7, 225801 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9457, 209, 1, 108, 266069, 33, 61, 265079, 34, 12, 267721 },
									{ 33, 0.0543, 12, nil, nil, nil, 10, 5, 270430 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 1, 12, nil, nil, nil, 37, 5, 218556 },
								},
							},
						},
					},
				},
			},
		},
		["251"] = {
			["prefix"] = "CsPAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"MAzMMjZAz2MzMzMLzMjMjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBYmBD",
				"MAzMjZmZAz2MzMzMLmZkZMmZmZGYMzwMzMjZAAAAAAAAAYMbDMgFwywEyYBzMMzAzAYYmBYGYA",
				"MDYmZMzMzYY2mZmZmZxMjMjxYYMGMzMzMzMzMDAAAAAAAAAjZbgBsAWGmQGLYmxMzADADzMAAD",
				"MAzMjZMDY2mZmZmZZmZ0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MDYmhZmZGDz2MzMzMLmZ0MjxYYMGMzMzMzMzMDAAAAAAAAAjZbgBsAWGmQGLYmxMzADADzMAAD",
				"MDYmZMzMzYY2mZmZmZxMjMjxYYMGMzMzMzMzMDAAAAAAAAAgNzihBGY20QDbYmxMzADADAzMAD",
				"MDwMjZMDY2mZmZmZZmZkZMGDzMGMjZmZmZmZAAAAAAAAAAsZWMMwAzmGaYDzMmZGYAYAYmZmBD",
				"MAzMMjZAz2MzMzMLzMjmZMGDzMzAzMzMzMzMDAAAAAAAAAjZbgBsAWGmQGLYmxMzADADzMAzAD",
				"MAzMMjxYY2mZmZmZbmZ0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MAzMjZMDY2mZmZmZbmZ0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MAzMjZMGDzyMzMzMLzY0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MAzMMjZYY2mZmZmZbmZ0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MAzMMjZYYWmZmZmZbmZ0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MAzMMjZAz2MzMzMLzMjmZMGDzMGMzMzMzMzMDAAAAAAAAAjZbgBsAWGmQGLYmxMzADADzMAmBD",
				"MAzMMjxYY2mZmZmZZmZ0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MAzMjZMGDzyMzMzMbzMjMjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MAzMjZMGDzyMzMzMbzY0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MAmZMjZAz2MzMzMLzMjMjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBYmBD",
				"MAzMjZMGDz2MzMzMLzY0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MAzMjZMGDz2MzMzMbmZ0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBwAD",
				"MAzMMjxYYWmZmZmZbmZ0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MAzMMjxMDzyMzMzMbzY0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MAzMMjxMzYWmZmZmZbGjMjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"YAzMMjZMDzmZmZmZxMjmZMGmZGGPwMmZmZmZmZAAAAAAAAAAsZ2MMwAzmGaYDzMzMzAAYAYmZGYA",
				"MAzMjZMDYWmZmZmZbmZ0MjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBgBD",
				"MAzMMjZYY2mZmZmZZmZkZMGDzMGMzMzMzMzMDAAAAAAAAAjZbgBsAWGmQGLYmxMzADADzMAmBD",
				"MAmZYMjBzyMzMzMLzMjMjZGDzMGMzMzMzMzMDAAAAAAAAAjZbgBsAWGmQGLYmxMzADADzMAmBD",
				"MDwMjZmZGDz2MzMzMLmZmMjxYYmxgZMzMzMzMDAAAAAAAAAjZbgBsAWGmQGLYmxMzADADzMAAD",
				"MDwMjZmZGDz2MzMzMLmZmMjxYYmxgZMzMzMzMDAAAAAAAAAgNzihBGY20QDbYmxMzADADAzMAD",
				"MDwMjZMGDz2MzMzMLzMjMjxYYMGMzMzMzMzMDAAAAAAAAAjZbgBsAWGmQGLYmxMzADADzMAmBD",
				"MAzMMjxYY2mZmZmxMzoZGjxwMjBzMzMzMzMzAAAAAAAAAwY2GYALglhJkxCmZMzMwAwwMDwMwA",
				"MDwMjZMDY2mZmZmZZmZkZMmZYGGPgZGMzMzMDAAAAAAAAAjZbgBsAWGmQGLYmxMzAzAYYmBYmBD",
				"MAmZMjZAz2MzMzMLzMjMjxYYmxgZmZmZmZmZAAAAAAAAAAsZWMMwAzmGaYDzMmZGYAYAYmZmBD",
				"MDYmZMjxYY2mZmZmZzMjmZwYYMGMzMzMzMzMDAAAAAAAAAgFzihBGY20QDbYmxMzADADAzMzAD",
				"MAmZMjZAz2MzMzMbzMjmZMGDzMGMzMzMzMzMDAAAAAAAAAjZbgBsAWGmQGLYmxMzADADzMAmBD",
				"MAmZMjZAz2MzMzMbzMjMjxYYmxgZmZmZmZmZAAAAAAAAAYMbDMgFwywEyYBzMmZGYAYYmBYmBD",
				"MAzMjZMDY2mZmZmZZmZkZMGDzMGMzMzMzMzMDAAAAAAAAAjZbgBsAWGmQGLYmxMzADADzMAmBD",
				"MAmZMjxYY2mZmZmZZmZkZMGDzMGMzMzMzMzMDAAAAAAAAAjZbgBsAWGmQGLYmxMzADADzMAjBD",
				"8AAzMMzMGDz2MzMzMMzMNzYMjZGDegZMmZmZmZGAAAAAAAAAAbmFDDMwsphG2wMzMzMwAwAwMjBG",
			},
			["heroTrees"] = {
				["32"] = {
					["name"] = "Rider of the Apocalypse",
					["slug"] = "rider-of-the-apocalypse",
				},
				["33"] = {
					["name"] = "Deathbringer",
					["slug"] = "deathbringer",
				},
			},
			["weaponConfigOrder"] = {
				"all",
				"1",
				"3",
			},
			["weaponConfigs"] = {
				["1"] = {
					["label"] = "1H Dual Wield",
					["shape"] = "dual-wield",
				},
				["3"] = {
					["label"] = "2H",
					["shape"] = "two-hand",
				},
			},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["1"] = {
							{ 33, 1, 64, nil, nil, nil, 1, 64, 9 },
						},
						["3"] = {
							{ 33, 1, 21, nil, nil, nil, 1, 21, 9 },
						},
						["all"] = {
							{ 33, 1, 91, nil, nil, nil, 1, 91, 9 },
						},
					},
					["10-99"] = {
						["1"] = {
							{ 33, 1, 900, 9, 889, 18 },
						},
						["3"] = {
							{ 33, 1, 82, nil, nil, nil, 22, 78, 17 },
						},
						["all"] = {
							{ 33, 1, 1001, 9, 986, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 33, 1, 359, 9, 359, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 33, 1, 77, nil, nil, nil, 23, 77, 24 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["1"] = {
							{ 33, 1, 40, nil, nil, nil, 1, 37, 9 },
						},
						["3"] = {
							{ 33, 1, 19, nil, nil, nil, 1, 19, 9 },
						},
						["all"] = {
							{ 33, 1, 66, nil, nil, nil, 1, 63, 9 },
						},
					},
					["10-99"] = {
						["1"] = {
							{ 33, 1, 1007, 9, 992, 19 },
						},
						["3"] = {
							{ 33, 1, 106, nil, nil, nil, 20, 99, 13 },
						},
						["all"] = {
							{ 33, 1, 1154, 9, 1131, 19 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 33, 1, 412, 9, 412, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 33, 1, 120, nil, nil, nil, 21, 120, 23 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["1"] = {
							{ 33, 1, 52, nil, nil, nil, 10, 52, 9 },
						},
						["3"] = {
							{ 33, 1, 10, nil, nil, nil, 1, 10, 7 },
						},
						["all"] = {
							{ 33, 1, 74, nil, nil, nil, 9, 74, 9 },
						},
					},
					["10-99"] = {
						["1"] = {
							{ 33, 0.9972, 1076, 9, 1064, 19 },
							{ 32, 0.0028, 3, nil, nil, nil, 24, 3, 12 },
						},
						["3"] = {
							{ 33, 1, 88, nil, nil, nil, 17, 82, 14 },
						},
						["all"] = {
							{ 33, 0.9975, 1216, 9, 1190, 19 },
							{ 32, 0.0025, 3, nil, nil, nil, 24, 3, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 33, 1, 454, nil, nil, nil, 25, 454, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 33, 1, 137, nil, nil, nil, 25, 137, 23 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["1"] = {
							{ 33, 1, 36, nil, nil, nil, 10, 36, 9 },
						},
						["3"] = {
							{ 33, 1, 14, nil, nil, nil, 1, 14, 8 },
						},
						["all"] = {
							{ 33, 1, 54, nil, nil, nil, 10, 54, 9 },
						},
					},
					["10-99"] = {
						["1"] = {
							{ 33, 1, 1132, 9, 1114, 19 },
						},
						["3"] = {
							{ 33, 1, 98, 1, 93, 12 },
						},
						["all"] = {
							{ 33, 1, 1286, 15, 1261, 19 },
						},
					},
					["15-99"] = {
						["1"] = {
							{ 33, 1, 439, 9, 439, 20 },
						},
						["3"] = {
							{ 33, 1, 3, nil, nil, nil, 1, 3, 16 },
						},
						["all"] = {
							{ 33, 1, 450, 9, 450, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 33, 1, 144, nil, nil, nil, 16, 144, 25 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["1"] = {
							{ 33, 1, 38, nil, nil, nil, 9, 38, 9 },
						},
						["3"] = {
							{ 33, 1, 9, nil, nil, nil, 1, 9, 8 },
						},
						["all"] = {
							{ 33, 1, 51, nil, nil, nil, 9, 51, 9 },
						},
					},
					["10-99"] = {
						["1"] = {
							{ 33, 1, 899, 9, 893, 19 },
						},
						["3"] = {
							{ 33, 1, 71, nil, nil, nil, 17, 68, 13 },
						},
						["all"] = {
							{ 33, 1, 1006, 9, 991, 19 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 33, 1, 363, 10, 363, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 33, 1, 114, nil, nil, nil, 17, 114, 23 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["1"] = {
							{ 33, 1, 39, nil, nil, nil, 1, 36, 9 },
						},
						["3"] = {
							{ 33, 1, 16, nil, nil, nil, 10, 16, 9 },
						},
						["all"] = {
							{ 33, 1, 59, nil, nil, nil, 10, 56, 9 },
						},
					},
					["10-99"] = {
						["1"] = {
							{ 33, 1, 953, 17, 946, 19 },
						},
						["3"] = {
							{ 33, 1, 113, nil, nil, nil, 15, 98, 17 },
						},
						["all"] = {
							{ 33, 1, 1120, 10, 1087, 18, 3, 13, 12 },
						},
					},
					["15-99"] = {
						["1"] = {
							{ 33, 1, 400, 9, 400, 20 },
						},
						["3"] = {
							{ 33, 1, 3, nil, nil, nil, 1, 3, 18 },
						},
						["all"] = {
							{ 33, 1, 418, 9, 418, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 33, 1, 147, nil, nil, nil, 11, 147, 24 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["1"] = {
							{ 33, 1, 49, nil, nil, nil, 9, 49, 9 },
						},
						["3"] = {
							{ 33, 1, 10, nil, nil, nil, 1, 10, 8 },
						},
						["all"] = {
							{ 33, 1, 70, nil, nil, nil, 18, 63, 9 },
						},
					},
					["10-99"] = {
						["1"] = {
							{ 33, 1, 942, 9, 929, 18 },
						},
						["3"] = {
							{ 33, 1, 95, nil, nil, nil, 17, 92, 14 },
						},
						["all"] = {
							{ 33, 1, 1066, 9, 1048, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 33, 1, 369, nil, nil, nil, 19, 369, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 33, 1, 98, nil, nil, nil, 17, 98, 23 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["1"] = {
							{ 33, 1, 47, nil, nil, nil, 1, 47, 9 },
						},
						["3"] = {
							{ 33, 1, 18, nil, nil, nil, 1, 18, 9 },
						},
						["all"] = {
							{ 33, 1, 78, nil, nil, nil, 1, 78, 9 },
						},
					},
					["10-99"] = {
						["1"] = {
							{ 33, 1, 1055, 9, 1045, 18 },
						},
						["3"] = {
							{ 33, 1, 93, nil, nil, nil, 12, 84, 15 },
						},
						["all"] = {
							{ 33, 1, 1198, 9, 1168, 18, 3, 12, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 33, 1, 436, nil, nil, nil, 11, 436, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 33, 1, 130, nil, nil, nil, 13, 130, 23 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["1"] = {
							{ 33, 1, 453, 1, 428, 9, 3, 12, 9 },
						},
						["3"] = {
							{ 33, 1, 154, 1, 144, 9 },
						},
						["all"] = {
							{ 33, 1, 658, 1, 620, 9, 2, 15, 9, 3, 14, 9 },
						},
					},
					["10-99"] = {
						["1"] = {
							{ 33, 0.9984, 9014, 4, 8883, 19, 5, 61, 21 },
							{ 32, 0.0016, 14, nil, nil, nil, 7, 6, 14 },
						},
						["3"] = {
							{ 33, 1, 939, 1, 850, 12, 8, 28, 15, 3, 16, 13 },
						},
						["all"] = {
							{ 33, 0.9974, 10188, 4, 9944, 19, 5, 77, 21 },
							{ 32, 0.0026, 27, nil, nil, nil, 6, 6, 12, 7, 12, 10 },
						},
					},
					["15-99"] = {
						["1"] = {
							{ 33, 1, 3920, 9, 3908, 20 },
						},
						["3"] = {
							{ 33, 1, 28, nil, nil, nil, 10, 28, 18 },
						},
						["all"] = {
							{ 33, 1, 3993, 9, 3981, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 33, 1, 1371, nil, nil, nil, 11, 1371, 24 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 93, nil, nil, nil, 38, 93, 273928 },
								},
								["3"] = {
									{ 33, 1, 5, nil, nil, nil, 18, 5, 302046 },
								},
								["all"] = {
									{ 33, 1, 100, nil, nil, nil, 18, 100, 300447 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 13, nil, nil, nil, 38, 13, 258083 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 12, nil, nil, nil, 36, 12, 294534 },
								},
								["3"] = {
									{ 33, 1, 3, nil, nil, nil, 18, 3, 305774 },
								},
								["all"] = {
									{ 33, 1, 15, nil, nil, nil, 36, 15, 294534 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9928, 1096, 18, 1057, 223386, 28, 27, 244242 },
									{ 32, 0.0072, 8, nil, nil, nil, 29, 8, 258989 },
								},
								["3"] = {
									{ 33, 0.9872, 232, 18, 218, 245982 },
									{ 32, 0.0128, 3, nil, nil, nil, 39, 3, 266852 },
								},
								["all"] = {
									{ 33, 0.991, 1432, 18, 1367, 231419, 28, 36, 245523 },
									{ 32, 0.009, 13, nil, nil, nil, 29, 10, 258989 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 1, 176, 18, 171, 189744 },
								},
								["3"] = {
									{ 33, 1, 37, nil, nil, nil, 18, 37, 198794 },
								},
								["all"] = {
									{ 33, 1, 238, 18, 232, 190192 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 151, nil, nil, nil, 18, 148, 224863 },
								},
								["3"] = {
									{ 33, 1, 43, nil, nil, nil, 18, 40, 279306 },
								},
								["all"] = {
									{ 33, 1, 207, 18, 201, 256797 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 33, 1, 3, nil, nil, nil, 18, 3, 270783 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 93, nil, nil, nil, 38, 93, 273928 },
								},
								["3"] = {
									{ 33, 1, 5, nil, nil, nil, 18, 5, 302046 },
								},
								["all"] = {
									{ 33, 1, 100, nil, nil, nil, 18, 100, 300447 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 13, nil, nil, nil, 38, 13, 258083 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 12, nil, nil, nil, 36, 12, 294534 },
								},
								["3"] = {
									{ 33, 1, 3, nil, nil, nil, 18, 3, 305774 },
								},
								["all"] = {
									{ 33, 1, 15, nil, nil, nil, 36, 15, 294534 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9928, 1096, 18, 1057, 223386, 28, 27, 244242 },
									{ 32, 0.0072, 8, nil, nil, nil, 29, 8, 258989 },
								},
								["3"] = {
									{ 33, 0.9872, 232, 18, 218, 245982 },
									{ 32, 0.0128, 3, nil, nil, nil, 39, 3, 266852 },
								},
								["all"] = {
									{ 33, 0.991, 1432, 18, 1367, 231419, 28, 36, 245523 },
									{ 32, 0.009, 13, nil, nil, nil, 29, 10, 258989 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 1, 176, 18, 171, 189744 },
								},
								["3"] = {
									{ 33, 1, 37, nil, nil, nil, 18, 37, 198794 },
								},
								["all"] = {
									{ 33, 1, 238, 18, 232, 190192 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 151, nil, nil, nil, 18, 148, 224863 },
								},
								["3"] = {
									{ 33, 1, 43, nil, nil, nil, 18, 40, 279306 },
								},
								["all"] = {
									{ 33, 1, 207, 18, 201, 256797 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 33, 1, 3, nil, nil, nil, 18, 3, 270783 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 184, nil, nil, nil, 18, 184, 266349 },
								},
								["3"] = {
									{ 33, 1, 4, nil, nil, nil, 18, 4, 272871 },
								},
								["all"] = {
									{ 33, 1, 203, nil, nil, nil, 18, 203, 266134 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 22, nil, nil, nil, 18, 22, 259268 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 24, nil, nil, nil, 18, 24, 277592 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9832, 1348, 18, 1304, 223840, 28, 30, 235917 },
									{ 32, 0.0168, 23, nil, nil, nil, 29, 18, 261643 },
								},
								["3"] = {
									{ 33, 1, 275, 18, 253, 238009, 28, 14, 253260 },
								},
								["all"] = {
									{ 33, 0.9841, 1728, 18, 1650, 225862, 28, 45, 241540 },
									{ 32, 0.0159, 28, nil, nil, nil, 29, 20, 240706 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 1, 206, 18, 201, 199683 },
								},
								["3"] = {
									{ 33, 1, 24, nil, nil, nil, 18, 24, 197754 },
								},
								["all"] = {
									{ 33, 0.9882, 251, 18, 245, 199001 },
									{ 32, 0.0118, 3, nil, nil, nil, 29, 3, 213622 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 0.983, 173, 18, 169, 262488 },
									{ 32, 0.017, 3, nil, nil, nil, 33, 3, 260621 },
								},
								["3"] = {
									{ 33, 1, 35, nil, nil, nil, 18, 35, 261268 },
								},
								["all"] = {
									{ 33, 0.9873, 233, 18, 227, 261797 },
									{ 32, 0.0127, 3, nil, nil, nil, 33, 3, 260621 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 58, nil, nil, nil, 18, 49, 157838 },
								},
								["3"] = {
									{ 33, 1, 27, nil, nil, nil, 1, 19, 255536 },
								},
								["all"] = {
									{ 33, 0.9579, 91, nil, nil, nil, 18, 73, 172289 },
									{ 32, 0.0421, 4, nil, nil, nil, 7, 4, 221193 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 7, nil, nil, nil, 18, 7, 131877 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 6, nil, nil, nil, 18, 6, 260680 },
								},
								["3"] = {
									{ 33, 1, 4, nil, nil, nil, 1, 4, 226489 },
								},
								["all"] = {
									{ 33, 1, 12, nil, nil, nil, 18, 12, 260680 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 33, 1, 141, nil, nil, nil, 37, 141, 315167 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 9, nil, nil, nil, 9, 9, 288801 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 12, nil, nil, nil, 37, 12, 324722 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9891, 1364, 18, 1314, 292322, 28, 39, 302508 },
									{ 32, 0.0109, 15, nil, nil, nil, 29, 10, 276005 },
								},
								["3"] = {
									{ 33, 1, 271, 18, 254, 302315, 28, 14, 350580 },
								},
								["all"] = {
									{ 33, 0.9893, 1765, 18, 1685, 293373, 28, 57, 307865 },
									{ 32, 0.0107, 19, nil, nil, nil, 29, 14, 276005 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 0.9874, 235, 18, 224, 260874 },
									{ 32, 0.0126, 3, nil, nil, nil, 33, 3, 267527 },
								},
								["3"] = {
									{ 33, 1, 40, nil, nil, nil, 18, 40, 261630 },
								},
								["all"] = {
									{ 33, 0.99, 297, 18, 286, 261051 },
									{ 32, 0.01, 3, nil, nil, nil, 33, 3, 267527 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 174, 18, 169, 341541 },
								},
								["3"] = {
									{ 33, 1, 56, nil, nil, nil, 18, 50, 353001 },
								},
								["all"] = {
									{ 33, 1, 254, 18, 243, 343846 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9538, 62, nil, nil, nil, 18, 54, 241404 },
									{ 32, 0.0462, 3, nil, nil, nil, 7, 3, 293966 },
								},
								["3"] = {
									{ 33, 1, 24, nil, nil, nil, 1, 19, 376777 },
								},
								["all"] = {
									{ 33, 0.95, 95, nil, nil, nil, 18, 77, 247124, 28, 12, 252498 },
									{ 32, 0.05, 5, nil, nil, nil, 7, 5, 208522 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 15, nil, nil, nil, 18, 12, 211676 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 8, nil, nil, nil, 18, 8, 313535 },
								},
								["3"] = {
									{ 33, 1, 3, nil, nil, nil, 1, 3, 291553 },
								},
								["all"] = {
									{ 33, 1, 13, nil, nil, nil, 18, 13, 311299 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 481, 18, 481, 425877 },
								},
								["3"] = {
									{ 33, 1, 7, nil, nil, nil, 18, 7, 496237 },
								},
								["all"] = {
									{ 33, 1, 510, 18, 510, 428262 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 45, nil, nil, nil, 18, 45, 395482 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 65, nil, nil, nil, 18, 65, 450558 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9925, 3585, 18, 3457, 320511, 28, 98, 329896 },
									{ 32, 0.0075, 27, nil, nil, nil, 7, 21, 364511 },
								},
								["3"] = {
									{ 33, 0.9908, 750, 18, 698, 333344, 28, 29, 357255 },
									{ 32, 0.0092, 7, nil, nil, nil, 7, 7, 325035 },
								},
								["all"] = {
									{ 33, 0.9912, 4515, 18, 4330, 324936, 28, 130, 336391 },
									{ 32, 0.0088, 40, nil, nil, nil, 7, 30, 341868 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 1, 676, 18, 661, 278817, 28, 15, 297234 },
								},
								["3"] = {
									{ 33, 0.97, 97, nil, nil, nil, 18, 97, 295506 },
									{ 32, 0.03, 3, nil, nil, nil, 7, 3, 316094 },
								},
								["all"] = {
									{ 33, 0.9952, 821, 18, 804, 283460, 28, 17, 299591 },
									{ 32, 0.0048, 4, nil, nil, nil, 7, 4, 318463 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 612, 18, 588, 360283, 28, 24, 359793 },
								},
								["3"] = {
									{ 33, 1, 130, 18, 121, 361323 },
								},
								["all"] = {
									{ 33, 0.9962, 787, 18, 753, 360584, 28, 30, 359607 },
									{ 32, 0.0038, 3, nil, nil, nil, 29, 3, 360969 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 70, nil, nil, nil, 18, 65, 295074 },
								},
								["3"] = {
									{ 33, 1, 25, nil, nil, nil, 1, 17, 313521 },
								},
								["all"] = {
									{ 33, 1, 98, 18, 83, 297160 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 10, nil, nil, nil, 18, 7, 253826 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 13, nil, nil, nil, 18, 13, 309064 },
								},
								["3"] = {
									{ 33, 1, 4, nil, nil, nil, 1, 4, 311823 },
								},
								["all"] = {
									{ 33, 1, 19, nil, nil, nil, 18, 19, 308725 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 327, 18, 327, 269931 },
								},
								["3"] = {
									{ 33, 1, 10, nil, nil, nil, 18, 10, 251097 },
								},
								["all"] = {
									{ 33, 1, 357, 18, 357, 267172 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 33, nil, nil, nil, 18, 33, 239334 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 39, nil, nil, nil, 35, 39, 259473 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9866, 2056, 18, 1985, 236491, 28, 45, 243289 },
									{ 32, 0.0134, 28, nil, nil, nil, 29, 22, 229227 },
								},
								["3"] = {
									{ 33, 0.9901, 399, 18, 371, 246262, 28, 12, 285813 },
									{ 32, 0.0099, 4, nil, nil, nil, 29, 4, 268905 },
								},
								["all"] = {
									{ 33, 0.9851, 2577, 18, 2466, 239002, 28, 59, 243289, 32, 14, 284277 },
									{ 32, 0.0149, 39, nil, nil, nil, 29, 29, 236670 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 0.991, 331, 18, 324, 203987 },
									{ 32, 0.009, 3, nil, nil, nil, 29, 3, 205015 },
								},
								["3"] = {
									{ 33, 1, 46, nil, nil, nil, 18, 46, 216888 },
								},
								["all"] = {
									{ 33, 0.9925, 395, 18, 387, 205025 },
									{ 32, 0.0075, 3, nil, nil, nil, 29, 3, 205015 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 0.9857, 276, 18, 265, 278619 },
									{ 32, 0.0143, 4, nil, nil, nil, 29, 4, 290119 },
								},
								["3"] = {
									{ 33, 1, 65, nil, nil, nil, 18, 65, 286508 },
								},
								["all"] = {
									{ 33, 0.9845, 381, 18, 366, 279769, 28, 15, 279864 },
									{ 32, 0.0155, 6, nil, nil, nil, 29, 6, 289733 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9634, 79, nil, nil, nil, 18, 64, 315392 },
									{ 32, 0.0366, 3, nil, nil, nil, 7, 3, 368280 },
								},
								["3"] = {
									{ 33, 1, 28, nil, nil, nil, 18, 21, 286266 },
								},
								["all"] = {
									{ 33, 0.9669, 117, nil, nil, nil, 18, 92, 307216 },
									{ 32, 0.0331, 4, nil, nil, nil, 7, 4, 326725 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 1, 9, nil, nil, nil, 18, 9, 273569 },
								},
								["3"] = {
									{ 33, 1, 7, nil, nil, nil, 1, 7, 236992 },
								},
								["all"] = {
									{ 33, 1, 18, nil, nil, nil, 18, 18, 256553 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 12, nil, nil, nil, 18, 12, 318394 },
								},
								["3"] = {
									{ 33, 1, 3, nil, nil, nil, 18, 3, 316416 },
								},
								["all"] = {
									{ 33, 1, 22, nil, nil, nil, 18, 15, 316570 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 276, 18, 276, 267972 },
								},
								["3"] = {
									{ 33, 1, 9, nil, nil, nil, 18, 9, 253164 },
								},
								["all"] = {
									{ 33, 1, 308, 18, 308, 264633 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 38, nil, nil, nil, 18, 38, 249062 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 24, nil, nil, nil, 18, 24, 269434 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9866, 1986, 18, 1911, 205099, 28, 51, 223778 },
									{ 32, 0.0134, 27, nil, nil, nil, 29, 21, 202216 },
								},
								["3"] = {
									{ 33, 0.9926, 405, 18, 382, 217948, 28, 14, 227955 },
									{ 32, 0.0074, 3, nil, nil, nil, 29, 3, 249367 },
								},
								["all"] = {
									{ 33, 0.9856, 2527, 18, 2413, 206307, 28, 66, 224703 },
									{ 32, 0.0144, 37, nil, nil, nil, 29, 27, 205975 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 0.9897, 384, 18, 371, 178568 },
									{ 32, 0.0103, 4, nil, nil, nil, 29, 4, 196754 },
								},
								["3"] = {
									{ 33, 1, 57, nil, nil, nil, 18, 57, 190101 },
								},
								["all"] = {
									{ 33, 0.9853, 469, 18, 455, 179688 },
									{ 32, 0.0147, 7, nil, nil, nil, 29, 7, 196754 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 292, 18, 280, 239698, 28, 12, 246031 },
								},
								["3"] = {
									{ 33, 1, 79, nil, nil, nil, 18, 74, 241476 },
								},
								["all"] = {
									{ 33, 0.9899, 392, 18, 375, 239871, 28, 17, 244338 },
									{ 32, 0.0101, 4, nil, nil, nil, 7, 4, 221081 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9639, 80, nil, nil, nil, 18, 70, 195536 },
									{ 32, 0.0361, 3, nil, nil, nil, 7, 3, 185369 },
								},
								["3"] = {
									{ 33, 1, 33, nil, nil, nil, 18, 24, 214177 },
								},
								["all"] = {
									{ 33, 0.9444, 119, 18, 98, 197288, 28, 13, 171382 },
									{ 32, 0.0556, 7, nil, nil, nil, 7, 4, 191218 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 29, nil, nil, nil, 18, 24, 184028 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 3, nil, nil, nil, 18, 3, 243604 },
								},
								["3"] = {
									{ 33, 1, 8, nil, nil, nil, 1, 8, 224960 },
								},
								["all"] = {
									{ 33, 1, 15, nil, nil, nil, 18, 12, 236150 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 780, 18, 776, 243971 },
								},
								["3"] = {
									{ 33, 1, 15, nil, nil, nil, 18, 15, 269709 },
								},
								["all"] = {
									{ 33, 1, 821, 18, 817, 245949 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 96, nil, nil, nil, 18, 96, 225823 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 111, nil, nil, nil, 18, 111, 247022 },
								},
								["3"] = {
									{ 33, 1, 3, nil, nil, nil, 18, 3, 269709 },
								},
								["all"] = {
									{ 33, 1, 116, nil, nil, nil, 18, 116, 252376 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.99, 2971, 18, 2846, 218288, 28, 91, 227811 },
									{ 32, 0.01, 30, nil, nil, nil, 29, 24, 224223 },
								},
								["3"] = {
									{ 33, 0.9922, 638, 18, 600, 226815, 28, 21, 248289 },
									{ 32, 0.0078, 5, nil, nil, nil, 7, 5, 265328 },
								},
								["all"] = {
									{ 33, 0.9884, 3761, 18, 3586, 220373, 28, 114, 232294 },
									{ 32, 0.0116, 44, nil, nil, nil, 29, 31, 227197 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 0.9931, 578, 18, 560, 204919, 28, 18, 210486 },
									{ 32, 0.0069, 4, nil, nil, nil, 29, 4, 215310 },
								},
								["3"] = {
									{ 33, 1, 73, nil, nil, nil, 18, 73, 202608 },
								},
								["all"] = {
									{ 33, 0.9943, 692, 18, 674, 204870, 28, 18, 210486 },
									{ 32, 0.0057, 4, nil, nil, nil, 29, 4, 215310 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 0.9935, 459, 18, 442, 246192, 28, 17, 256837 },
									{ 32, 0.0065, 3, nil, nil, nil, 29, 3, 253567 },
								},
								["3"] = {
									{ 33, 1, 103, nil, nil, nil, 18, 94, 252807 },
								},
								["all"] = {
									{ 33, 0.9951, 612, 18, 586, 249661, 28, 23, 256816 },
									{ 32, 0.0049, 3, nil, nil, nil, 29, 3, 253567 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 81, nil, nil, nil, 18, 67, 182367 },
								},
								["3"] = {
									{ 33, 1, 28, nil, nil, nil, 1, 25, 246429 },
								},
								["all"] = {
									{ 33, 0.975, 117, nil, nil, nil, 18, 97, 195992 },
									{ 32, 0.025, 3, nil, nil, nil, 7, 3, 222082 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 13, nil, nil, nil, 18, 8, 147342 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 11, nil, nil, nil, 1, 11, 237128 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 764, 18, 759, 559918 },
								},
								["3"] = {
									{ 33, 1, 5, nil, nil, nil, 18, 5, 582612 },
								},
								["all"] = {
									{ 33, 1, 788, 18, 783, 567562 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 111, nil, nil, nil, 18, 111, 535583 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 120, nil, nil, nil, 26, 120, 590083 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9918, 3614, 18, 3491, 441145, 28, 98, 456735 },
									{ 32, 0.0082, 30, nil, nil, nil, 7, 24, 486390 },
								},
								["3"] = {
									{ 33, 0.9928, 685, 18, 631, 446295, 28, 29, 459797 },
									{ 32, 0.0072, 5, nil, nil, nil, 7, 5, 449066 },
								},
								["all"] = {
									{ 33, 0.9921, 4506, 18, 4320, 442183, 28, 132, 455728 },
									{ 32, 0.0079, 36, nil, nil, nil, 7, 30, 468046 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 1, 628, 18, 615, 424109, 28, 13, 421799 },
								},
								["3"] = {
									{ 33, 1, 88, 18, 85, 429193 },
								},
								["all"] = {
									{ 33, 0.9948, 758, 18, 741, 424789, 28, 17, 426001 },
									{ 32, 0.0052, 4, nil, nil, nil, 29, 4, 425245 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 0.9893, 554, 18, 531, 472310, 28, 23, 488939 },
									{ 32, 0.0107, 6, nil, nil, nil, 33, 3, 494273 },
								},
								["3"] = {
									{ 33, 1, 121, 18, 114, 474921 },
								},
								["all"] = {
									{ 33, 0.989, 720, 18, 689, 474049, 28, 31, 483271 },
									{ 32, 0.011, 8, nil, nil, nil, 7, 5, 492504 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 54, nil, nil, nil, 18, 50, 365184 },
								},
								["3"] = {
									{ 33, 1, 13, nil, nil, nil, 1, 10, 405304 },
								},
								["all"] = {
									{ 33, 1, 74, nil, nil, nil, 18, 63, 365628 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 7, nil, nil, nil, 18, 4, 109368 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 6, nil, nil, nil, 18, 6, 366694 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 400, 18, 400, 247020 },
								},
								["3"] = {
									{ 33, 1, 12, nil, nil, nil, 18, 12, 237414 },
								},
								["all"] = {
									{ 33, 1, 427, 18, 427, 242660 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 1, 62, nil, nil, nil, 35, 62, 211008 },
								},
								["3"] = {
									{ 33, 1, 3, nil, nil, nil, 18, 3, 230872 },
								},
								["all"] = {
									{ 33, 1, 65, nil, nil, nil, 18, 65, 214578 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 51, nil, nil, nil, 18, 51, 261532 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9908, 1942, 18, 1890, 196579, 28, 42, 205369 },
									{ 32, 0.0092, 18, nil, nil, nil, 7, 18, 206548 },
								},
								["3"] = {
									{ 33, 1, 436, 18, 407, 205202, 28, 17, 204556 },
								},
								["all"] = {
									{ 33, 0.9894, 2516, 18, 2421, 199016, 28, 60, 204068 },
									{ 32, 0.0106, 27, nil, nil, nil, 7, 23, 206185 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 1, 363, 18, 353, 162896 },
								},
								["3"] = {
									{ 33, 1, 66, nil, nil, nil, 18, 66, 167238 },
								},
								["all"] = {
									{ 33, 1, 455, 18, 444, 161821 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 246, 18, 233, 223999, 28, 13, 234090 },
								},
								["3"] = {
									{ 33, 1, 55, nil, nil, nil, 18, 50, 235131 },
								},
								["all"] = {
									{ 33, 0.9911, 334, 18, 316, 225804, 28, 18, 231418 },
									{ 32, 0.0089, 3, nil, nil, nil, 29, 3, 229254 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 68, nil, nil, nil, 18, 58, 126013 },
								},
								["3"] = {
									{ 33, 1, 31, nil, nil, nil, 1, 21, 203154 },
								},
								["all"] = {
									{ 33, 0.9623, 102, nil, nil, nil, 18, 80, 162670, 28, 12, 155856 },
									{ 32, 0.0377, 4, nil, nil, nil, 7, 4, 133131 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 33, 1, 10, nil, nil, nil, 18, 7, 104166 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 6, nil, nil, nil, 18, 6, 223681 },
								},
								["3"] = {
									{ 33, 1, 3, nil, nil, nil, 1, 3, 239673 },
								},
								["all"] = {
									{ 33, 1, 14, nil, nil, nil, 18, 11, 223265 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["1"] = {
									{ 33, 1, 4038, 18, 4012, 251695, 30, 26, 279118 },
								},
								["3"] = {
									{ 33, 1, 82, nil, nil, nil, 18, 82, 249434 },
								},
								["all"] = {
									{ 33, 1, 4288, 18, 4257, 249643, 30, 26, 279118 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 1, 704, nil, nil, nil, 18, 704, 226958 },
								},
								["3"] = {
									{ 33, 1, 8, nil, nil, nil, 18, 8, 233268 },
								},
								["all"] = {
									{ 33, 1, 737, nil, nil, nil, 18, 737, 226776 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 720, nil, nil, nil, 18, 720, 262827 },
								},
								["3"] = {
									{ 33, 1, 19, nil, nil, nil, 31, 19, 268264 },
								},
								["all"] = {
									{ 33, 1, 760, nil, nil, nil, 18, 760, 264747 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9898, 20486, 18, 19723, 210641, 28, 502, 223455, 3, 55, 213312 },
									{ 32, 0.0102, 212, nil, nil, nil, 29, 158, 215249, 33, 54, 210833 },
								},
								["3"] = {
									{ 33, 0.9875, 4259, 18, 3944, 226251, 28, 150, 224688, 32, 53, 247935 },
									{ 32, 0.0125, 54, nil, nil, nil, 7, 46, 325035 },
								},
								["all"] = {
									{ 33, 0.9882, 25580, 18, 24433, 212868, 28, 678, 220814, 32, 88, 222123 },
									{ 32, 0.0118, 305, nil, nil, nil, 29, 210, 215526, 33, 70, 210833, 34, 17, 193884 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 0.9899, 4209, 18, 4093, 193818, 28, 89, 191458 },
									{ 32, 0.0101, 43, nil, nil, nil, 29, 29, 200493, 33, 14, 210833 },
								},
								["3"] = {
									{ 33, 0.9878, 568, 18, 554, 195422 },
									{ 32, 0.0122, 7, nil, nil, nil, 7, 7, 289389 },
								},
								["all"] = {
									{ 33, 0.9896, 4968, 18, 4832, 193647, 28, 99, 192996 },
									{ 32, 0.0104, 52, nil, nil, nil, 29, 38, 202216, 33, 14, 210833 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 0.9887, 3581, 18, 3452, 247057, 28, 118, 249846 },
									{ 32, 0.0113, 41, nil, nil, nil, 29, 29, 242008, 33, 12, 247009 },
								},
								["3"] = {
									{ 33, 0.9827, 795, 18, 732, 253534, 28, 39, 242814, 2, 14, 243410 },
									{ 32, 0.0173, 14, nil, nil, nil, 7, 14, 248468 },
								},
								["all"] = {
									{ 33, 0.9871, 4600, 18, 4390, 248950, 28, 160, 248096 },
									{ 32, 0.0129, 60, nil, nil, nil, 29, 43, 244850, 33, 17, 247009 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.975, 623, 18, 534, 199550, 28, 53, 180245, 2, 19, 206221 },
									{ 32, 0.025, 16, nil, nil, nil, 7, 16, 174519 },
								},
								["3"] = {
									{ 33, 1, 230, nil, nil, nil, 1, 168, 220833, 32, 33, 213617, 28, 29, 215107 },
								},
								["all"] = {
									{ 33, 0.9522, 897, 18, 733, 203902, 28, 82, 196031, 32, 50, 224456 },
									{ 32, 0.0478, 45, nil, nil, nil, 7, 34, 155380 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 1, 114, nil, nil, nil, 18, 94, 119746, 28, 20, 114414 },
								},
								["3"] = {
									{ 33, 1, 18, nil, nil, nil, 32, 7, 174416 },
								},
								["all"] = {
									{ 33, 0.9416, 145, nil, nil, nil, 18, 112, 134694, 28, 26, 128149 },
									{ 32, 0.0584, 9, nil, nil, nil, 7, 9, 124378 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 1, 104, nil, nil, nil, 18, 97, 253540 },
								},
								["3"] = {
									{ 33, 1, 50, nil, nil, nil, 1, 38, 228079 },
								},
								["all"] = {
									{ 33, 0.9647, 164, 18, 137, 237060, 28, 12, 245536, 32, 12, 244556 },
									{ 32, 0.0353, 6, nil, nil, nil, 7, 6, 227100 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 33, 1, 47, nil, nil, nil, 26, 47, 376698 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 3, nil, nil, nil, 27, 3, 294740 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9924, 2478, 18, 2393, 241305, 28, 74, 243065 },
									{ 32, 0.0076, 19, nil, nil, nil, 29, 19, 260315 },
								},
								["3"] = {
									{ 33, 0.9844, 505, 18, 471, 253827, 28, 19, 264848 },
									{ 32, 0.0156, 8, nil, nil, nil, 7, 5, 275134 },
								},
								["all"] = {
									{ 33, 0.9895, 3118, 18, 2980, 244880, 28, 101, 247079 },
									{ 32, 0.0105, 33, nil, nil, nil, 29, 26, 259910 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 1, 465, nil, nil, nil, 18, 447, 204197, 28, 18, 224406 },
								},
								["3"] = {
									{ 33, 1, 56, nil, nil, nil, 18, 56, 229159 },
								},
								["all"] = {
									{ 33, 1, 583, 18, 560, 206814, 28, 20, 223431 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 0.9866, 368, 18, 350, 264474, 28, 18, 265033 },
									{ 32, 0.0134, 5, nil, nil, nil, 29, 5, 265764 },
								},
								["3"] = {
									{ 33, 1, 68, nil, nil, nil, 18, 68, 267067 },
								},
								["all"] = {
									{ 33, 0.9819, 488, 18, 469, 265155, 28, 19, 264348 },
									{ 32, 0.0181, 9, nil, nil, nil, 29, 6, 264865 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 33, 1, 22, nil, nil, nil, 1, 17, 219556 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 9, nil, nil, nil, 1, 6, 219556 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 33, 1, 47, nil, nil, nil, 26, 47, 376698 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 3, nil, nil, nil, 27, 3, 294740 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["1"] = {
									{ 33, 0.9924, 2478, 18, 2393, 241305, 28, 74, 243065 },
									{ 32, 0.0076, 19, nil, nil, nil, 29, 19, 260315 },
								},
								["3"] = {
									{ 33, 0.9844, 505, 18, 471, 253827, 28, 19, 264848 },
									{ 32, 0.0156, 8, nil, nil, nil, 7, 5, 275134 },
								},
								["all"] = {
									{ 33, 0.9895, 3118, 18, 2980, 244880, 28, 101, 247079 },
									{ 32, 0.0105, 33, nil, nil, nil, 29, 26, 259910 },
								},
							},
							["fast"] = {
								["1"] = {
									{ 33, 1, 465, nil, nil, nil, 18, 447, 204197, 28, 18, 224406 },
								},
								["3"] = {
									{ 33, 1, 56, nil, nil, nil, 18, 56, 229159 },
								},
								["all"] = {
									{ 33, 1, 583, 18, 560, 206814, 28, 20, 223431 },
								},
							},
							["median"] = {
								["1"] = {
									{ 33, 0.9866, 368, 18, 350, 264474, 28, 18, 265033 },
									{ 32, 0.0134, 5, nil, nil, nil, 29, 5, 265764 },
								},
								["3"] = {
									{ 33, 1, 68, nil, nil, nil, 18, 68, 267067 },
								},
								["all"] = {
									{ 33, 0.9819, 488, 18, 469, 265155, 28, 19, 264348 },
									{ 32, 0.0181, 9, nil, nil, nil, 29, 6, 264865 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 33, 1, 22, nil, nil, nil, 1, 17, 219556 },
								},
							},
							["median"] = {
								["all"] = {
									{ 33, 1, 9, nil, nil, nil, 1, 6, 219556 },
								},
							},
						},
					},
				},
			},
		},
		["252"] = {
			["prefix"] = "CwPAAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"YmhZMGDz2MzMTz2MzYmZMAAAAAAAAMPwYYAwyMY2MzYmZMwAzYTjlFAbTshBMDgZmZmxMYmBDjB",
				"YmhZMzMDz2MzMTzmZGjZAAAAAAAAgZGzYAwyMmZ2MzYMjBGYGbassAYbiNMgZAYMzMmBzMYGjB",
				"YmhZMzMDz2MzMTzmZGjZAAAAAAAAgZGzYAwyMmZ2MzYMDYzsYYIDMbM0YBDYGAGzMjZAmZmxYA",
				"YmhZMDDz2MzMTzmxMzMjBAAAAAAAgZGzYAwyMmZ2MzYMDYzsZYIDMbM0YBDYGAGzMjZAmZmxYA",
				"YmhZMGDz2MzMTjZmxMzYAAAAAAAAYegxwAglZwsZmxMzYgBmxmGLLA2mYDDYGAzMzMjZwMDGzYA",
				"YmhZMGDz2MzMTzyMzYMjBAAAAAAAg5BGDDAWmhZ2MzYMjBGYGbassAYbiNMgZAMzMzMmBzMYMjB",
				"wMjZMDDz2MzMTjZmxYGDAAAAAAAAzDMMGAsMDzsZmxMzYgBmxiGLbA2mYDAzAYmZmZMDmZwMzYA",
				"YmhZMGDz2MzMTjZmxMzYAAAAAAAAYmxwAglZMzsZmxMzAWMLGGyAzGDNWwAmBgxMzYGgZmxMG",
				"YmhZMjBz2MzMTjZmxMzYAAAAAAAAYmxwAglZMzsZmxMzA2MbGGyAzGDNWwAmBgxMzYGgZmxMG",
				"YmhZMDYWmZmZa2mZGzMjBAAAAAAAg5BGDDAWmBzmZGzMjBGYGbassBYbiNMgZAMzMzMmBzMYMjB",
				"YmhZMGDz2MzMTz2MGzMjBAAAAAAAgZGmZAwywMz2MzYmZMwAzYTjlNAbTshBMDAjZmhBzMYMjB",
				"YmhZMGDz2MzMTzyMzYmZMAAAAAAAAMzYMDAWGmZ2mZGzMjBGYGbassBYbiNMgZAYMzMMYmBDjB",
				"YmhZMGDz2MzMTz2MzYMjBAAAAAAAg5BGDDAWmhZ2MzYMjBGYGbassAYbiNMgZAMzMzMmBzMYMjB",
				"YmhZMGDzyMzMTz2MzYmZMAAAAAAAAMPwYYAwyMY2MzYmZMwAzYTjlFAbTshBMDgZmZmxMYmBDjB",
				"YmhZMGDz2MzMTz2MzYmZMAAAAAAAAMPwYYAwyMY2MzYmZMwAzYTjlNAbTshBMDgZmZmxMYmBDjB",
				"YmhZMDY2mZmZa2mZGzMjBAAAAAAAg5BGDDAWmBzmZGzMjBGYGbassBYbiNMgZAMzMzMmBzMYMjB",
				"YmhZMDY2mZmZa2mZGzMDAAAAAAAAMPwYYAwyMY2MzYmZMwAzYTjlNAbTshBMDgZmZmxMYmBzMjB",
				"YmhZMGDz2MzMTzyMzYmZMAAAAAAAAMPwYYAwyMY2MzYmZMwAzYTjlFAbTshBMDgZmZmxMYmBDjB",
				"YmhZMmZY2mZmZa2mxYmZMAAAAAAAAMPwYYAwyMY2MzYmZMwAzYTjlNAbTshBMDgZmZmxMYmBDjB",
				"YmhZMGDz2YmZa2mZGzMjBAAAAAAAg5BGDDAWmBzmZGzMjBGYGbassAYbiNMgZAMzMzMmBzMYMjB",
				"YmhZMGDzyMzMTjZmxMzYAAAAAAAAYegxwAglZwsZmxMzYgBmxmGLLA2mYDDYGAzMzMjZwMDGzYA",
				"YmhZMzMDz2MzMTzmZGjZAAAAAAAAgZGzYAwyMmZ2MzYMDYzsZYIDMbM0YBDYGAGzMjZAmZmxYA",
				"YmhZMGDz2MzMTjZmxMzYAAAAAAAAYegxwAglZYmNzMGzYgBmxmGLLA2mYDDYGAzMzMjZwMDGzYA",
				"YmhZMmZY2mZmZa2mZGzMDAAAAAAAAMPwYYAwyMY2MzYmZMwAzYTjlFAbTshBMDgZmZmxMYmBGjB",
				"wMjZMDY2mZmZaWmZGjZMAAAAAAAAMPwwYAwyMMzmZGzMjBGYGbassAYbiNAMDgZmZmxMYmBzMjB",
				"wMjZMDDz2MzMTzmZmZMjBAAAAAAAgZGmZAwyMmZ2mZGzMDYzsYYIDMbM0YBAzAAzMjZAmZmxYA",
				"wMjZMzYY2mZmZa2MzMjZAAAAAAAAgZGGDAWmxMz2MzYmZAbmFDDZgZjhGLAYGAGzMjZAmZmxYA",
				"wMjZMDDz2MzMTzmZmZMjBAAAAAAAgZGmZAwyMmZ2mZGjZAbmFDDZgZjhGLAYGAGzMjZAmZmxYA",
				"wMMjxYY2mZmZa2mZGzMjBAAAAAAAg5BGGDAWmhZ2MzYmZMwAzYTjlFAbTsBgZAMzMzMmBzMYGjB",
				"wMjZMGDz2MzMTz2MzYMjBAAAAAAAg5BGGDAWmBzmZGzMjBGYGLassBYbiNMgZAMzMzMmBzMwMjB",
				"wMjZMDY2mZmZa2mZGjZMAAAAAAAAMzwMDAWmxMz2MzYMDYzsYYIDMbM0YBAzAwYmZMDwMzMzYA",
				"wMDjxYY2mZmZaWmxYmZMDAAAAAAAg5BGGDAWmhZ2MzYmZMwAzYRjlFAbTsxAMDgZmZmxMYmBGjB",
				"wMjZMzYY2mZmZaWMzYMjBAAAAAAAg5BGGDAWmhZ2MzYmZMwAzYTjlFAbTsBgZAMzMzMmBzMYGjB",
				"wMjZMmZY2mZmZaWMzYMjZAAAAAAAAMPwwYAwyMMzmZGzMjBGYGbassAYbiNAMDgZmZmxMYmBDjB",
				"wMMjZGDz2MzMTz2MzYMjBAAAAAAAg5BGGDAWmhZ2MzYmZMwAzYTjlFAbTsBgZAMzMzMmBzMYGjB",
				"YmhZMGDz2MzMTjZmxMzYAAAAAAAAYeghxAglZYmNzMmZGDMwM20YZBw2EbAYGAzMzMjZwMDGzYA",
				"wMjZMDDz2MzMTzyMzYMjBAAAAAAAg5BGGDAWmhZ2MzYmZMwAzYRjlFAbTsBgZAMzMzMmBzMYMjB",
				"wMjZMGDz2MzMTzyMzYMjBAAAAAAAg5BGGDAWmBzmZGzMjBGYGbassAYbiNMgZAMzMzMmBzMYMjB",
				"wMjZMGDz2MzMTzyMzYMjBAAAAAAAg5BGGDAWmBzmZGzMjBGYGLassBYbiNMgZAMzMzMmBzMYGjB",
			},
			["heroTrees"] = {
				["31"] = {
					["name"] = "San'layn",
					["slug"] = "sanlayn",
				},
				["32"] = {
					["name"] = "Rider of the Apocalypse",
					["slug"] = "rider-of-the-apocalypse",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.6786, 19, nil, nil, nil, 1, 16, 9 },
							{ 32, 0.3214, 9, nil, nil, nil, 4, 9, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.8787, 268, 1, 198, 17, 17, 14, 19, 2, 16, 14 },
							{ 32, 0.1213, 37, nil, nil, nil, 22, 27, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9615, 75, nil, nil, nil, 12, 6, 20, 14, 69, 19 },
							{ 32, 0.0385, 3, nil, nil, nil, 3, 3, 17 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.5238, 11, nil, nil, nil, 21, 11, 9 },
							{ 32, 0.4762, 10, nil, nil, nil, 4, 10, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.8922, 273, 5, 194, 17, 15, 30, 20, 13, 19, 20 },
							{ 32, 0.1078, 33, nil, nil, nil, 8, 3, 17, 4, 19, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9167, 88, nil, nil, nil, 1, 74, 20 },
							{ 32, 0.0833, 8, nil, nil, nil, 3, 3, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 9, nil, nil, nil, 1, 9, 20 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.8182, 27, nil, nil, nil, 1, 21, 9 },
							{ 32, 0.1818, 6, nil, nil, nil, 4, 6, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.8801, 279, 5, 201, 16, 23, 33, 20, 16, 16, 19 },
							{ 32, 0.1199, 38, nil, nil, nil, 8, 7, 17, 22, 25, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9375, 90, nil, nil, nil, 24, 72, 21 },
							{ 32, 0.0625, 6, nil, nil, nil, 3, 3, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 8, nil, nil, nil, 1, 8, 21 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.7742, 24, nil, nil, nil, 1, 17, 8 },
							{ 32, 0.2258, 7, nil, nil, nil, 4, 7, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.8877, 332, 5, 230, 16, 13, 30, 20, 16, 28, 18 },
							{ 32, 0.1123, 42, nil, nil, nil, 8, 4, 17, 4, 20, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9643, 81, nil, nil, nil, 1, 64, 20, 17, 14, 20 },
							{ 32, 0.0357, 3, nil, nil, nil, 4, 3, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 11, nil, nil, nil, 5, 11, 21 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.8214, 23, nil, nil, nil, 1, 14, 9 },
							{ 32, 0.1786, 5, nil, nil, nil, 4, 5, 7 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.8933, 268, 5, 182, 15, 13, 20, 20, 19, 22, 19 },
							{ 32, 0.1067, 32, nil, nil, nil, 3, 9, 14, 4, 18, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 1, 79, nil, nil, nil, 20, 57, 20 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.8148, 22, nil, nil, nil, 1, 15, 9 },
							{ 32, 0.1852, 5, nil, nil, nil, 4, 5, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.9125, 313, 1, 230, 18, 10, 23, 22, 13, 14, 18 },
							{ 32, 0.0875, 30, nil, nil, nil, 4, 16, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9709, 100, nil, nil, nil, 10, 12, 22, 18, 84, 20 },
							{ 32, 0.0291, 3, nil, nil, nil, 4, 3, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 5, nil, nil, nil, 1, 5, 21 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.7188, 23, nil, nil, nil, 1, 15, 8 },
							{ 32, 0.2813, 9, nil, nil, nil, 4, 9, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.8914, 312, 1, 213, 16, 10, 34, 22, 13, 20, 19 },
							{ 32, 0.1086, 38, nil, nil, nil, 8, 5, 16, 3, 12, 14, 4, 21, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 1, 74, nil, nil, nil, 1, 60, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 6, nil, nil, nil, 1, 6, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.7419, 23, nil, nil, nil, 5, 15, 8 },
							{ 32, 0.2581, 8, nil, nil, nil, 4, 8, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.8964, 372, 1, 243, 17, 10, 51, 22, 13, 26, 20 },
							{ 32, 0.1036, 43, nil, nil, nil, 8, 3, 17, 4, 27, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9561, 109, nil, nil, nil, 14, 71, 20, 15, 23, 20 },
							{ 32, 0.0439, 5, nil, nil, nil, 3, 5, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 9, nil, nil, nil, 5, 9, 21 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 31, 0.7541, 230, nil, nil, nil, 1, 148, 9, 2, 13, 9 },
							{ 32, 0.2459, 75, nil, nil, nil, 3, 8, 9, 4, 59, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 31, 0.8863, 2916, 5, 1883, 16, 6, 182, 14, 7, 109, 14 },
							{ 32, 0.1137, 374, 4, 187, 13, 8, 30, 16, 9, 60, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 31, 0.9535, 1026, 1, 669, 20, 10, 172, 22, 11, 15, 21 },
							{ 32, 0.0465, 50, nil, nil, nil, 3, 18, 18, 4, 19, 17, 8, 13, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 31, 1, 110, nil, nil, nil, 1, 88, 21, 12, 19, 20 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 1, 11, nil, nil, nil, 7, 11, 264894 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 3, nil, nil, nil, 7, 3, 240691 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 1, 11, nil, nil, nil, 7, 11, 264894 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 3, nil, nil, nil, 7, 3, 240691 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 1, 51, nil, nil, nil, 7, 11, 271947, 35, 31, 260768 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 4, nil, nil, nil, 35, 4, 248992 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 1, 10, nil, nil, nil, 7, 7, 308497 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9542, 292, nil, nil, nil, 37, 70, 583227, 29, 149, 422378, 7, 48, 422363 },
									{ 32, 0.0458, 14, nil, nil, nil, 31, 14, 532083 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 22, nil, nil, nil, 29, 18, 416662 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 13, nil, nil, nil, 29, 10, 455074 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 1, 75, nil, nil, nil, 7, 27, 270141, 35, 31, 254534, 32, 17, 277502 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 8, nil, nil, nil, 7, 4, 227798 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 5, nil, nil, nil, 7, 5, 283735 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8618, 692, 7, 378, 232076, 25, 120, 235880, 5, 80, 228206 },
									{ 32, 0.1382, 111, nil, nil, nil, 26, 27, 241101, 4, 27, 245507, 27, 21, 262141 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.9027, 102, 7, 67, 204210, 25, 19, 220904 },
									{ 32, 0.0973, 11, nil, nil, nil, 26, 5, 210791 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.8692, 93, 7, 66, 278116, 25, 13, 242397 },
									{ 32, 0.1308, 14, nil, nil, nil, 27, 6, 291569 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 1, 54, nil, nil, nil, 7, 12, 262871, 25, 19, 240624 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 3, nil, nil, nil, 36, 3, 286533 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8548, 683, 7, 359, 209000, 25, 109, 216018, 5, 80, 204742 },
									{ 32, 0.1452, 116, nil, nil, nil, 4, 34, 204708, 26, 21, 205378, 27, 21, 220443 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9552, 192, nil, nil, nil, 7, 70, 250886, 34, 68, 250545, 32, 28, 235943 },
									{ 32, 0.0448, 9, nil, nil, nil, 31, 9, 270666 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 15, nil, nil, nil, 29, 11, 218497 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 14, nil, nil, nil, 7, 5, 258018 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.858, 1112, 7, 548, 218155, 25, 200, 215609, 5, 128, 216290 },
									{ 32, 0.142, 184, nil, nil, nil, 26, 49, 223861, 4, 38, 231766, 27, 31, 245373 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.8977, 193, 7, 114, 203050, 25, 40, 186743, 5, 15, 185706 },
									{ 32, 0.1023, 22, nil, nil, nil, 26, 10, 214320 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.8429, 161, 7, 92, 248506, 5, 27, 252208, 25, 24, 242088 },
									{ 32, 0.1571, 30, nil, nil, nil, 26, 9, 261048 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8889, 112, nil, nil, nil, 30, 61, 570591, 7, 13, 575114, 38, 16, 583732 },
									{ 32, 0.1111, 14, nil, nil, nil, 31, 14, 547667 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 32, 0.5385, 7, nil, nil, nil, 31, 7, 546226 },
									{ 31, 0.4615, 6, nil, nil, nil, 39, 3, 537722 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 14, nil, nil, nil, 39, 11, 587364 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 1, 90, nil, nil, nil, 7, 42, 253270, 32, 21, 229026, 34, 12, 240955 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 1, 6, nil, nil, nil, 7, 3, 208673 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 1, 4, nil, nil, nil, 7, 4, 260672 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8427, 707, 7, 385, 193273, 25, 126, 191645, 5, 85, 184456 },
									{ 32, 0.1573, 132, nil, nil, nil, 4, 35, 202956, 26, 26, 205668, 27, 25, 213309 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.8732, 124, 7, 78, 153774, 25, 25, 188265, 5, 15, 157076 },
									{ 32, 0.1268, 18, nil, nil, nil, 4, 11, 184463 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.8548, 106, 7, 78, 224279, 25, 18, 226946 },
									{ 32, 0.1452, 18, nil, nil, nil, 27, 5, 233988 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.9706, 1255, 7, 335, 251243, 29, 432, 314267, 30, 129, 313153 },
									{ 32, 0.0294, 38, nil, nil, nil, 31, 38, 272174 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.9507, 135, nil, nil, nil, 29, 65, 239140, 7, 29, 224091, 32, 19, 221772 },
									{ 32, 0.0493, 7, nil, nil, nil, 31, 7, 546226 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.9779, 133, nil, nil, nil, 7, 36, 261113, 30, 23, 273982, 33, 49, 251484 },
									{ 32, 0.0221, 3, nil, nil, nil, 31, 3, 432194 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8685, 8067, 7, 3564, 211997, 25, 1690, 218670, 5, 835, 206302 },
									{ 32, 0.1315, 1221, 26, 235, 218558, 4, 262, 218684, 27, 186, 234417 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.8946, 1434, 7, 704, 189868, 25, 280, 193419, 5, 137, 178074 },
									{ 32, 0.1054, 169, nil, nil, nil, 26, 47, 194870, 4, 50, 187014, 27, 22, 194439 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.8761, 1442, 7, 671, 245893, 25, 331, 256544, 5, 138, 240250 },
									{ 32, 0.1239, 204, nil, nil, nil, 26, 47, 256579, 27, 39, 247707, 4, 45, 249896 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8732, 902, 7, 427, 242296, 25, 164, 241766, 5, 126, 251429 },
									{ 32, 0.1268, 131, nil, nil, nil, 26, 31, 253124, 4, 24, 265268, 27, 17, 254834 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.9315, 136, 7, 80, 207812, 25, 31, 204320, 5, 12, 240985 },
									{ 32, 0.0685, 10, nil, nil, nil, 28, 4, 235938 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.88, 132, 7, 76, 264597, 1, 22, 264834, 25, 21, 266119 },
									{ 32, 0.12, 18, nil, nil, nil, 26, 11, 267103 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.7273, 8, nil, nil, nil, 7, 5, 203030 },
									{ 32, 0.2727, 3, nil, nil, nil, 26, 3, 231551 },
								},
							},
						},
					},
					["all"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.8732, 902, 7, 427, 242296, 25, 164, 241766, 5, 126, 251429 },
									{ 32, 0.1268, 131, nil, nil, nil, 26, 31, 253124, 4, 24, 265268, 27, 17, 254834 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 31, 0.9315, 136, 7, 80, 207812, 25, 31, 204320, 5, 12, 240985 },
									{ 32, 0.0685, 10, nil, nil, nil, 28, 4, 235938 },
								},
							},
							["median"] = {
								["all"] = {
									{ 31, 0.88, 132, 7, 76, 264597, 1, 22, 264834, 25, 21, 266119 },
									{ 32, 0.12, 18, nil, nil, nil, 26, 11, 267103 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 31, 0.7273, 8, nil, nil, nil, 7, 5, 203030 },
									{ 32, 0.2727, 3, nil, nil, nil, 26, 3, 231551 },
								},
							},
						},
					},
				},
			},
		},
		["253"] = {
			["prefix"] = "C0PAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"AMmxwCsAzohG2AAwMmZmZ5BmxMzMzYmBzMmZYmxMzM2mZGzYGWGTzAAAAAAAAAPwYMgZ2IgZBsNAA",
				"AMmxwCsBzohG2AAwMegZmZZmhZmZGzMYmxMDzMmZmx2MzwYGWGaGAAAAAAAAMPwYmBMzGBMLgtBgB",
				"AMmxwCsAzohG2AAwMmZmZZmhZmZGzMYmxMDzMmZmBzMmxMYMNDAAAAAAAAmZMDwMbkNYWAbDAA",
				"YzsNwAGwMsFyYBAAzMmZmFzwMMjZGzMzwMmZGzMzYbmZYMDLDNDAAAAYGAAAmHYMzwMDIgZBsNAA",
				"AMmxwCsAzohG2AAwMmZmZZmhZmZGzMYmxMDzMmZmxmZGzYGMmmBAAAAAAAAmxYAzsRgZWAbDAA",
				"AMmxwCsAzohG2AAwMmZmZ5BmxMzMzYmBzMmZYmxMzM2mZGzYGWGaGAAAAAAAAYGjBMzGBMLgtBA",
				"AMmxwCsAzohG2AAwMmZmZxMmZmZGzMYmxMDzMmZmx2MzYGzwyYaGAAAAAAAA4BGjBMzGBMLgtBgB",
				"YzsNwAGwMsFyYBAAzMmZGmhZmZwMmZmhZMzMmZmx2MzwYGWGaGAAAAwMAAAMPwYmhZGQAzCYbAYA",
				"YzsNwAGwMsFyYBAAzMmZmFzwMzMYGzMzwMmZGzMzYbmZMjZYZMNDAAAAYGAAA8AjxwMDIgZBsNAA",
				"AMmxwCsAzohG2AAwMmZmZZmhZmZGzMYmxMDzMmZmxmZGzYGMmmBAAAAAAAAzMGDYmNCYWAbDAA",
				"AMmxwCsAzohG2AAwMmZmZ5BmxMzMzYmBzMmZYmxMzM2MzYGzghmBAAAAAAAAmxYAzsRYMzCYbAA",
				"AMmxwCsAzohG2AAwMmZmZZmhZmZGzMYmxMDzMmZmxmZGzYGMmmBAAAAAAAAzMmBYmNCYWAbDAA",
				"AMmxwCsAzohG2AAwMmZmZ5BmxMzMzYmBzMmZYmxMzM2mZGGzwyQzAAAAAAAAAzYMgZ2IMMLgtBA",
				"AMmxwCsBzohG2AAwMmZmZxMmZmZGzMYmxMDzMmZmx2MzwYGWGaGAAAAAAAAMPwYmBMzGBMLgtBgB",
				"AMmxwCsAzohG2AAwMmZmZ5BmxMzMzYmBzMmZYmxMzM2MzYGzwyYaGAAAAAAAAYGjBMzGBMLgtBA",
				"AMmxwCsAzohG2AAwMmZmZ5BmxMzMzYmBzMmZYmxMzMMzMmxMsM0MAAAAAAAAwMGDYmNCDzCYbAA",
				"AMmxwCsAzohG2AAwMmZmZZmhZmZGzMYmxMDzMmZmx2MzYGzgx0MAAAAAAAAwMGDYmNCYWAbDAA",
				"AMmxwCsAzohG2AAwMmZmZZmhZmZGzMYmxMDzMmZmx2MzwYGWGaGAAAAAAAAYGjBMzGhhZBsNAA",
				"AMmxwCsAzohG2AAwMmZmZZmhZmZGzMYmxMDzMmZmxiZGzYGM0MAAAAAAAAYmxYAzsRYYWAbDAA",
				"AMmxwCsAzohG2AAwMmZmZZmhZmZGzMYmxMDzMmZmBzMmxMYMNDAAAAAAAAmZMzAmZjAmFw2AA",
				"AMmxwCsAzohG2AAwMmZmZ5BmxMzMzYmBzMmZYmxMzMMzMMmhlhmBAAAAAAAAmxYAzsRYMzCYbAA",
				"AMmxwCsAzohG2AAwMmZmZ5BmxMzMzYmBzMmZYmxMzMWmZGzYGMmmBAAAAAAAAmxYAzsRAzCYbAA",
				"AMmxwCsAzohG2AAwMmZmZZmhZmZGzMYmxMDzMmZmxmZGzYGWGTzAAAAAAAAAzYMgZ2IgZBsNAA",
				"AMmxwCsAzohG2AAwMmZmZZmhZmZGzMYmxMDzMmZmxmZGzYGM0MAAAAAAAAYmxYAzsRwiZBsNAA",
				"AMmxwCsAzohG2AAwMmZmZ5BmxMzMzYmBzMmZYmxMzM2MzYGzgx0MAAAAAAAAwMGDYmNCMzCYbAA",
				"AMmxwCsAzohG2AAwMmZmZ5BmxMzMzYmBzMmZYmxMzM2mZGGzwyYaGAAAAAAAAYGjBMzGBMLgtBA",
				"AMmxwCsAzohG2AAwMegZmZZmhZmZGzMYmxMDzMmZmZxMGzYGM0MAAAAAAAAYmZGAzsRwiZBsNAM",
				"AMmxwCsAzohG2AAwMMmZZmhZMzYGmZMmZYmxMmhZmxMmBDNDAAAAYGAAAmZmZAmZjwwsA2GAG",
				"AMmxwCsAzohG2AAwMMmZZmhZMzwwMjxMjZmxMmhZmxMmBDNDAAAAYGAAAmZmZAmZjwwsA2GAG",
				"YzsNwAGwMsFyYBAAzMmZmFzwMmhZGzMzwMmZmZGzwMzwYmhx0MAAAAgZAAAYMmBzMgglZWAbDAA",
				"AMmxwCsAzohG2AAwMmZmZ5BmhZmZGzMYmxMDzMmZmhZmxMmBDNDAAAAAAAAmZMzAmZjAmFw2AwA",
				"AMmxwCsAzohG2AAwMMmZZmhZMzwwMjxMjZmxMmZxMzYGzgx0MAAAAgZAAAYMzMAzsR2gZBsNAM",
				"AMmxwCsAzohG2AAwMMmZZmhZMzYGmZMmZYmxMzMMzMmxMYoZAAAAAzAAAwMzMAmZjwwsA2GAG",
				"AMmxwCsAzohG2AAwMMzMLzMmZmZGzMYmxMDzMmxMLmZGzYGMmmBAAAAAAAAjZmBYmNyGMLgtBgB",
				"AMmxwCsAzohG2AAwMMmZZmhZMzwwMjxMjZmxMmZZbmZMjZwDYaGAAAAwMAAAMmZGgZ2IMMLgtBgB",
				"AMmxwCsAzohG2AAwMMmZZmhZMzYGmZMmZYmxMzMMjxMmBDNDAAAAYGAAAmZmBwMbEmFzCYbAYA",
				"AMmxwCsAzohG2AAwMMmZZmhZMzwwMjxMjZmxMzMMjxMmBDNzAAAAAzAAAwMzMGwMbEwsA2GAG",
				"AMmxwCsAzohG2AAwMMmZZmhZMzwwMjxMjZmxMzMMzMmxMYoZAAAAAzAAAwMzMAmZjwwsA2GAG",
				"AMmxwCsAzohG2AAwMmZmZ5BmhZmZGzMYmxMDzMmZmx2MzYGzghmBAAAAAAAAzMmBYmNCYWAbDAD",
				"AMmxwCsAzohG2AAwMmZmZZmhZmZGzMYmxMDzMmZmhZMmxMsMmmBAAAAAAAAmxYAzsRgZWAbDAA",
				"AMmxwCsAzohG2AAwMmZmZ5BmhZmZGzMYmxMDzMmZmxyMzYGzghmBAAAAAAAAzMGAzsRYYWAbDAD",
				"AMmxwCsAzohG2AAwMMmZZmhZMzwwMjxMjZmxMzMMjxMmhlhmBAAAAMDAAAjZmZAzsRYYWAbDAD",
				"AMmxwCsAzohG2AAwMmZmZ5BmhZmZGzMYmxMDzMmZmZxMGzYGMmmBAAAAAAAAjZmBYmNCWMLgtBgB",
				"AMmxwCsAzohG2AAwMmZmZZmhZmZGzMYmxMDzMmZmxmZGzYGM0MAAAAAAAAYmxMDYmNCYWAbDAA",
				"AMmxwCsAzohG2AAwMMmZZmhZMzYGmZMmZYmxMzMMjxMmBjpZAAAAAzAAAwYmZGwMbEGmFw2AwA",
			},
			["heroTrees"] = {
				["43"] = {
					["name"] = "Pack Leader",
					["slug"] = "pack-leader",
				},
				["44"] = {
					["name"] = "Dark Ranger",
					["slug"] = "dark-ranger",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 43, 1, 188, 1, 62, 9, 2, 56, 9, 3, 59, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 43, 0.9982, 2770, 23, 1118, 17, 1, 897, 16, 7, 142, 15 },
							{ 44, 0.0018, 5, nil, nil, nil, 4, 5, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 43, 1, 784, 1, 291, 18, 2, 71, 17, 24, 353, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 43, 1, 69, nil, nil, nil, 25, 27, 22, 20, 42, 21 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 43, 1, 185, 1, 63, 8, 2, 59, 8, 3, 52, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 43, 0.9974, 3022, 5, 1227, 18, 16, 960, 16, 7, 142, 16 },
							{ 44, 0.0026, 8, nil, nil, nil, 8, 3, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 43, 1, 875, 10, 423, 19, 1, 278, 18, 2, 89, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 43, 1, 63, nil, nil, nil, 22, 16, 22, 10, 44, 21 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 43, 1, 191, 1, 64, 9, 2, 60, 8, 5, 60, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 43, 0.9965, 2862, 10, 1163, 17, 1, 928, 16, 7, 129, 15 },
							{ 44, 0.0035, 10, nil, nil, nil, 9, 4, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 43, 1, 838, 10, 374, 19, 1, 300, 18, 2, 88, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 43, 1, 63, nil, nil, nil, 10, 33, 21, 26, 30, 21 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 43, 1, 211, 1, 79, 9, 2, 64, 9, 10, 52, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 43, 0.9987, 3179, 10, 1270, 17, 14, 72, 17, 1, 1029, 16 },
							{ 44, 0.0013, 4, nil, nil, nil, 4, 4, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 43, 1, 975, 10, 429, 18, 1, 347, 18, 2, 96, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 43, 1, 87, nil, nil, nil, 5, 48, 22, 15, 39, 21 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 43, 1, 186, 1, 56, 9, 2, 54, 9, 20, 61, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 43, 0.9989, 2702, 5, 1084, 17, 7, 130, 17, 1, 910, 16 },
							{ 44, 0.0011, 3, nil, nil, nil, 4, 3, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 43, 1, 850, 1, 322, 18, 2, 77, 17, 12, 376, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 43, 1, 79, nil, nil, nil, 12, 53, 23, 21, 26, 23 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 43, 1, 154, 2, 52, 8, 16, 48, 9, 17, 48, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 43, 1, 2850, 10, 1214, 18, 1, 876, 16, 7, 124, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 43, 1, 926, 5, 460, 20, 1, 303, 19, 2, 79, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 43, 1, 106, nil, nil, nil, 18, 65, 22, 15, 41, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 43, 1, 154, 2, 57, 9, 16, 54, 9, 3, 33, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 43, 0.9989, 2687, 10, 1038, 17, 16, 912, 16, 7, 132, 15 },
							{ 44, 0.0011, 3, nil, nil, nil, 4, 3, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 43, 1, 752, 1, 278, 18, 2, 72, 17, 19, 319, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 43, 1, 68, nil, nil, nil, 16, 29, 23, 20, 36, 22 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 43, 1, 143, 2, 53, 8, 13, 41, 9, 3, 39, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 43, 1, 2790, 5, 1155, 19, 1, 848, 17, 7, 143, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 43, 1, 829, 1, 281, 18, 2, 88, 17, 12, 375, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 43, 1, 63, nil, nil, nil, 5, 41, 22, 1, 19, 20 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 43, 0.9954, 1735, 1, 525, 9, 2, 475, 9, 3, 525, 9 },
							{ 44, 0.0046, 8, nil, nil, nil, 4, 8, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 43, 0.9974, 25759, 5, 10196, 18, 6, 8107, 18, 7, 1347, 16 },
							{ 44, 0.0026, 67, nil, nil, nil, 8, 22, 15, 9, 14, 13, 4, 31, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 43, 1, 8224, 10, 3657, 19, 6, 2809, 19, 2, 722, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 43, 1, 1005, nil, nil, nil, 11, 376, 24, 12, 591, 23, 2, 22, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 95, nil, nil, nil, 2, 10, 289224, 28, 31, 325678, 44, 12, 297645 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 6, nil, nil, nil, 45, 6, 262556 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 3, nil, nil, nil, 2, 3, 304609 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 1966, 28, 420, 213181, 1, 256, 246945, 2, 188, 255557 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 273, 28, 82, 185256, 29, 64, 180300, 1, 22, 214799 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 320, 28, 64, 219451, 2, 42, 262820, 1, 41, 265219 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 15, nil, nil, nil, 2, 5, 309172 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 95, nil, nil, nil, 2, 10, 289224, 28, 31, 325678, 44, 12, 297645 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 6, nil, nil, nil, 45, 6, 262556 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 3, nil, nil, nil, 2, 3, 304609 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 1966, 28, 420, 213181, 1, 256, 246945, 2, 188, 255557 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 273, 28, 82, 185256, 29, 64, 180300, 1, 22, 214799 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 320, 28, 64, 219451, 2, 42, 262820, 1, 41, 265219 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 15, nil, nil, nil, 2, 5, 309172 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 377, 33, 183, 268478, 32, 181, 261527 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 57, nil, nil, nil, 33, 25, 260655, 32, 32, 243900 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 49, nil, nil, nil, 33, 16, 281532, 29, 33, 287152 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 3271, 28, 1220, 225229, 29, 1104, 229252, 2, 166, 239797 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 620, 28, 247, 198723, 29, 267, 198010, 2, 26, 215165 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 563, 28, 226, 257108, 29, 192, 263058, 2, 30, 264014 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 298, 29, 109, 225513, 28, 75, 179134, 2, 34, 204798 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 35, nil, nil, nil, 28, 17, 153005, 29, 12, 154457 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 53, nil, nil, nil, 29, 24, 262666, 28, 12, 250654 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 82, nil, nil, nil, 41, 59, 323944 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 4, nil, nil, nil, 39, 4, 279004 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 9, nil, nil, nil, 41, 9, 332810 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 0.9988, 2542, 28, 349, 302719, 2, 264, 297801, 34, 174, 303702 },
									{ 44, 0.0012, 3, nil, nil, nil, 4, 3, 366852 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 390, 28, 68, 254722, 2, 32, 250094, 34, 31, 262421 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 437, 28, 71, 346940, 2, 55, 341477, 34, 36, 346742 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 275, 29, 79, 297909, 2, 39, 282100, 28, 37, 260897 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 27, nil, nil, nil, 29, 7, 213929 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 58, nil, nil, nil, 2, 15, 300721, 29, 16, 310339 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 406, nil, nil, nil, 42, 210, 447339, 36, 176, 444308 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 22, nil, nil, nil, 38, 11, 410273 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 54, nil, nil, nil, 42, 26, 451414, 36, 24, 461665 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 0.9981, 5316, 28, 1586, 320690, 29, 1496, 323944, 2, 322, 338102 },
									{ 44, 0.0019, 10, nil, nil, nil, 30, 6, 416921 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 956, 28, 317, 291931, 29, 329, 291099, 2, 50, 308774 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 899, 28, 284, 360171, 29, 264, 359748, 2, 51, 361936 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 228, 29, 76, 287902, 28, 49, 271795, 2, 25, 285536 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 28, nil, nil, nil, 28, 10, 214356 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 54, nil, nil, nil, 29, 20, 308845 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 338, 28, 159, 286838, 29, 162, 269964 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 30, nil, nil, nil, 29, 22, 235926 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 36, nil, nil, nil, 28, 13, 288405, 38, 23, 261604 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 0.9993, 4475, 28, 1512, 232784, 29, 1239, 234461, 2, 231, 266062 },
									{ 44, 0.0007, 3, nil, nil, nil, 4, 3, 267119 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 813, 28, 332, 206713, 29, 273, 203837, 34, 25, 201899 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 767, 28, 272, 279777, 29, 204, 283532, 2, 57, 285994 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 321, 29, 119, 286116, 28, 66, 253860, 2, 31, 317360 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 76, nil, nil, nil, 28, 22, 208215, 29, 23, 237725 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 50, nil, nil, nil, 29, 27, 321273, 28, 12, 325236 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 254, 39, 93, 274551, 40, 37, 275219, 28, 34, 288779 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 13, nil, nil, nil, 39, 13, 233859 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 20, nil, nil, nil, 39, 13, 271216 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 0.9993, 4260, 28, 924, 212084, 29, 749, 221229, 2, 362, 217157 },
									{ 44, 0.0007, 3, nil, nil, nil, 4, 3, 233136 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 712, 28, 175, 189058, 29, 142, 186624, 2, 56, 179388 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 763, 28, 175, 242325, 29, 138, 248097, 2, 78, 240932 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 320, 29, 103, 195280, 28, 48, 190243, 2, 36, 193187 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 64, nil, nil, nil, 29, 28, 172218 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 50, nil, nil, nil, 29, 27, 223112 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 672, 28, 328, 258438, 29, 262, 253290, 34, 12, 294928 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 79, nil, nil, nil, 28, 35, 227231, 35, 44, 226258 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 74, nil, nil, nil, 36, 36, 264117, 37, 38, 254503 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 0.9989, 6229, 28, 1837, 218825, 29, 1492, 223264, 2, 379, 232165 },
									{ 44, 0.0011, 7, nil, nil, nil, 4, 4, 256667 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 1147, 28, 391, 198025, 29, 343, 205275, 2, 61, 207997 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 1091, 28, 373, 240870, 29, 258, 254475, 2, 83, 254463 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 365, 29, 110, 225033, 28, 60, 180023, 2, 48, 195506 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 51, nil, nil, nil, 28, 15, 145305 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 63, nil, nil, nil, 29, 26, 248810, 28, 12, 231736 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 182, 43, 138, 575411, 7, 18, 589473 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 12, nil, nil, nil, 43, 12, 544501 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 36, nil, nil, nil, 43, 22, 586958 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 0.9978, 5454, 28, 980, 440949, 29, 892, 446993, 2, 486, 445868 },
									{ 44, 0.0022, 12, nil, nil, nil, 4, 6, 508461 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 802, 28, 186, 425620, 29, 157, 427030, 2, 83, 422913 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 938, 28, 187, 475049, 29, 158, 483954, 2, 79, 476229 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 244, 29, 69, 363095, 28, 46, 344905, 2, 28, 366025 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 26, nil, nil, nil, 28, 12, 247969 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 45, nil, nil, nil, 29, 14, 365097 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 277, 31, 145, 249391, 7, 25, 253667, 2, 35, 247608 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 26, nil, nil, nil, 31, 14, 212935 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 29, nil, nil, nil, 31, 19, 258749 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 4298, 2, 526, 201528, 28, 491, 206427, 29, 488, 215140 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 635, 2, 92, 163005, 31, 146, 155914, 28, 70, 154651 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 748, 2, 100, 223012, 28, 99, 224770, 31, 135, 182443 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 319, 29, 77, 207742, 2, 56, 162908, 1, 30, 179763 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 31, nil, nil, nil, 2, 9, 125162 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 48, nil, nil, nil, 29, 17, 209303 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 3228, 28, 1009, 265278, 31, 659, 254966, 29, 1029, 268693 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 404, nil, nil, nil, 32, 171, 231716, 33, 141, 240399, 31, 61, 217857 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 489, nil, nil, nil, 31, 96, 259331, 33, 147, 272369, 29, 182, 274798 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 0.9983, 39654, 28, 9410, 215252, 29, 8122, 219119, 2, 2852, 216800 },
									{ 44, 0.0017, 66, nil, nil, nil, 4, 27, 227437, 30, 16, 383577, 8, 12, 242265 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 7269, 28, 1959, 198115, 29, 1794, 198793, 2, 492, 183200 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 0.9995, 7509, 28, 1863, 246860, 29, 1517, 250631, 2, 604, 241313 },
									{ 44, 0.0005, 4, nil, nil, nil, 4, 4, 253591 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 2697, 29, 786, 191203, 28, 463, 175811, 2, 313, 179241 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 446, 28, 111, 149227, 29, 105, 167829, 2, 50, 143581 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 529, 29, 171, 230804, 28, 95, 234594, 2, 70, 227640 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 29, nil, nil, nil, 27, 18, 366087 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 6, nil, nil, nil, 27, 6, 366087 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 0.9969, 4204, 28, 1095, 237592, 29, 1093, 239615, 2, 317, 251996 },
									{ 44, 0.0031, 13, nil, nil, nil, 30, 7, 253427 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 690, 28, 200, 204781, 29, 229, 205212, 2, 51, 229016 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 744, 28, 211, 259938, 29, 213, 266843, 1, 78, 266921 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 96, nil, nil, nil, 28, 18, 139494, 29, 30, 220641, 2, 16, 143396 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 23, nil, nil, nil, 28, 10, 139494 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 8, nil, nil, nil, 29, 5, 219556 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 29, nil, nil, nil, 27, 18, 366087 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 6, nil, nil, nil, 27, 6, 366087 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 43, 0.9969, 4204, 28, 1095, 237592, 29, 1093, 239615, 2, 317, 251996 },
									{ 44, 0.0031, 13, nil, nil, nil, 30, 7, 253427 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 690, 28, 200, 204781, 29, 229, 205212, 2, 51, 229016 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 744, 28, 211, 259938, 29, 213, 266843, 1, 78, 266921 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 43, 1, 96, nil, nil, nil, 28, 18, 139494, 29, 30, 220641, 2, 16, 143396 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 43, 1, 23, nil, nil, nil, 28, 10, 139494 },
								},
							},
							["median"] = {
								["all"] = {
									{ 43, 1, 8, nil, nil, nil, 29, 5, 219556 },
								},
							},
						},
					},
				},
			},
		},
		["254"] = {
			["prefix"] = "C4PAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"wGMwMGNWGQmBbAAAAAAAAgZMzMjtZMzMmhlx0MGMLbbzMzMzMzMzCzsMMDAAgHYMGAmpNwAsxMbzYA",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMjtZMzMmhlx0MGMLbbzMzMzMzMDmZZYmBAA4BGjBgZaDMAbMz2MG",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMjtZMzMmhlx0MGMLbbzMzMzMzMzCzsMMDAAgHYMGAmpNwAsxMbzYA",
				"YzsMwAmgZYLwsAAAAAAAAAmxMzM2mxMzYGWGTzYwssZGzMzMzMzCzsMMDAAgHYMmZmZABMAbMz2MG",
				"wGMwMGNWGQmBbAAAAAAAAgZMzMjtZMzMmhlx0MGMLbLzMzMzMzMzCzsMMDAAgHYMGAmpNwAsxMbzYA",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMDGzMjZYZMNjBzymZmZmZmZmZhZWGmZAAAmxYAYm2YYA2YmtZMA",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMjtZMzMmBjpZMYW22mZmZmZmZGMzywMDAAwDMGDAz0GMDwGzsNjB",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMjtZMzMmhlx0MGMLbLzMzMzMzMzCzsMMDAAgHYMGAmpNwAsxMbzYA",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMjNjZmxMsMmmxgZZbbmZmZmZmZwMLDzMAAAzYMAMTbgBYjZ2mxA",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMjtZMzMmhlx0MGMLbmZmZmZmZmFmZZYmBAA4BGjBgZaDMAbMz2MG",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMjNjZmxMYMNjBzymZmZmZmZmZhZWGmZAAAmxYAYm2gZA2YmtZMA",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMziZMzMmBjpZMY222mZmZmZmZGMzywMDAAYMzAAz0GDDwGzsNjB",
				"wCMwMGNWGQmBbAAAAAAAAgZMjZW2mxMzYGMmmxgZbbbmZmZmZmZwMLDzMAAgxMzAgZaDMAbMz2MG",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMDzYmZMDGTzYwsttNzMzMzMzMwsMMzAAAmZmBAmpNGGgNmZbGD",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMziZMzMmBjpZMYstMzMzMzMzMLYWGMDAAYMzMGAz02GMAbMz2MG",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMDzYmZMDGTzYwsttNzMzMzMzMwsMMzAAAmHYmBAmpNmFDwGzsNjB",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMDzYmZMDGTzYwstZmZmZmZmZWwsMMzAAAMzMAwMtxYGgNmZbGD",
				"wCMwMGNWGQmBbAAAAAAAAgZMjZWMjZmxMYMNjBz222MzMzMzMzswMLDzAAAMmZGAMTbbwAsxMbzYA",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMDzYmZMDGTzYwsttNzMzMzMzMwsMMDAAwMzMMAmpNGGgNmZbGD",
				"wCMwMGNWGQmBbAAAAAAAAgZMjZWMjZmxMYMNjBjtlZmZmZmZmZhZWGMDAAYMzMGAz02GMAbMz2MG",
				"YzsMwAmgZYLwsAAAAAAAAAmxMzMLmxMzYGMmmxgx2yMzMzMzMzsgZZwAAAMmZGzMzAyGMAbMz2MG",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMziZMzMmBjpZMY222mZmZmZmZmFMLDzAAAMmZGAMTbbwAsxMbzYA",
				"wGMwMGNWGQmBbAAAAAAAAgZMjZWMjZmxMYMNjBz222MzMzMzMzAzywMDAAYMzMAYm2YWMAbMz2MG",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMDzYmZMDGTzYwYbZmZmZmZmZgZZwMAAAzMDDgZajxMAbMz2MzA",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMDzYmZMDGTzYwYzMzMzMzMzsgZZwMAAAzMDzAMTbMmBYjZ2mxA",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMziZMzMmBjpZMYstNzMzMzMzMwsMYGAAwYmhBwMtxsYA2YmtZmB",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMziZMzMmBjpZMYstMzMzMzMzMwsMYGAAwYmhZAmpNmFDwGzsNjB",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMzy2MmZGzgx0MGMbbbzMzMzMzMDmZZYmBAAMmZAgZaDMAbMz2MG",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMDzYmZMDGTzYwsttNzMzMzMzMYmlhZGAAw8AzMAwMtxwAsxMbzYA",
				"YzsMwAmgZYLwsAAAAAAAAAmxMmZxMmZGzgx0MGM2WmxMzMzMzswMLDGAAgxMzYmZGQ2gBYjZ2mZG",
				"wCMwMGNWGQmBbAAAAAAAAgZMzMDzYmZMDGTzYwsttNzMzMzMzMwsMMzAAAmHYmZAwMtxwAsxMbzYA",
			},
			["heroTrees"] = {
				["42"] = {
					["name"] = "Sentinel",
					["slug"] = "sentinel",
				},
				["44"] = {
					["name"] = "Dark Ranger",
					["slug"] = "dark-ranger",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 33, nil, nil, nil, 1, 16, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 1, 316, 1, 118, 14, 2, 95, 14, 3, 46, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 64, nil, nil, nil, 9, 25, 20, 1, 23, 18 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 24, nil, nil, nil, 5, 4, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 0.9828, 343, 2, 87, 16, 1, 143, 13 },
							{ 44, 0.0172, 6, nil, nil, nil, 4, 6, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 67, nil, nil, nil, 6, 3, 21, 9, 24, 20, 1, 19, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 42, 1, 3, nil, nil, nil, 2, 3, 21 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 39, nil, nil, nil, 3, 9, 9, 1, 21, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 1, 335, 2, 102, 16, 1, 109, 15, 3, 55, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 86, nil, nil, nil, 11, 6, 21, 9, 30, 20, 3, 12, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 42, 1, 4, nil, nil, nil, 2, 4, 20 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 24, nil, nil, nil, 1, 16, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 0.9886, 432, 2, 99, 16, 1, 182, 14, 3, 59, 14 },
							{ 44, 0.0114, 5, nil, nil, nil, 4, 5, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 106, nil, nil, nil, 7, 33, 20, 1, 35, 18, 5, 17, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 42, 1, 5, nil, nil, nil, 2, 5, 20 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 35, nil, nil, nil, 2, 8, 9, 1, 20, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 1, 329, 2, 73, 15, 1, 119, 14, 3, 60, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 70, nil, nil, nil, 8, 4, 21, 2, 17, 19, 1, 25, 17 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 40, nil, nil, nil, 1, 17, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 0.9924, 393, 2, 109, 16, 3, 66, 15, 1, 162, 14 },
							{ 44, 0.0076, 3, nil, nil, nil, 4, 3, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 92, nil, nil, nil, 8, 6, 20, 9, 37, 19, 3, 14, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 42, 1, 5, nil, nil, nil, 2, 5, 21 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 32, nil, nil, nil, 1, 12, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 1, 340, 2, 95, 16, 3, 63, 15, 1, 113, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 61, nil, nil, nil, 10, 3, 21, 9, 21, 20, 3, 13, 19 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 26, nil, nil, nil, 3, 6, 9, 1, 12, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 0.9865, 366, 2, 108, 15, 1, 122, 14, 3, 51, 13 },
							{ 44, 0.0135, 5, nil, nil, nil, 4, 5, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 76, nil, nil, nil, 6, 6, 19, 2, 29, 18, 1, 20, 18 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 0.9864, 290, 1, 124, 9, 2, 54, 9, 3, 53, 9 },
							{ 44, 0.0136, 4, nil, nil, nil, 4, 4, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 0.99, 3450, 2, 959, 16, 3, 512, 15, 5, 251, 15 },
							{ 44, 0.01, 35, nil, nil, nil, 4, 24, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 803, 3, 114, 19, 2, 281, 18, 1, 188, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 42, 1, 45, nil, nil, nil, 2, 21, 21, 1, 13, 20 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9954, 652, 14, 429, 233008, 1, 41, 256977, 23, 29, 243557 },
									{ 44, 0.0046, 3, nil, nil, nil, 30, 3, 305188 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 96, nil, nil, nil, 16, 75, 182178 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 90, nil, nil, nil, 31, 64, 214535 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 4, nil, nil, nil, 15, 4, 303556 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 164, nil, nil, nil, 14, 139, 270212, 17, 18, 280523 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 41, nil, nil, nil, 14, 34, 263745 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 11, nil, nil, nil, 14, 8, 292968 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9954, 652, 14, 429, 233008, 1, 41, 256977, 23, 29, 243557 },
									{ 44, 0.0046, 3, nil, nil, nil, 30, 3, 305188 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 96, nil, nil, nil, 16, 75, 182178 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 90, nil, nil, nil, 31, 64, 214535 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 4, nil, nil, nil, 15, 4, 303556 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 172, nil, nil, nil, 24, 38, 271611, 25, 21, 272715, 26, 13, 270133 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 21, nil, nil, nil, 24, 7, 258455 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 19, nil, nil, nil, 25, 8, 278424 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 903, 15, 129, 234419, 27, 269, 207945, 14, 217, 224890 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 110, nil, nil, nil, 27, 42, 198007, 15, 24, 194900, 14, 27, 211654 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 138, nil, nil, nil, 14, 30, 261160, 15, 36, 262276, 27, 35, 221550 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 64, nil, nil, nil, 15, 34, 207189 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 9, nil, nil, nil, 18, 5, 146780 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 4, nil, nil, nil, 15, 4, 216578 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 271, nil, nil, nil, 28, 262, 322723 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 39, nil, nil, nil, 29, 39, 276176 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 18, nil, nil, nil, 12, 18, 328935 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 1086, 16, 811, 267576, 22, 81, 312246, 23, 33, 302443 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 191, nil, nil, nil, 16, 151, 243231, 18, 14, 251078 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 171, nil, nil, nil, 16, 141, 285698 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 72, nil, nil, nil, 15, 21, 291967, 14, 23, 321574, 18, 15, 225728 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 6, nil, nil, nil, 18, 6, 224534 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 6, nil, nil, nil, 22, 3, 288665 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 1045, 19, 250, 424449, 14, 733, 415196, 17, 14, 437340 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 140, nil, nil, nil, 14, 104, 401642, 19, 36, 408325 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 2394, 16, 1725, 308914, 15, 105, 336501, 19, 136, 296861 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 397, nil, nil, nil, 16, 268, 295023, 19, 38, 278809, 18, 33, 298969 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 286, nil, nil, nil, 16, 204, 355843, 15, 23, 360452, 22, 24, 361338 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 67, nil, nil, nil, 15, 19, 306431, 16, 26, 339680 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 3, nil, nil, nil, 14, 3, 310240 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 477, 14, 431, 246664, 17, 17, 268724 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 76, nil, nil, nil, 14, 69, 236717 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 65, nil, nil, nil, 14, 65, 286969 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 1273, 14, 857, 230197, 15, 113, 252319, 18, 73, 282792 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 158, nil, nil, nil, 14, 119, 205193, 15, 15, 192631 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 166, nil, nil, nil, 14, 121, 277980, 15, 16, 285330, 18, 14, 287198 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 77, nil, nil, nil, 15, 33, 282926, 18, 14, 309368, 14, 19, 287195 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 11, nil, nil, nil, 15, 11, 235527 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 8, nil, nil, nil, 15, 4, 320815 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 369, nil, nil, nil, 14, 331, 266913, 17, 20, 261451 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 58, nil, nil, nil, 12, 54, 244307 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 56, nil, nil, nil, 14, 50, 276264 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 1229, 14, 814, 206940, 15, 94, 228553, 18, 83, 231311 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 209, 14, 159, 192231, 18, 19, 181964 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 175, nil, nil, nil, 14, 110, 225902, 15, 22, 240957, 18, 17, 245671 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 72, nil, nil, nil, 15, 26, 214272, 18, 17, 190604, 14, 17, 223722 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 11, nil, nil, nil, 18, 5, 175799 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 9, nil, nil, nil, 15, 6, 235420 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 950, 14, 837, 239723, 17, 25, 245983, 19, 44, 242241 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 144, nil, nil, nil, 14, 136, 224225 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 142, nil, nil, nil, 14, 127, 263910 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9983, 1731, 14, 1184, 217869, 15, 138, 224287, 1, 61, 230907 },
									{ 44, 0.0017, 3, nil, nil, nil, 21, 3, 236730 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 313, 14, 232, 209274, 15, 24, 196527, 22, 25, 196396 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 260, nil, nil, nil, 14, 165, 249650, 1, 19, 249970, 23, 14, 251778 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 85, nil, nil, nil, 15, 36, 230179, 1, 12, 244210, 14, 18, 219232 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 10, nil, nil, nil, 18, 7, 154446 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 16, nil, nil, nil, 20, 10, 235357 },
								},
							},
						},
					},
					["3492"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 2729, 16, 2026, 437291, 15, 110, 446277, 1, 58, 443777 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 471, nil, nil, nil, 16, 347, 427222, 18, 41, 418725, 15, 19, 428392 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 365, 16, 280, 467433, 15, 22, 488897, 22, 26, 477944 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 53, nil, nil, nil, 15, 17, 369384, 16, 23, 241954 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 5, nil, nil, nil, 16, 5, 123128 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 533, 14, 482, 230730, 17, 24, 247203 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 102, nil, nil, nil, 14, 102, 212094 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 79, nil, nil, nil, 14, 64, 259036 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 1431, 14, 1015, 189354, 22, 109, 197853, 1, 44, 204891 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 317, 14, 244, 162335, 18, 34, 166127 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 206, nil, nil, nil, 14, 128, 224144, 23, 12, 222904, 1, 12, 223720 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 69, nil, nil, nil, 14, 23, 170115, 20, 21, 229896, 18, 15, 123257 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 12, nil, nil, nil, 18, 7, 120859 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 6, nil, nil, nil, 1, 3, 202637 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 5793, 14, 4691, 246343, 19, 510, 412989, 17, 117, 239169 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 1133, 14, 979, 225308, 19, 97, 403166, 17, 17, 255787 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 981, 14, 834, 263551, 17, 33, 270319, 19, 65, 266514 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9989, 14236, 14, 9555, 205073, 15, 811, 217777, 1, 347, 220752 },
									{ 44, 0.0011, 16, nil, nil, nil, 4, 7, 312986 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 2808, 14, 1985, 187504, 18, 189, 186971, 15, 124, 187502 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 2475, 14, 1686, 238491, 15, 176, 249843, 18, 139, 249483 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 619, nil, nil, nil, 15, 212, 220249, 14, 177, 222644, 18, 104, 133261 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 128, nil, nil, nil, 18, 41, 127557, 14, 56, 155595, 20, 31, 168598 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 115, nil, nil, nil, 15, 43, 228714, 1, 19, 226643, 14, 26, 249428 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 104, nil, nil, nil, 12, 97, 289880 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 7, nil, nil, nil, 13, 7, 261793 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 8, nil, nil, nil, 12, 8, 291338 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 1280, 14, 902, 241882, 1, 50, 250162, 15, 84, 251758 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 235, nil, nil, nil, 16, 161, 203226, 17, 22, 148413, 15, 16, 218814 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 185, nil, nil, nil, 14, 128, 266257, 1, 14, 266825, 18, 14, 267294 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 104, nil, nil, nil, 12, 97, 289880 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 7, nil, nil, nil, 13, 7, 261793 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 8, nil, nil, nil, 12, 8, 291338 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 1280, 14, 902, 241882, 1, 50, 250162, 15, 84, 251758 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 235, nil, nil, nil, 16, 161, 203226, 17, 22, 148413, 15, 16, 218814 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 185, nil, nil, nil, 14, 128, 266257, 1, 14, 266825, 18, 14, 267294 },
								},
							},
						},
					},
				},
			},
		},
		["255"] = {
			["prefix"] = "C8PAAAAAAAAAAAAAAAAAAAAAAM",
			["builds"] = {
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzM2mxYGzgx0MAAAADAwy2MjlhZmxMzAAzYDMGmZzAA",
				"WgBmxoxyAYmgtZmZmxY2mHAAAAAAwMmZmhZMmxMYMNDAAAwAAzssMzYBzMzYMzAwM2wixYmZxAA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzM2MGzYGWGTzAAAAMAALbzMWGmZGzYMAMjNwYYmNDA",
				"WgBmxoxyAYmgtZmZmxY2mHAAAAAAwMmZmx2MGzYGWGTzAAAAMAwMLLzMWwMz4BGjBgZsBGjZmNDA",
				"WgBmxoxyAYmgtZmZmZGz28AAAAAAAmxMzM2MGzYGWGTzAAAAMAwYZZmxCmZGzYMAMjNwYMzsZAA",
				"gxMG2ILwMM0gFzMzMzMWGAAAAAAmZmZmhZMmxMYMNDAAAwAgHYssMzYhZmZGzMGwMbAYMmZ2MAA",
				"gxMGWILwMM0gFzMzMzMWGAAAAAAmxMzM2mxYGzwyYaGAAAgBAzYZZmxCzMDPwYMgZ2AwYMzsZAA",
				"gxMG2ILwMM0gFzMzMzMWGAAAAAAmxMzMMjhxMsMmmBAAAYAwDMWWmZegFmZGmxYAzsBMMGzMbGAA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzM2mxYGzgx0MAAAADAwy2MjlZMzwMGDAzYDMGmZzAA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzM2MGzYGMmmBAAAYAAW2mZsMMzMmxYAYGbwMGmZzAA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzM2mxYGzgx0MAAAADAwy2MjlhZmZMGDAzYDLGDzsZAA",
				"WgBmxoxyAYmgtZmZmxY2mHAAAAAAwMmZmhZMmxMYMNDAAAwAAzssMzYBzMzYMzAwM2wixYmZzAA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzMMjhxMsMmmBAAAYAAW2mZsMjZGmxYAYGbMMGmZxAA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzM2MGzYG2GTzAAAAMAALbzMWGmZGzYMAMjNwYYmNDA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzMMjxMmBjpZAAAAGAgltZGLzYmxYMzAwM2wixwMLGAA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzMYMmxMYMNDAAAwAAssNzYZYmZmZMGAmxGWMGmZzAA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzM2MGzYGWGTzAAAAMAALbzMWmxMDzYMAMjNwYYmNDA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzM2MGzYGMmmBAAAYAAW2mZsMMzMmZGDAzYDMGmZzAA",
				"WgBmxoxyAYmgtZmZmxY2mBAAAAAwMmZmxmxYGzwyYaGAAAgBAGLLzMWwMzYGjBgZsBGjZmNDA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzM2mxYGzgx0MAAAADAwy2MjlhZmxMGDAzYDMGmZzAA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMzM2MGzYGWGTzAAAAMAALbzMWGmZGzYMAMjNwYYmFDA",
				"WgBmxoxyAYmgtZmZmxMz2MAAAAAAmxMmxmxYGzgx0MAAAADAwy2MjlhZmZmxYAYGbYxYYmNDA",
				"WgBmxoxyAYmgNjZmxwyAAAAAAwMmxMYMmxMYMNDAAAwAgZssMzMLMzMzMzMAwMWYWMGzMbGAA",
				"WgBmxoxyAYmgNjZmxwyAAAAAAwMmZmhZMmxMYMNDAAAwAgZmllZmHYhZmZGzMzAwMWAjxMziBA",
				"gxMG2ILwMM0gFzMzMzMWGAAAAAAmZmZmhZMmxMYMNDAAAwAgHYssMzYhZmZGzMGwMbAYMmZWMAA",
				"WgBmxoxyAYmgNjZmxwyAAAAAAwMmZmhZMmxMYMNDAAAAAMjllZmZhZmZmZmBAmxCDjxMzmBA",
				"WgBmxoxyAYmgNjZmxwyAAAAAAwMmxM2mxYGzgx0MAAAADAmZWWmZegFmZmZMGDAzYBLzYMzsZAA",
				"WgBmxoxyAYmgNjZmxwyAAAAAAwMmZmBjxMmBjpZAAAAGAMjllZmZxMzMzMjBAmxCzixYGbGAA",
				"gxMG2ILwMM0gFzMzMmxyAAAAAAwMmZmhZMmxMYMNDAAAAAMssMzML8AzMz8AzMAmZDYWMGzMbGAA",
				"WgBmxoxyAYmgtZMzMGzyAAAAAAwMmxMLmxYGzgx0MAAAADAmZ2WmZmFMzMjZmBAzYZDGDjNDA",
				"gxMG2ILwMM0gFzMzMzwyAAAAAAwMmZmxyMGzYGMmmBAAAYAgxyyMzsYmZGjxMDYmNAMGzMbGAA",
				"gxMG2ILwMM0gFjZmZmxyAAAAAAwMmZmhZMmxMYMNDAAAAAMssMzMLMzMmHYmBwMbAzixYmZzAA",
				"gxMG2ILwMM0gFjZmxMWGAAAAAAmxMzMMjxMmBjpZAAAAAgZssMzMLMzMGzMGwMbAzixYmZzAA",
				"WgBmxoxyAYmgNjZmxwyAAAAAAwMmxMLmxYGzgx0MAAAADAmZWWmZegFmZmZMzMAYGLbwYMzsZAA",
			},
			["heroTrees"] = {
				["42"] = {
					["name"] = "Sentinel",
					["slug"] = "sentinel",
				},
				["43"] = {
					["name"] = "Pack Leader",
					["slug"] = "pack-leader",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 6, nil, nil, nil, 10, 3, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 0.9527, 161, nil, nil, nil, 16, 104, 22, 12, 37, 16 },
							{ 43, 0.0473, 8, nil, nil, nil, 8, 4, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 35, nil, nil, nil, 16, 25, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 42, 1, 6, nil, nil, nil, 3, 6, 22 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 9, nil, nil, nil, 1, 6, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 1, 122, nil, nil, nil, 19, 3, 23, 20, 77, 20, 4, 22, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 27, nil, nil, nil, 10, 18, 20 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 9, nil, nil, nil, 1, 4, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 0.963, 156, nil, nil, nil, 21, 97, 22, 17, 15, 18, 4, 36, 16 },
							{ 43, 0.037, 6, nil, nil, nil, 8, 6, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 35, nil, nil, nil, 22, 26, 22 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 6, nil, nil, nil, 1, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 0.9713, 169, nil, nil, nil, 11, 88, 20, 12, 44, 17, 13, 19, 17 },
							{ 43, 0.0287, 5, nil, nil, nil, 8, 5, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 34, nil, nil, nil, 3, 26, 22 },
						},
					},
				},
				["16359"] = {
					["10-99"] = {
						["all"] = {
							{ 42, 0.9625, 154, nil, nil, nil, 16, 103, 22, 17, 15, 18, 12, 32, 16 },
							{ 43, 0.0375, 6, nil, nil, nil, 8, 6, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 25, nil, nil, nil, 18, 25, 23 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 8, nil, nil, nil, 3, 8, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 0.95, 133, nil, nil, nil, 14, 78, 22, 12, 32, 16 },
							{ 43, 0.05, 7, nil, nil, nil, 8, 3, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 35, nil, nil, nil, 13, 3, 23, 14, 26, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 42, 1, 5, nil, nil, nil, 14, 5, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 5, nil, nil, nil, 1, 5, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 0.9789, 139, nil, nil, nil, 14, 75, 19, 15, 13, 17, 4, 32, 14 },
							{ 43, 0.0211, 3, nil, nil, nil, 8, 3, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 1, 25, nil, nil, nil, 14, 12, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 13, nil, nil, nil, 4, 7, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 0.9401, 157, nil, nil, nil, 11, 99, 20, 4, 42, 14 },
							{ 43, 0.0599, 10, nil, nil, nil, 8, 10, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 0.8261, 19, nil, nil, nil, 10, 15, 22 },
							{ 43, 0.1739, 4, nil, nil, nil, 8, 4, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 42, 1, 3, nil, nil, nil, 10, 3, 22 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 42, 1, 100, nil, nil, nil, 1, 58, 9, 2, 33, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 42, 0.9512, 1560, 3, 934, 16, 4, 284, 15, 5, 58, 20 },
							{ 43, 0.0488, 80, nil, nil, nil, 6, 17, 18, 7, 18, 17, 8, 37, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 42, 0.9534, 471, nil, nil, nil, 1, 341, 24, 4, 59, 19, 9, 31, 19 },
							{ 43, 0.0466, 23, nil, nil, nil, 6, 3, 20, 8, 13, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 42, 1, 54, nil, nil, nil, 10, 54, 22 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 82, nil, nil, nil, 23, 57, 199153 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 17, nil, nil, nil, 23, 17, 178115 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 7, nil, nil, nil, 23, 4, 260688 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 4, nil, nil, nil, 34, 4, 269117 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 82, nil, nil, nil, 23, 57, 199153 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 17, nil, nil, nil, 23, 17, 178115 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 7, nil, nil, nil, 23, 4, 260688 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9701, 162, 23, 72, 243619, 30, 14, 242886, 24, 21, 244705 },
									{ 43, 0.0299, 5, nil, nil, nil, 25, 5, 256772 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 8, nil, nil, nil, 23, 8, 198480 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 16, nil, nil, nil, 23, 13, 265283 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 14, nil, nil, nil, 24, 7, 280586 },
								},
							},
						},
					},
					["3421"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9007, 127, 23, 85, 308395, 24, 23, 302866 },
									{ 43, 0.0993, 14, nil, nil, nil, 33, 14, 255541 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 15, nil, nil, nil, 23, 15, 246287 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 25, nil, nil, nil, 23, 22, 342871 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 16, nil, nil, nil, 24, 7, 305871 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 8, nil, nil, nil, 23, 5, 315341 },
								},
							},
						},
					},
					["3429"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9608, 368, 23, 192, 333807, 24, 60, 311997, 30, 23, 311391 },
									{ 43, 0.0392, 15, nil, nil, nil, 31, 8, 348489 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 72, nil, nil, nil, 26, 36, 273790 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 0.9231, 48, nil, nil, nil, 23, 26, 352574, 24, 12, 360341 },
									{ 43, 0.0769, 4, nil, nil, nil, 31, 4, 358639 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 8, nil, nil, nil, 24, 5, 282132 },
								},
							},
						},
					},
					["3445"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 203, 23, 119, 242999, 24, 29, 246946, 30, 13, 230738 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 32, nil, nil, nil, 23, 25, 208638 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 35, nil, nil, nil, 23, 26, 287652 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 16, nil, nil, nil, 24, 9, 293495 },
								},
							},
						},
					},
					["3455"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9731, 217, 23, 135, 220663, 24, 34, 225587, 2, 12, 235896 },
									{ 43, 0.0269, 6, nil, nil, nil, 29, 6, 226301 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 42, nil, nil, nil, 23, 33, 195172 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 0.875, 28, nil, nil, nil, 23, 25, 243835 },
									{ 43, 0.125, 4, nil, nil, nil, 29, 4, 237427 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 16, nil, nil, nil, 24, 12, 191203 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 3, nil, nil, nil, 24, 3, 178279 },
								},
							},
						},
					},
					["3470"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9876, 318, 23, 175, 227013, 24, 43, 225570, 30, 19, 228833 },
									{ 43, 0.0124, 4, nil, nil, nil, 31, 4, 235073 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 51, nil, nil, nil, 23, 38, 189512 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 35, nil, nil, nil, 23, 24, 244165 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 17, nil, nil, nil, 24, 10, 241244 },
								},
							},
						},
					},
					["3492"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9519, 376, 23, 214, 447058, 24, 47, 441041, 3, 49, 453549 },
									{ 43, 0.0481, 19, nil, nil, nil, 31, 9, 453869 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 57, nil, nil, nil, 23, 31, 403730, 24, 13, 422742 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 0.9412, 48, nil, nil, nil, 23, 35, 477230 },
									{ 43, 0.0588, 3, nil, nil, nil, 31, 3, 475246 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 8, nil, nil, nil, 23, 5, 361790 },
								},
							},
						},
					},
					["3497"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 240, 23, 170, 202169, 24, 27, 204713, 2, 15, 200418 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 44, nil, nil, nil, 23, 37, 153098 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 40, nil, nil, nil, 23, 33, 222492 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 19, nil, nil, nil, 24, 11, 228749 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9467, 160, nil, nil, nil, 26, 125, 257009, 27, 23, 234408, 28, 12, 244739 },
									{ 43, 0.0533, 9, nil, nil, nil, 29, 5, 266311 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 21, nil, nil, nil, 26, 21, 223858 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 15, nil, nil, nil, 26, 15, 287984 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9505, 2321, 23, 1284, 220890, 24, 312, 222364, 30, 115, 226896 },
									{ 43, 0.0495, 121, nil, nil, nil, 31, 29, 248711, 25, 27, 235961, 32, 17, 339434 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 457, 23, 276, 192627, 24, 57, 198973, 30, 32, 188374 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 0.9599, 407, 23, 237, 241619, 24, 60, 259651, 30, 20, 252668 },
									{ 43, 0.0401, 17, nil, nil, nil, 31, 9, 327731 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 42, 1, 141, nil, nil, nil, 24, 69, 183662, 23, 41, 202383, 30, 15, 158509 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 8, nil, nil, nil, 24, 8, 175409 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 1, 29, nil, nil, nil, 23, 14, 225767, 24, 15, 236844 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9595, 213, 23, 128, 245805, 24, 24, 246805, 3, 20, 240739 },
									{ 43, 0.0405, 9, nil, nil, nil, 25, 6, 263675 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 42, nil, nil, nil, 23, 29, 210402 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 0.9063, 29, nil, nil, nil, 23, 22, 252319 },
									{ 43, 0.0938, 3, nil, nil, nil, 25, 3, 266846 },
								},
							},
						},
					},
					["all"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 42, 0.9595, 213, 23, 128, 245805, 24, 24, 246805, 3, 20, 240739 },
									{ 43, 0.0405, 9, nil, nil, nil, 25, 6, 263675 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 42, 1, 42, nil, nil, nil, 23, 29, 210402 },
								},
							},
							["median"] = {
								["all"] = {
									{ 42, 0.9063, 29, nil, nil, nil, 23, 22, 252319 },
									{ 43, 0.0938, 3, nil, nil, nil, 25, 3, 266846 },
								},
							},
						},
					},
				},
			},
		},
		["256"] = {
			["prefix"] = "CAQAAAAAAAAAAAAAAAAAAAAAAADs",
			["builds"] = {
				"MDzyMjxMzMMbzgZmZYGAAAAAAAAAAjZWmBzMzwMmZATzEzAmZBDhxsMAjBLAAwYmxYwMAzMzEMD",
				"MDWmZMmBmZbmtZmZmxMDAAAAAAAAAghZZGMzMDzYmBMNTMAzsghwYWGgxgFAAYMzMjBzAMzMTwM",
				"MDWmZMPwMzwMbzwMzMDzAAAAAAAAAAYYWmhZmZGmxMDYamYGwMLYIMmlBYMYBAAGzMGDzMAzMjgZA",
				"MzMWYMGzgZzsNzMzMzMDAAAAAAAAAgxYZGMzMjNjZGsZamYwMDACgZb2WAjNDAAjZmZMYGMzgRwM",
				"MDzyMjxMzMMbzgZmZYGAAAAAAAAAADzyMYmZGmxMDYamYGwMLYIMmlBYMYBAAGzMzYwMAzMzEMD",
				"MDWmZMzMzwMbzgZmZYGAAAAAAAAAADzyMYmZGmxMDYamYGwMLYIMmlBYMYBAAGzMzYwMAzMzEMD",
				"MDWmZMmZGmZbGzMzMjHYGAAAAAAAAAADzyMYmZGmxMDYamYAmZBDhxsMAjBLAAwYmZGDmBYmZmgZA",
				"YmxyDYMzMzMMbwMjZmZAAAAAAAAAAYYWmBzMzgxMD2MNTMYmBABwsNbbgxmBAgxMzMGMDmZwMBzA",
				"YmxyDYMPwMzMMbwMzMzMDAAAAAAAAAADzyMYmZGmhZwmpZiBzMAIAmtZbDM2MAAMmZmxgZwMDmJYG",
				"MzDwyMjZmZGMbzgZmZYGAAAAAAAAAAjZWmBzMzwMmZMQzEzAmZBDhxsMAjBLAAwYmxYYmBYmZEMD",
				"MDWmZMPwMzwMbzwMzMDzAAAAAAAAAAYYWmhZmZGmxMD2MNTMDYmFMEGzyAMGsAAAjZGjBzAMzMCmB",
				"MDWmZMmZGmZbGzMzMjHYGAAAAAAAAAADzyMYmZGmhZATzEDwMLYIMmlBYMYBAAGzMzYYmBYmZmgZA",
				"YmxyDYMPwMzMMbwMzMzMDAAAAAAAAAADzyMYmZGmxMDYamYwMDACgZb22AjNDAAjZmZMYGMzgZCmB",
				"MDWmZMzMzwMbzgZmZYGAAAAAAAAAADzyMYmZGmxMDYamYGwMLYIMmlBYMYBAAGzMzYYmBYmZEMD",
				"MmxyYmBzgZbmtZmZmZmBAAAAAAAAAgZYZGMzMDzwMgpZamBzMAIAmtZbBM2MAAMGzMGmZwMDGBD",
				"MDzyMjxMzMMbzgZmZYGAAAAAAAAAAjxyMYmZGmxMDYamYGwMLYIMmlBYMYBAAGzMzYwMAzMzEMD",
				"MDWmZMPwMzwMbzwMzMDzAAAAAAAAAAYMzyMYmZGmxMDYamYGwMLYIMmlBYMYBAAGzMGDzMAzMjgZA",
				"MzMWYMGzgZzsNzMzMzMDAAAAAAAAAgxYZGMzMjNjZGDmmJGMzAgAY2mtFwYzAAwYmZGDmBzMYEMD",
				"MDWmZMzMzwMbzgZmZYGAAAAAAAAAAjZWmBzMzwMmZATzEzAmZBDhxsMAjBLAAwYmxYwMAzMzEMD",
				"MDWmZMmZGmZbGzMzMjHYGAAAAAAAAAAjZWmBzMzwMmZATzEDwMLYIMmlBYMYBAAGzMGDmBYmZmgZA",
				"MDWmZMmZGmZbGzMzMjHYGAAAAAAAAAADzyMYmZGmhZwmpZiBYmFMEGzyAMGsAAAjZmZMYGgZmZCmB",
				"MDWmZMPwMzwMbzwMzMDzAAAAAAAAAAYYWmhZmZGmxMDYamYGwMLYIMmlBYMYBAAGzMGDmBYmZmgZA",
				"MDzyMjxMzMMbzgZmZYGAAAAAAAAAADzyMMzMzwMmZATzEzAmZBDhxsMAjBLAAwYmxYwMAzMzEMD",
				"MDWmZMPwMzwMbzwMzMDzAAAAAAAAAAYYWmBzMzwMmZATzEzAmZBDhxsMAjBLAAwYmZGDmBYmZmgZA",
				"MDWmZMmBmZbmtZmZmxMDAAAAAAAAAgxYZGMzMDzYmBMNTMAzsghwYWGgxgFAAYMzMjBzAMzMTwM",
				"MDzyMjxMzMMbzgZmZYGAAAAAAAAAAjZWmBzMzgxMD2MNTMDYmFMEGzyAMGsAAAjZGjBzAMzMTwM",
				"MzMWYMGzgZzsNzMzMzMDAAAAAAAAAgxYZGMzMDGzMGbmmJGMzAgAY2mtFwYzAAwYmZGDmBzMYEMD",
				"MDWmZMzMzwMbzgZmZYGAAAAAAAAAADzyMjZmZGGmZwmpZiZAzsghwYWGgxgFAAYMzYMYGgZmZCmB",
				"MDzyMjxMzMMbzgZmZYGAAAAAAAAAADzyMYmZGMMD2MNTMDYmFMEGzyAMGsAAAjZmZMMzAMzMTwM",
				"MDzyMjxMzMMbzgZmZYGAAAAAAAAAADzyMYmZGmxMDYamYGwMLYIMmlBYMYBAAGzMzYYmBYmZEMD",
				"MDWmZMzMzwMbzgZmZYGAAAAAAAAAAjZWmZMzMzwwMDYamYGwMLYIMmlBYMYBAAGzMGDmBYmZmgZA",
				"MDzyMjxMzMMbzgZmZYGAAAAAAAAAADzyMjZmZGmHwMDYamYGwMLYIMmlBYMYBAAGzMGDmBYmZmgZA",
				"MDWmZMmZGmZbGzMzMjHYGAAAAAAAAAAjxyMYmZGmxMDYamYAmZBDhxsMAjBLAAwYmZGDmBYmZmgZA",
				"MDWmZMzMzwMbzgZmZYGAAAAAAAAAAjZWmBzMzgxMDYamYGwMLYIMmlBYMYBAAGzMGDzMAzMzEMD",
				"MDzyMjxMzMMbzgZmZYGAAAAAAAAAAjZWmBzMzgxMDYamYGwMLYIMmlBYMYBAAGzMGDzMAzMzEMD",
				"MDzyMjxMzMMbzgZmZYGAAAAAAAAAADzyMYmZGmhZwmpZiZAzsghwYWGgxgFAAYMzMjBzAMzMTwM",
				"MmxyYmxYmHwgZbmZmZmZAAAAAAAAAAYGWmBzMzgxMDYammZwMDACgZb22AjNDAAjxMjBzgZGMTwA",
				"MGWmZmBDmZbmtZmZmxMDAAAAAAAAAgZYZGMzMDmxMgpZamBYmNMEGzyAMGsAAAjxMjBzAMzMTwA",
				"MGWmZmBDmZbmtZmZmxMDAAAAAAAAAgZYZGMzMDzYmBMNTzMAzsghwYWGgxgFAAYMmZMYGgZmRwA",
				"MDWmZMmBmZbmtZmZmxMDAAAAAAAAAgxYZGMzMjNjZGsZamYAmZDDhxsMAjBLAAwYmZGDmBYmZEMD",
				"MmxyYmBzgZbmtZmZmZmBAAAAAAAAAgZYZGMzMDzYmBMNTzMYmBABwsNbLgxmBAgxYmxgZwMDGBD",
			},
			["heroTrees"] = {
				["18"] = {
					["name"] = "Voidweaver",
					["slug"] = "voidweaver",
				},
				["20"] = {
					["name"] = "Oracle",
					["slug"] = "oracle",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 0.7297, 27, nil, nil, nil, 2, 18, 9 },
							{ 18, 0.2703, 10, nil, nil, nil, 4, 10, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.919, 386, nil, nil, nil, 33, 49, 21, 34, 37, 20, 35, 126, 19 },
							{ 18, 0.081, 34, nil, nil, nil, 13, 4, 14, 4, 30, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 1, 52, nil, nil, nil, 1, 25, 20, 25, 16, 19 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 0.76, 19, nil, nil, nil, 1, 6, 9 },
							{ 18, 0.24, 6, nil, nil, nil, 4, 6, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.8898, 331, nil, nil, nil, 26, 112, 22, 31, 31, 18, 24, 57, 17 },
							{ 18, 0.1102, 41, nil, nil, nil, 13, 3, 15, 4, 34, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 1, 61, nil, nil, nil, 32, 29, 18 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 0.7292, 35, nil, nil, nil, 1, 16, 9 },
							{ 18, 0.2708, 13, nil, nil, nil, 4, 13, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.9078, 394, nil, nil, nil, 36, 147, 20, 31, 53, 19, 3, 51, 17 },
							{ 18, 0.0922, 40, nil, nil, nil, 18, 36, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 1, 84, nil, nil, nil, 3, 14, 21, 35, 47, 20 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 0.7903, 49, nil, nil, nil, 2, 16, 9 },
							{ 18, 0.2097, 13, nil, nil, nil, 4, 13, 7 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.8657, 419, nil, nil, nil, 14, 63, 21, 21, 55, 20, 5, 140, 17 },
							{ 18, 0.1343, 65, 4, 62, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 0.9419, 81, nil, nil, nil, 14, 13, 23, 1, 42, 20, 7, 14, 19 },
							{ 18, 0.0581, 5, nil, nil, nil, 4, 5, 15 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 12, nil, nil, nil, 14, 9, 23 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 0.8654, 45, nil, nil, nil, 2, 17, 9 },
							{ 18, 0.1346, 7, nil, nil, nil, 4, 7, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.8797, 373, nil, nil, nil, 12, 37, 23, 30, 146, 22, 31, 34, 19 },
							{ 18, 0.1203, 51, nil, nil, nil, 4, 47, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 0.9556, 86, nil, nil, nil, 30, 53, 22, 3, 15, 20 },
							{ 18, 0.0444, 4, nil, nil, nil, 4, 4, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 3, nil, nil, nil, 23, 3, 21 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 0.7381, 31, nil, nil, nil, 22, 8, 9 },
							{ 18, 0.2619, 11, nil, nil, nil, 4, 11, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.8905, 358, nil, nil, nil, 23, 114, 20, 24, 68, 19, 25, 55, 18 },
							{ 18, 0.1095, 44, nil, nil, nil, 13, 6, 22, 4, 38, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 0.8889, 72, nil, nil, nil, 3, 12, 23, 1, 26, 20, 7, 13, 20 },
							{ 18, 0.1111, 9, nil, nil, nil, 13, 4, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 9, nil, nil, nil, 3, 5, 24 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 0.5556, 15, nil, nil, nil, 1, 7, 8 },
							{ 18, 0.4444, 12, nil, nil, nil, 4, 12, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.859, 335, nil, nil, nil, 26, 115, 22, 11, 48, 22, 25, 64, 19 },
							{ 18, 0.141, 55, nil, nil, nil, 27, 52, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 0.931, 54, nil, nil, nil, 28, 5, 24, 26, 30, 22 },
							{ 18, 0.069, 4, nil, nil, nil, 4, 4, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 3, nil, nil, nil, 29, 3, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 0.7632, 29, nil, nil, nil, 1, 8, 9 },
							{ 18, 0.2368, 9, nil, nil, nil, 15, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.855, 395, nil, nil, nil, 16, 153, 22, 17, 60, 22, 6, 37, 18 },
							{ 18, 0.145, 67, nil, nil, nil, 18, 50, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 0.8939, 59, nil, nil, nil, 19, 16, 21, 1, 19, 20, 20, 14, 19 },
							{ 18, 0.1061, 7, nil, nil, nil, 4, 7, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 3, nil, nil, nil, 1, 3, 21 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 0.7963, 344, nil, nil, nil, 1, 104, 9, 2, 88, 9, 3, 59, 9 },
							{ 18, 0.2037, 88, 4, 78, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.8788, 3713, 5, 1171, 17, 6, 448, 17, 7, 409, 15 },
							{ 18, 0.1212, 512, 4, 412, 13, 8, 21, 22, 9, 38, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 0.9505, 825, nil, nil, nil, 10, 4, 24, 11, 116, 23, 12, 90, 23 },
							{ 18, 0.0495, 43, nil, nil, nil, 13, 10, 17, 4, 33, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 84, nil, nil, nil, 7, 16, 24, 14, 24, 23, 3, 13, 23 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 18, 0.6, 6, nil, nil, nil, 41, 6, 285050 },
									{ 20, 0.4, 4, nil, nil, nil, 38, 4, 341271 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 18, 0.6, 6, nil, nil, nil, 41, 6, 285050 },
									{ 20, 0.4, 4, nil, nil, nil, 38, 4, 341271 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 18, 1, 3, nil, nil, nil, 15, 3, 302528 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 18, 1, 14, nil, nil, nil, 37, 5, 269925 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 18, 1, 4, nil, nil, nil, 37, 4, 257925 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 18, 0.6875, 11, nil, nil, nil, 15, 11, 238374 },
									{ 20, 0.3125, 5, nil, nil, nil, 38, 5, 249165 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 18, 1, 15, nil, nil, nil, 15, 10, 237667 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 18, 0.8684, 66, nil, nil, nil, 15, 42, 234582, 37, 17, 245673 },
									{ 20, 0.1316, 10, nil, nil, nil, 38, 10, 249165 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 18, 1, 15, nil, nil, nil, 15, 11, 232794 },
								},
							},
							["median"] = {
								["all"] = {
									{ 18, 1, 6, nil, nil, nil, 15, 6, 258195 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 18, 0.7093, 244, nil, nil, nil, 15, 226, 201784, 4, 13, 217450 },
									{ 20, 0.2907, 100, nil, nil, nil, 38, 29, 257488, 39, 25, 190382, 40, 19, 164159 },
								},
							},
						},
					},
				},
			},
		},
		["257"] = {
			["prefix"] = "CEQAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGmlZYmZmhZMzAYmCgZWwQYMLDwYgFjZWA0MmZMGMDwMzMwA",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDmZmxmxMD2wMFAzshhwYWGgxALGzsAoZMzYMYGgZmBMA",
				"ADAAAAAAgZmxsMMjZGDzwYZmZmBAAAwYmlZwMzM2MmZMgZKAmZBDhxsNAjBWMzMLAaGzMGDmBYmZAD",
				"wYAAAAAAAMmxsMYMzMDzMDLzMzMAAAAGzsMDmZmBjZGDYmCAMzmZysZAgxgNzM2A0MmZMGmZ2WGgBMA",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDmZmx2MmZAMTBwMLYIMmlBYMwixMLAaGzMGDmBYmZAD",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDmZmx2MmZAMTBwMbYIMmlBYMwixMLAaGzMGDmBYmZAD",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDmZmhZMzAYmCgZWwQYMbDwYgFjZWA0MmZMGMDwMzMwA",
				"wYAAAAAAgZzwYWGMmZmZMzMjlZmZAAAAYMWmBzMzYzYmxAmpAAzsZmMbGAYMYzYsAoZMzYMMzstMADYA",
				"wYAAAAAAgZzwYWGwMzMjZmZsMzMzAAAAYMzyMYmZGbGzMGwMFAYmNzkZzAAjBbGjFANjZGjBzstMADYA",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDmZmx2MmZAMTBwMLYIMmtBYMwiZmBgmxMjxgZAmZGwA",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGmlZwMzM2mxMD2wMFAzshhwYWGgxALGzsAoZMzYMYGgZmBMA",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGmlZGzMzMMPgZGAzUAMzCGCjZbAGDsYMzCgmxMjxgZAmZmBGA",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDmZmhZMzAYmCgZWwQYMLDwYgFjZWA0MmZMGMDwMzMwA",
				"ADAAAAAAgZmxsMmZMzYYGYZmZmBAAAwYmlZwMzM2mxMDgZKAmZDDhxsMAjBWMzMLAaGzMGDmBYmZAD",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDzMzMMjZGAzUAMzCGCjZbAGDsYMzCgmxMPgxgZAmZmBGA",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDmZmhZMzgNMTBwMbYIMmlBYMwixMLAaGzMGDmBYmZAD",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDmZmxmxMD2wMFAzsghwYWGgxALGzsAoZMzYMYGgZmBMA",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDmZmhZMzAYmCgZWwQYMbDwYgFzMDANjZGjBzAMzMDMA",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDmZmhZMzgNMTBwMLYIMmlBYMwixMLAaGzMGDmBYmZAD",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDmZmhZMzgNMTBwMLYIMmtBYMwixMLAaGzMGDmBYmZAD",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMDmZmhZMzAYmCgZ2wQYMLDwYgFjZWA0MmZMGMDwMzMwA",
				"wYAAAAAAAMMzsMgZmZYmZGLzMzMAAAAGzsMDmZmxmxMjBMTBAmZzMZ2MAwYwmZGLAaGzMGDmZbZAGwA",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGzsMzYmZmhhZGAzUAMzCGCjZbAGDsYMzCgmxMjxgZAmZmBGA",
				"wYAAAAAAAMzMmlxMjZGDzALzMzMAAAAGmlZYmZmx2MmZAMTBwMLYIMmlBYMwixMLAaGzMGDmBYmZAD",
				"ADAAAAAAgZmxsMmZMzYYGYZmZmBAAAwYmlZwMzMMjZGshZKAmZDDhxsMAjBWMzMLAaGzMGDmBYmZAD",
				"ADAAAAAAYBmZ2GzMmZMMDzsMzYGAAAAzYWmBzMzwMmZAMTNAmZBDhxsMAjBWMzMLAaGjxYwMAzMzAD",
				"ADAAAAAAYBmZWGzMmZMMDzsMzYGAAAAzYWmBzMzwMmZAMTBwMLYIMmlBYMwiZmZBQzYMGDzMAzMzAD",
				"ADAAAAAAYBmZWGzMmZMMDzsMzYGAAAAzYWmBzMzwMMDgZqBwMLYIMmlBYMwiZmZBQzYMGDzMAzMzAD",
				"ADAAAAAAYBmZWGzMmZMMDzsMzYGAAAAzYWmBzMzwMMDgZqBwMbYIMmlBYMwiZmZBQzYMGDzMAzMzAD",
				"ADAAAAAAYBmZWGzMmZMMDzsMzYGAAAAzYWmBzMzwMmZAMTNAmZBDhxsMAjBWMzMLAaGjxYwMAzMzAD",
				"ADAAAAAAYBmZWGzMmZMMDzsMzYGAAAAzYWmBzMzwMMjBMTBwMLYIMmtBYMwiZmZBQzYmxYYmBYmZAD",
				"wYAAAAAAAgZmlxMjZmZYmZYZGmBAAAwwsMDzMzMYGzAYmaAgZWMTmFDAMGsZmZ2A0MMjxwMz2yAMDMA",
				"wYAAAAAAAgZmlxYMzMDzMzYZGmBAAAwwsMDzMzMMDzYAzUAgZWMTmFDAMGsZmZWA0MmZMGmZ2WGgBMA",
				"wYAAAAAAgZBGzygxMzMjZmZsMzYGAAAADzyMMzMzgZMDgZqBAmZxMZWMAwYwmxMLAaGmxYYmZbZAmBGA",
				"wYAAAAAAAgZmlxYMzMDzMzYZGmBAAAwwsMDzMzMYGzAYmaAgZWMTmFDAMGsZmZWA0MMjxwMz2yAMDMA",
				"ADAAAAAAYBmZ2GzMmZMMDzsMzYGAAAAzYWmBzMzwMmZAMTBwMLYIMmlBYMwiZmZBQzYMGDzMAzMzAD",
				"ADAAAAAAYBmZWGzMmZMMDzsMzYGAAAAzYWmBzMzwMmZAMTNAmZDDhxsMAjBWMzMLAaGMGDzMAzMzAD",
				"ADAAAAAAYBmZWGzMmZMMDzsMzYGAAAAzYWmBzMzwMjZAMTNAmZBDhxsNAjBWMzMLAywMGDzMAzMzAD",
			},
			["heroTrees"] = {
				["19"] = {
					["name"] = "Archon",
					["slug"] = "archon",
				},
				["20"] = {
					["name"] = "Oracle",
					["slug"] = "oracle",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 1, 122, nil, nil, nil, 13, 42, 9, 2, 37, 9, 3, 22, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.9883, 1526, 1, 605, 17, 14, 69, 17, 2, 306, 15 },
							{ 19, 0.0117, 18, nil, nil, nil, 8, 3, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 1, 457, 1, 216, 19, 25, 33, 21, 16, 94, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 44, nil, nil, nil, 21, 9, 22, 1, 31, 21 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 0.9587, 116, nil, nil, nil, 1, 42, 9, 3, 33, 9, 21, 26, 9 },
							{ 19, 0.0413, 5, nil, nil, nil, 4, 5, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.9785, 1635, 1, 633, 17, 10, 141, 16, 2, 327, 15 },
							{ 19, 0.0215, 36, nil, nil, nil, 4, 9, 13, 22, 13, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 1, 526, 1, 229, 19, 2, 106, 18, 23, 37, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 40, nil, nil, nil, 24, 30, 21 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 1, 103, nil, nil, nil, 2, 34, 9, 13, 34, 9, 3, 17, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.9782, 1616, 1, 615, 17, 2, 340, 15, 10, 137, 15 },
							{ 19, 0.0218, 36, nil, nil, nil, 8, 7, 15, 4, 13, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 1, 487, 1, 242, 19, 2, 95, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 50, nil, nil, nil, 1, 44, 21 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 0.9783, 135, nil, nil, nil, 2, 42, 9, 1, 36, 9, 3, 18, 9 },
							{ 19, 0.0217, 3, nil, nil, nil, 4, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.9855, 1903, 1, 724, 17, 2, 396, 15, 10, 123, 15 },
							{ 19, 0.0145, 28, nil, nil, nil, 8, 7, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 1, 587, 1, 267, 19, 2, 126, 19, 12, 21, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 68, nil, nil, nil, 17, 57, 22 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 1, 107, 2, 42, 8, 19, 32, 9, 3, 17, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.9873, 1549, 13, 615, 18, 10, 126, 16, 2, 319, 15 },
							{ 19, 0.0127, 20, nil, nil, nil, 9, 3, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 1, 476, 13, 258, 19, 2, 91, 18, 15, 17, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 40, nil, nil, nil, 13, 31, 21 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 1, 115, nil, nil, nil, 1, 40, 9, 3, 20, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.9922, 1522, 1, 609, 17, 10, 134, 16, 14, 54, 16 },
							{ 19, 0.0078, 12, nil, nil, nil, 4, 7, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 1, 487, 1, 249, 19, 2, 93, 18, 18, 49, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 42, nil, nil, nil, 19, 37, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 1, 126, nil, nil, nil, 19, 47, 9, 3, 19, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.976, 1584, 5, 576, 16, 14, 62, 16, 2, 370, 15 },
							{ 19, 0.024, 39, nil, nil, nil, 9, 3, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 1, 421, 2, 108, 19, 1, 191, 18, 20, 27, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 29, nil, nil, nil, 19, 25, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 1, 127, nil, nil, nil, 13, 40, 9, 2, 38, 9, 3, 21, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.9871, 1843, 5, 683, 18, 14, 72, 16, 2, 373, 15 },
							{ 19, 0.0129, 24, nil, nil, nil, 8, 8, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 1, 544, 13, 246, 19, 2, 116, 18, 15, 25, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 56, nil, nil, nil, 16, 20, 22, 5, 33, 21 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 20, 0.9764, 1160, 1, 339, 9, 2, 316, 9, 3, 167, 9 },
							{ 19, 0.0236, 28, nil, nil, nil, 4, 18, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 20, 0.9832, 15038, 5, 5448, 18, 6, 2856, 18, 7, 683, 18 },
							{ 19, 0.0168, 257, nil, nil, nil, 8, 46, 16, 9, 19, 14, 4, 65, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 20, 0.9959, 4804, 1, 2123, 19, 2, 892, 18, 10, 352, 18 },
							{ 19, 0.0041, 20, nil, nil, nil, 8, 16, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 20, 1, 616, 1, 382, 21, 11, 104, 22, 12, 63, 22 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 306, 28, 160, 315322, 29, 50, 291192, 26, 78, 281586 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 32, nil, nil, nil, 27, 10, 250616, 26, 16, 274267 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 29, nil, nil, nil, 28, 17, 291760 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9928, 2217, 28, 1034, 240024, 29, 425, 248845, 31, 190, 260715 },
									{ 19, 0.0072, 16, nil, nil, nil, 33, 9, 267668 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 334, 28, 163, 196199, 29, 60, 211465, 26, 39, 182002 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 0.9902, 406, 28, 202, 260996, 29, 74, 272005, 31, 36, 277036 },
									{ 19, 0.0098, 4, nil, nil, nil, 33, 4, 267668 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 18, nil, nil, nil, 29, 10, 247247 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 4, nil, nil, nil, 29, 4, 219273 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 3, nil, nil, nil, 29, 3, 301908 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 306, 28, 160, 315322, 29, 50, 291192, 26, 78, 281586 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 32, nil, nil, nil, 27, 10, 250616, 26, 16, 274267 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 29, nil, nil, nil, 28, 17, 291760 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9928, 2217, 28, 1034, 240024, 29, 425, 248845, 31, 190, 260715 },
									{ 19, 0.0072, 16, nil, nil, nil, 33, 9, 267668 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 334, 28, 163, 196199, 29, 60, 211465, 26, 39, 182002 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 0.9902, 406, 28, 202, 260996, 29, 74, 272005, 31, 36, 277036 },
									{ 19, 0.0098, 4, nil, nil, nil, 33, 4, 267668 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 18, nil, nil, nil, 29, 10, 247247 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 4, nil, nil, nil, 29, 4, 219273 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 3, nil, nil, nil, 29, 3, 301908 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 354, nil, nil, nil, 26, 104, 269449, 28, 151, 282456, 29, 55, 271960 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 42, nil, nil, nil, 30, 24, 261285 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 38, nil, nil, nil, 26, 17, 278377, 30, 17, 284320 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9909, 3035, 28, 1460, 232168, 29, 598, 233377, 31, 264, 240602 },
									{ 19, 0.0091, 28, nil, nil, nil, 32, 13, 242099, 33, 15, 258506 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 454, 28, 239, 200378, 29, 92, 203697, 31, 39, 215612 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 0.9921, 504, 28, 244, 260794, 29, 111, 261791, 31, 42, 263496 },
									{ 19, 0.0079, 4, nil, nil, nil, 33, 4, 267869 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9671, 206, 28, 79, 259331, 29, 68, 223515, 31, 26, 242753 },
									{ 19, 0.0329, 7, nil, nil, nil, 35, 4, 263039 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 12, nil, nil, nil, 29, 6, 142770 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 32, nil, nil, nil, 28, 15, 254936, 29, 13, 229584 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 270, nil, nil, nil, 30, 156, 321087, 26, 48, 316091, 37, 37, 328469 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 34, nil, nil, nil, 30, 24, 299123 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 22, nil, nil, nil, 26, 7, 326807, 27, 15, 334251 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9928, 2762, 28, 1364, 297032, 29, 532, 302718, 31, 235, 319081 },
									{ 19, 0.0072, 20, nil, nil, nil, 32, 12, 296253 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 0.9904, 413, 28, 234, 250922, 29, 80, 258014, 31, 31, 269301 },
									{ 19, 0.0096, 4, nil, nil, nil, 32, 4, 275503 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 474, 28, 260, 339319, 29, 92, 345981, 31, 41, 344281 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9665, 202, 29, 77, 300752, 28, 72, 305632, 31, 27, 295141 },
									{ 19, 0.0335, 7, nil, nil, nil, 35, 4, 305350 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 14, nil, nil, nil, 29, 8, 205158 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 31, nil, nil, nil, 29, 15, 301046, 28, 12, 327773 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 1038, 28, 482, 434670, 26, 298, 434413, 29, 105, 424122 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 119, nil, nil, nil, 30, 74, 399300, 26, 25, 409065, 29, 14, 399166 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 142, nil, nil, nil, 28, 81, 453674, 26, 37, 443036, 29, 16, 445983 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9906, 5070, 28, 2206, 321428, 29, 922, 331355, 31, 611, 330623 },
									{ 19, 0.0094, 48, nil, nil, nil, 32, 22, 332233, 33, 15, 364712 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 0.9924, 784, 28, 426, 285962, 29, 117, 296246, 31, 84, 303019 },
									{ 19, 0.0076, 6, nil, nil, nil, 32, 6, 306901 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 0.9877, 884, 28, 422, 359512, 29, 185, 361840, 31, 110, 359945 },
									{ 19, 0.0123, 11, nil, nil, nil, 33, 6, 363424 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9548, 169, 29, 63, 283104, 28, 75, 290747, 31, 21, 291658 },
									{ 19, 0.0452, 8, nil, nil, nil, 35, 5, 287382 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 18, nil, nil, nil, 29, 13, 231554 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 0.9091, 30, nil, nil, nil, 29, 14, 305521 },
									{ 19, 0.0909, 3, nil, nil, nil, 35, 3, 300982 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 604, 28, 278, 289369, 29, 111, 269962, 26, 137, 261300 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 71, nil, nil, nil, 26, 20, 234225, 30, 36, 237354, 29, 15, 240368 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 75, nil, nil, nil, 28, 30, 285838, 26, 25, 288299, 29, 13, 259618 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9668, 233, 28, 81, 294036, 29, 76, 292161, 31, 33, 299291 },
									{ 19, 0.0332, 8, nil, nil, nil, 35, 5, 231955 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 45, nil, nil, nil, 29, 21, 237485, 28, 12, 215685 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 47, nil, nil, nil, 28, 21, 322565, 29, 12, 331060 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 554, 28, 243, 280660, 29, 99, 272489, 26, 144, 257626 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 46, nil, nil, nil, 26, 19, 236531, 27, 23, 245930 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 74, nil, nil, nil, 28, 35, 274734, 26, 23, 277897 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9873, 3895, 28, 1794, 211238, 29, 766, 218439, 31, 408, 221867 },
									{ 19, 0.0127, 50, nil, nil, nil, 32, 28, 231155, 33, 19, 226894 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 0.9936, 618, 28, 314, 182098, 29, 110, 185376, 31, 67, 194736 },
									{ 19, 0.0064, 4, nil, nil, nil, 32, 4, 200487 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 0.9866, 661, 28, 330, 241032, 29, 124, 243298, 31, 75, 244793 },
									{ 19, 0.0134, 9, nil, nil, nil, 32, 6, 243698 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9646, 245, 28, 82, 202952, 29, 79, 197427, 31, 42, 223255 },
									{ 19, 0.0354, 9, nil, nil, nil, 35, 5, 179663 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 37, nil, nil, nil, 29, 18, 175505, 28, 16, 174645 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 43, nil, nil, nil, 28, 13, 226276 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 1152, 28, 506, 263870, 26, 324, 247049, 29, 149, 261995 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 116, nil, nil, nil, 30, 61, 219165, 29, 13, 227528, 26, 38, 224720 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 156, nil, nil, nil, 28, 70, 261392, 26, 56, 259944, 29, 20, 269108 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9795, 239, 29, 82, 218339, 28, 83, 226193, 31, 30, 230571 },
									{ 19, 0.0205, 5, nil, nil, nil, 35, 5, 218310 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 23, nil, nil, nil, 29, 13, 161492 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 52, nil, nil, nil, 29, 20, 245438, 28, 20, 231826 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 1008, 26, 441, 574519, 30, 306, 570761, 29, 88, 568866 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 126, nil, nil, nil, 26, 61, 538234, 30, 45, 540508 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 150, nil, nil, nil, 26, 85, 585866, 28, 43, 583425 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9933, 5354, 28, 2287, 443303, 29, 979, 448514, 31, 637, 447755 },
									{ 19, 0.0067, 36, nil, nil, nil, 32, 20, 466924, 33, 13, 502711 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 0.9953, 844, 28, 426, 419333, 29, 130, 426238, 38, 92, 438924 },
									{ 19, 0.0047, 4, nil, nil, nil, 32, 4, 438674 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 0.9956, 907, 28, 406, 474842, 29, 193, 478299, 31, 114, 476915 },
									{ 19, 0.0044, 4, nil, nil, nil, 32, 4, 478719 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9721, 174, 28, 78, 378105, 29, 59, 348296, 31, 24, 358827 },
									{ 19, 0.0279, 5, nil, nil, nil, 35, 5, 369833 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 26, nil, nil, nil, 29, 12, 301847 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 28, nil, nil, nil, 28, 16, 379405 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 662, 28, 282, 257463, 29, 106, 251554, 26, 173, 242201 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 58, nil, nil, nil, 28, 36, 212279, 36, 18, 214012 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 98, nil, nil, nil, 26, 33, 262120, 28, 42, 259244, 29, 17, 255778 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9886, 4083, 28, 1880, 198176, 29, 806, 206470, 31, 424, 217677 },
									{ 19, 0.0114, 47, nil, nil, nil, 32, 22, 212332, 33, 22, 208163 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 0.9915, 701, 28, 364, 162907, 29, 120, 178588, 26, 92, 160143 },
									{ 19, 0.0085, 6, nil, nil, nil, 32, 6, 189546 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 0.9884, 684, 28, 342, 223401, 29, 138, 230657, 31, 70, 232719 },
									{ 19, 0.0116, 8, nil, nil, nil, 33, 5, 223130 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9707, 232, 28, 90, 206715, 29, 76, 176024, 31, 30, 195170 },
									{ 19, 0.0293, 7, nil, nil, nil, 35, 4, 223084 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 23, nil, nil, nil, 28, 12, 126643 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 44, nil, nil, nil, 29, 18, 206381, 28, 17, 206715 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 6582, 28, 2705, 263971, 26, 1860, 255873, 29, 843, 263410 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 889, 30, 414, 228657, 26, 277, 241827, 29, 107, 233584 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 1165, 26, 378, 267413, 28, 471, 266222, 29, 145, 261508 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.9882, 35475, 28, 15875, 208813, 29, 6595, 216928, 31, 3735, 216051 },
									{ 19, 0.0118, 422, 32, 179, 243985, 33, 142, 218183, 34, 22, 255782 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 20, 0.967, 1931, 28, 701, 207742, 29, 605, 196621, 31, 253, 216104 },
									{ 19, 0.033, 66, nil, nil, nil, 35, 37, 198631, 32, 22, 200308 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 0.9688, 248, 29, 98, 166645, 28, 96, 167125, 31, 25, 159913 },
									{ 19, 0.0313, 8, nil, nil, nil, 35, 8, 173981 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 0.9588, 349, 28, 124, 232925, 29, 110, 230261, 31, 45, 235050 },
									{ 19, 0.0412, 15, nil, nil, nil, 35, 9, 251145 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 89, nil, nil, nil, 26, 46, 289962, 27, 36, 272733 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 9, nil, nil, nil, 27, 9, 267532 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 9, nil, nil, nil, 27, 5, 281288 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 20, 1, 89, nil, nil, nil, 26, 46, 289962, 27, 36, 272733 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 20, 1, 9, nil, nil, nil, 27, 9, 267532 },
								},
							},
							["median"] = {
								["all"] = {
									{ 20, 1, 9, nil, nil, nil, 27, 5, 281288 },
								},
							},
						},
					},
				},
			},
		},
		["258"] = {
			["prefix"] = "CIQAAAAAAAAAAAAAAAAAAAAAAM",
			["builds"] = {
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGD2mZGzMzYDZGLbz0AMDwMbmRzmBgMGLAYmBMmZmxsxMbLDwMYA",
				"MDzAAAAAAAAAAAAwMLmxMbzMmZWmxYG2mZGzMzYDZGLmpBYGgZ2MjmNDAZMWAwMAjZmZMbMz2yAMDGA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMzYG2mZGzMzYDZGLmpBYmZGAIAz2stEMbMAwgxMzMmNmBzMYGMA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGzw2MzYmZGbIzYxMNAzAMzmZ0sZAIjxCAmZAjZmZMbMz2yAMDGA",
				"MDDAAAAAAAAAAAAMLmxMbzMmZWmxYY2GzYmZGGaGsZamBmBYmNzoZzAQGjFAMzYwYmZGzGzstMAzgB",
				"MDzAAAAAAAAAAAAwMLmxMbzMmZWmxYG2mZGzMzYDZG2mpBYGgZ2MjmNDAZMWAwMAjZmZMbMz2yAMDGA",
				"jZMAAAAAAAAAAAAYMLzMGbzMmZ2mZGDz2MzYmZGbIDLmpxAzMzAABY2mttgZjBAGMmZmxsNmBzMYGMA",
				"MjZAAAAAAAAAAAAgZxMmZbmxMzyMzYY2GzYmZGbDNDYamBmBYmNzoZzAQGjFAADGzMzY2GzstMAzgB",
				"MDDAAAAAAAAAAAAMLmxMbzMmZWmxYY2mZGzMzYDZYhpxMYGgZ2MjmNDAZMWAwMjBjZmZMbMz2yAMDGA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMzYmx2MGzMzYDZG2mpBYmZGAIAz2stEMbMAwgxMzMmNmBzMYGMA",
				"jZMAAAAAAAAAAAAYMLzMGbzMmZ2mZGDz2MzYmZGbIDLbz0AMzMDAEgZb22CmNGAYwYmZGz2YGMzgZwA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGDz2MzYmZGbIDLbz0AMDwMbmRzmBgMGLAYmBMmZmxsxMbLDwMYA",
				"MjZGAAAAAAAAAAAghZxMGLzMmZWmZYG2mZGzMzYDZGLmpBYmZGAIAz2stEMbMAwgxMzMmtxMYmBzgB",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGjx2MzYmZGbIDLbz0AMDwMbmRzmBgMGLAYmBMmZmxsxMbLDwMYA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGjx2MzYmZGbID2mpxAzAMzmZ0sZAIjxCAmZAjZmZMbMz2yAMDGA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMz2MGzw2MzYmZGbIzYxMNAzAMzmZ0sZAIjxCAmZAjZmZMbMz2yAMDGA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGzw2MzYmZGbIzw2MNAzAMzmZ0sZAIjxCAmZAjZmZMbMz2yAMDGA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGDz2MzYmZGbIDLmpxAzAMzmZ0sZAIjxCAmZAjZmZMbMz2yAMDGA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGDz2MzYmZGbMZGMTDwMAzsZGNbGAyYsAgZGwYmZGzGzstMAzgB",
				"MDzAAAAAAAAAAAAwMLmxMbjxMzyMGzw2MzYmZGbIzYxMNAzAMzmZ0sZAIjxCAmZAjZmZMbMz2yAMDGA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGzM2mxYmZGbIDLbz0AMDwMbmRzmBgMGLAYmBMmZmxsxMbLDwMYA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGDz2MzYmZGbID2MNzAzAMzmZ0sZAIjxCAmZAjZmZMbMz2yAMDGA",
				"MDzAAAAAAAAAAAAwMLmxMbzMmZWmxYY2mZGzMzYDZYxMNGYGgZ2MjmNDAZMWAwMAjZmZMbMz2yAMDGA",
				"MDzAAAAAAAAAAAAwMLmxMbzMmZWmxYmx2MGzMzYDZGLmpBYGgZ2MjmNDAZMWAwMAjZmZMbMz2yAMDGA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGDz2MzYmZGbIDLbmGgZAmZzMa2MAkxYBAzMgZmZmxsxMbLDwMYA",
				"MDzAAAAAAAAAAAAwMLmxMbjxMzyMGjx2MzYmZGbIzYxMNAzAMzmZ0sZAIjxCAmZAjZmZMbMz2yAMDGA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGDz2MzYmZGbIzYxMNAzAMzmZ0sZAIjxCAmZAjZmZMbMz2yAMDGA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMzYmx2MGzMzYDZGLmpBYmZGAIAz2stEMbMAwgxMzMmNmBzMYGMA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMz2MGzw2MzYmZGLIDbmpxAzAMzmZ0sZAIjxCAmZAjZmZMLMz2yAMDGA",
				"MDzAAAAAAAAAAAAwMLmxMbzMGz2MGzw2MzYmZGbIzYxMNAzAMzmZ0sZAIjxCAmZAjZmZMbMz2yAMDGA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGzM2mxYmZGGaGYmmZgZAmZxMa2MAkxYBAzMgxMzMmNmZbZAMYA",
				"MDzAAAAAAAAAAAAwMLmxMbzMDz2MzYGzmZGzMzYjJDLmpBYmZGAIAz2stEMbMAwgxMzMmNmBzMYGMA",
				"MDzAAAAAAAAAAAAwMLmxMbzMDz2MzYGzmZGzMzYjJDLmpBYmZGAIAz2stFMbMAwgxMzMmNmBzMYGMA",
				"MDzAAAAAAAAAAAAMMLmxYbmxMz2MYG2mZGzMzYDZGLmpBYGgZ2MjmNDAZMWAwMjBjZmZMbMz2yAMDGA",
				"MjZGAAAAAAAAAAAAMLmxMbzMMz2MzYG2mZGzMzYDZGLmpBYmZGAIAz2stEMbMAwgxMzMmtxMYmBzgB",
				"MjZGAAAAAAAAAAAAegZxMmZbmBz2MzYG2mZGzMzYDZGLmpBYmZGAIAz2stEMbMAwgxMzMmtxMYmBzgB",
				"MDzAAAAAAAAAAAAMmZxMGbzMmZ2mBzw2MzYmZGbIzYxMNAzAMzmZ0sZAIjxCAmZAjZmZMbMz2yAMDGA",
				"MDPAAAAAAAAAAAAghZxMmZbmxMz2MGzw2MzYmZGbIzYxMNAzAMzmZ0sZAIjxCAmZMYMzMjZjZ2WGgZwA",
				"jZMAAAAAAAAAAAAYMLzMGbzMmZ2mZGzw2MzYmZGbMZYzMNAzMzAABY2mtlgZjBAGMmZmxsNmBzMYGMA",
				"MDzAAAAAAAAAAAAMMLmxYbmxMz2MYG2mZGzMzwQzAz0MDMDwMbmRzmBgMGLAYmxgxMzMmNmZbZAMYA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGzY2MzYmZGYygtZaAmBYmNzoZxAQGjFAMzAmZmZGzGzstMAzgB",
				"MDzAAAAAAAAAAAAwMLmxMbzMGz2MGzw2MzYmZGGaGYmmZgZAmZzMa2MAkxYBAzMgxMzMmNmZbZAMYA",
				"MDDAAAAAAAAAAAAmZxMmZbmxMzyMGzY2MzYmZGbMZYxMNAzAMziZ0sYAIjxCAmZAjZmZMbMz2yAMDGA",
			},
			["heroTrees"] = {
				["18"] = {
					["name"] = "Voidweaver",
					["slug"] = "voidweaver",
				},
				["19"] = {
					["name"] = "Archon",
					["slug"] = "archon",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 19, 0.8421, 64, nil, nil, nil, 1, 50, 9 },
							{ 18, 0.1579, 12, nil, nil, nil, 3, 12, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 19, 0.8867, 767, 4, 658, 14, 26, 26, 17, 2, 31, 14 },
							{ 18, 0.1133, 98, 3, 84, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 19, 0.9217, 153, nil, nil, nil, 22, 141, 19 },
							{ 18, 0.0783, 13, nil, nil, nil, 11, 4, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 19, 0.6667, 6, nil, nil, nil, 27, 6, 21 },
							{ 18, 0.3333, 3, nil, nil, nil, 11, 3, 21 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 19, 0.8462, 55, nil, nil, nil, 22, 52, 9 },
							{ 18, 0.1538, 10, nil, nil, nil, 3, 10, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 19, 0.8973, 725, 4, 631, 16, 24, 36, 16 },
							{ 18, 0.1027, 83, 3, 71, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 19, 0.9551, 170, nil, nil, nil, 25, 153, 22 },
							{ 18, 0.0449, 8, nil, nil, nil, 10, 8, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 19, 1, 12, nil, nil, nil, 22, 12, 24 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 19, 0.7887, 56, nil, nil, nil, 1, 47, 9 },
							{ 18, 0.2113, 15, nil, nil, nil, 3, 11, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 19, 0.8951, 742, 12, 673, 17, 2, 17, 15, 20, 22, 14 },
							{ 18, 0.1049, 87, 3, 78, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 19, 0.9585, 185, nil, nil, nil, 12, 176, 20 },
							{ 18, 0.0415, 8, nil, nil, nil, 28, 8, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 19, 1, 13, nil, nil, nil, 22, 13, 24 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 19, 0.7917, 57, nil, nil, nil, 1, 57, 9 },
							{ 18, 0.2083, 15, nil, nil, nil, 3, 15, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 19, 0.866, 963, 4, 856, 14, 2, 33, 15, 16, 23, 13 },
							{ 18, 0.134, 149, 3, 130, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 19, 0.9732, 218, nil, nil, nil, 17, 201, 22 },
							{ 18, 0.0268, 6, nil, nil, nil, 3, 6, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 19, 1, 19, nil, nil, nil, 18, 19, 21 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 19, 0.7089, 56, nil, nil, nil, 4, 52, 9 },
							{ 18, 0.2911, 23, nil, nil, nil, 3, 23, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 19, 0.8713, 731, 4, 642, 15, 23, 28, 17, 20, 15, 14 },
							{ 18, 0.1287, 108, 3, 104, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 19, 0.9379, 151, nil, nil, nil, 12, 138, 21 },
							{ 18, 0.0621, 10, nil, nil, nil, 11, 4, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 19, 1, 12, nil, nil, nil, 12, 12, 21 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 19, 0.8514, 63, nil, nil, nil, 19, 54, 9 },
							{ 18, 0.1486, 11, nil, nil, nil, 3, 11, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 19, 0.8797, 695, 4, 620, 16, 20, 17, 15, 2, 25, 14 },
							{ 18, 0.1203, 95, 3, 82, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 19, 1, 172, nil, nil, nil, 12, 159, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 19, 1, 17, nil, nil, nil, 12, 17, 21 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 19, 0.7826, 54, nil, nil, nil, 1, 43, 9 },
							{ 18, 0.2174, 15, nil, nil, nil, 3, 15, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 19, 0.8848, 791, 1, 687, 14 },
							{ 18, 0.1152, 103, 3, 91, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 19, 0.9568, 177, nil, nil, nil, 21, 160, 21 },
							{ 18, 0.0432, 8, nil, nil, nil, 11, 5, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 19, 0.6875, 11, nil, nil, nil, 22, 11, 24 },
							{ 18, 0.3125, 5, nil, nil, nil, 11, 5, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 19, 0.8406, 58, nil, nil, nil, 1, 47, 9 },
							{ 18, 0.1594, 11, nil, nil, nil, 3, 11, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 19, 0.8972, 873, 4, 784, 15 },
							{ 18, 0.1028, 100, 3, 82, 12, 13, 12, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 19, 0.9679, 211, nil, nil, nil, 14, 196, 21 },
							{ 18, 0.0321, 7, nil, nil, nil, 3, 7, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 19, 1, 18, nil, nil, nil, 15, 18, 22 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 19, 0.8031, 204, 1, 170, 9, 2, 17, 9 },
							{ 18, 0.1969, 50, nil, nil, nil, 3, 50, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 19, 0.8618, 2364, 4, 2086, 15, 5, 15, 21, 6, 97, 18 },
							{ 18, 0.1382, 379, 3, 299, 13, 7, 20, 22 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 19, 0.9341, 1829, 4, 1658, 18, 8, 30, 22, 9, 24, 21 },
							{ 18, 0.0659, 129, nil, nil, nil, 10, 84, 21, 11, 45, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 19, 0.8571, 42, nil, nil, nil, 12, 42, 22 },
							{ 18, 0.1429, 7, nil, nil, nil, 11, 7, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 164, 4, 134, 278095, 31, 16, 277979 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 24, nil, nil, nil, 4, 21, 253808 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 17, nil, nil, nil, 4, 17, 298086 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9447, 1213, 16, 394, 236794, 4, 676, 232600, 30, 46, 264291 },
									{ 18, 0.0553, 71, 3, 45, 248845 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9606, 195, 16, 74, 195831, 4, 117, 195344 },
									{ 18, 0.0394, 8, nil, nil, nil, 3, 8, 218020 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.9817, 214, 4, 132, 223428, 16, 58, 262596, 30, 12, 267373 },
									{ 18, 0.0183, 4, nil, nil, nil, 3, 4, 264212 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 10, nil, nil, nil, 16, 4, 289168 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 164, 4, 134, 278095, 31, 16, 277979 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 24, nil, nil, nil, 4, 21, 253808 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 17, nil, nil, nil, 4, 17, 298086 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9447, 1213, 16, 394, 236794, 4, 676, 232600, 30, 46, 264291 },
									{ 18, 0.0553, 71, 3, 45, 248845 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9606, 195, 16, 74, 195831, 4, 117, 195344 },
									{ 18, 0.0394, 8, nil, nil, nil, 3, 8, 218020 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.9817, 214, 4, 132, 223428, 16, 58, 262596, 30, 12, 267373 },
									{ 18, 0.0183, 4, nil, nil, nil, 3, 4, 264212 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 10, nil, nil, nil, 16, 4, 289168 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.5495, 122, nil, nil, nil, 30, 81, 274161, 16, 35, 269369 },
									{ 18, 0.4505, 100, nil, nil, nil, 32, 60, 274289, 33, 33, 269065 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.6053, 23, nil, nil, nil, 42, 18, 245813 },
									{ 18, 0.3947, 15, nil, nil, nil, 33, 10, 255626 },
								},
							},
							["median"] = {
								["all"] = {
									{ 18, 0.5714, 20, nil, nil, nil, 32, 16, 279761 },
									{ 19, 0.4286, 15, nil, nil, nil, 42, 12, 286805 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9015, 1291, 16, 471, 226751, 30, 438, 226805, 4, 286, 225139 },
									{ 18, 0.0985, 141, nil, nil, nil, 32, 62, 236545, 3, 28, 257449, 33, 32, 224770 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9401, 204, 16, 88, 198793, 30, 75, 195596, 4, 33, 209111 },
									{ 18, 0.0599, 13, nil, nil, nil, 33, 5, 194889 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.8867, 180, 16, 72, 260694, 30, 65, 260223, 4, 39, 252126 },
									{ 18, 0.1133, 23, nil, nil, nil, 32, 9, 248654 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.8921, 124, nil, nil, nil, 16, 35, 190268, 4, 50, 173454, 30, 31, 165477 },
									{ 18, 0.1079, 15, nil, nil, nil, 3, 9, 246810 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 23, nil, nil, nil, 4, 9, 137262 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 9, nil, nil, nil, 16, 6, 247967 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 179, 16, 162, 308668 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 35, nil, nil, nil, 16, 35, 287436 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 24, nil, nil, nil, 16, 24, 332660 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9706, 1355, 16, 857, 287012, 4, 331, 285563, 30, 42, 307629 },
									{ 18, 0.0294, 41, nil, nil, nil, 3, 27, 316701 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9858, 277, 16, 199, 254577, 4, 50, 267944 },
									{ 18, 0.0142, 4, nil, nil, nil, 3, 4, 281466 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.9615, 225, 16, 155, 339261, 4, 60, 340049 },
									{ 18, 0.0385, 9, nil, nil, nil, 3, 9, 340664 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.8991, 98, nil, nil, nil, 16, 39, 275464, 4, 47, 230872 },
									{ 18, 0.1009, 11, nil, nil, nil, 3, 6, 310554 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 22, nil, nil, nil, 4, 14, 208642 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 12, nil, nil, nil, 16, 7, 324831 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 573, 16, 544, 425126 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 106, 16, 103, 406196 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 89, nil, nil, nil, 16, 89, 456512 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9672, 2271, 16, 1438, 319552, 4, 542, 325860, 30, 84, 329838 },
									{ 18, 0.0328, 77, nil, nil, nil, 3, 42, 358235 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9825, 394, 16, 278, 281439, 4, 75, 299679, 30, 18, 302797 },
									{ 18, 0.0175, 7, nil, nil, nil, 3, 4, 313242 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.9806, 354, 16, 229, 358981, 4, 100, 358213 },
									{ 18, 0.0194, 7, nil, nil, nil, 3, 7, 367041 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9474, 90, 16, 44, 280270, 4, 33, 324958, 30, 13, 296120 },
									{ 18, 0.0526, 5, nil, nil, nil, 13, 5, 277134 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 15, nil, nil, nil, 16, 8, 244583 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 8, nil, nil, nil, 16, 8, 299290 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 355, 34, 216, 259808, 16, 87, 277803, 37, 14, 263235 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 53, nil, nil, nil, 34, 45, 238721 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 57, nil, nil, nil, 34, 42, 284880 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9622, 1986, 16, 958, 238759, 4, 495, 240464, 34, 246, 241088 },
									{ 18, 0.0378, 78, nil, nil, nil, 3, 43, 289417 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 331, 16, 177, 208597, 4, 75, 214963, 34, 41, 203324 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.967, 322, 16, 181, 280326, 4, 82, 284538, 34, 32, 278420 },
									{ 18, 0.033, 11, nil, nil, nil, 3, 11, 284838 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9013, 137, 16, 54, 300887, 4, 53, 292605, 30, 15, 321638 },
									{ 18, 0.0987, 15, nil, nil, nil, 3, 7, 319771 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.8636, 19, nil, nil, nil, 16, 8, 244837 },
									{ 18, 0.1364, 3, nil, nil, nil, 13, 3, 222533 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 31, nil, nil, nil, 16, 17, 324763 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 317, 16, 255, 260481, 4, 23, 270089, 41, 16, 271052 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 48, nil, nil, nil, 16, 42, 240896 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 45, nil, nil, nil, 16, 40, 278542 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9626, 1958, 16, 1146, 211397, 4, 559, 214114, 30, 70, 223068 },
									{ 18, 0.0374, 76, nil, nil, nil, 3, 44, 239135 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9864, 363, 16, 236, 186672, 4, 89, 195495 },
									{ 18, 0.0136, 5, nil, nil, nil, 3, 5, 205538 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.9662, 343, 16, 198, 242657, 4, 112, 241957, 30, 17, 250540 },
									{ 18, 0.0338, 12, nil, nil, nil, 3, 9, 248402 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.8933, 134, 16, 48, 192113, 4, 60, 212099, 30, 12, 231250 },
									{ 18, 0.1067, 16, nil, nil, nil, 3, 6, 235010 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 30, nil, nil, nil, 16, 15, 178076, 4, 12, 171278 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.8571, 18, nil, nil, nil, 4, 10, 233473 },
									{ 18, 0.1429, 3, nil, nil, nil, 36, 3, 236793 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 703, 16, 551, 239036, 4, 98, 248511, 31, 20, 223180 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 121, 16, 101, 220134, 4, 13, 229308 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 108, 16, 85, 259067, 4, 19, 263070 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9599, 2730, 16, 1526, 222642, 4, 853, 225322, 30, 115, 233991 },
									{ 18, 0.0401, 114, 3, 71, 247785, 35, 12, 222037 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9923, 513, 16, 330, 206783, 4, 134, 204246, 30, 15, 211265 },
									{ 18, 0.0077, 4, nil, nil, nil, 3, 4, 214491 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.9679, 513, 16, 298, 251536, 4, 157, 249398, 30, 20, 259377 },
									{ 18, 0.0321, 17, nil, nil, nil, 3, 17, 248525 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9222, 154, 16, 67, 207070, 4, 60, 172694, 30, 19, 243767 },
									{ 18, 0.0778, 13, nil, nil, nil, 3, 10, 171782 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9032, 28, nil, nil, nil, 4, 16, 159855, 16, 12, 135169 },
									{ 18, 0.0968, 3, nil, nil, nil, 3, 3, 168444 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 22, nil, nil, nil, 16, 11, 255964 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 604, 31, 328, 557878, 4, 207, 567013, 43, 31, 587053 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 92, 31, 62, 535007, 4, 26, 536904 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 86, nil, nil, nil, 31, 52, 583482, 4, 21, 585449 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9689, 2274, 16, 1163, 439963, 4, 727, 442939, 31, 105, 437059 },
									{ 18, 0.0311, 73, 3, 47, 470693 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9879, 407, 16, 232, 419738, 4, 116, 428685, 31, 23, 424460 },
									{ 18, 0.0121, 5, nil, nil, nil, 3, 5, 438190 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.9816, 374, 16, 203, 470339, 4, 130, 472591, 31, 14, 441949 },
									{ 18, 0.0184, 7, nil, nil, nil, 3, 7, 479238 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9091, 80, nil, nil, nil, 16, 38, 352408, 4, 30, 326624, 30, 12, 354854 },
									{ 18, 0.0909, 8, nil, nil, nil, 13, 4, 342636 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 17, nil, nil, nil, 4, 9, 300943 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 16, nil, nil, nil, 16, 9, 381823 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9714, 407, 34, 275, 235613, 16, 73, 248737, 38, 20, 242630 },
									{ 18, 0.0286, 12, nil, nil, nil, 39, 8, 216740 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 81, nil, nil, nil, 40, 68, 210073 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.9634, 79, nil, nil, nil, 34, 54, 250231, 16, 14, 254917 },
									{ 18, 0.0366, 3, nil, nil, nil, 39, 3, 247033 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9651, 1966, 16, 783, 198127, 4, 527, 198199, 34, 432, 172277 },
									{ 18, 0.0349, 71, 3, 48, 215305 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9835, 478, 16, 195, 165008, 4, 94, 177591, 34, 156, 159566 },
									{ 18, 0.0165, 8, nil, nil, nil, 3, 8, 181583 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.9691, 314, 16, 131, 226252, 4, 98, 225218, 34, 59, 227677 },
									{ 18, 0.0309, 10, nil, nil, nil, 3, 10, 234741 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.894, 135, 16, 45, 156079, 4, 63, 140782 },
									{ 18, 0.106, 16, nil, nil, nil, 3, 10, 225607 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 27, nil, nil, nil, 4, 16, 117215 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.75, 9, nil, nil, nil, 16, 6, 231687 },
									{ 18, 0.25, 3, nil, nil, nil, 3, 3, 228683 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9681, 3668, 16, 1921, 247662, 4, 476, 268496, 31, 387, 539201 },
									{ 18, 0.0319, 121, nil, nil, nil, 32, 62, 274289, 33, 34, 264602 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.979, 747, 16, 429, 226424, 31, 75, 526217, 34, 139, 215514 },
									{ 18, 0.021, 16, nil, nil, nil, 33, 11, 245355 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.9618, 605, 16, 312, 263486, 4, 78, 265070, 31, 64, 582510 },
									{ 18, 0.0382, 24, nil, nil, nil, 32, 17, 279969 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9536, 17092, 16, 8854, 212518, 4, 4647, 216781, 30, 1011, 224141 },
									{ 18, 0.0464, 832, 3, 376, 236875, 35, 62, 241712, 32, 112, 231172 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9727, 3486, 16, 1920, 192719, 4, 813, 193565, 30, 175, 195860 },
									{ 18, 0.0273, 98, nil, nil, nil, 3, 37, 193373, 35, 16, 171804, 32, 22, 185034 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.9552, 3158, 16, 1678, 246240, 4, 903, 243728, 30, 167, 256435 },
									{ 18, 0.0448, 148, 3, 79, 248325, 32, 20, 253792 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9056, 1036, 16, 370, 189586, 4, 434, 147438, 30, 129, 177173 },
									{ 18, 0.0944, 108, nil, nil, nil, 3, 55, 175171, 13, 39, 168303, 36, 14, 236726 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9171, 199, nil, nil, nil, 4, 99, 122946, 16, 73, 146675, 30, 17, 141756 },
									{ 18, 0.0829, 18, nil, nil, nil, 13, 9, 168303 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.8705, 168, 16, 69, 243924, 4, 67, 223088, 30, 22, 232506 },
									{ 18, 0.1295, 25, nil, nil, nil, 3, 13, 232741 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 67, nil, nil, nil, 16, 46, 276189, 29, 12, 282766 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 12, nil, nil, nil, 16, 12, 265444 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 7, nil, nil, nil, 29, 4, 291004 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9667, 1857, 16, 992, 238992, 4, 619, 241364, 30, 55, 251903 },
									{ 18, 0.0333, 64, nil, nil, nil, 3, 46, 258133 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9892, 368, 16, 215, 204153, 4, 108, 222870, 31, 12, 206071 },
									{ 18, 0.0108, 4, nil, nil, nil, 3, 4, 240227 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.972, 312, 16, 163, 263256, 4, 105, 266459, 30, 15, 267788 },
									{ 18, 0.028, 9, nil, nil, nil, 3, 9, 269214 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 46, nil, nil, nil, 16, 22, 183707, 4, 15, 181023 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 7, nil, nil, nil, 16, 4, 136923 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 6, nil, nil, nil, 16, 3, 208054 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 67, nil, nil, nil, 16, 46, 276189, 29, 12, 282766 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 12, nil, nil, nil, 16, 12, 265444 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 7, nil, nil, nil, 29, 4, 291004 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 19, 0.9667, 1857, 16, 992, 238992, 4, 619, 241364, 30, 55, 251903 },
									{ 18, 0.0333, 64, nil, nil, nil, 3, 46, 258133 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 0.9892, 368, 16, 215, 204153, 4, 108, 222870, 31, 12, 206071 },
									{ 18, 0.0108, 4, nil, nil, nil, 3, 4, 240227 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 0.972, 312, 16, 163, 263256, 4, 105, 266459, 30, 15, 267788 },
									{ 18, 0.028, 9, nil, nil, nil, 3, 9, 269214 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 19, 1, 46, nil, nil, nil, 16, 22, 183707, 4, 15, 181023 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 19, 1, 7, nil, nil, nil, 16, 4, 136923 },
								},
							},
							["median"] = {
								["all"] = {
									{ 19, 1, 6, nil, nil, nil, 16, 3, 208054 },
								},
							},
						},
					},
				},
			},
		},
		["259"] = {
			["prefix"] = "CMQAAAAAAAAAAAAAAAAAAAAAAYml",
			["builds"] = {
				"ZmFDAAAAAAzygtZAAAAAAttNzMzMzMGLzMzsNzyMz8AmxMjxMmZMGADsAzY0YWAZbAbGAMzMDfA",
				"ZmFDAAAAAAzygtZAAAAAAttNzMzMzMGLzMzsNzyMz8AmxMjxwMjxAYgFYGjGzCIbDYzAgZmZYA",
				"ZmFDGAAAAAYWGsNDAAAAAotlxMzMzMGbzMzsNzyMz8AmxMjxwMjxAsZWGYALBLDTghFDmZAGjB",
				"ZmFDGAAAAAYWGsNDAAAAAotlxMzMzMGbzMzsNzyMz8AmxMjxwMjxMgNzyADYJYZYCMsAmZAGjB",
				"ZmFDGAAAAAYWGsNDAAAAAotlxMzMzMGbzMzsNzyMz8AzMmZwMmZMmBsZWGYALBLDTghFwMDwYMA",
				"ZmFDGAAAAAYWGsNDAAAAAotlxMzMzMGLzMzsNzyMz8AmxMjxwMjxAsYWGYALBLDTghFDmZAGjB",
				"ZmFDGAAAAAYWGsNDAAAAAotlxMzMzMGLzMzsNzyMz8AmxMjxwMjxAYgFYGjGzGIbDYzAgZmxYA",
				"ZmFDGAAAAAYWGsNDAAAAAotlZmZmZmxYZmZmtZWmZmHwMmZMGmZMGADsAzY0YWAZbAbGAMzMYA",
				"ZmFDAAAAAAzygtZAAAAAAttMzMzMzMGbzMzsNzyMz8AmxMjxMmZMGADsAzY0YWAZbAbGAMzMDfA",
				"ZmFDGAAAAAYWGsNDAAAAAotlxMzMzMGLzMzsNzyMz8AmxMjxwMjxAsZWGYALBLDTghFDmZAGjB",
				"ZmFDGAAAAAYWGsNDAAAAAottZmZmZmxYZmZmtZWmZmHwMmZMGmZMGADsAzY0YWAZbAbGAMzMYA",
				"ZmFDGAAAAAYWGsNDAAAAAotlZmZmZmxYZmZmtZWmZmHwMmZMGmZMGADsAzY0Y2AZbAbAgZmxYA",
				"ZmFDGAAAAAYWGsNDAAAAAotlxMzMzMGbzMzsNzyMz8AzMmZwMmZMGgNzyADYJYZYCMsYwMDwYMA",
				"ZmFDGAAAAAYWGsNDAAAAAotlxMzMzMGLzMzsNzyMz8AmxMjxwMjxAYgFYGjGzCIbDYzAgZmxYA",
				"ZmFDAAAAAAzygtZAAAAAAttMzMzMzMGLzMzsNzyMz8AmxMjxMmZMGADsAzY0YWAZbAbGAMzMDfA",
				"ZmFDGAAAAAYWGsNDAAAAAottxMzMzMGLzMzsNzyMz8AmxMjxwMjxAsZWGYALBLDTghFDmZAGjB",
				"ZmFDGAAAAAYWGsNDAAAAAotlZmZmZmxYbmZmtZWmZmHwMmZMGmZMGADsAzY0Y2AZbAbAgZmxYA",
				"ZmFDGAAAAAYWGsNDAAAAAotlxMzMzMGLzMzsNzyMz8AmxMjxwMjxMgNzyADYJYZYCMsAmZAGjB",
				"ZmFDGAAAAAYWGsNDAAAAAotlxMzMzMGLzMzsNzyMz8AzMmZwMmZMmBsZWGYALBLDTghFwMDwYMA",
				"ZmFDGAAAAAYWGsNDAAAAAotlZmZmZmxYZmZmtZWmZmHwMmZMGmZMGgNzyADYJYZYCMsYwMDwgB",
				"xsNDGAAAAAYWGsNDAAAAAIbzMzMzMjxyMzMbzsMzMzYGzYMmZMMAGYBmxoxsBy2A2MAYmZMGA",
				"xsZwAAAAAAzygtZAAAAAAttNzMzMzMGLzMzsNzyMz8AjxMjxYmZmxAYgFYGjGzGIbDYzAgZmBD",
				"xsYwAAAAAAzygtZAAAAAAZbmZmZmZMWmZmZbmlZmZGjZGjxMzYMAGYBmxoxsBy2A2MAYmZMGA",
				"ZmFDGAAAAAYWGsNDAAAAAIbzMzMzMjxyMzMbzsMzMPgZMzYMMzYMAGYBmxoxsBy2A2MAYmZMGA",
				"ZmFDGAAAAAYWGsNDAAAAAIbzMzMzMjxyMzMbzsMzMPgZMzYMMzYMAbmlBGwSwywEYYxgZGgxYA",
				"ZmFDGAAAAAYWGsNDAAAAAIbzMzMzMjx2MzMbzsMzMPwYMzYMmZGjBYzsMwAWCWGmADLGMzAMGD",
				"ZmFDGAAAAAYWGsNDAAAAAIbzMzMzMjx2MzMbzsMzMPgZMzYMMzYMAGYBmxoxsBy2A2MAYmZMGA",
				"xsYwAAAAAAzygtZAAAAAAZbmZmZmZM2mZmZbmlZmZGjZGjxMzYMAGYBmxoxsBy2A2MAYmZMGA",
			},
			["heroTrees"] = {
				["52"] = {
					["name"] = "Fatebound",
					["slug"] = "fatebound",
				},
				["53"] = {
					["name"] = "Deathstalker",
					["slug"] = "deathstalker",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 52, 0.5294, 18, nil, nil, nil, 1, 10, 8 },
							{ 53, 0.4706, 16, nil, nil, nil, 3, 16, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 53, 0.5551, 126, nil, nil, nil, 19, 11, 23, 20, 115, 21 },
							{ 52, 0.4449, 101, nil, nil, nil, 15, 53, 20, 2, 29, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 53, 0.7805, 32, nil, nil, nil, 3, 32, 20 },
							{ 52, 0.2195, 9, nil, nil, nil, 1, 6, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 53, 1, 6, nil, nil, nil, 3, 6, 20 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 52, 0.6667, 10, nil, nil, nil, 1, 5, 8 },
							{ 53, 0.3333, 5, nil, nil, nil, 3, 5, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 53, 0.5467, 117, nil, nil, nil, 4, 112, 21 },
							{ 52, 0.4533, 97, nil, nil, nil, 12, 11, 20, 14, 35, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 53, 0.8511, 40, nil, nil, nil, 18, 37, 22 },
							{ 52, 0.1489, 7, nil, nil, nil, 12, 4, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 53, 1, 15, nil, nil, nil, 18, 15, 22 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 52, 0.5714, 12, nil, nil, nil, 1, 7, 8 },
							{ 53, 0.4286, 9, nil, nil, nil, 3, 9, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 53, 0.8488, 752, 3, 748, 23 },
							{ 52, 0.1512, 134, 1, 56, 14, 8, 56, 22, 12, 14, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 53, 0.958, 639, 3, 636, 23 },
							{ 52, 0.042, 28, nil, nil, nil, 15, 15, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 53, 1, 522, 3, 519, 23 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 52, 0.7692, 20, nil, nil, nil, 1, 14, 9 },
							{ 53, 0.2308, 6, nil, nil, nil, 3, 6, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 52, 0.5132, 156, 1, 71, 13, 7, 16, 21, 2, 52, 14 },
							{ 53, 0.4868, 148, nil, nil, nil, 13, 3, 22, 4, 139, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 53, 0.7391, 51, nil, nil, nil, 4, 51, 22 },
							{ 52, 0.2609, 18, nil, nil, nil, 12, 4, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 53, 1, 21, nil, nil, nil, 4, 21, 22 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 52, 0.6286, 22, nil, nil, nil, 1, 14, 8 },
							{ 53, 0.3714, 13, nil, nil, nil, 3, 13, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 53, 0.817, 491, 4, 478, 23 },
							{ 52, 0.183, 110, nil, nil, nil, 17, 21, 22, 15, 46, 21, 2, 29, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 53, 0.9489, 390, 4, 381, 23 },
							{ 52, 0.0511, 21, nil, nil, nil, 15, 11, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 53, 1, 304, 4, 298, 23 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 52, 0.6538, 17, nil, nil, nil, 2, 9, 9 },
							{ 53, 0.3462, 9, nil, nil, nil, 3, 9, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 53, 0.5959, 146, nil, nil, nil, 4, 137, 22 },
							{ 52, 0.4041, 99, nil, nil, nil, 14, 37, 20, 12, 14, 20, 15, 42, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 53, 0.7667, 46, nil, nil, nil, 4, 46, 22 },
							{ 52, 0.2333, 14, nil, nil, nil, 15, 5, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 53, 1, 12, nil, nil, nil, 4, 12, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 52, 0.7895, 15, nil, nil, nil, 1, 8, 8 },
							{ 53, 0.2105, 4, nil, nil, nil, 3, 4, 7 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 53, 0.6024, 153, nil, nil, nil, 16, 147, 20 },
							{ 52, 0.3976, 101, nil, nil, nil, 11, 36, 19, 1, 46, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 53, 0.8333, 60, nil, nil, nil, 3, 60, 21 },
							{ 52, 0.1667, 12, nil, nil, nil, 2, 7, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 53, 1, 24, nil, nil, nil, 10, 24, 22 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 52, 0.7586, 22, nil, nil, nil, 1, 12, 8 },
							{ 53, 0.2414, 7, nil, nil, nil, 10, 7, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 53, 0.5879, 204, 3, 194, 16 },
							{ 52, 0.4121, 143, 1, 55, 13, 11, 62, 20, 12, 15, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 53, 0.8507, 57, nil, nil, nil, 4, 57, 21 },
							{ 52, 0.1493, 10, nil, nil, nil, 11, 7, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 53, 1, 5, nil, nil, nil, 3, 5, 21 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 52, 0.5563, 163, 1, 81, 9, 2, 62, 9 },
							{ 53, 0.4437, 130, nil, nil, nil, 3, 121, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 53, 0.6792, 2532, 4, 2367, 23, 5, 67, 24, 6, 13, 21 },
							{ 52, 0.3208, 1196, 1, 444, 14, 2, 419, 14, 7, 187, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 53, 0.8728, 1578, 4, 1538, 23, 5, 32, 24 },
							{ 52, 0.1272, 230, nil, nil, nil, 8, 68, 22, 7, 77, 21, 9, 85, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 53, 0.9751, 1058, 4, 1043, 23, 5, 15, 24 },
							{ 52, 0.0249, 27, nil, nil, nil, 7, 24, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 52, 1, 30, nil, nil, nil, 27, 6, 277526 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 52, 1, 6, nil, nil, nil, 28, 3, 222769 },
								},
							},
						},
					},
				},
				["16915"] = {
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 52, 0.9747, 2003, 24, 839, 524285, 23, 603, 248099, 22, 56, 253699 },
									{ 53, 0.0253, 52, nil, nil, nil, 25, 21, 238709, 26, 20, 257324 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 52, 0.9838, 364, 23, 138, 227212, 24, 148, 521349, 21, 18, 233355 },
									{ 53, 0.0162, 6, nil, nil, nil, 25, 6, 230830 },
								},
							},
							["median"] = {
								["all"] = {
									{ 52, 0.9646, 327, 24, 144, 293734, 23, 114, 274849, 21, 14, 269610 },
									{ 53, 0.0354, 12, nil, nil, nil, 25, 7, 257826 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 52, 0.8422, 395, 22, 102, 250634, 23, 73, 241614, 21, 95, 246436 },
									{ 53, 0.1578, 74, nil, nil, nil, 10, 51, 238683 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 52, 0.9412, 64, nil, nil, nil, 22, 20, 227369, 21, 16, 193766 },
									{ 53, 0.0588, 4, nil, nil, nil, 10, 4, 235906 },
								},
							},
							["median"] = {
								["all"] = {
									{ 52, 1, 57, nil, nil, nil, 22, 18, 267674, 21, 19, 265516 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 52, 1, 10, nil, nil, nil, 21, 10, 274092 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 52, 0.8422, 395, 22, 102, 250634, 23, 73, 241614, 21, 95, 246436 },
									{ 53, 0.1578, 74, nil, nil, nil, 10, 51, 238683 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 52, 0.9412, 64, nil, nil, nil, 22, 20, 227369, 21, 16, 193766 },
									{ 53, 0.0588, 4, nil, nil, nil, 10, 4, 235906 },
								},
							},
							["median"] = {
								["all"] = {
									{ 52, 1, 57, nil, nil, nil, 22, 18, 267674, 21, 19, 265516 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 52, 1, 6, nil, nil, nil, 1, 6, 230618 },
								},
							},
						},
					},
				},
			},
		},
		["260"] = {
			["prefix"] = "CQQAAAAAAAAAAAAAAAAAAAAAAAg",
			["builds"] = {
				"x2MMzMjZmtZmZMzMzsAmZbaZw2MAAAAAALLzMzwMzMziZmZbAAAAYmBAjZxwQGYWYhWYjBYmBDMA",
				"x2MMzMzMzsNzMzMzMjFwMbTLD2mBAAAAAYbZmZGmZMziZmZbAAAAYMAYMLGGyAzCL0CbMAzMYGMA",
				"x2MMzMjZmtZmZMzMzsAmZbaZw2MAAAAAAbbzMzwMzMziZmZbAAAAYmBAjZxwQGYWYhWYjBYmBDMA",
				"Z2mhZmZmZmtZmZmZmZsAmZbaZw2MAAAAAALLzMzwMjZWMzMbDAAAAjBAjZxwQGYWYhWYjBYmBDMA",
				"x2MMzMzMzsNzMzMzMjFGPwMbTLD2mBAAAAAYbZmZGmZMziZmZbAAAAYMAYMLGGyAzCL0CbMAzMYG8AA",
				"x2MMzMzMzsNzMzMzMjFwMbTLD2mBAAAAAYbZmZGmZMziZmZbAAAAYmBAjZxwQGYWYhWYjBYmBDMA",
				"x2MMzMjZmtZmZMzMzsAmZbaZw2MAAAAAAbLzMzwMzMziZmZbAAAAYMAYMLGGyAzCL0CbMAzMYGMA",
				"x2MMzMzMzsNzMzMzMjFwMbTLD2mBAAAAAYbbmZGmZMziZmZbAAAAYMAYMLGGyAzCL0CbMAzMYGMA",
				"x2MMzMzMzsNzMzMzMjFwMbTLD2mBAAAAAMbLzMzwMjZWMzMbDAAAAjBAjZxwQGYWYhWYjBYmBDMA",
				"Z2mhZmZmZmtZmZmZmZsAmZbaZw2MAAAAAAbLzMzwMjZWMzMbDAAAAjBAjZxwQGYWYhWYjBYmBDMA",
				"x2MMzMjZmtZmZMzMzsAmZbaZw2MAAAAAgZbZmZGmZmZWMzMbDAAAAjBAjZxwQGYWYhWYjBYmBDMA",
				"x2MMzMjZmtZmZMzMzsAmZbaZw2MAAAAAAbLzMzwMzMziZmZbAAAAYmBAjZxwQGYWYhWYjBYmBDMA",
				"x2MMzMmZmtZmZmZMmF4BmZbaZw2MAAAAAAbbzMzwMzMziZmZbAAAAYMAYMLGGyAzCL0CbMAzMYGMA",
				"x2MMzMmZmtZmZMzMzsAmZbaZw2MAAAAAAbbzMzwMzMziZmZbAAAAYMAYMLGGyAzCL0CbMAzMYGMA",
			},
			["heroTrees"] = {
				["51"] = {
					["name"] = "Trickster",
					["slug"] = "trickster",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["10-99"] = {
						["all"] = {
							{ 51, 1, 74, nil, nil, nil, 8, 30, 21, 3, 39, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 5, nil, nil, nil, 2, 5, 22 },
						},
					},
				},
				["9527"] = {
					["10-99"] = {
						["all"] = {
							{ 51, 1, 61, nil, nil, nil, 9, 15, 20, 7, 46, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 4, nil, nil, nil, 11, 4, 19 },
						},
					},
				},
				["14063"] = {
					["10-99"] = {
						["all"] = {
							{ 51, 1, 62, nil, nil, nil, 9, 30, 20, 12, 32, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 12, nil, nil, nil, 9, 12, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 51, 1, 4, nil, nil, nil, 2, 4, 22 },
						},
					},
				},
				["16091"] = {
					["10-99"] = {
						["all"] = {
							{ 51, 1, 72, nil, nil, nil, 10, 28, 18, 3, 44, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 10, nil, nil, nil, 10, 7, 21 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 1, 6, nil, nil, nil, 1, 6, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 1, 60, nil, nil, nil, 2, 22, 16, 3, 38, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 8, nil, nil, nil, 3, 4, 20 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 1, 6, nil, nil, nil, 3, 6, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 1, 66, nil, nil, nil, 5, 7, 18, 9, 30, 14, 7, 29, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 4, nil, nil, nil, 2, 4, 18 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 1, 6, nil, nil, nil, 2, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 1, 49, nil, nil, nil, 7, 27, 19, 9, 22, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 14, nil, nil, nil, 9, 7, 20 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 1, 6, nil, nil, nil, 3, 6, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 1, 75, nil, nil, nil, 8, 36, 17, 7, 36, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 7, nil, nil, nil, 9, 7, 19 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 1, 71, nil, nil, nil, 1, 41, 9, 2, 25, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 1, 722, 3, 330, 13, 4, 283, 24, 5, 35, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 133, nil, nil, nil, 6, 78, 22, 7, 44, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 51, 1, 17, nil, nil, nil, 2, 17, 22 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 51, 1, 4, nil, nil, nil, 13, 4, 300552 },
								},
							},
						},
					},
				},
				["16915"] = {
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 51, 1, 130, nil, nil, nil, 13, 83, 265173, 14, 16, 370346 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 51, 1, 7, nil, nil, nil, 13, 4, 234504 },
								},
							},
							["median"] = {
								["all"] = {
									{ 51, 1, 14, nil, nil, nil, 13, 11, 264398 },
								},
							},
						},
					},
				},
			},
		},
		["261"] = {
			["prefix"] = "CUQAAAAAAAAAAAAAAAAAAAAAAAgx2MAAAAAwsMGLT",
			["builds"] = {
				"MbLjxMMjhZmZGzMbzYmZbZMzMzMjBjZ2GAAAAGMGwYWMMwAziWoFbYGwMDmxA",
				"MbLjxMjZMMzMzwMbzYGbbzMzMzMjBjZ2GAAAAGMGwYWMMwAziWoFbYGwMDmxA",
				"jxyYMDzYYmZmxMz2MmZ2WGzMzMzYwYmtBAAAgZYMgxsYYgBmFtQL2gBMzgZMA",
				"MbLjxMMjZmZmZGGbzYGbbzMzMzMjBjZ2GAAAAGMmFzyADYBsMMhMLYGmZAmxA",
				"MbbjxMDjZmZmZGGbzYGbbzMzMzMjBjZ2GAAAAGMmFzyADYBsMMhMLYGmZAmxA",
				"MbLjxMMjhZmZGzMbzYmZbZMzMzMjBjZ2GAAAAmhxAGzihBGYW0CtYDGwMDmxA",
				"MbbjxMDDzMzMzw8AbzYGbbzMzMzMjBjZ2GAAAAGMmFzyADYBsMMhMLYGmZAmxA",
				"MbLjxMDjZmZmZGGbzYGbbzMzMzMjBjZ2GAAAAGMmFzyADYBsMMhMLYGmZAmxA",
				"MbLjxMjZgZmZGzMbzYmZbZMzMzMjBjZ2GAAAAGMGwYWMMwAziWoFbYGwMDmxA",
				"MbLjxMMjhZmZGzMbzYmZbZMzMzMjBjZ2GAAAAGMGwYWMMwAziWoFbwAmZwMzA",
				"MbLjxMjZgZmZGzMbzYmZbZMzMzMjBjZ2GAAAAGMGwYWMMwAziWoFbwAmZwMzA",
				"MbLjxMMjhZmZGzMbzYmZbZMzMzMjBjZ2GAAAAGMGwYWMMwAziWoFbYGwMDGzA",
				"jxyYMDzYYmZmxMz2MmZ2WGzMzMzYwYmtBAAAgBjBMmFDDMwsoFaxGmBMzgZMA",
				"MbLjxMMjhZmZGzMbzYGbLzMzMzMjBjZ2GAAAAGMGwYWMMwAziWoFbYGwMDmxA",
				"jxyYMDzYYmZmxMz2MmZ2WGzMzMzYwYmtBAAAgZYMgxsYYgBmFtQL2gBMzgxMA",
				"MbLjxMMjhZmZGzMbzYmZbZmZmZmZMYMz2AAAAwgxAGzihBGYW0CtYDGwMDmxA",
				"MbLjxMjZgZmZGzMbzYGbbzMzMzMjBjZ2GAAAAGMGwYWMMwAziWoFbYGwMDmxA",
				"MbLjxMjZgZmZGzMbzYGbLzMzMzMjBjZ2GAAAAGMGwYWMMwAziWoFbYGwMDmxA",
				"MbbjxMDjZmZmZGGbzYGbLzMzMzMjBjZ2GAAAAGMmNzyADYBsMMhMLYGmZAmxA",
				"jxyYMDzYYmZmxMz2MmZ2WGzMzMzYwYmtBAAAgBjBMmFDDMwsoFaxGmBMzgxMA",
				"MbLjxMMjhZmZGzMbzYGbLjZmZmZMYMz2AAAAwMMGwYWMMwAziWoFbYGwMDmxA",
				"MbLjxMjZMMzMzwMbzYGbLzMzMzMjBjZ2GAAAAGMGwYWMMwAziWoFbYGwMDmxA",
				"jxyYMDzYYmZmxMz2Mmx2yYmZmZGDGzsNAAAAMDjBMmFDDMwsoFaxGmBMzgZMA",
				"MbLjxMjZgZmZGzMbzYGbbzMzMzMjBjZ2GAAAAGMGwY2MMwAziWoFbYGwMDmxA",
				"MbLjxMMjhZmZGzMbzYGbbzMzMzMjBjZ2GAAAAGMGwYWMMwAziWoFbYGwMDmxA",
				"MbbjxMjZgZmZGzMbzYGbbzMzMzMjBjZ2GAAAAGMGwYWMMwAziWoFbYGwMDmxA",
				"MbLjxMMjhZmZGzMbzYmZbbmZMzMjBjZ2GAAAAGMGwYWMMwAziWoFbYGwMDmxA",
			},
			["heroTrees"] = {
				["51"] = {
					["name"] = "Trickster",
					["slug"] = "trickster",
				},
				["53"] = {
					["name"] = "Deathstalker",
					["slug"] = "deathstalker",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 0.9684, 153, nil, nil, nil, 10, 82, 9, 2, 38, 9, 13, 18, 9 },
							{ 53, 0.0316, 5, nil, nil, nil, 4, 5, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 0.9924, 3252, 3, 883, 22, 6, 1753, 21, 2, 255, 15 },
							{ 53, 0.0076, 25, nil, nil, nil, 7, 3, 15, 4, 13, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 1780, 3, 716, 23, 6, 891, 21, 2, 68, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 51, 1, 964, 3, 601, 23, 1, 346, 21 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 0.939, 154, 1, 85, 9, 2, 30, 8, 3, 13, 8 },
							{ 53, 0.061, 10, nil, nil, nil, 4, 5, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 0.9912, 3390, 16, 2258, 22, 3, 453, 22, 17, 189, 15 },
							{ 53, 0.0088, 30, nil, nil, nil, 7, 8, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 1833, 14, 1364, 22, 3, 288, 22, 2, 77, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 51, 1, 1020, 14, 766, 23, 3, 221, 23, 22, 13, 20 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 0.9503, 172, 1, 85, 9, 2, 44, 8, 13, 17, 9 },
							{ 53, 0.0497, 9, nil, nil, nil, 4, 6, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 0.9859, 2804, 16, 1938, 21, 13, 232, 17, 17, 193, 15 },
							{ 53, 0.0141, 40, nil, nil, nil, 19, 3, 21, 4, 13, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 1181, 14, 961, 21, 23, 77, 22, 9, 63, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 51, 1, 400, 1, 355, 21, 3, 32, 22 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 1, 199, 1, 97, 8, 2, 52, 9, 3, 18, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 0.9919, 4173, 16, 2987, 23, 13, 401, 22, 17, 233, 15 },
							{ 53, 0.0081, 34, nil, nil, nil, 5, 8, 14, 4, 13, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 2219, 16, 1781, 23, 3, 223, 22, 2, 80, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 51, 1, 1242, 10, 1072, 23, 15, 137, 24, 18, 17, 23 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 1, 172, 1, 93, 8, 2, 38, 9, 13, 17, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 0.991, 3066, 6, 2125, 22, 3, 294, 20, 17, 166, 15 },
							{ 53, 0.009, 28, nil, nil, nil, 4, 9, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 1547, 21, 1213, 23, 3, 157, 21, 2, 68, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 51, 1, 752, 21, 630, 23, 13, 97, 23 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 0.9832, 176, 1, 88, 9, 2, 47, 8, 3, 16, 8 },
							{ 53, 0.0168, 3, nil, nil, nil, 4, 3, 6 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 0.9934, 3625, 10, 2533, 22, 13, 413, 22, 17, 175, 15 },
							{ 53, 0.0066, 24, nil, nil, nil, 5, 7, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 1994, 12, 1585, 23, 3, 234, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 51, 1, 1164, 10, 969, 23, 3, 175, 23 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 0.9689, 156, 1, 73, 8, 3, 27, 9, 2, 40, 8 },
							{ 53, 0.0311, 5, nil, nil, nil, 4, 5, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 0.9902, 3220, 12, 2334, 22, 13, 287, 21, 17, 182, 15 },
							{ 53, 0.0098, 32, nil, nil, nil, 19, 4, 14, 8, 12, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 1750, 12, 1414, 23, 3, 172, 21, 11, 77, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 51, 1, 920, 10, 784, 23, 20, 109, 23, 11, 24, 23 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 0.9731, 181, 1, 88, 9, 2, 48, 8, 3, 19, 9 },
							{ 53, 0.0269, 5, nil, nil, nil, 4, 5, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 0.9924, 4153, 12, 2948, 22, 13, 405, 21, 2, 336, 14 },
							{ 53, 0.0076, 32, nil, nil, nil, 5, 7, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 1, 1960, 1, 1594, 22, 3, 189, 21, 2, 85, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 51, 1, 985, 14, 851, 23, 15, 112, 24, 9, 12, 22 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 51, 0.9628, 1527, 1, 746, 9, 2, 352, 9, 3, 154, 9 },
							{ 53, 0.0372, 59, nil, nil, nil, 4, 31, 9, 5, 16, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 51, 0.9867, 8279, 6, 5349, 22, 3, 873, 22, 2, 1050, 15 },
							{ 53, 0.0133, 112, nil, nil, nil, 7, 23, 15, 8, 40, 13, 4, 28, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 51, 0.9991, 15260, 3, 2288, 23, 1, 11226, 22, 9, 622, 21 },
							{ 53, 0.0009, 13, nil, nil, nil, 5, 4, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 51, 1, 8112, 10, 6087, 23, 3, 1675, 23, 11, 140, 23 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 51, 1, 249, 17, 201, 280372, 24, 19, 257205, 25, 13, 284553 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 51, 1, 44, nil, nil, nil, 17, 36, 250788 },
								},
							},
							["median"] = {
								["all"] = {
									{ 51, 1, 46, nil, nil, nil, 17, 39, 296902 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 51, 1, 249, 17, 201, 280372, 24, 19, 257205, 25, 13, 284553 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 51, 1, 44, nil, nil, nil, 17, 36, 250788 },
								},
							},
							["median"] = {
								["all"] = {
									{ 51, 1, 46, nil, nil, nil, 17, 39, 296902 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 51, 1, 245, 17, 171, 319591, 25, 45, 298501, 24, 12, 302459 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 51, 1, 50, nil, nil, nil, 17, 27, 288437, 25, 15, 279916 },
								},
							},
							["median"] = {
								["all"] = {
									{ 51, 1, 27, nil, nil, nil, 17, 22, 333147 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 51, 0.9969, 980, 17, 800, 429267, 24, 95, 427145, 26, 29, 433316 },
									{ 53, 0.0031, 3, nil, nil, nil, 7, 3, 479406 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 51, 1, 183, 17, 149, 402585, 24, 24, 403554 },
								},
							},
							["median"] = {
								["all"] = {
									{ 51, 1, 161, 17, 138, 450558, 24, 17, 454133 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 51, 1, 551, 17, 337, 573444, 25, 144, 561591, 24, 31, 574620 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 51, 1, 105, nil, nil, nil, 17, 67, 534754, 25, 21, 541302 },
								},
							},
							["median"] = {
								["all"] = {
									{ 51, 1, 110, 17, 73, 586115, 27, 30, 589715 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 51, 0.995, 5415, 17, 4008, 242580, 24, 497, 233534, 25, 514, 256450 },
									{ 53, 0.005, 27, nil, nil, nil, 7, 27, 263586 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 51, 1, 1094, 17, 773, 225964, 24, 135, 223982, 25, 90, 231269 },
								},
							},
							["median"] = {
								["all"] = {
									{ 51, 0.9923, 1029, 17, 787, 263968, 24, 89, 270364, 25, 103, 263577 },
									{ 53, 0.0077, 8, nil, nil, nil, 7, 8, 266042 },
								},
							},
						},
					},
				},
				["17059"] = {
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 51, 1, 162, 17, 126, 281839, 24, 22, 283901 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 51, 1, 27, nil, nil, nil, 17, 23, 268782 },
								},
							},
							["median"] = {
								["all"] = {
									{ 51, 1, 26, nil, nil, nil, 17, 22, 287627 },
								},
							},
						},
					},
				},
			},
		},
		["262"] = {
			["prefix"] = "CYQAAAAAAAAAAAAAAAAAAAAAAAAAAAzMb",
			["builds"] = {
				"LzMGjZZZZMmhBAAAAsYmNYADY2YCZWAgZZmZGjtFTbMzYsMzMzYYZWMWmZGzMLAAzAgZGDDD",
				"bzMGjZZZZMmhBAAAAsYmNYADY2YCZWAgZbmZGjtFTYmZbsMzMzYGLWmZWGmZmZBAYAgZGDDD",
				"LzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMbzMzYstYajZGjlZmZGjZxyMzywYmZBAYAgZGDDD",
				"LzMzYML2mhZMzAAAAAgNzYYDWgZ0QjNAY2mZmxMbLzEmBWmZmZMDzyMWMzMmZBAYGgZGYYYA",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzgF0GmZbmlZmZmHYMLzyMzywYmZBAYAgZGDDD",
				"LzMmZmZZbZMMjBAAAAsYmNYADY2YCZWAgZZmZGjtFTYmZZsMzMzYYZWmxiZGmZZAADAMzYYYA",
				"LzMzYML2mhZMzAAAAAgFzYYDWgZ0QjNAYWmZmxYbx0GzMGLzMzMGWmFjFzMjZWAAmBYmBGGGA",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzYstYajZGjlZmZGjZxyMzywYmZBAYAgZGDDD",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMbzMzgN0GmZbmlZmZmHYMLzyMzywYmZDAYAgZGDDD",
				"LzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMbzMzYstYajZmtxyMzMjhFLzMLDjZmFAgBAmZMMMA",
				"LzMGjZZZZMmhBAAAAsYmNYADY2YCZWAgZbmZGjtFTbMzsNWmZmZMsYZmZZYmZmFAgBAmZMMMA",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMbzMzYmlFTbMzYsMjZGzMLWmZWGGzMLAADAMzYYYA",
				"LzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzgN0GmZbmlZmZmHYMLzyMzywYmZBAYAgZGDDD",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzgF0GmxMLzMzMzYWmlZmlhxMzGAwAAzMGGGA",
				"LzMGjZZZZMmhBAAAAsYmNYADY2YCZWAgZZmZGjlFTbMzYsMzMzYYZWMWmZGzMLAAzAgZGDDD",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzgN0GmZZmlZmZmHYMLzyMzywYmZBAYAgZGDDD",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzgN0GmZZmlZmZGjZZWmZWGGzMbAgZAgZGDDD",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzYstYajZGjlZMzMjZxyMzywYmZBAYAgZGDDD",
				"LzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzYstYajZGjlZmZGjZxyMzywYmZBAYAgZGDDD",
				"LzMGjZZZZMmhBAAAAsYmNYADY2YCZWAgZZmZGjlFTbMzYsMzMzYYZWmxyMzYmZBAYAgZGDDD",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzYstMTbMzglZmZGzMsMzsMMmZWAAGAYmxwwA",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzgN0GmxMLzYmZGzysMzsMMmZ2AAmxAYmxwwA",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzgF0GmZbmlZMzMjZZWmZWGGzMLAAzAgZGDDD",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzYssYajZGjlZMzMDLzyMzywYmZBAYAgZGDDD",
				"LzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzYstYajZGjlZMz8AjZZWmZWGGzMLAADAMzYYYA",
				"LzMGjZZZZMmhBAAAAsYmNYADY2YCZWAgZbmZGjtFTYmZbsMzMzYGLWmZWGmZmZBAYAgZGDDD",
				"LzMGjZZZZMmhBAAAAsYmNYADY2YCZWAgZbmZGjtFTbMzYsMzMzYYZWMWmZGzMLAAzAgZGDDD",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzYssYCzMmZZmZmxMWsMzsMMmZWAAGAYmxwwA",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzgN0GmZbmlZmZGjZZWmZWGGzMLAAzAgZGDDD",
				"bzMmZmZZbZMMjBAAAAsYmNYADY2YCZWAgZbmZGjtFTbMzsNWmZmZMsYZYxMDzsMAgZAwMjhhB",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzYstMTbMzsxyMzMjZwyMzywYmZBAYAgZGDDD",
				"bzMGjZZbZMmhBAAAAsYmNYADY2YCZWAgZbmZGjtFTYmZZsMzMzYYxyMzywYmZZAADDgZGDz4DA",
				"LzMmZmZZbZMMjBAAAAsYmNYADY2YCZWAgZbmZGjtFTLMzsNWmZmZMsMLDLmZYmtBAMAwMjhhB",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMbzMzYstYajZmtxyMzMjhFLzMLDjZmFAgBAmZMMMA",
				"bzMmZmZZbZMMjBAAAAsYmNYADY2YCZWAgZbmZGjtFTLMzsNWmZmZMsMLDLmZYmtBAMAwMjhhB",
				"bzMmZmZZbZMMjZAAAAgFzsBDYAzGTIzCAMbzMzYstYahZmtxyMmZMsYZGLGDzsNAwMMAmZMMMA",
				"bzMmZmZZbZMMjBAAAAsYmNYADY2YCZWAgZbmZGzstMTMzMLsMjZGzwsMsYmhZ2GAwMAYmxwwA",
				"bzMmZmZZbZMMjBAAAAsYmNYADY2YCZWAgZZmZGjtFTYmZZsMzMzYYZWmxiZGmZZAADAMzYYYA",
				"bzMGjZZbZMmhBAAAAsYmNYADY2YCZWAAbzMzYstMTYmZjlZmZGzwsMzsMMmZ2GAwwAYmxwM+AA",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMbzMzYstYajZGjlZmZGDLWmZWGGzMLAADDgZGDDD",
				"bzMmZmZZbZMMjBAAAAsYmNYADY2YCZWAgZbmZGjtFTbMzsMWmZmZMsMLDLmZYmlBAMAwMjhhB",
				"LzMGjZZbZMmhBAAAAsYmNYADY2YCZWAgZbmZGjtlZCzMYZmZm5BmhZZmZZYMzsNAgBAmZMMjPA",
				"bzMGjZZbZMmhBAAAAsYmNYADY2YCZWAgZbmZGzstMTLmZglZmZGzglZmlhxMzyAAGAYmxwM+AA",
				"bzMmZmZZbZMMjBAAAAsYmNYADY2YCZWAgZZmZGjtlZahZmNziZmZMDWGWMzwMLDAYGAMzYYYA",
				"bzMmZmZZbZMMjZAAAAgFzsBDYAzGTIzCAMbzMzYstYahZGjlZmZGDLzywixwMLDAYYAMzYYYA",
				"bzMmZmZZbZMMjBAAAAsYmNYADY2YCZWAgZbmZGjtlZahZmNWmZmZMDzywiZGmZbAADAMzYYYA",
				"bzMmZmZZbZMMjBAAAAsYmNYADY2YCZWAgZbmZGjtFTLMzsNWmZmZMsMLDLmZYmlBAMAwMjhhB",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMbzMzYstYajZmlx2MzMjhlZZMLDjZmFAgBAmZMMMA",
				"bzMGjZZbZMmhZAAAAgFzsBDYAzGTIzCAMLzMzYstYajZmtxyMzMjhlZZMLDjZmFAgBAmZMMMA",
			},
			["heroTrees"] = {
				["55"] = {
					["name"] = "Stormbringer",
					["slug"] = "stormbringer",
				},
				["56"] = {
					["name"] = "Farseer",
					["slug"] = "farseer",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 56, 1, 95, nil, nil, nil, 1, 35, 9, 5, 30, 9, 2, 21, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 56, 0.9982, 1659, 3, 1241, 14, 1, 230, 13, 2, 100, 12 },
							{ 55, 0.0018, 3, nil, nil, nil, 7, 3, 11 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 56, 1, 656, nil, nil, nil, 28, 594, 25, 27, 34, 18, 26, 19, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 56, 1, 274, nil, nil, nil, 28, 274, 25 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 56, 1, 103, nil, nil, nil, 25, 37, 9, 1, 34, 9, 26, 24, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 56, 0.9975, 1996, 8, 1534, 21, 2, 105, 13, 1, 235, 12 },
							{ 55, 0.0025, 5, nil, nil, nil, 7, 5, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 56, 1, 812, 8, 769, 22, 27, 29, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 56, 1, 378, nil, nil, nil, 5, 378, 24 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 56, 1, 102, nil, nil, nil, 8, 37, 9, 1, 32, 9, 2, 20, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 56, 0.9966, 1776, 13, 1334, 19, 1, 228, 13, 2, 96, 12 },
							{ 55, 0.0034, 6, nil, nil, nil, 7, 6, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 56, 1, 624, 3, 562, 20, 11, 16, 20, 27, 36, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 56, 1, 187, nil, nil, nil, 29, 182, 24 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 56, 1, 106, 1, 45, 9, 3, 27, 9, 2, 24, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 56, 0.9973, 2232, 13, 1642, 20, 1, 271, 13, 2, 125, 13 },
							{ 55, 0.0027, 6, nil, nil, nil, 7, 6, 11 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 56, 1, 881, 3, 777, 20, 14, 55, 24, 15, 36, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 56, 1, 426, nil, nil, nil, 16, 377, 25, 14, 49, 24 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 56, 1, 92, nil, nil, nil, 3, 32, 8, 1, 30, 8, 2, 14, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 56, 0.9984, 1861, 13, 1484, 18, 1, 201, 13, 22, 35, 19 },
							{ 55, 0.0016, 3, nil, nil, nil, 7, 3, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 56, 1, 775, nil, nil, nil, 23, 727, 24, 1, 27, 17, 2, 14, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 56, 1, 317, nil, nil, nil, 24, 317, 24 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 56, 1, 100, nil, nil, nil, 10, 34, 9, 1, 36, 8, 2, 27, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 56, 0.9981, 2073, 5, 1641, 21, 1, 205, 13, 2, 107, 13 },
							{ 55, 0.0019, 4, nil, nil, nil, 7, 4, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 56, 1, 900, 5, 842, 22, 17, 16, 24, 11, 16, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 56, 1, 426, nil, nil, nil, 18, 417, 24 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 56, 1, 131, nil, nil, nil, 13, 42, 9, 1, 47, 8, 2, 24, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 56, 0.9974, 1887, 19, 1410, 19, 2, 131, 13, 1, 233, 12 },
							{ 55, 0.0026, 5, nil, nil, nil, 7, 5, 11 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 56, 1, 729, 19, 670, 21, 20, 30, 19, 2, 16, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 56, 1, 305, nil, nil, nil, 21, 305, 24 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 56, 1, 126, 1, 47, 8, 10, 46, 9, 2, 19, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 56, 0.9984, 2422, 3, 1761, 18, 1, 309, 13, 2, 143, 13 },
							{ 55, 0.0016, 4, nil, nil, nil, 7, 4, 11 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 56, 1, 909, 3, 770, 20, 9, 84, 24, 11, 17, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 56, 1, 405, nil, nil, nil, 12, 331, 24, 9, 74, 24 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 56, 0.9965, 1137, 1, 333, 9, 2, 195, 9, 3, 438, 8 },
							{ 55, 0.0035, 4, nil, nil, nil, 4, 4, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 56, 0.9975, 20062, 5, 15245, 21, 6, 173, 14, 1, 2043, 13 },
							{ 55, 0.0025, 51, nil, nil, nil, 7, 36, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 56, 1, 8763, 8, 7830, 22, 1, 308, 17, 9, 391, 24 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 56, 1, 4016, 8, 3765, 23, 9, 248, 24 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 83, nil, nil, nil, 31, 71, 294258 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 56, 1, 3, nil, nil, nil, 31, 3, 269330 },
								},
							},
							["median"] = {
								["all"] = {
									{ 56, 1, 10, nil, nil, nil, 49, 10, 305863 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 83, nil, nil, nil, 31, 71, 294258 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 56, 1, 3, nil, nil, nil, 31, 3, 269330 },
								},
							},
							["median"] = {
								["all"] = {
									{ 56, 1, 10, nil, nil, nil, 49, 10, 305863 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 130, nil, nil, nil, 41, 113, 267732, 37, 14, 278377 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 56, 1, 11, nil, nil, nil, 41, 11, 256719 },
								},
							},
							["median"] = {
								["all"] = {
									{ 56, 1, 17, nil, nil, nil, 41, 12, 283946 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 79, nil, nil, nil, 42, 63, 311465, 43, 13, 308890 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 56, 1, 7, nil, nil, nil, 42, 4, 296473 },
								},
							},
							["median"] = {
								["all"] = {
									{ 56, 1, 6, nil, nil, nil, 42, 6, 330601 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 441, 44, 401, 434869, 45, 18, 424618, 46, 19, 444042 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 56, 1, 36, nil, nil, nil, 47, 33, 408143 },
								},
							},
							["median"] = {
								["all"] = {
									{ 56, 1, 64, nil, nil, nil, 44, 61, 442518 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 216, 6, 176, 272785, 36, 18, 256977, 37, 19, 271191 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 56, 1, 27, nil, nil, nil, 38, 17, 236983 },
								},
							},
							["median"] = {
								["all"] = {
									{ 56, 1, 22, nil, nil, nil, 6, 11, 285731 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 183, nil, nil, nil, 40, 122, 264331, 6, 42, 260936 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 56, 1, 18, nil, nil, nil, 10, 15, 242414 },
								},
							},
							["median"] = {
								["all"] = {
									{ 56, 1, 20, nil, nil, nil, 34, 20, 278244 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 504, 6, 399, 243725, 35, 72, 253004, 10, 22, 230976 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 56, 1, 70, nil, nil, nil, 6, 60, 232809 },
								},
							},
							["median"] = {
								["all"] = {
									{ 56, 1, 47, nil, nil, nil, 6, 39, 249222 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 440, 31, 429, 564418 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 56, 1, 60, nil, nil, nil, 31, 60, 539193 },
								},
							},
							["median"] = {
								["all"] = {
									{ 56, 1, 37, nil, nil, nil, 48, 37, 582947 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 226, nil, nil, nil, 32, 128, 249390, 39, 41, 231900, 10, 21, 247774 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 56, 1, 18, nil, nil, nil, 39, 7, 220549 },
								},
							},
							["median"] = {
								["all"] = {
									{ 56, 1, 19, nil, nil, nil, 32, 12, 258252 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 2827, 6, 1407, 252220, 31, 774, 545559, 32, 154, 249390 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 56, 1, 426, nil, nil, nil, 6, 231, 234501, 10, 124, 217463, 33, 19, 226026 },
								},
							},
							["median"] = {
								["all"] = {
									{ 56, 1, 363, nil, nil, nil, 6, 209, 261535, 34, 92, 275259, 35, 25, 259228 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 10, nil, nil, nil, 30, 10, 274629 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 56, 1, 10, nil, nil, nil, 30, 10, 274629 },
								},
							},
						},
					},
				},
			},
		},
		["263"] = {
			["prefix"] = "CcQAAAAAAAAAAAAAAAAAAAAAAMzM",
			["builds"] = {
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmxYZxYjZmtxyMzMzgFmBAYGGzMMTgZGMYMA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDLkFYGGawCAzyMmxYZxYjZmtxyMzMzDwswMAAzwYmhZCMzgBjB",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkNYGGawCAz2MmxYZxYjZmtxyMzMzwswMAAzwYmhRgZGMYMA",
				"zMjZmZmZmZmZGzAAAAAAAAAgFYDmxiGbDgZC2AYWmxMGLLGbMzsNWm5BmZGsMmBAAYMmRMzAMYMA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAz2MmxYZxYjZmtxyMzMzwswMAAzwYmhRgZGMYMA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDLkFYGGawCAzyMmxYZZGbMzsNWmZmZYsMmBAYGGzMMCMzgBjB",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkNYGGawCAz2MmxYZxYjZmtxyMzMzYswMAAzwYmhRgZGMYMA",
				"jZmZmZmZmZmZGzAAAAAAAAAgFYDmxiGbDgZC2AYWmxMGLLGYmZbsMzMzMYZMDAAwYMjYmBYwYA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAz2MmxYZZGbMzsNWmZmZYsMmBAYGGzMMCMzgBjB",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDLkFYGGawCAzyMmxYZxYjZmtxyMzMzgFmBAYGGzMMTgZGMYMA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAz2MmxYZxAzMbjlZmZmhZZMDAwMMmZYEYmBDGDA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAz2MmxYZZGbMzsNWmZmZeAzgZAAmhxMDjAzMYwYA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmxYZxYjZmtxyMzMzYswMAAzwYmhRgZGMYMA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDLkFYGGawCAzyMmxYZZGLMzswyMzMzDYmFmBAYGGzMMCMzgBjB",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAz2MmxYZxYjZmtxyMzMzwYMDAwMMmZYEYmBDGDA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmxYZxYjZmtxyMzMzwYMDAwMMmZYEYmBDGDA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmxMLLzYzMzglZmZGMGzAAMDjZGmJwMDGMGA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDLkFYGGawCAzyMmZGLLzAzMbsMzMzwwYGAgZYMzYmJwMDGMGA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAz2MmZYZBbYmtZWmZmZeAmlxMAAzwYmhZCMzgBjB",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmxYZxYjZGjlZmZmhZhZAAmhxMDzEYmBDGDA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmxYZxYjZmtxyMzMzDwsMmBAYGGzMMCMzgBjB",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmZGLLzAzMbsMzMzwwYGAgZYMzYmJwMDGMGA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAz2MmxYZxYjZmtxyMzMDzsMmBAYGGzMMCMzgBjB",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmxMLLzYzMzglZmZGMLMDAwMMmZYmAzMYwYA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDLkFYGGawCAz2MmxYZZGbMzsNWmZmZYsMGAAzwYmhZCMzgBjB",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmxYZZGbMzsNWmZmZeAjFmBAYGGzMMCMzgBjB",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmxMLLzgZmZjlZmZGYZMDAwMMmZYmAzMYwYA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmxYZxYjZmtxyMzMzDYmFmBAYGGzMMCMzgBjB",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmxYZxYhZmtxyMzMzgFmBAYGGzMMTgZGMYMA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAz2MmZGLLzYjZmFWmZmZYYMDAwMMmZMjAzMYwYA",
				"zgZmZmZmhZmZAAAAAAAAA2AsZGDbkFYGGawCAzyMmZGLLGLMzsZWmZmZYYMAAmhxMjZmAzMYwYA",
			},
			["heroTrees"] = {
				["54"] = {
					["name"] = "Totemic",
					["slug"] = "totemic",
				},
				["55"] = {
					["name"] = "Stormbringer",
					["slug"] = "stormbringer",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 55, 1, 51, nil, nil, nil, 13, 51, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 55, 1, 706, 9, 674, 16, 25, 23, 19 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 55, 1, 229, nil, nil, nil, 23, 229, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 55, 1, 33, nil, nil, nil, 26, 33, 23 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 55, 1, 48, nil, nil, nil, 22, 44, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 55, 0.9954, 647, 9, 614, 19, 2, 23, 15 },
							{ 54, 0.0046, 3, nil, nil, nil, 8, 3, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 55, 1, 198, nil, nil, nil, 23, 198, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 55, 1, 45, nil, nil, nil, 24, 45, 22 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 55, 1, 46, nil, nil, nil, 1, 46, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 55, 0.9935, 760, 9, 728, 17, 3, 21, 15 },
							{ 54, 0.0065, 5, nil, nil, nil, 8, 5, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 55, 1, 240, nil, nil, nil, 27, 236, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 55, 1, 32, nil, nil, nil, 28, 32, 22 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 55, 1, 54, nil, nil, nil, 13, 47, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 55, 0.9931, 869, 1, 830, 15, 14, 21, 17, 3, 18, 14 },
							{ 54, 0.0069, 6, nil, nil, nil, 8, 6, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 55, 1, 291, nil, nil, nil, 15, 288, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 55, 1, 56, nil, nil, nil, 16, 56, 24 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 55, 1, 49, nil, nil, nil, 19, 49, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 55, 0.9943, 696, 1, 664, 16, 3, 15, 16, 10, 17, 14 },
							{ 54, 0.0057, 4, nil, nil, nil, 8, 4, 10 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 55, 1, 216, nil, nil, nil, 20, 212, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 55, 1, 30, nil, nil, nil, 21, 30, 24 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 55, 1, 60, nil, nil, nil, 1, 60, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 55, 1, 804, 9, 769, 18, 2, 17, 22, 3, 18, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 55, 1, 283, nil, nil, nil, 17, 279, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 55, 1, 54, nil, nil, nil, 17, 54, 23 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 55, 1, 72, nil, nil, nil, 1, 72, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 55, 0.9961, 761, 9, 715, 16, 18, 22, 14, 3, 24, 13 },
							{ 54, 0.0039, 3, nil, nil, nil, 4, 3, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 55, 1, 171, nil, nil, nil, 12, 171, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 55, 1, 21, nil, nil, nil, 5, 21, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 55, 0.9444, 51, nil, nil, nil, 1, 51, 9 },
							{ 54, 0.0556, 3, nil, nil, nil, 4, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 55, 0.9964, 834, 9, 790, 15, 10, 20, 16, 3, 19, 16 },
							{ 54, 0.0036, 3, nil, nil, nil, 8, 3, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 55, 1, 226, nil, nil, nil, 12, 219, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 55, 1, 33, nil, nil, nil, 12, 33, 22 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 55, 0.9907, 534, 1, 506, 9, 2, 15, 9, 3, 13, 8 },
							{ 54, 0.0093, 5, nil, nil, nil, 4, 5, 7 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 55, 0.9949, 7394, 5, 6980, 20, 6, 224, 21, 7, 170, 18 },
							{ 54, 0.0051, 38, nil, nil, nil, 8, 27, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 55, 1, 2521, 9, 2474, 20, 10, 24, 19, 3, 23, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 55, 1, 502, nil, nil, nil, 11, 502, 23 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 26, nil, nil, nil, 1, 26, 289770 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 26, nil, nil, nil, 1, 26, 289770 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 39, nil, nil, nil, 30, 35, 273999 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 31, nil, nil, nil, 1, 27, 337078 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 81, nil, nil, nil, 30, 77, 532686 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 55, 1, 3, nil, nil, nil, 31, 3, 408091 },
								},
							},
							["median"] = {
								["all"] = {
									{ 55, 1, 6, nil, nil, nil, 29, 6, 453666 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 57, nil, nil, nil, 1, 51, 270851 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 55, 1, 3, nil, nil, nil, 1, 3, 241958 },
								},
							},
							["median"] = {
								["all"] = {
									{ 55, 1, 6, nil, nil, nil, 1, 6, 285878 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 61, nil, nil, nil, 1, 61, 266653 },
								},
							},
							["median"] = {
								["all"] = {
									{ 55, 1, 10, nil, nil, nil, 1, 10, 275137 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 131, nil, nil, nil, 1, 120, 245568 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 55, 1, 4, nil, nil, nil, 1, 4, 230689 },
								},
							},
							["median"] = {
								["all"] = {
									{ 55, 1, 16, nil, nil, nil, 1, 16, 259931 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 78, nil, nil, nil, 30, 78, 549107 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 55, 1, 8, nil, nil, nil, 30, 8, 537009 },
								},
							},
							["median"] = {
								["all"] = {
									{ 55, 1, 3, nil, nil, nil, 30, 3, 589681 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 74, nil, nil, nil, 1, 74, 242614 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 55, 1, 4, nil, nil, nil, 1, 4, 226699 },
								},
							},
							["median"] = {
								["all"] = {
									{ 55, 1, 8, nil, nil, nil, 1, 8, 261091 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 853, 1, 781, 247029, 14, 72, 263488 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 55, 1, 81, nil, nil, nil, 1, 81, 230500 },
								},
							},
							["median"] = {
								["all"] = {
									{ 55, 1, 118, nil, nil, nil, 1, 114, 261091 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 3, nil, nil, nil, 29, 3, 295007 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 55, 1, 3, nil, nil, nil, 29, 3, 295007 },
								},
							},
						},
					},
				},
			},
		},
		["264"] = {
			["prefix"] = "CgQAAAAAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"gBAAAAzMzsstMzMzMjZGjZgFYDmxmGbDIzAbMzMY2mZMa2WmZ2MjZhFjZGDLzyAAAAzMDmZAgBzA",
				"gBAAAAzMzsstMmZmZmZGjZMsBbwMW0YbAZGYDjZYWmZMaWWmZ2MjZjFjZGDLzyAAAAmZwMDAjBzA",
				"gBAAAAzMzsstMmZmZMzYMjhFYDmxiGbDIzAbYmZY2mZMaWWmZ2MjZjFjZGDmlZAAYAMzgZGAGDG",
				"gBAAAAzMzsssNzMzMjZGjZMWMzCMgJYWYCMWwMDmtZGjmtlZmNzYWYxYmxwysMAAAwMzAgZGYwM",
				"gBAAAAzMzsstMmZmZMzYMMsAbwMW0YbAZGYDzMDzyMzMaWWmZ2MjBLzYmxgZZGAAGAzMYmBgxgB",
				"gBAAAAzMzsstMmZmZMzMjZMsAbwMW0YbAZGYDzMY2mZMa2WmZ2MjZjFjZGDLzyAAgBwMDmZAYMYA",
				"gBAAAAzMzsstMzMzMjZGjZgFYDmxiGbDIzAbMzMY2mZMa2WmZ2MjZjFjZGDLzyAAAAzMDmZAgBzA",
				"AAAAAYmZmltlxMzMzMzYMjxiZWgBMBzCTgxCzYGmlZGjmllZmNzY2YxYm5BGWmlBAAAYGAMzwYwM",
				"gBAAAAzMzsstMmZmZMzYMMsAbwMW0YbAZGYDzMDz2MjRzyyMzmZMbsYMzYMmlZAAYAMzgZGAGDG",
				"gBAAAAzMzsstMzMzMjZGjZgFYDmxiGbDIzAbMzMY2mZMa2WmZ2MjZhFjZGDLzyAAAAzMDmZAgBzA",
				"gBAAAAzMzsstMzMzMjZGjhhFYDmxiGbDIzAbYmBzyMjRz2yMzmZMYxYmxYWmlZAAYAMzgZGAMDG",
				"gBAAAAzMzsstMzMzYMzYMMsAbwMW0YbAZGYDzMDzyMzMaWWmZ2MjBLzYmxgZZGAAGgZmBzMAMGMA",
				"gBAAAAzMzsstMmZmZMzYMMsAbwMW0YbAZGYDzMDzyMjRz2yMzmZMYxYm5BGjZZGAAGAzMYmBgxgB",
				"gBAAAAzMzsstMmZmZMzMjhhFYDmxiGbDIzAbYmBz2MjRzyyMzmZMbsYMzYMmlZAAYAMzgZGAGDG",
				"gBAAAAzMzsstMzMzMjZGjZgFYDmxmGbDIzAbMzMY2mZMa2WmZ2MjZjFjZGDLzyAAAAzMDmZAgBzA",
				"gBAAAAzMzsstMmZmZMzYMjhFYDmxiGbDIzAbYmZY2mZMa2WmZ2MjBLGzMGjZZGAAGAzMYmBgxgB",
				"gBAAAAzMzsstMmZmZMzYMjhFYDmxiGbDIzAbYmZYWmZmRzyyMzmZMYZGzMGMLDAAGAzMYmBgxgB",
				"gBAAAAzMzsstMmZmZMzYMjhFYDmxiGbDIzAbYmZY2mZMaWWmZ2MjZjFjZGDLzyAAgBwMDmZAYMYA",
				"gBAAAAzMzsstMmZmZMzMjZMsAbwMW0YbAZGYDzMY2mZMaWWmZ2MjZjFjZmHYwsMAAYAMzgZGAGDG",
				"gBAAAAzMzsstYmZYMzYmZMsAbwMW0YbAZGYDzMDzyMzMa2WmZYGDWmxMjxYWmBAgBwMDmZAwAzA",
				"gBAAAAzMzsstMmZmZMzYMjhFYDmxiGbDIzAbYmZY2mZmRzyyMzmZMYZGzMGMLGAAGAzMYmBgxgB",
				"gBAAAAzMzsstMmZmZMzMjZMsAbwMW0YbAZGYDzMY2mZMaWWmZ2MjZjFjZGDmlZAAYAMzgZGAGDG",
				"gBAAAAzMzsstMmZmZmZGjZMsBbwMW0YbAZGYDjZYWmZMa2WmZ2MjZjFjZGDLzyAAAAmZwMDAjBzA",
				"gBAAAAzMzsstMmZmZMzYMjhFYDmxiGbDIzAbYmZY2mZmRzyyMzmZMYZGzMGMLDAAGAzMYmBgxgB",
				"gBAAAAzMzsstMmZmZMzMjZMsAbwMW0YbAZGYDzMY2mZMTzyyMzmZMbsYMzYwsMAAYAMzgZGAGDG",
				"gBAAAAzMzsstMmZmZMzYMjhFYDmxiGbDIzAbYmZYWmZMaWWmZ2MjBLGzMGjZZGAAGAzMYmBgxgB",
				"gBAAAAzMzsstMzMzMjZGjZgFYDmxiGbDIzAbMzMY2mZMaWWmZ2MjZhFjZGDLzyAAAAzMDmZAgBzA",
				"gBAAAAzMzsssZmZmZMzYMjZWMzCMgJY2YCMWYmZwsNzY0ssMzsZGziZzYmxgZZAAAAzMAYmBGMD",
				"gBAAAAzMzsstMmZmZMzYMMsAbwMW0YbAZGYDzMDzyMzMa2WmZ2MjZjlZMzYwsMAAYAMzgZGAGDG",
				"gBAAAAzMzsstMmZmZMzYMMsAbwMW0YbAZGYDzMDzyMzMa2WmZ2MjBLzYmxgZZGAAGAzMYmBgxgB",
				"gBAAAAzMzsstMmZmZMzYMMsAbwMW0YbAZGYDzMDz2MzMaWWmZ2MjBLzYmxgZZGAAGAzMYmBgxgB",
				"gBAAAAzMzsstMmZmZMzMjhhFYDmxiGbDIzAbYmBzyMzMaWWmZ2MjBLzYmxgZZGAAGAzMYmBgxgB",
				"gBAAAAzMzsstMmZmZMzYMMsAbwMW0YbAZGYDzMDz2MzMaWWmZYGDWmxMzDMYWmBAgBwMDmZAYMYA",
				"gBAAAAzMzsstMzMzMjZGjhhFYDmxiGbDIzAbYmBzyMzMaWWmZ2MjBLzYmxgZZGAAGAzMYmBAzgB",
				"gBAAAAzMzsstMmZmZMzYMMsAbwMW0YbAZGYDzMDzyMjRz2yMzmZMYxYmxYWmlZAAYAMzgZGAGDG",
				"gBAAAAzMzsstMmZmZMzMjhhFYDmxiGbDIzAbYmBz2MjRzyyMzmZMYxYmxYWmlZAAYAMzgZGAGDG",
				"gBAAAAzMzsssNmZmZMzYMMsAbwMW0YbAZGYDzMDzyMjRzyyMzmZMYxYmxYWmlZAAYAMzgZGAGDG",
				"gBAAAAzMzsstMmZmZMzYMMsAbwMW0YbAZGYDzMDzyMjRzyyMziZMbsYMzYGLzyAAgBwMDmZAYMYA",
				"gBAAAAzMzsstMmZmZMzMjhhFYDmxiGbDIzAbYmBz2MjRzyyMzmZMbsYMzYGLzyAAgBwMDmZAYMYA",
				"gBAAAAzMzsstMzMzMjZGjZgFYDmxiGbDIzAbMzMY2mZMaWWmZ2MjZjFjZGDLzyAAAAzMDmZAgBzA",
				"gBAAAAzMzsstMmZmZMzYMMsAbwMW0YbAZGYDzMDzyMjRz2yMzmZMbsYMzYGLzyAAgBwMDmZAYMYA",
				"gBAAAAzMzsstMmZmZMzMjhhFYDmxiGbDIzAbYmBz2MzMaWWmZYGDWmxMjhlZZGAAGAzMYmBgxgB",
				"gBAAAAzMzsstMmZmZMzYMMsAbwMW0YbAZGYDzMDz2MzMa2WmZYGDWmxMjxsMLDAAGAzMYmBgxgB",
				"gBAAAAzMzsstMmZmZMzMjhhFYDmxiGbDIzAbYmBzyMzMaWWmZYGDWmxMjhlZZGAAGAzMYmBgxgB",
				"gBAAAAzMzsssNzMzYMzYmZgFYDmxiGbDIzAbmhZY2GjZa2WmZWMjZhFzDMzYwsMAAAwMzgZGAYwM",
				"gBAAAAzMzsssNjZGjZGzMDjFYDmxiGbDIzAbmhZw2YMTz2yMzmZMLsYegZGzwsMAAAwMzgZGAYwM",
				"gBAAAAzMzsssNjZGjZGzMYsALwMW0YbAZGYzMMD2GjZa2WmZ2MjZxsYmZGDmlBAAAmZGMzAADmB",
				"gBAAAAzMzsssNzMzYMzYmBjFYDmxiGbDIzAbmBDz2YMTz2yMzmZMLsYmZGDmlBAAAmZGMzAADmB",
				"gBAAAAzMzsssNzMzYMzYmBsAbwMW0YbAZGYzMMDWGzMTz2yMzmZMLsMzDMzYwsMAAAwMzgZGAYwM",
				"gBAAAAzMzsssNzMzYMzYmBsAbwMW0YbAZGYzMMDzyYmZa2WmZ2MjZhlZMzYwsMAAAwMzgZGAYwM",
				"gBAAAAzMzsssNjZYMzYmBjFYDmxmGbDIzAbmZYYWGjZa2WmZ2MjZjNzMzYwsMAAAwMzgZGAYwM",
				"gBAAAAzMzsssNjZGjZGzMDjFYDmxmGbDIzAbmhZw2YMTz2yMzmZMLsYegZGzwsMAAAwMzgZGAYwM",
				"gBAAAAzMzsssNzMzYMzYmBjFYDmxiGbDIzAbmBDWGzMTzyyMziZMbsMzDMzYwsMAAAwMzgZGAYwM",
				"gBAAAAzMzsssNzMzYMzYmZYsAbwMW0YbAZGYzMYY2GjZa2WmZ2MjZhFzDMzYwsMAAAwMzgZGAYwM",
				"gBAAAAzMzsssNjZGjZGzMDjFYDmxiGbDIzAbmhZY2GjZa2WmZ2MjZhFzDMzYwsMAAAwMzgZGAYwM",
				"gBAAAAzMzsssNjZGjZGzMYsAbwMW0YbAZGYzMMDzyYMTz2yMzmZMLsYmZGDmlBAAAmZGMzAADmB",
				"gBAAAAzMzsssNzMzYMzYmBjFYDmxiGbDIzAbmBD2GzMTz2yMzmZMLsMzYGDmlBAAAmZGMzAADmB",
				"gBAAAAzMzsssNzMzYMzYmBjFYDmxiGbDIzAbmBDzyYMTz2yMzmZMLsYmZGDmlBAAAmZGMzAADmB",
			},
			["heroTrees"] = {
				["54"] = {
					["name"] = "Totemic",
					["slug"] = "totemic",
				},
				["56"] = {
					["name"] = "Farseer",
					["slug"] = "farseer",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 54, 1, 69, nil, nil, nil, 1, 28, 9, 17, 25, 9, 2, 13, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 54, 0.9965, 1434, 38, 790, 19, 10, 169, 15, 1, 172, 14 },
							{ 56, 0.0035, 5, nil, nil, nil, 4, 5, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 54, 1, 531, 38, 377, 20, 39, 56, 23, 40, 46, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 54, 1, 180, nil, nil, nil, 41, 156, 24, 39, 16, 23 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 54, 1, 74, nil, nil, nil, 1, 30, 9, 18, 16, 9, 2, 14, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 54, 0.9973, 1467, 35, 696, 20, 10, 174, 16, 1, 168, 14 },
							{ 56, 0.0027, 4, nil, nil, nil, 4, 4, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 54, 1, 528, 35, 283, 21, 36, 78, 23, 37, 20, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 54, 1, 155, nil, nil, nil, 11, 8, 24, 36, 22, 23, 35, 108, 22 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 54, 0.9639, 80, nil, nil, nil, 1, 32, 9, 3, 28, 9, 10, 12, 9 },
							{ 56, 0.0361, 3, nil, nil, nil, 4, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 54, 0.997, 1649, 18, 871, 18, 1, 183, 14, 10, 167, 14 },
							{ 56, 0.003, 5, nil, nil, nil, 4, 5, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 54, 1, 644, 18, 407, 20, 42, 108, 21, 15, 31, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 54, 1, 188, nil, nil, nil, 43, 147, 24, 44, 34, 23 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 54, 1, 100, nil, nil, nil, 17, 42, 9, 1, 34, 8, 2, 15, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 54, 0.997, 1996, 18, 1086, 18, 10, 210, 15, 1, 186, 13 },
							{ 56, 0.003, 6, nil, nil, nil, 4, 6, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 54, 1, 707, 18, 462, 19, 19, 70, 23, 20, 31, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 54, 1, 237, nil, nil, nil, 21, 180, 24, 22, 19, 22, 20, 22, 21 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 54, 1, 68, nil, nil, nil, 31, 22, 9, 1, 23, 8, 2, 17, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 54, 1, 1553, 5, 830, 21, 10, 168, 14, 2, 90, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 54, 1, 622, 31, 386, 21, 12, 14, 24, 32, 68, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 54, 1, 206, nil, nil, nil, 33, 149, 24, 32, 22, 23, 34, 21, 22 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 54, 1, 96, nil, nil, nil, 17, 40, 9, 23, 15, 9, 1, 35, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 54, 0.9983, 1790, 24, 1030, 21, 10, 175, 15, 2, 105, 14 },
							{ 56, 0.0017, 3, nil, nil, nil, 4, 3, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 54, 1, 719, 18, 520, 20, 25, 59, 23, 15, 24, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 54, 1, 244, nil, nil, nil, 26, 225, 24, 22, 19, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 54, 1, 81, nil, nil, nil, 2, 20, 9, 3, 17, 9, 27, 13, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 54, 0.9952, 1459, 9, 815, 19, 1, 174, 14, 10, 174, 14 },
							{ 56, 0.0048, 7, nil, nil, nil, 28, 4, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 54, 1, 476, nil, nil, nil, 29, 343, 24, 14, 34, 21, 15, 22, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 54, 1, 111, nil, nil, nil, 30, 106, 23 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 54, 1, 83, nil, nil, nil, 13, 28, 9, 2, 18, 9, 1, 32, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 54, 0.9978, 1796, 9, 1003, 20, 10, 211, 14, 2, 107, 14 },
							{ 56, 0.0022, 4, nil, nil, nil, 4, 4, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 54, 1, 717, 9, 497, 21, 14, 77, 22, 15, 28, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 54, 1, 217, nil, nil, nil, 16, 188, 24, 14, 23, 23 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 54, 0.9864, 871, 1, 260, 9, 2, 131, 9, 3, 334, 9 },
							{ 56, 0.0136, 12, nil, nil, nil, 4, 9, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 54, 0.9972, 15762, 5, 8198, 21, 6, 1392, 19, 7, 1548, 18 },
							{ 56, 0.0028, 45, nil, nil, nil, 8, 4, 14, 4, 32, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 54, 1, 6266, 9, 3958, 21, 10, 465, 18, 1, 225, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 54, 1, 2072, 9, 1615, 22, 11, 36, 24, 12, 35, 24 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 70, nil, nil, nil, 46, 38, 303537, 57, 21, 298148 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 54, 1, 9, nil, nil, nil, 58, 6, 260373 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 10, nil, nil, nil, 46, 6, 304540 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 12, nil, nil, nil, 46, 6, 243510 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 54, 1, 3, nil, nil, nil, 46, 3, 203720 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 70, nil, nil, nil, 46, 38, 303537, 57, 21, 298148 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 54, 1, 9, nil, nil, nil, 58, 6, 260373 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 10, nil, nil, nil, 46, 6, 304540 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 101, nil, nil, nil, 46, 45, 269201, 54, 25, 269680 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 54, 1, 8, nil, nil, nil, 46, 5, 252261 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 14, nil, nil, nil, 55, 11, 282600 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 80, nil, nil, nil, 55, 41, 334047, 48, 24, 321605 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 10, nil, nil, nil, 54, 7, 332397 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 373, nil, nil, nil, 53, 146, 578832, 55, 144, 457205, 47, 16, 508413 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 54, 1, 9, nil, nil, nil, 56, 6, 399974 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 25, nil, nil, nil, 55, 15, 452770 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 166, nil, nil, nil, 46, 77, 287658, 52, 12, 278907, 48, 38, 281595 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 54, 1, 16, nil, nil, nil, 46, 5, 239636 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 24, nil, nil, nil, 46, 18, 288406 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 159, nil, nil, nil, 46, 70, 280406, 48, 49, 274851 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 54, 1, 6, nil, nil, nil, 46, 3, 247389 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 7, nil, nil, nil, 46, 7, 279081 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 455, 46, 180, 264852, 50, 63, 281726, 52, 19, 253339 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 54, 1, 21, nil, nil, nil, 46, 9, 228069 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 49, nil, nil, nil, 46, 18, 267445, 53, 14, 282248 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 427, nil, nil, nil, 50, 67, 589650, 51, 21, 584577, 57, 138, 576277 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 54, 1, 24, nil, nil, nil, 48, 17, 546008 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 53, nil, nil, nil, 50, 19, 589875, 57, 13, 588198 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 176, nil, nil, nil, 46, 90, 254917, 48, 37, 221209 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 54, 1, 11, nil, nil, nil, 48, 7, 196750 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 7, nil, nil, nil, 46, 7, 255667 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 2669, 46, 995, 264123, 47, 89, 296038, 48, 851, 249353 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 54, 1, 275, nil, nil, nil, 46, 82, 229320, 48, 109, 235821, 49, 36, 218986 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 377, nil, nil, nil, 46, 142, 262590, 50, 57, 438442, 51, 21, 264325 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 27, nil, nil, nil, 45, 15, 369401 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 8, nil, nil, nil, 45, 5, 366087 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 54, 1, 27, nil, nil, nil, 45, 15, 369401 },
								},
							},
							["median"] = {
								["all"] = {
									{ 54, 1, 8, nil, nil, nil, 45, 5, 366087 },
								},
							},
						},
					},
				},
			},
		},
		["265"] = {
			["prefix"] = "CkQAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"wMMzoZzMz2MzYWGAAwMmlZZmZWGDAM22GYATwMsFYYbAAAYAAAYmZmZMjNmxMzMzMMDzMzAAMgB",
				"wMjZGNbmx2MzYWGAAwMzsMLmZ2GDAM2WGYATwMsFYYbAAAYGAAAzMjZMzsNGzYMzMzYYmZGAgBMA",
				"wMjZGNLmxyMzYWGAAwMzsMLzMzyYAgx2yADYCmhtADbDAAAzAAAYmZMzwsxwYmZmZYYmZmBAMDMA",
				"wMmZGNbMMzMzsMAAAzMLzyMzsMGAwCMwsY0YGQmFwyAAAwMAAwMDmZGzMMzwMjZmxgZmZAAmBG",
				"wMegZGNbmZ2MzMzyAAAmxsMLzMzyYAgx22ADYCmhtADbDAAADAAAzMjZMjNmxMzMzMMDzMzAAMgB",
				"wMegZmpZzMz2MzYWGAAwMzsMLmZ2GDAM2WGYATwMsFYYbAAAYGAAAzMjZYsNDzYMzMzYYmZGAgBMA",
				"YmhZGNbmZ2mZGzyAAAmZmlZZmZWGDAYBGYWMaMDIzCYZAAAYGAAYmBjZMmNmhZGzMjBzMzAAMDMA",
				"wMmZGNbM2mZmZWGAAwMmlZZmZWGDAYBGYWMaMDIzCYZAAAYAAAzMYMjxsxwMzYmZMDzMzAAMDMA",
				"wMmZGNbM2MzMzyAAAmZmlZZmZWGDAYBGYWMaMDIzCYZAAAwAAAzMYMjZmNwMzYmxMDzMzAAMDMA",
				"wMMzoZzMz2MzMzyAAAmxsMLzMzyYAgx22ADYCmhtADbDAAADAAAzMjZMjNmxMzMzMMDzMzAAMgB",
				"sZGPwMjmNzMbzMjZbAAAzYWmFzMbjBAGbLDMgJYG2CMsNAAAMAAAMzMzDMM2GDzMzMzMmhZmZAAGwA",
				"sZGmZ0sZmZbmZMbDAAYmZWmFzMbjBAGbLDMgJYG2CMsNAAAMDAAgZmxMmx2YMjxMzMjhZmZAAGwA",
				"wMmZGNbMzmZmZWGAAwMmlZZmZWGDAM22GYATwMsFYYbAAAYAAAYmZMjZsxwMzMzMMDzMzAAMDMA",
				"wMzMzoZhhZmZmlBAAYmZZWmZmlxAAWgBmFjGzAysAWGAAAmBAAmZAzMjxYGmZMzMGMzMzAAmBG",
				"wMegZmpZzMz2MzYWGAAwMzsMLmZ2GDAM2WGYATwMsFYYbAAAYGAAAzMjZYsNGzYMzMzYYmZGAgBMA",
				"wMmZGNbMMzMzsMAAAzMLzyMzsMGAwCMwsY0YGQmFwyAAAwMAAwMDmZGjZzMDzMmZGDmZmBAYGYA",
				"wMjZGNbmZ2mZGzyAAAmxsMLzMzyYAgx22ADYCmhtADbDAAADAAAzMjZMjNmxMzMzMMDzMzAAMgB",
				"wMjZGNLmx2MzYWGAAwMzsMLzMzyYAgx2yADYCmhtADbDAAAzAAAYmZMzwsxwYmZmZYYmZmBAMDMA",
				"gxDMzoZzMzmZmZWGAAwMmlZZmZWGDAM22GYATwMsFYYbAAAYAAAYmZmZMjNmxMzMzMMDzMzAAMgB",
				"wMMzoZzMz2MzYWGAAwMmlZZmZWGDAM22GYATwMsFYYbAAAYAAAYmZMjZmNGmZmZmhZYmZGAgZgB",
				"wMegZGNbmZ2mZGzyAAAmxsMLzMzyYAgx22ADYCmhtADbDAAADAAAzMjZMjNGmZmZmhZYmZGAgZgB",
				"wMMzoZzMz2MzYWGAAwMzsMLmZ2GDAM2WGYATwMsFYYbAAAYGAAAzMjZMzsNGzYMzMzYYmZGAgBMA",
				"wMmZGNbMzmZmZWGAAwMzsMLmZ2GDAM2WGYATwMsFYYbAAAYGAAAzMjZMjtxYGjZmZGDzMzAAMgB",
				"wMmZGNbMzmZmZWGAAgxsMLmZWGDAM2WGYATwMsFYYbAAAYAAAYmZMjZsNmxMzMzMjZYmZGAgBMA",
				"wMjZGNbmZ2mZGzyAAAmZmlZxMz2YAgx2yADYCmhtADbDAAAzAAAYmZMjZsNGzYMzMzYYmZGAgBMA",
				"wMegZGNbmx2MzYWGAAwMmlZZmZWGDAM22GYATwMsFYYbAAAYAAAYmZMjZmNGmZmZmhZYmZGAgZgB",
				"wMzDMzoZjxyMzMzyAAAMzsMLzMzyYAAbwAziRjZAZWALDAAAzAAAzMwMjxwMDzMmZGDmZmZAAzAD",
				"wMzMzoZhhZmZmlBAAYmZZ2mZmlxAAjllBGwEMDbBG2GAAAmBAAwMDzMjBzwMzMzMGMzMzAAmBG",
				"wMmZGNbMjZmZmtBAAYmZZWmZmlxAAjttBGwEMDbBG2GAAAmBAAwMzMzYGmZYMzMzMMMzMDAwAG",
				"wMmZGNbM2mZGzyAAAmZmlZxMzyYAALwAziRjZAZ2ALDAAAzAAAzMYMjZmtxwYmZmZYYmZGAgZgB",
				"wMzMzoZhhZmZmlBAAYmZZ2mZmlxAAjtlBGwEMDbBG2GAAAmBAAwMDzMjBzwMzMzMGMzMzAAmBG",
				"wMmZGNbMMzMzsMAAAzMLzyMzsMGAwCMwsY0YGQmFwyAAAwMAAwMDmZGmZzMDzMmZGDmZmBAYGYA",
				"wMMzoZzM2mZmZ2GAAwMmlZZmZWGDAM22GYATwMsFYYbAAAYAAAYmZMjZmNGmZmZmhZYmZGAgZgB",
				"wMmZGNbMjZmZmlBAAYmZZWmZmlxAAWgBmFjGzAysAWGAAAmBAAmZwMzYMMzwMjZmxgZmZAAmBG",
				"wMmZGNbMMzMzsMAAAzMLzyMzsMPwAAWgBmFjGzAysAWGAAAmBAAmZwMzYmBzwMjZmxgZmZAAmBG",
				"wMmZGNbMWmZmZWGAAgZmlZZmZWGDAYBGYWMaMDIzCYZAAAYGAAYmBzMjxwMDzMmZGDmZmBAYGYA",
				"wMmZGNbM2mZmZWGAAgZmlZZmZWGDAYBGYWMaMDIzCYZAAAYGAAYmBzMjxwMDzMmZGDmZmBAYGYA",
				"wMmZGNbM2mZGzyAAAmZmlZxMzyYAgx2yADYCmhtADbDAAAzAAAYmZmZMzYMmxYmZmxwMzMAADYA",
				"wMmZGNbmx2MzYWGAAgZmlZxMz2YAgx22ADYCmhtADbDAAAzAAAYmZMjZGzMmxYmZmxwMzMAADYA",
				"wMmZGNbM2mZGz2AAAmZmlZxMzyYAgx2yADYCmhlADbDAAAzAAAYmZmZMzYMmxYmZmxwMzMAADYA",
			},
			["heroTrees"] = {
				["57"] = {
					["name"] = "Soul Harvester",
					["slug"] = "soul-harvester",
				},
				["58"] = {
					["name"] = "Hellcaller",
					["slug"] = "hellcaller",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 57, 1, 28, nil, nil, nil, 1, 15, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 57, 0.9366, 192, nil, nil, nil, 24, 3, 21, 12, 70, 19, 5, 55, 16 },
							{ 58, 0.0634, 13, nil, nil, nil, 7, 3, 19 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 57, 1, 29, nil, nil, nil, 15, 17, 18, 1, 12, 17 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 57, 1, 15, nil, nil, nil, 1, 8, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 57, 0.9679, 181, nil, nil, nil, 23, 69, 18, 1, 52, 14, 18, 28, 14 },
							{ 58, 0.0321, 6, nil, nil, nil, 16, 6, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 57, 1, 22, nil, nil, nil, 2, 13, 17 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 57, 1, 20, nil, nil, nil, 5, 11, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 57, 0.9694, 222, nil, nil, nil, 25, 75, 19, 26, 20, 17, 5, 74, 15 },
							{ 58, 0.0306, 7, nil, nil, nil, 8, 3, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 57, 1, 22, nil, nil, nil, 5, 12, 19 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 57, 1, 28, nil, nil, nil, 5, 17, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 57, 0.9794, 238, 2, 82, 13, 10, 76, 19 },
							{ 58, 0.0206, 5, nil, nil, nil, 16, 5, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 57, 1, 23, nil, nil, nil, 10, 16, 21 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 57, 1, 19, nil, nil, nil, 1, 11, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 57, 0.9869, 226, nil, nil, nil, 21, 16, 21, 22, 87, 18, 18, 25, 16 },
							{ 58, 0.0131, 3, nil, nil, nil, 16, 3, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 57, 1, 30, nil, nil, nil, 2, 20, 18 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 57, 1, 13, nil, nil, nil, 1, 10, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 57, 1, 181, nil, nil, nil, 17, 75, 21, 18, 20, 17, 15, 66, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 57, 1, 39, nil, nil, nil, 19, 12, 20, 2, 20, 18 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 57, 1, 21, nil, nil, nil, 1, 12, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 57, 0.97, 226, nil, nil, nil, 15, 90, 17, 20, 15, 16 },
							{ 58, 0.03, 7, nil, nil, nil, 8, 3, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 57, 1, 26, nil, nil, nil, 2, 13, 18 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 57, 1, 21, nil, nil, nil, 1, 8, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 57, 0.9569, 244, nil, nil, nil, 11, 3, 21, 12, 82, 17, 13, 15, 17 },
							{ 58, 0.0431, 11, nil, nil, nil, 14, 3, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 57, 1, 32, nil, nil, nil, 15, 18, 18 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 57, 0.9688, 217, 1, 92, 9, 2, 54, 9, 3, 47, 9 },
							{ 58, 0.0313, 7, nil, nil, nil, 4, 7, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 57, 0.9637, 2204, 2, 677, 15, 5, 596, 15, 6, 13, 21 },
							{ 58, 0.0363, 83, nil, nil, nil, 7, 6, 17, 8, 13, 15, 9, 19, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 57, 0.9897, 383, nil, nil, nil, 10, 122, 22 },
							{ 58, 0.0103, 4, nil, nil, nil, 8, 4, 15 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 57, 0.8584, 97, 38, 65, 285025, 39, 17, 274220, 40, 15, 273729 },
									{ 58, 0.1416, 16, nil, nil, nil, 16, 13, 271291 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 57, 0.85, 17, nil, nil, nil, 38, 8, 248070 },
									{ 58, 0.15, 3, nil, nil, nil, 16, 3, 254365 },
								},
							},
							["median"] = {
								["all"] = {
									{ 57, 1, 14, nil, nil, nil, 38, 11, 298820 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.6978, 284, nil, nil, nil, 16, 249, 229954, 14, 29, 244907 },
									{ 57, 0.3022, 123, nil, nil, nil, 38, 28, 253496, 1, 32, 243201, 28, 16, 265236 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.8358, 56, nil, nil, nil, 16, 47, 198494 },
									{ 57, 0.1642, 11, nil, nil, nil, 1, 4, 213827 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.5946, 44, nil, nil, nil, 16, 39, 265225 },
									{ 57, 0.4054, 30, nil, nil, nil, 38, 10, 266928 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 3, nil, nil, nil, 14, 3, 166088 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 57, 0.8584, 97, 38, 65, 285025, 39, 17, 274220, 40, 15, 273729 },
									{ 58, 0.1416, 16, nil, nil, nil, 16, 13, 271291 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 57, 0.85, 17, nil, nil, nil, 38, 8, 248070 },
									{ 58, 0.15, 3, nil, nil, nil, 16, 3, 254365 },
								},
							},
							["median"] = {
								["all"] = {
									{ 57, 1, 14, nil, nil, nil, 38, 11, 298820 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.6978, 284, nil, nil, nil, 16, 249, 229954, 14, 29, 244907 },
									{ 57, 0.3022, 123, nil, nil, nil, 38, 28, 253496, 1, 32, 243201, 28, 16, 265236 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.8358, 56, nil, nil, nil, 16, 47, 198494 },
									{ 57, 0.1642, 11, nil, nil, nil, 1, 4, 213827 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.5946, 44, nil, nil, nil, 16, 39, 265225 },
									{ 57, 0.4054, 30, nil, nil, nil, 38, 10, 266928 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 3, nil, nil, nil, 14, 3, 166088 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 246, 16, 240, 269373 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 47, nil, nil, nil, 16, 47, 260655 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 36, nil, nil, nil, 16, 36, 278619 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.9065, 843, 16, 744, 229535, 14, 69, 225914, 35, 19, 224714 },
									{ 57, 0.0935, 87, nil, nil, nil, 28, 34, 248914, 1, 16, 267583 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.9651, 166, 16, 141, 204941, 14, 19, 196490 },
									{ 57, 0.0349, 6, nil, nil, nil, 28, 6, 222953 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.9483, 110, 16, 97, 265077, 14, 13, 262792 },
									{ 57, 0.0517, 6, nil, nil, nil, 28, 6, 266491 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.62, 31, nil, nil, nil, 16, 21, 168591 },
									{ 57, 0.38, 19, nil, nil, nil, 28, 11, 287325 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 5, nil, nil, nil, 16, 5, 121236 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.5556, 5, nil, nil, nil, 14, 5, 279839 },
									{ 57, 0.4444, 4, nil, nil, nil, 28, 4, 273053 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 30, nil, nil, nil, 36, 18, 314349 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8392, 334, 16, 269, 287008, 14, 49, 289948 },
									{ 57, 0.1608, 64, nil, nil, nil, 28, 22, 289276, 2, 12, 268657, 1, 17, 309953 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.8243, 61, nil, nil, nil, 16, 42, 260028, 14, 19, 260159 },
									{ 57, 0.1757, 13, nil, nil, nil, 28, 6, 269486 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.9524, 60, nil, nil, nil, 16, 48, 342582 },
									{ 57, 0.0476, 3, nil, nil, nil, 1, 3, 350045 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7561, 31, nil, nil, nil, 16, 17, 232810 },
									{ 57, 0.2439, 10, nil, nil, nil, 28, 10, 423306 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 5, nil, nil, nil, 16, 5, 197972 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 1334, 16, 1331, 426990 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 233, 16, 233, 404468 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 247, 16, 247, 453554 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.9101, 1316, 16, 1189, 311922, 14, 107, 324698 },
									{ 57, 0.0899, 130, nil, nil, nil, 28, 45, 329238, 1, 32, 351069, 2, 22, 345911 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.963, 260, 16, 229, 285214, 14, 31, 294224 },
									{ 57, 0.037, 10, nil, nil, nil, 28, 10, 313069 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.92, 184, 16, 164, 353714, 14, 20, 360251 },
									{ 57, 0.08, 16, nil, nil, nil, 28, 8, 366687 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8235, 28, nil, nil, nil, 16, 19, 300487 },
									{ 57, 0.1765, 6, nil, nil, nil, 28, 6, 321087 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 3, nil, nil, nil, 14, 3, 298566 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 89, nil, nil, nil, 16, 85, 248294 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 13, nil, nil, nil, 16, 13, 231553 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 8, nil, nil, nil, 16, 8, 285087 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8336, 576, 16, 466, 232155, 14, 82, 239019, 30, 12, 263422 },
									{ 57, 0.1664, 115, nil, nil, nil, 28, 45, 259440, 2, 15, 240911, 1, 23, 290034 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.928, 116, 16, 90, 208394, 14, 26, 211485 },
									{ 57, 0.072, 9, nil, nil, nil, 28, 6, 218542 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.75, 81, 16, 69, 285221, 14, 12, 284832 },
									{ 57, 0.25, 27, nil, nil, nil, 28, 12, 287558 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7143, 40, nil, nil, nil, 16, 23, 295128, 14, 14, 294840 },
									{ 57, 0.2857, 16, nil, nil, nil, 28, 12, 264094 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.6154, 8, nil, nil, nil, 14, 4, 204335 },
									{ 57, 0.3846, 5, nil, nil, nil, 28, 5, 246531 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.5714, 4, nil, nil, nil, 14, 4, 331368 },
									{ 57, 0.4286, 3, nil, nil, nil, 28, 3, 342360 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8491, 45, nil, nil, nil, 16, 45, 255396 },
									{ 57, 0.1509, 8, nil, nil, nil, 33, 5, 251850 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 9, nil, nil, nil, 34, 9, 249779 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 10, nil, nil, nil, 16, 10, 270371 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7989, 556, 16, 454, 210065, 14, 73, 217692, 30, 16, 233536 },
									{ 57, 0.2011, 140, nil, nil, nil, 28, 48, 226711, 2, 15, 202848, 1, 23, 224428 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.8871, 110, 16, 89, 187155, 14, 21, 198622 },
									{ 57, 0.1129, 14, nil, nil, nil, 2, 6, 193987 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.8992, 107, 16, 89, 240387, 14, 14, 243038 },
									{ 57, 0.1008, 12, nil, nil, nil, 28, 5, 241958 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7115, 37, nil, nil, nil, 16, 21, 203606 },
									{ 57, 0.2885, 15, nil, nil, nil, 28, 12, 193697 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.7857, 11, nil, nil, nil, 30, 4, 182053 },
									{ 57, 0.2143, 3, nil, nil, nil, 28, 3, 183195 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.6923, 9, nil, nil, nil, 16, 9, 236143 },
									{ 57, 0.3077, 4, nil, nil, nil, 28, 4, 238658 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 348, 16, 342, 244855 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 61, nil, nil, nil, 16, 61, 216797 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 51, nil, nil, nil, 16, 51, 261736 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8406, 907, 16, 771, 215041, 14, 101, 225245, 30, 19, 245670 },
									{ 57, 0.1594, 172, 28, 57, 246350, 2, 29, 233337, 1, 31, 228064 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.9249, 197, 16, 174, 198757, 14, 23, 199401 },
									{ 57, 0.0751, 16, nil, nil, nil, 28, 8, 206003 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.8229, 158, 16, 128, 249442, 14, 21, 261048 },
									{ 57, 0.1771, 34, nil, nil, nil, 28, 13, 252007 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.5968, 37, nil, nil, nil, 16, 19, 172968, 14, 14, 224884 },
									{ 57, 0.4032, 25, nil, nil, nil, 28, 12, 235592 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 6, nil, nil, nil, 16, 6, 155502 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.6842, 13, nil, nil, nil, 16, 9, 243931 },
									{ 57, 0.3158, 6, nil, nil, nil, 28, 6, 250153 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.6129, 19, nil, nil, nil, 16, 19, 546657 },
									{ 57, 0.3871, 12, nil, nil, nil, 29, 7, 586935 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 4, nil, nil, nil, 16, 4, 518101 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 3, nil, nil, nil, 37, 3, 589192 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7993, 641, 16, 515, 440818, 14, 105, 442785 },
									{ 57, 0.2007, 161, 28, 52, 458009, 1, 32, 445600, 2, 21, 434581 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.8676, 118, 16, 87, 423204, 14, 31, 429649 },
									{ 57, 0.1324, 18, nil, nil, nil, 28, 7, 431420 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.8548, 106, 16, 86, 474049, 14, 17, 477076 },
									{ 57, 0.1452, 18, nil, nil, nil, 28, 7, 494406 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8462, 22, nil, nil, nil, 16, 14, 370636 },
									{ 57, 0.1538, 4, nil, nil, nil, 28, 4, 409351 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 3, nil, nil, nil, 16, 3, 212783 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 5, nil, nil, nil, 16, 5, 374452 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 111, nil, nil, nil, 16, 111, 240824 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 13, nil, nil, nil, 16, 13, 208475 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 9, nil, nil, nil, 32, 9, 259075 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8469, 636, 16, 539, 203849, 14, 69, 198525, 30, 25, 205624 },
									{ 57, 0.1531, 115, nil, nil, nil, 28, 43, 228064, 2, 16, 182376, 1, 20, 188040 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.881, 111, 16, 84, 161898, 14, 21, 168248 },
									{ 57, 0.119, 15, nil, nil, nil, 1, 6, 179426 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.9143, 128, 16, 109, 226749, 14, 12, 234395 },
									{ 57, 0.0857, 12, nil, nil, nil, 28, 9, 243474 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.6875, 44, nil, nil, nil, 16, 24, 184203 },
									{ 57, 0.3125, 20, nil, nil, nil, 28, 9, 233984 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 3, nil, nil, nil, 16, 3, 104992 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.7692, 10, nil, nil, nil, 16, 4, 232447 },
									{ 57, 0.2308, 3, nil, nil, nil, 28, 3, 227882 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.9916, 2474, 16, 2434, 285083, 14, 13, 294602 },
									{ 57, 0.0084, 21, nil, nil, nil, 29, 10, 387275 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 494, 16, 494, 258266 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 455, 16, 455, 284289 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8459, 6216, 16, 5289, 212799, 14, 659, 215736, 30, 100, 227391 },
									{ 57, 0.1541, 1132, 28, 346, 227295, 1, 194, 201156, 2, 156, 209777 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.8939, 1365, 16, 1140, 195414, 14, 191, 185943, 30, 13, 190187 },
									{ 57, 0.1061, 162, nil, nil, nil, 28, 51, 206735, 2, 35, 182376, 1, 30, 186052 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.8494, 1145, 16, 985, 242775, 14, 118, 254165, 30, 24, 251991 },
									{ 57, 0.1506, 203, nil, nil, nil, 28, 60, 252841, 1, 42, 250956, 2, 25, 264562 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.6404, 285, 16, 167, 171950, 14, 84, 207631, 30, 31, 179759 },
									{ 57, 0.3596, 160, nil, nil, nil, 28, 76, 200666, 1, 28, 214097, 31, 18, 237998 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.8226, 51, nil, nil, nil, 16, 32, 136470 },
									{ 57, 0.1774, 11, nil, nil, nil, 28, 11, 193158 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.7143, 65, nil, nil, nil, 16, 34, 236511, 14, 21, 243984 },
									{ 57, 0.2857, 26, nil, nil, nil, 28, 22, 237656 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 40, nil, nil, nil, 16, 40, 260442 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 10, nil, nil, nil, 16, 10, 259908 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 4, nil, nil, nil, 16, 4, 292116 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.9104, 1189, 16, 1064, 237658, 14, 79, 251754, 27, 22, 257044 },
									{ 57, 0.0896, 117, nil, nil, nil, 28, 43, 262352, 1, 23, 264876, 2, 12, 266495 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.9761, 204, 16, 180, 216267, 14, 18, 208409 },
									{ 57, 0.0239, 5, nil, nil, nil, 28, 5, 228489 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.9216, 188, nil, nil, nil, 16, 171, 266187, 14, 14, 266354 },
									{ 57, 0.0784, 16, nil, nil, nil, 28, 6, 268269 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.6667, 10, nil, nil, nil, 16, 6, 214937 },
									{ 57, 0.3333, 5, nil, nil, nil, 28, 5, 227690 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 40, nil, nil, nil, 16, 40, 260442 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 10, nil, nil, nil, 16, 10, 259908 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 4, nil, nil, nil, 16, 4, 292116 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.9104, 1189, 16, 1064, 237658, 14, 79, 251754, 27, 22, 257044 },
									{ 57, 0.0896, 117, nil, nil, nil, 28, 43, 262352, 1, 23, 264876, 2, 12, 266495 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.9761, 204, 16, 180, 216267, 14, 18, 208409 },
									{ 57, 0.0239, 5, nil, nil, nil, 28, 5, 228489 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.9216, 188, nil, nil, nil, 16, 171, 266187, 14, 14, 266354 },
									{ 57, 0.0784, 16, nil, nil, nil, 28, 6, 268269 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.6667, 10, nil, nil, nil, 16, 6, 214937 },
									{ 57, 0.3333, 5, nil, nil, nil, 28, 5, 227690 },
								},
							},
						},
					},
				},
			},
		},
		["266"] = {
			["prefix"] = "CoQAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"wMMzoZzMz2MzMzyAAAAAAAAGzYYBGYb0CNsYMzYZWmZmxMAwMjZmxMDwYGzYDAAMmZmxwwyMGwA",
				"YmhZGNbmx2MzYWGAAAAAAAwYGDLwAbj2ohFjZGLz2MzMmBAmZMmZmZAmZGmZDAAMmZmxwwyMGwA",
				"wMjZGNLmxmZGzyAAAAAAAAGzYYBGYb0CNsYMzYZ2mZmxMAwMjZmZmZAGzMmZDAAMmZmZGw2MGwA",
				"wMegZGNbmZ2mZGzyAAAAAAAAGzYYBGYb0CNsYMzYZWmZmxMAwMjZmxMDwYGzYDAAMmZmxwwyMGwA",
				"wMMzoZzMz2MzMz2AAAAAAAAGzYYBGYb0CNsYMzYZ2mZmxMAwMjZmxMDwYGzYDAAMmZmxwwyMGwA",
				"YmhZGNbmx2MzYWGAAAAAAAwYGDLwAbj2ohFjZGLz2MzMmBAmZMzMmZAmZGmZDAAMmZmxwwyMGwA",
				"wMjZGNLmxiZGzyAAAAAAAMWWGYADYG2CZsZMzYZMjZmZAgZmZMGgZmxMjZ2AAAjZmZmxgtZGgB",
				"wMMzoZzMz2MzMzyAAAAAAAAGzYYBGYb0CNsYMzYZ2mZmxMAwMjZmxMDwYGzYDAAMmZmxwwyMGwA",
				"wMegZGNbmZ2mZGzyAAAAAAAAGzYYBGYb0CNsYMzYZ2mZmxMAwMjZmxMDwYGzYDAAMmZmxwwyMGwA",
				"wMMzoZzMz2MzMzyAAAAAAAAGzYYBGYb0GNsYMzYZ2mZmxMAwMjZmxMDwYGzYDAAMmZmxwwyMGwA",
				"wMMzoZzMz2MzMz2AAAAAAAAGzYYBGYb0CNsYMzYZWmZmxMAwMjZmxMDwYGzYDAAMmZmxwwyMGwA",
				"wMmZGNbMz2MzYWGAAAAAAAwYGDLwAbjWohFjZGLz2MzMmBAmZMzMmZAGzYGbAAgxMzMGGWmxAGA",
				"wMmZGNbMz2MzY2GAAAAAAAwYGDLwAbjWohFjZGLz2MzMmBAmZMmZmZAGzYGbAAgxMzMGGWmxAGA",
				"wMmZGNbM2mZGzyAAAAAAAAGzYYBGYb0CNsYMzYZWmZmxMAwMjZmxMDwYGzMbAAgxMzMGGWmxAGA",
				"wMmZGNbMz2MzYWGAAAAAAAwYGDLwAbjWohFjZGLzyMzMmBAmZMzMmZAGzYGbAAgxMzMGGWmxAGA",
				"wMmZGNbMzmZmZ2GAAAAAAAwYGDLwAbjWohFjZGLzyMzMmBAmZMzMmZAGzYGbAAgxMzMGGWmxAGA",
				"wMegZGNbmZ2mZmZ2GAAAAAAAwYGDLwAbjWohFjZGLzyMzMmBAmZMzMmZAGzwYDAAMmZmxwwyMGwA",
				"wMegZGNbmZ2mZmZ2GAAAAAAAwYGDLwAbjWohFjZGLzyMzMmBAmZMzMmZAGzYGbAAgxMjxwwyMGwA",
				"wMMzoZzM2mZmZWGAAAAAAAwYGDLwAbjWohFjZGLz2MzMmBAmZMzMmZAGzYmZDAAMmZmxwwyMGwA",
				"wMMzoZzMz2MzMz2AAAAAAAAGzYYBGYb0CNsYMzYZWmZmxMAwMjZmxMDwYGzYBAAMmZmxwwyMGwA",
				"wMmZGNbMz2MzY2GAAAAAAAwYGDLwAbjWohFjZGLz2MzMmBAmZMzMmZAGzYGbAAgxMzMGGWmxAGA",
				"wMegZGNbmx2MzYWGAAAAAAAwYGDLwAbj2ohFjZGLz2MzMmBAmZMzMmZAGzYmZDAAMmZmxwwyMGwA",
				"wMzMzoZjxmZGzyAAAAAAAAGzYYBGYb0GNsYYmZZ2mZmxMAwMMmZmZAGzYMbAAgZmZmZGzwyMGwA",
				"wMmZGNbmZ2mZGzyAAAAAAAAGzYYBGYb0CNsYMzYZ2mZmxMAwMjZmxMDwYGzAAAYMzMjhhlZMgB",
				"wMMzoZzM2mZmZWGAAAAAAAwYGDLwAbjWohFjZGLzyMzMmBAmZMzMmZAGzYmZDAAMmZmxwwyMGwA",
				"wMmZGNbMMzMzsMAAAAAAAgxMGWgB2GtQDLGzMWmlZmZMDAMzYmZMzAMzMmZAAAGzMzYYYZGDYA",
				"wMmZGNbMMzMzsMAAAAAAAgxMGWgB2GtQDLGzMWmtZmZMDAMzYMzMzAMzMMzCAAYMzMjhhlZMgB",
				"wMzMzoZjxyMzMzyAAAAAAAAGzYYBGYb0CNsYMzYZWmZmxMAwMjZmxMDgZGjBAAYMzMjhhlZMgB",
				"YmZMzoZjhZmxsMAAAAAAAgxMGWgB2GtQDLGjxysMzMjZAgZGzMzMzAMzMmZAAAGzMzMDDLzYAD",
				"wMzMzoZjhZmxsMAAAAAAAjtlBGwAmhtQGbmhZ2mlZmZMDAYMzMzAMzMmxMDAAwMzMzMjZYZAYA",
				"wMmZGNbMMzMzsMAAAAAAAgxMGWgB2GtQDLGzMWmtZmZMDAMzYMzMzAMzMmZAAAGzMzYYYZGDYA",
				"wMmZGNbMMzMzsMAAAAAAAgxMGWgB2GtQDLGzMWmlZmZMDAMzYMzMzAMzMmZAAAGzMzYYYZGDYA",
				"wMmZGNbMMzMzsMAAAAAAAgxMGWgB2GtQDLGzMWmtZmZMDAMzYmZMzAMzMmZAAAGzMzYYYZGDYA",
				"wMmZGNbMMzMzsMAAAAAAAgxMGWgB2GtRDLGzMWmlZmZMDAMzYmZMzAMzMmZAAAGzMzYYYZGDYA",
				"wMzMzoZjhZmxsMAAAAAAAjtlBGwAmhtQGbmhZWmlZmZMDAYMzMzAMzMmxMDAAwMzMzMjZYZAYA",
				"YmhZGNbmx2MzYWGAAAAAAgxyyADYAzwSIjNDGLz2MzMmBAmxMzMDwMzMzwMbAAgZmZmxMD2mBwA",
				"wMmZmpZhhZmxsNAAAAAAAgxMGWgB2GtRDLGzMWmlZmZMDAMzYmZMzAMzMmZAAAGzMzYYYZGDYA",
				"wMmZGNbMjZmZmlBAAAAAAAMmxwCMw2oFaYxYmxysMzMjZAgZGzMjZGgZmxMAAAGzMzYYYZGDYA",
				"wMmZGNbjZMzMmlBAAAAAAAMmxwCMw2oFaYxYmxysNzMjZAgZGjZmZGgZmxMAAAGzMzYYYZGDYA",
				"wMmZGNLMjZmZmtBAAAAAAAMmxwCMw2oFaYxYmxysNzMjZAgZGzMjZGgZmxYAAAGzMzYYYZGDYA",
				"wMmZGNbMWmZmZ2GAAAAAAAwYGDLwAbjWohFjZGLzyMzMmBAmZMzMmZAMzYmBAAYMzMjhhlZMgB",
				"YmxMzoZhxyMzYWGAAAAAAAwYGDLwAbj2ohFjZGLzyMzMmBAmZMzMmZAmZGjBAAYMzMjhhlZMgB",
				"wMzMzMNbMMzMmlBAAAAAAAMmxwCMw2oNaYxYmxysMzMjZAgZGzMjZGAzMMDAAwYmZmZYYZGDYA",
				"wMmZGNbMMzMmlBAAAAAAAMmxwCMw2oFaYxYmxysNzMjZAgZGzMjZGgZmxMzGAAYMzMjhhlZMgB",
				"wMmZGNbM2mZGz2AAAAAAAAGzYYBGYb0CNsYMzYZWmZmxMAwMjZmxMDwMzYmBAAYMzMjhhlZMgB",
				"wMmZGNbMMzMzsNAAAAAAAgxMGWgB2GtQDLGzMWmlZmZMDAMzYMzMzAMzMmZAAAGzMzYYYZGDYA",
			},
			["heroTrees"] = {
				["57"] = {
					["name"] = "Soul Harvester",
					["slug"] = "soul-harvester",
				},
				["59"] = {
					["name"] = "Diabolist",
					["slug"] = "diabolist",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 109, nil, nil, nil, 1, 42, 9, 2, 24, 9, 3, 16, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 1, 1881, 15, 935, 18, 8, 531, 16, 2, 165, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 556, 1, 341, 20, 8, 154, 18, 2, 17, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 59, 1, 97, nil, nil, nil, 25, 82, 22, 9, 15, 20 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 91, nil, nil, nil, 23, 7, 9, 1, 31, 8, 2, 25, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 1, 1842, 4, 856, 19, 9, 572, 19, 2, 168, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 533, 1, 302, 19, 24, 176, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 59, 1, 90, nil, nil, nil, 4, 58, 22, 9, 32, 21 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 108, nil, nil, nil, 11, 43, 9, 2, 36, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 1, 1852, 15, 915, 18, 9, 553, 18, 2, 167, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 572, 1, 322, 19, 8, 197, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 59, 1, 65, nil, nil, nil, 11, 53, 24, 9, 12, 22 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 106, nil, nil, nil, 2, 37, 9, 11, 36, 9, 8, 12, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 1, 2180, 4, 1007, 19, 12, 708, 17, 2, 194, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 682, 1, 361, 19, 8, 252, 18, 13, 12, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 59, 1, 104, nil, nil, nil, 14, 72, 22, 8, 32, 21 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 101, nil, nil, nil, 17, 33, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 1, 1778, 15, 867, 19, 12, 543, 18, 2, 165, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 582, 1, 333, 19, 21, 198, 21, 22, 15, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 59, 1, 73, nil, nil, nil, 8, 18, 23, 17, 55, 22 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 90, nil, nil, nil, 1, 35, 9, 2, 25, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 1, 1762, 15, 837, 18, 12, 535, 18, 2, 161, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 601, 8, 216, 19, 16, 332, 21, 2, 22, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 59, 1, 109, nil, nil, nil, 4, 76, 22, 8, 33, 21 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 90, nil, nil, nil, 2, 23, 9, 17, 23, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 1, 1757, 1, 837, 17, 12, 535, 17, 2, 168, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 550, nil, nil, nil, 18, 310, 22, 19, 191, 20, 2, 17, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 59, 1, 85, nil, nil, nil, 20, 61, 24, 12, 24, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 90, nil, nil, nil, 2, 25, 9, 1, 36, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 1, 2109, 4, 982, 18, 9, 702, 17, 2, 177, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 626, 1, 344, 20, 8, 231, 18, 10, 19, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 59, 1, 82, nil, nil, nil, 1, 64, 22, 8, 18, 21 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 1085, 1, 386, 9, 2, 237, 9, 3, 83, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 0.9988, 17340, 4, 8130, 18, 5, 5419, 18, 6, 414, 16 },
							{ 57, 0.0012, 20, nil, nil, nil, 7, 11, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 5833, 1, 3162, 20, 8, 2048, 19, 2, 163, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 59, 1, 1040, 1, 770, 21, 8, 261, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 155, 26, 133, 284590, 31, 19, 291324 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 21, nil, nil, nil, 26, 21, 275219 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 22, nil, nil, nil, 26, 18, 304142 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9919, 2072, 26, 1533, 218854, 2, 102, 252446, 29, 93, 244010 },
									{ 57, 0.0081, 17, nil, nil, nil, 30, 13, 260507 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 300, 26, 245, 189333, 2, 15, 193134, 29, 13, 188964 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.991, 331, 26, 257, 219472, 2, 16, 268910, 29, 16, 215659 },
									{ 57, 0.009, 3, nil, nil, nil, 30, 3, 296672 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 12, nil, nil, nil, 29, 8, 240534 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 155, 26, 133, 284590, 31, 19, 291324 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 21, nil, nil, nil, 26, 21, 275219 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 22, nil, nil, nil, 26, 18, 304142 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9919, 2072, 26, 1533, 218854, 2, 102, 252446, 29, 93, 244010 },
									{ 57, 0.0081, 17, nil, nil, nil, 30, 13, 260507 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 300, 26, 245, 189333, 2, 15, 193134, 29, 13, 188964 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.991, 331, 26, 257, 219472, 2, 16, 268910, 29, 16, 215659 },
									{ 57, 0.009, 3, nil, nil, nil, 30, 3, 296672 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 12, nil, nil, nil, 29, 8, 240534 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 276, 26, 245, 277335, 37, 16, 326516 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 19, nil, nil, nil, 26, 19, 256590 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 31, nil, nil, nil, 26, 28, 280105 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9904, 2897, 26, 2224, 224839, 29, 182, 236011, 2, 82, 246923 },
									{ 57, 0.0096, 28, nil, nil, nil, 30, 25, 240366 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 0.9881, 414, 26, 313, 196516, 29, 33, 209458, 12, 16, 216972 },
									{ 57, 0.0119, 5, nil, nil, nil, 30, 5, 218773 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.9889, 444, 26, 357, 261579, 29, 32, 265067, 2, 18, 261601 },
									{ 57, 0.0111, 5, nil, nil, nil, 30, 5, 258659 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9512, 156, 26, 84, 217338, 29, 31, 266384, 2, 14, 311186 },
									{ 57, 0.0488, 8, nil, nil, nil, 30, 8, 258623 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 10, nil, nil, nil, 26, 10, 136269 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.88, 22, nil, nil, nil, 26, 12, 249550 },
									{ 57, 0.12, 3, nil, nil, nil, 30, 3, 228215 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 225, nil, nil, nil, 41, 202, 309673, 42, 15, 317890 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 19, nil, nil, nil, 41, 14, 267186 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 5, nil, nil, nil, 41, 5, 334526 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9928, 2769, 26, 2191, 275887, 29, 122, 308862, 2, 98, 316502 },
									{ 57, 0.0072, 20, nil, nil, nil, 30, 16, 338904 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 450, 26, 383, 242236, 29, 13, 264725, 37, 13, 231444 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.9884, 427, 26, 352, 337749, 2, 21, 340108, 29, 22, 346327 },
									{ 57, 0.0116, 5, nil, nil, nil, 30, 5, 350097 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9701, 130, nil, nil, nil, 26, 69, 297403, 29, 25, 385266, 2, 18, 316888 },
									{ 57, 0.0299, 4, nil, nil, nil, 30, 4, 294653 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 8, nil, nil, nil, 38, 8, 222571 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 13, nil, nil, nil, 26, 10, 297403 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 337, 26, 261, 420507, 27, 33, 586692, 43, 39, 410372 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 35, nil, nil, nil, 26, 26, 408070 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 30, nil, nil, nil, 26, 22, 455237 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9927, 5552, 26, 4333, 316834, 29, 223, 328687, 2, 176, 339380 },
									{ 57, 0.0073, 41, nil, nil, nil, 30, 30, 338826 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 0.9955, 888, 26, 746, 279193, 29, 30, 287777, 2, 22, 288727 },
									{ 57, 0.0045, 4, nil, nil, nil, 30, 4, 306731 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.9944, 887, 26, 689, 359099, 2, 42, 359249, 29, 47, 353943 },
									{ 57, 0.0056, 5, nil, nil, nil, 30, 5, 366817 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 111, nil, nil, nil, 26, 55, 292929, 2, 19, 293198, 29, 15, 264416 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 11, nil, nil, nil, 29, 5, 246095 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 15, nil, nil, nil, 26, 10, 310083 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 249, 26, 229, 282661, 37, 16, 283623 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 15, nil, nil, nil, 26, 15, 250064 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 39, nil, nil, nil, 26, 35, 286268 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9865, 3135, 26, 2232, 228881, 29, 240, 245619, 2, 151, 263333 },
									{ 57, 0.0135, 43, nil, nil, nil, 30, 35, 245695 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 0.9886, 519, 26, 427, 205043, 29, 33, 212338, 2, 14, 211117 },
									{ 57, 0.0114, 6, nil, nil, nil, 30, 6, 213172 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.9817, 483, 26, 357, 276167, 29, 43, 284775, 2, 29, 284569 },
									{ 57, 0.0183, 9, nil, nil, nil, 30, 9, 300853 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9621, 203, 26, 103, 302443, 29, 45, 287594, 2, 24, 301176 },
									{ 57, 0.0379, 8, nil, nil, nil, 30, 8, 308066 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 26, nil, nil, nil, 26, 9, 216911 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 27, nil, nil, nil, 26, 9, 326911 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 524, 38, 447, 262717, 39, 39, 253951, 40, 20, 281600 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 63, nil, nil, nil, 38, 55, 240046 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 38, nil, nil, nil, 26, 30, 279348 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.99, 3845, 26, 2804, 204449, 29, 228, 223122, 2, 167, 222958 },
									{ 57, 0.01, 39, nil, nil, nil, 30, 31, 241505 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 0.9942, 690, 26, 557, 180609, 2, 24, 191917, 29, 29, 191070 },
									{ 57, 0.0058, 4, nil, nil, nil, 30, 4, 171839 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.9903, 613, 26, 458, 241078, 2, 37, 245576, 29, 41, 246608 },
									{ 57, 0.0097, 6, nil, nil, nil, 30, 6, 249245 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9778, 176, 26, 81, 202684, 29, 39, 201175, 2, 18, 220791 },
									{ 57, 0.0222, 4, nil, nil, nil, 30, 4, 225164 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 27, nil, nil, nil, 26, 13, 175608 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 26, nil, nil, nil, 26, 13, 222478 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 1223, 26, 1007, 240690, 27, 84, 278676, 34, 55, 263677 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 153, nil, nil, nil, 26, 141, 218203 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 173, nil, nil, nil, 26, 138, 261248, 27, 24, 276687 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9893, 4999, 26, 3614, 215491, 29, 303, 224689, 2, 227, 237936 },
									{ 57, 0.0107, 54, nil, nil, nil, 30, 44, 245914 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 0.995, 988, 26, 797, 201597, 29, 51, 207496, 2, 25, 204476 },
									{ 57, 0.005, 5, nil, nil, nil, 30, 5, 206231 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.9885, 861, 26, 652, 245215, 29, 57, 241430, 2, 43, 251432 },
									{ 57, 0.0115, 10, nil, nil, nil, 30, 10, 262743 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9721, 209, 26, 103, 214367, 2, 38, 233210, 29, 41, 246742 },
									{ 57, 0.0279, 6, nil, nil, nil, 30, 6, 254387 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 28, nil, nil, nil, 26, 22, 160389 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.9434, 50, nil, nil, nil, 26, 19, 232459, 2, 12, 233210 },
									{ 57, 0.0566, 3, nil, nil, nil, 30, 3, 243953 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 1267, 31, 807, 574925, 26, 190, 580798, 44, 104, 568842 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 187, nil, nil, nil, 31, 143, 541435, 44, 13, 550134, 45, 15, 540399 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 186, 31, 141, 587633, 26, 14, 585011, 46, 14, 584046 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9928, 6230, 26, 4555, 438190, 29, 256, 448055, 2, 204, 448261 },
									{ 57, 0.0072, 45, nil, nil, nil, 30, 35, 478161 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 1131, 26, 859, 422967, 29, 41, 432688, 31, 66, 428282 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.9928, 1097, 26, 829, 469175, 29, 52, 470700, 2, 39, 474280 },
									{ 57, 0.0072, 8, nil, nil, nil, 30, 8, 479368 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 122, nil, nil, nil, 26, 62, 355139, 2, 17, 362783, 29, 17, 379435 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 3, nil, nil, nil, 26, 3, 205042 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 16, nil, nil, nil, 2, 7, 373062 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 514, 26, 458, 248599, 34, 33, 247707, 31, 19, 243654 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 52, nil, nil, nil, 26, 52, 209542 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 55, nil, nil, nil, 26, 52, 258451 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9914, 3794, 26, 2724, 189546, 29, 207, 208135, 2, 181, 205420 },
									{ 57, 0.0086, 33, nil, nil, nil, 30, 24, 219821 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 753, 26, 614, 155913, 2, 29, 176482, 29, 23, 178697 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 613, 26, 470, 223610, 29, 41, 222322, 2, 35, 227200 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9571, 156, nil, nil, nil, 26, 67, 188364, 29, 34, 232015, 2, 25, 222660 },
									{ 57, 0.0429, 7, nil, nil, nil, 30, 7, 203802 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 9, nil, nil, nil, 26, 9, 121650 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 25, nil, nil, nil, 2, 9, 219156 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 5642, 26, 3781, 243205, 31, 1061, 561869, 32, 202, 384508 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 810, 26, 547, 218836, 31, 165, 538969, 33, 32, 233695 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 894, 26, 591, 263192, 31, 193, 583285, 34, 45, 262045 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9911, 36279, 26, 26427, 205022, 29, 1793, 224749, 2, 1349, 222030 },
									{ 57, 0.0089, 325, 30, 240, 232577, 35, 30, 229405, 36, 24, 267105 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 0.9959, 7057, 26, 5567, 187629, 29, 265, 198520, 2, 172, 191051 },
									{ 57, 0.0041, 29, nil, nil, nil, 30, 29, 213535 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.9911, 6712, 26, 4971, 239680, 29, 345, 251185, 2, 283, 248582 },
									{ 57, 0.0089, 60, nil, nil, nil, 30, 50, 255173 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.958, 1438, 26, 715, 197693, 29, 253, 201782, 2, 173, 218732 },
									{ 57, 0.042, 63, nil, nil, nil, 30, 39, 220915 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 217, nil, nil, nil, 26, 141, 152079, 29, 27, 178669, 2, 13, 200713 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 0.9596, 261, 26, 109, 229900, 2, 44, 234631, 29, 52, 224928 },
									{ 57, 0.0404, 11, nil, nil, nil, 30, 11, 222636 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 108, nil, nil, nil, 26, 88, 282101, 27, 14, 376189 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 6, nil, nil, nil, 28, 6, 270975 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 4, nil, nil, nil, 27, 4, 372254 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9944, 4111, 26, 3070, 236989, 29, 200, 249018, 2, 163, 259431 },
									{ 57, 0.0056, 23, nil, nil, nil, 30, 17, 258173 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 642, 26, 532, 200891, 29, 28, 206541, 2, 19, 202229 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 616, 26, 465, 262311, 2, 33, 265729, 29, 32, 264152 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 38, nil, nil, nil, 29, 12, 237107 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 3, nil, nil, nil, 26, 3, 121235 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 8, nil, nil, nil, 2, 4, 228550 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 108, nil, nil, nil, 26, 88, 282101, 27, 14, 376189 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 6, nil, nil, nil, 28, 6, 270975 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 4, nil, nil, nil, 27, 4, 372254 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 59, 0.9944, 4111, 26, 3070, 236989, 29, 200, 249018, 2, 163, 259431 },
									{ 57, 0.0056, 23, nil, nil, nil, 30, 17, 258173 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 642, 26, 532, 200891, 29, 28, 206541, 2, 19, 202229 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 616, 26, 465, 262311, 2, 33, 265729, 29, 32, 264152 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 59, 1, 38, nil, nil, nil, 29, 12, 237107 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 59, 1, 3, nil, nil, nil, 26, 3, 121235 },
								},
							},
							["median"] = {
								["all"] = {
									{ 59, 1, 8, nil, nil, nil, 2, 4, 228550 },
								},
							},
						},
					},
				},
			},
		},
		["267"] = {
			["prefix"] = "CsQAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"wMMzoZzMz2MzYWmtZGzsYGLLjBAAzYMzMLgxMGWIDsNsQjFGAAYMDDbAYmBYMjZmNAAAzMzAAwYYA",
				"wMMzoZzMz2MzYWmNzMzsYmZZZMAAYGjZmZBMmxwCZgthFaswAAAjBDAwMDwMzYGbAAAmZmBAAzwA",
				"wMjZGNbmZ2mZGzysZmZmFzMLLzDMAAYGjZmZBMmxwCZgthFaswAAAjZYAAmZAGzYMbAAAmZmBAAGG",
				"wMjZGNLmxiZGzysNzMjFzYZZmBAAzgZmZxCMwsY0YGAzWsxAAAjZYAAwMDGzMmZDAAwMzMDAAzwA",
				"wMjZGNLmxmZGzysNzYmFzYZZMAAYGjZmZBMmxwCZgthFaswAAAjZYYDAzMAjZGzsBAAYmZmBAwYYA",
				"wMmZmpZbMMzMmtZbmZmZxMzyyYAAwMGzMzmFYgZxoxMAmtYjBAAGzwAAgZGwMmZ2AAAMzMDAAMM",
				"wMjZGNLmxmZGzysNzMjFzYZZmBAAzgZmZxCMwsY0YGAzWsxAAAjZYAAwMDGzMmZDAAwMzMDAAzwA",
				"wMjZGNLmxiZGzysNzMzsYGLLjBAAzYMzMbWgBmFjGzAY2iNGAAYMYYDAYmBjZGzsBAAYmZmBAwYYA",
				"wMMzoZzMz2MzY2mNzMzsYmZZZMAAYGjZmZBMmxwCZgthFaswAAAjBDbAYmBYmZMjNAAAzMzAAwYYA",
				"wMegZGNbmx2MzYWmNzMzsYmZZZMAAYmZMzMLgxMGWIDsNsQjFGAAYYYAAmZAGzYmZBAAwMzMAA4BGG",
				"wMmZGNbmx2MzYWmNzMzsYmZZZMAAYGjZmZBMmxwCZgthFaswAAAjZYAAmZAGzYmBAAgZmZAAwDMM",
				"wMmZGNbM2mZGzysZmZmFzMLLjBAAzYMzMLgxMGWIDsNsQjFGAAYMDDAwMDwYGzMbAAAmZmBAAPwwA",
				"wMmZGNbmx2MzYWmNzMzsYmZZZMAAYmZMzMLgxMGWIDsNsQjFGAAYYYAAmZAGzYmBAAgZmZAAwDMM",
				"wMegZGNbmZ2mZGz2sZmZmFzMLLjBAAzYMzMLgxMGWIDsNsQjFGAAYMYAAmZAGzYGbAAAmZmBAAzwA",
				"wMzDMzoZzM2mZGzysZmZmFzMLLjBAAzYMzMLgxMGWIDsNsQjFGAAYMYYDAzMAjZYGAAAmZmZAAMGG",
				"wMMzoZzMz2MzMz2sZmZmFzMLLjBAAzYMzMLgxMGWIDsNsQjFGAAYMDDAwMDwYGzYDAAwMzMAA4BGG",
				"wMegZGNbmx2MzYWmNzMzsYmZZZMAAYGjZmZDMmxwCZgthFaswAAAjZYAAmZAGzYmZDAAwMzMAA4BGG",
				"wMegZGNbmx2MzYWmNzMzsYmZZZMAAYGjZmZBMmxwCZgthFaswAAAjBDAwMDwYGzMbAAAmZmBAAzwA",
				"wMmZGNbM2mZmZ2mlZmZmFzMLLjBAAzYMzMLWgBmFjGzAY2iNGAAYMAbAAzMYMjxsAAAYmZGAAGDD",
				"wMMzoZzMz2MzYWmNzMzsYmZZZMAAYGjZmZBMmxwCZgthFaswAAAjBDAwMDwYGzMbAAAmZmBAAzwA",
				"wMegZGNbmx2MzYWmNzMzsYmZZZMAAYGjZmZBMmxwCZgthFaswAAAjZYAAmZAGzYmZDAAwMzMAA4BGG",
				"wMmZGNLMzmZmZWmFzMzsYMWMDAAmZGzMziNYgZxoxMAmtYjBAAGDM2AAmZwYGzYDAAwMzMAAMGG",
				"wMmZGNLMzmZmZWmlZmZmFjZbxDMAAYGjZmZxGMwsY0YGAzWsxAAAjBGbAAzMYMjZsBAAYmZGAAGDD",
				"wMmZGNbMMzMzsMLzMzMLGz2iZAAwMGzMziFYgZxoxMAmtYjBAAGDwGAwMDmZGjZDAAwMzMAAMGG",
				"wMmZGNbMMzMzsMLzMzMLGzyiZAAwMGzMziFYgZxoxMAmtYjBAAGDwGAwMDmZGjZDAAwMzMAAMGG",
				"wMmZGNbMMzMzsNLzMzMLGz2iHYAAwMGzMziFYgZxoxMAmtYjBAAGDM2AAmZwMzYMbAAAmZmBAgxwA",
				"wMmZmpZjhZmZmtZZmZmZxY2W8ADAAmZGzMziFYgZxoxMAmtYjBAAGDwGAwMDmZGjBAAgZmZAAYMM",
				"wMmZGNLmx2MzYWmNzMzsYmZZZMAAYGjZmZBMmxwCZgthFaswAAAjBDAwMDwYGzMAAAMzMDAAmhB",
				"wMzMzoZjhZmZmlZzMzMLGjFzAAgZmxMzsAGzYYhMw2wGNWYAAgxAjNAMzAYmxYAAAYmZmBAwYYA",
				"wMmZGNLMzmZmZWmlZmZmFjZbxMAAYGjZmZxGMwsY0YGAzWsxAAAjBYDAYmBjZMjNAAAzMzAAwYYA",
				"wMmZGNLMzmZmZWmFzMzsYMWMDAAmZGzMzCYMjhFyAbDL0YhBAAGDM2AwMDwYGzYDAAwMzMAAMGG",
				"gZmZmpZjx2MzY2mlZmZmFjZbxMAAYGjZmZxGMwsY0YGAzWsxAAAjBYDAYmBmZMGAAAmZmZAAMGG",
				"wMmZGNbjhZmZmlZZmZmZxY2W8ADAAmZGzMziFYgZxoxMAmtYjBAAGDwGAwMDmZGjBAAgZmZAAYMM",
				"wMmZGNbMMzMzsMLzMzMLGz2iHYAAwMzYmZWsADMLGNmBwsFbMAAwYA2AAmZwMzYMbAAAmZmBAgxwA",
				"wMzMzoZjhZmZmlZZMzMLGzyiHYAAwMzYmZWsADMLGNmBwsFbMAAwYA2AAmZwYGjBAAgZmZGAAmhB",
				"gZmZmpZjx2MzY2mlxMzsYMLLmBAAzYMzML2gBmFjGzAY2iNGAAYMAbAAzMwMjxAAAwMzMDAAzwA",
				"wMjZGNLmxiZGzysMzMzsYMLLegBAAzMjZmZxCMwsY0YGAzWsxAAAjBYDAYmBjZGzsBAAYmZmBAwYYA",
				"gZmZmpZjx2MzY2mlZmZmFzMbLMAAYGjZmZxGMwsY0YGAzWsxAAAjBDbAAzMwMjxAAAwMzMDAgxwA",
				"wMMzoZzMWmZmZ2mlZmZmNjZZxDMAAYmZMzMLWgBmFjGzAY2iNGAAYMAbAAzMYmZmxAAAwMzMAAMGG",
				"YmZmZGNbMMzMmlZZmZmZxY2WMDAAmxYmZWsBDMLGNmBwsFbMAAwYA2AAmZgZmZMAAAMzMDAAjhB",
			},
			["heroTrees"] = {
				["58"] = {
					["name"] = "Hellcaller",
					["slug"] = "hellcaller",
				},
				["59"] = {
					["name"] = "Diabolist",
					["slug"] = "diabolist",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 31, nil, nil, nil, 1, 22, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 0.9034, 159, nil, nil, nil, 10, 15, 19, 3, 18, 16, 20, 58, 15 },
							{ 58, 0.0966, 17, nil, nil, nil, 19, 4, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 12, nil, nil, nil, 3, 7, 18 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 21, nil, nil, nil, 5, 15, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 0.9418, 178, nil, nil, nil, 10, 35, 20, 3, 20, 16, 5, 59, 14 },
							{ 58, 0.0582, 11, nil, nil, nil, 6, 6, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 21, nil, nil, nil, 3, 8, 18 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 17, nil, nil, nil, 2, 8, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 0.9719, 173, nil, nil, nil, 10, 20, 17, 9, 12, 17, 21, 17, 16 },
							{ 58, 0.0281, 5, nil, nil, nil, 4, 5, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 10, nil, nil, nil, 10, 3, 20 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 25, nil, nil, nil, 5, 25, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 0.9672, 236, nil, nil, nil, 10, 31, 18, 14, 65, 16, 3, 22, 16 },
							{ 58, 0.0328, 8, nil, nil, nil, 7, 8, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 24, nil, nil, nil, 2, 3, 21 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 20, nil, nil, nil, 1, 12, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 0.9, 171, nil, nil, nil, 10, 19, 17, 14, 56, 15, 3, 19, 15 },
							{ 58, 0.1, 19, nil, nil, nil, 19, 3, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 7, nil, nil, nil, 3, 4, 17 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 21, nil, nil, nil, 1, 14, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 0.9595, 166, nil, nil, nil, 15, 13, 23, 16, 15, 20, 3, 26, 17 },
							{ 58, 0.0405, 7, nil, nil, nil, 7, 7, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 20, nil, nil, nil, 2, 6, 21 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 1, 26, nil, nil, nil, 5, 17, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 0.9116, 165, nil, nil, nil, 17, 24, 18, 18, 52, 15 },
							{ 58, 0.0884, 16, nil, nil, nil, 6, 9, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 9, nil, nil, nil, 2, 3, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 0.8462, 22, nil, nil, nil, 2, 9, 9 },
							{ 58, 0.1538, 4, nil, nil, nil, 4, 4, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 0.9561, 218, nil, nil, nil, 12, 24, 21, 9, 13, 16, 3, 32, 15 },
							{ 58, 0.0439, 10, nil, nil, nil, 7, 10, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 1, 27, nil, nil, nil, 13, 4, 20 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 59, 0.9129, 283, 1, 134, 8, 2, 88, 9, 3, 21, 9 },
							{ 58, 0.0871, 27, nil, nil, nil, 4, 17, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 59, 0.9103, 1827, 3, 170, 15, 5, 487, 13, 2, 556, 12 },
							{ 58, 0.0897, 180, nil, nil, nil, 6, 51, 16, 7, 66, 14, 8, 21, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 59, 0.986, 281, nil, nil, nil, 9, 30, 21, 10, 52, 20, 11, 25, 20 },
							{ 58, 0.014, 4, nil, nil, nil, 7, 4, 15 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 4, nil, nil, nil, 32, 4, 286002 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 3, nil, nil, nil, 32, 3, 296052 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7449, 146, 22, 53, 257358, 24, 23, 204194, 23, 18, 202551 },
									{ 59, 0.2551, 50, nil, nil, nil, 1, 25, 270598, 2, 13, 265009 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 11, nil, nil, nil, 22, 8, 181781 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.9, 27, nil, nil, nil, 22, 10, 273474 },
									{ 59, 0.1, 3, nil, nil, nil, 1, 3, 243267 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 4, nil, nil, nil, 32, 4, 286002 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 3, nil, nil, nil, 32, 3, 296052 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7449, 146, 22, 53, 257358, 24, 23, 204194, 23, 18, 202551 },
									{ 59, 0.2551, 50, nil, nil, nil, 1, 25, 270598, 2, 13, 265009 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 11, nil, nil, nil, 22, 8, 181781 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.9, 27, nil, nil, nil, 22, 10, 273474 },
									{ 59, 0.1, 3, nil, nil, nil, 1, 3, 243267 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8516, 264, 22, 122, 238208, 24, 33, 240456, 30, 26, 236230 },
									{ 59, 0.1484, 46, nil, nil, nil, 5, 17, 228191, 2, 13, 288015 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.8824, 30, nil, nil, nil, 22, 19, 213258 },
									{ 59, 0.1176, 4, nil, nil, nil, 5, 4, 211909 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.8654, 45, nil, nil, nil, 22, 21, 262714 },
									{ 59, 0.1346, 7, nil, nil, nil, 29, 4, 263428 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7167, 43, nil, nil, nil, 22, 27, 288812 },
									{ 59, 0.2833, 17, nil, nil, nil, 5, 12, 309475 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 3, nil, nil, nil, 22, 3, 248376 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 20, nil, nil, nil, 39, 7, 332088 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8542, 252, nil, nil, nil, 23, 45, 301647, 22, 34, 343082, 24, 30, 303796 },
									{ 59, 0.1458, 43, nil, nil, nil, 5, 27, 288113 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.7143, 15, nil, nil, nil, 23, 6, 249051 },
									{ 59, 0.2857, 6, nil, nil, nil, 5, 6, 262446 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 44, nil, nil, nil, 23, 9, 343846 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8049, 33, nil, nil, nil, 22, 17, 334512 },
									{ 59, 0.1951, 8, nil, nil, nil, 5, 8, 371883 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 4, nil, nil, nil, 25, 4, 181578 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 5, nil, nil, nil, 22, 5, 295661 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 4, nil, nil, nil, 32, 4, 432529 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8734, 407, 22, 86, 336214, 40, 124, 326383, 24, 80, 332731 },
									{ 59, 0.1266, 59, nil, nil, nil, 5, 25, 340453, 28, 20, 364522 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 22, nil, nil, nil, 22, 11, 307386 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 56, nil, nil, nil, 22, 19, 361001, 30, 12, 331232 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 39, nil, nil, nil, 22, 25, 290901 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 5, nil, nil, nil, 22, 5, 307674 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 309, 24, 126, 268922, 26, 39, 245576, 27, 65, 244711 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 44, nil, nil, nil, 24, 17, 226392, 33, 14, 209986 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 30, nil, nil, nil, 24, 20, 291580 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.9243, 965, 24, 329, 228031, 22, 86, 267083, 23, 85, 240837 },
									{ 59, 0.0757, 79, nil, nil, nil, 5, 34, 261649, 2, 21, 277350 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 133, 24, 53, 207423, 23, 15, 197012, 34, 28, 225134 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.9565, 154, 24, 58, 279877, 23, 20, 285864, 22, 19, 283485 },
									{ 59, 0.0435, 7, nil, nil, nil, 5, 4, 291066 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7857, 55, nil, nil, nil, 22, 22, 304735, 24, 18, 274865 },
									{ 59, 0.2143, 15, nil, nil, nil, 5, 12, 330957 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 15, nil, nil, nil, 24, 8, 235292 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.7, 7, nil, nil, nil, 22, 4, 324843 },
									{ 59, 0.3, 3, nil, nil, nil, 5, 3, 325659 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 3, nil, nil, nil, 38, 3, 266114 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7881, 331, 22, 115, 226121, 24, 60, 210079, 30, 53, 225508 },
									{ 59, 0.2119, 89, nil, nil, nil, 5, 45, 228673, 28, 22, 199020 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.8475, 50, nil, nil, nil, 22, 16, 200483 },
									{ 59, 0.1525, 9, nil, nil, nil, 5, 5, 194291 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.9048, 57, nil, nil, nil, 22, 20, 245738, 30, 16, 236997, 24, 13, 245027 },
									{ 59, 0.0952, 6, nil, nil, nil, 2, 3, 242063 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7273, 40, nil, nil, nil, 22, 20, 220156 },
									{ 59, 0.2727, 15, nil, nil, nil, 5, 12, 242278 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 6, nil, nil, nil, 24, 3, 164482 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 6, nil, nil, nil, 22, 6, 224318 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 9, nil, nil, nil, 32, 6, 256426 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7821, 438, 22, 156, 233114, 24, 86, 224057, 30, 64, 229495 },
									{ 59, 0.2179, 122, nil, nil, nil, 5, 52, 240027, 28, 26, 222601 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.8367, 41, nil, nil, nil, 22, 20, 208800 },
									{ 59, 0.1633, 8, nil, nil, nil, 5, 5, 216317 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.9, 81, nil, nil, nil, 22, 31, 255105, 24, 16, 245799 },
									{ 59, 0.1, 9, nil, nil, nil, 20, 3, 247705 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.717, 38, nil, nil, nil, 22, 20, 246199 },
									{ 59, 0.283, 15, nil, nil, nil, 5, 12, 266394 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.5, 3, nil, nil, nil, 22, 3, 258510 },
									{ 59, 0.5, 3, nil, nil, nil, 5, 3, 260699 },
								},
							},
						},
					},
					["3492"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8867, 501, 22, 79, 463184, 23, 55, 454845, 40, 169, 458086 },
									{ 59, 0.1133, 64, nil, nil, nil, 5, 27, 462201, 28, 16, 482237 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 21, nil, nil, nil, 24, 7, 415165 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.9604, 97, nil, nil, nil, 40, 49, 469067, 22, 19, 490698, 23, 13, 477970 },
									{ 59, 0.0396, 4, nil, nil, nil, 5, 4, 482158 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 28, nil, nil, nil, 22, 22, 392487 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 4, nil, nil, nil, 22, 4, 368354 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 157, nil, nil, nil, 25, 51, 231887, 35, 22, 251029, 36, 20, 248720 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 15, nil, nil, nil, 25, 9, 223839 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 25, nil, nil, nil, 35, 6, 260265 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8692, 545, 25, 150, 200338, 22, 58, 235222, 24, 56, 198643 },
									{ 59, 0.1308, 82, nil, nil, nil, 5, 45, 224032, 28, 20, 199669 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.9655, 84, nil, nil, nil, 25, 27, 177780, 37, 15, 171371 },
									{ 59, 0.0345, 3, nil, nil, nil, 5, 3, 174118 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.95, 76, nil, nil, nil, 25, 29, 227748, 22, 15, 222800 },
									{ 59, 0.05, 4, nil, nil, nil, 5, 4, 228279 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.6613, 41, nil, nil, nil, 22, 12, 204469 },
									{ 59, 0.3387, 21, nil, nil, nil, 5, 17, 241468 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 9, nil, nil, nil, 22, 3, 204144 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 58, 1, 574, 24, 151, 268833, 25, 54, 231887, 26, 42, 245841 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 67, nil, nil, nil, 24, 19, 228050, 27, 18, 223799 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 1, 66, nil, nil, nil, 24, 22, 286067 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8532, 4226, 22, 736, 231263, 24, 848, 223102, 23, 425, 238405 },
									{ 59, 0.1468, 727, nil, nil, nil, 5, 283, 231554, 3, 56, 254514, 28, 152, 215806 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 0.8971, 497, 24, 131, 200077, 22, 95, 202173, 23, 50, 193147 },
									{ 59, 0.1029, 57, nil, nil, nil, 5, 34, 190845, 28, 23, 191228 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.9019, 791, 22, 156, 251724, 24, 180, 257032, 23, 75, 263302 },
									{ 59, 0.0981, 86, nil, nil, nil, 5, 34, 238439, 20, 32, 235203, 29, 12, 246909 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.7426, 378, 22, 170, 235635, 24, 71, 203926, 30, 41, 200133 },
									{ 59, 0.2574, 131, nil, nil, nil, 5, 81, 241468, 31, 26, 210156, 29, 24, 218353 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 44, nil, nil, nil, 24, 16, 190960 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.8333, 80, nil, nil, nil, 22, 41, 236248, 24, 13, 236005 },
									{ 59, 0.1667, 16, nil, nil, nil, 5, 12, 239767 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8133, 270, 22, 71, 260123, 23, 53, 237878, 24, 56, 243011 },
									{ 59, 0.1867, 62, nil, nil, nil, 5, 29, 267598 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 40, nil, nil, nil, 24, 13, 224795 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.75, 33, nil, nil, nil, 23, 16, 263098 },
									{ 59, 0.25, 11, nil, nil, nil, 5, 11, 266267 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.75, 9, nil, nil, nil, 22, 6, 228640 },
									{ 59, 0.25, 3, nil, nil, nil, 5, 3, 205286 },
								},
							},
						},
					},
					["all"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.8133, 270, 22, 71, 260123, 23, 53, 237878, 24, 56, 243011 },
									{ 59, 0.1867, 62, nil, nil, nil, 5, 29, 267598 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 58, 1, 40, nil, nil, nil, 24, 13, 224795 },
								},
							},
							["median"] = {
								["all"] = {
									{ 58, 0.75, 33, nil, nil, nil, 23, 16, 263098 },
									{ 59, 0.25, 11, nil, nil, nil, 5, 11, 266267 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 58, 0.75, 9, nil, nil, nil, 22, 6, 228640 },
									{ 59, 0.25, 3, nil, nil, nil, 5, 3, 205286 },
								},
							},
						},
					},
				},
			},
		},
		["268"] = {
			["prefix"] = "CwQAAAAAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEzMwMM2gxMzMDz2YmxYZYZ7B22mNMLAAwysMtMbzsMAAQAMsBmZATjBAAMA",
				"gZbzYGGzyMPw2wMjBAAAAAAYZBEzMwMM2MDmZmZY2GzMmZZYZ7B22mthZBAAWmlplZbmlBAACghNwMDYaMAAgB",
				"wMLbGDzwyM2MmZMAAAAAAALLgYmBmhBzgZmZGzsNMjZWGW2stNbzYWAAgNEAAgZbWamZmNG2AYmhpxAGAwA",
				"gZbzYGGzyMzGzMjBAAAAAAYZBjYmBmhZ2MwMzMDzGzMmZZYZ7BW2mNMLAAwysMtMbzsMAAQAMsAmZATjBAAMA",
				"gZbzYGGzyMPw2wMjBAAAAAAYZBEzMwMM2MDmZmZY2GzMmZZYZ7B22mthZBAAWmlplZbmlBAACghFwMDYaMAAgB",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEzMwMM2MMmZmZY2YmxYZYZ7B22mNMLAAwGCAAwsNLNzMzGDbAMzw0YAAAD",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEmBmhxmZwMzMjZ2YmxYZYZ7B22mNMLAAwysMtMbzsMAAQAMsBmZATjBAAMA",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEzMwMM2MwMzMDz2YmxYZYZ7BW2mNMLAAwysMtMbzsMAAQAMsBmZATjBAAMA",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEmBmhxmhxMzMDzGzMmZZYZ7B22mNMLAAwysMtMbzsMAAQAMsBmZATjBAAMA",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEzMwMM2gxMzMDzmtZGjlhltHYbb2wsAAALzy0ysNzyAAABwwGYmBMNGAAwA",
				"wMLbGDzwyM2MmZMAAAAAAALLgYmBmhBzgZmZGzsNMjZWGW2stNbzYWAAgNEAAgZbWamZmNGWAYmhpxAGAwA",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEzMwMM2MMmZmZY2YmxYZYZ7BW2mNMLAAwysMtMbzsMAAQAMsBmZATjBAAMA",
				"wMbbGzYGWmxGmZMAAAAAAALLYEzMYmhZ2YwMzMDz2wMGLDLb22GzYWAAgNEAAgZbWamZmFzwGAzMMNGAAwA",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEzMwMM2gxMzMjZ2YmxYZYZ7B22mNMLAAwysMtMbzsMAAQAMsBmZATjBAAMA",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEzMwMM2YwMzMDzmtZGjlhltHYbb2wsAAALzy0ysNzyAAABwwGYmBMNGAAwA",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEzMwMM2AmZmZMzGzMmZZYZ7BW2mNMLAAwysMtMbzsMAAQAMsBmZATjBAAMA",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEzMwMM2YwMzMDzmtZGjlhltHYZb2wsAAALzy0ysNzyAAABwwGYmBMNGAAwA",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEzMwMM2gxMzMDz2YmxYZYZ7BW2mNMLAAwysMtMbzsMAAQAMsBmZATjBAAMA",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEzMwMM2MMmZmZY2YmxYZYZ7B22mNMLAAwysMtMbzsMAAQAMsBmZATjBAAMA",
				"gZbzYGGzyMzGzMjBAAAAAAYZBzEzMwMM2MMmZmZY2YmxYZYZ7BW2mNMLAAwGCAAwsNLNzMzGDbAMzw0YAAAD",
				"wMbbGz4BGzyM2YmZMAAAAAAALLYEzMwMM2YMmZmZY2GzMGLDLbPw22sNMAAgNEAAgZbWamZmFG2AYmhpxAAAG",
				"wMbbGzwYWmxGzMjBAAAAAAYZBjYmBmhxmhxMzMDz2wMmZZYZ7B22mtxMAAgNEAAgZbWamZmFG2AYmhpxAAAG",
				"gZbzYGPwYWM2mxMDAAAAAAALLYEmBmhxmZMmZmZMzywMmZZYZzy2sNMLAAwysMtMbzsMAAQAmhNwMDYaMAAgB",
				"wMbbGzYGzyM2YmZMAAAAAAALLYEzMwMM2YMmZmZY2GzMGLDLb22mthBAAshAAAMbzSzMzswwGAzMMNGAAwA",
				"gZbzYGzwyM2wMjBAAAAAAYZBjYmBmhxmhxMzMDz2wMmZZYZz22sNjZBAAWmlplZbmlBAACwMsBmZATjBAAMA",
				"gZbzYGzYWmxGzMjBAAAAAAYZBjYmBmhxmhxMzMDz2wMmZZYZz22sNMLAAwysMtMbzsMAAQAMsBmZATjBAAMA",
				"wMbbGzYGWmxGmZMAAAAAAALLYmYmBmhZ2MjxMzMDzGzMGLYZz22YGzCAAshAAAMbzSzMzsYG2AYmhpxAAAG",
				"wMbbGzYGWmxGmZAAAAAAAYZBjYmBmhxGDmZmZY2GzMmZZYZz22YmZWAAgNEAAgZbWamZmFG2AYmhpxAGAwA",
				"gZbzYGzwyM2YmZMAAAAAAALLYEzMwMM2YMmZmZY2GmxMLDLb22mthZBAA2QAAAmtZpZmZWMDLAMzw0YAAAD",
				"wMbbGzYGzyM2YmZMAAAAAAALLYEzMwMM2YwMzMjZ2GmxMLDLb22mthBAAshAAAMbzSzMzswwGAzMMNGAAwA",
				"wMbbGzYGWmxGmZMAAAAAAALLYEzMwMMzGDmZmZY2YmxMLDLb22GzYWAAgNEAAgZbWamZmNzwCAzMMNGAAwA",
				"wMbbGzYG2mxGmZMAAAAAAALLYmYmBmhxGwMzMjZWGmxMLDLb22GzYWAAgNEAAgZbWamZmFzwGAzMMNGAAwA",
				"gZbzYGPwYWM2mxMDAAAAAAALLYEmBmhxmZMmZmZMzywMmZZYZzy2sMMLAAwysMtMbzsMAAQAmhNwMDYaMAAgB",
				"wMbbGzYGWmxGmZMAAAAAAALLYEzMwMMzGDmZmZY2GmxMLDLb22GzYWAAgNEAAgZbWamZmFzwGAzMMNGAAwA",
				"wMbbGzYGWmxGmZMAAAAAAALLYEzMwMM2YwMzMDz2YmxMLDLb22GzYWAAgNEAAgZbWamZmFzwCAzMMNGAAwA",
				"wMbbGDGz2MPwGzMjBAAAAAAYZBjYmBmhxmBmZmZY2GzMmZZYZbW2mNMLAAwysNtMbzsMAAQAMsBmZATjBAAMA",
				"wMbbGzYGWmxGzMjBAAAAAAYZBjYmBmhxGDmZmZMz2wMmZZYZ7B22mthBAAshAAAMbzSzMzswwGAzMMNGAAwA",
				"gZbzYGGzyM2YmZMAAAAAAALLYEzMwMM2YwMzMjZ2GmxMLDLbz22sNMLAAwysMtMbzsMAAQAMsBmZATjBAAMA",
			},
			["heroTrees"] = {
				["65"] = {
					["name"] = "Shado-Pan",
					["slug"] = "shadopan",
				},
				["66"] = {
					["name"] = "Master of Harmony",
					["slug"] = "master-of-harmony",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 66, 0.7742, 24, nil, nil, nil, 15, 24, 8 },
							{ 65, 0.2258, 7, nil, nil, nil, 3, 7, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 66, 0.8636, 285, nil, nil, nil, 19, 249, 20, 18, 33, 15 },
							{ 65, 0.1364, 45, nil, nil, nil, 11, 30, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 66, 1, 76, nil, nil, nil, 10, 73, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 66, 1, 10, nil, nil, nil, 1, 10, 21 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 66, 0.7647, 13, nil, nil, nil, 1, 13, 9 },
							{ 65, 0.2353, 4, nil, nil, nil, 3, 4, 7 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 66, 0.8967, 269, 1, 244, 16, 18, 22, 16 },
							{ 65, 0.1033, 31, nil, nil, nil, 3, 19, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 66, 1, 56, nil, nil, nil, 10, 56, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 66, 1, 14, nil, nil, nil, 1, 14, 21 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 66, 0.8889, 24, nil, nil, nil, 10, 24, 9 },
							{ 65, 0.1111, 3, nil, nil, nil, 3, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 66, 0.8938, 286, 1, 264, 14, 18, 17, 15 },
							{ 65, 0.1063, 34, nil, nil, nil, 20, 4, 14, 3, 24, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 66, 1, 67, nil, nil, nil, 1, 63, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 66, 1, 9, nil, nil, nil, 1, 9, 21 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 66, 0.7407, 20, nil, nil, nil, 1, 16, 8 },
							{ 65, 0.2593, 7, nil, nil, nil, 3, 7, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 66, 0.8575, 307, 1, 272, 16, 12, 25, 17 },
							{ 65, 0.1425, 51, nil, nil, nil, 13, 3, 14, 3, 38, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 66, 1, 82, nil, nil, nil, 7, 82, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 66, 1, 19, nil, nil, nil, 14, 19, 22 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 66, 0.6316, 12, nil, nil, nil, 1, 12, 9 },
							{ 65, 0.3684, 7, nil, nil, nil, 3, 7, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 66, 0.915, 280, 1, 260, 15 },
							{ 65, 0.085, 26, nil, nil, nil, 3, 26, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 66, 1, 76, nil, nil, nil, 1, 76, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 66, 1, 11, nil, nil, nil, 1, 11, 21 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 66, 0.8261, 19, nil, nil, nil, 2, 3, 9, 15, 16, 8 },
							{ 65, 0.1739, 4, nil, nil, nil, 3, 4, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 66, 0.8765, 298, 1, 272, 15, 16, 18, 20 },
							{ 65, 0.1235, 42, nil, nil, nil, 11, 35, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 66, 1, 82, nil, nil, nil, 7, 82, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 66, 1, 7, nil, nil, nil, 1, 7, 23 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 66, 0.8636, 19, nil, nil, nil, 1, 19, 9 },
							{ 65, 0.1364, 3, nil, nil, nil, 3, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 66, 0.8782, 274, 1, 248, 14, 17, 18, 14 },
							{ 65, 0.1218, 38, nil, nil, nil, 3, 28, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 66, 1, 55, nil, nil, nil, 14, 55, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 66, 1, 14, nil, nil, nil, 1, 14, 23 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 66, 0.6667, 20, nil, nil, nil, 10, 17, 9 },
							{ 65, 0.3333, 10, nil, nil, nil, 3, 10, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 66, 0.8766, 270, 1, 248, 15, 8, 13, 14 },
							{ 65, 0.1234, 38, nil, nil, nil, 11, 27, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 66, 1, 68, nil, nil, nil, 1, 68, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 66, 1, 12, nil, nil, nil, 10, 12, 23 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 66, 0.7647, 221, nil, nil, nil, 1, 174, 9, 2, 20, 9 },
							{ 65, 0.2353, 68, nil, nil, nil, 3, 52, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 66, 0.8804, 2789, 1, 2435, 15, 4, 267, 18, 5, 65, 13 },
							{ 65, 0.1196, 379, 3, 236, 12, 6, 22, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 66, 1, 743, nil, nil, nil, 7, 722, 23, 8, 21, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 66, 1, 141, nil, nil, nil, 9, 141, 22 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 66, 0.5, 3, nil, nil, nil, 23, 3, 299589 },
									{ 65, 0.5, 3, nil, nil, nil, 27, 3, 321134 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.644, 123, nil, nil, nil, 13, 71, 212973, 22, 16, 241924 },
									{ 66, 0.356, 68, nil, nil, nil, 1, 50, 266523 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 1, 24, nil, nil, nil, 13, 20, 175528 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.5714, 8, nil, nil, nil, 13, 5, 223877 },
									{ 66, 0.4286, 6, nil, nil, nil, 1, 6, 280495 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 66, 0.5, 3, nil, nil, nil, 23, 3, 299589 },
									{ 65, 0.5, 3, nil, nil, nil, 27, 3, 321134 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.644, 123, nil, nil, nil, 13, 71, 212973, 22, 16, 241924 },
									{ 66, 0.356, 68, nil, nil, nil, 1, 50, 266523 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 1, 24, nil, nil, nil, 13, 20, 175528 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.5714, 8, nil, nil, nil, 13, 5, 223877 },
									{ 66, 0.4286, 6, nil, nil, nil, 1, 6, 280495 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 65, 1, 12, nil, nil, nil, 13, 6, 264786 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.7172, 208, 13, 147, 215041, 22, 16, 275097, 29, 12, 272685 },
									{ 66, 0.2828, 82, nil, nil, nil, 23, 29, 244256, 1, 48, 254244 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.8919, 33, nil, nil, nil, 13, 33, 194431 },
									{ 66, 0.1081, 4, nil, nil, nil, 23, 4, 194338 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.8043, 37, nil, nil, nil, 35, 32, 259625 },
									{ 66, 0.1957, 9, nil, nil, nil, 23, 6, 266853 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.5238, 11, nil, nil, nil, 13, 7, 285601 },
									{ 66, 0.4762, 10, nil, nil, nil, 23, 7, 185326 },
								},
							},
							["median"] = {
								["all"] = {
									{ 66, 0.5, 3, nil, nil, nil, 33, 3, 262918 },
									{ 65, 0.5, 3, nil, nil, nil, 13, 3, 261165 },
								},
							},
						},
					},
					["3421"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.721, 168, 13, 113, 274463, 22, 15, 294759 },
									{ 66, 0.279, 65, nil, nil, nil, 23, 20, 326274, 1, 36, 339665 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 1, 36, nil, nil, nil, 35, 36, 239376 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.5806, 18, nil, nil, nil, 13, 15, 337081 },
									{ 66, 0.4194, 13, nil, nil, nil, 1, 10, 340088 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 66, 0.5714, 12, nil, nil, nil, 23, 8, 258008 },
									{ 65, 0.4286, 9, nil, nil, nil, 13, 5, 313535 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 1, 3, nil, nil, nil, 13, 3, 310295 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.925, 74, nil, nil, nil, 21, 17, 587187, 24, 13, 586281, 13, 17, 415895 },
									{ 66, 0.075, 6, nil, nil, nil, 26, 3, 414055 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.6589, 284, 13, 171, 310371, 22, 16, 378805, 21, 15, 305400 },
									{ 66, 0.3411, 147, nil, nil, nil, 1, 87, 322443, 23, 29, 327777, 36, 12, 446779 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.6709, 53, nil, nil, nil, 13, 38, 279343 },
									{ 66, 0.3291, 26, nil, nil, nil, 1, 16, 305487 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.7143, 30, nil, nil, nil, 13, 27, 355588 },
									{ 66, 0.2857, 12, nil, nil, nil, 1, 7, 369331 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 66, 0.5882, 10, nil, nil, nil, 23, 7, 283478 },
									{ 65, 0.4118, 7, nil, nil, nil, 3, 4, 270473 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 65, 1, 23, nil, nil, nil, 13, 18, 261914 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 1, 3, nil, nil, nil, 27, 3, 250665 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 1, 3, nil, nil, nil, 13, 3, 271385 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.6979, 238, 13, 176, 226127, 22, 16, 282645, 29, 13, 260336 },
									{ 66, 0.3021, 103, nil, nil, nil, 23, 34, 235417, 1, 62, 263840 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.8085, 38, nil, nil, nil, 13, 35, 207284 },
									{ 66, 0.1915, 9, nil, nil, nil, 23, 9, 219370 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.7358, 39, nil, nil, nil, 13, 36, 280978 },
									{ 66, 0.2642, 14, nil, nil, nil, 1, 8, 293380 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 66, 0.5429, 19, nil, nil, nil, 23, 11, 293687 },
									{ 65, 0.4571, 16, nil, nil, nil, 13, 8, 236220 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.7, 7, nil, nil, nil, 3, 4, 212939 },
									{ 66, 0.3, 3, nil, nil, nil, 23, 3, 221717 },
								},
							},
							["median"] = {
								["all"] = {
									{ 66, 1, 3, nil, nil, nil, 23, 3, 316265 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 65, 1, 16, nil, nil, nil, 13, 11, 271950 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.6988, 239, 13, 169, 206280, 22, 16, 239845, 29, 13, 232588 },
									{ 66, 0.3012, 103, nil, nil, nil, 23, 31, 230190, 1, 61, 245266 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.9123, 52, nil, nil, nil, 35, 52, 188109 },
									{ 66, 0.0877, 5, nil, nil, nil, 23, 5, 206707 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.5, 22, nil, nil, nil, 13, 22, 229175 },
									{ 66, 0.5, 22, nil, nil, nil, 1, 18, 244925 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 66, 0.6, 21, nil, nil, nil, 23, 12, 225144 },
									{ 65, 0.4, 14, nil, nil, nil, 13, 8, 195139 },
								},
							},
							["median"] = {
								["all"] = {
									{ 66, 1, 5, nil, nil, nil, 23, 5, 234254 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.9346, 100, nil, nil, nil, 13, 33, 244677, 21, 18, 283469, 24, 13, 280116 },
									{ 66, 0.0654, 7, nil, nil, nil, 25, 4, 271140 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 1, 3, nil, nil, nil, 34, 3, 231696 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 1, 17, nil, nil, nil, 13, 4, 246652 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.6563, 294, 13, 197, 218542, 22, 16, 241336, 29, 13, 221667 },
									{ 66, 0.3438, 154, nil, nil, nil, 1, 103, 237281, 23, 35, 237099 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.8243, 61, nil, nil, nil, 35, 57, 195617 },
									{ 66, 0.1757, 13, nil, nil, nil, 23, 6, 205153 },
								},
							},
							["median"] = {
								["all"] = {
									{ 66, 0.5, 26, nil, nil, nil, 1, 16, 254757 },
									{ 65, 0.5, 26, nil, nil, nil, 13, 23, 207631 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.5161, 16, nil, nil, nil, 3, 9, 218978 },
									{ 66, 0.4839, 15, nil, nil, nil, 23, 8, 177586 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.8056, 58, nil, nil, nil, 21, 17, 590532, 24, 13, 589596, 37, 14, 576890 },
									{ 66, 0.1944, 14, nil, nil, nil, 38, 6, 572169 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.8421, 16, nil, nil, nil, 21, 9, 590532 },
									{ 66, 0.1579, 3, nil, nil, nil, 26, 3, 587536 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.6234, 293, 13, 178, 433721, 31, 26, 437572, 21, 16, 436055 },
									{ 66, 0.3766, 177, nil, nil, nil, 1, 110, 452874, 23, 27, 442740, 26, 16, 419603 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.6727, 74, nil, nil, nil, 35, 61, 409269 },
									{ 66, 0.3273, 36, nil, nil, nil, 10, 22, 435239 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.6226, 33, nil, nil, nil, 35, 29, 484526 },
									{ 66, 0.3774, 20, nil, nil, nil, 23, 7, 478882 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 66, 0.5882, 10, nil, nil, nil, 23, 7, 368341 },
									{ 65, 0.4118, 7, nil, nil, nil, 3, 4, 381474 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.8537, 35, nil, nil, nil, 13, 20, 253419 },
									{ 66, 0.1463, 6, nil, nil, nil, 25, 6, 249989 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 1, 3, nil, nil, nil, 28, 3, 280848 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.6936, 240, 13, 175, 197715, 22, 16, 187973, 29, 13, 190957 },
									{ 66, 0.3064, 106, nil, nil, nil, 23, 33, 206460, 1, 65, 213145 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.9194, 57, nil, nil, nil, 35, 57, 152820 },
									{ 66, 0.0806, 5, nil, nil, nil, 23, 5, 176417 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.5714, 20, nil, nil, nil, 13, 20, 224205 },
									{ 66, 0.4286, 15, nil, nil, nil, 1, 10, 241221 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 66, 0.5172, 15, nil, nil, nil, 23, 8, 194704 },
									{ 65, 0.4828, 14, nil, nil, nil, 13, 8, 205963 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.5714, 4, nil, nil, nil, 13, 4, 205963 },
									{ 66, 0.4286, 3, nil, nil, nil, 33, 3, 226391 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.8762, 354, nil, nil, nil, 13, 120, 247887, 21, 55, 283469, 24, 40, 280836 },
									{ 66, 0.1238, 50, nil, nil, nil, 25, 19, 248577, 26, 15, 228519 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.8529, 29, nil, nil, nil, 27, 23, 228166 },
									{ 66, 0.1471, 5, nil, nil, nil, 26, 5, 220680 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.8961, 69, nil, nil, nil, 28, 13, 280028, 21, 12, 277763, 13, 15, 253596 },
									{ 66, 0.1039, 8, nil, nil, nil, 25, 5, 272936 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.6578, 2147, 13, 1378, 207307, 22, 126, 187973, 29, 96, 190957 },
									{ 66, 0.3422, 1117, 23, 282, 219928, 1, 662, 228513, 26, 40, 209055 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.7622, 484, 13, 382, 200164, 30, 20, 190944, 31, 20, 200681 },
									{ 66, 0.2378, 151, nil, nil, nil, 23, 46, 185018, 1, 90, 219326, 26, 15, 211133 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.6533, 341, 13, 229, 243541, 22, 26, 241657, 32, 19, 257700 },
									{ 66, 0.3467, 181, nil, nil, nil, 1, 124, 246499, 23, 46, 249137 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 66, 0.5607, 120, nil, nil, nil, 23, 68, 222995, 33, 30, 193674, 1, 22, 254489 },
									{ 65, 0.4393, 94, nil, nil, nil, 13, 49, 192103, 3, 45, 191049 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.6071, 17, nil, nil, nil, 3, 11, 157006 },
									{ 66, 0.3929, 11, nil, nil, nil, 23, 11, 171278 },
								},
							},
							["median"] = {
								["all"] = {
									{ 66, 0.5667, 34, nil, nil, nil, 23, 16, 233842, 33, 14, 226391 },
									{ 65, 0.4333, 26, nil, nil, nil, 13, 15, 210910 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 65, 1, 5, nil, nil, nil, 21, 5, 384746 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.6408, 198, 13, 106, 232421, 22, 17, 263077, 21, 14, 240192 },
									{ 66, 0.3592, 111, nil, nil, nil, 1, 76, 247411, 23, 25, 245706 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.72, 36, nil, nil, nil, 13, 26, 194579 },
									{ 66, 0.28, 14, nil, nil, nil, 1, 10, 235135 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.6458, 31, nil, nil, nil, 13, 22, 255095 },
									{ 66, 0.3542, 17, nil, nil, nil, 1, 12, 267345 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.7857, 11, nil, nil, nil, 13, 11, 136923 },
									{ 66, 0.2143, 3, nil, nil, nil, 23, 3, 214264 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 1, 5, nil, nil, nil, 13, 5, 130450 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 65, 1, 5, nil, nil, nil, 21, 5, 384746 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.6408, 198, 13, 106, 232421, 22, 17, 263077, 21, 14, 240192 },
									{ 66, 0.3592, 111, nil, nil, nil, 1, 76, 247411, 23, 25, 245706 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.72, 36, nil, nil, nil, 13, 26, 194579 },
									{ 66, 0.28, 14, nil, nil, nil, 1, 10, 235135 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.6458, 31, nil, nil, nil, 13, 22, 255095 },
									{ 66, 0.3542, 17, nil, nil, nil, 1, 12, 267345 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.7857, 11, nil, nil, nil, 13, 11, 136923 },
									{ 66, 0.2143, 3, nil, nil, nil, 23, 3, 214264 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 1, 5, nil, nil, nil, 13, 5, 130450 },
								},
							},
						},
					},
				},
			},
		},
		["269"] = {
			["prefix"] = "C0QAAAAAAAAAAAAAAAAAAAAAAMzY",
			["builds"] = {
				"AMGbzMz2MAAAAAAAAAAAALDzEmxywAmxwMzMDz2wMMLzEAwiZ2mZGzMzMAA2AQzys0MzMLAYgZGAYhhYAD",
				"MYMYbmZ2mxAAAAAAAAAAAALDzEmhhBMjhZmZGmthZYWmJAgFzsNGGzMDAgNA0sMLNzMzCwwAzMAwyYIGwA",
				"AMGbzMz2MAAAAAAAAAAAALDz0MmhhxghhZmZGmNMDzyMBAsYmtxMmZmZAAsBgmlZpZmZWAGzAzMAgBiBM",
				"MgxYbmx2MAAAAAAAAAAAALDz0MmhhBMMMzMzwsxMDWmJAgFmtxMmZmZAAsYmlZbMBBAMjBwMAjtBiZmZzA",
				"MgxYZmZ2mBAAAAAAAAAAAYZYEmhhBMjhZmZGmNMDzyMBAswsxMmZmZAAsYmlZZMBBAMzMAmBYsMGiZmZzA",
				"MgxYZmx2MAAAAAAAAAAAALDzEmhhBMjhZmZGmthZYWmJAgFmtxMmZmZAAsYmlZZMBBAMjBwMAjlBiZmZzA",
				"MgxYbmx2MAAAAAAAAAAAALDz0MmhhBMMMzMzwsxMDWmJAgFmtxMmZmZAAsYmlZbMBBAMjBwMAjlBiZmZzA",
				"MgxYbmx2MAAAAAAAAAAAALDjmxMMMghhZmZGmNMDzyMBAsYmNmxMzMDAgFzsMbjJIAgZmBwMAjlBiZmZzA",
				"AjxYbmx2MAAAAAAAAAAAALDz0MmhhxghhZmZGmNMDWmJAgFzsNmxMzMDAgNA0sMLNzMzGwwAzMAM2GIGwA",
				"AjxYbmx2MDAAAAAAAAAAAYZYmwMMMgxMMzMzwshZYWmJAgFzsNmxwMDAgNA0sMLNzMzCwMzAzMAMWGIGwA",
				"MgxYZmx2MAAAAAAAAAAAALDz0MmhhBMMMzMzwshZYWmJAgFmtxMmZmZAAsYmlZbMBBAMjBwMAjlBiZmZzA",
				"MgxYbmx2MAAAAAAAAAAAALDz0MmhhxghhZmZGmNMDzyMBAsYmNmxMzMDAgFzsMbjJIAgZMAmBglBiZmZzA",
				"AMGbzMz2MAAAAAAAAAAAALDzEmhhBMjhZmZGmthZYWmJAgFzsNzMmZmZAAsBgmlZpZmZWAwAzMAwyYIGwA",
				"MgxYbmx2MAAAAAAAAAAAALDz0MmhhBMMMzMzwshZYWmJAgFzsxMmZmZAAsYmlZbMBBAMzMAmBglBiZmZzA",
				"MgxYZmx2MAAAAAAAAAAAALDz0MmhhBMMMzMzwsxMDzyDMBAswsNmxMzMDAgFzsMbjJIAgZMAmBYsMQMzMbG",
				"MgxYZmx2MAAAAAAAAAAAALDz0MmhhxghhZmZGmNMDzyDMBAswsNmxMzMDAgFzsMLjJIAgZmBwMADDEzMzmB",
				"MgxYZmZ2mBAAAAAAAAAAAYZYmmxMMMGMMMzMzwshZYWegJAgFmtxMGzMDAgFzsMbjJIAgZMAmBYsMQMzMbG",
				"AMGbzMz2MAAAAAAAAAAAALDzEmhhBMjhZmZGmthZYWmJAgFzsNzMmZmZAAsBgmlZpZmZWAwAzMAMWGIGwA",
				"MgxYbmx2MAAAAAAAAAAAALDjmxMMMgZmhZmZGmNMDzyDMBAsYmNmxMzMDAgFzsMbjJIAgZmBwMAsMQMzMbG",
				"MgxYZmZ2mBAAAAAAAAAAAYZYmmxMMMghhZmZGmNMDzyMBAswsNmxYmZAAsYmlZbMBBAMjBwMAjlBiZmZzA",
				"AMGbzMz2MAAAAAAAAAAAALDzEmhhBMjhZmZGmNMDzyMBAsYmtZmxMzMDAgNA0sMLNzMzCAzAzMAwyYIGwA",
				"MgxYZmZ2mBAAAAAAAAAAAYZYmwMMMgZMMzMzwsNMDzyMBAswsxMmZmZAAsYmlZZMBBAMjBwMAjlBiZmZzA",
				"MgxYZmx2MAAAAAAAAAAAALDz0MmhhBMMMzMzwshZYWmJAgFmtxMmZmZAAsYmlZZMBBAMjBwMAjlBiZmZzA",
				"AMGbzMz2MAAAAAAAAAAAALDzEmhhBMjhZmZGmNMDzyMBAsYmtxMmZmZAAsBgmlZpZmZWAGzAzMAwyYIGwA",
				"MgxYZmZ2mBAAAAAAAAAAAYZY0MmhhBMMMzMzwsNMDzyDMBAswsNmxYmZAAsYmlZZMBBAMjBwMAjlZQMzMLG",
				"MgxYZmZ2mBAAAAAAAAAAAYZY0MmhhBMMMzMzwsMMDzyDMBAswsNmxYmZAAsYmlZZMBBAMjBwMAjlZQMzMLG",
				"M2GGsMzMbzAAAAAAAAAAAAsMMaGzwwAmxMmZmZY2GmBLmAAWMz2MzYMzMAAWMzysMmgAAMGAzAMWmBxMzs5CA",
				"w2MmhlZGbzAAAAAAAAAAAAsMMaGzwwAmxwMzMDz2wMMLzEAwiZ2mZYmZmBAwGAaWmlmZmZBADMzAALDED4DA",
				"M2GmhlZGbzAAAAAAAAAAAAsMMCzwwAmZGmZmZY2GmhZZmAAWMz2MjZmZmBAwGAaWmlmZmZBADMzAwYZgYAXA",
				"w2wMsNzYbGAAAAAAAAAAAglhRzYGGGwMGmZmZY2YmhZZmAAWMz2MzYMzMAA2AQzys0MzMLAYgZGAYZgYAD",
				"M2GGsMzMbzAAAAAAAAAAAAsMMTzYGGGwwwMzMDzGmBLzEAwiZ2mZGjZmBAwiZWmtxEEAgZGAzAMWGImZmNXA",
				"M2GGsMzYbGAAAAAAAAAAAglhRzYGGGwwMmZmZY2GmBLzEAwiZ2GzYmZmBAwiZWmtxEEAgxAYGgxyAxMzs5DA",
				"MgxYZmZ2mBAAAAAAAAAAAYZYEmhhBMzMMzMzwsNMDzyMBAswsNmxYmZAAsYmlZZMBBAMjBwMAjlBiZmZxA",
				"MgxYZmZ2mxAAAAAAAAAAAALDjmxMMMgZMMzMzwsNMDWmJAgFmtxMmZmZAAsYmlZZMBBAYMAmBYsMQMzMb+A",
				"MgxYZmZ2mBAAAAAAAAAAAYZYmmxMMMghhZmZGmNMDWmJAgFzsNmxMzMDAgFzsMLjJIAAzMAmBYsMQMzML+A",
				"M2GGjlZmZbGAAAAAAAAAAAglhRzYGGGwMGmZmZY2GmhZZmAAWMz2YGzMzMAAWMzysNmgAAMGAzAwyAxMzs5BA",
				"M2GGsMzMbzAAAAAAAAAAAAsMMaGzwwALzYYmZmhZbYGmFTAALmZbmZMmZGAALmZZ2GTQAAGDgZAGLDEzMzmLA",
				"M2GmhlZmZbGAAAAAAAAAAAglhRzYGGGwMGmZmZY2GmhZZmAAWMz2MzYmZmBAwiZWmlxEEAAGAzAwyAxMzs5BA",
				"M2GGsMzMbzAAAAAAAAAAAAsMMaGzwwALzYYmZmhZbYGmFTAALmZbmZMmZGAALmZZWGTQAAGDgZAGLDEzMzmLA",
				"M2GGsMzMbzAAAAAAAAAAAAsMMaGzwwAmxwMzMDz2wMYZmAAWMz2YGzMzMAAWMzysMmgAAwAYGgxyAxMzs5DA",
				"M2GGsMzMbzAAAAAAAAAAAAsMMCzwwAmZGmZmZY2GmhZZmAAWMz2MzYMzMAAWMzysMmgAAMGAzAMWGImZmNXA",
				"M2GGsMzMbzAAAAAAAAAAAAsMMCzwwAmxwMzMDz2wMMLzEAwiZ2mZGjZmBAwiZWmlxEEAgxAYGgxyYImZmNXA",
				"M2GGsMzMbzAAAAAAAAAAAAsMMCzwwAGzMmZmZY2GmhZxEAwiZ2GzYmZmBAwiZWmlxEEAgxAYGgxyMMxMzs5CA",
				"MgxYZmZ2mxAAAAAAAAAAAALDjmxMMMYMMjZmZGmtBDziJAgFmtxMmZmZAAsYmlZbMBBAYMAmBYsMDiZmZzHA",
				"MgxYZmZ2mBAAAAAAAAAAAYZY0MmBMgZMMzMzwsNMDzyMBAsYmtxMmZmZAAsYmlZZMBBAYMAmBYsMQMzMb+A",
				"MgxYZmZ2mBAAAAAAAAAAAYZYmwMgBMzMjZmZGmthZYWMBAsYmtxMmZmZAAsYmlZbMBBAYMAmBYsMDiZmZzHA",
				"MgxYZmZ2mBAAAAAAAAAAAYZY0MmBMw2wwMzMDz2wMMLzEAwiZ2GzYmZmBAwiZWmlxEEAgxAYGgxyAxMzs5DA",
				"M2GGsMzMbzAAAAAAAAAAAAsMMaGzwwAmxMmZmZY2GmBLmAAWMz2YGzMzMAAWMzysMmgAAwAYGgxyMImZmNfA",
				"M2GGsMzMbzAAAAAAAAAAAAsMMaGzwwAGGmZmZY2GmhZZmAAWMz2MzYMzMAAWMzysMmgAAMGAzAMWGImZmNXA",
				"MgxYZmZ2mxAAAAAAAAAAAAbDjwMMMgZMjZmZGmthZYWmJAgFmtxMmZmZAAsYmlZZMBBAYMAmBYsMQMzMb+A",
				"MgxYZmZ2mBAAAAAAAAAAAYZY0MmhhBMMMzMzwsNMDzyMBAsYmtxMmZmZAAsYmlZZMBBAYMAmBYsMQMzMb+A",
				"M2GGsMzMbzAAAAAAAAAAAAsMMaGzwwAGmxMzMDz2wMMLmAAWMz2MzYMzMAAWMzysNmgAAMGAzAMWmBxMzs5CA",
				"MgxYZmZ2mBAAAAAAAAAAAYZY0MmhhBMMjZmZGmFmZYWMBAsYmtxMmZmZAAsYmlZZMBBAYMAmBYsMDiZmZxHA",
				"MgxYZmZ2mBAAAAAAAAAAAYZY0MmhhBMMMzMzwswMDziJAgFmtxMGzMDAgFzsMbjJIAgZMAmBYsMDTMzMLG",
				"MgxYZmx2MAAAAAAAAAAAALDjwMMMgxMjZmZGmthZYWmJAgFmtxMmZmZAAsYmlZZMBBAMjBwMAjlBiZmZxA",
			},
			["heroTrees"] = {
				["64"] = {
					["name"] = "Conduit of the Celestials",
					["slug"] = "conduit-of-the-celestials",
				},
				["65"] = {
					["name"] = "Shado-Pan",
					["slug"] = "shadopan",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 65, 0.5128, 20, nil, nil, nil, 1, 20, 9 },
							{ 64, 0.4872, 19, nil, nil, nil, 4, 8, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 65, 0.5365, 206, 21, 163, 14, 3, 23, 17 },
							{ 64, 0.4635, 178, 4, 97, 16, 22, 12, 18, 6, 27, 16 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 0.6933, 52, nil, nil, nil, 7, 37, 21 },
							{ 65, 0.3067, 23, nil, nil, nil, 1, 13, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 9, nil, nil, nil, 7, 9, 22 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 65, 0.5862, 34, nil, nil, nil, 1, 34, 8 },
							{ 64, 0.4138, 24, nil, nil, nil, 4, 9, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 0.5517, 192, 4, 96, 15, 15, 24, 20, 5, 15, 19 },
							{ 65, 0.4483, 156, 1, 127, 14, 24, 16, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 0.716, 58, nil, nil, nil, 15, 5, 23, 7, 33, 21 },
							{ 65, 0.284, 23, nil, nil, nil, 21, 19, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 18, nil, nil, nil, 15, 5, 23, 7, 13, 22 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 65, 0.75, 42, nil, nil, nil, 1, 34, 9 },
							{ 64, 0.25, 14, nil, nil, nil, 5, 5, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 0.5407, 226, 4, 110, 16, 14, 20, 24, 17, 13, 20 },
							{ 65, 0.4593, 192, 1, 153, 14, 3, 17, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 0.7561, 62, nil, nil, nil, 15, 3, 22, 7, 36, 20 },
							{ 65, 0.2439, 20, nil, nil, nil, 3, 7, 18, 21, 13, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 9, nil, nil, nil, 4, 9, 21 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 65, 0.6833, 41, nil, nil, nil, 1, 37, 8 },
							{ 64, 0.3167, 19, nil, nil, nil, 7, 19, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 0.5442, 277, 4, 131, 15, 19, 19, 23, 20, 26, 20 },
							{ 65, 0.4558, 232, 21, 193, 14, 3, 14, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 0.7456, 85, nil, nil, nil, 14, 5, 21, 7, 43, 20, 6, 15, 18 },
							{ 65, 0.2544, 29, nil, nil, nil, 18, 23, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 15, nil, nil, nil, 4, 15, 23 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 65, 0.7174, 33, nil, nil, nil, 21, 33, 9 },
							{ 64, 0.2826, 13, nil, nil, nil, 7, 10, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 0.5536, 222, 4, 110, 13, 23, 35, 20, 11, 25, 20 },
							{ 65, 0.4464, 179, 1, 146, 13, 3, 18, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 0.6, 36, nil, nil, nil, 4, 24, 20 },
							{ 65, 0.4, 24, nil, nil, nil, 1, 15, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 11, nil, nil, nil, 4, 11, 22 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 65, 0.7258, 45, nil, nil, nil, 1, 42, 8 },
							{ 64, 0.2742, 17, nil, nil, nil, 4, 10, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 0.5764, 249, 4, 123, 14, 19, 19, 23, 22, 24, 19 },
							{ 65, 0.4236, 183, 1, 154, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 0.7816, 68, nil, nil, nil, 14, 4, 24, 7, 46, 22 },
							{ 65, 0.2184, 19, nil, nil, nil, 21, 16, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 26, nil, nil, nil, 14, 3, 24, 4, 23, 23 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 65, 0.9143, 32, nil, nil, nil, 21, 26, 9 },
							{ 64, 0.0857, 3, nil, nil, nil, 4, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 0.5415, 222, 4, 114, 16, 14, 13, 24, 15, 25, 20 },
							{ 65, 0.4585, 188, 1, 163, 13, 3, 15, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 0.7465, 53, nil, nil, nil, 7, 36, 20 },
							{ 65, 0.2535, 18, nil, nil, nil, 3, 6, 18, 21, 12, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 8, nil, nil, nil, 7, 8, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 65, 0.6061, 40, nil, nil, nil, 1, 34, 8 },
							{ 64, 0.3939, 26, nil, nil, nil, 5, 5, 9, 4, 16, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 0.5255, 216, 4, 120, 15, 16, 30, 18 },
							{ 65, 0.4745, 195, 1, 159, 12, 3, 18, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 0.6081, 45, nil, nil, nil, 17, 3, 21, 7, 34, 20 },
							{ 65, 0.3919, 29, nil, nil, nil, 18, 21, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 10, nil, nil, nil, 7, 10, 21 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 65, 0.6653, 322, 1, 272, 9, 2, 13, 9, 3, 26, 8 },
							{ 64, 0.3347, 162, nil, nil, nil, 4, 87, 9, 5, 30, 9, 6, 30, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 0.5795, 2369, 7, 968, 17, 6, 288, 16, 8, 197, 24 },
							{ 65, 0.4205, 1719, 1, 1306, 14, 9, 29, 19, 10, 18, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 0.762, 749, 4, 317, 19, 11, 94, 23, 12, 60, 22 },
							{ 65, 0.238, 234, nil, nil, nil, 9, 16, 20, 13, 161, 19, 3, 52, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 173, nil, nil, nil, 14, 11, 24, 7, 118, 22, 15, 26, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.9589, 70, nil, nil, nil, 49, 41, 265581 },
									{ 65, 0.0411, 3, nil, nil, nil, 28, 3, 302549 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 11, nil, nil, nil, 49, 8, 265499 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 3, nil, nil, nil, 33, 3, 297801 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.648, 381, 49, 174, 208461, 4, 33, 224790, 33, 24, 197696 },
									{ 65, 0.352, 207, nil, nil, nil, 29, 45, 257359, 30, 39, 220906, 1, 59, 242668 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.8219, 60, nil, nil, nil, 27, 28, 195158 },
									{ 65, 0.1781, 13, nil, nil, nil, 30, 7, 178244 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.5604, 51, nil, nil, nil, 49, 28, 261991 },
									{ 65, 0.4396, 40, nil, nil, nil, 29, 14, 262134, 1, 12, 271174 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.9589, 70, nil, nil, nil, 49, 41, 265581 },
									{ 65, 0.0411, 3, nil, nil, nil, 28, 3, 302549 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 11, nil, nil, nil, 49, 8, 265499 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 3, nil, nil, nil, 33, 3, 297801 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.648, 381, 49, 174, 208461, 4, 33, 224790, 33, 24, 197696 },
									{ 65, 0.352, 207, nil, nil, nil, 29, 45, 257359, 30, 39, 220906, 1, 59, 242668 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.8219, 60, nil, nil, nil, 27, 28, 195158 },
									{ 65, 0.1781, 13, nil, nil, nil, 30, 7, 178244 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.5604, 51, nil, nil, nil, 49, 28, 261991 },
									{ 65, 0.4396, 40, nil, nil, nil, 29, 14, 262134, 1, 12, 271174 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.8603, 117, nil, nil, nil, 48, 22, 277342, 49, 68, 256176, 31, 22, 271952 },
									{ 65, 0.1397, 19, nil, nil, nil, 28, 15, 274009 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 15, nil, nil, nil, 49, 11, 248986 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 13, nil, nil, nil, 48, 7, 286045 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.6532, 582, 27, 314, 231646, 48, 28, 204076, 38, 22, 241304 },
									{ 65, 0.3468, 309, 28, 113, 227470, 29, 54, 228947, 30, 39, 229927 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.6861, 94, nil, nil, nil, 27, 60, 199671 },
									{ 65, 0.3139, 43, nil, nil, nil, 28, 24, 189417 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.625, 65, nil, nil, nil, 27, 39, 265477 },
									{ 65, 0.375, 39, nil, nil, nil, 28, 15, 263902, 29, 16, 226455 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.8088, 55, nil, nil, nil, 29, 16, 216199, 28, 14, 213457, 30, 12, 226357 },
									{ 64, 0.1912, 13, nil, nil, nil, 27, 10, 194459 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.9612, 99, nil, nil, nil, 50, 85, 311194 },
									{ 65, 0.0388, 4, nil, nil, nil, 30, 4, 350400 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 25, nil, nil, nil, 50, 25, 274234 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 12, nil, nil, nil, 50, 12, 332843 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.6917, 581, 50, 193, 277779, 27, 123, 303172, 51, 72, 246938 },
									{ 65, 0.3083, 259, 30, 62, 264745, 28, 50, 305333, 1, 56, 307163 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.7881, 93, nil, nil, nil, 50, 39, 238055, 27, 21, 251617, 51, 12, 233817 },
									{ 65, 0.2119, 25, nil, nil, nil, 30, 14, 238373 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.6327, 62, nil, nil, nil, 50, 24, 293672, 27, 12, 346724 },
									{ 65, 0.3673, 36, nil, nil, nil, 29, 12, 347574 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.9189, 34, nil, nil, nil, 29, 13, 287036 },
									{ 64, 0.0811, 3, nil, nil, nil, 4, 3, 243989 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 1, 7, nil, nil, nil, 29, 4, 319497 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.9629, 363, 27, 284, 420357, 52, 45, 437128 },
									{ 65, 0.0371, 14, nil, nil, nil, 29, 5, 434512 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 52, nil, nil, nil, 27, 48, 403175 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 59, nil, nil, nil, 27, 50, 455508 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.7114, 1289, 27, 721, 308438, 53, 101, 379160, 4, 72, 334192 },
									{ 65, 0.2886, 523, 28, 155, 318299, 30, 80, 319417, 29, 97, 325940 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.732, 224, 27, 157, 273315, 4, 12, 293061, 52, 13, 298161 },
									{ 65, 0.268, 82, nil, nil, nil, 28, 32, 276131, 30, 16, 295429, 29, 17, 306270 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.5792, 139, nil, nil, nil, 27, 102, 361761, 4, 15, 361142 },
									{ 65, 0.4208, 101, nil, nil, nil, 28, 36, 361785, 30, 18, 318953, 29, 18, 355082 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.8542, 41, nil, nil, nil, 28, 14, 292693, 29, 12, 284558 },
									{ 64, 0.1458, 7, nil, nil, nil, 27, 7, 325490 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 1, 6, nil, nil, nil, 29, 3, 309900 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.9315, 204, nil, nil, nil, 39, 123, 266944, 40, 17, 264264, 37, 37, 248916 },
									{ 65, 0.0685, 15, nil, nil, nil, 28, 11, 296142 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 36, nil, nil, nil, 41, 21, 231349 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 20, nil, nil, nil, 42, 17, 290166 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.6507, 745, 27, 382, 229163, 4, 52, 265044, 43, 27, 288235 },
									{ 65, 0.3493, 400, 28, 110, 228149, 30, 71, 247095, 29, 83, 236997 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.686, 118, nil, nil, nil, 27, 84, 213336 },
									{ 65, 0.314, 54, nil, nil, nil, 28, 24, 200979, 29, 15, 217991 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.5611, 101, nil, nil, nil, 39, 75, 276959 },
									{ 65, 0.4389, 79, nil, nil, nil, 28, 24, 289427, 29, 22, 278703, 30, 13, 283673 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.8929, 75, nil, nil, nil, 28, 22, 286034, 29, 20, 315502, 30, 16, 284584 },
									{ 64, 0.1071, 9, nil, nil, nil, 27, 6, 325627 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 1, 18, nil, nil, nil, 28, 6, 220409 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 1, 10, nil, nil, nil, 29, 7, 318824 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.915, 140, nil, nil, nil, 46, 24, 251415, 17, 16, 265948, 47, 56, 267212 },
									{ 65, 0.085, 13, nil, nil, nil, 28, 5, 291646 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 11, nil, nil, nil, 46, 8, 238464 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 18, nil, nil, nil, 17, 5, 273644 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.6493, 735, 27, 287, 206614, 4, 51, 212811, 17, 29, 202078 },
									{ 65, 0.3507, 397, 28, 97, 210742, 30, 77, 215563, 29, 77, 224490 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.7279, 107, nil, nil, nil, 27, 52, 187127 },
									{ 65, 0.2721, 40, nil, nil, nil, 28, 20, 181323 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.5658, 86, nil, nil, nil, 27, 43, 237959 },
									{ 65, 0.4342, 66, nil, nil, nil, 29, 25, 243239, 30, 14, 212226, 1, 12, 231856 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.8553, 65, nil, nil, nil, 29, 17, 200213, 30, 16, 191477, 28, 16, 198618 },
									{ 64, 0.1447, 11, nil, nil, nil, 27, 7, 202685 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 1, 13, nil, nil, nil, 29, 5, 162976 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 1, 11, nil, nil, nil, 1, 5, 239315 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.9506, 385, 27, 277, 235172, 36, 14, 243729, 37, 39, 246273 },
									{ 65, 0.0494, 20, nil, nil, nil, 28, 10, 275725 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 62, nil, nil, nil, 27, 62, 223357 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.9455, 52, nil, nil, nil, 27, 41, 262572 },
									{ 65, 0.0545, 3, nil, nil, nil, 28, 3, 272910 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.6411, 1011, 27, 563, 217992, 4, 66, 228423, 38, 28, 227045 },
									{ 65, 0.3589, 566, 28, 164, 214071, 29, 113, 229910, 30, 93, 229248 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.7252, 219, 27, 147, 204697, 37, 14, 170089 },
									{ 65, 0.2748, 83, nil, nil, nil, 28, 40, 203377, 30, 13, 178630, 29, 14, 211684 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.6033, 146, 27, 95, 245087 },
									{ 65, 0.3967, 96, nil, nil, nil, 28, 35, 251730, 29, 23, 249107, 1, 22, 257159 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.9176, 78, nil, nil, nil, 1, 28, 262169, 29, 19, 201276, 28, 18, 211974 },
									{ 64, 0.0824, 7, nil, nil, nil, 27, 7, 194046 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 1, 10, nil, nil, nil, 1, 10, 259848 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 380, 33, 273, 566692, 54, 38, 565140, 55, 41, 561983 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 66, nil, nil, nil, 33, 60, 538573 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 42, nil, nil, nil, 33, 34, 586940 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.6956, 1266, 27, 384, 437595, 35, 313, 438782, 33, 147, 437662 },
									{ 65, 0.3044, 554, 28, 139, 438597, 30, 89, 439135, 29, 99, 457724 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.7563, 239, 27, 71, 412720, 35, 88, 414203, 33, 43, 401909 },
									{ 65, 0.2437, 77, nil, nil, nil, 28, 30, 422214, 30, 21, 402958, 1, 12, 428385 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.5983, 137, nil, nil, nil, 27, 54, 476098, 35, 31, 463776, 33, 19, 494203 },
									{ 65, 0.4017, 92, nil, nil, nil, 28, 24, 477617, 29, 22, 473579, 1, 26, 473674 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.8542, 41, nil, nil, nil, 28, 15, 366053, 29, 14, 374836 },
									{ 64, 0.1458, 7, nil, nil, nil, 27, 4, 376665 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 1, 8, nil, nil, nil, 28, 4, 366053 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.9241, 207, 34, 107, 232250, 44, 51, 254930, 45, 19, 257463 },
									{ 65, 0.0759, 17, nil, nil, nil, 30, 6, 253772 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 27, nil, nil, nil, 34, 21, 216843 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 26, nil, nil, nil, 34, 12, 227164 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.6778, 789, 34, 152, 176262, 27, 198, 199092, 44, 61, 177024 },
									{ 65, 0.3222, 375, 30, 87, 181252, 29, 66, 220633, 1, 92, 205597 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.7751, 162, nil, nil, nil, 34, 43, 154251, 27, 32, 175046, 44, 19, 169573 },
									{ 65, 0.2249, 47, nil, nil, nil, 30, 22, 149464 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.5756, 99, nil, nil, nil, 34, 20, 205087, 27, 40, 222131 },
									{ 65, 0.4244, 73, nil, nil, nil, 30, 18, 222788, 29, 14, 225174, 28, 14, 232540 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.8533, 64, nil, nil, nil, 29, 17, 175472, 30, 13, 206426, 1, 16, 228203 },
									{ 64, 0.1467, 11, nil, nil, nil, 27, 5, 174070 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 1, 12, nil, nil, nil, 29, 5, 219524 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.9407, 2220, 27, 881, 256125, 33, 322, 560719, 34, 243, 234117 },
									{ 65, 0.0593, 140, nil, nil, nil, 28, 58, 276798, 29, 31, 230686, 30, 18, 274498 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.9814, 422, 27, 198, 232024, 33, 68, 536562, 34, 68, 217822 },
									{ 65, 0.0186, 8, nil, nil, nil, 29, 8, 221131 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.9832, 352, 27, 159, 274303, 33, 45, 584918, 34, 40, 227695 },
									{ 65, 0.0168, 6, nil, nil, nil, 28, 6, 275725 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.6929, 8131, 27, 3149, 220883, 4, 456, 221650, 33, 351, 295315 },
									{ 65, 0.3071, 3603, 28, 924, 216243, 30, 606, 210195, 29, 650, 225163 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.7509, 1670, 27, 705, 200215, 33, 83, 219524, 35, 123, 315005 },
									{ 65, 0.2491, 554, 28, 205, 201377, 30, 110, 175133, 29, 88, 205898 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.6372, 1242, 27, 557, 245639, 4, 89, 239476, 33, 56, 285044 },
									{ 65, 0.3628, 707, 28, 179, 254093, 29, 169, 245861, 30, 105, 242504 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 65, 0.8143, 500, nil, nil, nil, 29, 137, 181954, 28, 117, 211141, 30, 94, 202846 },
									{ 64, 0.1857, 114, nil, nil, nil, 27, 53, 180142, 4, 23, 186694, 6, 12, 225814 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 65, 0.8714, 61, nil, nil, nil, 28, 22, 164929, 30, 16, 160395, 29, 13, 162976 },
									{ 64, 0.1286, 9, nil, nil, nil, 27, 9, 135276 },
								},
							},
							["median"] = {
								["all"] = {
									{ 65, 0.8818, 97, nil, nil, nil, 29, 27, 248858, 28, 23, 231752, 1, 23, 237224 },
									{ 64, 0.1182, 13, nil, nil, nil, 27, 9, 257179 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 30, nil, nil, nil, 25, 20, 277608 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 3, nil, nil, nil, 26, 3, 269188 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.6567, 790, 27, 350, 249776, 26, 65, 239991, 4, 71, 258534 },
									{ 65, 0.3433, 413, 28, 109, 252545, 29, 83, 247492, 30, 76, 237439 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.7547, 160, nil, nil, nil, 27, 83, 222466, 26, 22, 234930, 31, 20, 145570 },
									{ 65, 0.2453, 52, nil, nil, nil, 28, 17, 197046, 29, 14, 238225, 30, 13, 210612 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.6402, 121, nil, nil, nil, 27, 61, 263589, 4, 19, 263544, 26, 12, 241036 },
									{ 65, 0.3598, 68, nil, nil, nil, 28, 24, 267014, 29, 19, 266362, 1, 17, 267773 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 6, nil, nil, nil, 32, 3, 212395 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 30, nil, nil, nil, 25, 20, 277608 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 3, nil, nil, nil, 26, 3, 269188 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.6567, 790, 27, 350, 249776, 26, 65, 239991, 4, 71, 258534 },
									{ 65, 0.3433, 413, 28, 109, 252545, 29, 83, 247492, 30, 76, 237439 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 0.7547, 160, nil, nil, nil, 27, 83, 222466, 26, 22, 234930, 31, 20, 145570 },
									{ 65, 0.2453, 52, nil, nil, nil, 28, 17, 197046, 29, 14, 238225, 30, 13, 210612 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 0.6402, 121, nil, nil, nil, 27, 61, 263589, 4, 19, 263544, 26, 12, 241036 },
									{ 65, 0.3598, 68, nil, nil, nil, 28, 24, 267014, 29, 19, 266362, 1, 17, 267773 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 6, nil, nil, nil, 32, 3, 212395 },
								},
							},
						},
					},
				},
			},
		},
		["270"] = {
			["prefix"] = "C4QAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAg",
			["builds"] = {
				"BWmZZML2mxMz2mBmhZzMbLLzMWYMNjZADGwYmZmhZDzwsMTAAAAAEgFbzsNbzMBAAYMAzAGDsIjZA",
				"hxyMLjZx2MmZsZsZZGmtZmtllZGLM0MmBMYAzyMzMDzGmhZZmAAAAAIAL2mZb2mZCAADAwMgxALyYGA",
				"hxyMLjZx2MmZsZstsNjZ2Mz22yMjFmRzYGwgBDmZmZY2GmhZ5BmAAAAAIALWmZZWmZCAADAwMgxALyYGA",
				"BWmZZML2mxMz2mBmhZzMbLLzMWYMNjZAjxAGzMzMMbYGmlZCAAAAgAsYbmtZbmJAAAjBYGwAsIjZA",
				"hxyMLjZx2MmZsZsZZGzs9AzstsMzYhhmxMgBDYWmZmZY2wMMLzEAAAAABYx2Mbz2MTAAYAAmBMGYRGzA",
				"BWmZZMb2mxMz2mBmhZzMbLLzMWYMNjZAjxAsMzMDmNMDzyMBAAAAmtptZbmlZDACAADGzMDAMALyAA",
				"BWmZZML2MmZ22MwMMbPwMbLLzMWYmpZMDYwAsMzMzwshZYWegJAAAAACwitZWmtZmAAwAGgZAjBWkxMA",
				"BWmZZML2mxMz2mBmhZzMbLLzMWYmpZMDYwAsMzMzwshZYWegJAAAAACwitZWmtZmAAwgxAMDYAWkxMA",
				"BWmZZML2mxMz2mBmhZzMbLLzMWYMNjZADGAzMzMMbYGmlZCAAAAgAsYbmlZbmJAAMYMAzAGDsIjZA",
				"BWmZZML2mxMz2mBmhZzMbLLzMWYoZMDYwAGzMzMMbYGmlZCAAAAgAsYbmtZbmJAAMYMAzAGDsIjZA",
				"BWmZZML2mxMz2mBmhZzMbLLzMWYMNjZADGAzMzMMbYGmlZCAAAAgAsYbmtZbmJAAMYMAzAGDsIjZA",
				"BWmZZML2mxMz2mBmhZzMbLLzMWYMNjZAjxAYmZmhZDzwsMTAAAAAEgFbzsMbzMBAgBjBYGwAsIjZA",
				"BWmZZML2mxMz2mBmhZzMbLLzMWYmpZMDYwAYmZmhZDzwsMTAAAAAEgFbzsNbzMBAgBjBYGwAsIjZA",
				"BWmZZML2mxMz2mBmhZzMbLLzMWYMNjZAjxAYmZmhZDzwsMTAAAAAEgFbzsNbzMBAgBjBYGwAsIjZA",
				"BWmZZML2mxMz2mBmhZzMbLLzMWYMNjZADGglZmZGmNMDzyMBAAAAQAWsNzysNzEAAGMGgZADwiMmBA",
				"BWmZZML2mxMz2mBmhZzMbLLzMWYmpZMDYwAYmZmhZDzglZCAAAAgAsYbmtZbmJAAMYMAzAGDsIjZA",
				"BWmZZML2mxMz2mBmhZzMbLLzMWYMNjZAjxAGzMzMMbYGmlZCAAAAgAsYbmlZbmJAAAjBYGwAsIjZA",
				"BWmZZML2mxMz2mBmhZzMbLLzMWYGNjZADGAzMzMMbDzwsMTAAAAAEgFbzsNbzMBAgBjBYGwAsIjZA",
				"hx2YZYzixMzyyM2wYGmZZZZmxCzoZMDYwsAzyMzMDz2gBLmAAAAAIALWmZZ2mZCAADYAmBMGGLyYGA",
				"hx2YZYzixMzyyM2wYGmZZZbmxCzoZMDYwgxsMzMzwsNYwiJAAAAACwilZWmtZmAAwAGgZAjhxiMmBA",
				"hx2YZYzixMzyyM2wYGmZZZbmxCzoZMDYwgxYmZmhZbMGsYCAAAAgAsYZmlZbmJAAMgBYGwYYsIjZA",
				"hx2YZYzixMzyyM2wYGmZZZZmxCDNjZADGMmlZmZGmtBDziJAAAAACwilZWmtZmAAwAGgZAjhxiMmBA",
				"hx2MwmFzYmllZshZmhZWWWmZswMaGzAGMYMLzMzMMbDGsYCAAAAgAsYZmlZbmJAAMgBYGwYYsIjZA",
				"hx2YZYzixMzyyM2wYGmZZZZmxCzoZMDYwgxsMzMzwsNYwiJAAAAACwilZWmtZmAAwAGgZAjhxiMmBA",
				"hx2MwmFzYmllZshZmhZWWWmZswQzYGwgBjZZmZmhZhxwsYCAAAAgAsYZmlZbmJAAMgBYGwYYsIjZA",
				"hx2MwmFzYmllZshZmhZW22mZswMaGzAGMYMLzMzMMbDGsYCAAAAgAsYZmlZbmJAAMgBYGwYYsIjZA",
				"hx2MM2sYMzss8AjtltZMz2DMz2yyMjFGaGzAGMALzMzMMbwwsMTAAAAgZbaZWmZZ2AgAAwghZGAYMMWkBA",
				"hx2YZYzixMzyyM2wYGmZZbbmxCzoZMDYwAsMzMzwsBDWmJAAAAACwilZWmlZmAAwAGgZAjhxykxMA",
				"hx2MwmFzYmllZshZmhZWW2mZswQzYGwgZDmlZmZGmtBDziJAAAAACwilZWmtZmAAwAGgZAjhxiMmBA",
				"hx2MwmFzYmllZshZmhZWW2mZswMaGzAGMALzMzMMbDGmFTAAAAAEgFLzsMbzMBAgBMAzAGDjlJjZA",
				"hx2MwmFzYmllZshZmhZW2WmZswMaGzAGMYMLzMzMMbDGsYCAAAAgAsYZmlZbmJAAMgBYGwYYsIjZA",
				"hx2MwmFzYmllZshZmhZWW2mZsxQzYGwgZDmlZmZGmtBDziJAAAAACwilZWmtZmAAwAGgZAjhxiMmBA",
				"hx2MwmFzYmllZshZmhZWWWmZswMaGzAGMYYZmZmhZbwgFTAAAAAEgFLzsMbzMBAgBMAzAGDjlJjZA",
			},
			["heroTrees"] = {
				["64"] = {
					["name"] = "Conduit of the Celestials",
					["slug"] = "conduit-of-the-celestials",
				},
				["66"] = {
					["name"] = "Master of Harmony",
					["slug"] = "master-of-harmony",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 64, 1, 62, nil, nil, nil, 11, 39, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 1, 679, 11, 474, 15, 2, 74, 12, 8, 40, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 1, 147, nil, nil, nil, 13, 133, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 21, nil, nil, nil, 13, 21, 22 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 64, 1, 56, nil, nil, nil, 11, 36, 9, 2, 13, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 1, 650, 1, 466, 16, 2, 57, 12, 8, 41, 24 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 1, 152, 1, 134, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 24, nil, nil, nil, 14, 24, 22 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 64, 1, 49, nil, nil, nil, 11, 39, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 1, 738, 1, 541, 14, 2, 62, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 1, 136, nil, nil, nil, 16, 123, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 11, nil, nil, nil, 11, 11, 21 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 64, 1, 62, nil, nil, nil, 1, 42, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 1, 900, 1, 626, 15, 2, 118, 12, 12, 60, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 1, 151, nil, nil, nil, 14, 133, 21, 9, 12, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 31, nil, nil, nil, 13, 31, 22 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 64, 1, 43, nil, nil, nil, 2, 7, 9, 1, 27, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 1, 604, 11, 457, 16, 17, 35, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 1, 151, nil, nil, nil, 18, 145, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 30, nil, nil, nil, 10, 30, 22 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 64, 1, 59, nil, nil, nil, 11, 44, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 1, 725, 1, 541, 16, 2, 69, 12, 15, 30, 24 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 1, 176, 1, 166, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 20, nil, nil, nil, 14, 20, 23 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 64, 1, 55, nil, nil, nil, 1, 33, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 1, 664, 1, 480, 15, 2, 69, 12, 9, 36, 19 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 1, 145, nil, nil, nil, 16, 126, 22, 17, 13, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 12, nil, nil, nil, 11, 12, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 64, 1, 57, nil, nil, nil, 11, 45, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 1, 737, 4, 531, 16, 2, 82, 12, 12, 31, 24 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 1, 163, nil, nil, nil, 13, 150, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 18, nil, nil, nil, 4, 18, 22 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 64, 1, 543, 1, 349, 9, 2, 73, 9, 3, 50, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 64, 0.9965, 6556, 4, 4406, 16, 5, 178, 13, 2, 581, 12 },
							{ 66, 0.0035, 23, nil, nil, nil, 6, 23, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 64, 1, 1523, 1, 1259, 19, 7, 15, 25, 8, 113, 24 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 64, 1, 267, nil, nil, nil, 9, 16, 24, 10, 248, 23 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 93, nil, nil, nil, 21, 37, 291902, 24, 39, 286881 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 7, nil, nil, nil, 20, 4, 244510 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 3, nil, nil, nil, 19, 3, 300582 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 737, 21, 276, 255671, 22, 198, 239810, 11, 81, 252250 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 85, nil, nil, nil, 21, 35, 193037, 22, 25, 210962 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 125, nil, nil, nil, 21, 61, 266882, 22, 33, 217402, 16, 14, 267397 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 93, nil, nil, nil, 21, 37, 291902, 24, 39, 286881 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 7, nil, nil, nil, 20, 4, 244510 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 3, nil, nil, nil, 19, 3, 300582 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 737, 21, 276, 255671, 22, 198, 239810, 11, 81, 252250 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 85, nil, nil, nil, 21, 35, 193037, 22, 25, 210962 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 125, nil, nil, nil, 21, 61, 266882, 22, 33, 217402, 16, 14, 267397 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 154, nil, nil, nil, 20, 45, 268323, 22, 70, 269160, 30, 16, 300951 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 13, nil, nil, nil, 21, 9, 261667 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 12, nil, nil, nil, 20, 8, 281532 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 757, 21, 258, 228787, 22, 219, 226155, 31, 34, 232891 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 127, nil, nil, nil, 21, 56, 197451, 22, 44, 197939, 23, 13, 210198 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 117, nil, nil, nil, 21, 45, 259168, 24, 37, 254324, 25, 12, 267537 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 58, nil, nil, nil, 21, 36, 235124 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 3, nil, nil, nil, 21, 3, 148354 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 8, nil, nil, nil, 21, 5, 286825 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 87, nil, nil, nil, 22, 32, 307253, 21, 21, 321989, 32, 24, 315103 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 7, nil, nil, nil, 22, 4, 299548 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 664, 21, 236, 295004, 22, 196, 289046, 23, 57, 287710 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 119, nil, nil, nil, 21, 44, 244193, 22, 42, 248289, 23, 12, 262727 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 107, nil, nil, nil, 21, 50, 308564, 22, 32, 331435 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 41, nil, nil, nil, 21, 28, 308108 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 9, nil, nil, nil, 21, 9, 324383 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 365, 24, 186, 427029, 20, 113, 430721, 23, 38, 468203 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 46, nil, nil, nil, 24, 23, 404272, 21, 16, 408260 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 39, nil, nil, nil, 22, 17, 436576, 21, 19, 452000 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 1311, 21, 433, 322045, 22, 404, 329873, 23, 162, 323678 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 202, 21, 90, 285721, 22, 52, 273026, 23, 24, 305789 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 186, 21, 70, 356960, 22, 54, 361129, 33, 32, 345097 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 36, nil, nil, nil, 21, 23, 296180 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 215, nil, nil, nil, 22, 93, 252363, 21, 70, 273367, 25, 26, 243611 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 34, nil, nil, nil, 22, 13, 237343, 20, 14, 234366 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 25, nil, nil, nil, 21, 7, 286827, 22, 15, 290584 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 965, 21, 351, 235217, 22, 264, 234217, 28, 38, 266660 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 158, 21, 71, 203354, 22, 51, 208848 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 156, 21, 82, 279933, 22, 48, 283098 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 65, nil, nil, nil, 21, 35, 302443, 22, 13, 276716 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 9, nil, nil, nil, 21, 6, 237981 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 3, nil, nil, nil, 21, 3, 349424 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 208, nil, nil, nil, 21, 76, 260097, 22, 75, 260964, 29, 20, 251072 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 30, nil, nil, nil, 21, 18, 247365 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 6, nil, nil, nil, 21, 6, 275497 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 928, 21, 346, 209044, 22, 234, 207691, 28, 36, 232042 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 161, 21, 77, 193738, 22, 44, 183370 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 164, 21, 70, 233997, 24, 47, 217924, 11, 16, 242135 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 58, nil, nil, nil, 21, 30, 225848, 22, 14, 173771 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 7, nil, nil, nil, 22, 4, 172106 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 9, nil, nil, nil, 21, 6, 233178 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 420, nil, nil, nil, 19, 189, 276632, 20, 125, 245260, 23, 53, 261849 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 44, nil, nil, nil, 20, 19, 229896, 25, 12, 217207, 22, 13, 225106 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 57, nil, nil, nil, 19, 36, 276632, 20, 21, 261492 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 1424, 21, 520, 223127, 22, 354, 219230, 28, 50, 246690 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 259, 21, 104, 207467, 22, 74, 204008, 23, 26, 213278 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 231, 21, 87, 254730, 22, 64, 250121, 28, 16, 251257 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 86, nil, nil, nil, 21, 43, 228766, 22, 20, 250280 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 7, nil, nil, nil, 21, 4, 161462 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 7, nil, nil, nil, 21, 7, 236479 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 344, nil, nil, nil, 19, 203, 589715, 20, 97, 553949, 23, 26, 557419 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 42, nil, nil, nil, 24, 22, 532148, 20, 16, 543910 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 48, nil, nil, nil, 19, 36, 589822, 21, 12, 585005 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 1322, 21, 447, 441828, 22, 435, 439976, 23, 128, 441463 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 235, 21, 88, 423372, 22, 82, 420940, 23, 31, 433807 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 179, nil, nil, nil, 21, 77, 472386, 22, 56, 469407 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 37, nil, nil, nil, 21, 25, 357019 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 4, nil, nil, nil, 21, 4, 387629 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 237, nil, nil, nil, 22, 103, 239240, 21, 70, 244039, 23, 22, 260097 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 31, nil, nil, nil, 24, 19, 207984, 20, 12, 216583 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 40, nil, nil, nil, 22, 19, 261057, 21, 15, 257496 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 949, 21, 339, 195733, 22, 260, 197193, 28, 34, 223115 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 175, 21, 73, 166127, 22, 51, 162534, 11, 14, 184847 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 145, 21, 63, 224989, 22, 43, 219837 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 67, nil, nil, nil, 21, 40, 213007, 24, 12, 181435 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 13, nil, nil, nil, 21, 10, 122846 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 5, nil, nil, nil, 21, 5, 226088 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 2399, 22, 1042, 239723, 20, 700, 245840, 23, 280, 265440 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 400, nil, nil, nil, 20, 133, 230361, 24, 157, 238046, 25, 53, 219846 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 407, nil, nil, nil, 19, 197, 277956, 21, 121, 264459, 26, 13, 265339 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 0.999, 9085, 21, 3034, 214843, 22, 2453, 208219, 23, 872, 220217 },
									{ 66, 0.001, 9, nil, nil, nil, 27, 9, 195286 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 1732, 21, 633, 190897, 22, 500, 186496, 23, 185, 205988 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 1674, 21, 587, 248048, 22, 470, 243063, 28, 75, 243613 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 525, 21, 262, 215032, 22, 113, 217183, 28, 33, 223366 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 62, nil, nil, nil, 21, 37, 149454 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 91, nil, nil, nil, 21, 47, 235343, 24, 18, 225117 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 31, nil, nil, nil, 19, 19, 376189, 20, 12, 276460 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 3, nil, nil, nil, 20, 3, 270064 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 4, nil, nil, nil, 19, 4, 372254 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 1131, 21, 368, 248857, 22, 369, 239709, 11, 102, 248072 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 191, 21, 72, 219237, 22, 65, 203645, 23, 15, 236482 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 188, 21, 69, 264666, 22, 73, 262122, 23, 12, 260102 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 16, nil, nil, nil, 21, 8, 218575 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 31, nil, nil, nil, 19, 19, 376189, 20, 12, 276460 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 3, nil, nil, nil, 20, 3, 270064 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 4, nil, nil, nil, 19, 4, 372254 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 1131, 21, 368, 248857, 22, 369, 239709, 11, 102, 248072 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 64, 1, 191, 21, 72, 219237, 22, 65, 203645, 23, 15, 236482 },
								},
							},
							["median"] = {
								["all"] = {
									{ 64, 1, 188, 21, 69, 264666, 22, 73, 262122, 23, 12, 260102 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 64, 1, 16, nil, nil, nil, 21, 8, 218575 },
								},
							},
						},
					},
				},
			},
		},
		["577"] = {
			["prefix"] = "CEkAAAAAAAAAAAAAAAAAAAAAAY",
			["builds"] = {
				"mZGzMz2MmZmxYmMmZAAAAAAAzixsNDzMwMWmZmZYmBzyALzmZMMLaaMzMmxGAAAwAAAAYmBDAAAAD",
				"mZGzMz2MmZmxYmMmZAAAAAAAzixsNDzMwMWmZmZYmBzyAbzmZMMbaaMzMmxGAAAwAAAAYmBDAAAAD",
				"mZGzMzmxMzMmZmMmZAAAAAAAzyDMmtZYmBzMWmZMDzMGzyALziZMMbaaMzMG2AAAAAAAAYmBDAAAAD",
				"GMzMz2MmZmZGzkxMDAAAAAAYWMmtBzMz2MzYZmxMWmZYsMz2MYYstxkMmZMjFAAAAAAAwMDwAAAAwA",
				"gZmZ2mxMzMzYmMmZAAAAAAAzixsNYmZ2mZGLzMmxyMDzsMz2MYYstxkMmZMjFAAAAAAAwMDwAAAAwA",
				"gZmZMjZmZmxMZMzAAAAAAAmNjZbmxYmtZmxyMjZsMzwMLzsNDGGLbMJjZGDLAAAAAAAgZGgBAAAgB",
				"mZGzMz2MmZmZGzkxMDAAAAAAYWMmtZYmBmxyMzMDzMYWGYZ2MjhZRTjZmxwGAAAwAAAAYmBDAAAAD",
				"gZmZ2mxMzMzYmMmZAAAAAAAzmxsNYmZ2mZGLzMmxyMDzsMz2MYYstxkMmZMjFAAAAAAAwMDwAAAAwA",
				"GMzMz2MmZmZGzkxMDAAAAAAY2MmtBzMz2MzYZmxMWmZYsMz2MYYstxkMmZMjFAAAAAAAwMDwAAAAwA",
				"gZmZ2MmZmxMzkxMDAAAAAAYWegxsNDzMz2MzYZmxMWmZYmlZ2mBDjlNmkxMjhFAAAAAAAwMDwAAAAwA",
				"gZmZ2mxMzMmZmMmZAAAAAAAzixsNDzMz2MzYZmxMWmZYmlZ2mBDjlNmkxMjhFAAAAAAAwMDwAAAAwA",
				"mZGzMz2MmZmZGz0MmZAAAAAAAzmxsNYmBmxyMzMDzMYWGYZ2MjhZTTjZmxwGAAAwAAAAYmBDAAAAD",
				"mZGzMz2MmZmxYmMmZAAAAAAAzixsNDzMwMWmZmZYmBzyAbzmZMMLaaMzMmxGAAAwAAAAYmBDAAAAD",
				"gZmZWmxMzMzYmMmZAAAAAAAzmxsNYmZ2mZGLzMmxyMDzsMz2MYYstxkMmZMjFAAAAAAAwMDwAAAAwA",
				"GMzMz2MmZmZGzkxMDAAAAAAY2MmtZYmZ2mZGLzMmxyMDjlZ2mBDjtNmkxMjhFAAAAAAAwMDwAAAAwA",
				"mZGzMz2MmZmZGzkxMDAAAAAAY2MmtBzMwMWmZmZYmBzyALzmZMMLaaMzMmxGAAAwAAAAYmBDAAAAD",
				"mZGzMz2MmZmxMzkxMDAAAAAAYWMmtZYmBmxyMzMDzMYWGYZ2MjhZTTjZmxwGAAAwAAAAYmBDAAAAD",
				"gZmZ2mxMzMzYmMmZAAAAAAAzmxsNDzMz2MzYZmxMWmZYmlZ2mBDjlNmkxMjhFAAAAAAAwMDwAAAAwA",
				"gZmZ2mxMzMzYmMmZAAAAAAAzmxsNDzMz2MzYZmxMWmZYmlZ2mBDjtNmkxMjhFAAAAAAAwMDwAAAAwA",
				"gZmZWmxMzMzYmMmZAAAAAAAzmxsNDzMz2MzYZmxMWmZYmlZ2mBDjtNmkxMjhFAAAAAAAwMDwAAAAwA",
				"GMzMz2MmZmxYmMmZAAAAAAAzixsNDzMz2MzYZmxMWmZYsMz2MYYstxkMmZMjFAAAAAAAwMDwAAAAwA",
				"GMzMz2MmZmxMzkxMDAAAAAAYWMmtZYmZ2mZGLzMmxyMDjlZ2mBDjtNmkxMjhFAAAAAAAwMDwAAAAwA",
				"gZmZ2MmZmxMzkxMDAAAAAAYWegxsNDzMz2MzYZmxMWmZYmlZ2mBDjtNmkxMjhFAAAAAAAwMDwAAAAwA",
				"gZmZ2mxMzMmZmMmZAAAAAAAzmxsNDzMz2MzYZmxMWmZYmlZ2mBDjlNmkxMjhFAAAAAAAwMDwAAAAwA",
				"mZGzMz2MmZmxYmMmZAAAAAAAzixsNDzMwMWmZmZYmBzyALzmZMMbaaMzMmxGAAAwAAAAYmBDAAAAD",
				"gZmZ2mxMzMGzkxMDAAAAAAYWMmtZYmZ2mZGLzMmxyMDzsMz2MYYssxkMmZMjFAAAAAAAwMDwAAAAwA",
				"mZGzMjZMzMzMmJjZGAAAAAAwsZMbjxMDMjlZmZGmZwsMwysZGDzmmGzMjhNAAAgBAAAwMDGAAAAG",
				"mZGzMz2MmZmZmZmMmZAAAAAAAzmZmtZgBzMWmZMDzMGzyALziZMMbaaMzMG2AAAAAAAAYmBDAAAAD",
				"mZGzMz2MmZmxMzEmZAAAAAAADjZbmHwMDmZsMzYGmZMmlB2mFzYY200YmZMjNAAAAAAAAmZwAAAAwA",
				"mZGzMzmxMzMmZmMmZAAAAAAAzyDMmtZYmBzMWmZegZYmBzyALziZMMbaaMzMG2AAAAAAAAYmBDAAAAD",
				"mZGzMzmxMzMmZmMmZAAAAAAAzyDMmtZYmBzMWmZMDzMGzyALzmZMMbaaMzMG2AAAAAAAAYmBDAAAAD",
				"mZGzMz2MmZmZmZmwMDAAAAAAY2MmtZYmBzMWmZMDzMGzyALziZMMbaaMzMG2AAAAAAAAYmBDAAAAD",
				"mZGzMzmxMzMmZmwMDAAAAAAYWegxsNzYMYmxyMjZYmxYWGYbWMjhZTTjZmxwGAAAAAAAAzMYAAAAYA",
				"gZmZ2mxMzMGzkxMDAAAAAAYWMmtZYmZ2mZGLzMmxyMDzsMz2MYYstxkMmZMjFAAAAAAAwMDwAAAAwA",
				"mZGzMz2MmZmZGzkxMDAAAAAAY2MzsNDM4BmxyMzDMDzMYWGYZWMjhZTTjZmZG2AAAAGAAAAzMYAAAAYA",
			},
			["heroTrees"] = {
				["34"] = {
					["name"] = "Fel-Scarred",
					["slug"] = "felscarred",
				},
				["35"] = {
					["name"] = "Aldrachi Reaver",
					["slug"] = "aldrachi-reaver",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 34, 0.9, 72, 1, 52, 9, 2, 16, 8 },
							{ 35, 0.1, 8, nil, nil, nil, 26, 4, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 34, 0.6058, 624, 16, 449, 16, 2, 79, 14, 27, 23, 20 },
							{ 35, 0.3942, 406, nil, nil, nil, 14, 217, 23, 22, 142, 23, 18, 41, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 35, 0.6416, 256, nil, nil, nil, 22, 93, 23, 19, 147, 22 },
							{ 34, 0.3584, 143, 1, 113, 18, 2, 17, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 35, 0.9467, 160, nil, nil, nil, 19, 97, 23, 22, 63, 23 },
							{ 34, 0.0533, 9, nil, nil, nil, 1, 9, 20 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 34, 0.8462, 55, nil, nil, nil, 16, 40, 9, 2, 15, 8 },
							{ 35, 0.1538, 10, nil, nil, nil, 4, 7, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 34, 0.6497, 792, 16, 591, 15, 2, 78, 13, 25, 45, 17 },
							{ 35, 0.3503, 427, 5, 202, 21, 4, 168, 21, 18, 51, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 35, 0.6282, 245, nil, nil, nil, 20, 136, 23, 22, 99, 23 },
							{ 34, 0.3718, 145, 1, 121, 18, 2, 14, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 35, 0.9556, 172, nil, nil, nil, 19, 99, 23, 4, 70, 22 },
							{ 34, 0.0444, 8, nil, nil, nil, 1, 8, 20 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 34, 0.7639, 55, nil, nil, nil, 16, 39, 9, 2, 13, 8 },
							{ 35, 0.2361, 17, nil, nil, nil, 4, 7, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 34, 0.5826, 677, 16, 511, 16, 2, 75, 14, 3, 14, 15 },
							{ 35, 0.4174, 485, 8, 234, 22, 4, 186, 21, 18, 52, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 35, 0.6747, 336, nil, nil, nil, 8, 169, 22, 9, 141, 22, 18, 18, 21 },
							{ 34, 0.3253, 162, 1, 140, 18, 2, 15, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 35, 0.9567, 221, nil, nil, nil, 8, 119, 23, 21, 90, 22 },
							{ 34, 0.0433, 10, nil, nil, nil, 1, 10, 21 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 34, 0.8529, 58, nil, nil, nil, 1, 44, 9, 2, 14, 9 },
							{ 35, 0.1471, 10, nil, nil, nil, 21, 7, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 34, 0.652, 946, 16, 683, 16, 2, 125, 13, 13, 13, 19 },
							{ 35, 0.348, 505, 8, 262, 21, 4, 183, 20, 18, 53, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 35, 0.6227, 302, nil, nil, nil, 20, 180, 23, 15, 111, 23 },
							{ 34, 0.3773, 183, 1, 156, 18, 2, 17, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 35, 0.9312, 203, nil, nil, nil, 19, 125, 23, 22, 72, 23 },
							{ 34, 0.0688, 15, nil, nil, nil, 1, 15, 20 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 34, 0.95, 57, nil, nil, nil, 16, 43, 9, 2, 14, 9 },
							{ 35, 0.05, 3, nil, nil, nil, 10, 3, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 34, 0.6296, 639, 1, 484, 15, 2, 76, 13, 3, 14, 15 },
							{ 35, 0.3704, 376, 4, 138, 21, 5, 193, 20, 18, 38, 19 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 35, 0.5958, 227, nil, nil, nil, 20, 132, 23, 4, 84, 22 },
							{ 34, 0.4042, 154, 1, 130, 18, 2, 15, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 35, 0.958, 137, nil, nil, nil, 19, 85, 23, 4, 52, 22 },
							{ 34, 0.042, 6, nil, nil, nil, 1, 6, 22 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 34, 0.8143, 57, nil, nil, nil, 2, 14, 9, 1, 35, 8 },
							{ 35, 0.1857, 13, nil, nil, nil, 21, 8, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 34, 0.6401, 674, 1, 503, 15, 2, 75, 14, 13, 12, 17 },
							{ 35, 0.3599, 379, 5, 216, 21, 4, 123, 20, 18, 35, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 35, 0.6058, 252, nil, nil, nil, 22, 79, 23, 19, 165, 22 },
							{ 34, 0.3942, 164, 1, 141, 19, 2, 13, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 35, 0.9031, 177, nil, nil, nil, 19, 122, 23, 9, 55, 22 },
							{ 34, 0.0969, 19, nil, nil, nil, 1, 19, 20 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 34, 0.875, 56, nil, nil, nil, 2, 16, 9, 1, 37, 8 },
							{ 35, 0.125, 8, nil, nil, nil, 4, 5, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 34, 0.6334, 710, 1, 508, 14, 2, 78, 14, 13, 19, 16 },
							{ 35, 0.3666, 411, 4, 138, 20, 23, 214, 22, 24, 52, 19 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 35, 0.6348, 252, nil, nil, nil, 22, 96, 23, 19, 137, 22, 18, 13, 21 },
							{ 34, 0.3652, 145, 1, 122, 18, 2, 14, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 35, 0.974, 150, nil, nil, nil, 19, 97, 22, 4, 53, 22 },
							{ 34, 0.026, 4, nil, nil, nil, 1, 4, 20 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 34, 0.85, 51, nil, nil, nil, 16, 39, 9 },
							{ 35, 0.15, 9, nil, nil, nil, 5, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 34, 0.6152, 689, 16, 523, 16, 2, 70, 15, 17, 32, 20 },
							{ 35, 0.3848, 431, 5, 220, 20, 4, 150, 20, 18, 54, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 35, 0.637, 265, nil, nil, nil, 15, 102, 23, 19, 150, 22 },
							{ 34, 0.363, 151, 1, 134, 18, 2, 14, 17 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 35, 0.95, 171, nil, nil, nil, 20, 101, 23, 21, 70, 23 },
							{ 34, 0.05, 9, nil, nil, nil, 1, 9, 20 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 34, 0.7781, 540, 1, 354, 9, 2, 109, 9, 3, 13, 9 },
							{ 35, 0.2219, 154, nil, nil, nil, 4, 55, 9, 5, 44, 9, 6, 55, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 34, 0.6239, 6154, 7, 4371, 16, 2, 715, 14, 3, 110, 14 },
							{ 35, 0.3761, 3709, 8, 1841, 21, 9, 1331, 21, 10, 453, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 35, 0.6312, 2379, 4, 904, 22, 5, 1285, 21, 11, 140, 22 },
							{ 34, 0.3688, 1390, 1, 1092, 18, 12, 62, 21, 13, 31, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 35, 0.9278, 1593, nil, nil, nil, 14, 887, 23, 15, 627, 23, 10, 49, 22 },
							{ 34, 0.0722, 124, nil, nil, nil, 1, 112, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.9276, 141, 10, 141, 273728 },
									{ 34, 0.0724, 11, nil, nil, nil, 3, 11, 300804 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 1, 31, nil, nil, nil, 10, 31, 249687 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.875, 21, nil, nil, nil, 10, 21, 295267 },
									{ 34, 0.125, 3, nil, nil, nil, 3, 3, 300804 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.5988, 727, 10, 645, 210442, 19, 51, 232375, 4, 25, 247724 },
									{ 34, 0.4012, 487, 3, 174, 228212, 1, 166, 250243, 2, 36, 253434 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.7113, 170, 10, 163, 181534 },
									{ 34, 0.2887, 69, nil, nil, nil, 3, 37, 187810, 1, 20, 221524 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.5795, 113, nil, nil, nil, 10, 98, 221058, 19, 12, 224049 },
									{ 34, 0.4205, 82, nil, nil, nil, 3, 40, 251884, 1, 27, 268096 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 34, 0.7143, 10, nil, nil, nil, 1, 6, 254008 },
									{ 35, 0.2857, 4, nil, nil, nil, 10, 4, 278220 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 34, 1, 4, nil, nil, nil, 1, 4, 222217 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.9276, 141, 10, 141, 273728 },
									{ 34, 0.0724, 11, nil, nil, nil, 3, 11, 300804 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 1, 31, nil, nil, nil, 10, 31, 249687 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.875, 21, nil, nil, nil, 10, 21, 295267 },
									{ 34, 0.125, 3, nil, nil, nil, 3, 3, 300804 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.5988, 727, 10, 645, 210442, 19, 51, 232375, 4, 25, 247724 },
									{ 34, 0.4012, 487, 3, 174, 228212, 1, 166, 250243, 2, 36, 253434 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.7113, 170, 10, 163, 181534 },
									{ 34, 0.2887, 69, nil, nil, nil, 3, 37, 187810, 1, 20, 221524 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.5795, 113, nil, nil, nil, 10, 98, 221058, 19, 12, 224049 },
									{ 34, 0.4205, 82, nil, nil, nil, 3, 40, 251884, 1, 27, 268096 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 34, 0.7143, 10, nil, nil, nil, 1, 6, 254008 },
									{ 35, 0.2857, 4, nil, nil, nil, 10, 4, 278220 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 34, 1, 4, nil, nil, nil, 1, 4, 222217 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.9066, 233, 10, 233, 267722 },
									{ 34, 0.0934, 24, nil, nil, nil, 32, 18, 319168 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 1, 35, nil, nil, nil, 10, 35, 258276 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 1, 40, nil, nil, nil, 10, 40, 282456 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.6189, 1205, 10, 1092, 222955, 5, 72, 244766, 4, 29, 230487 },
									{ 34, 0.3811, 742, 3, 312, 227003, 1, 185, 256029, 2, 31, 248822 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.6442, 201, 10, 189, 197754 },
									{ 34, 0.3558, 111, 3, 64, 201750, 1, 23, 213410 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.6241, 176, 10, 173, 258895 },
									{ 34, 0.3759, 106, 3, 46, 262997, 1, 32, 261198 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.5, 67, 10, 67, 176309 },
									{ 34, 0.5, 67, nil, nil, nil, 1, 24, 253229, 3, 22, 195718 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.619, 13, nil, nil, nil, 10, 13, 143959 },
									{ 34, 0.381, 8, nil, nil, nil, 31, 4, 126836 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.5652, 13, nil, nil, nil, 10, 13, 239825 },
									{ 34, 0.4348, 10, nil, nil, nil, 1, 6, 263426 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.9162, 153, 10, 153, 306434 },
									{ 34, 0.0838, 14, nil, nil, nil, 30, 10, 336868 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 1, 22, nil, nil, nil, 10, 22, 297793 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 1, 28, nil, nil, nil, 10, 28, 330801 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.6266, 1104, 10, 1014, 279164, 19, 59, 304058, 21, 24, 306721 },
									{ 34, 0.3734, 658, 3, 260, 298931, 1, 178, 318567, 30, 62, 295271 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.7176, 188, 10, 188, 251232 },
									{ 34, 0.2824, 74, nil, nil, nil, 3, 43, 258614, 1, 15, 259309, 30, 12, 254594 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.6264, 166, 10, 150, 337936 },
									{ 34, 0.3736, 99, nil, nil, nil, 3, 47, 338484, 1, 35, 344647 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 34, 0.5042, 60, nil, nil, nil, 1, 22, 325477, 3, 18, 274873 },
									{ 35, 0.4958, 59, 10, 59, 276147 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.5625, 9, nil, nil, nil, 10, 9, 200840 },
									{ 34, 0.4375, 7, nil, nil, nil, 3, 4, 201921 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.6667, 14, nil, nil, nil, 10, 14, 300926 },
									{ 34, 0.3333, 7, nil, nil, nil, 1, 7, 332739 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.9491, 671, 10, 654, 421736, 8, 14, 449521 },
									{ 34, 0.0509, 36, nil, nil, nil, 3, 19, 452002 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 1, 103, 10, 103, 404470 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.9737, 111, nil, nil, nil, 10, 111, 451159 },
									{ 34, 0.0263, 3, nil, nil, nil, 3, 3, 448679 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.6033, 2360, 10, 2141, 314372, 5, 132, 342437, 4, 60, 330244 },
									{ 34, 0.3967, 1552, 3, 528, 323227, 1, 347, 339143, 2, 55, 333285 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.6801, 421, 10, 402, 278589 },
									{ 34, 0.3199, 198, 3, 87, 284783, 1, 45, 295767, 33, 13, 247041 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.6526, 419, 10, 379, 357525, 5, 30, 360575 },
									{ 34, 0.3474, 223, 3, 94, 360315, 1, 55, 363111, 30, 12, 367114 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 34, 0.5285, 65, nil, nil, nil, 3, 26, 287553, 1, 21, 290934 },
									{ 35, 0.4715, 58, 10, 58, 291955 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.5333, 8, nil, nil, nil, 10, 8, 236914 },
									{ 34, 0.4667, 7, nil, nil, nil, 3, 7, 188366 },
								},
							},
							["median"] = {
								["all"] = {
									{ 34, 0.64, 16, nil, nil, nil, 1, 7, 306689 },
									{ 35, 0.36, 9, nil, nil, nil, 10, 9, 306638 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.9028, 325, 10, 317, 255712 },
									{ 34, 0.0972, 35, nil, nil, nil, 3, 25, 299598 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 1, 51, nil, nil, nil, 10, 51, 239098 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 1, 54, nil, nil, nil, 10, 54, 287902 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.5866, 1362, 10, 1224, 231606, 19, 93, 264348, 4, 37, 263789 },
									{ 34, 0.4134, 960, 3, 423, 234124, 1, 249, 250273, 2, 41, 270207 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.6156, 205, 10, 198, 203172 },
									{ 34, 0.3844, 128, 3, 82, 210987, 1, 30, 211664 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.5789, 220, 10, 191, 276827, 19, 22, 265536 },
									{ 34, 0.4211, 160, 3, 68, 278581, 1, 44, 276282 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 34, 0.5255, 72, nil, nil, nil, 1, 26, 302411, 3, 24, 309394 },
									{ 35, 0.4745, 65, 10, 65, 271862 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.625, 15, nil, nil, nil, 10, 15, 232786 },
									{ 34, 0.375, 9, nil, nil, nil, 1, 6, 236017 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.5714, 16, nil, nil, nil, 10, 16, 324784 },
									{ 34, 0.4286, 12, nil, nil, nil, 3, 7, 316979 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.902, 276, 10, 269, 256983 },
									{ 34, 0.098, 30, nil, nil, nil, 3, 18, 290148 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 1, 50, nil, nil, nil, 10, 50, 241609 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.94, 47, nil, nil, nil, 10, 47, 273454 },
									{ 34, 0.06, 3, nil, nil, nil, 3, 3, 287552 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.5876, 1365, 10, 1214, 205345, 19, 92, 221503, 4, 47, 219203 },
									{ 34, 0.4124, 958, 3, 401, 210856, 1, 248, 222033, 2, 45, 231459 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.6651, 284, 10, 261, 178293, 5, 12, 199420 },
									{ 34, 0.3349, 143, 3, 81, 192208, 1, 30, 191443 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.6129, 247, 10, 222, 231863, 19, 20, 220797 },
									{ 34, 0.3871, 156, 3, 88, 234578, 1, 38, 243298 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 34, 0.5405, 80, nil, nil, nil, 1, 28, 223602, 3, 22, 216655 },
									{ 35, 0.4595, 68, 10, 68, 190692 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.72, 18, nil, nil, nil, 10, 18, 175109 },
									{ 34, 0.28, 7, nil, nil, nil, 3, 4, 167206 },
								},
							},
							["median"] = {
								["all"] = {
									{ 34, 0.5714, 16, nil, nil, nil, 1, 9, 228842 },
									{ 35, 0.4286, 12, nil, nil, nil, 10, 12, 229780 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.9013, 694, 10, 672, 244373, 8, 22, 263984 },
									{ 34, 0.0987, 76, nil, nil, nil, 3, 57, 256472 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.9706, 99, nil, nil, nil, 10, 99, 225587 },
									{ 34, 0.0294, 3, nil, nil, nil, 3, 3, 228244 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.9627, 129, 10, 126, 258706 },
									{ 34, 0.0373, 5, nil, nil, nil, 3, 5, 269430 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.5754, 1793, 10, 1587, 215991, 19, 135, 221823, 4, 46, 230298 },
									{ 34, 0.4246, 1323, 3, 546, 222395, 1, 359, 232014, 2, 69, 229114 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.6398, 389, 10, 359, 197682, 5, 20, 214651 },
									{ 34, 0.3602, 219, 3, 122, 204426, 1, 33, 208278, 2, 13, 215631 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.5912, 334, 10, 306, 238465, 19, 22, 211926 },
									{ 34, 0.4088, 231, 3, 108, 248376, 1, 77, 249590, 2, 12, 262632 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 34, 0.5147, 70, nil, nil, nil, 1, 31, 240883, 3, 25, 175857 },
									{ 35, 0.4853, 66, 10, 66, 208903 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.5, 7, nil, nil, nil, 10, 7, 141165 },
									{ 34, 0.5, 7, nil, nil, nil, 3, 7, 141282 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.5417, 13, nil, nil, nil, 10, 13, 231862 },
									{ 34, 0.4583, 11, nil, nil, nil, 1, 7, 238578 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.9253, 743, 10, 715, 564269, 34, 24, 579601 },
									{ 34, 0.0747, 60, nil, nil, nil, 35, 36, 574326 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.9762, 123, nil, nil, nil, 10, 120, 531939 },
									{ 34, 0.0238, 3, nil, nil, nil, 3, 3, 541872 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.9375, 105, nil, nil, nil, 10, 105, 585680 },
									{ 34, 0.0625, 7, nil, nil, nil, 30, 4, 584177 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.5834, 2281, 10, 2055, 436639, 5, 131, 447380, 4, 68, 446273 },
									{ 34, 0.4166, 1629, 3, 568, 442202, 1, 364, 446653, 2, 55, 452385 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.6743, 441, 10, 415, 415492, 5, 15, 431124 },
									{ 34, 0.3257, 213, 3, 84, 423890, 1, 65, 429109, 33, 25, 388417 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.6588, 421, 10, 370, 471290, 5, 34, 473552, 4, 17, 491577 },
									{ 34, 0.3412, 218, 3, 94, 471681, 1, 63, 480574, 2, 16, 479449 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 34, 0.5431, 63, nil, nil, nil, 3, 23, 348771, 1, 20, 381340 },
									{ 35, 0.4569, 53, 10, 53, 346812 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.5455, 6, nil, nil, nil, 10, 6, 170823 },
									{ 34, 0.4545, 5, nil, nil, nil, 3, 5, 291453 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.6111, 11, nil, nil, nil, 10, 11, 381061 },
									{ 34, 0.3889, 7, nil, nil, nil, 3, 4, 366513 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.932, 384, 10, 367, 234159, 19, 17, 256891 },
									{ 34, 0.068, 28, nil, nil, nil, 30, 10, 254382, 3, 14, 250949 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 1, 67, nil, nil, nil, 10, 67, 212766 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.9403, 63, nil, nil, nil, 10, 60, 257497 },
									{ 34, 0.0597, 4, nil, nil, nil, 30, 4, 250485 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.5962, 1426, 10, 1267, 190247, 19, 95, 195500, 4, 48, 209125 },
									{ 34, 0.4038, 966, 3, 363, 193913, 1, 281, 210670, 2, 44, 213325 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.6911, 320, 10, 297, 160880, 8, 16, 162463 },
									{ 34, 0.3089, 143, 3, 71, 164995, 1, 35, 175064, 30, 12, 165610 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.5831, 235, 10, 215, 224345, 5, 17, 222359 },
									{ 34, 0.4169, 168, 3, 75, 222330, 1, 59, 224028 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 34, 0.5735, 78, nil, nil, nil, 1, 31, 220246, 3, 23, 164360 },
									{ 35, 0.4265, 58, 10, 58, 152651 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.7059, 12, nil, nil, nil, 10, 12, 116386 },
									{ 34, 0.2941, 5, nil, nil, nil, 3, 5, 129056 },
								},
							},
							["median"] = {
								["all"] = {
									{ 34, 0.6, 15, nil, nil, nil, 3, 10, 192553 },
									{ 35, 0.4, 10, nil, nil, nil, 10, 10, 202693 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.9092, 3926, 10, 3740, 246708, 8, 154, 267857 },
									{ 34, 0.0908, 392, 3, 192, 271979, 30, 73, 265464, 1, 26, 270024 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.9748, 735, 10, 730, 226471 },
									{ 34, 0.0252, 19, nil, nil, nil, 3, 13, 234451 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.9378, 754, 10, 724, 264076, 19, 21, 262381 },
									{ 34, 0.0622, 50, nil, nil, nil, 3, 28, 273312, 30, 14, 264864 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.5836, 13449, 10, 12042, 208546, 5, 842, 216198, 4, 373, 221313 },
									{ 34, 0.4164, 9597, 3, 3557, 214589, 1, 2285, 226562, 2, 376, 222278 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.6436, 2750, 10, 2528, 187588, 5, 132, 189892, 4, 76, 205296 },
									{ 34, 0.3564, 1523, 3, 733, 191097, 1, 315, 198203, 30, 63, 186308 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.6023, 2559, 10, 2285, 239473, 5, 180, 248686, 4, 68, 244269 },
									{ 34, 0.3977, 1690, 3, 713, 243809, 1, 438, 239278, 2, 57, 253009 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 34, 0.5523, 649, 1, 226, 221779, 3, 183, 189580, 2, 49, 229076 },
									{ 35, 0.4477, 526, 10, 520, 177805 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.5344, 101, 10, 101, 140635 },
									{ 34, 0.4656, 88, nil, nil, nil, 3, 39, 150532, 1, 18, 164853, 31, 14, 120069 },
								},
							},
							["median"] = {
								["all"] = {
									{ 34, 0.5565, 128, nil, nil, nil, 1, 51, 229319, 3, 43, 238597, 2, 13, 242290 },
									{ 35, 0.4435, 102, 10, 102, 224244 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.7013, 54, nil, nil, nil, 10, 54, 284165 },
									{ 34, 0.2987, 23, nil, nil, nil, 28, 23, 292656 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.6364, 7, nil, nil, nil, 10, 7, 284919 },
									{ 34, 0.3636, 4, nil, nil, nil, 28, 4, 293256 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 34, 0.5158, 1370, 3, 620, 235760, 1, 278, 257932, 29, 164, 225218 },
									{ 35, 0.4842, 1286, 10, 1106, 231279, 19, 103, 250539, 4, 53, 256957 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.6277, 295, 10, 275, 197343, 19, 14, 229959 },
									{ 34, 0.3723, 175, 3, 114, 210226, 1, 28, 213811, 29, 23, 219963 },
								},
							},
							["median"] = {
								["all"] = {
									{ 34, 0.5093, 220, 1, 62, 266312, 3, 95, 262827, 29, 21, 267631 },
									{ 35, 0.4907, 212, 10, 180, 263280, 8, 24, 239674 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.6, 15, nil, nil, nil, 10, 15, 196856 },
									{ 34, 0.4, 10, nil, nil, nil, 3, 6, 200720 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.7013, 54, nil, nil, nil, 10, 54, 284165 },
									{ 34, 0.2987, 23, nil, nil, nil, 28, 23, 292656 },
								},
							},
							["median"] = {
								["all"] = {
									{ 35, 0.6364, 7, nil, nil, nil, 10, 7, 284919 },
									{ 34, 0.3636, 4, nil, nil, nil, 28, 4, 293256 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 34, 0.5158, 1370, 3, 620, 235760, 1, 278, 257932, 29, 164, 225218 },
									{ 35, 0.4842, 1286, 10, 1106, 231279, 19, 103, 250539, 4, 53, 256957 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 35, 0.6277, 295, 10, 275, 197343, 19, 14, 229959 },
									{ 34, 0.3723, 175, 3, 114, 210226, 1, 28, 213811, 29, 23, 219963 },
								},
							},
							["median"] = {
								["all"] = {
									{ 34, 0.5093, 220, 1, 62, 266312, 3, 95, 262827, 29, 21, 267631 },
									{ 35, 0.4907, 212, 10, 180, 263280, 8, 24, 239674 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 35, 0.6, 15, nil, nil, nil, 10, 15, 196856 },
									{ 34, 0.4, 10, nil, nil, nil, 3, 6, 200720 },
								},
							},
						},
					},
				},
			},
		},
		["581"] = {
			["prefix"] = "CUkAAAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"MjZmZmhZkZmxYMzMzAzYmxMzMzMGMMjNzMbjhBAAAAAAQAzMjNAAAAMYmZmZmt2mZmBAAAAAYA",
				"MjZmZMMzkZmBWMjZwMjZGzMzMzYwMzM2YmtxwAAAAAAAIgZmZ2AAAAwAzMzMzWbzMzAADAAAgB",
				"YMzMjhZkZmBWMjZwMjZGz8AzMzYYmZmx2YGjxMAAAAAAACYmZsBAAAgBmZmZml2mZmBAzAAAAYA",
				"YMzMjhZkZmBWMjZwMjZGz8AzMzYYmZmx2YGjxMAAAAMbzghxyGTYYmZsAAAAgBGABYmBMDAAAgB",
				"MjZmZmhZkZmxwyMzMDMjZGzYmZGDmZmxmZmtxwAAAAAAAIgZmxGAAAAGYmZmZ2abmZGAYAAAAMA",
				"MjZmZMMjMzMwiZMDmZMzYmHYmZGDzMzM2MzsNGzAAAAAAAIgZmxGAAAAGYmZmZWabmZGAYAAAAMA",
				"MjZmZMmZmMzMwiZMDmZMzYmZmZGDmZmxGzsNGzAAAAwsNDGGLLMhhZmxCAAAAGYAEgZGAAAAAG",
				"2mxMzMGmRmZGDLzMzMwMmZMzMzMjBDzYzMz2YYAAAAAAAEwMzYDAAAADMzMzMbtNzMDAMAAAAG",
				"MzMzMjhZkZmxwyMzMDMjZGzYmZGDmZmxmZmtxwAAAAAAAIgZmxGAAAAGYmZmZ2abmZGAYAAAAMA",
				"2mxMzMGmRmZGjxMzMDMjZGzMzMzYwwM2MzsNGGAAAAAAABMzM2AAAAwgZmZmZ2abmZGAAAAAgB",
				"MjZmZmhZkZmxwyMzMDMjZGzYmZGDmZmxmZmtxYGAAAAAAABMzM2AAAAwAzMzMzWbzMzAAAAAAMA",
				"MjZmZMMjMzMGWmZmZgZMzYmZmZGDGmxmZmtxYGAAAAAAABMzM2AAAAwgZmZmZ2abmZGAAAAAgB",
				"MjZmZmhZkZmxwyMzMDMjZGzYmZGDmZmxmZmtxwAAAAAAAIgZmxGAAAAGMzMzMzWbzMzAAAAAAMA",
				"MjZmZMjZkZmxYMzMzAzYmxMzMzMGMMjNzMbjhBAAAAAAQAzMjNAAAAMwMzMzs12MzMAwAAAAYA",
				"MjZmZmhZkZmxwyMzMDMjZGzMzMzYwwM2MzsNGGAAAAAAABMzM2AAAAwgZmZmZ2abmZGAAAAAgB",
				"MjZmZMmZkZmxwyMzMDMjZGzMzMzYwwM2MzsNGzAAAAAAAIgZmxGAAAAGYmZmZ2abmZGAAAAAgB",
				"MjZmZMmZkZmxwyMzMDMjZGzYmZGDmZmxmZmtxwAAAAAAAIgZmxGAAAAGMzMzMzWbzMzAAAAAAMA",
				"MjZmZmxMjMzMGWmZmZgZMzYmZmZGDGmxmZmtxwAAAAAAAIgZmxGAAAAGYmZmZ2abmZGAAAAAgB",
				"MjZmZMMjMzMGjZmZGYGzMmZmZmxghZsZmZbMmBAAAAAAQAzMjNAAAAMwMzMzs12MzMAwAAAAYA",
				"MjZmZMMzkZmxwyMzMDMjZGzMzMzYwwM2MzsNGzAAAAAAAIgZmxGAAAAGYmZmZ2abmZGAAAAAgB",
				"MjZmZMMjMzMGWmZmZgZMzYGzMzYwMzM2MzsNGzAAAAAAAIgZmxGAAAAGYmZmZ2abmZGAYAAAAMA",
				"MjZmZmxMjMzMYWMzMDMjZGzYmZGDzMzM2MzsNGAAAAAAAIgZmxGAAAAGYmZmZ2abmZGAYAAAAMA",
				"MjxMjZMjMzMGWmZmZgZMzMjZmZGDGmxmZmtxYGAAAAmtZwwYZhJMMzMzCAAAAGYAEgZGAAAAAG",
				"MjZmZmxMjMzMYWMzMjBjZGzYmZGDzMzM2MzsNGAAAAAAAIgZmxGAAAAGYmZmZ2abmZGAYAAAAMA",
				"YMzMjZmZkZmZYWMzMjhZMzYGzMzYYGmx2MzYMAAAAAAAQAzMjNAAAAMYMzMzs02MzMAwAAAAYA",
				"YMzMjxMjMzMYWMzMDMjZGzYmZGDzMzM2egZmtxAAAAAAAABMzM2AAAAwgZmZmZ2abmZGAYAAAAMA",
				"YMzMjZmZkZmZY2MzMjhZMzYGzYmZYGmx2MzYMAAAAgZbGMMW2YCDzMjFAAAAMYAIAzMADAAAgB",
				"YMzMjZmZkZmZY2MzMjhZMzYGzYmZYGmx2MzYMAAAAAAAQAzMjNAAAAMYMzMzs02MzMAwAAAAYA",
				"MjZmZMmZkZmBziZmZgZMzYGzMzYYmZmx2DMzsNGAAAAAAAIgZmxGAAAAGMzMzMzWbzMzAAAAAAMA",
				"MjZmZMmZkZmBziZmZgZMzYGzMzYYmZmxmZmtxAAAAAAAABMzM2AAAAwgZmZmZ2abmZGAYAAAAMA",
			},
			["heroTrees"] = {
				["35"] = {
					["name"] = "Aldrachi Reaver",
					["slug"] = "aldrachi-reaver",
				},
				["124"] = {
					["name"] = "Annihilator",
					["slug"] = "annihilator",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 1, 62, nil, nil, nil, 6, 28, 9, 2, 13, 9, 1, 15, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 1, 656, 1, 147, 15, 3, 190, 14, 15, 109, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 1, 121, nil, nil, nil, 11, 26, 23, 10, 35, 21, 15, 20, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 1, 12, nil, nil, nil, 1, 6, 22 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 1, 63, nil, nil, nil, 6, 33, 9, 1, 15, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 1, 732, 1, 168, 15, 6, 204, 13, 2, 64, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 1, 159, nil, nil, nil, 20, 32, 22, 17, 36, 21, 1, 55, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 1, 12, nil, nil, nil, 21, 3, 23 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 1, 62, nil, nil, nil, 2, 15, 9, 3, 21, 7 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.9837, 723, 1, 197, 15, 3, 183, 13, 15, 128, 20 },
							{ 35, 0.0163, 12, nil, nil, nil, 4, 7, 17 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 1, 138, nil, nil, nil, 6, 30, 20, 15, 26, 20, 1, 44, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 1, 13, nil, nil, nil, 1, 9, 22 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 1, 94, nil, nil, nil, 1, 29, 9, 2, 17, 9, 3, 36, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.9969, 963, 6, 275, 15, 1, 223, 15, 2, 83, 12 },
							{ 35, 0.0031, 3, nil, nil, nil, 4, 3, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 1, 176, nil, nil, nil, 14, 64, 23, 15, 27, 21, 5, 25, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 1, 14, nil, nil, nil, 1, 10, 21 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 1, 65, nil, nil, nil, 3, 26, 9, 1, 24, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.9957, 696, 1, 190, 15, 6, 224, 14, 12, 81, 20 },
							{ 35, 0.0043, 3, nil, nil, nil, 4, 3, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 1, 133, nil, nil, nil, 19, 47, 22, 15, 18, 21, 5, 23, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 1, 11, nil, nil, nil, 5, 3, 23 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 1, 85, nil, nil, nil, 6, 34, 9, 1, 17, 9, 2, 14, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 1, 762, 3, 211, 14, 1, 181, 14, 16, 132, 21 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 1, 157, nil, nil, nil, 17, 27, 21, 15, 25, 20, 1, 45, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 1, 5, nil, nil, nil, 1, 5, 20 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 1, 66, nil, nil, nil, 6, 27, 9, 1, 20, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.9959, 733, 1, 175, 14, 3, 208, 13, 18, 98, 20 },
							{ 35, 0.0041, 3, nil, nil, nil, 4, 3, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 1, 99, nil, nil, nil, 15, 13, 20, 1, 28, 19, 5, 18, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 1, 9, nil, nil, nil, 15, 3, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 1, 74, nil, nil, nil, 6, 33, 9, 1, 20, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 1, 773, 1, 184, 15, 3, 231, 13, 2, 62, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 1, 123, nil, nil, nil, 13, 21, 21, 12, 20, 20, 1, 40, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 1, 11, nil, nil, nil, 1, 7, 20 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 0.9899, 685, 1, 158, 9, 2, 110, 9, 3, 252, 8 },
							{ 35, 0.0101, 7, nil, nil, nil, 4, 4, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.9944, 7146, 1, 1593, 15, 5, 832, 15, 6, 1793, 14 },
							{ 35, 0.0056, 40, nil, nil, nil, 7, 21, 16, 4, 19, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 1, 1601, 1, 425, 18, 8, 335, 23, 9, 277, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 1, 173, nil, nil, nil, 10, 74, 24, 11, 32, 23, 12, 43, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 21, nil, nil, nil, 30, 9, 273729 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 323, 22, 108, 237865, 1, 36, 250324, 24, 27, 235822 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 50, nil, nil, nil, 22, 24, 196766 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 52, nil, nil, nil, 22, 14, 279361, 3, 16, 268669 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 6, nil, nil, nil, 28, 3, 319734 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 21, nil, nil, nil, 30, 9, 273729 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 323, 22, 108, 237865, 1, 36, 250324, 24, 27, 235822 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 50, nil, nil, nil, 22, 24, 196766 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 52, nil, nil, nil, 22, 14, 279361, 3, 16, 268669 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 6, nil, nil, nil, 28, 3, 319734 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 27, nil, nil, nil, 24, 9, 286544, 22, 18, 266260 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 3, nil, nil, nil, 22, 3, 259831 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 4, nil, nil, nil, 24, 4, 288210 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 483, 22, 203, 224218, 3, 56, 236184, 24, 35, 238863 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 69, nil, nil, nil, 22, 35, 200587 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 77, nil, nil, nil, 22, 28, 261758 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 37, nil, nil, nil, 28, 10, 187331 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 3, nil, nil, nil, 28, 3, 231702 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 9, nil, nil, nil, 22, 6, 329919 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 416, 22, 177, 283726, 3, 46, 297142, 24, 39, 288295 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 62, nil, nil, nil, 22, 37, 260914 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 52, nil, nil, nil, 22, 18, 345222 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 33, nil, nil, nil, 22, 9, 252715 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 8, nil, nil, nil, 22, 5, 293236 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 50, nil, nil, nil, 24, 14, 425851, 22, 36, 431040 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 3, nil, nil, nil, 24, 3, 412730 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 7, nil, nil, nil, 29, 4, 470522 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 893, 22, 355, 329434, 1, 86, 342803, 3, 110, 333025 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 126, nil, nil, nil, 22, 59, 296988, 24, 17, 292380, 28, 14, 298544 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 157, nil, nil, nil, 22, 60, 359389, 3, 28, 363807, 24, 14, 363983 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 27, nil, nil, nil, 22, 12, 265744 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 5, nil, nil, nil, 22, 5, 235439 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 3, nil, nil, nil, 3, 3, 312415 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 34, nil, nil, nil, 22, 23, 264569 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 3, nil, nil, nil, 24, 3, 236888 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 7, nil, nil, nil, 24, 4, 290488 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 581, 22, 223, 227463, 24, 46, 237980, 3, 69, 239754 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 78, nil, nil, nil, 22, 41, 208675, 3, 13, 223608 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 70, nil, nil, nil, 22, 26, 279513 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 43, nil, nil, nil, 28, 14, 296696 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 6, nil, nil, nil, 28, 3, 225239 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 3, nil, nil, nil, 3, 3, 334695 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 31, nil, nil, nil, 22, 21, 262159 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 3, nil, nil, nil, 24, 3, 247765 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 583, 22, 221, 204168, 3, 75, 223675, 24, 60, 213755 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 82, 22, 52, 187595 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 84, nil, nil, nil, 22, 30, 243394, 3, 12, 236309 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 46, nil, nil, nil, 28, 13, 192901 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 5, nil, nil, nil, 28, 5, 184916 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 4, nil, nil, nil, 22, 4, 230218 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 60, nil, nil, nil, 24, 22, 256257, 22, 34, 256354 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 5, nil, nil, nil, 24, 5, 234752 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 9, nil, nil, nil, 24, 6, 264731 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.9966, 884, 22, 315, 220976, 3, 107, 230375, 24, 69, 221145 },
									{ 35, 0.0034, 3, nil, nil, nil, 27, 3, 218703 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 132, 22, 68, 206493, 24, 16, 196605, 3, 13, 219081 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 110, nil, nil, nil, 22, 40, 252581, 3, 23, 241489 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 47, nil, nil, nil, 28, 13, 210822 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 9, nil, nil, nil, 22, 5, 232351 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 35, nil, nil, nil, 24, 15, 566308, 22, 20, 551421 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 5, nil, nil, nil, 24, 5, 548486 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 859, 22, 377, 444069, 1, 70, 462141, 3, 102, 451892 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 102, nil, nil, nil, 22, 65, 429147, 24, 16, 427596 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 140, nil, nil, nil, 22, 70, 468596, 24, 16, 474857, 3, 19, 484467 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 22, nil, nil, nil, 22, 8, 368351 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 3, nil, nil, nil, 28, 3, 390218 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 42, nil, nil, nil, 24, 18, 247551, 22, 24, 238979 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 3, nil, nil, nil, 24, 3, 227411 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 6, nil, nil, nil, 26, 6, 242042 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 599, 22, 237, 198701, 24, 56, 200794, 3, 70, 213695 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 86, nil, nil, nil, 22, 55, 165955 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 86, nil, nil, nil, 22, 30, 227053 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 46, nil, nil, nil, 28, 12, 166170 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 3, nil, nil, nil, 22, 3, 120291 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 7, nil, nil, nil, 28, 4, 229602 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 378, nil, nil, nil, 24, 109, 253395, 22, 246, 239254, 25, 13, 240463 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 44, nil, nil, nil, 24, 25, 237042, 22, 19, 232295 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 75, nil, nil, nil, 24, 22, 268602, 26, 53, 262209 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.997, 5705, 22, 2168, 209353, 3, 655, 229184, 24, 460, 209024 },
									{ 35, 0.003, 17, nil, nil, nil, 27, 17, 212674 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 965, 22, 504, 195078, 24, 97, 189685, 3, 93, 206366 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 1089, 22, 398, 249855, 3, 140, 248504, 1, 78, 245139 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 345, nil, nil, nil, 28, 85, 169879, 22, 74, 204763, 2, 45, 234089 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 37, nil, nil, nil, 28, 17, 150848, 22, 15, 144292 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 80, nil, nil, nil, 22, 21, 227923, 28, 21, 228894, 3, 13, 310899 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.9941, 674, 22, 239, 240508, 1, 66, 249255, 3, 98, 254111 },
									{ 35, 0.0059, 4, nil, nil, nil, 23, 4, 285058 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 99, nil, nil, nil, 22, 48, 209316, 24, 17, 207467, 1, 16, 230769 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 77, nil, nil, nil, 1, 14, 267345, 22, 23, 264240, 3, 13, 266991 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 6, nil, nil, nil, 22, 6, 216320 },
								},
							},
						},
					},
					["all"] = {
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.9941, 674, 22, 239, 240508, 1, 66, 249255, 3, 98, 254111 },
									{ 35, 0.0059, 4, nil, nil, nil, 23, 4, 285058 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 99, nil, nil, nil, 22, 48, 209316, 24, 17, 207467, 1, 16, 230769 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 77, nil, nil, nil, 1, 14, 267345, 22, 23, 264240, 3, 13, 266991 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 6, nil, nil, nil, 22, 6, 216320 },
								},
							},
						},
					},
				},
			},
		},
		["1467"] = {
			["prefix"] = "CsbBAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"AjZwgZGmBGYMTjZmpZmZ2mZmZmZmZmZGwMzMzYmZZmZgBGD2glxox2AyMIYDzgZGM8AA",
				"AjZwMDzwMDMYMTzMzMNzM2mZmZmZmZmZGwMmxYmZbmZgBGD2glxox2AyMIYDDMzghHA",
				"gZMDmZYGmZgBjZaMzMNzM2mZmZmZmZmZGwMmxYmZZmZgBGD2glxox2AyMIYDDMzghHA",
				"AjZAMzwMwAjZaMzMNjZ2mxMzMzMzMzAmZmZGzMLzMDMwYwGsMGN2GQmBBbYGMzghB",
				"AzYMzMzMzwMwYGjZaMzMZMWGmZGGzMzAMzMGzMLzMDmBmxMwGYLYGmAbBLDzAMzMMA",
				"AjZwgZGmBGGjZaMzMNzMz2MzMzMzMzMzAmZmxYmZZmZgBGD2glxox2AyMIYDzgZGM8AA",
				"AjZwgZGmBGYMTjZmpZmZ2mZmZmZmZmZGwMzMzYmZbmZgBGD2glxox2AyMIYDzgZGM8AA",
				"AjZwMDzwMgBjZaMzMNzM2mZmZmZmZmZGwMmZGzMLzMDMwYwGsMGN2GQmBBbYgZGMjHA",
				"AjZwgZGmhHwMYMTjZmpZmZ2mZmZmZmZmZGgxMzYmZZmZgBGD2glxox2AyMIYDDMzghHA",
				"AjZwgZGmBmBjZaMzMNzMz2MzMzMzMzMzAmxMGzMLzMDMwYwGsMGN2GQmBBbYGMzghHA",
				"AjZAPgZGmBGGjZaMzMNjx2MmZmZmZmZGwMzMGzMbzMDMwYwGsMGN2GQmBBbYGMzghB",
				"AjZwgZGmBGzYMTjZmpZmZ2mZmZmZmZmZGgZmxYmZZmZgBGD2glxox2AyMIYDzgZGM8AA",
				"AjZwMDzwMDMYMTzMzMNzM2mZmZmZmZmZGwMmxYmZZmZgBGD2glxox2AyMIYDDMzghHA",
				"AjZGjxYGmBMYMTjZmpZM2GmZmZmZmZGwMmZGzMbzMDMwYwGsMGN2GQmBBbYgZGMjB",
				"AjZGmZYGmBMYMTjZmJjxyYmZGmZmZGwMmZGzMLzMDmBmxMwCYJYGmAbBLDDgZmZMA",
				"AjZgZYGmZgBjZamZmpZM2mxMzMzMzMzAmxMGzMLzMDMwYwGsMGN2GQmBBbYgZGMMA",
				"gZMzwMDzYmBMYMTjZmpZmx2MzMzMz8AzMzAmxMGzMLzMDMwYwGsMGN2GQmBBbYgZGM8AA",
				"AjZGmZYGzMDMMjZamZmJjxyYmZGmZmZGwMGDzMLzMDmBMmB2AbBzwEYLYZYAMzMMA",
				"AjZGmZYGmZghZMTzMzMZMWGzMzwMzMzAmxMYmZZmZwMwMmB2ALBzwEYLYZYAMzMMA",
				"AjZGmZYGmZgBjZaGzMZMWGzMzwMzMzAmxMzYmZZmZwMwMmB2AbBzwEYLYZYAMzMMA",
				"AjZGmZYGmZghZMTzYmJjxyYmZGmZmZGwMmxYmZZmZwMwMmB2ALBzwEYLYZYAMzMMA",
				"AjZgZYGzMgBjZamZmpZM2mxMzMzMzMzAmxMGzMLzMDMwYwGsMGN2GQmBBbYgZGMMA",
				"AjZGmZYGmZghZMTzMzMZMWGzMzwMzMzAmxMYmZbmZwMwMmB2ALBzwEYLYZYAMzMMA",
				"gZmZwMDGmBMYMTzYmJjxyMzMzwMzMzAmxMzYmZZmZwMwMmBWALBzwEYLYZYAMzMMA",
				"AjZwMDzwMgBjZamZmpZmx2MzMzMzMzMzAmxMzYmZZmZgBGD2glxox2AyMIYDDMzghHA",
				"AjZGjxYGmBMYMTjZmpZM2GmZmZmZmZGwMmZGzMLzMDMwYwGsMGN2GQmBBbYgZGMjB",
				"gZMDmZYGmZghZMTjZmpZmx2MzMzMzMzMzAmxMYmZZmZgBGD2glxox2AyMIYDDMzghHA",
				"AjZwMDzgZgBjZamZmpZmx2MzMzMzMzMzAmxMzYmZZmZgBGD2glxox2AyMIYDDMzghHA",
			},
			["heroTrees"] = {
				["36"] = {
					["name"] = "Scalecommander",
					["slug"] = "scalecommander",
				},
				["37"] = {
					["name"] = "Flameshaper",
					["slug"] = "flameshaper",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 36, 1, 30, nil, nil, nil, 10, 30, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 36, 1, 226, 1, 206, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 1, 39, nil, nil, nil, 6, 39, 19 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 36, 1, 26, nil, nil, nil, 9, 26, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 36, 1, 226, 1, 209, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 1, 31, nil, nil, nil, 1, 31, 18 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 36, 1, 21, nil, nil, nil, 1, 21, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 36, 1, 229, 1, 203, 15, 11, 13, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 1, 31, nil, nil, nil, 12, 31, 19 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 36, 1, 36, nil, nil, nil, 1, 36, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 36, 1, 222, 1, 208, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 1, 32, nil, nil, nil, 6, 32, 20 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 36, 1, 30, nil, nil, nil, 9, 30, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 36, 0.9871, 229, 1, 208, 13 },
							{ 37, 0.0129, 3, nil, nil, nil, 5, 3, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 1, 38, nil, nil, nil, 6, 38, 19 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 36, 1, 21, nil, nil, nil, 7, 21, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 36, 1, 201, 1, 184, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 1, 13, nil, nil, nil, 1, 13, 19 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 36, 1, 16, nil, nil, nil, 7, 16, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 36, 1, 210, 1, 189, 14, 8, 17, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 1, 22, nil, nil, nil, 6, 22, 19 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 36, 1, 25, nil, nil, nil, 1, 25, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 36, 1, 210, 1, 199, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 1, 31, nil, nil, nil, 1, 31, 18 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 36, 1, 291, 1, 250, 9, 2, 22, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 36, 0.9925, 2108, 1, 1777, 14, 3, 118, 22, 4, 44, 19 },
							{ 37, 0.0075, 16, nil, nil, nil, 5, 11, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 1, 344, 1, 328, 18 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 63, nil, nil, nil, 13, 63, 277918 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 11, nil, nil, nil, 13, 11, 243931 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 5, nil, nil, nil, 13, 5, 295477 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9898, 292, 8, 223, 223059, 1, 42, 227913, 14, 12, 296569 },
									{ 37, 0.0102, 3, nil, nil, nil, 15, 3, 301336 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 48, nil, nil, nil, 13, 39, 189320 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 46, nil, nil, nil, 8, 36, 223059 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 63, nil, nil, nil, 13, 63, 277918 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 11, nil, nil, nil, 13, 11, 243931 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 5, nil, nil, nil, 13, 5, 295477 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9898, 292, 8, 223, 223059, 1, 42, 227913, 14, 12, 296569 },
									{ 37, 0.0102, 3, nil, nil, nil, 15, 3, 301336 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 48, nil, nil, nil, 13, 39, 189320 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 46, nil, nil, nil, 8, 36, 223059 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.5, 34, nil, nil, nil, 13, 26, 279823 },
									{ 37, 0.5, 34, nil, nil, nil, 18, 13, 270011, 23, 14, 266212 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 3, nil, nil, nil, 18, 3, 264232 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 6, nil, nil, nil, 8, 6, 283845 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.8162, 382, 8, 286, 231579, 1, 35, 242162, 26, 27, 229267 },
									{ 37, 0.1838, 86, nil, nil, nil, 15, 36, 220982, 21, 26, 181392 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 0.7671, 56, nil, nil, nil, 8, 45, 206150 },
									{ 37, 0.2329, 17, nil, nil, nil, 15, 8, 208854 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 0.8873, 63, nil, nil, nil, 8, 49, 263075 },
									{ 37, 0.1127, 8, nil, nil, nil, 15, 8, 266765 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 45, nil, nil, nil, 8, 33, 226270 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 9, nil, nil, nil, 8, 9, 136892 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 8, nil, nil, nil, 8, 5, 260549 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 72, nil, nil, nil, 13, 72, 321096 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 6, nil, nil, nil, 27, 6, 286473 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 3, nil, nil, nil, 13, 3, 325787 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 448, 8, 387, 286027, 1, 31, 292375, 22, 13, 273411 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 92, nil, nil, nil, 8, 86, 268879 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 58, nil, nil, nil, 13, 55, 341789 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 36, nil, nil, nil, 8, 27, 269193 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 8, nil, nil, nil, 8, 8, 238230 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 3, nil, nil, nil, 13, 3, 311170 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 133, 13, 133, 435502 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 20, nil, nil, nil, 13, 20, 407752 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 12, nil, nil, nil, 13, 12, 456952 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.981, 670, 13, 559, 327508, 1, 58, 331160, 22, 20, 335455 },
									{ 37, 0.019, 13, nil, nil, nil, 20, 9, 291090 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 0.9545, 84, nil, nil, nil, 8, 78, 295460 },
									{ 37, 0.0455, 4, nil, nil, nil, 20, 4, 289301 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 121, nil, nil, nil, 8, 109, 360780 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.925, 37, nil, nil, nil, 13, 29, 257392 },
									{ 37, 0.075, 3, nil, nil, nil, 15, 3, 269003 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 6, nil, nil, nil, 28, 6, 212923 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9645, 136, nil, nil, nil, 13, 136, 281257 },
									{ 37, 0.0355, 5, nil, nil, nil, 20, 5, 303400 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 20, nil, nil, nil, 13, 20, 234119 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 19, nil, nil, nil, 13, 19, 289836 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9678, 601, 8, 478, 238955, 1, 55, 268897, 14, 21, 309681 },
									{ 37, 0.0322, 20, nil, nil, nil, 15, 7, 245375 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 86, nil, nil, nil, 13, 82, 200237 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 91, nil, nil, nil, 8, 67, 276601, 1, 17, 286648 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 51, nil, nil, nil, 8, 31, 267609, 1, 16, 326562 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 9, nil, nil, nil, 8, 9, 239455 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 115, nil, nil, nil, 13, 101, 270120, 16, 14, 258223 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 8, nil, nil, nil, 25, 8, 244300 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 17, nil, nil, nil, 13, 13, 275137 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9703, 620, 8, 499, 215854, 1, 49, 216849, 22, 27, 202122 },
									{ 37, 0.0297, 19, nil, nil, nil, 20, 7, 191187 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 95, nil, nil, nil, 8, 82, 201517 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 86, nil, nil, nil, 13, 81, 241545 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 52, nil, nil, nil, 8, 34, 212131 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 3, nil, nil, nil, 13, 3, 182327 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 6, nil, nil, nil, 8, 6, 238044 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9809, 257, 13, 257, 246684 },
									{ 37, 0.0191, 5, nil, nil, nil, 20, 5, 274494 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 35, nil, nil, nil, 13, 35, 229024 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 38, nil, nil, nil, 13, 38, 260470 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9712, 810, 13, 615, 220953, 1, 88, 224910, 14, 32, 261637 },
									{ 37, 0.0288, 24, nil, nil, nil, 20, 7, 205048 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 0.9315, 136, nil, nil, nil, 8, 121, 208143 },
									{ 37, 0.0685, 10, nil, nil, nil, 24, 6, 172387 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 124, nil, nil, nil, 13, 99, 245909, 1, 18, 263186 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 60, nil, nil, nil, 8, 37, 234440, 1, 20, 230404 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 9, nil, nil, nil, 13, 9, 138144 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 7, nil, nil, nil, 1, 4, 236305 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 165, 13, 162, 574440 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 29, nil, nil, nil, 13, 29, 543376 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 25, nil, nil, nil, 13, 25, 586599 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9945, 724, 8, 599, 445522, 1, 66, 440203, 14, 20, 471210 },
									{ 37, 0.0055, 4, nil, nil, nil, 15, 4, 551054 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 110, nil, nil, nil, 13, 100, 424661 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 119, nil, nil, nil, 8, 104, 479769 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.8966, 26, nil, nil, nil, 13, 22, 117231 },
									{ 37, 0.1034, 3, nil, nil, nil, 15, 3, 311475 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 5, nil, nil, nil, 13, 5, 109529 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 165, 13, 165, 247475 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 25, nil, nil, nil, 13, 25, 224834 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 26, nil, nil, nil, 13, 26, 258649 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 729, 8, 608, 194820, 1, 55, 187557, 22, 19, 205504 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 160, nil, nil, nil, 13, 149, 157166 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 98, nil, nil, nil, 8, 95, 224548 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 51, nil, nil, nil, 8, 37, 181013, 1, 14, 235169 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 15, nil, nil, nil, 8, 15, 127984 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9605, 1265, 13, 1212, 250468, 16, 19, 258329, 17, 16, 242402 },
									{ 37, 0.0395, 52, nil, nil, nil, 18, 28, 268763, 19, 15, 270599 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 0.987, 228, nil, nil, nil, 13, 225, 229062 },
									{ 37, 0.013, 3, nil, nil, nil, 18, 3, 264232 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 218, 13, 214, 263503 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9618, 5438, 8, 4278, 208268, 1, 515, 210826, 14, 196, 264330 },
									{ 37, 0.0382, 216, nil, nil, nil, 15, 64, 220341, 20, 46, 192162, 21, 56, 181392 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 0.9517, 1044, 13, 918, 193483, 1, 73, 187185, 22, 17, 189518 },
									{ 37, 0.0483, 53, nil, nil, nil, 20, 21, 192162, 23, 12, 195404 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 0.9799, 1022, 13, 821, 244532, 1, 95, 258491, 14, 35, 250908 },
									{ 37, 0.0201, 21, nil, nil, nil, 15, 12, 264605 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9734, 403, nil, nil, nil, 8, 266, 184579, 1, 95, 207844, 22, 23, 125595 },
									{ 37, 0.0266, 11, nil, nil, nil, 15, 11, 205402 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 110, nil, nil, nil, 13, 91, 112766 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 81, nil, nil, nil, 8, 41, 240443, 1, 32, 231838 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 15, nil, nil, nil, 13, 15, 290657 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 4, nil, nil, nil, 13, 4, 260315 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 5, nil, nil, nil, 13, 5, 292198 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9848, 585, 13, 476, 235185, 1, 43, 232282, 14, 26, 255183 },
									{ 37, 0.0152, 9, nil, nil, nil, 15, 6, 259728 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 112, nil, nil, nil, 8, 103, 205366 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 83, nil, nil, nil, 8, 67, 263544 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 16, nil, nil, nil, 8, 10, 233611 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 15, nil, nil, nil, 13, 15, 290657 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 4, nil, nil, nil, 13, 4, 260315 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 5, nil, nil, nil, 13, 5, 292198 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 36, 0.9848, 585, 13, 476, 235185, 1, 43, 232282, 14, 26, 255183 },
									{ 37, 0.0152, 9, nil, nil, nil, 15, 6, 259728 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 36, 1, 112, nil, nil, nil, 8, 103, 205366 },
								},
							},
							["median"] = {
								["all"] = {
									{ 36, 1, 83, nil, nil, nil, 8, 67, 263544 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 36, 1, 16, nil, nil, nil, 8, 10, 233611 },
								},
							},
						},
					},
				},
			},
		},
		["1468"] = {
			["prefix"] = "CwbBAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"mZmZ2WmZGDjxsZGw2wAAAzYmZmZMMTMmBAAAMzMTGzMzMGzAAjZgFwGYGmQ2YsZYGgZGGA",
				"mZmZsMmxwYmZzMgthBAAmxMmZGDzEzMDAAAYmZmMmZGzyYGAYMDsA2AzwEymZsZYGgZGGA",
				"mZmZ2WmZGDjxsZGw2wAAAzYGzMjhZiZmBAAAMzMTGzMjxMzAAjZgFwCYGmQ2YsZYAMzMGA",
				"mZmZsMmxwYmZzMgthBAAmxMmZGDzEzMDAAAYmZmMMzYWmZGAYMDsA2AzwEymZsZYAMzMGA",
				"egZmZ2WGYYmxsZGjx2wAAAzYmZmZMMTMmBAAA2mZmJjZmZGjZAAYMjNWgBmRDNMsAzMzAwA",
				"mZmZsMmxwYmZzMgthBAAmxMmZmZYmYmZAAAAzMzkxMzYWGzAAjZgFwGYGmQ2MjNDDgZGGA",
				"mZmZ2WmZGDjxsZGw2wAAAzYGzghZyMzMAAAgZmZyYmZmxYGAYMDsA2AzwEyGjNDzAMzwA",
				"mZmZsMmxwYmZzMgthBAAmxMmZGDz0YmZAAAAzMzkhZGzyYGAYMDsA2AzwEymZsZYGgZGGA",
				"mZmZsMmxwYmZzMgthBAAmZmxMzYYmYmZAAAAzMzkxMzYWGzAAjZgFwGYGmQ2MjNDDgZGGA",
				"mZmZ2WmZGDjxsZGw2wAAAzYmZmZMMTMmBAAAMzMTGzMzMGzAAjZgFwCYGmQ2YsZYGgZGGA",
				"mZmZ2WmZGDjxsZGw2wAAAzYGzMjhZixMAAAgZmZaGzMzMGzAAjZgFwGYGmQ2YsZYGgZGGA",
				"mZmZsMmxwYmZzMgthBAAMmxMzMDzEzMDAAAYmZmMmZGzyYGAYMDsA2AzwEymZsZYGgZGGA",
				"mZmZsMmxwYmZzMgthBAAmxMmxYYmYmZAAAAzMz0MmZGzyYGAYMDsA2AzwEymZsZYGgZGGA",
				"mZmZsMmxwYmZzMgthBAAmxMmBDzkZmZAAAAzMzkxMzYWmZGAYMDsA2AzwEymZsZYAMzMGA",
				"mZmZsMmxwYmZzMgthBAAmxMmxYYmGzMDAAAYmZmmxMzYMmBAGzALgNwMMhsZGbGmBYmhB",
				"YmZwMjBzY2MMzMbzAAAjZmZMDGzIMDAAAwMzIGzMzsMzMAYGzALgFwMMhsZYzwAYmZMA",
				"MzMDmZMYGzmhZmZbAAAMjZMYGzIzMDAAAwMzMZmZmxsMzMAYGzALgFwMMhsZYzwAYmZMA",
				"YmZwMjBzY2MMzMbzYAAgZMjZwYGNmZAAAAmZGZGzMmlZmBAzYGYDsAmhJkNDbGGAzMjB",
				"YmZwMjBzY2mhxMbzYAAgZMjZMGzIMDAAAwMzIzMzMzsMzAAzYGYDsAmhJkNDbGGAzMjB",
				"GzMz22gZMzMzsBGz2MGAAYmZGzwMzMyMGAAAgZmRGzMzMLjZAAYMjFWgBmRDNgFYMzAwA",
				"YmZwMjBzY2mhxMbzYAAgZMjZwYGNmZAAAAmZGZGzMmlZmBAzYGYDsAmhJkNDbGGAzMjB",
				"MzMDmZMYGzmhZmZbYAAgZMjZwYGNmZAAAAmZGZGzMmlZmBAzYGYDsAmhJkNDbGGAzMjB",
				"MzMDmZMYGzmhZmZbYAAgZMj5BYGzIzMDAAAwMzIzYmxsMzMAYGzALgFwMMhsZYzwAYmZMA",
				"YmZ2WmHADzMmNjZmZWmxAAAzYGDmxMyMzAAAAMzMTmxMjZbmZAwAjZsxCMwMaoBsAjZGgxA",
				"MzMDmZMYGzmZMmZbAAAMjZMwYmJzMzAAAAmZmJzMzMmlxMAYGzALgFwMMhsZYzwAYmZMA",
				"MzMDmZMYGzmhZmZbYAAgZMj5BYGzIzMDAAAwMzIzYmxsNzMAYGzALgFwMMhsZYzwAYmZMA",
				"YmZwMjBzY2MMzMbzYAAgZmZMjxYGhZAAAAmZGZGzMmlZmBAzYGYBsAmhJkNDbGGAzMjB",
				"YmZwMjBzY2MMzMbzYAAgZmZMjxYGhZAAAAmZGZGzMmlZmBAzYGYDsAmhJkNDbGGAzMjB",
				"MzMDmZMYGzmhZmZbYAAgZMjZwYGNmZAAAAmZGZGzMmlZmBAzYGYBsAmhJkNDbGGAzMjB",
				"YmZwMjBzY2mhxMbzYAAgZMjZwYGNmZAAAAmZGZGzMmtZmBAzYGYDsAmhJkNDbGGAzMjB",
				"MzMDmZMYmZ2MMzMbPADAAMjZMjxYGhZAAAAmZGZGzMPwsMzMAYGzALgFwMMhsBbGGAzMjB",
			},
			["heroTrees"] = {
				["37"] = {
					["name"] = "Flameshaper",
					["slug"] = "flameshaper",
				},
				["38"] = {
					["name"] = "Chronowarden",
					["slug"] = "chronowarden",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 37, 1, 39, nil, nil, nil, 11, 25, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 37, 1, 220, 1, 129, 12, 4, 73, 18, 3, 15, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 37, 1, 27, nil, nil, nil, 11, 12, 21, 9, 15, 20 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 37, 1, 32, nil, nil, nil, 11, 23, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 37, 1, 262, 1, 158, 12, 14, 75, 20, 3, 17, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 37, 1, 32, nil, nil, nil, 2, 16, 21, 1, 16, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 37, 1, 3, nil, nil, nil, 2, 3, 21 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 37, 1, 47, nil, nil, nil, 1, 33, 9, 4, 14, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 37, 1, 259, 1, 129, 12, 15, 104, 20 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 37, 1, 32, nil, nil, nil, 9, 24, 21 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 37, 1, 44, nil, nil, nil, 1, 26, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 37, 1, 297, 1, 170, 13, 9, 89, 21, 3, 20, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 37, 1, 24, nil, nil, nil, 2, 9, 20, 1, 15, 16 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 37, 1, 3, nil, nil, nil, 2, 3, 21 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 37, 1, 33, nil, nil, nil, 4, 7, 9, 1, 26, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 37, 1, 223, 1, 118, 12, 13, 82, 22, 3, 15, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 37, 1, 12, nil, nil, nil, 4, 4, 19 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 37, 1, 36, nil, nil, nil, 2, 9, 9, 1, 19, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 37, 1, 262, 1, 136, 14, 4, 93, 20, 10, 17, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 37, 1, 54, nil, nil, nil, 4, 31, 21, 11, 23, 19 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 37, 1, 4, nil, nil, nil, 4, 4, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 37, 1, 42, nil, nil, nil, 1, 31, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 37, 1, 216, 1, 120, 13, 12, 75, 20, 10, 15, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 37, 1, 22, nil, nil, nil, 4, 12, 21 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 37, 1, 26, nil, nil, nil, 8, 7, 9, 1, 15, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 37, 1, 275, 1, 156, 12, 9, 84, 21, 3, 19, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 37, 1, 26, nil, nil, nil, 4, 12, 20, 1, 14, 16 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 37, 1, 373, 1, 222, 9, 2, 97, 9, 3, 43, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 37, 0.9949, 2521, 4, 823, 16, 1, 1305, 13 },
							{ 38, 0.0051, 13, nil, nil, nil, 5, 13, 10 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 37, 1, 326, nil, nil, nil, 6, 194, 23, 7, 128, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 37, 1, 41, nil, nil, nil, 4, 41, 22 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 41, nil, nil, nil, 17, 23, 283924 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 3, nil, nil, nil, 17, 3, 255130 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 366, 17, 193, 251637, 18, 66, 220845, 1, 28, 246638 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 63, nil, nil, nil, 18, 17, 182543, 17, 33, 199827 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 47, nil, nil, nil, 17, 38, 217765 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 41, nil, nil, nil, 17, 23, 283924 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 3, nil, nil, nil, 17, 3, 255130 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 366, 17, 193, 251637, 18, 66, 220845, 1, 28, 246638 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 63, nil, nil, nil, 18, 17, 182543, 17, 33, 199827 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 47, nil, nil, nil, 17, 38, 217765 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 105, nil, nil, nil, 17, 40, 279924, 22, 13, 256929, 21, 19, 279766 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 12, nil, nil, nil, 22, 4, 250645 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 11, nil, nil, nil, 22, 4, 278608 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.995, 601, 17, 341, 222926, 18, 105, 234103, 19, 28, 248578 },
									{ 38, 0.005, 3, nil, nil, nil, 24, 3, 256857 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 90, nil, nil, nil, 17, 75, 204699 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 87, nil, nil, nil, 17, 56, 262531, 18, 21, 249732 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 45, nil, nil, nil, 26, 41, 282375 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 9, nil, nil, nil, 26, 9, 268173 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 55, nil, nil, nil, 17, 19, 331448 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 6, nil, nil, nil, 22, 3, 272611 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 8, nil, nil, nil, 17, 5, 334286 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.9944, 530, 17, 282, 284685, 18, 108, 298891, 25, 18, 290627 },
									{ 38, 0.0056, 3, nil, nil, nil, 24, 3, 340841 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 90, nil, nil, nil, 17, 52, 261674, 28, 22, 267054 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 82, nil, nil, nil, 17, 57, 341275, 18, 17, 345545 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 33, nil, nil, nil, 26, 30, 333476 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 5, nil, nil, nil, 17, 5, 201745 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 5, nil, nil, nil, 26, 5, 290269 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 352, nil, nil, nil, 27, 48, 583859, 17, 123, 432318, 22, 46, 421246 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 44, nil, nil, nil, 29, 24, 407434 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 39, nil, nil, nil, 17, 20, 451824 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 957, 17, 493, 329503, 18, 199, 327778, 21, 46, 329255 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 132, nil, nil, nil, 17, 82, 288941, 18, 27, 292536 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 167, nil, nil, nil, 17, 100, 362143, 18, 38, 358298 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 37, nil, nil, nil, 17, 34, 288061 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 7, nil, nil, nil, 26, 7, 255109 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 5, nil, nil, nil, 26, 5, 310015 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 127, nil, nil, nil, 17, 50, 278416, 21, 22, 282050, 22, 18, 237126 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 14, nil, nil, nil, 22, 6, 233117 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 7, nil, nil, nil, 17, 7, 283467 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.9951, 806, 17, 457, 233066, 18, 145, 234291, 19, 46, 229239 },
									{ 38, 0.0049, 4, nil, nil, nil, 24, 4, 269576 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 125, nil, nil, nil, 17, 91, 213552, 18, 20, 199572 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 128, nil, nil, nil, 17, 81, 277042, 18, 27, 271139, 19, 14, 257545 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.9273, 51, nil, nil, nil, 26, 40, 328265 },
									{ 38, 0.0727, 4, nil, nil, nil, 24, 4, 310162 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 3, nil, nil, nil, 17, 3, 274546 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 5, nil, nil, nil, 26, 5, 335256 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 130, nil, nil, nil, 17, 50, 269060, 21, 24, 271595, 22, 17, 258326 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 15, nil, nil, nil, 21, 8, 252147 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 17, nil, nil, nil, 21, 4, 273320 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.995, 799, 17, 463, 211796, 18, 138, 213871, 19, 47, 201624 },
									{ 38, 0.005, 4, nil, nil, nil, 24, 4, 230815 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 111, 17, 81, 192976 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 129, nil, nil, nil, 17, 79, 234807, 18, 30, 224962, 19, 13, 242374 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.9434, 50, nil, nil, nil, 26, 45, 220866 },
									{ 38, 0.0566, 3, nil, nil, nil, 24, 3, 232334 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 4, nil, nil, nil, 17, 4, 166679 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 5, nil, nil, nil, 26, 5, 232454 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 349, nil, nil, nil, 17, 126, 249809, 27, 49, 284699, 21, 44, 254831 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 43, nil, nil, nil, 23, 17, 212989 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 48, nil, nil, nil, 17, 18, 268122, 27, 12, 281239, 21, 12, 265562 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.9939, 1136, 17, 650, 222905, 18, 207, 220556, 19, 57, 217436 },
									{ 38, 0.0061, 7, nil, nil, nil, 24, 4, 260453 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 165, 17, 118, 205474, 18, 21, 204048 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 184, 17, 123, 245087, 18, 29, 252322, 19, 16, 234558 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.9388, 46, nil, nil, nil, 26, 40, 264383 },
									{ 38, 0.0612, 3, nil, nil, nil, 24, 3, 278552 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 4, nil, nil, nil, 17, 4, 143939 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 4, nil, nil, nil, 17, 4, 223865 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 355, nil, nil, nil, 30, 113, 589944, 17, 94, 570406, 31, 23, 548878 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 58, nil, nil, nil, 29, 17, 537903, 19, 14, 533180 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 52, nil, nil, nil, 30, 30, 590014 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.9971, 1033, 17, 477, 445834, 18, 277, 448584, 21, 52, 445420 },
									{ 38, 0.0029, 3, nil, nil, nil, 24, 3, 467249 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 128, nil, nil, nil, 17, 63, 431284, 18, 43, 401566 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 176, nil, nil, nil, 17, 104, 472418, 18, 36, 479453, 21, 12, 473164 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 32, nil, nil, nil, 17, 32, 349279 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 6, nil, nil, nil, 17, 6, 371600 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 179, nil, nil, nil, 17, 72, 250676, 21, 27, 261057, 18, 13, 213399 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 34, nil, nil, nil, 22, 6, 222589 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 14, nil, nil, nil, 17, 10, 256383 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.9952, 821, 17, 461, 203614, 18, 157, 200537, 1, 34, 211282 },
									{ 38, 0.0048, 4, nil, nil, nil, 24, 4, 217353 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 155, nil, nil, nil, 17, 78, 172581, 28, 27, 172549, 25, 15, 159790 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 151, 17, 111, 225015, 18, 24, 224578, 19, 12, 225721 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 50, nil, nil, nil, 26, 46, 242045 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 7, nil, nil, nil, 26, 7, 204581 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 2135, 17, 695, 255127, 21, 319, 260060, 22, 244, 234685 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 349, nil, nil, nil, 22, 49, 227234, 23, 111, 217874, 19, 60, 222503 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 346, nil, nil, nil, 17, 123, 264751, 21, 75, 269227, 22, 34, 264838 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.9948, 7249, 17, 3746, 208354, 1, 260, 229056, 18, 1507, 205615 },
									{ 38, 0.0052, 38, nil, nil, nil, 24, 27, 221313 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 1326, 17, 690, 195739, 18, 260, 190534, 25, 53, 159790 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 0.9939, 1293, 17, 744, 236844, 18, 251, 238489, 19, 92, 231920 },
									{ 38, 0.0061, 8, nil, nil, nil, 24, 8, 242346 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.9524, 360, nil, nil, nil, 26, 316, 224168, 18, 33, 224926 },
									{ 38, 0.0476, 18, nil, nil, nil, 24, 18, 234916 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 49, nil, nil, nil, 17, 46, 176704 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 0.9667, 87, nil, nil, nil, 26, 78, 238927 },
									{ 38, 0.0333, 3, nil, nil, nil, 24, 3, 265960 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 31, nil, nil, nil, 16, 11, 375249 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 4, nil, nil, nil, 16, 4, 372254 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.9965, 861, 17, 415, 249929, 18, 248, 251990, 19, 34, 246926 },
									{ 38, 0.0035, 3, nil, nil, nil, 20, 3, 263791 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 109, nil, nil, nil, 18, 35, 202507, 17, 62, 220975 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 133, nil, nil, nil, 17, 75, 263114, 18, 39, 264086 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 14, nil, nil, nil, 17, 11, 194988 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 3, nil, nil, nil, 18, 3, 235424 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 31, nil, nil, nil, 16, 11, 375249 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 4, nil, nil, nil, 16, 4, 372254 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 37, 0.9965, 861, 17, 415, 249929, 18, 248, 251990, 19, 34, 246926 },
									{ 38, 0.0035, 3, nil, nil, nil, 20, 3, 263791 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 37, 1, 109, nil, nil, nil, 18, 35, 202507, 17, 62, 220975 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 133, nil, nil, nil, 17, 75, 263114, 18, 39, 264086 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 37, 1, 14, nil, nil, nil, 17, 11, 194988 },
								},
							},
							["median"] = {
								["all"] = {
									{ 37, 1, 3, nil, nil, nil, 18, 3, 235424 },
								},
							},
						},
					},
				},
			},
		},
		["1473"] = {
			["prefix"] = "CEcBAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"MMzMbzMzMzyMYmlZYmxMAAAAAAAAwM8AmBjpGzMzAAAAgZmZMmZWGzMwMbGYMjFWIDMDDNiFwMzMAwA",
				"MMzMbzMzMzyAzsMjxMmBAAAAAAAAmhZGYM1YmZGAAAAMzMjxMz2YmBmZzYwCsMGN2GAzExGGzgZGAD",
				"MMzYbmZmZWGYmlZMmxMbAAAAAwAAAzwYGjxUjZmZAAAAgxMGzMLjZGYmNjBbwyY0YZAMTEbYMwMDgB",
				"MMzYbmZmZWGYmlZMmxMbAAAAAAAAYGGzYMmaMzMDAAAAMmxYmZZMzAzsZgxMWYhMwMM0IWwYmZGAYA",
				"MMzMbzMzMzyAzsMjxMmBAAAAAAAAmhxMYM1YmZGAAAAYmZMmZWGzMwMbGYMjFWIDMDDNiFMmZmBAG",
				"MMzMbzMzMzyMYmlZYmxMAAAAAAAAwMMmZGjpGzMzAAAAAjZMmZWGzMwMbGYMjFWIDMDDNiFwYmBAG",
				"MMzYbmZmZWGYmlZMmxMbAAAAAwAAAzwYeAjxUjZmZAAAAwMmxYmZZMzAzsZMYDWGjGLDgZiYDjBmZAM",
				"MMzMbjZmxyMYmtZMzMmBAAAAAAAAmhHYGYM1YmZGAAAAMzMjxMz2YmBmZzYwCsMGN2GAzExGGzgZGMYA",
				"MMzYbmZmZWGYmlZMmxMbAAAAAAAAYGYmZMmaMzMDAAAAMzMGzMLjZGYmNDMmxCLkBmhhGxCGzMzAAD",
				"MMzYbmZmxyAzsMjZmxMbAAAAAwAAAzwDYGMmaMzMDAAAAMzMGzMLjZGYmNDMmxCLkBmhhGxCGzMzAAD",
				"MMzMbzMzMzyMYmlZYmxMAAAAAAAAwMwMzYM1YmZGAAAAYmZMmZWGzMwMbGYMjFWIDMDDNiFwMzMAwA",
				"MMzYbmZmZWGYmlZMmxMbAAAAAwAAAGGzYMmaMzMDAAAAMzMGzMLjZGYmNjBbwyY0YZAMTEbYMwMDgB",
				"MMzMbzMzMzyAzsMjxMmBAAAAAAAAmhZGYM1YmZGAAAAMzMjxMzyYmBmZzYwCsMGN2GAzExGGzgZGAD",
				"MMzYbmZmZWGYmlZMmxMbAAAAAAAAYGeAzgxUjZmZAAAAwMzMGzMLjZGYmNDMmxCLkBmhhGxCGzMzAAD",
				"MMzYbmZmZWGMzsMjxMmBAAAAAAAAzMMzAjpGzMzAAAAgZMjxMzyYmBmZzAjZswCZgZYoRsgxMzMAwA",
				"MMzYbmZmZWGYmlZMmxMbAAAAAwAAAzwYGMmaMzMDAAAAMzMGzMLjZGYmNjBbwyY0YZAMTEbYMwMDgB",
				"MMzMbzMzMzyMYmlZYmxMAAAAAAAAwMMmBjpGzMzAAAAgZMjxMzyYmBmZzAjZswCZgZYoRsAmZmBAG",
				"MMzYbmZmZWGYmlZMmxMbAAAAAAAAwwYmZMmaMzMDAAAAMzMGzMLjZGYmNjBbwyY0YZAMTEbYMwMDgB",
				"MMzMbzMzMzyMYmlZYmxMAAAAAAAAwMMmHwYM1YmZGAAAAYmZMmZWGzMwMbGYMjFWIDMDDNiFwMzMAwA",
				"MMzYbmZmZWGYmlZMmxMbAAAAAAAAYGGzMjxUjZmZAAAAgxMGzMLjZGYmNjBbwyY0YZAMTEbYMwMDgB",
				"MMzYbmZmZWGYmlZMmxMbAAAAAwAAAzwDYGMmaMzMDAAAAmxMGzMLjZGYmNjBbwyY0YZAMTEbYMDmZAM",
				"MmZmZbmZmxyAzsMjxwMAAAAAAAAYmBmBjHoGzMzAAAAgZmZmxMzyYmBmZzYwCsMGN2GAzExGmZGMzAYA",
				"MMzMbzMzMzyAzsMjxMmBAAAAAAAAmhHwMYM1YmZGAAAAMzMjxMzyYmBmZzAjZswCZgZYoRsgxMzMAwA",
				"MMzMbzMzgBzMLzMzMjZAAAAAAAAgZGMDmZqxMzMAAAAYGzMjZmlxMDMziBGzYhFyAzwQjYBjxMDAM",
				"MMzMbzMzgZYmZZGzMjZ2AAAAAAAAYmhxMYM1YmZGAAAAMjZMmZWGzMwMMwYGLsQGYGGaELYMmZAgB",
				"MMzMbzMzgBzMLzMzMjZAAAAAAAAgZYMDGTNzMzMAAAAYGzYMzsMmZgZWMwYGLsQGYGGaELYMmZAgB",
				"MMzMbzMzgBzMLzYmZMzGAAAAAAAAzMMmBjpGzMzAAAAgZMjxMz2YmBmZxAjZswCZgZYoRsgxYmBAG",
				"MmZmZbmZGMYmZZmZMjZAAAAAAAAgZGjZwYqxMzMAAAAYGzYMzsMmZgZYgxMWYhMwMM0IWwMjZGAYA",
				"MMzMbzMzgBzMLzMzMjZAAAAAAAAwMzADGTNzMzMAAAAYGzMjZmlxMDMziBGzYhFyAzwQjYBjxMDAM",
				"MmxMbzMzMWGYmlZmxMmBAAAAAMAAwMDMMjpmZmZGAAAAMjZMmZWGzMwMMwYGLsQGYGGaELYmxMDAM",
				"MmZmZbmZmxyAzsMjxwMAAAAAAAAYmBmBjHoGzMzAAAAgZmZmxMz2YmBmZzYwCsMGN2GAzExGmZGMzAYA",
				"MmxMbzMzgBzMLzMjZMzGAAAAAAAAmZMmBjpGzMzAAAAgZMjxMzyYmBmhBGzYhFyAzwQjYBzMmZAgB",
				"MMzMbzMzgBzMLzMzMjZAAAAAAAAwMDjZwYqxMzMAAAAYGzYMzsMmZgZWMwYGLsQGYGGaELYMmZAgB",
				"MmZmZbmZmxyAzsMjxwMAAAAAgBAAzMDMYM1YmZGAAAAMjZmxMzyYmBmZzYwCsMGN2GAzExGmZgZGAD",
				"MMmZbmZmxyMYmlZmZmxMAAAAAgBAAzMDMMjpGzMzAAAAgZMjxMzyYmBmhBGzYhFyAzwQjYBjxMDAM",
				"MmxMbzMzMWGYmlZmxMmBAAAAAAAAmZMmBjpGzMzAAAAgZMjxMzyYmBmhBGzYhFyAzwQjYBzMmZAgB",
				"wMzMbzMzgBzMLzMjZMDAAAAAAAAMzYMDGTNmZmBAAAAzYGjZmlxMDMjZgxMWYhMwMM0IWwMjZGAYA",
				"wMzMbzMzgBzMLzMjZMDAAAAAYAAgZYMDGTNmZmBAAAAzYGjZmlxMDMjZgxMWYhMwMM0IWwMjZGAYA",
				"MMzMbzMzgZYmZZmZmZMDAAAAAAAAMzgZwMTNmZmBAAAAzYmZMzsMmZgZYgxMWYhMwMM0IWwYMzAAD",
				"MMzMbzMzgBzMLzYmZMzGAAAAAAAAmZ8AmBjpmZmZGAAAAMjZMmZWGzMwMLGYMjFWIDMDDNiFMGzMAwA",
				"MMzMbzMzgBzMLzMzMjZAAAAAAAAgZGPgZwYqZmZmBAAAAzYGjZmlxMDMziBGzYhFyAzwQjYBjxMDAM",
				"MMzMbzMzgBzMLzMzMjZAAAAAAAAgZGjZwYqxMzMAAAAYGzYMzsMmZgZWMwYGLsQGYGGaELYMmZAgB",
				"gZmZbmZGMYmZZmZmZMDAAAAAAAAMzYMDGTNmZmBAAAAzYGjZmlxMDMzyMwYGLsQGYGGaELYMmZAgB",
				"MMzMbzMzgBzMLzYmZMzGAAAAAAAAzMMmBjpGzMzAAAAgZMjxMzyYmBmZxAjZswCZgZYoRsgxYmBAG",
				"MmZmZbmZGMYmZZGjZMzGAAAAAAAAmZ8AmBjpGzMzAAAAgZMzMmZWGzMwMMwYGLsQGYGGaELYmxMDAM",
			},
			["heroTrees"] = {
				["36"] = {
					["name"] = "Scalecommander",
					["slug"] = "scalecommander",
				},
				["38"] = {
					["name"] = "Chronowarden",
					["slug"] = "chronowarden",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 38, 1, 3, nil, nil, nil, 1, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 38, 0.5392, 110, nil, nil, nil, 14, 25, 20, 1, 66, 15, 15, 14, 12 },
							{ 36, 0.4608, 94, nil, nil, nil, 3, 47, 19, 2, 34, 14, 22, 13, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 0.5, 9, nil, nil, nil, 3, 5, 19 },
							{ 38, 0.5, 9, nil, nil, nil, 14, 3, 22 },
						},
					},
				},
				["9527"] = {
					["10-99"] = {
						["all"] = {
							{ 38, 0.5622, 122, nil, nil, nil, 14, 32, 20, 1, 52, 15 },
							{ 36, 0.4378, 95, nil, nil, nil, 3, 47, 18, 2, 48, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 38, 0.5185, 14, nil, nil, nil, 14, 3, 22 },
							{ 36, 0.4815, 13, nil, nil, nil, 3, 9, 19 },
						},
					},
				},
				["14063"] = {
					["10-99"] = {
						["all"] = {
							{ 38, 0.6147, 134, nil, nil, nil, 23, 4, 20, 11, 61, 19, 14, 32, 18 },
							{ 36, 0.3853, 84, nil, nil, nil, 3, 34, 17, 13, 41, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 0.65, 13, nil, nil, nil, 3, 8, 21 },
							{ 38, 0.35, 7, nil, nil, nil, 1, 7, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 36, 1, 3, nil, nil, nil, 3, 3, 22 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 36, 1, 4, nil, nil, nil, 2, 4, 6 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 38, 0.5223, 117, nil, nil, nil, 14, 26, 20, 17, 68, 14, 15, 20, 12 },
							{ 36, 0.4777, 107, nil, nil, nil, 3, 44, 19, 2, 47, 13 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 0.6667, 12, nil, nil, nil, 18, 9, 22 },
							{ 38, 0.3333, 6, nil, nil, nil, 1, 6, 20 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 36, 1, 3, nil, nil, nil, 3, 3, 23 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 36, 1, 3, nil, nil, nil, 3, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 38, 0.6047, 104, nil, nil, nil, 14, 31, 22, 17, 47, 13, 15, 13, 13 },
							{ 36, 0.3953, 68, nil, nil, nil, 16, 32, 23, 2, 36, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 36, 1, 3, nil, nil, nil, 2, 3, 16 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 38, 0.5, 3, nil, nil, nil, 17, 3, 8 },
							{ 36, 0.5, 3, nil, nil, nil, 2, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 38, 0.5779, 115, nil, nil, nil, 14, 23, 18, 1, 58, 15 },
							{ 36, 0.4221, 84, nil, nil, nil, 3, 45, 19, 2, 39, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 38, 0.5333, 16, nil, nil, nil, 14, 6, 21 },
							{ 36, 0.4667, 14, nil, nil, nil, 3, 10, 20 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 36, 0.625, 5, nil, nil, nil, 2, 5, 8 },
							{ 38, 0.375, 3, nil, nil, nil, 19, 3, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 38, 0.5909, 117, nil, nil, nil, 10, 3, 21, 14, 29, 19, 11, 63, 16 },
							{ 36, 0.4091, 81, nil, nil, nil, 20, 39, 20, 2, 34, 12 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 38, 0.7647, 13, nil, nil, nil, 14, 7, 21 },
							{ 36, 0.2353, 4, nil, nil, nil, 21, 4, 17 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 38, 0.6, 6, nil, nil, nil, 1, 6, 9 },
							{ 36, 0.4, 4, nil, nil, nil, 2, 4, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 38, 0.5567, 113, nil, nil, nil, 14, 27, 20, 1, 55, 15, 15, 17, 14 },
							{ 36, 0.4433, 90, nil, nil, nil, 16, 39, 19, 2, 48, 14 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 38, 0.6154, 16, nil, nil, nil, 10, 4, 17 },
							{ 36, 0.3846, 10, nil, nil, nil, 3, 5, 19 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 38, 0.541, 66, nil, nil, nil, 1, 37, 9 },
							{ 36, 0.459, 56, nil, nil, nil, 2, 27, 9, 3, 26, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 38, 0.5611, 1102, nil, nil, nil, 4, 270, 21, 5, 51, 20, 6, 486, 19 },
							{ 36, 0.4389, 862, 2, 327, 13, 7, 402, 22, 8, 15, 18 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 38, 0.6108, 204, nil, nil, nil, 9, 67, 21, 10, 15, 21, 11, 93, 19 },
							{ 36, 0.3892, 130, nil, nil, nil, 12, 96, 23, 13, 34, 18 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 36, 0.6875, 11, nil, nil, nil, 3, 11, 21 },
							{ 38, 0.3125, 5, nil, nil, nil, 4, 5, 21 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 40, nil, nil, nil, 24, 15, 281690 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 3, nil, nil, nil, 38, 3, 279061 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9152, 259, 25, 90, 238010, 26, 55, 235546, 30, 16, 195676 },
									{ 36, 0.0848, 24, nil, nil, nil, 2, 11, 248743 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 39, nil, nil, nil, 25, 14, 204819 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 0.9268, 38, nil, nil, nil, 25, 17, 222841 },
									{ 36, 0.0732, 3, nil, nil, nil, 34, 3, 273175 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 3, nil, nil, nil, 25, 3, 252663 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 40, nil, nil, nil, 24, 15, 281690 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 3, nil, nil, nil, 38, 3, 279061 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9152, 259, 25, 90, 238010, 26, 55, 235546, 30, 16, 195676 },
									{ 36, 0.0848, 24, nil, nil, nil, 2, 11, 248743 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 39, nil, nil, nil, 25, 14, 204819 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 0.9268, 38, nil, nil, nil, 25, 17, 222841 },
									{ 36, 0.0732, 3, nil, nil, nil, 34, 3, 273175 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 3, nil, nil, nil, 25, 3, 252663 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 108, nil, nil, nil, 37, 30, 267279, 25, 13, 270150, 26, 25, 280109 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 12, nil, nil, nil, 37, 5, 263838 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 12, nil, nil, nil, 38, 8, 278703 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9517, 453, 25, 160, 220241, 26, 65, 253207, 32, 26, 186857 },
									{ 36, 0.0483, 23, nil, nil, nil, 2, 14, 258942 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 70, nil, nil, nil, 25, 41, 197407 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 0.9583, 69, nil, nil, nil, 25, 29, 261785, 26, 13, 259931 },
									{ 36, 0.0417, 3, nil, nil, nil, 2, 3, 247805 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 19, nil, nil, nil, 25, 14, 204245 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 74, nil, nil, nil, 39, 32, 308973, 26, 20, 326052 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 8, nil, nil, nil, 39, 8, 303756 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 5, nil, nil, nil, 39, 5, 324967 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9486, 406, 25, 160, 281967, 26, 67, 286355, 30, 25, 254882 },
									{ 36, 0.0514, 22, nil, nil, nil, 2, 13, 310283 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 61, nil, nil, nil, 25, 33, 247765 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 46, nil, nil, nil, 25, 28, 346662 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 18, nil, nil, nil, 25, 13, 226733 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 5, nil, nil, nil, 25, 5, 207101 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 3, nil, nil, nil, 25, 3, 336551 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 514, 24, 295, 552368, 40, 103, 420415, 25, 34, 439653 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 39, nil, nil, nil, 40, 11, 405533, 41, 25, 403261 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 58, nil, nil, nil, 40, 23, 438529, 42, 28, 457829 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9499, 777, 25, 241, 315849, 26, 144, 338864, 30, 40, 309149 },
									{ 36, 0.0501, 41, nil, nil, nil, 2, 25, 358818, 34, 13, 338927 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 141, 25, 59, 296299, 32, 13, 256294, 24, 17, 285174 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 0.9573, 112, 25, 57, 351180, 26, 18, 330083, 40, 12, 328424 },
									{ 36, 0.0427, 5, nil, nil, nil, 2, 5, 357865 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 16, nil, nil, nil, 25, 12, 279844 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 4, nil, nil, nil, 25, 4, 252895 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 3, nil, nil, nil, 25, 3, 305439 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 190, nil, nil, nil, 28, 40, 262432, 25, 27, 261996, 26, 50, 263456 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 11, nil, nil, nil, 28, 6, 238563 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 20, nil, nil, nil, 26, 8, 279631 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9433, 566, 25, 219, 232136, 26, 88, 257535, 30, 57, 216551 },
									{ 36, 0.0567, 34, nil, nil, nil, 2, 15, 261879, 31, 13, 260632 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 79, 25, 42, 202130 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 75, nil, nil, nil, 25, 31, 279852, 30, 16, 249269, 26, 12, 274427 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 27, nil, nil, nil, 25, 21, 311872 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 3, nil, nil, nil, 25, 3, 199397 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 9, nil, nil, nil, 25, 9, 324614 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 170, nil, nil, nil, 24, 63, 258188, 25, 20, 249090, 30, 19, 252439 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 26, nil, nil, nil, 25, 6, 235969 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 15, nil, nil, nil, 26, 5, 277943 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9458, 576, 25, 219, 206093, 26, 92, 216624, 30, 57, 196647 },
									{ 36, 0.0542, 33, nil, nil, nil, 2, 14, 232840 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 106, 25, 60, 180482, 26, 12, 186029, 36, 14, 199155 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 0.8923, 58, nil, nil, nil, 25, 28, 241545 },
									{ 36, 0.1077, 7, nil, nil, nil, 2, 4, 242313 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 23, nil, nil, nil, 25, 19, 193190 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 5, nil, nil, nil, 25, 5, 176441 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 466, 24, 186, 273871, 25, 45, 242550, 28, 83, 247700 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 52, nil, nil, nil, 25, 8, 227291, 28, 12, 215226, 33, 19, 224836 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 66, nil, nil, nil, 24, 36, 273871, 28, 16, 261807 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9437, 754, 25, 289, 220951, 26, 136, 223089, 30, 71, 204151 },
									{ 36, 0.0563, 45, nil, nil, nil, 2, 20, 244946, 34, 22, 279829 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 127, 25, 54, 203975, 32, 13, 159058, 24, 23, 191555 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 0.9624, 128, 25, 68, 249810, 26, 22, 245106 },
									{ 36, 0.0376, 5, nil, nil, nil, 2, 5, 239588 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 27, nil, nil, nil, 25, 18, 210506 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 3, nil, nil, nil, 25, 3, 157358 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 4, nil, nil, nil, 25, 4, 256421 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 497, 24, 311, 589325, 43, 70, 571986, 44, 77, 568917 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 65, nil, nil, nil, 29, 48, 529290 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 55, nil, nil, nil, 24, 52, 589875 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9443, 780, 25, 245, 438691, 26, 165, 449265, 32, 32, 408465 },
									{ 36, 0.0557, 46, nil, nil, nil, 2, 23, 446759, 3, 12, 489782 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 137, 25, 48, 427207, 45, 21, 386275, 32, 15, 393523 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 0.9596, 95, nil, nil, nil, 25, 45, 469610, 26, 20, 455535 },
									{ 36, 0.0404, 4, nil, nil, nil, 2, 4, 481171 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 9, nil, nil, nil, 25, 9, 380525 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 196, nil, nil, nil, 25, 36, 227656, 24, 54, 245656, 35, 24, 235032 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 20, nil, nil, nil, 25, 8, 215434 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 23, nil, nil, nil, 26, 7, 261002 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9414, 546, 25, 209, 193312, 26, 94, 181884, 30, 32, 163357 },
									{ 36, 0.0586, 34, nil, nil, nil, 2, 16, 208079, 31, 14, 204652 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 110, 25, 50, 169550, 32, 13, 133411, 26, 21, 170020 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 81, nil, nil, nil, 25, 37, 223559, 26, 15, 226589 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 22, nil, nil, nil, 25, 17, 191094 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 4, nil, nil, nil, 25, 4, 128911 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 2735, 24, 1153, 258763, 25, 213, 239032, 28, 285, 244693 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 468, nil, nil, nil, 25, 49, 218757, 28, 51, 222395, 29, 173, 460015 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 454, nil, nil, nil, 24, 212, 275016, 28, 53, 262407, 25, 31, 265346 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9394, 5398, 25, 1769, 204580, 26, 950, 214402, 30, 374, 186504 },
									{ 36, 0.0606, 348, nil, nil, nil, 2, 155, 223553, 31, 119, 216321, 3, 63, 245637 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 0.9833, 1120, 25, 421, 184561, 32, 91, 138477, 26, 150, 175156 },
									{ 36, 0.0167, 19, nil, nil, nil, 2, 14, 184645 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 0.9482, 952, 25, 336, 241821, 26, 163, 234820, 30, 80, 222358 },
									{ 36, 0.0518, 52, nil, nil, nil, 2, 25, 243269, 31, 19, 252088 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 171, nil, nil, nil, 25, 123, 193358, 26, 48, 230007 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 34, nil, nil, nil, 25, 26, 134103 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 33, nil, nil, nil, 25, 27, 266415 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 37, nil, nil, nil, 24, 21, 296225 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 8, nil, nil, nil, 24, 8, 295332 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9372, 612, 25, 197, 246316, 26, 118, 236490, 27, 66, 248527 },
									{ 36, 0.0628, 41, nil, nil, nil, 2, 20, 236046, 3, 13, 271256 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 0.9652, 111, nil, nil, nil, 25, 40, 224772, 26, 20, 202953 },
									{ 36, 0.0348, 4, nil, nil, nil, 2, 4, 231293 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 0.9717, 103, 25, 44, 263794, 24, 15, 263056, 27, 13, 265951 },
									{ 36, 0.0283, 3, nil, nil, nil, 2, 3, 264217 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 7, nil, nil, nil, 25, 7, 171558 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 3, nil, nil, nil, 25, 3, 139778 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 3, nil, nil, nil, 25, 3, 236972 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 37, nil, nil, nil, 24, 21, 296225 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 8, nil, nil, nil, 24, 8, 295332 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 38, 0.9372, 612, 25, 197, 246316, 26, 118, 236490, 27, 66, 248527 },
									{ 36, 0.0628, 41, nil, nil, nil, 2, 20, 236046, 3, 13, 271256 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 0.9652, 111, nil, nil, nil, 25, 40, 224772, 26, 20, 202953 },
									{ 36, 0.0348, 4, nil, nil, nil, 2, 4, 231293 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 0.9717, 103, 25, 44, 263794, 24, 15, 263056, 27, 13, 265951 },
									{ 36, 0.0283, 3, nil, nil, nil, 2, 3, 264217 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 38, 1, 7, nil, nil, nil, 25, 7, 171558 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 38, 1, 3, nil, nil, nil, 25, 3, 139778 },
								},
							},
							["median"] = {
								["all"] = {
									{ 38, 1, 3, nil, nil, nil, 25, 3, 236972 },
								},
							},
						},
					},
				},
			},
		},
		["1480"] = {
			["prefix"] = "CgcBAAAAAAAAAAAAAAAAAAAAAAA",
			["builds"] = {
				"2mxMzMzYmxwMAAAAAAALGz2gZAAAAAAAAYGzwMzMzMzMzMMziZMWkFmZmZ2abmZGADDABegxMMmB",
				"2mxMzMzMzMGmBAAAAAAgxsNYGAAAAAAAAmxMMzMzMzMzMzYmFzYsolFmZmZ2abmZGADDABmBMMA",
				"2mxMzMzYmxwMAAAAAAAMmthZGAAAAAAAAmxMMzMzMzMzMDzsMzYsplFAEwAgZmZbmZa2mZzMMmxA",
				"MjZmZmxMjhZAAAAAAAYMbjxMAAAAAAAAMjZYmZmZmZmZGmZZmxYTbLAIgBAzMz2Mz0sNziZYMjB",
				"2mxMzMzMzMGmBAAAAAAgxsNYGAAAAAAAAmxMMzMzMzMzMDzsMzYsplFAEwAgZmZbmZa2mZxMMmxA",
				"2mxMzMzYmxYmBAAAAAAgxsNYGAAAAAAAAmxMMzMzMzMzMDzsYGjFZhZmZmt2mZmBwwAQgHYMDjZA",
				"2mxMzMzYmxwMAAAAAAAMmtxDYGAAAAAAAAmxMMPwMzMzMzMzYmFzYsolFmZmZ2abmZGADDABMmhxMA",
				"MjZmZmxMjhZAAAAAAAYMbjxMAAAAAAAAMjZYmZmZmZmZGmZZmxYTLLAIgBAzMz2Mz0sNzmZYMjB",
				"WmxMzMzMzMGmBAAAAAAgxsNYGAAAAAAAAmxMMmZmZmZmZYmlZYsplFAEwAYMzMLzMTz2MbzMDmxA",
				"2mxMzMzYmxwMAAAAAAAMmthZGAAAAAAAAmxMMzMzMzMzMDzsYGjFZhZmZmt2mZmBwwAQgHYMDjZA",
				"2mxMzMzMzMGmBAAAAAAgxsNYGAAAAAAAAmxMMzMzMzMzMzYmFzYsolFmZmZ2abmZGADDABegxghB",
				"2mxMzMzMzMGmBAAAAAAgxsNYGAAAAAAAAmxMMzMzMzMzMDzsMzYsptFAEwAgZmZbmZa2mZxMMmxA",
				"MjZmZmhZMmZAAAAAAAYmZbMmBAAAAAAAgZMYMzMzMzMDmZZmxYTbLAIgBYGzMz2Mz0sNziZYMjB",
				"MjZmZmhZMmZAAAAAAAYmZbMmBAAAAAAAgZMYMzMzMzMDmZZmxYTbLAIgBYGzMz2Mz0sMziZYMjB",
				"2mxMzMzMzMGmBAAAAAAgxsNYGAAAAAAAAmxMMzMzMzMzMDzsYGjFZhZmZmt2mZmBwwAQgHYMDjZA",
				"2mxMzMzYmxwMAAAAAAAMmthZGAAAAAAAAmxMMzMzMzMzMDzsMzYsptFAEwAgZmZbmZa2mZxMMmxA",
				"2mxMzMzYmxYmBAAAAAAgxsNYGAAAAAAAAmxMMmZmZmZmBzsMzYsptFAEwAMjZmZbmZa2mZxMMmxA",
				"MjZmZmxMjhZAAAAAAAYMbjxMAAAAAAAAMjZYmZmZmZmZGmZZmxYTLLAIgBAzMz2Mz0sNziZYMjB",
				"2mxMzMzYmxwMAAAAAAAMmtxDYGAAAAAAAAmxMMzMzMzMzMDzsYGjFZhZmZmt2mZmBwwAQgHYMDjZA",
				"2mxMzMzMzMGmBAAAAAAgxsNYGAAAAAAAAmxMMPwMzMzMzMzYmFzYsolFmZmZ2abmZGADDABMmhxMA",
				"2mxMzMzMzMGmBAAAAAAgxsNYGAAAAAAAAmxMMzMzMzMzMDzsMzYsplFAEwAgZmZbmZa2mZzMMmxA",
				"WmxMzMzMzMGmBAAAAAAgxsNYGAAAAAAAAmxMMmZmZmZmZYmlZGjNtsAgAGAjZmZZmZa2mZzMjxMGA",
				"MjZmZmxMjhZAAAAAAAYMbjxMAAAAAAAAMjZYmZmZmZmZGmZZmxYTbLAIgBAzMz2Mz0sMziZYMjB",
				"MjZmZmxMjhZAAAAAAAYMbjxMAAAAAAAAMjZYMzMzMzMDmZZmxYTbLAIgBYGzMz2Mz0sNziZYMjB",
				"2MmZmZmZmxwMAAAAAAAegxsNYGAAAAAAAAmxMMzMzMzMzMDzsYGjFZhZmZmt2mZmBwwAQgHYMDjZA",
				"2mxMzMzYmxwMAAAAAAAMmtxDYGAAAAAAAAmxMMzMzMzMzMzYmFzYsolFmZmZ2abmZGADDABmBMMA",
				"MjZmZmxMjhZAAAAAAAYMbjxMAAAAAAAAMjZYmZmZmZmZGmZZmxYTLLAIgBAzMz2Mz0sMziZYMjB",
				"2mxMzMzYmxwMAAAAAAAMmtxDYGAAAAAAAAmxMMzMzMzMzMDzsMzYsptFAEwAgZmZbmZa2mZxMMmxA",
				"WmxMzMzYmxwMAAAAAAALGz2gZAAAAAAAAYGzwYmZmZmZmhZWmZM20yCACYAMmZmlZmpZbmNzMGzYA",
				"2mxMzMzYmxYmBAAAAAAgxsNYGAAAAAAAAmxMMzMzMzMzMDzsMzYsptFAEwAgZmZbmZa2mZxMMmxA",
				"2mxMzMzYmxwMAAAAAAAMmtxDYGAAAAAAAAmxMMzMzMzMzMDzsMzYsplFAEwAgZmZbmZa2mZxMMmxA",
				"WmxMzMzMzMGmBAAAAAAYzY2GMDAAAAAAAAzYwYmZmZmZmhZWmZM202CACYAMmZmtZmpZbmFzMGzYA",
				"2MmZmZmZmBmBAAAAAAY5BGz2gZAAAAAAAAYGzwMzMzMzMzMMziZMWkFmZmZ2abmZGADDABegxMMmB",
				"2MmZmZmZmxwMAAAAAAALPwY2GMDAAAAAAAAzYwMzMzMmZmZMziZMW0yCzMzMbtNzMDgZMAE4BGDGGA",
				"2MmZmZmZmBmBAAAAAAY5BGz2gZAAAAAAAAYGzwMzMzMzMzMMziZMWkFmZmZ2abmZGAzYAIgxMMmB",
				"WMzMzMzMzMwMAAAAAAALPwY2GMDAAAAAAAAzYwYmZmxMzMMzyMjxm2WAQADgxMzsNzMNbzsNzwYGD",
				"2mxMzMzMzMGmBAAAAAAgxsNYGAAAAAAAAmxMMmZmZmZmZYmlZGjNttAgAGAjZmZbmZa2mZzMjxMGA",
				"2mxMzMzMzMGmBAAAAAAYxY2GMDAAAAAAAAzYwYmZmZmZmhZWmZM202CACYAMmZmlZmpZbmNzMGzYA",
				"WMzMzMzMzMwMAAAAAAALPwY2GMDAAAAAAAAzYwYmZmZmZmhZWmZM202CACYAMmZmtZmpZbmFzMGzYA",
				"WMzMzMzMzMwMAAAAAAALPwY2GMDAAAAAAAAzYwYmZmxMzMMzyMjxm2WAQADgxMzsNzMNbzsMzwYGD",
				"WmxMzMzMzMGmBAAAAAAYxY2GMDAAAAAAAAzYwYmZmZmZmhZWmZM202CACYAMmZmtZmpZbmFzMGzYA",
				"2mxMzMzYmxwMAAAAAAAMmthZGAAAAAAAAmxMMzMzMzMzMDzsMzYsplFAEwAgZmZbmZa2mZxMMmxA",
				"WMmZmZmZmxwMAAAAAAAegxsNYGAAAAAAAAmxMMmZmZmZmZYmlZGjNttAgAGAjZmZbmZa2mZzMjxMGA",
				"2mxMzMzMzMGmBAAAAAAgxsNYGAAAAAAAAmxMMmZmZmZmZYmlZGjNtsAgAGAjZmZbmZa2mZxMjxMGA",
				"WMzMzMzMzMwMAAAAAAALPwY2GMDAAAAAAAAzYwYmZmZmZmhZWmZM202CACYAMmZmtZmpZbmNzMGzYA",
				"WMmZmZmZmxYmBAAAAAAY7BmZ2GAAAAAAAAAzYwYmZmZmZmhZWmZM202CACYAMmZmtZmpZbmNzMGzYA",
				"WMzMzMzMzMwMAAAAAAAegxsNYGAAAAAAAAmxMMmZmZmZmZYmlZGjNttAgAGAjZmZbmZa2mZxMjxMGA",
				"2mZmZmZmZmBmBAAAAAAgxsNYGAAAAAAAAmxMMmZmZmZmZYmlZGjNttAgAGAjZmZbmZa2mZzMjxMGA",
				"2MmZmZmZmxwMAAAAAAAegxsNYGAAAAAAAAmxMMmZmZmZmZYmlZGjNttAgAGAjZmZbmZa2mZxMjxMGA",
				"2mZmZmZmZmxwMAAAAAAAMGDmBAAAAAAAgZMDjZmZmZmZmxMLzMzYTbLAIgBAzMzyMz0sNziZYMjB",
			},
			["heroTrees"] = {
				["124"] = {
					["name"] = "Annihilator",
					["slug"] = "annihilator",
				},
				["126"] = {
					["name"] = "Void-Scarred",
					["slug"] = "voidscarred",
				},
			},
			["weaponConfigOrder"] = {
				"all",
			},
			["weaponConfigs"] = {},
			["mplus"] = {
				["9526"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 1, 87, 1, 83, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.7989, 1061, 10, 1022, 20, 2, 29, 18 },
							{ 126, 0.2011, 267, nil, nil, nil, 31, 47, 23, 13, 19, 23, 21, 27, 22 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 0.7934, 480, 1, 469, 20 },
							{ 126, 0.2066, 125, nil, nil, nil, 17, 7, 23, 14, 14, 22, 21, 14, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 0.7617, 147, nil, nil, nil, 15, 147, 21 },
							{ 126, 0.2383, 46, nil, nil, nil, 14, 9, 23, 4, 24, 22 },
						},
					},
				},
				["9527"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 0.9595, 71, 1, 68, 8 },
							{ 126, 0.0405, 3, nil, nil, nil, 29, 3, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.8023, 1124, 15, 1065, 19, 2, 31, 17 },
							{ 126, 0.1977, 277, nil, nil, nil, 23, 5, 23, 30, 97, 22, 5, 41, 22 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 0.7812, 482, 1, 465, 20 },
							{ 126, 0.2188, 135, nil, nil, nil, 5, 23, 23, 14, 14, 23, 17, 13, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 0.7429, 156, 15, 150, 22 },
							{ 126, 0.2571, 54, nil, nil, nil, 28, 32, 23 },
						},
					},
				},
				["14063"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 1, 101, 1, 96, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.7989, 1156, 10, 1092, 20, 2, 29, 17 },
							{ 126, 0.2011, 291, nil, nil, nil, 14, 14, 23, 31, 45, 22, 21, 25, 22 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 0.7714, 496, 1, 478, 20, 2, 12, 18 },
							{ 126, 0.2286, 147, nil, nil, nil, 5, 25, 23, 4, 79, 21 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 0.7143, 145, nil, nil, nil, 10, 145, 22 },
							{ 126, 0.2857, 58, nil, nil, nil, 18, 11, 23, 4, 39, 22 },
						},
					},
				},
				["16091"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 0.9652, 111, 1, 108, 8 },
							{ 126, 0.0348, 4, nil, nil, nil, 8, 4, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.7939, 1391, 15, 1320, 19, 7, 21, 20, 2, 38, 16 },
							{ 126, 0.2061, 361, 12, 123, 19, 5, 57, 23, 17, 38, 23 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 0.7612, 580, 1, 559, 20 },
							{ 126, 0.2388, 182, nil, nil, nil, 8, 18, 24, 16, 88, 23, 17, 27, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 0.6731, 208, 15, 203, 22 },
							{ 126, 0.3269, 101, nil, nil, nil, 16, 50, 24, 18, 16, 22 },
						},
					},
				},
				["16359"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 1, 99, 1, 94, 8 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.7996, 1089, 10, 1037, 19, 26, 27, 21 },
							{ 126, 0.2004, 273, nil, nil, nil, 5, 40, 23, 14, 23, 23, 13, 34, 22 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 0.7496, 470, 1, 460, 20 },
							{ 126, 0.2504, 157, nil, nil, nil, 16, 71, 24, 14, 15, 23, 18, 23, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 0.6927, 142, nil, nil, nil, 15, 142, 22 },
							{ 126, 0.3073, 63, nil, nil, nil, 27, 4, 24, 28, 34, 23, 18, 13, 23 },
						},
					},
				},
				["16368"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 1, 73, nil, nil, nil, 19, 70, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.7864, 1156, 15, 1083, 20, 20, 14, 22 },
							{ 126, 0.2136, 314, 12, 116, 21, 21, 38, 23, 17, 28, 23 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 0.7514, 523, 15, 500, 21, 2, 12, 20 },
							{ 126, 0.2486, 173, nil, nil, nil, 21, 18, 23, 17, 14, 23, 14, 13, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 0.6294, 180, 15, 177, 22 },
							{ 126, 0.3706, 106, nil, nil, nil, 5, 35, 24, 12, 45, 22 },
						},
					},
				},
				["16425"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 0.8939, 59, nil, nil, nil, 15, 59, 9 },
							{ 126, 0.1061, 7, nil, nil, nil, 22, 4, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.8184, 1113, 10, 1062, 20, 2, 42, 17 },
							{ 126, 0.1816, 247, nil, nil, nil, 23, 7, 23, 5, 44, 22, 24, 29, 22 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 0.7977, 477, 15, 455, 20, 2, 16, 21 },
							{ 126, 0.2023, 121, nil, nil, nil, 14, 13, 23, 5, 26, 22, 24, 23, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 0.6986, 153, nil, nil, nil, 25, 150, 22 },
							{ 126, 0.3014, 66, nil, nil, nil, 24, 16, 23, 4, 29, 22 },
						},
					},
				},
				["16865"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 0.9239, 85, 1, 78, 9 },
							{ 126, 0.0761, 7, nil, nil, nil, 5, 4, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.8044, 1254, 10, 1186, 19 },
							{ 126, 0.1956, 305, nil, nil, nil, 14, 30, 23, 5, 36, 22 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 0.7847, 503, 15, 488, 20 },
							{ 126, 0.2153, 138, nil, nil, nil, 16, 62, 24, 14, 17, 23, 5, 24, 22 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 0.6893, 142, 15, 139, 22 },
							{ 126, 0.3107, 64, nil, nil, nil, 12, 32, 22, 5, 17, 22 },
						},
					},
				},
				["all"] = {
					["6-9"] = {
						["all"] = {
							{ 124, 0.8811, 741, 1, 693, 9, 2, 30, 9 },
							{ 126, 0.1189, 100, nil, nil, nil, 3, 23, 9, 4, 22, 9, 5, 20, 9 },
						},
					},
					["10-99"] = {
						["all"] = {
							{ 124, 0.7776, 9867, 6, 9096, 20, 2, 295, 17, 7, 99, 21 },
							{ 126, 0.2224, 2822, 4, 904, 20, 8, 250, 17, 9, 137, 15 },
						},
					},
					["15-99"] = {
						["all"] = {
							{ 124, 0.7404, 4182, 10, 3982, 21, 7, 54, 21, 11, 28, 20 },
							{ 126, 0.2596, 1466, 12, 576, 21, 13, 185, 23, 14, 113, 23 },
						},
					},
					["20-99"] = {
						["all"] = {
							{ 124, 0.6247, 1390, 15, 1348, 22, 7, 28, 22, 2, 14, 22 },
							{ 126, 0.3753, 835, nil, nil, nil, 16, 320, 23, 13, 114, 23, 14, 60, 23 },
						},
					},
				},
			},
			["raid"] = {
				["16671"] = {
					["3379"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.6916, 74, nil, nil, nil, 33, 71, 297152 },
									{ 126, 0.3084, 33, nil, nil, nil, 22, 19, 270138 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.5294, 9, nil, nil, nil, 1, 9, 242396 },
									{ 126, 0.4706, 8, nil, nil, nil, 22, 8, 244238 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.7143, 10, nil, nil, nil, 33, 10, 305841 },
									{ 126, 0.2857, 4, nil, nil, nil, 22, 4, 304733 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.585, 554, 33, 486, 243093, 34, 34, 255110, 35, 18, 275067 },
									{ 126, 0.415, 393, 36, 59, 238117, 22, 58, 224240, 43, 75, 192495 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.5844, 90, nil, nil, nil, 33, 85, 192988 },
									{ 126, 0.4156, 64, nil, nil, nil, 43, 18, 187168 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.6933, 104, nil, nil, nil, 33, 93, 266043 },
									{ 126, 0.3067, 46, nil, nil, nil, 36, 11, 272185 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 6, nil, nil, nil, 1, 6, 262327 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.6916, 74, nil, nil, nil, 33, 71, 297152 },
									{ 126, 0.3084, 33, nil, nil, nil, 22, 19, 270138 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.5294, 9, nil, nil, nil, 1, 9, 242396 },
									{ 126, 0.4706, 8, nil, nil, nil, 22, 8, 244238 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.7143, 10, nil, nil, nil, 33, 10, 305841 },
									{ 126, 0.2857, 4, nil, nil, nil, 22, 4, 304733 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.585, 554, 33, 486, 243093, 34, 34, 255110, 35, 18, 275067 },
									{ 126, 0.415, 393, 36, 59, 238117, 22, 58, 224240, 43, 75, 192495 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.5844, 90, nil, nil, nil, 33, 85, 192988 },
									{ 126, 0.4156, 64, nil, nil, nil, 43, 18, 187168 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.6933, 104, nil, nil, nil, 33, 93, 266043 },
									{ 126, 0.3067, 46, nil, nil, nil, 36, 11, 272185 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 1, 6, nil, nil, nil, 1, 6, 262327 },
								},
							},
						},
					},
				},
				["16915"] = {
					["3420"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 126, 0.6118, 104, 36, 60, 269917, 40, 15, 267959 },
									{ 124, 0.3882, 66, nil, nil, nil, 34, 31, 280975, 33, 35, 275834 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 126, 0.8696, 20, nil, nil, nil, 36, 12, 250027 },
									{ 124, 0.1304, 3, nil, nil, nil, 34, 3, 258967 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.5, 15, nil, nil, nil, 34, 8, 281484 },
									{ 126, 0.5, 15, nil, nil, nil, 36, 11, 279995 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.5817, 822, 33, 581, 232595, 34, 198, 234504, 35, 21, 223873 },
									{ 126, 0.4183, 591, 36, 264, 216512, 40, 54, 232546, 22, 40, 220078 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.5772, 142, nil, nil, nil, 33, 98, 205733, 34, 37, 200764 },
									{ 126, 0.4228, 104, 36, 51, 191793 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.6245, 148, 33, 107, 259846, 34, 36, 261478 },
									{ 126, 0.3755, 89, nil, nil, nil, 36, 47, 261693, 40, 18, 261233 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.7742, 72, nil, nil, nil, 33, 64, 210012 },
									{ 126, 0.2258, 21, nil, nil, nil, 36, 14, 150998 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.5, 4, nil, nil, nil, 33, 4, 139491 },
									{ 126, 0.5, 4, nil, nil, nil, 36, 4, 125065 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 10, nil, nil, nil, 33, 10, 254917 },
								},
							},
						},
					},
					["3421"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.973, 144, nil, nil, nil, 33, 144, 322997 },
									{ 126, 0.027, 4, nil, nil, nil, 22, 4, 335231 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 37, nil, nil, nil, 15, 37, 299123 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 21, nil, nil, nil, 33, 21, 335181 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.7824, 1061, 33, 954, 278107, 34, 36, 314231, 35, 45, 334153 },
									{ 126, 0.2176, 295, nil, nil, nil, 22, 45, 274267, 36, 45, 301774, 47, 55, 283122 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.8736, 242, 33, 231, 253512 },
									{ 126, 0.1264, 35, nil, nil, nil, 22, 12, 248458 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.871, 216, 33, 199, 342145 },
									{ 126, 0.129, 32, nil, nil, nil, 22, 8, 286949 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.8556, 77, nil, nil, nil, 33, 73, 296255 },
									{ 126, 0.1444, 13, nil, nil, nil, 36, 7, 201023 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.6667, 6, nil, nil, nil, 1, 6, 220474 },
									{ 126, 0.3333, 3, nil, nil, nil, 36, 3, 186176 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 13, nil, nil, nil, 33, 13, 300752 },
								},
							},
						},
					},
					["3429"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 126, 0.5813, 261, nil, nil, nil, 22, 51, 428249, 47, 65, 447889, 48, 50, 417572 },
									{ 124, 0.4187, 188, 33, 176, 437658 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 126, 0.6939, 34, nil, nil, nil, 22, 8, 396585 },
									{ 124, 0.3061, 15, nil, nil, nil, 15, 15, 400180 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.7857, 33, nil, nil, nil, 33, 33, 458352 },
									{ 126, 0.2143, 9, nil, nil, nil, 22, 5, 460585 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.5963, 1687, 33, 1424, 323990, 34, 136, 324708, 35, 65, 337942 },
									{ 126, 0.4037, 1142, 36, 156, 319235, 22, 202, 315551, 37, 192, 313616 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.6463, 360, 33, 314, 293016, 34, 29, 289313 },
									{ 126, 0.3537, 197, nil, nil, nil, 22, 45, 270441, 36, 29, 280921, 37, 43, 276550 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.6972, 343, 33, 296, 360318, 34, 24, 362187, 35, 16, 362840 },
									{ 126, 0.3028, 149, nil, nil, nil, 22, 39, 357193, 36, 37, 356663, 37, 32, 322104 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.825, 66, nil, nil, nil, 33, 50, 267698, 34, 13, 297831 },
									{ 126, 0.175, 14, nil, nil, nil, 36, 8, 287226 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 12, nil, nil, nil, 33, 12, 222095 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.8125, 13, nil, nil, nil, 33, 10, 307937 },
									{ 126, 0.1875, 3, nil, nil, nil, 36, 3, 306411 },
								},
							},
						},
					},
					["3445"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 126, 0.5805, 155, 36, 73, 267603, 22, 16, 255222, 38, 18, 249112 },
									{ 124, 0.4195, 112, nil, nil, nil, 33, 95, 259805, 34, 14, 288191 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 126, 0.6739, 31, nil, nil, nil, 36, 13, 234321 },
									{ 124, 0.3261, 15, nil, nil, nil, 33, 15, 242856 },
								},
							},
							["median"] = {
								["all"] = {
									{ 126, 0.6047, 26, nil, nil, nil, 36, 16, 287060 },
									{ 124, 0.3953, 17, nil, nil, nil, 34, 5, 290644, 1, 12, 287818 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.6246, 1168, 33, 978, 239158, 34, 127, 236878, 35, 33, 242851 },
									{ 126, 0.3754, 702, 36, 253, 235417, 22, 62, 227220, 41, 78, 211131 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.6541, 208, 33, 167, 215589, 34, 31, 210210 },
									{ 126, 0.3459, 110, nil, nil, nil, 36, 39, 197539, 22, 15, 209098, 41, 24, 206377 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.698, 208, 33, 163, 283495, 34, 31, 285431 },
									{ 126, 0.302, 90, nil, nil, nil, 36, 51, 278225 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.7876, 89, nil, nil, nil, 33, 78, 268312 },
									{ 126, 0.2124, 24, nil, nil, nil, 36, 12, 301342 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.8235, 14, nil, nil, nil, 33, 14, 244343 },
									{ 126, 0.1765, 3, nil, nil, nil, 36, 3, 234885 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.875, 21, nil, nil, nil, 33, 21, 331588 },
									{ 126, 0.125, 3, nil, nil, nil, 36, 3, 336759 },
								},
							},
						},
					},
					["3455"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.5101, 126, nil, nil, nil, 33, 117, 267166 },
									{ 126, 0.4899, 121, nil, nil, nil, 22, 24, 245861, 36, 13, 283368, 39, 26, 267540 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 126, 0.5313, 17, nil, nil, nil, 22, 9, 242448 },
									{ 124, 0.4688, 15, nil, nil, nil, 15, 15, 239378 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.6316, 24, nil, nil, nil, 33, 21, 269763 },
									{ 126, 0.3684, 14, nil, nil, nil, 36, 5, 281702 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.6323, 1233, 33, 1071, 206623, 34, 82, 216180, 35, 43, 221792 },
									{ 126, 0.3677, 717, 36, 129, 206868, 22, 91, 201206, 39, 120, 215695 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.6378, 243, 33, 218, 187795, 34, 18, 189505 },
									{ 126, 0.3622, 138, nil, nil, nil, 36, 30, 182225, 22, 22, 177582, 41, 26, 185260 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.6944, 234, 33, 205, 241701, 34, 15, 245248 },
									{ 126, 0.3056, 103, nil, nil, nil, 36, 29, 240498, 46, 24, 236598, 22, 13, 246219 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.8283, 82, nil, nil, nil, 33, 70, 185038 },
									{ 126, 0.1717, 17, nil, nil, nil, 22, 9, 222848 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 15, nil, nil, nil, 33, 15, 170206 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.8235, 14, nil, nil, nil, 33, 10, 235274 },
									{ 126, 0.1765, 3, nil, nil, nil, 22, 3, 223646 },
								},
							},
						},
					},
					["3470"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 126, 0.5593, 302, nil, nil, nil, 22, 54, 237409, 41, 93, 235648, 36, 33, 257523 },
									{ 124, 0.4407, 238, 33, 219, 248695 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 126, 0.5441, 37, nil, nil, nil, 22, 11, 213768 },
									{ 124, 0.4559, 31, nil, nil, nil, 33, 31, 222476 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.5625, 36, nil, nil, nil, 15, 36, 265160 },
									{ 126, 0.4375, 28, nil, nil, nil, 22, 14, 246091 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.6294, 1707, 33, 1439, 221886, 34, 151, 223404, 35, 72, 230220 },
									{ 126, 0.3706, 1005, 36, 214, 213931, 22, 126, 212643, 41, 140, 206390 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.6274, 357, 33, 301, 206079, 34, 36, 208111, 35, 15, 214569 },
									{ 126, 0.3726, 212, 36, 58, 195334, 22, 24, 177069, 41, 40, 203739 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.6804, 330, 33, 280, 252889, 34, 33, 253227, 35, 17, 261009 },
									{ 126, 0.3196, 155, nil, nil, nil, 36, 34, 251635, 22, 27, 250517, 43, 30, 247256 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.7963, 86, nil, nil, nil, 33, 68, 220077, 34, 12, 224989 },
									{ 126, 0.2037, 22, nil, nil, nil, 22, 12, 217983 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 12, nil, nil, nil, 33, 9, 164202 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 17, nil, nil, nil, 33, 17, 238928 },
								},
							},
						},
					},
					["3492"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.776, 239, 25, 236, 566390 },
									{ 126, 0.224, 69, nil, nil, nil, 22, 16, 574654, 49, 12, 567259 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.8065, 25, nil, nil, nil, 25, 25, 551246 },
									{ 126, 0.1935, 6, nil, nil, nil, 22, 3, 558538 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.8125, 39, nil, nil, nil, 25, 39, 584600 },
									{ 126, 0.1875, 9, nil, nil, nil, 22, 6, 582499 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.6333, 1653, 33, 1403, 445183, 34, 121, 442583, 35, 67, 471693 },
									{ 126, 0.3667, 957, 36, 128, 437347, 22, 164, 438820, 50, 43, 450540 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.6605, 319, 33, 279, 415636, 34, 23, 427126 },
									{ 126, 0.3395, 164, nil, nil, nil, 22, 32, 415336, 36, 30, 424001, 41, 16, 421625 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.7054, 316, 33, 274, 473330, 35, 22, 479700, 34, 20, 476725 },
									{ 126, 0.2946, 132, nil, nil, nil, 22, 30, 472769, 36, 27, 476806, 45, 16, 436887 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.8406, 58, nil, nil, nil, 33, 47, 356434 },
									{ 126, 0.1594, 11, nil, nil, nil, 22, 7, 359063 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 8, nil, nil, nil, 33, 8, 276399 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 9, nil, nil, nil, 33, 9, 376059 },
								},
							},
						},
					},
					["3497"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.5143, 162, 33, 157, 250328 },
									{ 126, 0.4857, 153, nil, nil, nil, 22, 28, 230754, 38, 32, 221965, 39, 41, 233739 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 126, 0.5581, 24, nil, nil, nil, 38, 9, 205424 },
									{ 124, 0.4419, 19, nil, nil, nil, 15, 19, 215864 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.6563, 21, nil, nil, nil, 33, 21, 257339 },
									{ 126, 0.3438, 11, nil, nil, nil, 22, 5, 258983 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.6377, 1301, 33, 1146, 202653, 34, 67, 206750, 35, 51, 210666 },
									{ 126, 0.3623, 739, 22, 125, 185605, 36, 78, 190438, 39, 120, 188708 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.5508, 217, 33, 188, 167930, 35, 12, 170339 },
									{ 126, 0.4492, 177, nil, nil, nil, 22, 30, 163200, 44, 25, 161658, 45, 23, 152360 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.7515, 254, 33, 229, 227255 },
									{ 126, 0.2485, 84, nil, nil, nil, 22, 17, 220398, 36, 12, 222644, 39, 17, 222658 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.8776, 86, nil, nil, nil, 33, 75, 193071 },
									{ 126, 0.1224, 12, nil, nil, nil, 22, 8, 198096 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 1, 12, nil, nil, nil, 33, 12, 94025 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.6364, 7, nil, nil, nil, 33, 7, 232338 },
									{ 126, 0.3636, 4, nil, nil, nil, 22, 4, 224780 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 126, 0.5095, 1469, 36, 208, 258199, 22, 211, 241745, 38, 121, 225020 },
									{ 124, 0.4905, 1414, 33, 1285, 257785, 34, 74, 281584, 35, 34, 255881 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 126, 0.5717, 283, nil, nil, nil, 22, 52, 222929, 38, 39, 216648, 36, 33, 234692 },
									{ 124, 0.4283, 212, nil, nil, nil, 33, 201, 228350 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.5421, 251, 33, 224, 264618, 34, 21, 283535 },
									{ 126, 0.4579, 212, nil, nil, nil, 36, 40, 278944, 22, 43, 260089, 39, 50, 271741 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.6095, 10960, 33, 9135, 216633, 34, 953, 224048, 35, 431, 223386 },
									{ 126, 0.3905, 7023, 36, 1371, 210062, 22, 896, 209778, 40, 159, 215435 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.5825, 2232, 33, 1900, 192231, 34, 208, 198585, 35, 68, 200351 },
									{ 126, 0.4175, 1600, 36, 289, 192911, 22, 207, 179099, 41, 202, 189505 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.6516, 2256, 33, 1913, 247328, 34, 202, 254749, 35, 93, 252266 },
									{ 126, 0.3484, 1206, 36, 257, 250603, 22, 153, 248248, 42, 66, 227342 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.7825, 687, 33, 576, 195211, 34, 78, 214139, 35, 33, 239525 },
									{ 126, 0.2175, 191, nil, nil, nil, 36, 76, 201992, 22, 60, 213568, 12, 26, 172986 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.8358, 112, nil, nil, nil, 33, 95, 152541, 34, 17, 159578 },
									{ 126, 0.1642, 22, nil, nil, nil, 36, 16, 119097 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.8471, 144, nil, nil, nil, 33, 124, 236879 },
									{ 126, 0.1529, 26, nil, nil, nil, 36, 14, 248738, 22, 12, 226722 },
								},
							},
						},
					},
				},
				["17059"] = {
					["3513"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 126, 0.76, 38, nil, nil, nil, 22, 13, 282289, 32, 16, 274657 },
									{ 124, 0.24, 12, nil, nil, nil, 25, 12, 279304 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 6, nil, nil, nil, 25, 6, 289653 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.6345, 1434, 33, 1248, 246236, 34, 97, 248012, 35, 42, 260471 },
									{ 126, 0.3655, 826, 36, 242, 229031, 22, 107, 244870, 37, 96, 188278 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.678, 278, 33, 239, 210974, 34, 21, 223453, 35, 12, 225417 },
									{ 126, 0.322, 132, nil, nil, nil, 36, 46, 199607, 22, 19, 222460 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.7465, 268, 33, 229, 265246, 34, 24, 266900 },
									{ 126, 0.2535, 91, nil, nil, nil, 36, 46, 266041, 22, 14, 266336 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.8421, 16, nil, nil, nil, 1, 12, 204695 },
									{ 126, 0.1579, 3, nil, nil, nil, 36, 3, 125326 },
								},
							},
						},
					},
					["all"] = {
						["mythic"] = {
							["all"] = {
								["all"] = {
									{ 126, 0.76, 38, nil, nil, nil, 22, 13, 282289, 32, 16, 274657 },
									{ 124, 0.24, 12, nil, nil, nil, 25, 12, 279304 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 1, 6, nil, nil, nil, 25, 6, 289653 },
								},
							},
						},
						["heroic"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.6345, 1434, 33, 1248, 246236, 34, 97, 248012, 35, 42, 260471 },
									{ 126, 0.3655, 826, 36, 242, 229031, 22, 107, 244870, 37, 96, 188278 },
								},
							},
							["fast"] = {
								["all"] = {
									{ 124, 0.678, 278, 33, 239, 210974, 34, 21, 223453, 35, 12, 225417 },
									{ 126, 0.322, 132, nil, nil, nil, 36, 46, 199607, 22, 19, 222460 },
								},
							},
							["median"] = {
								["all"] = {
									{ 124, 0.7465, 268, 33, 229, 265246, 34, 24, 266900 },
									{ 126, 0.2535, 91, nil, nil, nil, 36, 46, 266041, 22, 14, 266336 },
								},
							},
						},
						["normal"] = {
							["all"] = {
								["all"] = {
									{ 124, 0.8421, 16, nil, nil, nil, 1, 12, 204695 },
									{ 126, 0.1579, 3, nil, nil, nil, 36, 3, 125326 },
								},
							},
						},
					},
				},
			},
		},
	},
}
