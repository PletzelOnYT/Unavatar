local PartCreator = {}

local Function = {}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")


function run(Player)
	local Camera = workspace.CurrentCamera

	local IS = game:GetService("InsertService")

	local Spring



	if RunService:IsStudio() then
		Spring = require(script.Spring)
	else
		local function requireStuff(object,name)
			local ls = loadstring(game:HttpGet(object))
			local origEnv = getfenv(ls)
			getfenv(ls).script = name
			getfenv(ls).require = function(input)
				return requireStuff(input)
			end
			local check = {pcall(function()
				return ls()
			end)}
			if (check[1]==false) then
				warn(check[2])
				return nil
			else
				table.remove(check,1)
				return unpack(check)
			end
		end

		Spring = requireStuff("https://raw.githubusercontent.com/Quenty/NevermoreEngine/refs/heads/main/src/spring/src/Shared/Spring.lua","Spring")
	end


	local SelectPlayer = Player.Name

	local PositionPhysicsMultiply = 1
	local RotationPhysicsMultiply = 4

	function Function.GetSkinColor(Character)
		local skinParts = {
			"Head", "Left Arm", "Right Arm", "LeftLowerArm", "RightLowerArm", 
			"LeftUpperArm", "RightUpperArm", "Left Leg", "Right Leg", 
			"LeftLowerLeg", "RightLowerLeg", "LeftUpperLeg", "RightUpperLeg", 
			"Torso", "UpperTorso", "LowerTorso"
		}
		local colorCounts = {}
		local dominantColor = Color3.fromRGB(255, 224, 189)
		local maxCount = 0

		for _, partName in ipairs(skinParts) do
			local part = Character:FindFirstChild(partName)
			if part and part:IsA("BasePart") then
				local r = math.floor(part.Color.R * 255 + 0.5)
				local g = math.floor(part.Color.G * 255 + 0.5)
				local b = math.floor(part.Color.B * 255 + 0.5)
				local colorKey = r .. "," .. g .. "," .. b
				
				colorCounts[colorKey] = (colorCounts[colorKey] or 0) + 1
				if colorCounts[colorKey] > maxCount then
					maxCount = colorCounts[colorKey]
					dominantColor = part.Color
				end
			end
		end
		
		return dominantColor
	end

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
		}
	end



	function Function.PlayerDataDefault()
		return {

			CurrentClothes = {},
			PartList = Function.PartListDefault(),
			BreastsScale = 1,
			ButtsScale = 1,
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
			SelectedMorph = Function.PartListDefault().ClemonFemale,
			MorphActive = false
		}
	end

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
		Decal.Face = "Right"
		Decal.Name = "Areola Decal"
		PlayerData[Data].CurrentPartList.AreolaDecal[Decal] = ObjectInstance

		Decal.Color3 = Function.DarkenColor(Function.GetSkinColor(Character), 0.32)
	end

	function Function.createSurfaceAppearance(ObjectInstance, Character, Extra, Data, Data2)
		pcall(function()
		if not RunService:IsStudio() then
			local ColorMap, Color = Data2["ColorMap"],Data2["Color"]
			if Color == "Dark" then
				Color = Function.createSurfaceAppearance(ObjectInstance.Color,0.35)
			end
			local SurfaceAppearance = Instance.new("SurfaceAppearance", ObjectInstance)
			SurfaceAppearance.Color3 = Color
			SurfaceAppearance.ColorMap = ColorMap
			SurfaceAppearance.Name = "SurfaceAppearance"
			SurfaceAppearance.AlphaMode = Enum.AlphaMode.Overlay
		else
			warn("Studio Runtime Detected - Surface Appearance Invalid!")
			return nil
		end
		end)
	end

	function Function.ApplyUV(ObjectInstance, Character, Extra, Data)
		local objectName = ObjectInstance.Name:lower()
		if objectName:find("uv") or objectName:find("texture") then

			if objectName:find("shirt") or objectName:find("boob") or objectName:find("breast") or objectName:find("torso") or objectName:find("arm") then
				ObjectInstance.TextureID = Extra.Shirt.ShirtTemplate
			end
			if objectName:find("pant") or objectName:find("butt") or objectName:find("ass") or objectName:find("leg") then
				ObjectInstance.TextureID = Extra.Pants.PantsTemplate
			end
			ObjectInstance.Transparency = 0.02

		end
	end

	function Function.SpringCreate(Object, Base, Target, Velocity, Speed, Damper, PositionOffset, Position, RotationOffset, Rotation, Data , Scale)
		local Weld = Object:FindFirstChildOfClass("Motor6D")
		if not Weld then return end
		
		local CF = Weld.C0
		local CF1 = Weld.C1

		local Spring = Spring.new(Vector3.new(0,0,0))
		Spring.Target = Target;
		Spring.Velocity = Vector3.new(0,0,0);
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
			IsFirstFrame = true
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
					10, 
					0.2, 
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
					7.5, 
					0.35, 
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
					15, 
					0.065, 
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

	function Function.AccessoryPhysics(ObjectInstance, Character, Extra, Data)
		if PlayerData[Data].BodyPartPhysics then
			local Torso = Character:FindFirstChild("Torso") or Character:FindFirstChild("UpperTorso")

			if Torso then
				local Rotation = {
					X = 1.5,
					Y = -3,
					Z = -1.5
				}
				local Position = {
					X = 0.3/100,
					Y = 0.3/95,
					Z = 0.3/100
				}	

				Function.SpringCreate(
					ObjectInstance, 
					Torso, 
					Vector3.new(1,1,1) * 4, 
					Vector3.new(0,0,0), 
					12, 
					0.15, 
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
					false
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

	function Function.ProcessAccessories(Character, Data)
		local DataConfig = PlayerData[Data]
		
		for _, accessory in ipairs(Character:GetChildren()) do
			if accessory:IsA("Accessory") then
				local handle = accessory:FindFirstChild("Handle")
				if handle and handle:IsA("BasePart") then
					local accessoryName = accessory.Name:lower()
					
					if accessoryName:find("skirt") or accessoryName:find("dress") or accessoryName:find("kilt") then
						handle.CanCollide = false
						handle.Massless = true
						
						local buttsScale = DataConfig.ButtsScale
						local scaleMultiplier = 1 + ((buttsScale - 1) * 0.3)
						
						handle.Size = handle.Size * Vector3.new(scaleMultiplier, 1, scaleMultiplier)
						
						local mesh = handle:FindFirstChildOfClass("SpecialMesh") or handle:FindFirstChildOfClass("Mesh")
						if mesh then
							mesh.Scale = mesh.Scale * Vector3.new(scaleMultiplier, 1, scaleMultiplier)
						end
						
						local existingWeld = handle:FindFirstChildOfClass("Weld") or handle:FindFirstChildOfClass("Motor6D")
						if existingWeld then
							existingWeld:Destroy()
						end
						
						local torso = Character:FindFirstChild("Torso") or Character:FindFirstChild("UpperTorso")
						if torso then
							local weld = Instance.new("Motor6D", handle)
							weld.Name = "AccessoryWeld"
							weld.Part0 = torso
							weld.Part1 = handle
							weld.C0 = torso.CFrame:toObjectSpace(handle.CFrame)
							weld.C1 = CFrame.new(0, -0.5, 0)
							
							Function.AccessoryPhysics(handle, Character, {}, Data)
						end
						
						table.insert(DataConfig.CurrentPartList.Accessory, handle)
					end
				end
			end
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
			if BodyPartSize[BodyPart] == nil then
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
					ObjectInstance = IS:CreateMeshPartAsync(MESHID, Enum.CollisionFidelity.Box, Enum.RenderFidelity.Performance)
					if TEXTUREID ~= nil then
						ObjectInstance.TextureID = TEXTUREID
					end
				end

				if INSTANCE == "Part" then
					local MeshConfig = PartConfig["Mesh"]

					ObjectInstance = Instance.new("Part")
					ObjectInstance.Shape = SHAPE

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
						Instance.Texture = Property["Texture"]
						Instance.Color3 = Function.DarkenColor(Function.GetSkinColor(Character), 0.32)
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
					ObjectInstance.Color = Function.DarkenColor(Function.GetSkinColor(Character), PlayerData[Data].colorConfig.Values["110, 110, 111"])
				else
					ObjectInstance.Color = Function.GetSkinColor(Character)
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
				Part.Color = Function.GetSkinColor(Character)
				local Mesh = Instance.new("SpecialMesh",Part)
				Mesh.MeshId = "rbxassetid://12221758"

				if Name ~= "Torso" then
					Mesh.Scale = Vector3.new(0.5,1,1)
				end
				table.insert(PlayerData[Data].CurrentPartList.Organ,Part)
			end
			for Name, Property in pairs(R6_2_R15) do
				local Joint = Instance.new("Motor6D",Character[Property["Part0"]])
				Joint.Name = Name
				Joint.C0 = Property["C0"]
				Joint.C1 = Property["C1"]
				Joint.Part0 = Character[Property["Part0"]]
				Joint.Part1 = Character[Property["Part1"]]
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
			local Limbs = {"Torso","Head","Right Arm","Right Leg","Left Arm","Left Leg", "UpperTorso", "LowerTorso", "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm", "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg"}
			if v:IsA("BasePart") and table.find(Limbs,v.Name) ~= nil then
				v.Transparency = 0
			end
			if v.Name == "Morph" then
				v:Destroy()
			end
		end
		for i,v in pairs(Character.PrimaryPart:GetChildren()) do
			if v:IsA("Clothing") then
				v.Parent = Character
			end
		end
	end

	function Function.CharacterExecute(Character, Data)
		task.spawn(function()
			if Character then
				Function.PlayerDataAdd(Data)
				Function.CharacterReset(Character,Data)

				local DataConfig = PlayerData[Data]
				DataConfig.MorphActive = true

				local Humanoid = Character:FindFirstChildOfClass("Humanoid")
				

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
		
				if not Extra.UVToggle then
					for i,v in pairs(Extra) do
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
					M_RL.Size = Vector3.new(1, 2, 1)

					local M_LA = createContainer("Left Arm")
					M_LL.Size = Vector3.new(1, 2, 1)


					table.insert(DataConfig.CurrentPartList.Organ,Morph)
					for _, i in pairs(Morph:GetChildren()) do
						i.CanCollide = false
						i.Massless = true
						local Weld = createWeld(i)
						local charPart = Character:FindFirstChild(i.Name)
						if charPart then
							Weld.Part0 = charPart
							Weld.Part1 = i
							charPart.Transparency = 0
						end
						i.Color = Function.GetSkinColor(Character)
					end
					
		
					
					for _, object in pairs(SelectedMorph.Limbs) do
						Function.Weld(object, Character,Extra, Data)
						task.spawn(function()
							if Morph:FindFirstChild(object["Parent"][1]) then
								local charPart = Character:FindFirstChild(object["Parent"][1])
								if charPart then
									charPart.Transparency = 1
								end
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
						VModel.Color = Function.GetSkinColor(Character)
						local Weld = createWeld(VModel)
						local charTorso = Character:FindFirstChild("Torso") or Character:FindFirstChild("UpperTorso")
						if charTorso then
							Weld.Part0 = charTorso
						end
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

				task.spawn(function()
					task.wait(0.1)
					Function.ProcessAccessories(Character, Data)
				end)

			end
		end)
	end

	local ExecutePlayer = Players:FindFirstChild(SelectPlayer)
	if ExecutePlayer and ExecutePlayer.Character then
		Function.CharacterExecute(ExecutePlayer.Character, ExecutePlayer.Character.Name)
	end

	Player.CharacterAdded:Connect(function(newCharacter)
		task.wait(1.5)
		if PlayerData[Player.Name] and PlayerData[Player.Name].MorphActive then
			Function.CharacterExecute(newCharacter, Player.Name)
		end
	end)

	local RenderConnect = RunService.RenderStepped:Connect(function()
		for PlayerName, DataList in pairs(PlayerData) do
			for Part, Property in pairs(DataList.CurrentPartList.RealtimeUpdateList.Mesh) do

				task.spawn(function()
					local Base = Property.Base
					local CFRAME = Property.CFrame
					local CFRAME1 = Property.CFrame1
					local SIZE = Property.Size
					local Weld = Property.Weld

					local XMultiply, YMultiply, ZMultiply = Function.MultiplyCalculate(Base.Size, BodyPartSize[Base.Name])
					local CCFRAME = CFrame.new(CFRAME.Position.x * XMultiply, CFRAME.Position.y * YMultiply, CFRAME.Position.z * ZMultiply) * CFRAME.Rotation
					local CCFRAME1 = CFrame.new(CFRAME1.Position.x * XMultiply, CFRAME1.Position.y * YMultiply, CFRAME1.Position.z * ZMultiply) * CFRAME1.Rotation

					if PlayerData[PlayerName].CurrentPartList.BodyPartPhysics[Part] == nil then
						Part.Size = Vector3.new(SIZE.x * XMultiply, SIZE.y * YMultiply, SIZE.z * ZMultiply)
						Weld.C0 = CCFRAME
						Weld.C1 = CCFRAME1

					else
						PlayerData[PlayerName].CurrentPartList.BodyPartPhysics[Part].CF = CCFRAME
						PlayerData[PlayerName].CurrentPartList.BodyPartPhysics[Part].CF1 = CCFRAME1
					end
				end)
			end
		end
	end)

	local PhysicsConnect = RunService.Stepped:Connect(function(t, d)
		if d > 0.1 then d = 0.1 end

		for PlayerName, DataList in pairs(PlayerData) do
			for Part, Property in pairs(DataList.CurrentPartList.BodyPartPhysics) do
				task.spawn(function()
					if Function.FallenPartCheck(Part) then
						DataList.CurrentPartList.BodyPartPhysics[Part] = nil
						return
					end

					local Character = Player.Character
					if not Character then return end

					local Base = Property.Base
					if not Base or not Base.Parent then
						DataList.CurrentPartList.BodyPartPhysics[Part] = nil
						return
					end

					if Property.IsFirstFrame then
						Property.OriginCFrame = Base.CFrame
						Property.Spring.Position = Vector3.new(0, 0, 0)
						Property.Spring.Velocity = Vector3.new(0, 0, 0)
						Property.IsFirstFrame = false
						return
					end

					local Camera = game.Workspace.CurrentCamera
					local CurrentCFrame = Base.CFrame
					local _, withinScreenBounds = Camera:WorldToScreenPoint(Base.Position)
					
					if (Camera.CFrame.Position - Base.Position).Magnitude < 300 and withinScreenBounds then
						local Weld = Property.Weld
						local CF = Property.CF
						local CF1 = Property.CF1
						local Spring = Property.Spring
						local OriginCFrame = Property.OriginCFrame
						local PositionOffset = Property.PositionOffset
						local RotationOffset = Property.RotationOffset
						local Position = Property.Position
						local Rotation = Property.Rotation

						local OriginPosition = OriginCFrame.Position
						local CurrentPosition = CurrentCFrame.Position
						local PositionDistance = (OriginPosition - CurrentPosition)

						local maxDistance = 2
						if PositionDistance.Magnitude > maxDistance then
							PositionDistance = PositionDistance.Unit * maxDistance
						end

						local OriginLookVector = OriginCFrame.LookVector
						local CurrentLookVector = CurrentCFrame.LookVector
						local LookVectorDistance = (OriginLookVector - CurrentLookVector)
						local LookVectorAxis = Vector3.new(LookVectorDistance.X, LookVectorDistance.Y, 0)

						if LookVectorAxis.Magnitude > 1 then
							LookVectorAxis = LookVectorAxis.Unit
						end

						Spring:TimeSkip(d)
						Spring:Impulse(PositionDistance + LookVectorAxis, 0, 0)

						local NoiseBuffer = Vector3.new(0.0015,0.0015,0.0015)
						local NoiseCheckX,NoiseCheckY,NoiseCheckZ = Function.CompareVector3(Spring.Velocity,NoiseBuffer)

						if NoiseCheckX == true and NoiseCheckY == true and NoiseCheckZ == true then
							Property.OriginCFrame = CurrentCFrame 
							return
						end

						local PositionList = {X = 0, Y = 0, Z = 0}
						local RotationList = {X = 0, Y = 0, Z = 0}
						
						for From, To in pairs(PositionOffset) do
							PositionList[From] = (Position[To] * Spring.Velocity[To]) * PositionPhysicsMultiply
						end

						for From, To in pairs(RotationOffset) do
							RotationList[From] = (math.rad(Rotation[To] * (Random.new():NextNumber(1, 1.01)* Spring.Velocity[To]))) * RotationPhysicsMultiply 
						end

						local scaleVector = Vector3.new(1, 1, 1)
						if Property.Scale ~= nil and Property.Scale then
							scaleVector = Vector3.new(
								math.clamp(1+ RotationList.X/4,0.8,1.1),
								math.clamp(1+ RotationList.Y/4,0.8,1.1),
								math.clamp(1+ RotationList.Z/4,0.8,1.1)
							)
							task.spawn(function()		
								Part.Size = Property.Size * scaleVector
								local mesh = Part:FindFirstChildOfClass("SpecialMesh")
								if mesh then mesh.Scale = Property.Size * scaleVector end
							end)
						end

						Weld.C0 = CF * Function.CFrameMultiply(CFrame.new(PositionList.X, PositionList.Y, PositionList.Z), { X = scaleVector.X, Y = scaleVector.Y, Z = scaleVector.Z }) * CFrame.Angles(RotationList.X, RotationList.Y, -RotationList.Z)
					end

					Property.OriginCFrame = CurrentCFrame 
				end)
			end
		end
	end)

--------------------------------------------------
-- COMPACT MACOS DOCK UI (GREEN THEME, CLOSER TO BOTTOM)
-- WITH NEW MINIMIZE APP
--------------------------------------------------

local UIS = game:GetService("UserInputService")
local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local PlayerGui = Player:WaitForChild("PlayerGui")

local function addCorner(object, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius)
	corner.Parent = object
end

local function addStroke(object, color, thickness, transparency)
	local s = Instance.new("UIStroke")
	s.Color = color
	s.Thickness = thickness
	s.Transparency = transparency or 0
	s.Parent = object
end

local DOCK_COLORS = {
	Dock = Color3.fromRGB(30, 40, 35),
	DockStroke = Color3.fromRGB(80, 180, 100),
	Icon = Color3.fromRGB(45, 60, 50),
	IconHover = Color3.fromRGB(60, 80, 65),
	Green = Color3.fromRGB(80, 180, 100),
	White = Color3.fromRGB(245, 250, 245),
	Panel = Color3.fromRGB(35, 45, 40)
}

local uvEnabled = false

local function setUV(enabled)
	local data = PlayerData[Player.Name]
	if not data then return false end
	data.UVToggle = enabled
	uvEnabled = enabled
	local character = Player.Character or Player.CharacterAdded:Wait()
	Function.CharacterExecute(character, Player.Name)
	return true
end

local function toggleUV()
	setUV(not uvEnabled)
end

local function increaseScale()
	local data = PlayerData[Player.Name]
	if not data then return end
	data.BreastsScale += 0.1
	data.ButtsScale += 0.1
	Function.CharacterExecute(Player.Character, Player.Name)
end

local function decreaseScale()
	local data = PlayerData[Player.Name]
	if not data then return end
	data.BreastsScale -= 0.1
	data.ButtsScale -= 0.1
	Function.CharacterExecute(Player.Character, Player.Name)
end

local function morphEveryone()
	local localData = PlayerData[Player.Name]
	for _, targetPlayer in ipairs(Players:GetPlayers()) do
		Function.PlayerDataAdd(targetPlayer.Name)
		PlayerData[targetPlayer.Name].UVToggle = localData.UVToggle
		PlayerData[targetPlayer.Name].BreastsScale = localData.BreastsScale
		PlayerData[targetPlayer.Name].ButtsScale = localData.ButtsScale
		if targetPlayer.Character then
			Function.CharacterExecute(targetPlayer.Character, targetPlayer.Name)
		end
	end
end

local playerListGui = Instance.new("ScreenGui")
playerListGui.Name = "PlayerListGui"
playerListGui.ResetOnSpawn = false
playerListGui.IgnoreGuiInset = true
playerListGui.DisplayOrder = 30
playerListGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
playerListGui.Enabled = false
playerListGui.Parent = PlayerGui

local listFrame = Instance.new("Frame")
listFrame.Size = UDim2.fromOffset(280, 380)
listFrame.Position = UDim2.new(0.5, -140, 0.5, -190)
listFrame.BackgroundColor3 = DOCK_COLORS.Panel
listFrame.BorderSizePixel = 0
listFrame.Parent = playerListGui
addCorner(listFrame, 16)
addStroke(listFrame, DOCK_COLORS.Green, 2, 0.15)

local listTitle = Instance.new("TextLabel")
listTitle.Size = UDim2.new(1, -40, 0, 40)
listTitle.Position = UDim2.fromOffset(20, 0)
listTitle.BackgroundTransparency = 1
listTitle.Text = "SELECT PLAYER"
listTitle.TextColor3 = DOCK_COLORS.White
listTitle.TextSize = 16
listTitle.Font = Enum.Font.GothamBold
listTitle.TextXAlignment = Enum.TextXAlignment.Left
listTitle.Parent = listFrame

local listClose = Instance.new("TextButton")
listClose.Size = UDim2.fromOffset(32, 32)
listClose.Position = UDim2.new(1, -40, 0, 4)
listClose.BackgroundColor3 = Color3.fromRGB(160, 55, 65)
listClose.Text = "×"
listClose.TextColor3 = DOCK_COLORS.White
listClose.TextSize = 23
listClose.Font = Enum.Font.GothamBold
listClose.BorderSizePixel = 0
listClose.Parent = listFrame
addCorner(listClose, 10)

local scrollingFrame = Instance.new("ScrollingFrame")
scrollingFrame.Size = UDim2.new(1, -20, 1, -60)
scrollingFrame.Position = UDim2.fromOffset(10, 50)
scrollingFrame.BackgroundTransparency = 1
scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
scrollingFrame.ScrollBarThickness = 6
scrollingFrame.ScrollBarImageColor3 = DOCK_COLORS.Green
scrollingFrame.Parent = listFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 8)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = scrollingFrame

local function updatePlayerList()
	for _, child in ipairs(scrollingFrame:GetChildren()) do
		if child:IsA("GuiObject") then child:Destroy() end
	end
	
	local localData = PlayerData[Player.Name]
	
	for _, targetPlayer in ipairs(Players:GetPlayers()) do
		local item = Instance.new("Frame")
		item.Size = UDim2.new(1, 0, 0, 50)
		item.BackgroundColor3 = DOCK_COLORS.Icon
		item.BorderSizePixel = 0
		item.Parent = scrollingFrame
		addCorner(item, 8)
		
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, 0, 1, 0)
		btn.BackgroundTransparency = 1
		btn.Text = ""
		btn.Parent = item
		
		local thumb = Instance.new("ImageLabel")
		thumb.Size = UDim2.fromOffset(36, 36)
		thumb.Position = UDim2.fromOffset(7, 7)
		thumb.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		thumb.BorderSizePixel = 0
		thumb.Parent = item
		addCorner(thumb, 18)
		
		task.spawn(function()
			local success, thumbUrl = pcall(function()
				return Players:GetUserThumbnailAsync(targetPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
			end)
			if success then thumb.Image = thumbUrl end
		end)
		
		local nameLabel = Instance.new("TextLabel")
		nameLabel.Size = UDim2.new(1, -60, 1, 0)
		nameLabel.Position = UDim2.fromOffset(50, 0)
		nameLabel.BackgroundTransparency = 1
		nameLabel.Text = targetPlayer.Name
		nameLabel.TextColor3 = DOCK_COLORS.White
		nameLabel.TextSize = 14
		nameLabel.Font = Enum.Font.GothamBold
		nameLabel.TextXAlignment = Enum.TextXAlignment.Left
		nameLabel.Parent = item
		
		btn.Activated:Connect(function()
			Function.PlayerDataAdd(targetPlayer.Name)
			PlayerData[targetPlayer.Name].UVToggle = localData.UVToggle
			PlayerData[targetPlayer.Name].BreastsScale = localData.BreastsScale
			PlayerData[targetPlayer.Name].ButtsScale = localData.ButtsScale
			
			if targetPlayer.Character then
				Function.CharacterExecute(targetPlayer.Character, targetPlayer.Name)
			end
			playerListGui.Enabled = false
		end)
	end
	
	task.defer(function()
		scrollingFrame.CanvasSize = UDim2.fromOffset(0, listLayout.AbsoluteContentSize.Y + 16)
	end)
end

listClose.Activated:Connect(function()
	playerListGui.Enabled = false
end)

local function startTargetSelection()
	updatePlayerList()
	playerListGui.Enabled = true
end

-- Settings Panel (UNCHANGED)
local settingsGui = Instance.new("ScreenGui")
settingsGui.Name = "SettingsGui"
settingsGui.ResetOnSpawn = false
settingsGui.IgnoreGuiInset = true
settingsGui.DisplayOrder = 35
settingsGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
settingsGui.Enabled = false
settingsGui.Parent = PlayerGui

local settingsFrame = Instance.new("Frame")
settingsFrame.Size = UDim2.fromOffset(300, 250)
settingsFrame.Position = UDim2.new(0.5, -150, 0.5, -125)
settingsFrame.BackgroundColor3 = DOCK_COLORS.Panel
settingsFrame.BorderSizePixel = 0
settingsFrame.Parent = settingsGui
addCorner(settingsFrame, 16)
addStroke(settingsFrame, DOCK_COLORS.Green, 2, 0.15)

local settingsTitle = Instance.new("TextLabel")
settingsTitle.Size = UDim2.new(1, -40, 0, 40)
settingsTitle.Position = UDim2.fromOffset(20, 0)
settingsTitle.BackgroundTransparency = 1
settingsTitle.Text = "SETTINGS"
settingsTitle.TextColor3 = DOCK_COLORS.White
settingsTitle.TextSize = 16
settingsTitle.Font = Enum.Font.GothamBold
settingsTitle.TextXAlignment = Enum.TextXAlignment.Left
settingsTitle.Parent = settingsFrame

local settingsClose = Instance.new("TextButton")
settingsClose.Size = UDim2.fromOffset(32, 32)
settingsClose.Position = UDim2.new(1, -40, 0, 4)
settingsClose.BackgroundColor3 = Color3.fromRGB(160, 55, 65)
settingsClose.Text = "×"
settingsClose.TextColor3 = DOCK_COLORS.White
settingsClose.TextSize = 23
settingsClose.Font = Enum.Font.GothamBold
settingsClose.BorderSizePixel = 0
settingsClose.Parent = settingsFrame
addCorner(settingsClose, 10)

local settingsContent = Instance.new("Frame")
settingsContent.Size = UDim2.new(1, -20, 1, -60)
settingsContent.Position = UDim2.fromOffset(10, 50)
settingsContent.BackgroundTransparency = 1
settingsContent.Parent = settingsFrame

local settingsLayout = Instance.new("UIListLayout")
settingsLayout.Padding = UDim.new(0, 10)
settingsLayout.SortOrder = Enum.SortOrder.LayoutOrder
settingsLayout.Parent = settingsContent

local function addSettingButton(label, callback)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(1, 0, 0, 40)
	button.BackgroundColor3 = DOCK_COLORS.Icon
	button.Text = label
	button.TextColor3 = DOCK_COLORS.White
	button.Font = Enum.Font.GothamBold
	button.TextSize = 14
	button.BorderSizePixel = 0
	button.Parent = settingsContent
	addCorner(button, 8)
	
	button.Activated:Connect(function()
		local success, err = pcall(callback)
		if not success then warn("Setting failed:", err) end
	end)
	
	return button
end

local uvStatusButton = addSettingButton("UV: OFF", function()
	toggleUV()
	uvStatusButton.Text = uvEnabled and "UV: ON" or "UV: OFF"
	uvStatusButton.BackgroundColor3 = uvEnabled and Color3.fromRGB(35, 145, 90) or DOCK_COLORS.Icon
end)

addSettingButton("Reset Scale to Default", function()
	local data = PlayerData[Player.Name]
	if data then
		data.BreastsScale = 1
		data.ButtsScale = 1
		Function.CharacterExecute(Player.Character, Player.Name)
	end
end)

addSettingButton("Toggle Physics", function()
	local data = PlayerData[Player.Name]
	if data then
		data.BodyPartPhysics = not data.BodyPartPhysics
		Function.CharacterExecute(Player.Character, Player.Name)
	end
end)

addSettingButton("Reset Morph", function()
	local data = PlayerData[Player.Name]
	if data then
		data.MorphActive = false
		Function.CharacterReset(Player.Character, Player.Name)
	end
end)

settingsClose.Activated:Connect(function()
	settingsGui.Enabled = false
end)

local function openSettings()
	settingsGui.Enabled = true
end

--------------------------------------------------
-- MAIN DOCK UI WITH MINIMIZE FEATURE
--------------------------------------------------

local oldGui = PlayerGui:FindFirstChild("ClemonMobileMenu")
if oldGui then oldGui:Destroy() end

local mobileGui = Instance.new("ScreenGui")
mobileGui.Name = "ClemonMobileMenu"
mobileGui.ResetOnSpawn = false
mobileGui.IgnoreGuiInset = true
mobileGui.DisplayOrder = 20
mobileGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
mobileGui.Parent = PlayerGui

-- Main Dock Frame
local dock = Instance.new("Frame")
dock.Name = "Dock"
dock.Size = UDim2.fromOffset(350, 55)
dock.Position = UDim2.new(0.5, -175, 1, -65)
dock.BackgroundColor3 = DOCK_COLORS.Dock
dock.BackgroundTransparency = 0.15
dock.BorderSizePixel = 0
dock.ZIndex = 50
dock.Parent = mobileGui
addCorner(dock, 16)
addStroke(dock, DOCK_COLORS.DockStroke, 2, 0.3)

local dockLayout = Instance.new("UIListLayout")
dockLayout.Padding = UDim.new(0, 6)
dockLayout.FillDirection = Enum.FillDirection.Horizontal
dockLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
dockLayout.VerticalAlignment = Enum.VerticalAlignment.Center
dockLayout.Parent = dock

local function createDockIcon(icon, label, callback)
	local iconButton = Instance.new("TextButton")
	iconButton.Size = UDim2.fromOffset(42, 42)
	iconButton.BackgroundColor3 = DOCK_COLORS.Icon
	iconButton.Text = icon
	iconButton.TextColor3 = DOCK_COLORS.White
	iconButton.TextSize = 20
	iconButton.Font = Enum.Font.GothamBold
	iconButton.BorderSizePixel = 0
	iconButton.ZIndex = 51
	iconButton.Parent = dock
	addCorner(iconButton, 10)
	
	iconButton.MouseEnter:Connect(function()
		iconButton.BackgroundColor3 = DOCK_COLORS.IconHover
		iconButton.Size = UDim2.fromOffset(46, 46)
	end)
	
	iconButton.MouseLeave:Connect(function()
		iconButton.BackgroundColor3 = DOCK_COLORS.Icon
		iconButton.Size = UDim2.fromOffset(42, 42)
	end)
	
	iconButton.Activated:Connect(function()
		local success, err = pcall(callback)
		if not success then warn("Icon action failed:", err) end
	end)
	
	return iconButton
end

createDockIcon("☀", "UV", toggleUV)
createDockIcon("+", "+", increaseScale)
createDockIcon("-", "-", decreaseScale)
createDockIcon("👥", "All", morphEveryone)
createDockIcon("👤", "Pick", startTargetSelection)
createDockIcon("⚙", "Set", openSettings)

--------------------------------------------------
-- NEW: MINIMIZE APP (collapses dock with smooth animation)
--------------------------------------------------

local isDockMinimized = false
local dockHidden = false

-- Small restore button (appears when dock is minimized)
local restoreButton = Instance.new("TextButton")
restoreButton.Name = "RestoreButton"
restoreButton.Size = UDim2.fromOffset(40, 40)
restoreButton.Position = UDim2.new(0.5, -20, 1, -50) -- Same position as dock center
restoreButton.BackgroundColor3 = DOCK_COLORS.Dock
restoreButton.BackgroundTransparency = 0.15
restoreButton.BorderSizePixel = 0
restoreButton.Text = "▲"
restoreButton.TextColor3 = DOCK_COLORS.Green
restoreButton.TextSize = 22
restoreButton.Font = Enum.Font.GothamBold
restoreButton.ZIndex = 50
restoreButton.Visible = false
restoreButton.Parent = mobileGui
addCorner(restoreButton, 20)
addStroke(restoreButton, DOCK_COLORS.DockStroke, 2, 0.3)

-- Smooth animation function
local function animateDock(expand)
	local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
	
	if expand then
		-- Restore: fade in and slide up
		restoreButton.Visible = false
		dock.Visible = true
		dock.Position = UDim2.new(0.5, -175, 1, 10) -- Start below screen
		dock.BackgroundTransparency = 1
		
		local posTween = TweenService:Create(dock, tweenInfo, {
			Position = UDim2.new(0.5, -175, 1, -65)
		})
		local fadeTween = TweenService:Create(dock, tweenInfo, {
			BackgroundTransparency = 0.15
		})
		
		posTween:Play()
		fadeTween:Play()
		dockHidden = false
	else
		-- Minimize: fade out and slide down
		local posTween = TweenService:Create(dock, tweenInfo, {
			Position = UDim2.new(0.5, -175, 1, 10)
		})
		local fadeTween = TweenService:Create(dock, tweenInfo, {
			BackgroundTransparency = 1
		})
		
		posTween:Play()
		fadeTween:Play()
		
		-- After animation, hide dock and show restore button
		task.delay(0.4, function()
			dock.Visible = false
			restoreButton.Visible = true
			restoreButton.BackgroundTransparency = 1
			restoreButton.Position = UDim2.new(0.5, -20, 1, 10)
			
			local restoreFade = TweenService:Create(restoreButton, tweenInfo, {
				BackgroundTransparency = 0.15,
				Position = UDim2.new(0.5, -20, 1, -50)
			})
			restoreFade:Play()
		end)
		
		dockHidden = true
	end
end

-- Minimize icon (added to dock)
createDockIcon("📍", "Hide", function()
	if not dockHidden then
		animateDock(false)
	end
end)

-- Restore button click
restoreButton.Activated:Connect(function()
	if dockHidden then
		animateDock(true)
	end
end)

task.spawn(function()
	local character = Player.Character or Player.CharacterAdded:Wait()
	local success, err = pcall(function() setUV(true) end)
	if not success then
		warn("Could not enable UV automatically:", err)
	end
end)

print("Unavatar Dock UI loaded with Minimize feature")
print("Click 📍 to minimize, click ▲ to restore")

game:GetService("UserInputService").InputBegan:Connect(function(input,gpe)
	if not gpe then
		if input.KeyCode == Enum.KeyCode.C then
			PlayerData[Player.Name].UVToggle = not PlayerData[Player.Name].UVToggle
			Function.CharacterExecute(Player.Character, Player.Name)
		elseif input.KeyCode == Enum.KeyCode.RightBracket then
			PlayerData[Player.Name].BreastsScale = PlayerData[Player.Name].BreastsScale + 0.1
			PlayerData[Player.Name].ButtsScale = PlayerData[Player.Name].ButtsScale + 0.1
			Function.CharacterExecute(Player.Character, Player.Name)
		elseif input.KeyCode == Enum.KeyCode.LeftBracket then
			PlayerData[Player.Name].BreastsScale = PlayerData[Player.Name].BreastsScale - 0.1
			PlayerData[Player.Name].ButtsScale = PlayerData[Player.Name].ButtsScale - 0.1
			Function.CharacterExecute(Player.Character, Player.Name)
		elseif input.KeyCode == Enum.KeyCode.B then
			morphEveryone()
		elseif input.KeyCode == Enum.KeyCode.Equals then
			startTargetSelection()
		elseif input.KeyCode == Enum.KeyCode.H then
			-- H key toggles dock minimize
			if dockHidden then
				animateDock(true)
			else
				animateDock(false)
			end
		end
	end
end)

local TextChatService = game:GetService("TextChatService")
TextChatService.MessageReceived:Connect(function(TextChatMessage)
	local Command = string.split(TextChatMessage.Text, " ")
	if Command[1] == "/execute" then
		Function.CharacterExecute(workspace:FindFirstChild(Command[2]), Command[2])
	end
end)

end

task.wait(1)
run(Players.LocalPlayer)
