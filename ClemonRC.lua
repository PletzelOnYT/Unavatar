local PartCreator = {}

local Function = {}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")


function run(Player)
	local Camera = workspace.CurrentCamera

	local IS = game:GetService("InsertService")

	local Spring



	if RunService:IsStudio() then
		Spring = require(script.Spring)
	else
		local function requireStuff(object, name)
			local ok, result = pcall(function()
				if type(loadstring) ~= "function" then error("loadstring is unavailable") end
				local source = game:HttpGet(object)
				local chunk, compileError = loadstring(source)
				if not chunk then error(compileError) end
				local environment = getfenv(chunk)
				environment.script = name
				environment.require = function(input) return requireStuff(input) end
				return chunk()
			end)
			if not ok then
				warn("Unavatar: Spring dependency could not be loaded: " .. tostring(result))
				return nil
			end
			return result
		end

		Spring = requireStuff("https://raw.githubusercontent.com/Quenty/NevermoreEngine/refs/heads/main/src/spring/src/Shared/Spring.lua","Spring")
	end


	local SelectPlayer = Player.Name

	local PositionPhysicsMultiply = 1
	local RotationPhysicsMultiply = 4


	function Function.PartListDefault()	
		return {
			ClemonFemale = {
				Limbs = {
					["Left Leg"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6870651596",
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "Left Leg",
						["Parent"] = {
							[1] = "Left Leg"
						},
						["Joint"] = {
							["Part0"] = "Left Leg",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 90.00000933466734,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0.12550246715545654,
									["x"] = -0.03792572021484375,
									["z"] = 0.01025390625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.292320728302002,
							["x"] = 1.087515950202942,
							["z"] = 1.2521870136260986
						}
					},
					["Right Leg"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6870651384",
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "Right Leg",
						["Parent"] = {
							[1] = "Right Leg"
						},
						["Joint"] = {
							["Part0"] = "Right Leg",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 90.00000933466734,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0.12545979022979736,
									["x"] = 0.048073768615722656,
									["z"] = 0.0102691650390625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.292334794998169,
							["x"] = 1.0879312753677368,
							["z"] = 1.207716941833496
						}
					},

					["Left Leg UV"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6870651596",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "Left Leg UV",
						["Parent"] = {
							[1] = "Left Leg",
							[2] = "Left Leg"
						},
						["Joint"] = {
							["Part0"] = "Left Leg",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.292320728302002,
							["x"] = 1.087515950202942,
							["z"] = 1.2521870136260986
						}
					},
					["Right Leg UV"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6870651384",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "Right Leg UV",
						["Parent"] = {
							[1] = "Right Leg",
							[2] = "Right Leg"
						},
						["Joint"] = {
							["Part0"] = "Right Leg",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.292334794998169,
							["x"] = 1.0879312753677368,
							["z"] = 1.207716941833496
						}
					},
					["TorsoMesh"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://13755434958",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "TorsoMesh",
						["Parent"] = {
							[1] = "Torso"
						},
						["Joint"] = {
							["Part0"] = "Torso",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 179.999991348578,
									["x"] = -6.362426808311495e-10,
									["z"] = -0.00009387990064223813
								},
								["Position"] = {
									["y"] = 0.05200004577636719,
									["x"] = 0,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.998084545135498,
							["x"] = 2.077857255935669,
							["z"] = 0.966502845287323
						}
					},
				},
				Vaginas = {
					Closed = {
						["[A] Vagina"] = {
							["Instance"] = "Part",
							["Color"] = 0.9973507482925269,
							["Parent"] = {
								[1] = "Closed"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[A] Vagina",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 1.0099999904632568,
									["x"] = 0.20000000298023224,
									["z"] = 1.0099999904632568
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "Closed",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = 0.00010906826101211563,
										["x"] = -64.00065520239285,
										["z"] = 179.99988206555128
									},
									["Position"] = {
										["y"] = -1.1307519674301147,
										["x"] = -0.0013651847839355469,
										["z"] = -0.07950592041015625
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.6525917053222656,
								["x"] = 0.4109848141670227,
								["z"] = 0.452888548374176
							}
						},
						["[Skin] Majora R"] = {
							["Instance"] = "Part",
							["Color"] = "Base",
							["Parent"] = {
								[1] = "Closed"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[Skin] Majora R",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 1,
									["x"] = 0.6000000238418579,
									["z"] = 1
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "Closed",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = -10.699208735748066,
										["x"] = -59.41658740131713,
										["z"] = -171.21645003821163
									},
									["Position"] = {
										["y"] = -1.100150465965271,
										["x"] = 0.10254335403442383,
										["z"] = -0.05848121643066406
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.7530205249786377,
								["x"] = 0.7523967027664185,
								["z"] = 0.5753535628318787
							}
						},
						["[Skin] Majora A.1"] = {
							["Instance"] = "Part",
							["Color"] = 0.9973507482925269,
							["Parent"] = {
								[1] = "Closed"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[Skin] Majora A.1",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 1,
									["x"] = 0.6000000238418579,
									["z"] = 1
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "Closed",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = 68.46451850426551,
										["x"] = -84.17179525551711,
										["z"] = 112.09061012948361
									},
									["Position"] = {
										["y"] = -1.2834436893463135,
										["x"] = 0.011543750762939453,
										["z"] = 0.3380546569824219
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.15872108936309814,
								["x"] = 0.08978316932916641,
								["z"] = 0.24876534938812256
							}
						},
						["[B] Vulva.1"] = {
							["Instance"] = "Part",
							["Color"] = 0.9973507482925269,
							["Parent"] = {
								[1] = "Closed"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[B] Vulva.1",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 1,
									["x"] = 0.3559962213039398,
									["z"] = 1
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "Closed",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = 0.0002534274959200993,
										["x"] = -64.00079863636542,
										["z"] = 179.99974546176787
									},
									["Position"] = {
										["y"] = -1.130752444267273,
										["x"] = -0.0013651847839355469,
										["z"] = -0.07950592041015625
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.6525917053222656,
								["x"] = 0.4109848141670227,
								["z"] = 0.452888548374176
							}
						},
						["[B] Clitoris"] = {
							["Instance"] = "Part",
							["Color"] = 0.9973507482925269,
							["Parent"] = {
								[1] = "Closed"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[B] Clitoris",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 0.10383700579404831,
									["x"] = 0.0699358657002449,
									["z"] = 0.5085670948028564
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "Closed",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = -0.00068733999966085,
										["x"] = -50.2111179851624,
										["z"] = -179.99933565041766
									},
									["Position"] = {
										["y"] = -0.9790191650390625,
										["x"] = -0.0013995170593261719,
										["z"] = -0.34190940856933594
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.4109853506088257,
								["x"] = 0.4109848141670227,
								["z"] = 0.4109854996204376
							}
						},
						["[B] Clitoris.1"] = {
							["Instance"] = "Part",
							["Color"] = 0.9973507482925269,
							["Parent"] = {
								[1] = "Closed"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[B] Clitoris.1",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 0.1970651000738144,
									["x"] = 0.18858975172042847,
									["z"] = 0.36024942994117737
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "Closed",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = -0.0007886732493942861,
										["x"] = -55.21145166520455,
										["z"] = -179.99925368814763
									},
									["Position"] = {
										["y"] = -0.9779143333435059,
										["x"] = -0.0013995170593261719,
										["z"] = -0.3583049774169922
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.4109853506088257,
								["x"] = 0.4109848141670227,
								["z"] = 0.4109854996204376
							}
						},
						["[Skin] Majora L"] = {
							["Instance"] = "Part",
							["Color"] = "Base",
							["Parent"] = {
								[1] = "Closed"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[Skin] Majora L",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 1,
									["x"] = 0.6000000238418579,
									["z"] = 1
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "Closed",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = 10.699028589508705,
										["x"] = -59.415979514481,
										["z"] = 171.21528890605273
									},
									["Position"] = {
										["y"] = -1.1000949144363403,
										["x"] = -0.1044764518737793,
										["z"] = -0.05852699279785156
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.7530205249786377,
								["x"] = 0.7523967027664185,
								["z"] = 0.5753535628318787
							}
						},
						["[B] Vulva"] = {
							["Instance"] = "Part",
							["Color"] = 0.9973507482925269,
							["Parent"] = {
								[1] = "Closed"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[B] Vulva",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 0.8546401262283325,
									["x"] = 0.26065924763679504,
									["z"] = 0.5411533117294312
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "Closed",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = 0.00010423260307706939,
										["x"] = -33.99818183908725,
										["z"] = 179.99986840517292
									},
									["Position"] = {
										["y"] = -1.104068398475647,
										["x"] = -0.0013728141784667969,
										["z"] = -0.2517814636230469
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.4109853506088257,
								["x"] = 0.4109848141670227,
								["z"] = 0.4109854996204376
							}
						},
						["[Skin] Majora A"] = {
							["Instance"] = "Part",
							["Color"] = "Base",
							["Parent"] = {
								[1] = "Closed"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[Skin] Majora A",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 1,
									["x"] = 0.6000000238418579,
									["z"] = 1
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "Closed",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = 10.699040542339754,
										["x"] = -59.41596585410266,
										["z"] = 171.21528890605273
									},
									["Position"] = {
										["y"] = -1.1533641815185547,
										["x"] = 0.014851093292236328,
										["z"] = 0.3640022277832031
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.33889174461364746,
								["x"] = 0.5523967146873474,
								["z"] = 0.5363864898681641
							}
						}
					} 
				},
				Breasts = {
					["BreastsRoot"] = {
						["Instance"] = "Part",
						["Color"] = "Base",
						["Function"] = {"BreastUVPhysics"},
						["Transparency"] = 1,
						["Name"] = "BreastsRoot",
						["Parent"] = {
							[1] = "Torso"
						},
						["Joint"] = {
							["Part0"] = "Torso",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -0.00001366099063496834,
									["x"] = -0.0000034158497759099423,
									["z"] = 0.00003756666575756494
								},
								["Position"] = {
									["y"] = 0.9002821445465088,
									["x"] = 0.000015735626220703125,
									["z"] = -0.30001163482666016
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = -3.2406041899604844e-08,
									["x"] = -0.00016904969627534681,
									["z"] = -1.2819104782560808e-08
								},
								["Position"] = {
									["y"] = -0.016043663024902344,
									["x"] = 4.76837158203125e-07,
									["z"] = -9.5367431640625e-07
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.09399651736021042,
							["x"] = 1.8799303770065308,
							["z"] = 0.09399651736021042
						},
					},
					["BreastTexture"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://7606070501",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "BreastTexture",
						["Parent"] = {
							[1] = "Torso",
							[2] = "BreastsRoot"
						},
						["Joint"] = {
							["Part0"] = "BreastsRoot",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.0000639761807,
									["x"] = 0.0011227206824541102,
									["z"] = 21.762826846736527
								},
								["Position"] = {
									["y"] = 0.03281303122639656,
									["x"] = 0.00037335921660996974,
									["z"] = -0.00032988280872814357
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = -0.000002610753984724961,
									["x"] = -3.819331177023661e-07,
									["z"] = 0.014690102728577648
								},
								["Position"] = {
									["y"] = 0.4371170103549957,
									["x"] = 0.4276745915412903,
									["z"] = 0.009399866685271263
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.1277912855148315,
							["x"] = 1.3984088897705078,
							["z"] = 1.6919373273849487
						}
					},
					["BreastPantsUV"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://7606070501",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "BreastPantsUV",
						["Parent"] = {
							[1] = "Torso",
							[2] = "BreastsRoot",
							[3] = "BreastTexture"
						},
						["Joint"] = {
							["Part0"] = "BreastTexture",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.1277912855148315,
							["x"] = 1.3984088897705078,
							["z"] = 1.6919373273849487
						}
					},
					["Right Breasts"] = {
						["Instance"] = "Part",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "Torso",
							[2] = "BreastsRoot",
							[3] = "BreastTexture"
						},
						["Function"] = {"AreolaDecalCreate","BreastPhysics"},
						["Transparency"] = 0,
						["Name"] = "Right Breasts",
						["Mesh"] = {
							["Scale"] = {
								["y"] = 1,
								["x"] = 1,
								["z"] = 0.949999988079071
							},
							["MeshId"] = "rbxassetid://132922517258698",
							["MeshType"] = Enum.MeshType.FileMesh,
							["TextureId"] = ""
						},
						["Joint"] = {
							["Part0"] = "BreastTexture",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.00100654228616,
									["x"] = -23.753343753911466,
									["z"] = -0.0015776988680143995
								},
								["Position"] = {
									["y"] = 0.34836864471435547,
									["x"] = 0.4629173278808594,
									["z"] = -0.119
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 7.673709013304556e-07,
									["x"] = -0.005727926538298948,
									["z"] = 3.9844767716377254e-08
								},
								["Position"] = {
									["y"] = 0.5000138282775879,
									["x"] = 0.2,
									["z"] = -0.25005149841308594
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.2237967252731323,
							["x"] = 1.1688451766967773,
							["z"] = 1.0382230281829834
						},
						["AdjustScale"] = {"Size"},
					},
					["Left Breasts"] = {
						["Instance"] = "Part",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "Torso",
							[2] = "BreastsRoot",
							[3] = "BreastTexture"
						},
						["Function"] = {"AreolaDecalCreate","BreastPhysics"},
						["Transparency"] = 0,
						["Name"] = "Left Breasts",
						["Mesh"] = {
							["Scale"] = {
								["y"] = 1,
								["x"] = 1,
								["z"] = 0.949999988079071
							},
							["MeshId"] = "rbxassetid://85193503766229",
							["MeshType"] = Enum.MeshType.FileMesh,
							["TextureId"] = ""
						},
						["Joint"] = {
							["Part0"] = "BreastTexture",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.00084944793525,
									["x"] = -23.758024141040217,
									["z"] = -0.000634690138446728
								},
								["Position"] = {
									["y"] = 0.348,
									["x"] = 0.463,
									["z"] = 0.115
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0.0000012838909969340095,
									["x"] = -0.005980470948580852,
									["z"] = 3.1865261728779645e-08
								},
								["Position"] = {
									["y"] = 0.5000457763671875,
									["x"] = -0.2,
									["z"] = -0.25006103515625
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.2237967252731323,
							["x"] = 1.1688451766967773,
							["z"] = 1.0382230281829834
						},
						["AdjustScale"] = {"Size"},
					},
					["NippleL"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://5270413936",
						["Color"] = 0.9973507482925269,
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "NippleL",
						["Parent"] = {
							[1] = "Torso",
							[2] = "BreastsRoot",
							[3] = "BreastTexture",
							[4] = "Left Breasts"
						},
						["Joint"] = {
							["Part0"] = "Left Breasts",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.00002982523485,
									["x"] = 0.00033097537997343055,
									["z"] = -0.0022091301382794084
								},
								["Position"] = {
									["y"] = -0.21349024772644043,
									["x"] = 0.2868417501449585,
									["z"] = 0.5333099365234375
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.11979091912508011,
							["x"] = 0.09057788550853729,
							["z"] = 0.09701091796159744
						},
						["AdjustScale"] = {"Size","CFrame"},
					},
					["NippleR"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://5270413632",
						["Color"] = 0.9973507482925269,
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "NippleR",
						["Parent"] = {
							[1] = "Torso",
							[2] = "BreastsRoot",
							[3] = "BreastTexture",
							[4] = "Right Breasts",
						},
						["Joint"] = {
							["Part0"] = "Right Breasts",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.00003665542401,
									["x"] = 0.00038563052015289865,
									["z"] = -0.002028779210023687
								},
								["Position"] = {
									["y"] = -0.21348357200622559,
									["x"] = -0.28683096170425415,
									["z"] = 0.5332927703857422
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.11979091912508011,
							["x"] = 0.09057788550853729,
							["z"] = 0.09701091796159744
						},
						["AdjustScale"] = {"Size","CFrame"},
					},
				},
				Butts = {
					["Right Butt"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6349489786",
						["Color"] = "Base",
						["Function"] = {"ButtPhysics"},
						["Transparency"] = 0,
						["Name"] = "Right Butt",
						["Parent"] = {
							[1] = "Torso"
						},
						["Joint"] = {
							["Part0"] = "Torso",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 179.999991348578,
									["x"] = -5.000017783793032,
									["z"] = -20.00003356913169
								},
								["Position"] = {
									["y"] = -0.93515944480896,
									["x"] = 0.4845085144042969,
									["z"] = 0.22857952117919922
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0.000008537736462515939,
									["x"] = -0.0000029882077618805785,
									["z"] = -8.270934742506061e-07
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.3673850297927856,
							["x"] = 1.2358603477478027,
							["z"] = 1.3591563701629639
						},
						["AdjustScale"] = {"Size","CFrame","CFrame1"},
					},
					["Right Butt UV"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://9067214532",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "Right Butt UV",
						["Parent"] = {
							[1] = "Torso",
							[2] = "Right Butt"
						},
						["Joint"] = {
							["Part0"] = "Right Butt",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -176.89399014427138,
									["x"] = -19.636080109018394,
									["z"] = -5.367550263031418
								},
								["Position"] = {
									["y"] = 0.009520530700683594,
									["x"] = 0.023195981979370117,
									["z"] = -0.10772705078125
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.4147318601608276,
							["x"] = 1.2462886571884155,
							["z"] = 1.063234567642212
						}
					},
					["Right Butt Skin"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://17106927899",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "Right Butt Skin",
						["Parent"] = {
							[1] = "Torso",
							[2] = "Right Butt",
							[3] = "Right Butt UV"
						},
						["Joint"] = {
							["Part0"] = "Right Butt UV",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -0.00010159872518758831,
									["x"] = -0.0002126963596224283,
									["z"] = 0.00016392405806088292
								},
								["Position"] = {
									["y"] = 0.00026720762252807617,
									["x"] = 0.004614591598510742,
									["z"] = 0.00027561187744140625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.3850313425064087,
							["x"] = 1.2357773780822754,
							["z"] = 1.0578453540802002
						}
					},
					["Left Butt UV"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://9067214532",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "Left Butt UV",
						["Parent"] = {
							[1] = "Torso",
							[2] = "Left Butt"
						},
						["Joint"] = {
							["Part0"] = "Left Butt",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 176.89419504994646,
									["x"] = -19.636892901529624,
									["z"] = 5.366247404447238
								},
								["Position"] = {
									["y"] = 0.00825047492980957,
									["x"] = -0.024627208709716797,
									["z"] = -0.10852622985839844
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.4149999618530273,
							["x"] = 1.2459999322891235,
							["z"] = 1.062999963760376
						}
					},
					["Left Butt Skin"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://17106927899",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "Left Butt Skin",
						["Parent"] = {
							[1] = "Torso",
							[2] = "Left Butt",
							[3] = "Left Butt UV"
						},
						["Joint"] = {
							["Part0"] = "Left Butt UV",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0.0002586932845387132,
									["x"] = 0.0007695702203900305,
									["z"] = -0.00029882064591253807
								},
								["Position"] = {
									["y"] = 0.002922534942626953,
									["x"] = -0.0018463134765625,
									["z"] = 0.0004405975341796875
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.3850783109664917,
							["x"] = 1.2358192205429077,
							["z"] = 1.0578819513320923
						}
					},
					["Left Butt"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6349489786",
						["Color"] = "Base",
						["Function"] = {"ButtPhysics"},
						["Transparency"] = 0,
						["Name"] = "Left Butt",
						["Parent"] = {
							[1] = "Torso"
						},
						["Joint"] = {
							["Part0"] = "Torso",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 179.999991348578,
									["x"] = -5.000017783793032,
									["z"] = 19.999960144598113
								},
								["Position"] = {
									["y"] = -0.9351599216461182,
									["x"] = -0.4805750846862793,
									["z"] = 0.24662399291992188
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.3673850297927856,
							["x"] = 1.2358603477478027,
							["z"] = 1.3591563701629639
						},
						["AdjustScale"] = {"Size","CFrame","CFrame1"},
					},
				},
				Main =    {

					["TorsoMesh2"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://13755434958",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "TorsoMesh2",
						["Parent"] = {
							[1] = "Torso",
							[2] = "TorsoMesh"
						},
						["Joint"] = {
							["Part0"] = "TorsoMesh",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.998084545135498,
							["x"] = 2.077857255935669,
							["z"] = 0.966502845287323
						}
					},

					["ShirtTexture"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://13755434958",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "ShirtTexture",
						["Parent"] = {
							[1] = "Torso",
							[2] = "TorsoMesh",
							[3] = "TorsoMesh2"
						},
						["Joint"] = {
							["Part0"] = "TorsoMesh2",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0.000027321046543082452,
									["x"] = 8.414526155370115e-10,
									["z"] = 0.00007513312307429828
								},
								["Position"] = {
									["y"] = 0.0006659030914306641,
									["x"] = -0.00005054473876953125,
									["z"] = 0.00054931640625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.0047788619995117,
							["x"] = 2.0999999046325684,
							["z"] = 0.9861152768135071
						}
					},
					["PantsTexture"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://13755434958",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "PantsTexture",
						["Parent"] = {
							[1] = "Torso",
							[2] = "TorsoMesh",
							[3] = "TorsoMesh2"
						},
						["Joint"] = {
							["Part0"] = "TorsoMesh2",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0.000013660376711581505,
									["x"] = 4.201385512026047e-10,
									["z"] = 0.00003756656805092513
								},
								["Position"] = {
									["y"] = 0.009999990463256836,
									["x"] = 0.0030002593994140625,
									["z"] = 0.00656890869140625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.005000114440918,
							["x"] = 2.0999999046325684,
							["z"] = 0.9928628206253052
						}
					}
				},
			},
			ClemonMale =   {
				Limbs = {},
				Breasts = {},
				Butts = {				["Right Butt"] = {
					["Instance"] = "Mesh",
					["MeshId"] = "rbxassetid://6349489786",
					["Color"] = "Base",
					["Parent"] = {
						[1] = "Torso"
					},
					["Function"] = {"ButtPhysics"},
					["Transparency"] = 0,
					["Name"] = "Right Butt",
					["Extra"] = {},
					["Joint"] = {
						["Part0"] = "Torso",
						["CFrame"] = {
							["Rotation"] = {
								["y"] = 179.999991348578,
								["x"] = -5.000017783793032,
								["z"] = -20.000028446489814
							},
							["Position"] = {
								["y"] = -0.93515944480896,
								["x"] = 0.4845085144042969,
								["z"] = 0.22857952117919922
							}
						},
						["CFrame1"] = {
							["Rotation"] = {
								["y"] = -0.00017747767561247107,
								["x"] = 0.00014343431128661913,
								["z"] = -0.00009069887208357151
							},
							["Position"] = {
								["y"] = -0.04167555645108223,
								["x"] = -0.04769861698150635,
								["z"] = 0.0037933674175292253
							}
						}
					},
					["Material"] = Enum.Material.SmoothPlastic,
					["Shape"] = Enum.PartType.Block,
					["Size"] = {
						["y"] = 1.3742135763168335,
						["x"] = 1.2064599990844727,
						["z"] = 1.0168464183807373
					}
				},	["Left Butt"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6349489786",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "Torso"
						},
						["Function"] = {"ButtPhysics"},
						["Transparency"] = 0,
						["Name"] = "Left Butt",
						["Extra"] = {},
						["Joint"] = {
							["Part0"] = "Torso",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 179.999991348578,
									["x"] = -5.000017783793032,
									["z"] = 19.999960144598113
								},
								["Position"] = {
									["y"] = -0.9351599216461182,
									["x"] = -0.4805750846862793,
									["z"] = 0.24662399291992188
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = -0.00006339245873824529,
									["x"] = 0.00014812934982564425,
									["z"] = -0.00017246195085402258
								},
								["Position"] = {
									["y"] = -0.04152219370007515,
									["x"] = 0.04775483161211014,
									["z"] = 0.0019189652521163225
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.3742135763168335,
							["x"] = 1.2064599990844727,
							["z"] = 1.0168464183807373
						}
					},},
				Main = {				["Penis"] = {
					["Instance"] = "Mesh",
					["MeshId"] = "rbxassetid://17248394821",
					["Color"] = "Base",
					["Parent"] = {
						[1] = "Torso",
						[2] = "SCBalls"
					},
					["Function"] = {"BreastPhysics",["createSurfaceAppearance"] = {{["ColorMap"] = "rbxassetid://17250389398", ["Color"] = "Dark"}}
					},
					["Transparency"] = 0,
					["Name"] = "Penis",
					["Extra"] = {
						["Decal"] = {
							["Transparency"] = 0,
							["Color3"] = "255,255,255",
							["ZIndex"] = 1,
							["Face"] = Enum.NormalId.Front,
							["Texture"] = ""
						}
					},
					["Joint"] = {
						["Part0"] = "SCBalls",
						["CFrame"] = {
							["Rotation"] = {
								["y"] = 4.0711274635819765e-13,
								["x"] = 3.9489766925051025e-11,
								["z"] = -5.0958205794686715e-18
							},
							["Position"] = {
								["y"] = 0.401,
								["x"] = -0.,
								["z"] = 0.152
							}
						},
						["CFrame1"] = {
							["Rotation"] = {
								["y"] = 0,
								["x"] = -0,
								["z"] = 0
							},
							["Position"] = {
								["y"] = -0.056,
								["x"] = 0,
								["z"] = -0.332
							}
						}
					},
					["Material"] = Enum.Material.SmoothPlastic,
					["Shape"] = Enum.PartType.Block,
					["Size"] = {
						["y"] = 0.5736297369003296,
						["x"] = 0.426300048828125,
						["z"] = 1.7439597845077515
					},
					["UV"] = false
				},
					["SCBalls"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://17248394631",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "Torso"
						},
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "SCBalls",
						["Extra"] = {},
						["Joint"] = {
							["Part0"] = "Torso",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 180.00000500895632,
									["x"] = -3.9489766925051025e-11,
									["z"] = 4.756078472647471e-18
								},
								["Position"] = {
									["y"] = -0.8132445812225342,
									["x"] = -0.0012555122375488281,
									["z"] = -0.2344989776611328
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0.438,
									["x"] = 0,
									["z"] = -0.223
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.8510900735855103,
							["x"] = 0.7754001617431641,
							["z"] = 0.45960021018981934
						},
						["UV"] = false

					},
					["PantsUVRight"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://9067214532",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "PantsUVRight",
						["Parent"] = {
							[1] = "Torso",
						},
						["Extra"] = {},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.192764401435852,
							["x"] = 1.0503069162368774,
							["z"] = 0.8960484862327576
						}
					},
					["PantsUVLeft"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://9067214532",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "PantsUVLeft",
						["Parent"] = {
							[1] = "Torso",
						},
						["Extra"] = {},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.1925383806228638,
							["x"] = 1.0505504608154297,
							["z"] = 0.8962461948394775
						}
					},
					["Right Butt Skin"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://17106927899",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "Torso",
							[2] = "PantsUVRight"
						},
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "Right Butt Skin",
						["Extra"] = {},
						["Joint"] = {
							["Part0"] = "PantsUVRight",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -0.00010159872518758831,
									["x"] = -0.0002126963596224283,
									["z"] = 0.00016392405806088292
								},
								["Position"] = {
									["y"] = 0.00022524081578012556,
									["x"] = 0.0038898377679288387,
									["z"] = 0.00023232511011883616
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.167502522468567,
							["x"] = 1.0416899919509888,
							["z"] = 0.8917033672332764
						}
					},
					["Core"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://9067214532",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "Torso",
							[2] = "JointGroin",
							[3] = "JointBase"
						},
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "Core",
						["Extra"] = {},
						["Joint"] = {
							["Part0"] = "JointBase",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.0000639761807,
									["x"] = -2.344961343396098e-10,
									["z"] = -3.742697345983765e-10
								},
								["Position"] = {
									["y"] = 0.020062685012817383,
									["x"] = -0.0201873779296875,
									["z"] = 0.000362396240234375
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.6742468476295471,
							["x"] = 1.3905601501464844,
							["z"] = 0.861075222492218
						},
						["UV"] = false,
					},
					["PantsUV"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://9067214532",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "Torso",
							[2] = "JointGroin",
							[3] = "JointBase",
							[4] = "Core"
						},
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "PantsUV",
						["Extra"] = {},
						["Joint"] = {
							["Part0"] = "Core",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 1.0644055539411293e-20,
									["x"] = -2.3449593555494214e-10,
									["z"] = 2.3507106929445118e-11
								},
								["Position"] = {
									["y"] = -0.005310773849487305,
									["x"] = 0,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.6925492286682129,
							["x"] = 1.4199999570846558,
							["z"] = 0.8795446157455444
						}
					},
					["TextPart"] = {
						["Instance"] = "Part",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "Torso",
							[2] = "JointGroin",
							[3] = "JointBase"
						},
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "TextPart",
						["Mesh"] = {
							["Scale"] = {
								["y"] = 0.535636842250824,
								["x"] = 0.5356369018554688,
								["z"] = 0.5356369018554688
							},
							["MeshId"] = "rbxassetid://6256925329",
							["MeshType"] = Enum.MeshType.FileMesh,
							["TextureId"] = ""
						},
						["Joint"] = {
							["Part0"] = "JointBase",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] =0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Extra"] = {
							["JointBase"] = {
								["Transparency"] = 0,
								["Color3"] = "110.00000104308128,110.00000104308128,111.00000098347664",
								["ZIndex"] = 1,
								["Face"] = Enum.NormalId.Front,
								["Texture"] = "rbxassetid://8097537036"
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.37226757407188416,
							["x"] = 0.3874383568763733,
							["z"] = 0.3225541114807129
						},
						["UV"] = false,
					},
					["JointBase"] = {
						["Instance"] = "Part",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "Torso",
							[2] = "JointGroin"
						},
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "JointBase",
						["Mesh"] = {
							["Scale"] = {
								["y"] = 0.535636842250824,
								["x"] = 0.5356369018554688,
								["z"] = 0.5356369018554688
							},
							["MeshId"] = "rbxassetid://6256925329",
							["MeshType"] = Enum.MeshType.FileMesh,
							["TextureId"] = ""
						},
						["Joint"] = {
							["Part0"] = "JointBase",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90,
									["x"] = -0,
									["z"] = -0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = -0.108,
									["x"] = 0,
									["z"] = 0.038
								}
							}
						},
						["Extra"] = {},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.37226757407188416,
							["x"] = 0.3874383568763733,
							["z"] = 0.3225541114807129
						}
					},
					["Left Butt Skin"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://17106927899",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "Torso",
							[2] = "PantsUVLeft"
						},
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "Left Butt Skin",
						["Extra"] = {},
						["Joint"] = {
							["Part0"] = "PantsUVLeft",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0.0002586932845387132,
									["x"] = 0.0007695702203900305,
									["z"] = -0.00029882064591253807
								},
								["Position"] = {
									["y"] = 0.0024635307490825653,
									["x"] = -0.0015563371125608683,
									["z"] = 0.00037139863707125187
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.1675420999526978,
							["x"] = 1.0417251586914062,
							["z"] = 0.8917341828346252
						}
					},

					["JointGroin"] = {
						["Instance"] = "Part",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "Torso"
						},
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "JointGroin",
						["Extra"] = {},
						["Joint"] = {
							["Part0"] = "Torso",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -0.00007461854128505093,
									["x"] = -0.00021856620977103174,
									["z"] = 0.000030206001184894998
								},
								["Position"] = {
									["y"] = -1.0466424226760864,
									["x"] = 0.0074176788330078125,
									["z"] = -0.07785677909851074
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = -0.000074618502202395,
									["x"] = 0.0002185642816933394,
									["z"] = 0.00009061715676380661
								},
								["Position"] = {
									["y"] = 0.04999983310699463,
									["x"] = 7.391947839420487e-13,
									["z"] = -0.09999775886535645
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.20000000298023224,
							["x"] = 0.20000000298023224,
							["z"] = 0.20000000298023224
						}
					},},

		
			},
			RoClothes1 =  {
				Breasts = {
					["Nipple.1"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxasset://17645756055.mesh",
						["Color"] = 0.9956726629181989,
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "Nipple.1",
						["Parent"] = {
							[1] = "Torso",
							[2] = "Right Breast"
						},
						["Joint"] = {
							["Part0"] = "Right Breast",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -0.995776694190744,
									["x"] = -10.821694518133903,
									["z"] = -89.83001275641489
								},
								["Position"] = {
									["y"] = -0.20323443412780762,
									["x"] = -0.5723209381103516,
									["z"] = 0.0015048980712890625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.06700000166893005,
							["x"] = 0.1289999932050705,
							["z"] = 0.1289999932050705
						},
						["AdjustScale"] = {"Size","CFrame"},
					},
					["Nipple"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxasset://17645756055.mesh",
						["Color"] = 0.9956726629181989,
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "Nipple",
						["Parent"] = {
							[1] = "Torso",
							[2] = "Left Breast"
						},
						["Joint"] = {
							["Part0"] = "Left Breast",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -0.9319453747458013,
									["x"] = 10.82187295682597,
									["z"] = -90.1579984403589
								},
								["Position"] = {
									["y"] = -0.20323443412780762,
									["x"] = -0.5723209381103516,
									["z"] = 0.0015048980712890625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.06700000166893005,
							["x"] = 0.1289999932050705,
							["z"] = 0.1289999932050705
						},
						["AdjustScale"] = {"Size","CFrame"},
					},
					["Left Breast"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxasset://17645666081.mesh",
						["Color"] = "Base",
						["Function"] = {"AreolaDecalCreate","BreastPhysics"},
						["Transparency"] = 0,
						["Name"] = "Left Breast",
						["Parent"] = {
							[1] = "Torso"
						},
						["Joint"] = {
							["Part0"] = "Torso",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -69.079932208862,
									["x"] = -9.819897012189793,
									["z"] = -10.775415717638836
								},
								["Position"] = {
									["y"] = 0.6354711055755615,
									["x"] = -0.2464752197265625,
									["z"] = -0.4506988525390625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0.4000053405761719,
									["x"] = 0.20001220703125,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.402999997138977,
							["x"] = 1.149999976158142,
							["z"] = 0.9800000190734863
						},
						["Physics"] = {
							["PhysicsRotationOffset"] = {
								X = "X",
								Y = "Z",
								Z = "Y",
							},
						},
						["Extra"] = {
							["Areola Decal 1"] = {
								["Transparency"] = 0,
								["Color3"] = "255,167.00000524520874,169.00000512599945",
								["ZIndex"] = 1,
								["Face"] = Enum.NormalId.Left,
								["Texture"] = "rbxasset://6667257628.png"
							},
							["Areola Decal 2"] = {
								["Transparency"] = 0,
								["Color3"] = "255,167.00000524520874,169.00000512599945",
								["ZIndex"] = 1,
								["Face"] = Enum.NormalId.Left,
								["Texture"] = "rbxasset://6667257628.png"
							}
						},
					},


					["Right Breast"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxasset://17645666081.mesh",
						["Color"] = "Base",
						["Function"] = {'AreolaDecalCreate',"BreastPhysics"},
						["Transparency"] = 0,
						["Name"] = "Right Breast",
						["Parent"] = {
							[1] = "Torso"
						},
						["Joint"] = {
							["Part0"] = "Torso",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -110.92005230952682,
									["x"] = 9.819924332946474,
									["z"] = -10.775247524230524
								},
								["Position"] = {
									["y"] = 0.6354711055755615,
									["x"] = 0.2464752197265625,
									["z"] = -0.4506988525390625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0.4000053405761719,
									["x"] = 0.20001220703125,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.402999997138977,
							["x"] = 1.149999976158142,
							["z"] = 0.9800000190734863
						},
						["Physics"] = {
							["PhysicsRotationOffset"] = {
								X = "X",
								Y = "Z",
								Z = "Y",
							},
						},
						["Extra"] = {
							["Areola Decal 1"] = {
								["Transparency"] = 0,
								["Color3"] = "255,167.00000524520874,169.00000512599945",
								["ZIndex"] = 1,
								["Face"] = Enum.NormalId.Left,
								["Texture"] = "rbxasset://6667257628.png"
							},
							["Areola Decal 2"] = {
								["Transparency"] = 0,
								["Color3"] = "255,167.00000524520874,169.00000512599945",
								["ZIndex"] = 1,
								["Face"] = Enum.NormalId.Left,
								["Texture"] = "rbxasset://6667257628.png"
							}
						},
					},	
				},
				Butts = {
					["Right Butt"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxasset://13181475663.mesh",
						["Color"] = "Base",
						["Function"] = {"ButtPhysics"},
						["Transparency"] = 0,
						["Name"] = "Right Butt",
						["Parent"] = {
							[1] = "Torso"
						},
						["Joint"] = {
							["Part0"] = "Torso",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -179.9999230466863,
									["x"] = -0.0045233132050424415,
									["z"] = 0.0001938536211066386
								},
								["Position"] = {
									["y"] = -0.962014377117157,
									["x"] = 0.5320003628730774,
									["z"] = 0.3290000855922699
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.2389999628067017,
							["x"] = 1.2519999742507935,
							["z"] = 1.2630000114440918
						}
					},
					["Left Butt"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxasset://13181475662.mesh",
						["Color"] = "Base",
						["Function"] = {"ButtPhysics"},
						["Transparency"] = 0,
						["Name"] = "Left Butt",
						["Parent"] = {
							[1] = "Torso"
						},
						["Joint"] = {
							["Part0"] = "Torso",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -179.99995036744298,
									["x"] = -0.004607379059955146,
									["z"] = 0.0001910779187725787
								},
								["Position"] = {
									["y"] = -0.9620146155357361,
									["x"] = -0.5320006608963013,
									["z"] = 0.3290000855922699
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.2389999628067017,
							["x"] = 1.2519999742507935,
							["z"] = 1.2630000114440918
						}
					},
				},
				Main = {},
				Limbs = {
					["Left Leg Mesh"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxasset://7332360863.mesh",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "Left Leg Mesh",
						["Parent"] = {
							[1] = "Left Leg"
						},
						["Joint"] = {
							["Part0"] = "Left Leg",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.00000250447816,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0.06270003318786621,
									["x"] = -0.035999298095703125,
									["z"] = 0.04400062561035156
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.180000066757202,
							["x"] = 1.2130000591278076,
							["z"] = 1.2009999752044678
						}
					},
					["Right Leg Mesh"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxasset://7332415457.mesh",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "Right Leg Mesh",
						["Parent"] = {
							[1] = "Right Leg"
						},
						["Joint"] = {
							["Part0"] = "Right Leg",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.00000250447816,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0.06270003318786621,
									["x"] = 0.035999298095703125,
									["z"] = 0.04400062561035156
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.180000066757202,
							["x"] = 1.2130000591278076,
							["z"] = 1.2009999752044678
						}
					},
					["Left Arm Mesh"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxasset://11617989163.mesh",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "Left Arm Mesh",
						["Parent"] = {
							[1] = "Left Arm"
						},
						["Joint"] = {
							["Part0"] = "Left Arm",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -179.999991348578,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0.034999847412109375,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2,
							["x"] = 1,
							["z"] = 1
						}
					},
					["Right Arm Mesh"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxasset://11617988681.mesh",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "Right Arm Mesh",
						["Parent"] = {
							[1] = "Right Arm"
						},
						["Joint"] = {
							["Part0"] = "Right Arm",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -179.999991348578,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = -0.034999847412109375,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2,
							["x"] = 1,
							["z"] = 1
						}
					},
					["Torso Mesh"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxasset://13181228593.mesh",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "Torso Mesh",
						["Parent"] = {
							[1] = "Torso"
						},
						["Joint"] = {
							["Part0"] = "Torso",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.059999942779541,
							["x"] = 2.0399999618530273,
							["z"] = 1.059999942779541
						}
					},
				},
				NoUV = true,



			}    ,

		}
	end



	function Function.PlayerDataDefault()
		return {

			CurrentClothes = {},
			PartList = Function.PartListDefault(),
			BreastsScale = 1,
			ButtsScale = 1,
			BreastsBounce = 1, -- ✅ NEW: Physics bounce multiplier
			ButtsBounce = 1,   -- ✅ NEW: Physics bounce multiplier
			BodyPartPhysics = true,
			CurrentPartList = {
				Organ = {},
				Clothes = {},
				Accessory = {},
				BodyPartPhysics = {},
				AreolaDecal = {},		
				RealtimeUpdateList = {
      				["Mesh"] = {},
					["Accessory"] = {}
				},
			},
			BodyPhysics = true,
			colorConfig = {
				Values = {
					["163, 162, 165"] = 0,
					["134, 133, 135"] = 0.17,
					["110, 110, 111"] = 0.32,
				}
			},
			UVToggle = false,
			deferredWelds = {},
			SelectedMorph = Function.PartListDefault().ClemonFemale
		}
	end
	-- Morph state is local to this client. A client-created Workspace folder
	-- cannot replicate selections to other clients or act as a shared registry.
	local PlayerData = {
		[Player.Name] = Function.PlayerDataDefault()
	}

	local Method2BodyPart = {
		"Torso",
		"Left Arm",
		"Right Arm",
		"Left Leg",
		"Right Leg",
		"Head",
	}

	local R6Map = {
		["Head"] = {
			Size = Vector3.new(2, 1, 1),
			Offset = CFrame.new(0, 1.5, 0)
		},
		["Torso"] = {
			Size = Vector3.new(2, 2, 1),
			Offset = CFrame.new(0,0,0)
		},
		["Right Arm"] = {
			Size = Vector3.new(1, 2, 1),
			Offset = CFrame.new(1.5, 0, 0)
		},
		["Left Arm"] = {
			Size = Vector3.new(1, 2, 1),
			Offset = CFrame.new(-1.5, 0, 0)
		},
		["Right Leg"] = {
			Size = Vector3.new(1, 2, 1),
			Offset = CFrame.new(0.5, -2, 0)
		},
		["Left Leg"] = {
			Size = Vector3.new(1, 2, 1),
			Offset = CFrame.new(-0.5, -2, 0)
		}
	}

	local R6Joints = {
		["RootJoint"] = {
			C0 = CFrame.new() * CFrame.fromEulerAnglesXYZ(math.rad(-90),math.rad(180),math.rad(0)),
			C1 = CFrame.new() * CFrame.fromEulerAnglesXYZ(math.rad(-90),math.rad(180),math.rad(0)),
			Part0 = "HumanoidRootPart",
			Part1 = "Torso"
		},
		["Left Hip"] = {
			C0 = CFrame.new(-1,-1,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(-90),math.rad(0)),
			C1 = CFrame.new(-0.5,1,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(-90),math.rad(0)),
			Part0 = "Torso",
			Part1 = "Left Leg"
		},
		["Left Shoulder"] = {
			C0 = CFrame.new(-1,0.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(-90),math.rad(0)),
			C1 = CFrame.new(0.5,0.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(-90),math.rad(0)),
			Part0 = "Torso",
			Part1 = "Left Arm"
		},
		["Right Hip"] = {
			C0 = CFrame.new(1,-1,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(90),math.rad(0)),
			C1 = CFrame.new(0.5,1,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(90),math.rad(0)),
			Part0 = "Torso",
			Part1 = "Right Leg"
		},
		["Right Shoulder"] = {
			C0 = CFrame.new(1,0.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(90),math.rad(0)),
			C1 = CFrame.new(-0.5,0.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(90),math.rad(0)),
			Part0 = "Torso",
			Part1 = "Right Arm"
		},
		["Neck"] = {
			C0 = CFrame.new(0,1,0) * CFrame.fromEulerAnglesXYZ(math.rad(-90),math.rad(180),math.rad(0)),
			C1 = CFrame.new(0,-0.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(-90),math.rad(180),math.rad(0)),
			Part0 = "Torso",
			Part1 = "Head"
		}
	}

	local BodyPartSize = {
		["Head"] = Vector3.new(2, 1, 1),
		["Torso"] = Vector3.new(2, 2, 1),
		["Left Arm"] = Vector3.new(1, 2, 1),
		["Left Leg"] = Vector3.new(1, 2, 1),
		["Right Arm"] = Vector3.new(1, 2, 1),
		["Right Leg"] = Vector3.new(1, 2, 1),
		["HumanoidRootPart"] = Vector3.new(2, 2, 1),
	}


	function Function.MultiplyCalculate(Base, Default)
		local X = Base.X / Default.X
		local Y = Base.Y / Default.Y
		local Z = Base.Z / Default.Z

		return X,Y,Z
	end

	function Function.TabletoVector(Table)
		return Vector3.new(Table["x"],Table["y"],Table["z"])
	end

	function Function.StringtoColor3(str)
		local r, g, b = str:match("([^,]+),([^,]+),([^,]+)")
		return Color3.fromRGB(math.round(tonumber(r)), math.round(tonumber(g)), math.round(tonumber(b)))
	end
	function Function.TabletoString(v, spacehierachys, usesemicolon, depth)
		if type(v) ~= 'table' then
			if type(v) == 'string' then
				return '"' .. v .. '"'
			else
				return tostring(v)
			end
		elseif not next(v) then
			return '{}'
		end
		local spaces = 4
		depth = depth or 1

		local space = (" "):rep(depth * spaces)
		local sep = usesemicolon and ";" or ","
		local concatenationBuilder = {"{"}

		for k, x in next, v do
			table.insert(concatenationBuilder, ("\n%s[%s] = %s%s"):format(
				space,
				type(k)=='number' and tostring(k) or ('"%s"'):format(tostring(k)),
				Function.TabletoString(x, spaces, usesemicolon, depth+1),
				sep))
		end

		local s = table.concat(concatenationBuilder)
		return ("%s\n%s}"):format(s:sub(1, -2), space:sub(1, -spaces-1))
	end
	function Function.StringtoTable(str)
		local tbl = {}
		for key, value in str:gmatch('%[\"(.-)\"%] = \"(.-)\"') do
			tbl[key] = value
		end
		return tbl

	end

	function Function.Table2CF(Table)
		if type(Table) ~= "table" then return Table end
		local Rotation = Table["Rotation"]
		local Position = Table["Position"]
		local CF = CFrame.new(Position.x,Position.y,Position.z)

		local CA = CFrame.fromEulerAnglesYXZ(math.rad(Rotation.x),math.rad(Rotation.y),math.rad(Rotation.z))

		return CF*CA
	end

	function Function.DarkenColor(color,amount)
		return color:Lerp(Color3.new(0,0,0), amount)
	end


	function Function.AreolaDecalCreate(ObjectInstance, Character, Extra, Data)
		local Decal = Instance.new("Decal", ObjectInstance)
		Decal.Color3 = Color3.fromRGB(110, 110, 111)
		Decal.Texture = "http://www.roblox.com/asset/?id=9065282081"
		Decal.Face = Enum.NormalId.Right
		Decal.Name = "Areola Decal"
		PlayerData[Data].CurrentPartList.AreolaDecal[Decal] = ObjectInstance



		Decal.Color3 = Function.DarkenColor(Character.Torso.Color,0.32)
	end

	function Function.createSurfaceAppearance(ObjectInstance, Character, Extra, Data, Data2)
		pcall(function()
		if not RunService:IsStudio() then
			local ColorMap, Color = Data2["ColorMap"],Data2["Color"]
			if not ObjectInstance:IsA("MeshPart") then
				warn("Unavatar: SurfaceAppearance requires a MeshPart: " .. ObjectInstance:GetFullName())
				return
			end
			if Color == "Dark" then
				Color = ObjectInstance.Color:Lerp(Color3.new(0, 0, 0), 0.35)
			end
			if typeof(Color) ~= "Color3" then Color = ObjectInstance.Color end
			local AssetService = game:GetService("AssetService")
			local SurfaceAppearance = AssetService:CreateSurfaceAppearanceAsync({
				ColorMap = Content.fromUri(ColorMap)
			})
			SurfaceAppearance.Name = "SurfaceAppearance"
			SurfaceAppearance.Color = Color
			SurfaceAppearance.AlphaMode = Enum.AlphaMode.Overlay
			SurfaceAppearance.Parent = ObjectInstance
		else
			warn("Studio Runtime Detected - Surface Appearance Invalid!")
			return nil
		end
		end)
	end

	function Function.ApplyUV(ObjectInstance, Character, Extra, Data)
		local objectName = ObjectInstance.Name:lower()
		if objectName:find("uv") or objectName:find("texture") then

			local texture = nil
			if (objectName:find("shirt") or objectName:find("boob") or objectName:find("breast") or objectName:find("torso") or objectName:find("arm")) and Extra.Shirt then
				texture = Extra.Shirt.ShirtTemplate
			elseif (objectName:find("pant") or objectName:find("butt") or objectName:find("ass") or objectName:find("leg")) and Extra.Pants then
				texture = Extra.Pants.PantsTemplate
			end
			if texture then
				if ObjectInstance:IsA("MeshPart") then
					ObjectInstance.TextureID = texture
				else
					local mesh = ObjectInstance:FindFirstChildOfClass("SpecialMesh")
					if mesh then
						mesh.TextureId = texture
					else
						warn("Unavatar: UV target has no mesh texture property: " .. ObjectInstance:GetFullName())
					end
				end
			end
			ObjectInstance.Transparency = 0.02

		end
	end

	function Function.SpringCreate(Object, Base, Target, Velocity, Speed, Damper, PositionOffset, Position, RotationOffset, Rotation, Data , Scale)
		if not Spring then
			warn("Unavatar: Spring dependency unavailable; spring physics is disabled.")
			return
		end
		local Weld = Object:FindFirstChildOfClass("Motor6D")
		if not Weld then
			warn("Unavatar: cannot initialize physics; missing Motor6D on " .. Object:GetFullName())
			return
		end
		local CF = Weld.C0
		local CF1 = Weld.C1

		local Spring = Spring.new(Vector3.new(0,0,0))
		Spring.Target = Target;
		Spring.Velocity = Velocity;
		Spring.Speed = Speed;
		Spring.Damper = Damper;

		if Object:GetAttribute("PhysicsRotationOffset") ~= nil then
			RotationOffset = Function.StringtoTable(Object:GetAttribute("PhysicsRotationOffset"))
		end

		PlayerData[Data].CurrentPartList.BodyPartPhysics[Object] = {
			Spring = Spring,
			Base = Base,
			Weld = Weld,
			CF = CF,
			CF1 = CF1,
			OriginCFrame = Base.CFrame,
			PositionOffset = PositionOffset,
			Position = Position,
			RotationOffset = RotationOffset,
			Rotation = Rotation,
			Size = Object.Size,
			Scale = Scale,
		}
	end

	function Function.CFrameMultiply(CF, Multiply)
		return CFrame.new(
			CF.Position.X * Multiply.X,
			CF.Position.Y * Multiply.Y,
			CF.Position.Z * Multiply.Z
		) * CF.Rotation
	end

	function Function.Vector3Multiply(Vector, Multiply)
		return Vector3.new(
			Vector.X * Multiply.X,
			Vector.Y * Multiply.Y,
			Vector.Z * Multiply.Z
		)
	end

	function Function.CompareVector3(Vector1, Vector2)
		return math.abs(Vector1.X) <= Vector2.X,  math.abs(Vector1.Y) <= Vector2.Y, math.abs(Vector1.Z) <= Vector2.Z

	end

	function Function.FallenPartCheck(Object)
		if Object:IsA("BasePart") then
			return Object.Position.Y < game.Workspace.FallenPartsDestroyHeight
		end
	end

	function Function.BreastPhysics(ObjectInstance, Character, Extra, Data)
		if PlayerData[Data].BodyPartPhysics and not PlayerData[Data].UVToggle then
			local Torso = Character:FindFirstChild("Torso")

			if Torso then
				local Rotation = {
					X = 2.5,
					Y = -5,
					Z = -2
				}
				local Position = {
					X = 0,
					Y = 2,
					Z = 0
				}	
				Function.SpringCreate(
					ObjectInstance, 
					Torso, 
					Vector3.new(1,1,1) * 5, 
					Vector3.new(0,0,0), 
					10 / PlayerData[Data].BreastsBounce, 
					0.2 / PlayerData[Data].BreastsBounce, 
					{
						X = "Y",
						Y = "Z",
						Z = "X",
					},
					{
						X = 0,
						Y = 0,
						Z = 0
					},
					{
						X = "Y",
						Y = "Z",
						Z = "X",
					},
					{
						X = 5,
						Y = -5,
						Z = 5
					},
					Data
				)

			end
		end
	end

	function Function.BreastUVPhysics(ObjectInstance, Character, Extra, Data)
		if PlayerData[Data].BodyPartPhysics and PlayerData[Data].UVToggle then
			local Torso = Character:FindFirstChild("Torso")

			if Torso then
				local Rotation = {
					X = 2.5,
					Y = -5,
					Z = 0
				}
				local Position = {
					X = 0,
					Y = 0,
					Z = 0
				}	

				Function.SpringCreate(
					ObjectInstance, 
					Torso, 
					Vector3.new(1,1,1) * 3.2, 
					Vector3.new(0,0,0), 
					7.5 / PlayerData[Data].BreastsBounce, 
					0.35 / PlayerData[Data].BreastsBounce,  
					{
						X = "Y",
						Y = "Z",
						Z = "X",
					},
					{
						X = 0,
						Y = 0,
						Z = 0
					},
					{
						X = "Y",
						Y = "Z",
						Z = "Z",
					},
					{
						X = 5,
						Y = -5,
						Z = 5
					},
					Data
				)

			end
		end
	end


	function Function.ButtPhysics(ObjectInstance, Character, Extra, Data)
		if PlayerData[Data].BodyPartPhysics then
			local Torso = Character:FindFirstChild("Torso")

			if Torso then
				local Rotation = {
					X = 2.5,
					Y = -5,
					Z = -2
				}
				local Position = {
					X = 0.5/100,
					Y = 0.5/95,
					Z = 0.5/100
				}	

				Function.SpringCreate(
					ObjectInstance, 
					Torso, 
					Vector3.new(1,1,1) * 5, 
					Vector3.new(0,0,0), 
					15 / PlayerData[Data].ButtsBounce, 
					0.065 / PlayerData[Data].ButtsBounce, 
					{
						X = "X",
						Y = "Y",
						Z = "Z",
					},
					Position,
					{
						X = "Z",
						Y = "Y",
						Z = "X",
					},
					Rotation,
					Data,
					true
				)

			end
		end
	end


	function Function.CreateR6(CF)
		local R6 = Instance.new("Model")
		local R6Humanoid = Instance.new("Humanoid", R6)

		local RootPart = Instance.new("Part", R6)
		RootPart.Name = "HumanoidRootPart"
		RootPart.Size = Vector3.new(2,2,1)
		RootPart.Anchored = true
		RootPart.Transparency = 1

		R6.PrimaryPart = RootPart

		for Name, Property in pairs(R6Map) do
			local Part = Instance.new("Part", R6)
			Part.Size = Property.Size
			Part.CFrame = RootPart.CFrame * Property.Offset
			Part.Anchored = true
			Part.Name = Name

			if Name == "Head" then
				local SpecialMesh = Instance.new("SpecialMesh", Part)
				SpecialMesh.MeshType = Enum.MeshType.Head
				SpecialMesh.Scale = Vector3.new(1.25, 1.25, 1.25)
			end
		end

		for Name, Property in pairs(R6Joints) do
			local Joint = Instance.new("Motor6D",R6[Property["Part0"]])
			Joint.Name = Name
			Joint.C0 = Property["C0"]
			Joint.C1 = Property["C1"]
			Joint.Part0 = Property["Part0"]
			Joint.Part1 = Property["Part1"]
		end


		return R6
	end

	function Function.PlayerDataAdd(Name)
		if not PlayerData[Name] then
			PlayerData[Name] = Function.PlayerDataDefault()
		end
	end

	function Function.Weld(PartConfig, Character,Extra,Data)
		task.spawn(function()
			local INSTANCE = PartConfig["Instance"]
			local NAME = PartConfig["Name"]
			print("Processing "..NAME)
			local CFRAME = PartConfig["Joint"]["CFrame"]
			local CFRAME1 = PartConfig["Joint"]["CFrame1"]

			local TRANSPARENCY = PartConfig["Transparency"]
			local MATERIAL = PartConfig["Material"]
			local COLOR = PartConfig["Color"]

			local PARENT = PartConfig["Parent"]
			local FUNCTION = PartConfig["Function"]

			local SCALE = PartConfig["Scale"]
			local SIZE = PartConfig["Size"]
			local ADJUSTSCALE = PartConfig["AdjustScale"]

			local MESHID = PartConfig["MeshId"]
			local TEXTUREID = PartConfig["TextureId"]

			local SHAPE = PartConfig["Shape"]

			local PHYSICS = PartConfig["Physics"]
			local EXTRA = PartConfig["Extra"]

			if PARENT[1] == nil then
				PARENT[1] = "Torso"
			end
			local BodyPart = Character.Morph:FindFirstChild(PARENT[1])
			if not BodyPart or BodyPartSize[BodyPart.Name] == nil then
				BodyPart = Character.Torso
			end
			if BodyPart then
				local XMultiply, YMultiply, ZMultiply = Function.MultiplyCalculate(BodyPart.Size, BodyPartSize[BodyPart.Name])
				local ObjectInstance
				print(XMultiply,YMultiply,ZMultiply)
				local Parent = Character.Morph
				local Scale = 1

				for Index = 1, #PARENT do
					if Parent == nil then break end
					Parent = Parent:FindFirstChild(PARENT[Index])
				end

				if Parent == nil then warn("Parent of "..NAME.." is missing!... Missing Parent: "..PARENT[#PARENT]..".. Deferring Weld.") 
					if not PlayerData[Data].deferredWelds[PARENT[#PARENT]] then
						PlayerData[Data].deferredWelds[PARENT[#PARENT]] = {PartConfig}
					else
						table.insert(PlayerData[Data].deferredWelds[PARENT[#PARENT]], PartConfig)
					end
					return end

				if SCALE  then

					local scale = Function.TabletoVector(SIZE)
					if PlayerData[Data][SCALE] >= 1 then
						Scale = 1 + ((PlayerData[Data][SCALE] - 1) / 5)
					else
						Scale = 1 + ((PlayerData[Data][SCALE] - 1) / 10)
					end
					if PlayerData[Data][SCALE] == 1 then Scale = 1 end

					if ADJUSTSCALE == nil or ADJUSTSCALE ~= nil and table.find(ADJUSTSCALE, "Size") ~= nil  then
						SIZE = Function.Vector3Multiply(scale, {X= Scale, Y = Scale, Z = Scale})
					end
					if ADJUSTSCALE == nil or ADJUSTSCALE ~= nil and table.find(ADJUSTSCALE, "CFrame1") ~= nil  then

						CFRAME1 = Function.CFrameMultiply(Function.Table2CF(CFRAME1), {X= Scale, Y = Scale, Z = Scale})
					end
					if  ADJUSTSCALE ~= nil and table.find(ADJUSTSCALE, "CFrame") ~= nil  then
						CFRAME = Function.CFrameMultiply(Function.Table2CF(CFRAME), {X= Scale, Y = Scale, Z = Scale})
					end
				end

				if INSTANCE == "Mesh" then
					local ok, result = pcall(function()
						return IS:CreateMeshPartAsync(MESHID, Enum.CollisionFidelity.Box, Enum.RenderFidelity.Performance)
					end)
					if not ok or not result then
						warn("Unavatar: failed to create mesh " .. tostring(MESHID) .. ": " .. tostring(result))
						return
					end
					ObjectInstance = result
					if TEXTUREID ~= nil then ObjectInstance.TextureID = TEXTUREID end
				end

				if INSTANCE == "Part" then
					local MeshConfig = PartConfig["Mesh"]

					ObjectInstance = Instance.new("Part")
					if SHAPE ~= nil then ObjectInstance.Shape = SHAPE end

					if MeshConfig ~= nil then
						local Mesh = Instance.new("SpecialMesh",ObjectInstance)
						Mesh.Name = NAME..".Mesh"

						local scale = Function.TabletoVector(MeshConfig["Scale"])
						Mesh.Scale = scale
						Mesh.MeshId = MeshConfig["MeshId"]
						Mesh.MeshType = MeshConfig["MeshType"]
						Mesh.TextureId = MeshConfig["TextureId"]
						if MeshConfig["MeshType"] == Enum.MeshType.FileMesh then
							Mesh.Scale = Function.Vector3Multiply(scale, {X = XMultiply, Y = YMultiply, Z = ZMultiply})
							if SCALE then
								warn("SET SCALE")
								warn(Scale)
								Mesh.Scale = Function.Vector3Multiply(Mesh.Scale, {X= Scale, Y = Scale, Z = Scale})
							end
						end
					end
				end

				if EXTRA ~= nil then
					for Name, Property in pairs(EXTRA) do

						local Instance = Instance.new("Decal",ObjectInstance)
						Instance.Name = Name
						Instance.Transparency = Property["Transparency"]
						Instance.ZIndex = Property["ZIndex"]
						Instance.Face = Property["Face"]
						Instance.Texture = Property["Texture"] or ""
						local decalColor = Property["Color3"]
						if type(decalColor) == "string" and decalColor:find(",") then
							Instance.Color3 = Function.StringtoColor3(decalColor)
						else
							Instance.Color3 = Function.DarkenColor(Character.Torso.Color, 0.32)
						end
					end
				end


				ObjectInstance.CanCollide = false
				ObjectInstance.CanQuery = false
				ObjectInstance.CanTouch = false
				ObjectInstance.Massless = true

				ObjectInstance.Name = NAME
				ObjectInstance.Transparency = TRANSPARENCY
				ObjectInstance.Material = MATERIAL


				local WeldInstance = Instance.new("Motor6D", ObjectInstance)
				WeldInstance.Name = NAME.." Weld"

				local scale = Function.TabletoVector(SIZE)

				ObjectInstance.Parent = Parent

				ObjectInstance.Size = Function.Vector3Multiply(scale, {X = XMultiply, Y = YMultiply, Z = ZMultiply})

				WeldInstance.C0 = Function.CFrameMultiply(Function.Table2CF(CFRAME), {X = XMultiply, Y = YMultiply, Z = ZMultiply})
				WeldInstance.C1 = Function.CFrameMultiply(Function.Table2CF(CFRAME1), {X = XMultiply, Y = YMultiply, Z = ZMultiply})

				WeldInstance.Part0 = Parent
				WeldInstance.Part1 = ObjectInstance
				if PHYSICS and PHYSICS["PhysicsRotationOffset"] then
					ObjectInstance:SetAttribute("PhysicsRotationOffset",Function.TabletoString(PartConfig["Physics"]["PhysicsRotationOffset"]))
				end

				if COLOR ~= nil and COLOR ~= "Base" then
					ObjectInstance.Color = Function.DarkenColor(Character.Torso.Color,PlayerData[Data].colorConfig.Values["110, 110, 111"])

				else
					ObjectInstance.Color = Character.Torso.Color
				end


				if FUNCTION ~= "" then
					if typeof(FUNCTION) == "string" then
						Function[FUNCTION](ObjectInstance, Character, Extra, Data)
					elseif typeof(FUNCTION) == "table" then
						for i, v in pairs(FUNCTION) do
							if typeof(i) == "number" then
							Function[v](ObjectInstance, Character, Extra, Data)
							else
								Function[i](ObjectInstance, Character, Extra, Data,v)
							end
						end
					end
				end

				if Extra.UVToggle then
					if NAME:lower():find("nipple") 
						or NAME:lower():find("butt")  then
						ObjectInstance.Transparency = 1
					end
					if NAME:lower():find("skin") then
						ObjectInstance.Transparency = 0
					end
					if PartConfig["UV"] ~= nil and PartConfig["UV"] == false then
						ObjectInstance.Transparency = 1
					end
					for i,v in pairs(PlayerData[Data].CurrentPartList.AreolaDecal) do
						if v:FindFirstChildOfClass("Decal") then
							v:FindFirstChildOfClass("Decal"):Destroy()
						end
					end
					if Character.Morph:FindFirstChild("Closed") then
						Character.Morph.Closed:Destroy()
					end
					Function.ApplyUV(ObjectInstance, Character, Extra, Data)
				end

				PlayerData[Data].CurrentPartList.Organ[ObjectInstance.Name] = ObjectInstance
				PlayerData[Data].CurrentPartList.RealtimeUpdateList.Mesh[ObjectInstance] = {Size = SIZE, CFrame = WeldInstance.C0, CFrame1 = WeldInstance.C1, Base = BodyPart, Weld = WeldInstance}

				print(ObjectInstance.Name.." Processed")

				if PlayerData[Data].deferredWelds[NAME] then

					for index,object in pairs(PlayerData[Data].deferredWelds[NAME]) do
						warn("Picked up a deferee")
						Function.Weld(object,Character,Extra,Data)
						PlayerData[Data].deferredWelds[NAME][index] = nil
					end

				end

				return ObjectInstance
			end
		end)
	end

	function Function.ParseCharacter(Character, Data)

		local R6_2_R15= {
			["Torso"] = {
				C0 = CFrame.new(0,-0.2,0) * CFrame.fromEulerAnglesXYZ(0,0,0),
				C1 = CFrame.new(0,0,0) * CFrame.Angles(0,0,0),
				Part0 = "UpperTorso",
				Part1 = "Torso"
			},
			["Left Leg"] = {
				C0 = CFrame.new(0, 0.201, -0) * CFrame.Angles(0,0,0),
				C1 = CFrame.new(0,0,0) * CFrame.Angles(0,0,0),
				Part0 = "LeftLowerLeg",
				Part1 = "Left Leg"
			},
			["Left Arm"] = {
				C0 = CFrame.new(0, 0.224, -0) * CFrame.Angles(0,0,0),
				C1 = CFrame.new(0,0,0) * CFrame.Angles(0,0,0),
				Part0 = "LeftLowerArm",
				Part1 = "Left Arm"
			},
			["Right Leg"] = {
				C0 = CFrame.new(0,0.201,0) * CFrame.Angles(0,0,0),
				C1 = CFrame.new(0,0,0) * CFrame.Angles(0,0,0),
				Part0 = "RightLowerLeg",
				Part1 = "Right Leg"
			},
			["Right Arm"] = {
				C0 = CFrame.new(0,0.224,0) * CFrame.Angles(0,0,0),
				C1 = CFrame.new(0,0,0) * CFrame.Angles(0,0,0),
				Part0 = "RightLowerArm",
				Part1 = "Right Arm"
			},
		}

		if Character then
			for i,v in pairs(Character:GetChildren()) do
				if not v:IsA("BasePart") then continue end
				if v.Name == "Head" then continue end
				v.Transparency = 1
			end

			for Name,BodyPart in pairs(R6Map) do
				if Character:FindFirstChild(Name) then continue end
				local Part = Instance.new("Part", Character)
				Part.Size = BodyPart["Size"]
				Part.Name = Name
				Part.Transparency = 0
				Part.CanCollide = false
				Part.CanQuery = false
				Part.CanTouch = false
				Part.Massless = true
				Part.Color = Character.Head.Color
				local Mesh = Instance.new("SpecialMesh",Part)
				Mesh.MeshId = "rbxassetid://12221758"

				if Name ~= "Torso" then
					Mesh.Scale = Vector3.new(0.5,1,1)
				end
				table.insert(PlayerData[Data].CurrentPartList.Organ,Part)
			end
			for Name, Property in pairs(R6_2_R15) do
				local part0 = Character:FindFirstChild(Property["Part0"])
				local part1 = Character:FindFirstChild(Property["Part1"])
				if part0 and part1 then
					local Joint = Instance.new("Motor6D")
					Joint.Name = Name
					Joint.C0 = Property["C0"]
					Joint.C1 = Property["C1"]
					Joint.Part0 = part0
					Joint.Part1 = part1
					Joint.Parent = part0
					table.insert(PlayerData[Data].CurrentPartList.Organ, Joint)
				else
					warn("Unavatar: could not build R15 joint " .. Name)
				end
			end
		end
	end

	function Function.CharacterReset(Character, Data)

		if Character == nil then return end
	 
		local PartList = PlayerData[Data].CurrentPartList

		for i,v in pairs(PartList.Organ) do
			v:Destroy()
		end

		for i,v in pairs(PartList.Accessory) do
			v:Destroy()
		end

		for i,v in pairs(PartList.Clothes) do
			v:Destroy()
		end

		PlayerData[Data].CurrentPartList = Function.PlayerDataDefault().CurrentPartList

		for i,v:BasePart in pairs(Character:GetChildren()) do
			local Limbs = {"Torso","Head","Right Arm","Right Leg","Left Arm","Left Leg"}
			if v:IsA("BasePart") and table.find(Limbs,v.Name) ~= nil then
				v.Transparency = 0
			end
			if v.Name == "Morph" then
				v:Destroy()
			end
		end
		local primaryPart = Character.PrimaryPart
		if primaryPart then
			for _, child in ipairs(primaryPart:GetChildren()) do
				if child:IsA("Clothing") then child.Parent = Character end
			end
		end
	end

	function Function.CharacterExecute(Character, Data)
		if not Character or not Character.Parent then return end
		local Humanoid = Character:FindFirstChildOfClass("Humanoid")
		if not Humanoid then return end
		Function.PlayerDataAdd(Data)
		task.spawn(function()
			if Character and Character.Parent then
				Function.CharacterReset(Character,Data)

				local DataConfig = PlayerData[Data]

				local Extra = {
					Shirt = Character:FindFirstChildOfClass("Shirt"),
					Pants = Character:FindFirstChildOfClass("Pants"),
					TShirt = Character:FindFirstChildOfClass("ShirtGraphic"),
					UVToggle = DataConfig.UVToggle
				}
				
				local SelectedMorph = DataConfig.SelectedMorph
				
				if SelectedMorph.NoUV == true then
					Extra["UVToggle"] = false
				end
		
				if not Extra.UVToggle and Character.PrimaryPart then
					for _, v in pairs(Extra) do
						if typeof(v) == "Instance" and v:IsA("Clothing") then
							v.Parent = Character.PrimaryPart
						end
					end
				end

				if Humanoid.RigType == Enum.HumanoidRigType.R15 then
					Function.ParseCharacter(Character,Data)
				end

				local PartListData = DataConfig.PartList

				local Morph

				local function createContainer(Name)
					local Container = Instance.new("Part",Morph)
					Container.Name = Name
					Container.Size = Vector3.new(2, 2, 1)
					Container.Transparency = 1
					Container.CanCollide = false
					Container.Massless = true
					return Container
				end
				local function createWeld(Part)
					local Weld = nil
					Weld = Instance.new("Weld")
					Weld.Parent = Part
					Weld.Name = Part.Name.."_Weld"
					return Weld
				end

				local function createLimbs()

					Morph = Instance.new("Model",Character)
					Morph.Name = "Morph"

					local M_Torso = createContainer("Torso")

					M_Torso.Size = Vector3.new(2, 2, 1)
					local M_RL = createContainer("Right Leg")
					M_RL.Size = Vector3.new(1, 2, 1)

					local M_LL = createContainer("Left Leg")
					M_LL.Size = Vector3.new(1, 2, 1)

					local M_RA = createContainer("Right Arm")
					M_RA.Size = Vector3.new(1, 2, 1)

					local M_LA = createContainer("Left Arm")
					M_LA.Size = Vector3.new(1, 2, 1)


					table.insert(DataConfig.CurrentPartList.Organ,Morph)
					for _, i in pairs(Morph:GetChildren()) do
						i.CanCollide = false
						i.Massless = true
						local Weld = createWeld(i)
						Weld.Part0 = Character[i.Name]
						Weld.Part1 = i
						i.Color = Character[i.Name].Color
						Character[i.Name].Transparency = 0
					end
					
		
					
					for _, object in pairs(SelectedMorph.Limbs) do
						Function.Weld(object, Character,Extra, Data)
						task.spawn(function()
							if Morph:FindFirstChild(object["Parent"][1]) then
								Character[object["Parent"][1]].Transparency = 1
							end
						end)
					end


				end

				createLimbs()

				pcall(function()
					for name, object in pairs(SelectedMorph.Main) do
						Function.Weld(object, Character,Extra, Data)
					end	
				end)

				pcall(function()
					for name, object in pairs(SelectedMorph.Vaginas) do
						local VModel = createContainer("Closed")
						VModel.Color = Character.Torso.Color
						local Weld = createWeld(VModel)
						Weld.Part0 = Morph.Torso
						Weld.Part1 = VModel


						for _, OBJECT in pairs(object) do
							Function.Weld(OBJECT, Character,Extra, Data)
						end
					end
				end)

				pcall(function()
					for name, object in pairs(SelectedMorph.Breasts) do
						object["Scale"] = "BreastsScale"
						Function.Weld(object, Character,Extra, Data)
					end
				end)
				pcall(function()
					for name, object in pairs(SelectedMorph.Butts) do
						object["Scale"] = "ButtsScale"
						Function.Weld(object, Character,Extra, Data)
					end
				end)

			end
		end)
	end

	local ExecutePlayer = Players:FindFirstChild(SelectPlayer)
	if ExecutePlayer then
		local ExecuteCharacter = ExecutePlayer.Character
		if ExecuteCharacter then
			Function.CharacterExecute(ExecuteCharacter, ExecuteCharacter.Name)

		end
	end

	-- UI/core communication is local to this client and uses BindableEvents.
	local PlayerGui = Player:WaitForChild("PlayerGui")
	local StopEvent = PlayerGui:FindFirstChild("UnavatarStopController")
	if not StopEvent then
		StopEvent = Instance.new("BindableEvent")
		StopEvent.Name = "UnavatarStopController"
		StopEvent.Parent = PlayerGui
	end
	-- Stop any earlier copy of this controller before reusing its local controls.
	StopEvent:Fire()

	local ControlsFolder = PlayerGui:FindFirstChild("UnavatarLocalControls")
	if not ControlsFolder then
		ControlsFolder = Instance.new("Folder")
		ControlsFolder.Name = "UnavatarLocalControls"
		ControlsFolder.Parent = PlayerGui
	end

	local controlNames = {"ToggleClothes","NextMorphAll","NextMorphLocal","ApplyToAll","ScaleUp","ScaleDown","BreastBounceUp","BreastBounceDown","ButtBounceUp","ButtBounceDown","ShareCurrentMorph","OpenCommunityAvatars"}
	local communityExportEvent = ControlsFolder:FindFirstChild("ExportCommunityMorph")
	if not communityExportEvent then
		communityExportEvent = Instance.new("BindableEvent")
		communityExportEvent.Name = "ExportCommunityMorph"
		communityExportEvent.Parent = ControlsFolder
	end
	local communityExportReady = ControlsFolder:FindFirstChild("CommunityMorphExportReady")
	if not communityExportReady then
		communityExportReady = Instance.new("BindableEvent")
		communityExportReady.Name = "CommunityMorphExportReady"
		communityExportReady.Parent = ControlsFolder
	end
	local communityImportEvent = ControlsFolder:FindFirstChild("ImportCommunityMorph")
	if not communityImportEvent then
		communityImportEvent = Instance.new("BindableEvent")
		communityImportEvent.Name = "ImportCommunityMorph"
		communityImportEvent.Parent = ControlsFolder
	end
	local controlEvents = {}
	for _, name in ipairs(controlNames) do
		local event = ControlsFolder:FindFirstChild(name)
		if not event then
			event = Instance.new("BindableEvent")
			event.Name = name
			event.Parent = ControlsFolder
		end
		controlEvents[name] = event
	end

	-- Manual chat sharing: the player copies the generated lines themselves.
	-- The receiver imports data only; chat text is never executed as Lua.
	local HttpService = game:GetService("HttpService")
	local chatSync
	local chatSyncOk, chatSyncResult = pcall(function()
		local source = game:HttpGet("https://raw.githubusercontent.com/PletzelOnYT/Unavatar/feature/manual-chat-morph-poc/ChatMorphSync.lua")
		local chunk, compileError = loadstring(source)
		if not chunk then error(compileError) end
		return chunk()
	end)
	if chatSyncOk then
		chatSync = chatSyncResult
	else
		warn("Unavatar: chat morph sync module could not load: " .. tostring(chatSyncResult))
	end

	local shareReady = ControlsFolder:FindFirstChild("ChatMorphShareReady")
	if not shareReady then
		shareReady = Instance.new("BindableEvent")
		shareReady.Name = "ChatMorphShareReady"
		shareReady.Parent = ControlsFolder
	end
	local chatStatus = ControlsFolder:FindFirstChild("ChatMorphStatus")
	if not chatStatus then
		chatStatus = Instance.new("BindableEvent")
		chatStatus.Name = "ChatMorphStatus"
		chatStatus.Parent = ControlsFolder
	end

	local enumAllowlist = {
		Material = true,
		PartType = true,
		MeshType = true,
		NormalId = true,
	}
	local function encodeMorphValue(value, depth, seen)
		if depth > 24 then error("Morph data is nested too deeply") end
		local valueType = typeof(value)
		if valueType == "EnumItem" then
			local enumType = tostring(value.EnumType):match("^Enum%.(.+)$")
			if not enumType or not enumAllowlist[enumType] then error("Unsupported enum type") end
			return {__unavatarEnum = true, enumType = enumType, name = value.Name}
		elseif valueType == "table" then
			if seen[value] then error("Morph data contains a cycle") end
			seen[value] = true
			local hasStringKey, hasNumberKey = false, false
			for key in pairs(value) do
				if typeof(key) == "string" then
					hasStringKey = true
				elseif typeof(key) == "number" then
					hasNumberKey = true
				else
					error("Morph data has an unsupported key")
				end
			end
			local result
			if hasStringKey and hasNumberKey then
				-- JSON cannot reliably represent Luau tables with mixed key types.
				-- Store mixed tables as an array of typed key/value pairs.
				local entries = {}
				for key, child in pairs(value) do
					entries[#entries + 1] = {
						keyType = typeof(key),
						key = key,
						value = encodeMorphValue(child, depth + 1, seen),
					}
				end
				result = {__unavatarMixedTable = true, entries = entries}
			else
				result = {}
				for key, child in pairs(value) do
					result[key] = encodeMorphValue(child, depth + 1, seen)
				end
			end
			seen[value] = nil
			return result
		elseif valueType == "string" or valueType == "number" or valueType == "boolean" then
			if valueType == "number" and (value ~= value or value == math.huge or value == -math.huge) then
				error("Morph data contains a non-finite number")
			end
			return value
		elseif value == nil then
			return nil
		end
		error("Unsupported morph value type: " .. valueType)
	end

	local function decodeMorphValue(value, depth, state)
		if depth > 24 then error("Morph data is nested too deeply") end
		if typeof(value) ~= "table" then
			if typeof(value) == "string" and #value > 2048 then error("Morph string is too long") end
			if typeof(value) == "number" and (value ~= value or value == math.huge or value == -math.huge) then
				error("Morph contains an invalid number")
			end
			return value
		end
		state.nodes += 1
		if state.nodes > 12000 then error("Morph contains too many values") end
		if value.__unavatarEnum == true then
			if not enumAllowlist[value.enumType] or typeof(value.name) ~= "string" then
				error("Morph contains an unsupported enum")
			end
			local enumType = Enum[value.enumType]
			local enumValue = enumType and enumType[value.name]
			if typeof(enumValue) ~= "EnumItem" then error("Morph contains an invalid enum value") end
			return enumValue
		end
		if value.__unavatarMixedTable == true then
			if typeof(value.entries) ~= "table" then error("Invalid mixed morph table") end
			local mixed = {}
			for _, entry in ipairs(value.entries) do
				if typeof(entry) ~= "table" then error("Invalid mixed morph entry") end
				local key = entry.key
				if entry.keyType == "string" and typeof(key) == "string" then
					mixed[key] = decodeMorphValue(entry.value, depth + 1, state)
				elseif entry.keyType == "number" and typeof(key) == "number" and key % 1 == 0 then
					mixed[key] = decodeMorphValue(entry.value, depth + 1, state)
				else
					error("Invalid mixed morph key")
				end
			end
			return mixed
		end
		local result = {}
		for key, child in pairs(value) do
			if typeof(key) ~= "string" and typeof(key) ~= "number" then error("Invalid morph key") end
			result[key] = decodeMorphValue(child, depth + 1, state)
		end
		return result
	end

	local allowedMorphSections = {Limbs=true, Main=true, Vaginas=true, Breasts=true, Butts=true, NoUV=true}
	local allowedMorphFunctions = {
		BreastUVPhysics=true, AreolaDecalCreate=true, BreastPhysics=true,
		createSurfaceAppearance=true, ButtPhysics=true,
	}
	local function validateMorphConfig(morph)
		if typeof(morph) ~= "table" or typeof(morph.Limbs) ~= "table" then
			error("The received data is not an Unavatar morph")
		end
		for key, section in pairs(morph) do
			if not allowedMorphSections[key] then error("Unknown morph section: " .. tostring(key)) end
			if key ~= "NoUV" and typeof(section) ~= "table" then error("Invalid morph section") end
		end
		local function inspect(value, depth)
			if depth > 24 then error("Morph data is too deeply nested") end
			if typeof(value) ~= "table" then return end
			if value.Function ~= nil then
				local funcs = value.Function
				if typeof(funcs) == "string" then
					if funcs ~= "" and not allowedMorphFunctions[funcs] then error("Unsupported morph hook") end
				elseif typeof(funcs) == "table" then
					for key, name in pairs(funcs) do
						local functionName = typeof(key) == "number" and name or key
						if typeof(functionName) ~= "string" or not allowedMorphFunctions[functionName] then
							error("Unsupported morph hook")
						end
					end
				else
					error("Invalid morph hook data")
				end
			end
			for _, child in pairs(value) do inspect(child, depth + 1) end
		end
		inspect(morph, 1)
	end


	local communityExportConnection = communityExportEvent.Event:Connect(function()
		local selected = PlayerData[Player.Name] and PlayerData[Player.Name].SelectedMorph
		if not selected then
			chatStatus:Fire("No current morph to export")
			return
		end
		local ok, jsonOrError = pcall(function()
			validateMorphConfig(selected)
			local encoded = encodeMorphValue(selected, 1, {})
			local json = HttpService:JSONEncode(encoded)
			if #json > 24000 then error("Export exceeds the 24 KB community preset limit") end
			return json
		end)
		if ok then
			communityExportReady:Fire(jsonOrError)
			chatStatus:Fire("Community JSON export is ready to copy")
		else
			chatStatus:Fire("Could not export morph: " .. tostring(jsonOrError))
		end
	end)

	local communityImportConnection = communityImportEvent.Event:Connect(function(rawJson, presetCode, displayName)
		local ok, result = pcall(function()
			if typeof(rawJson) ~= "string" or #rawJson > 24000 then
				error("Community morph file is too large or invalid")
			end
			local encodedMorph = HttpService:JSONDecode(rawJson)
			local restored = decodeMorphValue(encodedMorph, 1, {nodes = 0})
			validateMorphConfig(restored)
			if not Player.Character then error("Your character is not loaded") end
			PlayerData[Player.Name].SelectedMorph = restored
			Function.CharacterExecute(Player.Character, Player.Name)
			return "Loaded " .. tostring(displayName or presetCode or "community morph") .. " [" .. tostring(presetCode or "?") .. "]"
		end)
		if ok then
			chatStatus:Fire(result)
		else
			warn("Unavatar: community preset rejected: " .. tostring(result))
			chatStatus:Fire("Could not load community preset: " .. tostring(result))
		end
	end)

	local stopChatListener
	local chatShareConnection
	if chatSync then
		local function startChatListener()
			if stopChatListener then stopChatListener() end
			local ok, result = pcall(function()
				return chatSync.Listen(function(encodedMorph, codeName, senderUserId)
					local valid, decodedMorph = pcall(function()
						local restored = decodeMorphValue(encodedMorph, 1, {nodes = 0})
						validateMorphConfig(restored)
						return restored
					end)
					if not valid then
						warn("Unavatar: rejected received morph " .. tostring(codeName) .. ": " .. tostring(decodedMorph))
						chatStatus:Fire("Rejected invalid morph " .. tostring(codeName))
						return
					end
					if not Player.Character then return end
					PlayerData[Player.Name].SelectedMorph = decodedMorph
					Function.CharacterExecute(Player.Character, Player.Name)
					chatStatus:Fire("Imported " .. tostring(codeName) .. " from user " .. tostring(senderUserId))
				end, function(message)
					chatStatus:Fire(message)
				end)
			end)
			if ok then
				stopChatListener = result
				chatStatus:Fire("Chat morph receiver is on")
			else
				chatStatus:Fire("Chat receiver unavailable: " .. tostring(result))
			end
		end
		startChatListener()
		chatShareConnection = controlEvents.ShareCurrentMorph.Event:Connect(function()
			local selected = PlayerData[Player.Name] and PlayerData[Player.Name].SelectedMorph
			if not selected then chatStatus:Fire("No active morph to share"); return end
			local ok, packetOrError = pcall(function()
				local safeData = encodeMorphValue(selected, 1, {})
				validateMorphConfig(selected)
				return chatSync.CreateMessages(safeData)
			end)
			if not ok then
				chatStatus:Fire("Could not prepare morph: " .. tostring(packetOrError))
				return
			end
			shareReady:Fire(packetOrError.CodeName, packetOrError.Messages)
			chatStatus:Fire("Ready to share: " .. packetOrError.CodeName)
		end)
	end

	local morphKeys = {}
	for name in pairs(Function.PartListDefault()) do table.insert(morphKeys, name) end
	table.sort(morphKeys)

	local currentMorphIndex = table.find(morphKeys, "ClemonFemale") or 1

	local function applyMorphToPlayer(targetPlayer, morphName)
		if not targetPlayer or not targetPlayer.Character then return end
		local morphData = Function.PartListDefault()[morphName]
		if not morphData then warn("Unavatar: Unknown morph: " .. tostring(morphName)); return end
		Function.PlayerDataAdd(targetPlayer.Name)
		PlayerData[targetPlayer.Name].SelectedMorph = morphData
		Function.CharacterExecute(targetPlayer.Character, targetPlayer.Name)
	end

	local function cycleMorph(targetPlayers)
		if #morphKeys == 0 then return end
		currentMorphIndex = (currentMorphIndex % #morphKeys) + 1
		local morphName = morphKeys[currentMorphIndex]
		for _, targetPlayer in ipairs(targetPlayers) do applyMorphToPlayer(targetPlayer, morphName) end
		warn("Unavatar: selected " .. morphName .. " (local view only)")
	end

	local function handleAction(action)
		local data = PlayerData[Player.Name]
		if not data then return end
		if action == "ToggleClothes" then
			data.UVToggle = not data.UVToggle
			Function.CharacterExecute(Player.Character, Player.Name)
		elseif action == "NextMorphAll" then
			cycleMorph(Players:GetPlayers())
		elseif action == "NextMorphLocal" then
			cycleMorph({Player})
		elseif action == "ApplyToAll" then
			local morphName = morphKeys[currentMorphIndex] or "ClemonFemale"
			for _, targetPlayer in ipairs(Players:GetPlayers()) do applyMorphToPlayer(targetPlayer, morphName) end
		elseif action == "ScaleUp" then
			data.BreastsScale = math.clamp(data.BreastsScale + 0.1, 0.1, 5)
			data.ButtsScale = math.clamp(data.ButtsScale + 0.1, 0.1, 5)
			Function.CharacterExecute(Player.Character, Player.Name)
		elseif action == "ScaleDown" then
			data.BreastsScale = math.clamp(data.BreastsScale - 0.1, 0.1, 5)
			data.ButtsScale = math.clamp(data.ButtsScale - 0.1, 0.1, 5)
			Function.CharacterExecute(Player.Character, Player.Name)
		elseif action == "BreastBounceUp" then
			data.BreastsBounce += 0.2
			Function.CharacterExecute(Player.Character, Player.Name)
		elseif action == "BreastBounceDown" then
			data.BreastsBounce = math.max(0.2, data.BreastsBounce - 0.2)
			Function.CharacterExecute(Player.Character, Player.Name)
		elseif action == "ButtBounceUp" then
			data.ButtsBounce += 0.2
			Function.CharacterExecute(Player.Character, Player.Name)
		elseif action == "ButtBounceDown" then
			data.ButtsBounce = math.max(0.2, data.ButtsBounce - 0.2)
			Function.CharacterExecute(Player.Character, Player.Name)
		end
	end

	local controlConnections = {}
	for actionName, event in pairs(controlEvents) do
		table.insert(controlConnections, event.Event:Connect(function() handleAction(actionName) end))
	end

	local UserInputService = game:GetService("UserInputService")
	local keyToAction = {
		[Enum.KeyCode.C]="ToggleClothes",[Enum.KeyCode.P]="NextMorphAll",[Enum.KeyCode.M]="NextMorphLocal",
		[Enum.KeyCode.B]="ApplyToAll",[Enum.KeyCode.RightBracket]="ScaleUp",[Enum.KeyCode.LeftBracket]="ScaleDown",
		[Enum.KeyCode.Semicolon]="BreastBounceUp",[Enum.KeyCode.Quote]="BreastBounceDown",
		[Enum.KeyCode.Period]="ButtBounceUp",[Enum.KeyCode.Slash]="ButtBounceDown",
	}
	local inputConnection = UserInputService.InputBegan:Connect(function(input, processed)
		if processed then return end
		local action = keyToAction[input.KeyCode]
		if action then handleAction(action) end
	end)

	local renderConnection = RunService.RenderStepped:Connect(function()
		for _, dataList in pairs(PlayerData) do
			for part, property in pairs(dataList.CurrentPartList.RealtimeUpdateList.Mesh) do
				if not part or not part.Parent or not property.Base or not property.Base.Parent then
					dataList.CurrentPartList.RealtimeUpdateList.Mesh[part] = nil
					continue
				end
				local base = property.Base
				local x, y, z = Function.MultiplyCalculate(base.Size, BodyPartSize[base.Name] or base.Size)
				local c0, c1, weld = property.CFrame, property.CFrame1, property.Weld
				if weld and weld.Parent then
						local scaled0 = CFrame.new(c0.Position.X*x,c0.Position.Y*y,c0.Position.Z*z) * c0.Rotation
					local scaled1 = CFrame.new(c1.Position.X*x,c1.Position.Y*y,c1.Position.Z*z) * c1.Rotation
					if dataList.CurrentPartList.BodyPartPhysics[part] == nil then
						part.Size = Vector3.new(property.Size.x*x,property.Size.y*y,property.Size.z*z)
						weld.C0, weld.C1 = scaled0, scaled1
					else
						dataList.CurrentPartList.BodyPartPhysics[part].CF = scaled0
						dataList.CurrentPartList.BodyPartPhysics[part].CF1 = scaled1
					end
				end
			end
		end
	end)

	local physicsConnection = RunService.Stepped:Connect(function(_, deltaTime)
		for _, dataList in pairs(PlayerData) do
			for part, property in pairs(dataList.CurrentPartList.BodyPartPhysics) do
				if not part or not part.Parent or not property.Base or not property.Base.Parent then
					dataList.CurrentPartList.BodyPartPhysics[part] = nil
					continue
				end
				local camera = workspace.CurrentCamera
				if not camera or (camera.CFrame.Position-property.Base.Position).Magnitude >= 300 then continue end
				local _, onScreen = camera:WorldToScreenPoint(property.Base.Position)
				if not onScreen or not property.Spring then continue end
				local current = property.Base.CFrame
				local origin = property.OriginCFrame or current
				local distance = origin.Position-current.Position
				local lookDistance = origin.LookVector-current.LookVector
				property.Spring:TimeSkip(deltaTime)
				property.Spring:Impulse(distance+Vector3.new(lookDistance.X,lookDistance.Y,0),0,0)
				local velocity = property.Spring.Velocity
				local pos, rot = {X=0,Y=0,Z=0},{X=0,Y=0,Z=0}
				for axis, source in pairs(property.PositionOffset or {}) do pos[axis]=(property.Position[source] or 0)*velocity[source]*PositionPhysicsMultiply end
				for axis, source in pairs(property.RotationOffset or {}) do rot[axis]=math.rad((property.Rotation[source] or 0)*velocity[source])*RotationPhysicsMultiply end
				local weld = property.Weld
				if weld and weld.Parent then
					weld.C0 = property.CF * CFrame.new(pos.X,pos.Y,pos.Z) * CFrame.Angles(rot.X,rot.Y,-rot.Z)
				end
				property.OriginCFrame = current
			end
		end
	end)

	local stopConnection
	local function stopController()
		if inputConnection then inputConnection:Disconnect() end
		if renderConnection then renderConnection:Disconnect() end
		if physicsConnection then physicsConnection:Disconnect() end
		for _, connection in ipairs(controlConnections) do connection:Disconnect() end
		if stopConnection then stopConnection:Disconnect() end
		if stopChatListener then stopChatListener(); stopChatListener = nil end
		if chatShareConnection then chatShareConnection:Disconnect(); chatShareConnection = nil end
		if communityImportConnection then communityImportConnection:Disconnect(); communityImportConnection = nil end
		if communityExportConnection then communityExportConnection:Disconnect(); communityExportConnection = nil end
	end
	stopConnection = StopEvent.Event:Connect(stopController)

end

task.wait(1)
run(Players.LocalPlayer)

