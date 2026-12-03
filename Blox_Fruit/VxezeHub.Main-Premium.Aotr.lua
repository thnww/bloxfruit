local spilled = {
	HttpService = game:GetService("HttpService"),
	gethwid = gethwid and gethwid()
}

if not spilled.gethwid then
	spilled.gethwid = game:GetService("RbxAnalyticsService"):GetClientId()
end

spilled.Key = _G.Premium.Key
spilled.Key = spilled.Key or ""
spilled.User = _G.Premium.User or ""
spilled.Name = game.Players.LocalPlayer.Name
spilled.v1 = tostring(game.PlaceId)

if spilled.Key == "" then
	game.Players.LocalPlayer:Kick("Invalid key! Use /get_script in Discord to get your key.")

	return
end

if spilled.User == "" then
	game.Players.LocalPlayer:Kick("Missing User ID! Use /get_script in Discord.")

	return
end

urlEncode = function(p1)
	return p1 and string.gsub(string.gsub(string.gsub(p1, "\n", "\r\n"), "([^%w %-%_%.%~])", function(p2)
		return string.format("%%%02X", string.byte(p2))
	end), " ", "%%20")
end
getData = function(p3)
	for i = 1, 3 do
		local ok, result = pcall(function()
			return game:HttpGet(p3, true)
		end)

		if ok and result and result ~= "" then
			local ok2, result2 = pcall(function()
				return spilled.HttpService:JSONDecode(result)
			end)

			if ok2 then
				return result2
			end
		end

		wait(2)
	end

	return nil
end
spilled.v6 = getData("http://us3.bot-hosting.net:21291" .. "/check_key?key=" .. urlEncode(spilled.Key))

if not spilled.v6 then
	game.Players.LocalPlayer:Kick("Cannot connect to authentication server. Please try again later.")

	return
end

if spilled.v6.status ~= "true" then
	local msg = spilled.v6.msg or "Unknown error"

	if msg == "blacklisted" then
		game.Players.LocalPlayer:Kick("Key has been blacklisted - Contact admin in Discord.")
	elseif msg == "Key not found" then
		game.Players.LocalPlayer:Kick("Key not found - Use /get_script to get valid key.")
	elseif msg:find("expired") then
		local LocalPlayer = game.Players.LocalPlayer

		LocalPlayer:Kick("Key expired - Use /qr in Discord to renew subscription.")
	elseif msg:find("Key expired") then
		game.Players.LocalPlayer:Kick("Key expired - Use /qr in Discord to renew subscription.")
	else
		game.Players.LocalPlayer:Kick("Authentication failed: " .. msg)
	end

	return
end

spilled.v8 = getData("http://us3.bot-hosting.net:21291" .. "/check_hwid?hwid=" .. urlEncode(spilled.gethwid) .. "&key=" .. urlEncode(spilled.Key) .. "&roblox_name=" .. urlEncode(spilled.Name) .. "&game_id=" .. urlEncode(spilled.v1))

if not spilled.v8 then
	game.Players.LocalPlayer:Kick("Cannot verify HWID - Try again later.")

	return
end

if spilled.v8.status ~= "true" then
	if spilled.v8.msg == "HWID mismatch" then
		game.Players.LocalPlayer:Kick("HWID mismatch - Use /reset_hwid in Discord to reset HWID.")
	else
		game.Players.LocalPlayer:Kick("HWID verification failed: " .. (spilled.v8.msg or "Unknown error"))
	end

	return
end

print("🔹License Type: " .. (spilled.v8.type or "Premium"))
print("🔹User Id : " .. spilled.User)
print("🔹Hwid : " .. spilled.gethwid)
print("🔹nguoi tinh 1 dem cua em")

repeat
	task.wait()
until game:IsLoaded()

spilled.v9 = cloneref(game:GetService("Players"))
spilled.v10 = cloneref(game:GetService("HttpService"))
spilled.RunService = game:GetService("RunService")
spilled.VirtualInputManager = game:GetService("VirtualInputManager")
spilled.TweenService = game:GetService("TweenService")
spilled.CoreGui = game:GetService("CoreGui")
spilled.GuiService = game:GetService("GuiService")
spilled.ReplicatedStorage = game:GetService("ReplicatedStorage")
spilled.TeleportService = game:GetService("TeleportService")

repeat
	task.wait()
until spilled.v9.LocalPlayer

spilled.LocalPlayer = spilled.v9.LocalPlayer
spilled.ok, spilled.result = pcall(function()
	return spilled.LocalPlayer:GetMouse()
end)

if not (spilled.ok and spilled.result) then
end

spilled.Character = spilled.LocalPlayer.Character or spilled.LocalPlayer.CharacterAdded:Wait()
spilled.HumanoidRootPart = spilled.Character:WaitForChild("HumanoidRootPart")
spilled.GET = spilled.ReplicatedStorage:WaitForChild("Assets"):WaitForChild("Remotes"):WaitForChild("GET")
spilled.v11 = nil
task.spawn(function()
	local ok, result = pcall(function()
		return spilled.ReplicatedStorage:WaitForChild("Assets", 10):WaitForChild("Remotes", 10):WaitForChild("POST", 10)
	end)

	if ok then
		spilled.v11 = result
	end
end)
spilled.PlayerGui = spilled.LocalPlayer:WaitForChild("PlayerGui")
spilled.Interface = spilled.PlayerGui:WaitForChild("Interface")
spilled.Gradient = nil
spilled.ok2, spilled.result2 = pcall(function()
	spilled.Gradient = spilled.PlayerGui.Interface.HUD.Main.Top.Blades.Inner.Bar.Gradient
end)
spilled.v12 = "Vxeze_Hub_Premium/AOT_Revolution" .. "/" .. spilled.LocalPlayer.Name .. ".json"

if not isfolder("Vxeze_Hub_Premium") then
	makefolder("Vxeze_Hub_Premium")
end

if isfolder("Vxeze_Hub_Premium/AOT_Revolution") then
	spilled.t1 = {}
	LoadSettings = function()
		if isfile(spilled.v12) then
			local ok, result = pcall(function()
				return spilled.v10:JSONDecode(readfile(spilled.v12))
			end)

			if ok and result and type(result) == "table" then
				spilled.t1 = result

				return true
			end
		end

		return false
	end
	SaveSettings = function()
		local ok, result = pcall(function()
			return spilled.v10:JSONEncode(spilled.t1)
		end)

		if not ok or not result then
			return false
		end

		writefile(spilled.v12, result)

		return true
	end
	ResetSettings = function()
		if isfile(spilled.v12) then
			delfile(spilled.v12)
		end

		spilled.t1 = {}
	end
	LoadSettings()
	spilled.lib = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
	spilled.v14 = spilled.lib:CreateWindow({
		Title = "Vxeze Hub [ Premium ]",
		SubTitle = "Attack on Titan Revolution",
		TabWidth = 160,
		Size = UDim2.fromOffset(500, 350),
		Acrylic = false,
		Theme = "Dark",
		MinimizeKey = Enum.KeyCode.LeftControl
	})
	spilled.t2 = {
		Status = spilled.v14:AddTab({
			Title = "Status",
			Icon = "align-end-vertical"
		}),
		Combat = spilled.v14:AddTab({
			Title = "Main",
			Icon = "code"
		}),
		Automation = spilled.v14:AddTab({
			Title = "Stack",
			Icon = "component"
		}),
		Visual = spilled.v14:AddTab({
			Title = "Visual",
			Icon = "user"
		}),
		Utilities = spilled.v14:AddTab({
			Title = "Utilities",
			Icon = "shield"
		}),
		Missions = spilled.v14:AddTab({
			Title = "Missions",
			Icon = "leaf"
		}),
		Raids = spilled.v14:AddTab({
			Title = "Raids",
			Icon = "cherry"
		}),
		Webhook = spilled.v14:AddTab({
			Title = "Webhook",
			Icon = "cog"
		})
	}

	if game.PlaceId == 13379208636 then
		spilled.t2.MainMenu = spilled.v14:AddTab({
			Title = "Main Menu",
			Icon = ""
		})
	end

	spilled.LocalPlayer2 = game.Players.LocalPlayer
	spilled.t2.Status:AddSection("Information")
	spilled.v15 = spilled.t2.Status:AddParagraph({
		Title = "⏰ Game Time",
		Content = "Loading..."
	})

	do
		local v16 = spilled.t2.Status:AddParagraph({
			Title = "💻 System Info",
			Content = "Loading..."
		})

		UpdateTime = function()
			local v17 = math.floor(workspace.DistributedGameTime + 0.5)

			spilled.v15:SetDesc(string.format("%02d:%02d:%02d", math.floor(v17 / 3600) % 24, math.floor(v17 / 60) % 60, v17 % 60))
		end
		task.spawn(function()
			while task.wait() do
				pcall(UpdateTime)
			end
		end)
		UpdateInfo = function()
			local realPhysicsFPS = workspace:GetRealPhysicsFPS()

			v16:SetDesc(string.format("[FPS] %d\n[Ping] %s\n[Game] %s\n[Player] %s\n[Executor] %s", realPhysicsFPS, game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValueString(), game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name, spilled.LocalPlayer2.Name, identifyexecutor and identifyexecutor() or "Unknown"))
		end
		task.spawn(function()
			while task.wait() do
				pcall(UpdateInfo)
			end
		end)
		spilled.t2.Status:AddSection("Discord Servers")
		spilled.t2.Status:AddButton({
			Title = "Copy Discord Link",
			Description = "Vxeze Hub | Studio",
			Callback = function()
				setclipboard("discord.gg/mBz72XX6MS")
				spilled.lib:Notify({
					Title = "Copied!",
					Content = "discord.gg/mBz72XX6MS",
					Duration = 2
				})
			end
		})
		spilled.v14:SelectTab(spilled.t2.Combat)

		local n1 = 300

		spilled.v18 = false
		spilled.s1 = "Teleportation"
		spilled.v19 = true

		local n2 = 0

		spilled.v20 = false

		local n3 = 5
		local n4 = 100
		local t3 = {}

		showKillNotification = function(p4)
			if not spilled.v19 then
				return
			end

			local ScreenGui = Instance.new("ScreenGui")

			ScreenGui.Name = "TitanNotif_" .. tick()
			ScreenGui.ResetOnSpawn = false
			ScreenGui.IgnoreGuiInset = true
			ScreenGui.Parent = spilled.CoreGui

			local Frame = Instance.new("Frame")

			Frame.Size = UDim2.new(0, 190, 0, 75)
			Frame.Position = UDim2.new(1, 20, 0, 10 + #t3 * 80)
			Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
			Frame.BorderSizePixel = 2
			Frame.BorderColor3 = Color3.fromRGB(184, 164, 101)
			Frame.Parent = ScreenGui

			local TextLabel = Instance.new("TextLabel", Frame)

			TextLabel.Size = UDim2.new(0.65, 0, 1, 0)
			TextLabel.Position = UDim2.new(0, 5, 0, 0)
			TextLabel.BackgroundTransparency = 1
			TextLabel.Text = "Successfully\nHit:"
			TextLabel.TextColor3 = Color3.fromRGB(184, 164, 101)
			TextLabel.Font = Enum.Font.Fantasy
			TextLabel.TextScaled = true
			TextLabel.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel.TextYAlignment = Enum.TextYAlignment.Center

			local TextLabel2 = Instance.new("TextLabel", Frame)

			TextLabel2.Size = UDim2.new(0, 60, 0.5, 0)
			TextLabel2.Position = UDim2.new(1, -65, 0, 0)
			TextLabel2.BackgroundTransparency = 1
			TextLabel2.Text = tostring(p4)
			TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel2.Font = Enum.Font.Fantasy
			TextLabel2.TextScaled = true
			TextLabel2.TextXAlignment = Enum.TextXAlignment.Right
			TextLabel2.TextYAlignment = Enum.TextYAlignment.Bottom

			local TextLabel3 = Instance.new("TextLabel", Frame)

			TextLabel3.Size = UDim2.new(0.6, 0, 0.5, 0)
			TextLabel3.Position = UDim2.new(1, -115, 0.5, 0)
			TextLabel3.BackgroundTransparency = 1
			TextLabel3.Text = "Titans"
			TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel3.Font = Enum.Font.Fantasy
			TextLabel3.TextScaled = true
			TextLabel3.TextXAlignment = Enum.TextXAlignment.Right
			TextLabel3.TextYAlignment = Enum.TextYAlignment.Top
			table.insert(t3, ScreenGui)
			spilled.TweenService:Create(Frame, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
				Position = UDim2.new(1, -210, 0, 10 + (#t3 - 1) * 80)
			}):Play()
			task.delay(5, function()
				spilled.TweenService:Create(Frame, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
					Position = UDim2.new(1, 20, Frame.Position.Y.Scale, Frame.Position.Y.Offset),
					BackgroundTransparency = 1
				}):Play()
				task.wait(0.4)
				ScreenGui:Destroy()

				local v28, v29, v30 = ipairs(t3)

				while true do
					local v31 = table.pack(v28(v29, v30))

					if not v31[1] then
						break
					end

					local v32 = v31[1]

					v30 = v31[1]

					if v31[2] == ScreenGui then
						table.remove(t3, v32)

						break
					end
				end

				local v33, v34, v35 = ipairs(t3)
				local Frame2

				while true do
					local v37 = table.pack(v33(v34, v35))

					if not v37[1] then
						break
					end

					local v38 = v37[1]

					v35 = v37[1]

					local Frame3 = (v37[2]):FindFirstChildWhichIsA("Frame")

					if Frame3 then
						local r16 = spilled.TweenService
						local Create = spilled.TweenService.Create
						local v42 = Frame3
						local tweenInfo = TweenInfo.new(0.3)

						while true do
							Create(r16, v42, tweenInfo, {
								Position = UDim2.new(1, -210, 0, 10 + (v38 - 1) * 80)
							}):Play()

							local exitTo

							while true do
								local v45 = table.pack(v33(v34, v35))

								if not v45[1] then
									break
								end

								v38 = v45[1]
								v35 = v45[1]
								Frame2 = (v45[2]):FindFirstChildWhichIsA("Frame")

								if Frame2 then
									exitTo = 1

									break
								end
							end

							if exitTo ~= 1 then
								break
							end

							r16 = spilled.TweenService
							Create = spilled.TweenService.Create
							v42 = Frame2
							tweenInfo = TweenInfo.new(0.3)
						end

						return
					end
				end
			end)
		end
		getClosestValidNape = function()
			local Titans = workspace:FindFirstChild("Titans")

			if not Titans then
				return nil
			end

			local t4 = {
				"Attack_Titan",
				"Female_Titan",
				"Armored_Titan"
			}
			local v48, v49, v50 = ipairs(t4)
			local exitTo
			local Nape

			while true do
				local v53 = table.pack(v48(v49, v50))

				if not v53[1] then
					exitTo = 1

					break
				end

				v50 = v53[1]

				local v54 = Titans:FindFirstChild(v53[2])

				if not v54 or not v54:FindFirstChild("Humanoid") or not (v54.Humanoid.Health > 0) then
					continue
				end

				local Hit = v54:FindFirstChild("Hitboxes") and v54.Hitboxes:FindFirstChild("Hit")

				Nape = Hit and Hit:FindFirstChild("Nape")

				if Nape and Nape:IsA("BasePart") then
					break
				end
			end

			local v56

			if exitTo == 1 then
				v56 = nil

				local huge = math.huge
				local v58, v59, v60 = ipairs(Titans:GetChildren())

				while true do
					local v61 = table.pack(v58(v59, v60))

					if not v61[1] then
						break
					end

					local v62 = v61[2]

					v60 = v61[1]

					if not table.find(t4, v62.Name) then
						local Hitboxes = v62:FindFirstChild("Hitboxes")

						if Hitboxes then
							local Hit = Hitboxes:FindFirstChild("Hit")

							if Hit then
								local Nape2 = Hit:FindFirstChild("Nape")
								local Humanoid = v62:FindFirstChildWhichIsA("Humanoid")

								if Nape2 and Nape2:IsA("BasePart") and Nape2:IsDescendantOf(workspace) and Humanoid and Humanoid.Health > 0 then
									local Magnitude = (spilled.HumanoidRootPart.Position - Nape2.Position).Magnitude

									if Magnitude < huge then
										v56 = Nape2
										huge = Magnitude
									end
								end
							end
						end
					end
				end
			else
				local exitTo3

				while not Nape:IsDescendantOf(workspace) do
					local exitTo2

					while true do
						local v70 = table.pack(v48(v49, v50))

						if not v70[1] then
							exitTo2 = 1

							break
						end

						v50 = v70[1]

						local v71 = Titans:FindFirstChild(v70[2])

						if not v71 or not v71:FindFirstChild("Humanoid") or not (v71.Humanoid.Health > 0) then
							continue
						end

						local Hit = v71:FindFirstChild("Hitboxes") and v71.Hitboxes:FindFirstChild("Hit")

						Nape = Hit and Hit:FindFirstChild("Nape")

						if Nape and Nape:IsA("BasePart") then
							break
						end
					end

					if exitTo2 == 1 then
						exitTo3 = 1

						break
					end
				end

				if exitTo3 ~= 1 then
					return Nape
				end

				v56 = nil

				local huge = math.huge
				local v74, v75, v76 = ipairs(Titans:GetChildren())

				while true do
					local v77 = table.pack(v74(v75, v76))

					if not v77[1] then
						break
					end

					local v78 = v77[2]

					v76 = v77[1]

					if not table.find(t4, v78.Name) then
						local Hitboxes = v78:FindFirstChild("Hitboxes")

						if Hitboxes then
							local Hit = Hitboxes:FindFirstChild("Hit")

							if Hit then
								local Nape2 = Hit:FindFirstChild("Nape")
								local Humanoid = v78:FindFirstChildWhichIsA("Humanoid")

								if Nape2 and Nape2:IsA("BasePart") and Nape2:IsDescendantOf(workspace) and Humanoid and Humanoid.Health > 0 then
									local Magnitude = (spilled.HumanoidRootPart.Position - Nape2.Position).Magnitude

									if Magnitude < huge then
										v56 = Nape2
										huge = Magnitude
									end
								end
							end
						end
					end
				end
			end

			return v56
		end
		getLegitDamage = function(p5)
			local Character = spilled.LocalPlayer.Character

			if not Character or not Character:FindFirstChild("HumanoidRootPart") then
				return 0, 0.25
			end

			local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

			return math.clamp(math.floor(HumanoidRootPart.AssemblyLinearVelocity.Magnitude * 2 + (HumanoidRootPart.Position - p5.Position).Magnitude / 4) * (math.random(95, 105) / 100), 200, 300), math.random(20, 30) / 100
		end

		local t5 = {}
		local connection

		killFromAbove = function()
			repeat
				task.wait()
			until spilled.v11

			task.wait(n3)

			if connection then
				connection:Disconnect()
			end

			connection = spilled.RunService.Heartbeat:Connect(function()
				if spilled.v18 and spilled.Character then
					if spilled.HumanoidRootPart and not (spilled.Character.Humanoid.Health <= 0) then
						local v88 = getClosestValidNape()

						if not v88 or not v88:IsDescendantOf(workspace) then
							return
						end

						local Model = v88:FindFirstAncestorWhichIsA("Model")
						local Humanoid = Model and Model:FindFirstChildWhichIsA("Humanoid")

						if not Humanoid or Humanoid.Health <= 0 then
							return
						end

						local v91 = v88.Position + Vector3.new(math.random(-5, 5), n4, math.random(-5, 5))

						if spilled.s1 == "Gliding" then
							spilled.HumanoidRootPart.AssemblyLinearVelocity = (v91 - spilled.HumanoidRootPart.Position).Unit * n1
						else
							spilled.HumanoidRootPart.CFrame = CFrame.new(v91)
						end

						local Magnitude = (spilled.HumanoidRootPart.Position - v88.Position).Magnitude
						local fullName = v88:GetFullName()

						if Magnitude <= 1500 then
							local v94, v95

							if not t5[fullName] then
								t5[fullName] = tick()
								v94, v95 = getLegitDamage(v88)

								if pcall(function()
									spilled.v11:FireServer("Attacks", "Slash", true)
									task.wait(0.08)
									spilled.v11:FireServer("Hitboxes", "Register", v88, v94, v95)
								end) then
									n2 += 1
									showKillNotification(n2)
								end
							elseif tick() - t5[fullName] >= 1.5 then
								t5[fullName] = tick()
								v94, v95 = getLegitDamage(v88)

								if pcall(function()
									spilled.v11:FireServer("Attacks", "Slash", true)
									task.wait(0.08)
									spilled.v11:FireServer("Hitboxes", "Register", v88, v94, v95)
								end) then
									n2 += 1
									showKillNotification(n2)
								end
							end
						end

						return
					end
				end
			end)
		end
		spilled.t2.Combat:AddToggle("AutoKillTitans", {
			Title = "Start Titan Elimination",
			Description = "Do not complete mission in under 17 seconds",
			Default = spilled.t1.AutoKillTitans or false,
			Callback = function(p6)
				spilled.v18 = p6
				spilled.t1.AutoKillTitans = p6
				SaveSettings()

				if p6 then
					spilled.lib:Notify({
						Title = "Warning",
						Content = "Use sparingly to avoid detection.",
						Duration = 5
					})
					task.spawn(killFromAbove)
				end
			end
		})
		spilled.t2.Combat:AddDropdown("MoveMode", {
			Title = "Movement Mode",
			Values = {
				"Teleportation",
				"Gliding"
			},
			Default = spilled.t1.MoveMode or 1,
			Callback = function(p7)
				spilled.s1 = p7
				spilled.t1.MoveMode = p7
				SaveSettings()
			end
		})
		spilled.t2.Combat:AddSlider("StartDelaySlider", {
			Title = "Farming Delay",
			Description = "Minimum 20 seconds for Thunder Spears / Minimum 10 seconds for Blades",
			Default = spilled.t1.StartDelay or 5,
			Min = 1,
			Max = 50,
			Rounding = 0,
			Callback = function(p8)
				n3 = p8
				spilled.t1.StartDelay = p8
				SaveSettings()
			end
		})
		spilled.t2.Combat:AddSlider("FlySpeedSlider", {
			Title = "Gliding Speed",
			Default = spilled.t1.FlySpeed or 300,
			Min = 50,
			Max = 500,
			Rounding = 0,
			Callback = function(p9)
				n1 = p9
				spilled.t1.FlySpeed = p9
				SaveSettings()
			end
		})
		spilled.t2.Combat:AddSlider("FlyHeightSlider", {
			Title = "Altitude",
			Default = spilled.t1.FlyHeight or 100,
			Min = 50,
			Max = 300,
			Rounding = 0,
			Callback = function(p10)
				n4 = p10
				spilled.t1.FlyHeight = p10
				SaveSettings()
			end
		})

		local u96 = false
		local u97
		local u98 = false
		local s2 = "Safe"
		local n5 = 1.5

		getCurrentSpearSlot = function()
			local Spears = spilled.PlayerGui.Interface.HUD.Main.Top.Spears.Spears

			if not Spears or not Spears:IsA("TextLabel") then
				return "0", false
			end

			local v102 = tonumber(Spears.Text:match("^(%d+)") or "0")

			return tostring(v102), v102 > 0
		end
		getClosestNapes = function(p11)
			local t6 = {
				"Female_Titan",
				"Attack_Titan",
				"Armored_Titan"
			}
			local t7 = {}
			local v105, v106, v107 = ipairs(workspace.Titans:GetChildren())

			while true do
				local v108 = table.pack(v105(v106, v107))

				if not v108[1] then
					break
				end

				local v109 = v108[2]

				v107 = v108[1]

				if table.find(t6, v109.Name) then
					local Humanoid = v109:FindFirstChild("Humanoid")
					local Hit = v109:FindFirstChild("Hitboxes") and v109.Hitboxes:FindFirstChild("Hit")
					local Nape = Hit and Hit:FindFirstChild("Nape")

					if Humanoid and Humanoid.Health > 0 and Nape and Nape:IsA("BasePart") then
						table.insert(t7, {
							part = Nape,
							dist = (spilled.HumanoidRootPart.Position - Nape.Position).Magnitude
						})
					end
				end
			end

			local F_0_ = F_0
			local l_0_ = l_0
			local n_0_ = n_0

			if not (#t7 > 0) then
				local v116, v117, v118 = ipairs(workspace.Titans:GetChildren())

				while true do
					local v119 = table.pack(v116(v117, v118))

					if not v119[1] then
						break
					end

					local v120 = v119[2]

					v118 = v119[1]

					if not table.find(t6, v120.Name) then
						local Humanoid = v120:FindFirstChild("Humanoid")
						local Hit = v120:FindFirstChild("Hitboxes") and v120.Hitboxes:FindFirstChild("Hit")
						local Nape = Hit and Hit:FindFirstChild("Nape")

						if Humanoid and Humanoid.Health > 0 and Nape and Nape:IsA("BasePart") then
							table.insert(t7, {
								part = Nape,
								dist = (spilled.HumanoidRootPart.Position - Nape.Position).Magnitude
							})
						end
					end
				end

				table.sort(t7, function(p12, p13)
					return p12.dist < p13.dist
				end)

				local t8 = {}
				local v125 = math.min(p11, #t7)

				for i = 1, v125 do
					table.insert(t8, t7[i].part)
				end

				return t8
			end

			table.sort(t7, function(p14, p15)
				return p14.dist < p15.dist
			end)

			local t9 = {}
			local n6 = 1
			local v129 = math.min(p11, #t7)
			local v130

			if n6 <= v129 then
				v130 = n6

				while true do
					table.insert(t9, t7[v130].part)
					F_0_ += n_0_

					if not (n_0_ <= 0) then
						if F_0_ <= l_0_ then
							v130 = F_0_

							continue
						end

						break
					end

					if F_0_ >= l_0_ then
						v130 = F_0_

						continue
					end

					break
				end
			end

			return t9
		end
		spilled.RunService.Heartbeat:Connect(function()
			if u96 then
				if u97 and spilled.Character and spilled.HumanoidRootPart and spilled.HumanoidRootPart.Parent == spilled.Character and spilled.Character.Humanoid.Health > 0 then
					spilled.HumanoidRootPart.Velocity = Vector3.zero
					spilled.HumanoidRootPart.CFrame = CFrame.new(u97)
				end
			end
		end)
		autoTS_KillLoop = function()
			local u131 = true

			while u98 do
				task.wait(n5)

				if spilled.Character and spilled.Character:FindFirstChild("Humanoid") and spilled.Character.Humanoid.Health > 0 then
					pcall(function()
						if workspace:FindFirstChild("Debris") then
							if workspace.Debris:FindFirstChild("Roar") then
								repeat
									task.wait(0.1)
								until not workspace.Debris:FindFirstChild("Roar")
							end
						end

						local v132, v133 = getCurrentSpearSlot()

						if v133 then
							local v134 = getClosestNapes(s2 == "Risk" and math.random(10, 15) or math.random(3, 5))

							if #v134 > 0 then
								u97 = v134[1].Position + Vector3.new(0, n4, 0)

								if (spilled.HumanoidRootPart.Position - u97).Magnitude > 150 then
									spilled.Character:PivotTo(CFrame.new(u97))
								else
									spilled.HumanoidRootPart.CFrame = CFrame.new(u97)
								end

								u96 = true

								if u131 then
									task.wait(n3)
									u131 = false
								end

								spilled.GET:InvokeServer("Spears", "S_Fire", v132)

								local v135, v136, v137 = ipairs(v134)

								while true do
									local v138 = table.pack(v135(v136, v137))

									if not v138[1] then
										break
									end

									local v139 = v138[2]

									v137 = v138[1]

									if v139 and v139.Position then
										spilled.v11:FireServer("Spears", "S_Explode", v139.Position, 0.50130305592038504, 450.20495501920487)
									end
								end

								task.wait(math.random(2, 3))
							else
								u96 = false
								u97 = nil
							end
						else
							u96 = false
							u97 = nil
						end
					end)
				end
			end
		end
		handleAutoTS_Toggle = function(p16)
			u98 = p16
			spilled.t1.AutoThunderSpears = p16
			SaveSettings()

			if p16 then
				task.spawn(autoTS_KillLoop)
			end
		end
		spilled.t2.Combat:AddToggle("AutoThunderSpears", {
			Title = "Start Thunder Spears",
			Default = spilled.t1.AutoThunderSpears or false,
			Callback = handleAutoTS_Toggle
		})
		spilled.t2.Combat:AddDropdown("KillModeDropdown", {
			Title = "Kill Mode",
			Values = {
				"Safe",
				"Risk"
			},
			Multi = false,
			Default = spilled.t1.KillMode or "Safe",
			Callback = function(p17)
				s2 = p17
				spilled.t1.KillMode = p17
				SaveSettings()
			end
		})
		spilled.t2.Combat:AddSlider("TSDelaySlider", {
			Title = "Thunder Spears Delay",
			Default = spilled.t1.TSDelay or 1.5,
			Min = 0.9,
			Max = 4,
			Rounding = 1,
			Callback = function(p18)
				n5 = p18
				spilled.t1.TSDelay = p18
				SaveSettings()

				if p18 < 1 and spilled.v19 then
					spilled.lib:Notify({
						Title = "Start Thunder Spears",
						Content = "Delay less than 1s may increase detection risk.",
						Duration = 3
					})
				end
			end
		})
		findRefill = function()
			local Reloads = workspace:FindFirstChild("Unclimbable") and workspace.Unclimbable:FindFirstChild("Reloads")

			if not Reloads then
				return nil
			end

			local v141, v142, v143 = ipairs(Reloads:GetChildren())
			local v144

			repeat
				local v145 = table.pack(v141(v142, v143))

				if not v145[1] then
					return nil
				end

				v144 = v145[2]
				v143 = v145[1]
			until v144:FindFirstChild("Refill")

			return v144.Refill
		end
		isBladesZero = function()
			local Sets = spilled.PlayerGui:FindFirstChild("Interface", true) and spilled.PlayerGui.Interface.HUD.Main.Top.Blades:FindFirstChild("Sets", true)

			if Sets and Sets:IsA("TextLabel") then
				return tonumber(Sets.Text:match("^(%d+)") or "0") == 0
			end

			return false
		end
		isSpearsZero = function()
			local Spears = spilled.PlayerGui:FindFirstChild("Interface", true) and spilled.PlayerGui.Interface.HUD.Main.Top.Spears:FindFirstChild("Spears", true)

			if Spears and Spears:IsA("TextLabel") then
				return tonumber(Spears.Text:match("^(%d+)") or "0") == 0
			end

			return false
		end
		improvedAutoRefill = function()
			while spilled.v20 do
				task.wait(1)

				if spilled.Character then
					if spilled.Character:FindFirstChild("Humanoid") then
						if spilled.Character.Humanoid.Health > 0 then
							local v148 = findRefill()

							if v148 then
								local v149 = isBladesZero()
								local v150 = isSpearsZero()

								if v149 or v150 then
									if (spilled.HumanoidRootPart.Position - v148.Position).Magnitude > 10 then
										spilled.HumanoidRootPart.CFrame = CFrame.new(v148.Position + Vector3.new(0, 5, 0))
										task.wait(0.5)
									end

									pcall(function()
										spilled.v11:FireServer("Attacks", "Reload", v148)
									end)
									task.wait(1)
								end
							end
						end
					end
				end
			end
		end
		handleAutoRefillToggle = function(p19)
			spilled.v20 = p19
			spilled.t1.AutoRefill = p19
			SaveSettings()

			if p19 then
				task.spawn(improvedAutoRefill)
			end
		end

		local Automation = spilled.t2.Automation

		spilled.v151 = Automation
		spilled.AddToggle = Automation.AddToggle
	end

	spilled.s3 = "AutoRefillToggle"
	spilled.t10 = {
		Title = "Load Refill"
	}
	spilled.AutoRefill = spilled.t1.AutoRefill

	do
		local MainMenu, v153, AddToggle, s4, t11, AutoRoll, Missions, v159, AddDropdown, s5, t12, SelectedMap, Missions2, v165, AddDropdown2, s6, t13, Missions3, v170, AddDropdown3, s7, default, u174, thread, thread2, u177, Automation, v179, AddToggle2, s8, t14, AutoEscape, Utilities, v185, AddToggle3, s9, t15, Notifications, aristo_deletemap, Utilities2, v192, AddToggle4, s10, t16, DeleteMap, u197, Utilities3, v199, AddToggle5, s11, t17, FailSafe, Utilities4, v205, AddToggle6, s12, t18, AntiInjuries, connection, Utilities5, v212, AddToggle7, s13, t19, RemoveDamageText, t20, Visual, v219, AddToggle8, s14, t21, NapeExtend, u224, color3, vector3, Titans, Visual2, v229, AddToggle9, s15, t22, NapeESP, Visual3, v235, AddColorpicker, s16, t23, ESPColor, ESPColorPicker, v241, SetValueRGB, ESPColor2, Skip, Raids

		if spilled.AutoRefill then
			spilled.t10.Default = spilled.AutoRefill
			spilled.t10.Callback = handleAutoRefillToggle
			spilled.AddToggle(spilled.v151, spilled.s3, spilled.t10)
			spilled.v245 = false
			updateNavigation = function(p20)
				if p20 then
					spilled.GuiService.SelectedObject = p20
				end
			end
			pressRetryKey = function(p21)
				updateNavigation(p21)
				spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
				spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
				task.wait(0.01)
				updateNavigation(nil)
			end
			shouldClickRetry = function()
				local Interface = spilled.LocalPlayer:FindFirstChild("PlayerGui") and spilled.LocalPlayer.PlayerGui:FindFirstChild("Interface")
				local Rewards = Interface and Interface:FindFirstChild("Rewards")
				local Main = Rewards and Rewards:FindFirstChild("Main")
				local Info = Main and Main:FindFirstChild("Info")
				local Main2 = Info and Info:FindFirstChild("Main")
				local Buttons = Main2 and Main2:FindFirstChild("Buttons")
				local Retry = Buttons and Buttons:FindFirstChild("Retry")

				if Retry and Rewards and Rewards.Visible and Main and Main.Visible and Retry.Visible and Retry.AbsoluteSize.Magnitude > 10 then
					return Retry
				end

				return nil
			end
			task.spawn(function()
				while true do
					if spilled.v245 then
						local v253 = shouldClickRetry()

						if v253 then
							task.wait(1)

							if shouldClickRetry() then
								pressRetryKey(v253)
								task.wait(3.5)
							end
						end
					end

					task.wait(0.5)
				end
			end)

			local Automation2 = spilled.t2.Automation

			do
				spilled.v254 = Automation2
				spilled.AddToggle2 = Automation2.AddToggle
			end

			spilled.s17 = "AutoRetryToggle"
			spilled.t24 = {
				Title = "Start Retry"
			}

			do
				local AutoRetry = spilled.t1.AutoRetry

				if AutoRetry then
					spilled.t24.Default = AutoRetry
					spilled.t24.Callback = function(p22)
						spilled.v245 = p22
						spilled.t1.AutoRetry = p22
						SaveSettings()
					end
					spilled.AddToggle2(spilled.v254, spilled.s17, spilled.t24)

					local u256 = false
					local thread3
					local thread4

					do
						local u259

						do
							do
								spilled.t2.Automation:AddToggle("AutoEscape", {
									Title = "Auto Escape",
									Default = spilled.t1.AutoEscape or false,
									Callback = function(p23)
										u256 = p23
										spilled.t1.AutoEscape = p23
										SaveSettings()

										if u256 then
											thread3 = task.spawn(function()
												while u256 do
													local Interface = spilled.PlayerGui:FindFirstChild("Interface")
													local Buttons = Interface and Interface:FindFirstChild("Buttons")

													if Buttons then
														local children = Buttons:GetChildren()

														if #children > 0 then
															local v263 = children[1]

															if v263 ~= u259 then
																u259 = v263
																spilled.v11:FireServer("Attacks", "Slash_Escape")
															end
														else
															u259 = nil
														end
													else
														u259 = nil
													end

													task.wait(0.1)
												end
											end)
											thread4 = task.spawn(function()
												while u256 do
													local Interface = spilled.PlayerGui:FindFirstChild("Interface")
													local Buttons = Interface and Interface:FindFirstChild("Buttons")

													if Buttons then
														local v266, v267, v268 = pairs(Buttons:GetChildren())

														while true do
															local v269 = table.pack(v266(v267, v268))

															if not v269[1] then
																break
															end

															local v270 = v269[2]

															v268 = v269[1]
															v270:Destroy()
														end
													end

													task.wait(0.1)
												end
											end)
										else
											u256 = false
											u259 = nil
										end
									end
								})
							end
						end

						spilled.t2.Utilities:AddToggle("ToggleNotifications", {
							Title = "Notifications",
							Default = spilled.t1.Notifications or false,
							Callback = function(p24)
								spilled.v19 = p24
								spilled.t1.Notifications = p24
								SaveSettings()
							end
						})

						local aristo_deletemap2 = spilled.ReplicatedStorage:FindFirstChild("aristo_deletemap") or Instance.new("Folder")

						do
							do
								aristo_deletemap2.Name = "aristo_deletemap"
								aristo_deletemap2.Parent = spilled.ReplicatedStorage
								spilled.t2.Utilities:AddToggle("DeleteMap", {
									Title = "Delete Map",
									Default = spilled.t1.DeleteMap or false,
									Callback = function(p25)
										spilled.t1.DeleteMap = p25
										SaveSettings()

										if p25 then
											local Climbable = workspace:FindFirstChild("Climbable")

											if Climbable then
												local Folder = Instance.new("Folder")

												Folder.Name = "Climbable"
												Folder.Parent = workspace
												Climbable.Parent = aristo_deletemap2
											end

											local Unclimbable = workspace:FindFirstChild("Unclimbable")

											if Unclimbable then
												local v275, v276, v277 = ipairs(Unclimbable:GetChildren())

												while true do
													local v278 = table.pack(v275(v276, v277))

													if not v278[1] then
														break
													end

													local v279 = v278[2]

													v277 = v278[1]

													local Name = v279.Name

													if Name ~= "Reloads" and Name ~= "Objective" and Name ~= "Cutscene" and not v279:IsA("Terrain") and (not v279:IsA("BasePart") or not (v279.Size.Magnitude > 100)) then
														pcall(function()
															v279.Parent = aristo_deletemap2
														end)
													end
												end

												local Objective = Unclimbable:FindFirstChild("Objective")

												if Objective then
													local Guard = Objective:FindFirstChild("Guard")

													if Guard then
														local Collider = Guard:FindFirstChild("Collider")

														if Collider and Collider:IsA("BasePart") then
															Collider.CanTouch = false
															Collider.CanCollide = false
															Collider.Transparency = 1
														end
													end
												end
											end
										else
											local v284, v285, v286 = ipairs(aristo_deletemap2:GetChildren())

											while true do
												local v287 = table.pack(v284(v285, v286))

												if not v287[1] then
													break
												end

												local v288 = v287[2]

												v286 = v287[1]

												if v288.Name == "Climbable" then
													v288.Parent = workspace
												elseif v288:IsA("Instance") then
													v288.Parent = workspace:FindFirstChild("Unclimbable") or workspace
												end
											end
										end
									end
								})
							end
						end

						local u289 = false

						spilled.t2.Utilities:AddToggle("FailSafe", {
							Title = "Fail Safe",
							Default = spilled.t1.FailSafe or false,
							Callback = function(p26)
								u289 = p26
								spilled.t1.FailSafe = p26
								SaveSettings()

								if p26 then
									task.delay(180, function()
										if u289 then
											pcall(function()
												spilled.GET:InvokeServer("Functions", "Retry", "Add")
											end)
										end
									end)
								end
							end
						})
					end

					spilled.t2.Utilities:AddToggle("AntiInjuries", {
						Title = "Anti Injuries",
						Default = spilled.t1.AntiInjuries or false,
						Callback = function(p27)
							spilled.t1.AntiInjuries = p27
							SaveSettings()

							if p27 then
								local Injuries = (spilled.LocalPlayer.Character or spilled.LocalPlayer.CharacterAdded:Wait()):WaitForChild("Injuries", 10)

								if not Injuries then
									return
								end

								local v291, v292, v293 = pairs(Injuries:GetChildren())

								while true do
									local v294 = table.pack(v291(v292, v293))

									if not v294[1] then
										break
									end

									local v295 = v294[2]

									v293 = v294[1]
									v295:Destroy()
								end

								getgenv().AntiInjuryConnection = Injuries.ChildAdded:Connect(function(child)
									task.wait()
									child:Destroy()
								end)
							elseif getgenv().AntiInjuryConnection then
								getgenv().AntiInjuryConnection:Disconnect()
								getgenv().AntiInjuryConnection = nil
							end
						end
					})

					local connection2

					spilled.t2.Utilities:AddToggle("RemoveDamageText", {
						Title = "Remove Damage Text",
						Default = spilled.t1.RemoveDamageText or false,
						Callback = function(p28)
							spilled.t1.RemoveDamageText = p28
							SaveSettings()

							if p28 then
								local v297, v298, v299 = pairs(spilled.Interface:GetDescendants())

								while true do
									local v300 = table.pack(v297(v298, v299))

									if not v300[1] then
										break
									end

									local v301 = v300[2]

									v299 = v300[1]

									if v301:IsA("TextLabel") and v301.Name == "Number" then
										v301.Visible = false
									end
								end

								connection2 = spilled.Interface.DescendantAdded:Connect(function(descendant)
									if descendant:IsA("TextLabel") and descendant.Name == "Number" then
										descendant.Visible = false
									end
								end)
							elseif connection2 then
								connection2:Disconnect()
								connection2 = nil
							end
						end
					})
					spilled.t2.Utilities:AddButton({
						Title = "Return to Lobby",
						Callback = function()
							spilled.TeleportService:Teleport(14916516914, spilled.LocalPlayer)
						end
					})
					spilled.t2.Utilities:AddButton({
						Title = "Return to Main Menu",
						Callback = function()
							spilled.TeleportService:Teleport(13379208636, spilled.LocalPlayer)
						end
					})
					spilled.t2.Utilities:AddButton({
						Title = "Force Retry",
						Callback = function()
							pcall(function()
								spilled.GET:InvokeServer("Functions", "Retry", "Add")
							end)
						end
					})
					spilled.vector3 = Vector3.new(50, 50, 50)

					local t25 = {}

					do
						spilled.connection = nil
						resizeNapes = function()
							local v303, v304, v305 = pairs(workspace:GetDescendants())

							while true do
								local v306 = table.pack(v303(v304, v305))

								if not v306[1] then
									break
								end

								local v307 = v306[2]

								v305 = v306[1]

								if v307:IsA("BasePart") and v307.Name == "Nape" then
									if not t25[v307] then
										t25[v307] = v307.Size
									end

									v307.Size = spilled.vector3
									v307.CFrame = v307.CFrame
								end
							end
						end
						spilled.t2.Visual:AddToggle("NapeExtend", {
							Title = "Nape Extender",
							Default = spilled.t1.NapeExtend or false,
							Callback = function(p29)
								spilled.t1.NapeExtend = p29
								SaveSettings()

								if p29 then
									spilled.lib:Notify({
										Title = "Warning",
										Content = "Nape Extender is highly detectable. Use with caution.",
										Duration = 5
									})
									resizeNapes()
									spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
										if descendant:IsA("BasePart") and descendant.Name == "Nape" then
											task.wait(0.1)

											if not t25[descendant] then
												t25[descendant] = descendant.Size
											end

											descendant.Size = spilled.vector3
											descendant.CFrame = descendant.CFrame
										end
									end)
								else
									if spilled.connection then
										spilled.connection:Disconnect()
										spilled.connection = nil
									end

									local v308, v309, v310 = pairs(t25)

									while true do
										local v311 = table.pack(v308(v309, v310))

										if not v311[1] then
											break
										end

										local v312 = v311[1]
										local v313 = v311[2]

										v310 = v311[1]

										if v312 and v312.Parent then
											v312.Size = v313
										end
									end

									t25 = {}
								end
							end
						})
					end

					local u314 = false
					local color32 = Color3.fromRGB(100, 100, 100)
					local vector32 = Vector3.new(10, 10, 10)

					do
						createNapeESP = function(p30)
							if not p30:FindFirstChild("NapeESP") then
								local BoxHandleAdornment = Instance.new("BoxHandleAdornment")

								BoxHandleAdornment.Name = "NapeESP"
								BoxHandleAdornment.Adornee = p30
								BoxHandleAdornment.AlwaysOnTop = true
								BoxHandleAdornment.ZIndex = 5
								BoxHandleAdornment.Size = vector32
								BoxHandleAdornment.Transparency = 0.5
								BoxHandleAdornment.Color3 = color32
								BoxHandleAdornment.Parent = p30
							end
						end
					end

					applyNapeESP = function()
						local Titans2 = workspace:FindFirstChild("Titans")

						if not Titans2 then
							return
						end

						local v319, v320, v321 = ipairs(Titans2:GetChildren())

						while true do
							local v322 = table.pack(v319(v320, v321))

							if not v322[1] then
								break
							end

							v321 = v322[1]

							local Hitboxes = (v322[2]):FindFirstChild("Hitboxes")

							if Hitboxes then
								local Hit = Hitboxes:FindFirstChild("Hit")

								if Hit then
									local Nape = Hit:FindFirstChild("Nape")

									if Nape and Nape:IsA("BasePart") then
										createNapeESP(Nape)
									end
								end
							end
						end
					end
					removeAllNapeESP = function()
						local Titans2 = workspace:FindFirstChild("Titans")

						if not Titans2 then
							return
						end

						local v327, v328, v329 = ipairs(Titans2:GetChildren())

						while true do
							local v330 = table.pack(v327(v328, v329))

							if not v330[1] then
								break
							end

							v329 = v330[1]

							local Hitboxes = (v330[2]):FindFirstChild("Hitboxes")

							if Hitboxes then
								local Hit = Hitboxes:FindFirstChild("Hit")

								if Hit then
									local Nape = Hit:FindFirstChild("Nape")

									if Nape and Nape:FindFirstChild("NapeESP") then
										Nape.NapeESP:Destroy()
									end
								end
							end
						end
					end
					updateNapeESPColor = function()
						local Titans2 = workspace:FindFirstChild("Titans")

						if not Titans2 then
							return
						end

						local v335, v336, v337 = ipairs(Titans2:GetChildren())

						while true do
							local v338 = table.pack(v335(v336, v337))

							if not v338[1] then
								break
							end

							v337 = v338[1]

							local Hitboxes = (v338[2]):FindFirstChild("Hitboxes")

							if Hitboxes then
								local Hit = Hitboxes:FindFirstChild("Hit")

								if Hit then
									local Nape = Hit:FindFirstChild("Nape")

									if Nape then
										local NapeESP2 = Nape:FindFirstChild("NapeESP")

										if NapeESP2 then
											NapeESP2.Color3 = color32
										end
									end
								end
							end
						end
					end

					do
						local Titans2 = workspace:FindFirstChild("Titans")

						if Titans2 then
							Titans2.ChildAdded:Connect(function(child)
								if not u314 then
									return
								end

								task.wait(0.5)

								local Hitboxes = child:FindFirstChild("Hitboxes")

								if Hitboxes then
									local Hit = Hitboxes:FindFirstChild("Hit")

									if Hit then
										local Nape = Hit:FindFirstChild("Nape")

										if Nape then
											createNapeESP(Nape)
										end
									end
								end
							end)
							spilled.t2.Visual:AddToggle("NapeESP", {
								Title = "Nape ESP",
								Default = spilled.t1.NapeESP or false,
								Callback = function(p31)
									u314 = p31
									spilled.t1.NapeESP = p31
									SaveSettings()

									if p31 then
										applyNapeESP()
									else
										removeAllNapeESP()
									end
								end
							})

							local ESPColorPicker2 = spilled.t2.Visual:AddColorpicker("ESPColorPicker", {
								Title = "ESP Color",
								Default = spilled.t1.ESPColor or color32
							})

							ESPColorPicker2:OnChanged(function(p32)
								color32 = p32
								spilled.t1.ESPColor = p32
								SaveSettings()
								updateNapeESPColor()
							end)
							ESPColorPicker2:SetValueRGB(spilled.t1.ESPColor or Color3.fromRGB(100, 100, 100))

							local Skip2 = spilled.Interface and spilled.Interface:FindFirstChild("Skip")

							spilled.v348 = false
							shouldClickSkip = function()
								return Skip2 and Skip2.Visible and Skip2.AbsoluteSize.Magnitude > 10
							end
							pressSkipKey = function()
								updateNavigation(Skip2)
								spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
								spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
								task.wait(0.01)
								updateNavigation(nil)
							end
							task.spawn(function()
								while true do
									if spilled.v348 then
										if shouldClickSkip() then
											pressSkipKey()
											task.wait(1)
										end
									end

									task.wait(0.5)
								end
							end)

							local Raids2 = spilled.t2.Raids

							do
								spilled.v349 = Raids2
								spilled.AddToggle3 = Raids2.AddToggle
							end

							spilled.s18 = "AutoSkipCutscene"
							spilled.t26 = {
								Title = "Auto Skip Cutscene"
							}
							spilled.AutoSkipCutscene = spilled.t1.AutoSkipCutscene

							do
								local Raids3, v351, AddToggle10, s19, t27, AutoPremiumChest, Raids4, v357, AddToggle11, s20, t28, AutoFreeChest, MainMenu2, v363, AddToggle12, s21, t29, AutoRoll2, Missions4, v369, AddDropdown4, s22, t30, SelectedMap2, Missions5, v375, AddDropdown5, s23, t31, SelectedDifficulty, Missions6, v381, AddDropdown6, s24, t32, SelectedObjective, Missions7, v387, AddDropdown7, s25, t33, SelectedModifiers, Missions8, v393, AddToggle13, s26, t34, AutoCompleteMission, Automation3, v399, AddToggle14, s27, t35, AutoReload, v404, v405, v406, Combat, v408, AddToggle15, s28, t36, TitanRipper, tostring_, v414, Webhook, v416, AddToggle16, s29, t37, SendWebhook

								if spilled.AutoSkipCutscene then
									spilled.t26.Default = spilled.AutoSkipCutscene
									spilled.t26.Callback = function(p33)
										spilled.v348 = p33
										spilled.t1.AutoSkipCutscene = p33
										SaveSettings()
									end
									spilled.AddToggle3(spilled.v349, spilled.s18, spilled.t26)
									spilled.v420 = false
									spilled.v421 = false
									canClick = function(p34)
										return p34 and p34.Visible and p34.AbsoluteSize.Magnitude > 10
									end
									isActuallyVisible = function(p35)
										if not p35 then
											return false
										end

										local Parent = p35

										while true do
											if not Parent then
												return p35.AbsoluteSize.Magnitude > 10
											end

											if Parent == spilled.PlayerGui then
												return p35.AbsoluteSize.Magnitude > 10
											end

											local ok, result = pcall(function()
												return Parent.Visible
											end)

											if not ok or result then
												Parent = Parent.Parent

												continue
											end

											break
										end

										return false
									end
									clickButton = function(p36)
										if not p36 then
											return false
										end

										local AbsolutePosition = p36.AbsolutePosition
										local AbsoluteSize = p36.AbsoluteSize
										local guiInset = spilled.GuiService:GetGuiInset()
										local v427 = AbsolutePosition.X + AbsoluteSize.X / 2
										local v428 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

										spilled.VirtualInputManager:SendMouseMoveEvent(v427, v428, game)
										task.wait(0.05)
										spilled.VirtualInputManager:SendMouseButtonEvent(v427, v428, 0, true, game, 0)
										task.wait(0.05)
										spilled.VirtualInputManager:SendMouseButtonEvent(v427, v428, 0, false, game, 0)

										return true
									end
									task.spawn(function()
										local Chests = spilled.Interface:WaitForChild("Chests")
										local Free = Chests:WaitForChild("Free")
										local Finish = Chests:WaitForChild("Finish")

										while true do
											if spilled.v420 then
												if isActuallyVisible(Finish) then
													if canClick(Free) then
														clickButton(Free)
														task.wait(7 + math.random(0.5, 1))
													end

													if canClick(Finish) then
														clickButton(Finish)
														task.wait(2)
													end

													while isActuallyVisible(Finish) do
														task.wait(1)
													end

													continue
												end
											end

											task.wait(1)
										end
									end)
									task.spawn(function()
										local Chests = spilled.Interface:WaitForChild("Chests")
										local Premium = Chests:WaitForChild("Premium")
										local Finish = Chests:WaitForChild("Finish")

										while true do
											if spilled.v421 and isActuallyVisible(Finish) then
												if canClick(Premium) then
													clickButton(Premium)
													task.wait(7 + math.random(0.5, 1))
												end

												if canClick(Finish) then
													clickButton(Finish)
													task.wait(2)
												end

												while isActuallyVisible(Finish) do
													task.wait(1)
												end
											else
												task.wait(1)
											end
										end
									end)
									Raids3 = spilled.t2.Raids
									v351 = Raids3
									AddToggle10 = Raids3.AddToggle
									s19 = "AutoPremiumChest"
									t27 = {
										Title = "Start Premium Chest"
									}
									AutoPremiumChest = spilled.t1.AutoPremiumChest or false
									t27.Default = AutoPremiumChest
									t27.Callback = function(p37)
										spilled.v421 = p37
										spilled.t1.AutoPremiumChest = p37
										SaveSettings()
									end
									AddToggle10(v351, s19, t27)
									Raids4 = spilled.t2.Raids
									v357 = Raids4
									AddToggle11 = Raids4.AddToggle
									s20 = "AutoFreeChest"
									t28 = {
										Title = "Start Free Chest"
									}
									AutoFreeChest = spilled.t1.AutoFreeChest or false
									t28.Default = AutoFreeChest
									t28.Callback = function(p38)
										spilled.v420 = p38
										spilled.t1.AutoFreeChest = p38
										SaveSettings()
									end
									AddToggle11(v357, s20, t28)
									spilled.v434 = false
									findButton = function(p39, p40)
										if p39 then
											searchRecursive = function(p41)
												if p41.Name == p40 and p41:IsA("GuiButton") then
													return p41
												end

												local v435, v436, v437 = pairs(p41:GetChildren())
												local v438

												repeat
													local v439 = table.pack(v435(v436, v437))

													if not v439[1] then
														return nil
													end

													v437 = v439[1]
													v438 = searchRecursive(v439[2])
												until v438

												return v438
											end

											return searchRecursive(p39)
										end

										return nil
									end
									findButtonByText = function(p42, p43)
										if p42 then
											searchRecursive = function(p44)
												if p44:IsA("GuiButton") or p44:IsA("TextButton") then
													local Text = p44:FindFirstChild("Text") or p44.Text

													if Text and string.find(string.lower(tostring(Text)), string.lower(p43)) then
														return p44
													end
												end

												local v441, v442, v443 = pairs(p44:GetChildren())
												local v444

												repeat
													local v445 = table.pack(v441(v442, v443))

													if not v445[1] then
														return nil
													end

													v443 = v445[1]
													v444 = searchRecursive(v445[2])
												until v444

												return v444
											end

											return searchRecursive(p42)
										end

										return nil
									end
									task.spawn(function()
										local Interface = spilled.PlayerGui:WaitForChild("Interface", 10)

										if not Interface then
											return
										end

										local v447
										local v448, v449, v450 = pairs({
											"Customisation.Family.Buttons_2.Roll",
											"Roll",
											"RollButton"
										})
										local exitTo
										local v452

										repeat
											local v453 = table.pack(v448(v449, v450))

											if not v453[1] then
												exitTo = 1

												break
											end

											v450 = v453[1]

											local v454 = string.split(v453[2], ".")

											v452 = Interface

											local v455, v456, v457 = pairs(v454)

											while true do
												local v458 = table.pack(v455(v456, v457))

												if not v458[1] then
													break
												end

												local v459 = v458[2]

												v457 = v458[1]
												v452 = v452 and v452:FindFirstChild(v459)
											end
										until v452

										if exitTo == 1 then
											local v460 = findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

											if v460 then
												while true do
													if spilled.v434 then
														if not canClick(v460) or not isActuallyVisible(v460) then
															task.wait(1)

															continue
														end

														clickButton(v460)
														task.wait(0.2 + math.random(0.1, 0.3))
													else
														task.wait(1)
													end
												end
											end
										else
											local exitTo2

											repeat
												if v452:IsA("GuiButton") then
													v447 = v452

													break
												end

												exitTo2 = nil

												while true do
													local v462 = table.pack(v448(v449, v450))

													if not v462[1] then
														break
													end

													v450 = v462[1]

													local v463 = string.split(v462[2], ".")

													v452 = Interface

													local v464, v465, v466 = pairs(v463)

													while true do
														local v467 = table.pack(v464(v465, v466))

														if not v467[1] then
															break
														end

														local v468 = v467[2]

														v466 = v467[1]
														v452 = v452 and v452:FindFirstChild(v468)
													end

													if v452 then
														exitTo2 = 1

														break
													end
												end
											until exitTo2 ~= 1

											v447 = v447 or findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

											if v447 then
												while true do
													if spilled.v434 then
														if not canClick(v447) or not isActuallyVisible(v447) then
															task.wait(1)

															continue
														end

														clickButton(v447)
														task.wait(0.2 + math.random(0.1, 0.3))
													else
														task.wait(1)
													end
												end
											end
										end
									end)

									if game.PlaceId == 13379208636 then
										MainMenu2 = spilled.t2.MainMenu
										v363 = MainMenu2
										AddToggle12 = MainMenu2.AddToggle
										s21 = "AutoRollToggle"
										t29 = {
											Title = "Auto Roll"
										}
										AutoRoll2 = spilled.t1.AutoRoll or false
										t29.Default = AutoRoll2
										t29.Callback = function(p45)
											spilled.v434 = p45
											spilled.t1.AutoRoll = p45
											SaveSettings()
										end
										AddToggle12(v363, s21, t29)
									end

									getgenv().selectedMap = "Shiganshina"
									getgenv().selectedDifficulty = "Hard"
									getgenv().selectedObjective = "Skirmish"
									spilled.t38 = {}
									Missions4 = spilled.t2.Missions
									v369 = Missions4
									AddDropdown4 = Missions4.AddDropdown
									s22 = "MapDropdown"
									t30 = {
										Title = "Select Map",
										Values = {
											"Shiganshina",
											"Trost",
											"Outskirts",
											"Giant Forest",
											"Utgard",
											"Loading Docks",
											"Stohess"
										},
										Multi = false
									}
									SelectedMap2 = spilled.t1.SelectedMap or "Shiganshina"
									t30.Default = SelectedMap2
									t30.Callback = function(p46)
										getgenv().selectedMap = p46
										spilled.t1.SelectedMap = p46
										SaveSettings()
									end
									AddDropdown4(v369, s22, t30)
									Missions5 = spilled.t2.Missions
									v375 = Missions5
									AddDropdown5 = Missions5.AddDropdown
									s23 = "DifficultyDropdown"
									t31 = {
										Title = "Select Difficulty",
										Values = {
											"Easy",
											"Normal",
											"Hard",
											"Severe",
											"Aberrant"
										},
										Multi = false
									}
									SelectedDifficulty = spilled.t1.SelectedDifficulty or "Hard"
									t31.Default = SelectedDifficulty
									t31.Callback = function(p47)
										getgenv().selectedDifficulty = p47
										spilled.t1.SelectedDifficulty = p47
										SaveSettings()
									end
									AddDropdown5(v375, s23, t31)
									Missions6 = spilled.t2.Missions
									v381 = Missions6
									AddDropdown6 = Missions6.AddDropdown
									s24 = "ObjectiveDropdown"
									t32 = {
										Title = "Select Objective",
										Values = {
											"Skirmish",
											"Breach",
											"Protect",
											"Escort",
											"Defend",
											"Stall",
											"Guard",
											"Random"
										},
										Multi = false
									}
									SelectedObjective = spilled.t1.SelectedObjective or "Skirmish"
									t32.Default = SelectedObjective
									t32.Callback = function(p48)
										getgenv().selectedObjective = p48
										spilled.t1.SelectedObjective = p48
										SaveSettings()
									end
									AddDropdown6(v381, s24, t32)
									spilled.t39 = {
										"No Perks",
										"No Skills",
										"No Talents",
										"Nightmare",
										"Oddball",
										"Injury Prone",
										"Chronic Injuries",
										"Fog",
										"Glass Cannon",
										"Time Trial",
										"Boring",
										"Simple"
									}
									Missions7 = spilled.t2.Missions
									v387 = Missions7
									AddDropdown7 = Missions7.AddDropdown
									s25 = "ModifierDropdown"
									t33 = {
										Title = "Modifiers",
										Description = "Select mission modifiers",
										Values = spilled.t39,
										Multi = true
									}
									SelectedModifiers = spilled.t1.SelectedModifiers or {}
									t33.Default = SelectedModifiers
									t33.Callback = function(p49)
										local v469, v470, v471 = ipairs(spilled.t39)

										while true do
											local v472 = table.pack(v469(v470, v471))

											if not v472[1] then
												break
											end

											local v473 = v472[2]

											v471 = v472[1]

											if v473 ~= "None" then
												spilled.t38[v473] = false
											end
										end

										if table.find(p49, "None") then
											spilled.t38 = {}
											spilled.t1.SelectedModifiers = {}
											SaveSettings()

											if spilled.v19 then
												spilled.lib:Notify({
													Title = "Modifiers Updated",
													Content = "Selected: None",
													Duration = 3
												})
											end

											return
										end

										local v474, v475, v476 = ipairs(p49)

										while true do
											local v477 = table.pack(v474(v475, v476))

											if not v477[1] then
												break
											end

											local v478 = v477[2]

											v476 = v477[1]
											spilled.t38[v478] = true
										end

										spilled.t1.SelectedModifiers = p49
										SaveSettings()

										if spilled.v19 then
											spilled.lib:Notify({
												Title = "Modifiers Updated",
												Content = "Selected: " .. table.concat(p49, ", "),
												Duration = 3
											})
										end
									end
									AddDropdown7(v387, s25, t33)
									spilled.t2.Missions:AddButton({
										Title = "Start Mission (Lobby)",
										Callback = function()
											if not spilled.ReplicatedStorage:FindFirstChild("Missions") then
												return
											end

											spilled.GET:InvokeServer("Missions", "Open")
											task.wait(1.5)

											local t40 = {}
											local v480, v481, v482 = ipairs(spilled.t39)
											local v483 = v480
											local v484 = v481
											local v485 = v482

											while true do
												local v486 = table.pack(v483(v484, v485))

												if not v486[1] then
													break
												end

												local v487 = v486[2]

												v485 = v486[1]

												if spilled.t38[v487] then
													table.insert(t40, v487)
												end
											end

											spilled.v11:FireServer("S_Missions", "Create", {
												Name = getgenv().selectedMap,
												Difficulty = getgenv().selectedDifficulty,
												Type = "Missions",
												Objective = getgenv().selectedObjective
											})

											local v488 = false
											local n7 = 0
											local v490

											while n7 < 10 do
												local v491, v492, v493 = pairs(spilled.ReplicatedStorage.Missions:GetChildren())

												while true do
													local v494 = table.pack(v491(v492, v493))

													if not v494[1] then
														break
													end

													local v495 = v494[2]

													v493 = v494[1]

													local Leader = v495:FindFirstChild("Leader")

													if Leader and Leader.Value == spilled.LocalPlayer.Name then
														v490 = v495
														v488 = true

														break
													end
												end

												if v488 then
													break
												end

												task.wait(1)
												n7 += 1
											end

											if v488 and v490 then
												local v497, v498, v499 = ipairs(t40)
												local v500 = table.pack(v497(v498, v499))

												if not v500[1] then
													task.wait(1)
													spilled.v11:FireServer("S_Missions", "Start")

													return
												end

												local v501 = v500[1]

												spilled.GET:InvokeServer("S_Missions", "Modify", v500[2])

												local task_ = task

												while true do
													task_.wait(0.1)

													local v503 = table.pack(v497(v498, v501))

													if not v503[1] then
														break
													end

													v501 = v503[1]
													spilled.GET:InvokeServer("S_Missions", "Modify", v503[2])
													task_ = task
												end

												task.wait(1)
												spilled.v11:FireServer("S_Missions", "Start")
											end
										end
									})
									spilled.v504 = false
									spilled.v505 = false
									countAliveTitans = function()
										local Titans3 = workspace:FindFirstChild("Titans")

										if not Titans3 then
											return 0
										end

										local n8 = 0
										local v506, v507, v508 = ipairs(Titans3:GetChildren())

										while true do
											local v509 = table.pack(v506(v507, v508))

											if not v509[1] then
												break
											end

											v508 = v509[1]

											local Humanoid = (v509[2]):FindFirstChild("Humanoid")

											if Humanoid and Humanoid.Health > 0 then
												n8 += 1
											end
										end

										return n8
									end
									enableAutoFeatures = function()
										if not spilled.v18 then
											spilled.v18 = true
											spilled.s1 = "Gliding"
											task.spawn(killFromAbove)
										end

										spilled.v20 = true

										if spilled.Gradient then
											spilled.v505 = true
											task.spawn(improvedAutoReload)
										end
									end
									disableAutoFeatures = function()
										spilled.v18 = false
										spilled.v20 = false
										spilled.v505 = false
									end
									autoCompleteMissionLoop = function()
										while spilled.v504 do
											if countAliveTitans() == 0 then
												if spilled.v19 then
													spilled.lib:Notify({
														Title = "Mission Automation",
														Content = "All titans eliminated!",
														Duration = 3
													})
												end

												disableAutoFeatures()

												break
											end

											enableAutoFeatures()
											task.wait(math.random(120, 180) / 100)
										end
									end
									Missions8 = spilled.t2.Missions
									v393 = Missions8
									AddToggle13 = Missions8.AddToggle
									s26 = "AutoCompleteMission"
									t34 = {
										Title = "Start Complete Mission"
									}
									AutoCompleteMission = spilled.t1.AutoCompleteMission or false
									t34.Default = AutoCompleteMission
									t34.Callback = function(p50)
										spilled.v504 = p50
										spilled.t1.AutoCompleteMission = p50
										SaveSettings()

										if p50 then
											spilled.lib:Notify({
												Title = "Warning",
												Content = "Mission automation may attract attention. Use wisely.",
												Duration = 5
											})
											task.spawn(autoCompleteMissionLoop)
										else
											disableAutoFeatures()
										end
									end
									AddToggle13(v393, s26, t34)
									improvedAutoReload = function()
										while spilled.v505 do
											task.wait(0.5)

											if spilled.Gradient then
												if spilled.Gradient.Offset.X <= -0.15 then
													pcall(function()
														spilled.GET:InvokeServer("Blades", "Reload")
													end)
													task.wait(1)
												end
											end
										end
									end
									handleAutoReloadToggle = function(p51)
										if not spilled.Gradient then
											return
										end

										spilled.v505 = p51
										spilled.t1.AutoReload = p51
										SaveSettings()

										if p51 then
											task.spawn(improvedAutoReload)
										end
									end
									Automation3 = spilled.t2.Automation
									v399 = Automation3
									AddToggle14 = Automation3.AddToggle
									s27 = "AutoReload"
									t35 = {
										Title = "Reload Blades"
									}
									AutoReload = spilled.t1.AutoReload or false
									t35.Default = AutoReload
									t35.Callback = handleAutoReloadToggle
									AddToggle14(v399, s27, t35)
									spilled.ok3, spilled.result3 = pcall(function()
										return spilled.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Storage", 5):WaitForChild("Skill", 5)
									end)

									if spilled.ok3 and spilled.result3 then
										spilled.r95_7 = require(spilled.result3)
									else
										spilled.r95_7 = {}
									end

									spilled.v510 = false
									spilled.t41 = {
										["14"] = {
											lastUsed = 0,
											initialDelay = 0
										},
										["23"] = {
											lastUsed = 0,
											initialDelay = 0.4
										}
									}
									v404, v405, v406 = pairs(spilled.t41)
									spilled.v511 = v404
									spilled.v512 = v405
									spilled.v513 = v406

									while true do
										local v514 = table.pack(spilled.v511(spilled.v512, spilled.v513))

										if not v514[1] then
											break
										end

										spilled.v515 = v514[1]
										spilled.v516 = v514[2]
										spilled.v513 = v514[1]
										task.spawn(function()
											task.wait(spilled.v516.initialDelay)

											while true do
												task.wait(0.1)

												if spilled.v510 then
													local now = tick()
													local v517 = typeof(spilled.r95_7) == "table"

													if v517 then
														v517 = spilled.r95_7[spilled.v515]

														if v517 and v517.Cooldown then
															if not (v517.Cooldown <= now - spilled.v516.lastUsed) then
																continue
															end

															if pcall(function()
																spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v515, false)
															end) then
																spilled.v516.lastUsed = tick()
															end
														end

														continue
													end

													if v517 and v517.Cooldown then
														if not (v517.Cooldown <= now - spilled.v516.lastUsed) then
															continue
														end

														if pcall(function()
															spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v515, false)
														end) then
															spilled.v516.lastUsed = tick()
														end
													end
												end
											end
										end)
									end

									Combat = spilled.t2.Combat
									v408 = Combat
									AddToggle15 = Combat.AddToggle
									s28 = "TitanRipper"
									t36 = {
										Title = "Titan Ripper"
									}
									TitanRipper = spilled.t1.TitanRipper or false
									t36.Default = TitanRipper
									t36.Callback = function(p52)
										spilled.v510 = p52
										spilled.t1.TitanRipper = p52
										SaveSettings()

										if p52 then
											local v518, v519, v520 = pairs(spilled.t41)

											while true do
												local v521 = table.pack(v518(v519, v520))

												if not v521[1] then
													break
												end

												local v522 = v521[2]

												v520 = v521[1]
												v522.lastUsed = 0
												v522.initialDelayDone = false
											end

											resizeNapes()
											spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
												if descendant:IsA("BasePart") and descendant.Name == "Nape" then
													task.wait(0.1)
													descendant.Size = spilled.vector3
													descendant.CFrame = descendant.CFrame
												end
											end)
										elseif spilled.connection then
											spilled.connection:Disconnect()
											spilled.connection = nil
										end
									end
									AddToggle15(v408, s28, t36)
									tostring_ = tostring
									v414 = identifyexecutor() or ""
									spilled.v523 = tostring_(v414)
									spilled.v524 = ({
										Zenith = true,
										Volt = true,
										Wave = true,
										Potassium = true,
										Seliware = true,
										SirHurt = true,
										Hydrogen = "macOS",
										MacSploit = "macOS"
									})[spilled.v523]

									if spilled.v524 == "macOS" then
										spilled.lib:Notify({
											Title = "Premium Vxeze Hub",
											Content = "Paid Executor (macOS)",
											SubContent = "Executor: " .. spilled.v523,
											Duration = 5
										})
									elseif spilled.v524 then
										spilled.lib:Notify({
											Title = "Premium Vxeze Hub",
											Content = "Paid Executor (Windows)",
											SubContent = "Executor: " .. spilled.v523,
											Duration = 5
										})
									else
										spilled.lib:Notify({
											Title = "Premium Vxeze Hub",
											Content = "Free Executor (Windows/Mobile)",
											SubContent = "Executor: " .. spilled.v523,
											Duration = 5
										})
									end

									spilled.CustomScreenGui = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

									if spilled.CustomScreenGui then
										spilled.CustomScreenGui:Destroy()
									end

									spilled.ScreenGui = Instance.new("ScreenGui")
									spilled.ScreenGui.Name = "CustomScreenGui"
									spilled.ScreenGui.Parent = spilled.PlayerGui
									spilled.Frame = Instance.new("Frame")
									spilled.Frame.Name = "BorderFrame"
									spilled.Frame.Parent = spilled.ScreenGui
									spilled.Frame.Size = UDim2.new(0, 52, 0, 52)
									spilled.Frame.Position = UDim2.new(0, 50, 0, 50)
									spilled.Frame.BackgroundColor3 = Color3.new(1, 1, 1)
									spilled.Frame.BackgroundTransparency = 0
									spilled.Frame.BorderSizePixel = 2
									spilled.Frame.BorderColor3 = Color3.fromRGB(0, 255, 255)
									spilled.UICorner = Instance.new("UICorner")
									spilled.UICorner.CornerRadius = UDim.new(1, 0)
									spilled.UICorner.Parent = spilled.Frame
									spilled.ImageButton = Instance.new("ImageButton")
									spilled.ImageButton.Name = "CustomButton"
									spilled.ImageButton.Parent = spilled.Frame
									spilled.ImageButton.Size = UDim2.new(1, -4, 1, -4)
									spilled.ImageButton.Position = UDim2.new(0.5, 0, 0.5, 0)
									spilled.ImageButton.AnchorPoint = Vector2.new(0.5, 0.5)
									spilled.ImageButton.BackgroundTransparency = 1
									spilled.ImageButton.Image = "rbxassetid://91742863926517"
									spilled.UICorner2 = Instance.new("UICorner")
									spilled.UICorner2.CornerRadius = UDim.new(1, 0)
									spilled.UICorner2.Parent = spilled.ImageButton
									spilled.UIStroke = Instance.new("UIStroke")
									spilled.UIStroke.Thickness = 2
									spilled.UIStroke.Color = Color3.fromRGB(0, 255, 255)
									spilled.UIStroke.Parent = spilled.Frame
									spilled.UIStroke.Enabled = false
									spilled.v525 = false
									game:GetService("ContentProvider"):PreloadAsync({ spilled.ImageButton.Image }, function()
										spilled.v525 = true
									end)
									spilled.v526 = false
									spilled.Position = nil
									spilled.Position2 = nil
									spilled.Size = spilled.ImageButton.Size
									spilled.v527 = false
									spilled.ImageButton.InputBegan:Connect(function(input)
										if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
											spilled.v526 = true
											spilled.Position = input.Position
											spilled.Position2 = spilled.Frame.Position
											spilled.TweenService:Create(spilled.ImageButton, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
												Size = UDim2.new(spilled.Size.X.Scale, spilled.Size.X.Offset * 0.9, spilled.Size.Y.Scale, spilled.Size.Y.Offset * 0.9)
											}):Play()
											input.Changed:Connect(function()
												if input.UserInputState == Enum.UserInputState.End then
													spilled.v526 = false

													local t42 = {
														Size = spilled.Size
													}

													spilled.TweenService:Create(spilled.ImageButton, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t42):Play()
												end
											end)
										end
									end)
									spilled.ImageButton.InputChanged:Connect(function(input)
										if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and spilled.v526 then
											local v528 = input.Position - spilled.Position
											local uDim2 = UDim2.new(spilled.Position2.X.Scale, spilled.Position2.X.Offset + v528.X, spilled.Position2.Y.Scale, spilled.Position2.Y.Offset + v528.Y)

											spilled.TweenService:Create(spilled.Frame, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
												Position = uDim2
											}):Play()
										end
									end)
									spilled.ImageButton.MouseButton1Click:Connect(function()
										spilled.v527 = not spilled.v527
										spilled.UIStroke.Enabled = spilled.v527

										if not spilled.v525 then
											return
										end

										if spilled.VirtualInputManager then
											task.defer(function()
												spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
												spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
											end)
										end
									end)
									spilled.ImageButton.MouseEnter:Connect(function()
										spilled.TweenService:Create(spilled.ImageButton, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
											Size = UDim2.new(spilled.Size.X.Scale, spilled.Size.X.Offset * 1.1, spilled.Size.Y.Scale, spilled.Size.Y.Offset * 1.1)
										}):Play()
									end)
									spilled.ImageButton.MouseLeave:Connect(function()
										local t43 = {
											Size = spilled.Size
										}

										spilled.TweenService:Create(spilled.ImageButton, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t43):Play()
									end)
									spilled.v529 = nil
									spilled.v530 = false
									spilled.s30 = ""
									spilled.v531 = false
									formatWithCommas = function(p53)
										local v532 = tonumber(p53)

										if not v532 then
											return "0"
										end

										local v533 = tostring(v532)
										local v534

										repeat
											v533, v534 = v533:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
										until v534 == 0

										return v533
									end
									spilled.t44 = {
										Serum = {
											"Attack Serum",
											"Armored Serum",
											"Female Serum"
										}
									}
									getDropQuantity = function(p54)
										local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
										local Interface = PlayerGui and PlayerGui:FindFirstChild("Interface")
										local Rewards = Interface and Interface:FindFirstChild("Rewards")
										local Main = Rewards and Rewards:FindFirstChild("Main")
										local Info = Main and Main:FindFirstChild("Info")
										local Main2 = Info and Info:FindFirstChild("Main")
										local Items = Main2 and Main2:FindFirstChild("Items")
										local n9 = 0

										if Items then
											local v535, v536, v537 = ipairs(spilled.t44[p54] or { p54 })
											local v538 = table.pack(v535(v536, v537))

											if not v538[1] then
												return tostring(n9)
											end

											local v539 = v538[2]
											local v540 = v538[1]

											while true do
												local v541, v542, v543 = ipairs(Items:GetChildren())

												while true do
													local v544 = table.pack(v541(v542, v543))

													if not v544[1] then
														break
													end

													local v545 = v544[2]

													v543 = v544[1]

													if v545.Name == v539 then
														local v546, v547, v548 = pairs(v545:GetDescendants())

														while true do
															local v549 = table.pack(v546(v547, v548))

															if not v549[1] then
																break
															end

															local v550 = v549[2]

															v548 = v549[1]

															if v550:IsA("TextLabel") then
																local match = v550.Text:match("[%d,.]+")

																if match then
																	local v551 = match:gsub(",", "")
																	local v552 = tonumber(v551)

																	if v552 then
																		n9 += v552
																	end
																end
															end
														end
													end
												end

												local v553 = table.pack(v535(v536, v540))

												if not v553[1] then
													break
												end

												v539 = v553[2]
												v540 = v553[1]
											end
										end

										return tostring(n9)
									end
									sendMissionCompleteWebhook = function()
										local v554 = getRetryButton()

										if not isActuallyVisible(v554) then
											return
										end

										local Amount = getText("Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount")

										if Amount ~= "0" then
											if Amount ~= spilled.v529 then
												spilled.v529 = Amount

												local Gold = getDropQuantity("Gold")
												local xp = getDropQuantity("XP")
												local bpXp = getDropQuantity("BP_XP")
												local Gems = getDropQuantity("Gems")
												local Serum = getDropQuantity("Serum")
												local Scarf = getDropQuantity("Scarf")
												local Common_Perk = getDropQuantity("Common_Perk")
												local Rare_Perk = getDropQuantity("Rare_Perk")
												local Epic_Perk = getDropQuantity("Epic_Perk")
												local Legendary_Perk = getDropQuantity("Legendary_Perk")
												local Prestige_Scroll = getDropQuantity("Prestige_Scroll")
												local Secret_Perk = getDropQuantity("Secret_Perk")
												local Amount2 = getText("Interface.Rewards.Main.Info.Main.Stats.Damage_Dealt.Amount")
												local Amount3 = getText("Interface.Rewards.Main.Info.Main.Stats.Titans_Killed.Amount")
												local Amount4 = getText("Interface.Rewards.Main.Info.Main.Stats.Critical_Hits.Amount")
												local sentAt = os.date("%d-%b-%Y %I:%M %p")
												local t45 = {
													title = "Mission Completed! | Vxeze Hub",
													thumbnail = {
														url = "https://cdn.discordapp.com/attachments/1267902834121379851/1421078917464461352/IMG_1745.gif?ex=69467860&is=694526e0&hm=18fcc4bfff963669954d819f0e7100d023455484db51e318295df428514ddcca&"
													},
													fields = {
														{
															name = "**User:**",
															value = spilled.LocalPlayer.Name,
															inline = false
														},
														{
															name = "**Stats:**",
															value = string.format([[%s Time Taken
%s Damage Dealt
%s Titan Kills
%s Critical Hits]], Amount, formatWithCommas(Amount2:gsub(",", "")), Amount3, Amount4),
															inline = true
														},
														{
															name = "**Rewards:**",
															value = string.format("%s Gold\n%s XP\n%s Gems", formatWithCommas(Gold), formatWithCommas(xp), formatWithCommas(Gems)),
															inline = true
														},
														{
															name = "**Drops:**",
															value = string.format([[Battle Pass XP: %s
Common Perks: %s
Rare Perks: %s
Epic Perks: %s
Legendary Perks: %s
Prestige Scroll: %s]], formatWithCommas(bpXp), formatWithCommas(Common_Perk), formatWithCommas(Rare_Perk), formatWithCommas(Epic_Perk), formatWithCommas(Legendary_Perk), formatWithCommas(Prestige_Scroll)),
															inline = true
														},
														{
															name = "**Special Rewards:**",
															value = string.format("Serum: %s\nMythical Perk: %s\nScarf: %s", formatWithCommas(Serum), formatWithCommas(Secret_Perk), formatWithCommas(Scarf)),
															inline = false
														}
													},
													footer = {
														text = "Sent at: " .. sentAt
													}
												}
												local content = (tonumber(Serum) or 0) > 0

												if not content then
													content = (tonumber(Secret_Perk) or 0) > 0
												end

												if not content then
													content = (tonumber(Scarf) or 0) > 0
												end

												local t46 = {
													content = content or nil,
													embeds = { t45 }
												}

												pcall(function()
													request({
														Url = "https://discord.com/api/webhooks/1451557055918899232/89Zgwi0P6VwsN23-zTHYuF3HtYzBl0DJ-yjCjcD7Pgsy7seF3w-xsTrktD-mymmj7jwM",
														Method = "POST",
														Headers = {
															["Content-Type"] = "application/json"
														},
														Body = spilled.v10:JSONEncode(t46)
													})
												end)

												if spilled.v530 and spilled.s30 ~= "" then
													pcall(function()
														request({
															Url = spilled.s30,
															Method = "POST",
															Headers = {
																["Content-Type"] = "application/json"
															},
															Body = spilled.v10:JSONEncode(t46)
														})
													end)
												end

												return
											end
										end
									end
									task.spawn(function()
										while true do
											sendMissionCompleteWebhook()
											task.wait(1)
										end
									end)
									Webhook = spilled.t2.Webhook
									v416 = Webhook
									AddToggle16 = Webhook.AddToggle
									s29 = "SendWebhookToggle"
									t37 = {
										Title = "Enable Webhook Notifications"
									}
									SendWebhook = spilled.t1.SendWebhook or false
									t37.Default = SendWebhook
									t37.Callback = function(p55)
										spilled.v530 = p55
										spilled.t1.SendWebhook = p55
										SaveSettings()
									end
									AddToggle16(v416, s29, t37)
									spilled.Webhook = spilled.t2.Webhook
									spilled.r122_6 = spilled.Webhook
									spilled.AddToggle4 = spilled.Webhook.AddToggle
									spilled.s31 = "DisplayUsernameToggle"
								else
									spilled.AutoSkipCutscene = false
									spilled.t26.Default = spilled.AutoSkipCutscene
									spilled.t26.Callback = function(p56)
										spilled.v348 = p56
										spilled.t1.AutoSkipCutscene = p56
										SaveSettings()
									end
									spilled.AddToggle3(spilled.v349, spilled.s18, spilled.t26)
									spilled.v420 = false
									spilled.v421 = false
									canClick = function(p57)
										return p57 and p57.Visible and p57.AbsoluteSize.Magnitude > 10
									end
									isActuallyVisible = function(p58)
										if not p58 then
											return false
										end

										local Parent = p58

										while true do
											if not Parent then
												return p58.AbsoluteSize.Magnitude > 10
											end

											if Parent == spilled.PlayerGui then
												return p58.AbsoluteSize.Magnitude > 10
											end

											local ok, result = pcall(function()
												return Parent.Visible
											end)

											if not ok or result then
												Parent = Parent.Parent

												continue
											end

											break
										end

										return false
									end
									clickButton = function(p59)
										if not p59 then
											return false
										end

										local AbsolutePosition = p59.AbsolutePosition
										local AbsoluteSize = p59.AbsoluteSize
										local guiInset = spilled.GuiService:GetGuiInset()
										local v581 = AbsolutePosition.X + AbsoluteSize.X / 2
										local v582 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

										spilled.VirtualInputManager:SendMouseMoveEvent(v581, v582, game)
										task.wait(0.05)
										spilled.VirtualInputManager:SendMouseButtonEvent(v581, v582, 0, true, game, 0)
										task.wait(0.05)
										spilled.VirtualInputManager:SendMouseButtonEvent(v581, v582, 0, false, game, 0)

										return true
									end
									task.spawn(function()
										local Chests = spilled.Interface:WaitForChild("Chests")
										local Free = Chests:WaitForChild("Free")
										local Finish = Chests:WaitForChild("Finish")

										while true do
											if spilled.v420 then
												if isActuallyVisible(Finish) then
													if canClick(Free) then
														clickButton(Free)
														task.wait(7 + math.random(0.5, 1))
													end

													if canClick(Finish) then
														clickButton(Finish)
														task.wait(2)
													end

													while isActuallyVisible(Finish) do
														task.wait(1)
													end

													continue
												end
											end

											task.wait(1)
										end
									end)
									task.spawn(function()
										local Chests = spilled.Interface:WaitForChild("Chests")
										local Premium = Chests:WaitForChild("Premium")
										local Finish = Chests:WaitForChild("Finish")

										while true do
											if spilled.v421 and isActuallyVisible(Finish) then
												if canClick(Premium) then
													clickButton(Premium)
													task.wait(7 + math.random(0.5, 1))
												end

												if canClick(Finish) then
													clickButton(Finish)
													task.wait(2)
												end

												while isActuallyVisible(Finish) do
													task.wait(1)
												end
											else
												task.wait(1)
											end
										end
									end)
									Raids3 = spilled.t2.Raids
									v351 = Raids3
									AddToggle10 = Raids3.AddToggle
									s19 = "AutoPremiumChest"
									t27 = {
										Title = "Start Premium Chest"
									}
									AutoPremiumChest = spilled.t1.AutoPremiumChest or false
									t27.Default = AutoPremiumChest
									t27.Callback = function(p60)
										spilled.v421 = p60
										spilled.t1.AutoPremiumChest = p60
										SaveSettings()
									end
									AddToggle10(v351, s19, t27)
									Raids4 = spilled.t2.Raids
									v357 = Raids4
									AddToggle11 = Raids4.AddToggle
									s20 = "AutoFreeChest"
									t28 = {
										Title = "Start Free Chest"
									}
									AutoFreeChest = spilled.t1.AutoFreeChest or false
									t28.Default = AutoFreeChest
									t28.Callback = function(p61)
										spilled.v420 = p61
										spilled.t1.AutoFreeChest = p61
										SaveSettings()
									end
									AddToggle11(v357, s20, t28)
									spilled.v434 = false
									findButton = function(p62, p63)
										if p62 then
											searchRecursive = function(p64)
												if p64.Name == p63 and p64:IsA("GuiButton") then
													return p64
												end

												local v589, v590, v591 = pairs(p64:GetChildren())
												local v592

												repeat
													local v593 = table.pack(v589(v590, v591))

													if not v593[1] then
														return nil
													end

													v591 = v593[1]
													v592 = searchRecursive(v593[2])
												until v592

												return v592
											end

											return searchRecursive(p62)
										end

										return nil
									end
									findButtonByText = function(p65, p66)
										if p65 then
											searchRecursive = function(p67)
												if p67:IsA("GuiButton") or p67:IsA("TextButton") then
													local Text = p67:FindFirstChild("Text") or p67.Text

													if Text and string.find(string.lower(tostring(Text)), string.lower(p66)) then
														return p67
													end
												end

												local v595, v596, v597 = pairs(p67:GetChildren())
												local v598

												repeat
													local v599 = table.pack(v595(v596, v597))

													if not v599[1] then
														return nil
													end

													v597 = v599[1]
													v598 = searchRecursive(v599[2])
												until v598

												return v598
											end

											return searchRecursive(p65)
										end

										return nil
									end
									task.spawn(function()
										local Interface = spilled.PlayerGui:WaitForChild("Interface", 10)

										if not Interface then
											return
										end

										local v601
										local v602, v603, v604 = pairs({
											"Customisation.Family.Buttons_2.Roll",
											"Roll",
											"RollButton"
										})
										local exitTo
										local v606

										repeat
											local v607 = table.pack(v602(v603, v604))

											if not v607[1] then
												exitTo = 1

												break
											end

											v604 = v607[1]

											local v608 = string.split(v607[2], ".")

											v606 = Interface

											local v609, v610, v611 = pairs(v608)

											while true do
												local v612 = table.pack(v609(v610, v611))

												if not v612[1] then
													break
												end

												local v613 = v612[2]

												v611 = v612[1]
												v606 = v606 and v606:FindFirstChild(v613)
											end
										until v606

										if exitTo == 1 then
											local v614 = findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

											if v614 then
												while true do
													if spilled.v434 then
														if not canClick(v614) or not isActuallyVisible(v614) then
															task.wait(1)

															continue
														end

														clickButton(v614)
														task.wait(0.2 + math.random(0.1, 0.3))
													else
														task.wait(1)
													end
												end
											end
										else
											local exitTo2

											repeat
												if v606:IsA("GuiButton") then
													v601 = v606

													break
												end

												exitTo2 = nil

												while true do
													local v616 = table.pack(v602(v603, v604))

													if not v616[1] then
														break
													end

													v604 = v616[1]

													local v617 = string.split(v616[2], ".")

													v606 = Interface

													local v618, v619, v620 = pairs(v617)

													while true do
														local v621 = table.pack(v618(v619, v620))

														if not v621[1] then
															break
														end

														local v622 = v621[2]

														v620 = v621[1]
														v606 = v606 and v606:FindFirstChild(v622)
													end

													if v606 then
														exitTo2 = 1

														break
													end
												end
											until exitTo2 ~= 1

											v601 = v601 or findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

											if v601 then
												while true do
													if spilled.v434 then
														if not canClick(v601) or not isActuallyVisible(v601) then
															task.wait(1)

															continue
														end

														clickButton(v601)
														task.wait(0.2 + math.random(0.1, 0.3))
													else
														task.wait(1)
													end
												end
											end
										end
									end)

									if game.PlaceId == 13379208636 then
										MainMenu2 = spilled.t2.MainMenu
										v363 = MainMenu2
										AddToggle12 = MainMenu2.AddToggle
										s21 = "AutoRollToggle"
										t29 = {
											Title = "Auto Roll"
										}
										AutoRoll2 = spilled.t1.AutoRoll or false
										t29.Default = AutoRoll2
										t29.Callback = function(p68)
											spilled.v434 = p68
											spilled.t1.AutoRoll = p68
											SaveSettings()
										end
										AddToggle12(v363, s21, t29)
									end

									getgenv().selectedMap = "Shiganshina"
									getgenv().selectedDifficulty = "Hard"
									getgenv().selectedObjective = "Skirmish"
									spilled.t38 = {}
									Missions4 = spilled.t2.Missions
									v369 = Missions4
									AddDropdown4 = Missions4.AddDropdown
									s22 = "MapDropdown"
									t30 = {
										Title = "Select Map",
										Values = {
											"Shiganshina",
											"Trost",
											"Outskirts",
											"Giant Forest",
											"Utgard",
											"Loading Docks",
											"Stohess"
										},
										Multi = false
									}
									SelectedMap2 = spilled.t1.SelectedMap or "Shiganshina"
									t30.Default = SelectedMap2
									t30.Callback = function(p69)
										getgenv().selectedMap = p69
										spilled.t1.SelectedMap = p69
										SaveSettings()
									end
									AddDropdown4(v369, s22, t30)
									Missions5 = spilled.t2.Missions
									v375 = Missions5
									AddDropdown5 = Missions5.AddDropdown
									s23 = "DifficultyDropdown"
									t31 = {
										Title = "Select Difficulty",
										Values = {
											"Easy",
											"Normal",
											"Hard",
											"Severe",
											"Aberrant"
										},
										Multi = false
									}
									SelectedDifficulty = spilled.t1.SelectedDifficulty or "Hard"
									t31.Default = SelectedDifficulty
									t31.Callback = function(p70)
										getgenv().selectedDifficulty = p70
										spilled.t1.SelectedDifficulty = p70
										SaveSettings()
									end
									AddDropdown5(v375, s23, t31)
									Missions6 = spilled.t2.Missions
									v381 = Missions6
									AddDropdown6 = Missions6.AddDropdown
									s24 = "ObjectiveDropdown"
									t32 = {
										Title = "Select Objective",
										Values = {
											"Skirmish",
											"Breach",
											"Protect",
											"Escort",
											"Defend",
											"Stall",
											"Guard",
											"Random"
										},
										Multi = false
									}
									SelectedObjective = spilled.t1.SelectedObjective or "Skirmish"
									t32.Default = SelectedObjective
									t32.Callback = function(p71)
										getgenv().selectedObjective = p71
										spilled.t1.SelectedObjective = p71
										SaveSettings()
									end
									AddDropdown6(v381, s24, t32)
									spilled.t39 = {
										"No Perks",
										"No Skills",
										"No Talents",
										"Nightmare",
										"Oddball",
										"Injury Prone",
										"Chronic Injuries",
										"Fog",
										"Glass Cannon",
										"Time Trial",
										"Boring",
										"Simple"
									}
									Missions7 = spilled.t2.Missions
									v387 = Missions7
									AddDropdown7 = Missions7.AddDropdown
									s25 = "ModifierDropdown"
									t33 = {
										Title = "Modifiers",
										Description = "Select mission modifiers",
										Values = spilled.t39,
										Multi = true
									}
									SelectedModifiers = spilled.t1.SelectedModifiers or {}
									t33.Default = SelectedModifiers
									t33.Callback = function(p72)
										local v623, v624, v625 = ipairs(spilled.t39)

										while true do
											local v626 = table.pack(v623(v624, v625))

											if not v626[1] then
												break
											end

											local v627 = v626[2]

											v625 = v626[1]

											if v627 ~= "None" then
												spilled.t38[v627] = false
											end
										end

										if table.find(p72, "None") then
											spilled.t38 = {}
											spilled.t1.SelectedModifiers = {}
											SaveSettings()

											if spilled.v19 then
												spilled.lib:Notify({
													Title = "Modifiers Updated",
													Content = "Selected: None",
													Duration = 3
												})
											end

											return
										end

										local v628, v629, v630 = ipairs(p72)

										while true do
											local v631 = table.pack(v628(v629, v630))

											if not v631[1] then
												break
											end

											local v632 = v631[2]

											v630 = v631[1]
											spilled.t38[v632] = true
										end

										spilled.t1.SelectedModifiers = p72
										SaveSettings()

										if spilled.v19 then
											spilled.lib:Notify({
												Title = "Modifiers Updated",
												Content = "Selected: " .. table.concat(p72, ", "),
												Duration = 3
											})
										end
									end
									AddDropdown7(v387, s25, t33)
									spilled.t2.Missions:AddButton({
										Title = "Start Mission (Lobby)",
										Callback = function()
											if not spilled.ReplicatedStorage:FindFirstChild("Missions") then
												return
											end

											spilled.GET:InvokeServer("Missions", "Open")
											task.wait(1.5)

											local t47 = {}
											local v634, v635, v636 = ipairs(spilled.t39)
											local v637 = v634
											local v638 = v635
											local v639 = v636

											while true do
												local v640 = table.pack(v637(v638, v639))

												if not v640[1] then
													break
												end

												local v641 = v640[2]

												v639 = v640[1]

												if spilled.t38[v641] then
													table.insert(t47, v641)
												end
											end

											spilled.v11:FireServer("S_Missions", "Create", {
												Name = getgenv().selectedMap,
												Difficulty = getgenv().selectedDifficulty,
												Type = "Missions",
												Objective = getgenv().selectedObjective
											})

											local v642 = false
											local n10 = 0
											local v644

											while n10 < 10 do
												local v645, v646, v647 = pairs(spilled.ReplicatedStorage.Missions:GetChildren())

												while true do
													local v648 = table.pack(v645(v646, v647))

													if not v648[1] then
														break
													end

													local v649 = v648[2]

													v647 = v648[1]

													local Leader = v649:FindFirstChild("Leader")

													if Leader and Leader.Value == spilled.LocalPlayer.Name then
														v644 = v649
														v642 = true

														break
													end
												end

												if v642 then
													break
												end

												task.wait(1)
												n10 += 1
											end

											if v642 and v644 then
												local v651, v652, v653 = ipairs(t47)
												local v654 = table.pack(v651(v652, v653))

												if not v654[1] then
													task.wait(1)
													spilled.v11:FireServer("S_Missions", "Start")

													return
												end

												local v655 = v654[1]

												spilled.GET:InvokeServer("S_Missions", "Modify", v654[2])

												local task_ = task

												while true do
													task_.wait(0.1)

													local v657 = table.pack(v651(v652, v655))

													if not v657[1] then
														break
													end

													v655 = v657[1]
													spilled.GET:InvokeServer("S_Missions", "Modify", v657[2])
													task_ = task
												end

												task.wait(1)
												spilled.v11:FireServer("S_Missions", "Start")
											end
										end
									})
									spilled.v504 = false
									spilled.v505 = false
									countAliveTitans = function()
										local Titans3 = workspace:FindFirstChild("Titans")

										if not Titans3 then
											return 0
										end

										local n11 = 0
										local v660, v661, v662 = ipairs(Titans3:GetChildren())

										while true do
											local v663 = table.pack(v660(v661, v662))

											if not v663[1] then
												break
											end

											v662 = v663[1]

											local Humanoid = (v663[2]):FindFirstChild("Humanoid")

											if Humanoid and Humanoid.Health > 0 then
												n11 += 1
											end
										end

										return n11
									end
									enableAutoFeatures = function()
										if not spilled.v18 then
											spilled.v18 = true
											spilled.s1 = "Gliding"
											task.spawn(killFromAbove)
										end

										spilled.v20 = true

										if spilled.Gradient then
											spilled.v505 = true
											task.spawn(improvedAutoReload)
										end
									end
									disableAutoFeatures = function()
										spilled.v18 = false
										spilled.v20 = false
										spilled.v505 = false
									end
									autoCompleteMissionLoop = function()
										while spilled.v504 do
											if countAliveTitans() == 0 then
												if spilled.v19 then
													spilled.lib:Notify({
														Title = "Mission Automation",
														Content = "All titans eliminated!",
														Duration = 3
													})
												end

												disableAutoFeatures()

												break
											end

											enableAutoFeatures()
											task.wait(math.random(120, 180) / 100)
										end
									end
									Missions8 = spilled.t2.Missions
									v393 = Missions8
									AddToggle13 = Missions8.AddToggle
									s26 = "AutoCompleteMission"
									t34 = {
										Title = "Start Complete Mission"
									}
									AutoCompleteMission = spilled.t1.AutoCompleteMission or false
									t34.Default = AutoCompleteMission
									t34.Callback = function(p73)
										spilled.v504 = p73
										spilled.t1.AutoCompleteMission = p73
										SaveSettings()

										if p73 then
											spilled.lib:Notify({
												Title = "Warning",
												Content = "Mission automation may attract attention. Use wisely.",
												Duration = 5
											})
											task.spawn(autoCompleteMissionLoop)
										else
											disableAutoFeatures()
										end
									end
									AddToggle13(v393, s26, t34)
									improvedAutoReload = function()
										while spilled.v505 do
											task.wait(0.5)

											if spilled.Gradient then
												if spilled.Gradient.Offset.X <= -0.15 then
													pcall(function()
														spilled.GET:InvokeServer("Blades", "Reload")
													end)
													task.wait(1)
												end
											end
										end
									end
									handleAutoReloadToggle = function(p74)
										if not spilled.Gradient then
											return
										end

										spilled.v505 = p74
										spilled.t1.AutoReload = p74
										SaveSettings()

										if p74 then
											task.spawn(improvedAutoReload)
										end
									end
									Automation3 = spilled.t2.Automation
									v399 = Automation3
									AddToggle14 = Automation3.AddToggle
									s27 = "AutoReload"
									t35 = {
										Title = "Reload Blades"
									}
									AutoReload = spilled.t1.AutoReload or false
									t35.Default = AutoReload
									t35.Callback = handleAutoReloadToggle
									AddToggle14(v399, s27, t35)
									spilled.ok3, spilled.result3 = pcall(function()
										return spilled.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Storage", 5):WaitForChild("Skill", 5)
									end)

									if spilled.ok3 and spilled.result3 then
										spilled.r95_7 = require(spilled.result3)
									else
										spilled.r95_7 = {}
									end

									spilled.v510 = false
									spilled.t41 = {
										["14"] = {
											lastUsed = 0,
											initialDelay = 0
										},
										["23"] = {
											lastUsed = 0,
											initialDelay = 0.4
										}
									}
									v404, v405, v406 = pairs(spilled.t41)
									spilled.v511 = v404
									spilled.v512 = v405
									spilled.v513 = v406

									while true do
										local v665 = table.pack(spilled.v511(spilled.v512, spilled.v513))

										if not v665[1] then
											break
										end

										spilled.v515 = v665[1]
										spilled.v516 = v665[2]
										spilled.v513 = v665[1]
										task.spawn(function()
											task.wait(spilled.v516.initialDelay)

											while true do
												task.wait(0.1)

												if spilled.v510 then
													local now = tick()
													local v667 = typeof(spilled.r95_7) == "table"

													if v667 then
														v667 = spilled.r95_7[spilled.v515]

														if v667 and v667.Cooldown then
															if not (v667.Cooldown <= now - spilled.v516.lastUsed) then
																continue
															end

															if pcall(function()
																spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v515, false)
															end) then
																spilled.v516.lastUsed = tick()
															end
														end

														continue
													end

													if v667 and v667.Cooldown then
														if not (v667.Cooldown <= now - spilled.v516.lastUsed) then
															continue
														end

														if pcall(function()
															spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v515, false)
														end) then
															spilled.v516.lastUsed = tick()
														end
													end
												end
											end
										end)
									end

									Combat = spilled.t2.Combat
									v408 = Combat
									AddToggle15 = Combat.AddToggle
									s28 = "TitanRipper"
									t36 = {
										Title = "Titan Ripper"
									}
									TitanRipper = spilled.t1.TitanRipper or false
									t36.Default = TitanRipper
									t36.Callback = function(p75)
										spilled.v510 = p75
										spilled.t1.TitanRipper = p75
										SaveSettings()

										if p75 then
											local v668, v669, v670 = pairs(spilled.t41)

											while true do
												local v671 = table.pack(v668(v669, v670))

												if not v671[1] then
													break
												end

												local v672 = v671[2]

												v670 = v671[1]
												v672.lastUsed = 0
												v672.initialDelayDone = false
											end

											resizeNapes()
											spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
												if descendant:IsA("BasePart") and descendant.Name == "Nape" then
													task.wait(0.1)
													descendant.Size = spilled.vector3
													descendant.CFrame = descendant.CFrame
												end
											end)
										elseif spilled.connection then
											spilled.connection:Disconnect()
											spilled.connection = nil
										end
									end
									AddToggle15(v408, s28, t36)
									tostring_ = tostring
									v414 = identifyexecutor() or ""
									spilled.v523 = tostring_(v414)
									spilled.v524 = ({
										Zenith = true,
										Volt = true,
										Wave = true,
										Potassium = true,
										Seliware = true,
										SirHurt = true,
										Hydrogen = "macOS",
										MacSploit = "macOS"
									})[spilled.v523]

									if spilled.v524 == "macOS" then
										spilled.lib:Notify({
											Title = "Premium Vxeze Hub",
											Content = "Paid Executor (macOS)",
											SubContent = "Executor: " .. spilled.v523,
											Duration = 5
										})
									elseif spilled.v524 then
										spilled.lib:Notify({
											Title = "Premium Vxeze Hub",
											Content = "Paid Executor (Windows)",
											SubContent = "Executor: " .. spilled.v523,
											Duration = 5
										})
									else
										spilled.lib:Notify({
											Title = "Premium Vxeze Hub",
											Content = "Free Executor (Windows/Mobile)",
											SubContent = "Executor: " .. spilled.v523,
											Duration = 5
										})
									end

									spilled.CustomScreenGui = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

									if spilled.CustomScreenGui then
										spilled.CustomScreenGui:Destroy()
									end

									spilled.ScreenGui = Instance.new("ScreenGui")
									spilled.ScreenGui.Name = "CustomScreenGui"
									spilled.ScreenGui.Parent = spilled.PlayerGui
									spilled.Frame = Instance.new("Frame")
									spilled.Frame.Name = "BorderFrame"
									spilled.Frame.Parent = spilled.ScreenGui
									spilled.Frame.Size = UDim2.new(0, 52, 0, 52)
									spilled.Frame.Position = UDim2.new(0, 50, 0, 50)
									spilled.Frame.BackgroundColor3 = Color3.new(1, 1, 1)
									spilled.Frame.BackgroundTransparency = 0
									spilled.Frame.BorderSizePixel = 2
									spilled.Frame.BorderColor3 = Color3.fromRGB(0, 255, 255)
									spilled.UICorner = Instance.new("UICorner")
									spilled.UICorner.CornerRadius = UDim.new(1, 0)
									spilled.UICorner.Parent = spilled.Frame
									spilled.ImageButton = Instance.new("ImageButton")
									spilled.ImageButton.Name = "CustomButton"
									spilled.ImageButton.Parent = spilled.Frame
									spilled.ImageButton.Size = UDim2.new(1, -4, 1, -4)
									spilled.ImageButton.Position = UDim2.new(0.5, 0, 0.5, 0)
									spilled.ImageButton.AnchorPoint = Vector2.new(0.5, 0.5)
									spilled.ImageButton.BackgroundTransparency = 1
									spilled.ImageButton.Image = "rbxassetid://91742863926517"
									spilled.UICorner2 = Instance.new("UICorner")
									spilled.UICorner2.CornerRadius = UDim.new(1, 0)
									spilled.UICorner2.Parent = spilled.ImageButton
									spilled.UIStroke = Instance.new("UIStroke")
									spilled.UIStroke.Thickness = 2
									spilled.UIStroke.Color = Color3.fromRGB(0, 255, 255)
									spilled.UIStroke.Parent = spilled.Frame
									spilled.UIStroke.Enabled = false
									spilled.v525 = false
									game:GetService("ContentProvider"):PreloadAsync({ spilled.ImageButton.Image }, function()
										spilled.v525 = true
									end)
									spilled.v526 = false
									spilled.Position = nil
									spilled.Position2 = nil
									spilled.Size = spilled.ImageButton.Size
									spilled.v527 = false
									spilled.ImageButton.InputBegan:Connect(function(input)
										if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
											spilled.v526 = true
											spilled.Position = input.Position
											spilled.Position2 = spilled.Frame.Position
											spilled.TweenService:Create(spilled.ImageButton, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
												Size = UDim2.new(spilled.Size.X.Scale, spilled.Size.X.Offset * 0.9, spilled.Size.Y.Scale, spilled.Size.Y.Offset * 0.9)
											}):Play()
											input.Changed:Connect(function()
												if input.UserInputState == Enum.UserInputState.End then
													spilled.v526 = false

													local t48 = {
														Size = spilled.Size
													}

													spilled.TweenService:Create(spilled.ImageButton, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t48):Play()
												end
											end)
										end
									end)
									spilled.ImageButton.InputChanged:Connect(function(input)
										if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and spilled.v526 then
											local v674 = input.Position - spilled.Position
											local uDim2 = UDim2.new(spilled.Position2.X.Scale, spilled.Position2.X.Offset + v674.X, spilled.Position2.Y.Scale, spilled.Position2.Y.Offset + v674.Y)

											spilled.TweenService:Create(spilled.Frame, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
												Position = uDim2
											}):Play()
										end
									end)
									spilled.ImageButton.MouseButton1Click:Connect(function()
										spilled.v527 = not spilled.v527
										spilled.UIStroke.Enabled = spilled.v527

										if not spilled.v525 then
											return
										end

										if spilled.VirtualInputManager then
											task.defer(function()
												spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
												spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
											end)
										end
									end)
									spilled.ImageButton.MouseEnter:Connect(function()
										spilled.TweenService:Create(spilled.ImageButton, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
											Size = UDim2.new(spilled.Size.X.Scale, spilled.Size.X.Offset * 1.1, spilled.Size.Y.Scale, spilled.Size.Y.Offset * 1.1)
										}):Play()
									end)
									spilled.ImageButton.MouseLeave:Connect(function()
										local t49 = {
											Size = spilled.Size
										}

										spilled.TweenService:Create(spilled.ImageButton, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t49):Play()
									end)
									spilled.v529 = nil
									spilled.v530 = false
									spilled.s30 = ""
									spilled.v531 = false
									formatWithCommas = function(p76)
										local v677 = tonumber(p76)

										if not v677 then
											return "0"
										end

										local v678 = tostring(v677)
										local v679

										repeat
											v678, v679 = v678:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
										until v679 == 0

										return v678
									end
									spilled.t44 = {
										Serum = {
											"Attack Serum",
											"Armored Serum",
											"Female Serum"
										}
									}
									getDropQuantity = function(p77)
										local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
										local Interface = PlayerGui and PlayerGui:FindFirstChild("Interface")
										local Rewards = Interface and Interface:FindFirstChild("Rewards")
										local Main = Rewards and Rewards:FindFirstChild("Main")
										local Info = Main and Main:FindFirstChild("Info")
										local Main2 = Info and Info:FindFirstChild("Main")
										local Items = Main2 and Main2:FindFirstChild("Items")
										local n12 = 0

										if Items then
											local v688, v689, v690 = ipairs(spilled.t44[p77] or { p77 })
											local v691 = table.pack(v688(v689, v690))

											if not v691[1] then
												return tostring(n12)
											end

											local v692 = v691[2]
											local v693 = v691[1]

											while true do
												local v694, v695, v696 = ipairs(Items:GetChildren())

												while true do
													local v697 = table.pack(v694(v695, v696))

													if not v697[1] then
														break
													end

													local v698 = v697[2]

													v696 = v697[1]

													if v698.Name == v692 then
														local v699, v700, v701 = pairs(v698:GetDescendants())

														while true do
															local v702 = table.pack(v699(v700, v701))

															if not v702[1] then
																break
															end

															local v703 = v702[2]

															v701 = v702[1]

															if v703:IsA("TextLabel") then
																local match = v703.Text:match("[%d,.]+")

																if match then
																	local v705 = match:gsub(",", "")
																	local v706 = tonumber(v705)

																	if v706 then
																		n12 += v706
																	end
																end
															end
														end
													end
												end

												local v707 = table.pack(v688(v689, v693))

												if not v707[1] then
													break
												end

												v692 = v707[2]
												v693 = v707[1]
											end
										end

										return tostring(n12)
									end
									sendMissionCompleteWebhook = function()
										local v708 = getRetryButton()

										if not isActuallyVisible(v708) then
											return
										end

										local Amount = getText("Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount")

										if Amount ~= "0" then
											if Amount ~= spilled.v529 then
												spilled.v529 = Amount

												local Gold = getDropQuantity("Gold")
												local xp = getDropQuantity("XP")
												local bpXp = getDropQuantity("BP_XP")
												local Gems = getDropQuantity("Gems")
												local Serum = getDropQuantity("Serum")
												local Scarf = getDropQuantity("Scarf")
												local Common_Perk = getDropQuantity("Common_Perk")
												local Rare_Perk = getDropQuantity("Rare_Perk")
												local Epic_Perk = getDropQuantity("Epic_Perk")
												local Legendary_Perk = getDropQuantity("Legendary_Perk")
												local Prestige_Scroll = getDropQuantity("Prestige_Scroll")
												local Secret_Perk = getDropQuantity("Secret_Perk")
												local Amount2 = getText("Interface.Rewards.Main.Info.Main.Stats.Damage_Dealt.Amount")
												local Amount3 = getText("Interface.Rewards.Main.Info.Main.Stats.Titans_Killed.Amount")
												local Amount4 = getText("Interface.Rewards.Main.Info.Main.Stats.Critical_Hits.Amount")
												local sentAt = os.date("%d-%b-%Y %I:%M %p")
												local t50 = {
													title = "Mission Completed! | Vxeze Hub",
													thumbnail = {
														url = "https://cdn.discordapp.com/attachments/1267902834121379851/1421078917464461352/IMG_1745.gif?ex=69467860&is=694526e0&hm=18fcc4bfff963669954d819f0e7100d023455484db51e318295df428514ddcca&"
													},
													fields = {
														{
															name = "**User:**",
															value = spilled.LocalPlayer.Name,
															inline = false
														},
														{
															name = "**Stats:**",
															value = string.format([[%s Time Taken
%s Damage Dealt
%s Titan Kills
%s Critical Hits]], Amount, formatWithCommas(Amount2:gsub(",", "")), Amount3, Amount4),
															inline = true
														},
														{
															name = "**Rewards:**",
															value = string.format("%s Gold\n%s XP\n%s Gems", formatWithCommas(Gold), formatWithCommas(xp), formatWithCommas(Gems)),
															inline = true
														},
														{
															name = "**Drops:**",
															value = string.format([[Battle Pass XP: %s
Common Perks: %s
Rare Perks: %s
Epic Perks: %s
Legendary Perks: %s
Prestige Scroll: %s]], formatWithCommas(bpXp), formatWithCommas(Common_Perk), formatWithCommas(Rare_Perk), formatWithCommas(Epic_Perk), formatWithCommas(Legendary_Perk), formatWithCommas(Prestige_Scroll)),
															inline = true
														},
														{
															name = "**Special Rewards:**",
															value = string.format("Serum: %s\nMythical Perk: %s\nScarf: %s", formatWithCommas(Serum), formatWithCommas(Secret_Perk), formatWithCommas(Scarf)),
															inline = false
														}
													},
													footer = {
														text = "Sent at: " .. sentAt
													}
												}
												local content = (tonumber(Serum) or 0) > 0

												if not content then
													content = (tonumber(Secret_Perk) or 0) > 0
												end

												if not content then
													content = (tonumber(Scarf) or 0) > 0
												end

												local t51 = {
													content = content or nil,
													embeds = { t50 }
												}

												pcall(function()
													request({
														Url = "https://discord.com/api/webhooks/1451557055918899232/89Zgwi0P6VwsN23-zTHYuF3HtYzBl0DJ-yjCjcD7Pgsy7seF3w-xsTrktD-mymmj7jwM",
														Method = "POST",
														Headers = {
															["Content-Type"] = "application/json"
														},
														Body = spilled.v10:JSONEncode(t51)
													})
												end)

												if spilled.v530 and spilled.s30 ~= "" then
													pcall(function()
														request({
															Url = spilled.s30,
															Method = "POST",
															Headers = {
																["Content-Type"] = "application/json"
															},
															Body = spilled.v10:JSONEncode(t51)
														})
													end)
												end

												return
											end
										end
									end
									task.spawn(function()
										while true do
											sendMissionCompleteWebhook()
											task.wait(1)
										end
									end)
									Webhook = spilled.t2.Webhook
									v416 = Webhook
									AddToggle16 = Webhook.AddToggle
									s29 = "SendWebhookToggle"
									t37 = {
										Title = "Enable Webhook Notifications"
									}
									SendWebhook = spilled.t1.SendWebhook or false
									t37.Default = SendWebhook
									t37.Callback = function(p78)
										spilled.v530 = p78
										spilled.t1.SendWebhook = p78
										SaveSettings()
									end
									AddToggle16(v416, s29, t37)
									spilled.Webhook = spilled.t2.Webhook
									spilled.r122_6 = spilled.Webhook
									spilled.AddToggle4 = spilled.Webhook.AddToggle
									spilled.s31 = "DisplayUsernameToggle"
								end
							end
						else
							spilled.t2.Visual:AddToggle("NapeESP", {
								Title = "Nape ESP",
								Default = spilled.t1.NapeESP or false,
								Callback = function(p79)
									u314 = p79
									spilled.t1.NapeESP = p79
									SaveSettings()

									if p79 then
										applyNapeESP()
									else
										removeAllNapeESP()
									end
								end
							})

							local ESPColorPicker2 = spilled.t2.Visual:AddColorpicker("ESPColorPicker", {
								Title = "ESP Color",
								Default = spilled.t1.ESPColor or color32
							})

							ESPColorPicker2:OnChanged(function(p80)
								color32 = p80
								spilled.t1.ESPColor = p80
								SaveSettings()
								updateNapeESPColor()
							end)
							ESPColorPicker2:SetValueRGB(spilled.t1.ESPColor or Color3.fromRGB(100, 100, 100))

							local Skip2 = spilled.Interface and spilled.Interface:FindFirstChild("Skip")

							do
								spilled.v348 = false
								shouldClickSkip = function()
									return Skip2 and Skip2.Visible and Skip2.AbsoluteSize.Magnitude > 10
								end
								pressSkipKey = function()
									updateNavigation(Skip2)
									spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
									spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
									task.wait(0.01)
									updateNavigation(nil)
								end
							end

							task.spawn(function()
								while true do
									if spilled.v348 then
										if shouldClickSkip() then
											pressSkipKey()
											task.wait(1)
										end
									end

									task.wait(0.5)
								end
							end)

							local Raids2 = spilled.t2.Raids

							do
								spilled.v349 = Raids2
								spilled.AddToggle3 = Raids2.AddToggle
							end

							spilled.s18 = "AutoSkipCutscene"
							spilled.t26 = {
								Title = "Auto Skip Cutscene"
							}

							do
								local AutoSkipCutscene = spilled.t1.AutoSkipCutscene

								if AutoSkipCutscene then
									spilled.t26.Default = AutoSkipCutscene
									spilled.t26.Callback = function(p81)
										spilled.v348 = p81
										spilled.t1.AutoSkipCutscene = p81
										SaveSettings()
									end
									spilled.AddToggle3(spilled.v349, spilled.s18, spilled.t26)

									local u733 = false
									local u734 = false

									do
										canClick = function(p82)
											return p82 and p82.Visible and p82.AbsoluteSize.Magnitude > 10
										end
										isActuallyVisible = function(p83)
											if not p83 then
												return false
											end

											local Parent = p83

											while true do
												if not Parent then
													return p83.AbsoluteSize.Magnitude > 10
												end

												if Parent == spilled.PlayerGui then
													return p83.AbsoluteSize.Magnitude > 10
												end

												local ok, result = pcall(function()
													return Parent.Visible
												end)

												if not ok or result then
													Parent = Parent.Parent

													continue
												end

												break
											end

											return false
										end
										clickButton = function(p84)
											if not p84 then
												return false
											end

											local AbsolutePosition = p84.AbsolutePosition
											local AbsoluteSize = p84.AbsoluteSize
											local guiInset = spilled.GuiService:GetGuiInset()
											local v741 = AbsolutePosition.X + AbsoluteSize.X / 2
											local v742 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

											spilled.VirtualInputManager:SendMouseMoveEvent(v741, v742, game)
											task.wait(0.05)
											spilled.VirtualInputManager:SendMouseButtonEvent(v741, v742, 0, true, game, 0)
											task.wait(0.05)
											spilled.VirtualInputManager:SendMouseButtonEvent(v741, v742, 0, false, game, 0)

											return true
										end
										task.spawn(function()
											local Chests = spilled.Interface:WaitForChild("Chests")
											local Free = Chests:WaitForChild("Free")
											local Finish = Chests:WaitForChild("Finish")

											while true do
												if u733 then
													if isActuallyVisible(Finish) then
														if canClick(Free) then
															clickButton(Free)
															task.wait(7 + math.random(0.5, 1))
														end

														if canClick(Finish) then
															clickButton(Finish)
															task.wait(2)
														end

														while isActuallyVisible(Finish) do
															task.wait(1)
														end

														continue
													end
												end

												task.wait(1)
											end
										end)
										task.spawn(function()
											local Chests = spilled.Interface:WaitForChild("Chests")
											local Premium = Chests:WaitForChild("Premium")
											local Finish = Chests:WaitForChild("Finish")

											while true do
												if u734 and isActuallyVisible(Finish) then
													if canClick(Premium) then
														clickButton(Premium)
														task.wait(7 + math.random(0.5, 1))
													end

													if canClick(Finish) then
														clickButton(Finish)
														task.wait(2)
													end

													while isActuallyVisible(Finish) do
														task.wait(1)
													end
												else
													task.wait(1)
												end
											end
										end)
										spilled.t2.Raids:AddToggle("AutoPremiumChest", {
											Title = "Start Premium Chest",
											Default = spilled.t1.AutoPremiumChest or false,
											Callback = function(p85)
												u734 = p85
												spilled.t1.AutoPremiumChest = p85
												SaveSettings()
											end
										})
										spilled.t2.Raids:AddToggle("AutoFreeChest", {
											Title = "Start Free Chest",
											Default = spilled.t1.AutoFreeChest or false,
											Callback = function(p86)
												u733 = p86
												spilled.t1.AutoFreeChest = p86
												SaveSettings()
											end
										})
									end

									do
										local u749 = false

										findButton = function(p87, p88)
											if p87 then
												searchRecursive = function(p89)
													if p89.Name == p88 and p89:IsA("GuiButton") then
														return p89
													end

													local v750, v751, v752 = pairs(p89:GetChildren())
													local v753

													repeat
														local v754 = table.pack(v750(v751, v752))

														if not v754[1] then
															return nil
														end

														v752 = v754[1]
														v753 = searchRecursive(v754[2])
													until v753

													return v753
												end

												return searchRecursive(p87)
											end

											return nil
										end
										findButtonByText = function(p90, p91)
											if p90 then
												searchRecursive = function(p92)
													if p92:IsA("GuiButton") or p92:IsA("TextButton") then
														local Text = p92:FindFirstChild("Text") or p92.Text

														if Text and string.find(string.lower(tostring(Text)), string.lower(p91)) then
															return p92
														end
													end

													local v756, v757, v758 = pairs(p92:GetChildren())
													local v759

													repeat
														local v760 = table.pack(v756(v757, v758))

														if not v760[1] then
															return nil
														end

														v758 = v760[1]
														v759 = searchRecursive(v760[2])
													until v759

													return v759
												end

												return searchRecursive(p90)
											end

											return nil
										end
										task.spawn(function()
											local Interface = spilled.PlayerGui:WaitForChild("Interface", 10)

											if not Interface then
												return
											end

											local v762
											local v763, v764, v765 = pairs({
												"Customisation.Family.Buttons_2.Roll",
												"Roll",
												"RollButton"
											})
											local exitTo
											local v767

											repeat
												local v768 = table.pack(v763(v764, v765))

												if not v768[1] then
													exitTo = 1

													break
												end

												v765 = v768[1]

												local v769 = string.split(v768[2], ".")

												v767 = Interface

												local v770, v771, v772 = pairs(v769)

												while true do
													local v773 = table.pack(v770(v771, v772))

													if not v773[1] then
														break
													end

													local v774 = v773[2]

													v772 = v773[1]
													v767 = v767 and v767:FindFirstChild(v774)
												end
											until v767

											if exitTo == 1 then
												local v775 = findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

												if v775 then
													while true do
														if u749 then
															if not canClick(v775) or not isActuallyVisible(v775) then
																task.wait(1)

																continue
															end

															clickButton(v775)
															task.wait(0.2 + math.random(0.1, 0.3))
														else
															task.wait(1)
														end
													end
												end
											else
												local exitTo2

												repeat
													if v767:IsA("GuiButton") then
														v762 = v767

														break
													end

													exitTo2 = nil

													while true do
														local v777 = table.pack(v763(v764, v765))

														if not v777[1] then
															break
														end

														v765 = v777[1]

														local v778 = string.split(v777[2], ".")

														v767 = Interface

														local v779, v780, v781 = pairs(v778)

														while true do
															local v782 = table.pack(v779(v780, v781))

															if not v782[1] then
																break
															end

															local v783 = v782[2]

															v781 = v782[1]
															v767 = v767 and v767:FindFirstChild(v783)
														end

														if v767 then
															exitTo2 = 1

															break
														end
													end
												until exitTo2 ~= 1

												v762 = v762 or findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

												if v762 then
													while true do
														if u749 then
															if not canClick(v762) or not isActuallyVisible(v762) then
																task.wait(1)

																continue
															end

															clickButton(v762)
															task.wait(0.2 + math.random(0.1, 0.3))
														else
															task.wait(1)
														end
													end
												end
											end
										end)

										if game.PlaceId == 13379208636 then
											spilled.t2.MainMenu:AddToggle("AutoRollToggle", {
												Title = "Auto Roll",
												Default = spilled.t1.AutoRoll or false,
												Callback = function(p93)
													u749 = p93
													spilled.t1.AutoRoll = p93
													SaveSettings()
												end
											})
										end
									end

									getgenv().selectedMap = "Shiganshina"
									getgenv().selectedDifficulty = "Hard"
									getgenv().selectedObjective = "Skirmish"
									spilled.t52 = {}
									spilled.t2.Missions:AddDropdown("MapDropdown", {
										Title = "Select Map",
										Values = {
											"Shiganshina",
											"Trost",
											"Outskirts",
											"Giant Forest",
											"Utgard",
											"Loading Docks",
											"Stohess"
										},
										Multi = false,
										Default = spilled.t1.SelectedMap or "Shiganshina",
										Callback = function(p94)
											getgenv().selectedMap = p94
											spilled.t1.SelectedMap = p94
											SaveSettings()
										end
									})
									spilled.t2.Missions:AddDropdown("DifficultyDropdown", {
										Title = "Select Difficulty",
										Values = {
											"Easy",
											"Normal",
											"Hard",
											"Severe",
											"Aberrant"
										},
										Multi = false,
										Default = spilled.t1.SelectedDifficulty or "Hard",
										Callback = function(p95)
											getgenv().selectedDifficulty = p95
											spilled.t1.SelectedDifficulty = p95
											SaveSettings()
										end
									})
									spilled.t2.Missions:AddDropdown("ObjectiveDropdown", {
										Title = "Select Objective",
										Values = {
											"Skirmish",
											"Breach",
											"Protect",
											"Escort",
											"Defend",
											"Stall",
											"Guard",
											"Random"
										},
										Multi = false,
										Default = spilled.t1.SelectedObjective or "Skirmish",
										Callback = function(p96)
											getgenv().selectedObjective = p96
											spilled.t1.SelectedObjective = p96
											SaveSettings()
										end
									})
									spilled.t53 = {}
									spilled.s32 = "No Perks"
									spilled.t53[1] = spilled.s32
									spilled.t53[2] = "No Skills"
									spilled.t53[3] = "No Talents"
									spilled.t53[4] = "Nightmare"
									spilled.t53[5] = "Oddball"
									spilled.t53[6] = "Injury Prone"
									spilled.t53[7] = "Chronic Injuries"
									spilled.t53[8] = "Fog"
									spilled.t53[9] = "Glass Cannon"
									spilled.t53[10] = "Time Trial"
									spilled.t53[11] = "Boring"
									spilled.t53[12] = "Simple"
									spilled.Missions = spilled.t2.Missions
									spilled.r91_4 = spilled.Missions
									spilled.AddDropdown = spilled.Missions.AddDropdown
									spilled.s33 = "ModifierDropdown"
									spilled.t54 = {
										Title = "Modifiers",
										Description = "Select mission modifiers",
										Values = spilled.t53,
										Multi = true
									}
									spilled.SelectedModifiers = spilled.t1.SelectedModifiers or {}
									spilled.t54.Default = spilled.SelectedModifiers
									spilled.t54.Callback = function(p97)
										local v784, v785, v786 = ipairs(spilled.t53)

										while true do
											local v787 = table.pack(v784(v785, v786))

											if not v787[1] then
												break
											end

											local v788 = v787[2]

											v786 = v787[1]

											if v788 ~= "None" then
												spilled.t52[v788] = false
											end
										end

										if table.find(p97, "None") then
											spilled.t52 = {}
											spilled.t1.SelectedModifiers = {}
											SaveSettings()

											if spilled.v19 then
												spilled.lib:Notify({
													Title = "Modifiers Updated",
													Content = "Selected: None",
													Duration = 3
												})
											end

											return
										end

										local v789, v790, v791 = ipairs(p97)

										while true do
											local v792 = table.pack(v789(v790, v791))

											if not v792[1] then
												break
											end

											local v793 = v792[2]

											v791 = v792[1]
											spilled.t52[v793] = true
										end

										spilled.t1.SelectedModifiers = p97
										SaveSettings()

										if spilled.v19 then
											spilled.lib:Notify({
												Title = "Modifiers Updated",
												Content = "Selected: " .. table.concat(p97, ", "),
												Duration = 3
											})
										end
									end
									spilled.AddDropdown(spilled.r91_4, spilled.s33, spilled.t54)
									spilled.t2.Missions:AddButton({
										Title = "Start Mission (Lobby)",
										Callback = function()
											if not spilled.ReplicatedStorage:FindFirstChild("Missions") then
												return
											end

											spilled.GET:InvokeServer("Missions", "Open")
											task.wait(1.5)

											local t55 = {}
											local v795, v796, v797 = ipairs(spilled.t53)
											local v798 = v795
											local v799 = v796
											local v800 = v797

											while true do
												local v801 = table.pack(v798(v799, v800))

												if not v801[1] then
													break
												end

												local v802 = v801[2]

												v800 = v801[1]

												if spilled.t52[v802] then
													table.insert(t55, v802)
												end
											end

											spilled.v11:FireServer("S_Missions", "Create", {
												Name = getgenv().selectedMap,
												Difficulty = getgenv().selectedDifficulty,
												Type = "Missions",
												Objective = getgenv().selectedObjective
											})

											local v803 = false
											local n13 = 0
											local v805

											while n13 < 10 do
												local v806, v807, v808 = pairs(spilled.ReplicatedStorage.Missions:GetChildren())

												while true do
													local v809 = table.pack(v806(v807, v808))

													if not v809[1] then
														break
													end

													local v810 = v809[2]

													v808 = v809[1]

													local Leader = v810:FindFirstChild("Leader")

													if Leader and Leader.Value == spilled.LocalPlayer.Name then
														v805 = v810
														v803 = true

														break
													end
												end

												if v803 then
													break
												end

												task.wait(1)
												n13 += 1
											end

											if v803 and v805 then
												local v812, v813, v814 = ipairs(t55)
												local v815 = table.pack(v812(v813, v814))

												if not v815[1] then
													task.wait(1)
													spilled.v11:FireServer("S_Missions", "Start")

													return
												end

												local v816 = v815[1]

												spilled.GET:InvokeServer("S_Missions", "Modify", v815[2])

												local task_ = task

												while true do
													task_.wait(0.1)

													local v818 = table.pack(v812(v813, v816))

													if not v818[1] then
														break
													end

													v816 = v818[1]
													spilled.GET:InvokeServer("S_Missions", "Modify", v818[2])
													task_ = task
												end

												task.wait(1)
												spilled.v11:FireServer("S_Missions", "Start")
											end
										end
									})
									spilled.v819 = false
									spilled.v820 = false
									countAliveTitans = function()
										local Titans3 = workspace:FindFirstChild("Titans")

										if not Titans3 then
											return 0
										end

										local n14 = 0
										local v821, v822, v823 = ipairs(Titans3:GetChildren())

										while true do
											local v824 = table.pack(v821(v822, v823))

											if not v824[1] then
												break
											end

											v823 = v824[1]

											local Humanoid = (v824[2]):FindFirstChild("Humanoid")

											if Humanoid and Humanoid.Health > 0 then
												n14 += 1
											end
										end

										return n14
									end
									enableAutoFeatures = function()
										if not spilled.v18 then
											spilled.v18 = true
											spilled.s1 = "Gliding"
											task.spawn(killFromAbove)
										end

										spilled.v20 = true

										if spilled.Gradient then
											spilled.v820 = true
											task.spawn(improvedAutoReload)
										end
									end
									disableAutoFeatures = function()
										spilled.v18 = false
										spilled.v20 = false
										spilled.v820 = false
									end
									autoCompleteMissionLoop = function()
										while spilled.v819 do
											if countAliveTitans() == 0 then
												if spilled.v19 then
													spilled.lib:Notify({
														Title = "Mission Automation",
														Content = "All titans eliminated!",
														Duration = 3
													})
												end

												disableAutoFeatures()

												break
											end

											enableAutoFeatures()
											task.wait(math.random(120, 180) / 100)
										end
									end
									spilled.Missions2 = spilled.t2.Missions
									spilled.r93_3 = spilled.Missions2
									spilled.AddToggle5 = spilled.Missions2.AddToggle
									spilled.s34 = "AutoCompleteMission"
									spilled.t56 = {
										Title = "Start Complete Mission"
									}
									spilled.AutoCompleteMission = spilled.t1.AutoCompleteMission or false
									spilled.t56.Default = spilled.AutoCompleteMission
									spilled.t56.Callback = function(p98)
										spilled.v819 = p98
										spilled.t1.AutoCompleteMission = p98
										SaveSettings()

										if p98 then
											spilled.lib:Notify({
												Title = "Warning",
												Content = "Mission automation may attract attention. Use wisely.",
												Duration = 5
											})
											task.spawn(autoCompleteMissionLoop)
										else
											disableAutoFeatures()
										end
									end
									spilled.AddToggle5(spilled.r93_3, spilled.s34, spilled.t56)
									improvedAutoReload = function()
										while spilled.v820 do
											task.wait(0.5)

											if spilled.Gradient then
												if spilled.Gradient.Offset.X <= -0.15 then
													pcall(function()
														spilled.GET:InvokeServer("Blades", "Reload")
													end)
													task.wait(1)
												end
											end
										end
									end
									handleAutoReloadToggle = function(p99)
										if not spilled.Gradient then
											return
										end

										spilled.v820 = p99
										spilled.t1.AutoReload = p99
										SaveSettings()

										if p99 then
											task.spawn(improvedAutoReload)
										end
									end
									spilled.Automation = spilled.t2.Automation
									spilled.r93_5 = spilled.Automation
									spilled.AddToggle6 = spilled.Automation.AddToggle
									spilled.s35 = "AutoReload"
									spilled.t57 = {
										Title = "Reload Blades"
									}
									spilled.AutoReload = spilled.t1.AutoReload or false
									spilled.t57.Default = spilled.AutoReload
									spilled.t57.Callback = handleAutoReloadToggle
									spilled.AddToggle6(spilled.r93_5, spilled.s35, spilled.t57)
									spilled.ok4, spilled.result4 = pcall(function()
										return spilled.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Storage", 5):WaitForChild("Skill", 5)
									end)

									if spilled.ok4 and spilled.result4 then
										spilled.r95_3 = require(spilled.result4)
									else
										spilled.r95_3 = {}
									end

									spilled.v825 = false
									spilled.t58 = {
										["14"] = {
											lastUsed = 0,
											initialDelay = 0
										},
										["23"] = {
											lastUsed = 0,
											initialDelay = 0.4
										}
									}
									spilled.v826, spilled.v827, spilled.v828 = pairs(spilled.t58)
									spilled.r98 = spilled.v826
									spilled.r99 = spilled.v827
									spilled.r100 = spilled.v828

									while true do
										local v829 = table.pack(spilled.r98(spilled.r99, spilled.r100))

										if not v829[1] then
											break
										end

										spilled.v830 = v829[1]
										spilled.v831 = v829[2]
										spilled.r100 = v829[1]
										task.spawn(function()
											task.wait(spilled.v831.initialDelay)

											while true do
												task.wait(0.1)

												if spilled.v825 then
													local now = tick()
													local v832 = typeof(spilled.r95_3) == "table"

													if v832 then
														v832 = spilled.r95_3[spilled.v830]

														if v832 and v832.Cooldown then
															if not (v832.Cooldown <= now - spilled.v831.lastUsed) then
																continue
															end

															if pcall(function()
																spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
															end) then
																spilled.v831.lastUsed = tick()
															end
														end

														continue
													end

													if v832 and v832.Cooldown then
														if not (v832.Cooldown <= now - spilled.v831.lastUsed) then
															continue
														end

														if pcall(function()
															spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
														end) then
															spilled.v831.lastUsed = tick()
														end
													end
												end
											end
										end)
									end

									spilled.Combat = spilled.t2.Combat
									spilled.r98_1 = spilled.Combat
									spilled.AddToggle7 = spilled.Combat.AddToggle
									spilled.s36 = "TitanRipper"
									spilled.t59 = {
										Title = "Titan Ripper"
									}
									spilled.TitanRipper = spilled.t1.TitanRipper or false
									spilled.t59.Default = spilled.TitanRipper
									spilled.t59.Callback = function(p100)
										spilled.v825 = p100
										spilled.t1.TitanRipper = p100
										SaveSettings()

										if p100 then
											local v833, v834, v835 = pairs(spilled.t58)

											while true do
												local v836 = table.pack(v833(v834, v835))

												if not v836[1] then
													break
												end

												local v837 = v836[2]

												v835 = v836[1]
												v837.lastUsed = 0
												v837.initialDelayDone = false
											end

											resizeNapes()
											spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
												if descendant:IsA("BasePart") and descendant.Name == "Nape" then
													task.wait(0.1)
													descendant.Size = spilled.vector3
													descendant.CFrame = descendant.CFrame
												end
											end)
										elseif spilled.connection then
											spilled.connection:Disconnect()
											spilled.connection = nil
										end
									end
									spilled.AddToggle7(spilled.r98_1, spilled.s36, spilled.t59)
									spilled.tostring = tostring
									spilled.v838 = identifyexecutor() or ""
									spilled.v839 = spilled.tostring(spilled.v838)
									spilled.v840 = ({
										Zenith = true,
										Volt = true,
										Wave = true,
										Potassium = true,
										Seliware = true,
										SirHurt = true,
										Hydrogen = "macOS",
										MacSploit = "macOS"
									})[spilled.v839]

									if spilled.v840 == "macOS" then
										spilled.lib:Notify({
											Title = "Premium Vxeze Hub",
											Content = "Paid Executor (macOS)",
											SubContent = "Executor: " .. spilled.v839,
											Duration = 5
										})
										spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

										if spilled.CustomScreenGui2 then
											spilled.CustomScreenGui2:Destroy()
										end

										spilled.ScreenGui2 = Instance.new("ScreenGui")
										spilled.ScreenGui2.Name = "CustomScreenGui"
										spilled.ScreenGui2.Parent = spilled.PlayerGui
									elseif spilled.v840 then
										spilled.lib:Notify({
											Title = "Premium Vxeze Hub",
											Content = "Paid Executor (Windows)",
											SubContent = "Executor: " .. spilled.v839,
											Duration = 5
										})
										spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

										if spilled.CustomScreenGui2 then
											spilled.CustomScreenGui2:Destroy()
										end

										spilled.ScreenGui2 = Instance.new("ScreenGui")
										spilled.ScreenGui2.Name = "CustomScreenGui"
										spilled.ScreenGui2.Parent = spilled.PlayerGui
									else
										spilled.lib:Notify({
											Title = "Premium Vxeze Hub",
											Content = "Free Executor (Windows/Mobile)",
											SubContent = "Executor: " .. spilled.v839,
											Duration = 5
										})
										spilled.CustomScreenGui3 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

										if spilled.CustomScreenGui3 then
											spilled.CustomScreenGui3:Destroy()
										end

										spilled.ScreenGui2 = Instance.new("ScreenGui")
										spilled.ScreenGui2.Name = "CustomScreenGui"
										spilled.ScreenGui2.Parent = spilled.PlayerGui
									end

									spilled.Frame2 = Instance.new("Frame")
									spilled.Frame2.Name = "BorderFrame"
									spilled.Frame2.Parent = spilled.ScreenGui2
									spilled.Frame2.Size = UDim2.new(0, 52, 0, 52)
									spilled.Frame2.Position = UDim2.new(0, 50, 0, 50)
									spilled.Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
									spilled.Frame2.BackgroundTransparency = 0
									spilled.Frame2.BorderSizePixel = 2
									spilled.Frame2.BorderColor3 = Color3.fromRGB(0, 255, 255)
									spilled.UICorner3 = Instance.new("UICorner")
									spilled.UICorner3.CornerRadius = UDim.new(1, 0)
									spilled.UICorner3.Parent = spilled.Frame2
									spilled.ImageButton2 = Instance.new("ImageButton")
									spilled.ImageButton2.Name = "CustomButton"
									spilled.ImageButton2.Parent = spilled.Frame2
									spilled.ImageButton2.Size = UDim2.new(1, -4, 1, -4)
									spilled.ImageButton2.Position = UDim2.new(0.5, 0, 0.5, 0)
									spilled.ImageButton2.AnchorPoint = Vector2.new(0.5, 0.5)
									spilled.ImageButton2.BackgroundTransparency = 1
									spilled.ImageButton2.Image = "rbxassetid://91742863926517"
									spilled.UICorner4 = Instance.new("UICorner")
									spilled.UICorner4.CornerRadius = UDim.new(1, 0)
									spilled.UICorner4.Parent = spilled.ImageButton2
									spilled.UIStroke2 = Instance.new("UIStroke")
									spilled.UIStroke2.Thickness = 2
									spilled.UIStroke2.Color = Color3.fromRGB(0, 255, 255)
									spilled.UIStroke2.Parent = spilled.Frame2
									spilled.UIStroke2.Enabled = false
									spilled.v841 = false
									game:GetService("ContentProvider"):PreloadAsync({ spilled.ImageButton2.Image }, function()
										spilled.v841 = true
									end)
									spilled.v842 = false
									spilled.Position3 = nil
									spilled.Position4 = nil
									spilled.Size2 = spilled.ImageButton2.Size
									spilled.v843 = false
									spilled.ImageButton2.InputBegan:Connect(function(input)
										if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
											spilled.v842 = true
											spilled.Position3 = input.Position
											spilled.Position4 = spilled.Frame2.Position
											spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
												Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 0.9, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 0.9)
											}):Play()
											input.Changed:Connect(function()
												if input.UserInputState == Enum.UserInputState.End then
													spilled.v842 = false

													local t60 = {
														Size = spilled.Size2
													}

													spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t60):Play()
												end
											end)
										end
									end)
									spilled.ImageButton2.InputChanged:Connect(function(input)
										if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and spilled.v842 then
											local v844 = input.Position - spilled.Position3
											local uDim2 = UDim2.new(spilled.Position4.X.Scale, spilled.Position4.X.Offset + v844.X, spilled.Position4.Y.Scale, spilled.Position4.Y.Offset + v844.Y)

											spilled.TweenService:Create(spilled.Frame2, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
												Position = uDim2
											}):Play()
										end
									end)
									spilled.ImageButton2.MouseButton1Click:Connect(function()
										spilled.v843 = not spilled.v843
										spilled.UIStroke2.Enabled = spilled.v843

										if not spilled.v841 then
											return
										end

										if spilled.VirtualInputManager then
											task.defer(function()
												spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
												spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
											end)
										end
									end)
									spilled.ImageButton2.MouseEnter:Connect(function()
										spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
											Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 1.1, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 1.1)
										}):Play()
									end)
									spilled.ImageButton2.MouseLeave:Connect(function()
										local t61 = {
											Size = spilled.Size2
										}

										spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t61):Play()
									end)
									spilled.v845 = nil
									spilled.v846 = false
									spilled.s30 = ""
									spilled.v531 = false
									formatWithCommas = function(p101)
										local v847 = tonumber(p101)

										if not v847 then
											return "0"
										end

										local v848 = tostring(v847)
										local v849

										repeat
											v848, v849 = v848:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
										until v849 == 0

										return v848
									end
									spilled.t62 = {
										Serum = {
											"Attack Serum",
											"Armored Serum",
											"Female Serum"
										}
									}
									getDropQuantity = function(p102)
										local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
										local Interface = PlayerGui and PlayerGui:FindFirstChild("Interface")
										local Rewards = Interface and Interface:FindFirstChild("Rewards")
										local Main = Rewards and Rewards:FindFirstChild("Main")
										local Info = Main and Main:FindFirstChild("Info")
										local Main2 = Info and Info:FindFirstChild("Main")
										local Items = Main2 and Main2:FindFirstChild("Items")
										local n15 = 0

										if Items then
											local v850, v851, v852 = ipairs(spilled.t62[p102] or { p102 })
											local v853 = table.pack(v850(v851, v852))

											if not v853[1] then
												return tostring(n15)
											end

											local v854 = v853[2]
											local v855 = v853[1]

											while true do
												local v856, v857, v858 = ipairs(Items:GetChildren())

												while true do
													local v859 = table.pack(v856(v857, v858))

													if not v859[1] then
														break
													end

													local v860 = v859[2]

													v858 = v859[1]

													if v860.Name == v854 then
														local v861, v862, v863 = pairs(v860:GetDescendants())

														while true do
															local v864 = table.pack(v861(v862, v863))

															if not v864[1] then
																break
															end

															local v865 = v864[2]

															v863 = v864[1]

															if v865:IsA("TextLabel") then
																local match = v865.Text:match("[%d,.]+")

																if match then
																	local v866 = match:gsub(",", "")
																	local v867 = tonumber(v866)

																	if v867 then
																		n15 += v867
																	end
																end
															end
														end
													end
												end

												local v868 = table.pack(v850(v851, v855))

												if not v868[1] then
													break
												end

												v854 = v868[2]
												v855 = v868[1]
											end
										end

										return tostring(n15)
									end
									sendMissionCompleteWebhook = function()
										local v869 = getRetryButton()

										if not isActuallyVisible(v869) then
											return
										end

										local Amount = getText("Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount")

										if Amount ~= "0" then
											if Amount ~= spilled.v845 then
												spilled.v845 = Amount

												local Gold = getDropQuantity("Gold")
												local xp = getDropQuantity("XP")
												local bpXp = getDropQuantity("BP_XP")
												local Gems = getDropQuantity("Gems")
												local Serum = getDropQuantity("Serum")
												local Scarf = getDropQuantity("Scarf")
												local Common_Perk = getDropQuantity("Common_Perk")
												local Rare_Perk = getDropQuantity("Rare_Perk")
												local Epic_Perk = getDropQuantity("Epic_Perk")
												local Legendary_Perk = getDropQuantity("Legendary_Perk")
												local Prestige_Scroll = getDropQuantity("Prestige_Scroll")
												local Secret_Perk = getDropQuantity("Secret_Perk")
												local Amount2 = getText("Interface.Rewards.Main.Info.Main.Stats.Damage_Dealt.Amount")
												local Amount3 = getText("Interface.Rewards.Main.Info.Main.Stats.Titans_Killed.Amount")
												local Amount4 = getText("Interface.Rewards.Main.Info.Main.Stats.Critical_Hits.Amount")
												local sentAt = os.date("%d-%b-%Y %I:%M %p")
												local t63 = {
													title = "Mission Completed! | Vxeze Hub",
													thumbnail = {
														url = "https://cdn.discordapp.com/attachments/1267902834121379851/1421078917464461352/IMG_1745.gif?ex=69467860&is=694526e0&hm=18fcc4bfff963669954d819f0e7100d023455484db51e318295df428514ddcca&"
													},
													fields = {
														{
															name = "**User:**",
															value = spilled.LocalPlayer.Name,
															inline = false
														},
														{
															name = "**Stats:**",
															value = string.format([[%s Time Taken
%s Damage Dealt
%s Titan Kills
%s Critical Hits]], Amount, formatWithCommas(Amount2:gsub(",", "")), Amount3, Amount4),
															inline = true
														},
														{
															name = "**Rewards:**",
															value = string.format("%s Gold\n%s XP\n%s Gems", formatWithCommas(Gold), formatWithCommas(xp), formatWithCommas(Gems)),
															inline = true
														},
														{
															name = "**Drops:**",
															value = string.format([[Battle Pass XP: %s
Common Perks: %s
Rare Perks: %s
Epic Perks: %s
Legendary Perks: %s
Prestige Scroll: %s]], formatWithCommas(bpXp), formatWithCommas(Common_Perk), formatWithCommas(Rare_Perk), formatWithCommas(Epic_Perk), formatWithCommas(Legendary_Perk), formatWithCommas(Prestige_Scroll)),
															inline = true
														},
														{
															name = "**Special Rewards:**",
															value = string.format("Serum: %s\nMythical Perk: %s\nScarf: %s", formatWithCommas(Serum), formatWithCommas(Secret_Perk), formatWithCommas(Scarf)),
															inline = false
														}
													},
													footer = {
														text = "Sent at: " .. sentAt
													}
												}
												local content = (tonumber(Serum) or 0) > 0

												if not content then
													content = (tonumber(Secret_Perk) or 0) > 0
												end

												if not content then
													content = (tonumber(Scarf) or 0) > 0
												end

												local t64 = {
													content = content or nil,
													embeds = { t63 }
												}

												pcall(function()
													request({
														Url = "https://discord.com/api/webhooks/1451557055918899232/89Zgwi0P6VwsN23-zTHYuF3HtYzBl0DJ-yjCjcD7Pgsy7seF3w-xsTrktD-mymmj7jwM",
														Method = "POST",
														Headers = {
															["Content-Type"] = "application/json"
														},
														Body = spilled.v10:JSONEncode(t64)
													})
												end)

												if spilled.v846 and spilled.s30 ~= "" then
													pcall(function()
														request({
															Url = spilled.s30,
															Method = "POST",
															Headers = {
																["Content-Type"] = "application/json"
															},
															Body = spilled.v10:JSONEncode(t64)
														})
													end)
												end

												return
											end
										end
									end
									task.spawn(function()
										while true do
											sendMissionCompleteWebhook()
											task.wait(1)
										end
									end)
									spilled.Webhook2 = spilled.t2.Webhook
									spilled.r122 = spilled.Webhook2
									spilled.AddToggle8 = spilled.Webhook2.AddToggle
									spilled.s37 = "SendWebhookToggle"
									spilled.t65 = {
										Title = "Enable Webhook Notifications"
									}
									spilled.SendWebhook = spilled.t1.SendWebhook or false
									spilled.t65.Default = spilled.SendWebhook
									spilled.t65.Callback = function(p103)
										spilled.v846 = p103
										spilled.t1.SendWebhook = p103
										SaveSettings()
									end
									spilled.AddToggle8(spilled.r122, spilled.s37, spilled.t65)
									spilled.Webhook3 = spilled.t2.Webhook
									spilled.r122_6 = spilled.Webhook3
									spilled.AddToggle4 = spilled.Webhook3.AddToggle
									spilled.s31 = "DisplayUsernameToggle"
								else
									spilled.v889 = false
									spilled.t26.Default = spilled.v889
									spilled.t26.Callback = function(p104)
										spilled.v348 = p104
										spilled.t1.AutoSkipCutscene = p104
										SaveSettings()
									end
									spilled.AddToggle3(spilled.v349, spilled.s18, spilled.t26)
									spilled.v890 = false
									spilled.v891 = false
									canClick = function(p105)
										return p105 and p105.Visible and p105.AbsoluteSize.Magnitude > 10
									end
									isActuallyVisible = function(p106)
										if not p106 then
											return false
										end

										local Parent = p106

										while true do
											if not Parent then
												return p106.AbsoluteSize.Magnitude > 10
											end

											if Parent == spilled.PlayerGui then
												return p106.AbsoluteSize.Magnitude > 10
											end

											local ok, result = pcall(function()
												return Parent.Visible
											end)

											if not ok or result then
												Parent = Parent.Parent

												continue
											end

											break
										end

										return false
									end
									clickButton = function(p107)
										if not p107 then
											return false
										end

										local AbsolutePosition = p107.AbsolutePosition
										local AbsoluteSize = p107.AbsoluteSize
										local guiInset = spilled.GuiService:GetGuiInset()
										local v896 = AbsolutePosition.X + AbsoluteSize.X / 2
										local v897 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

										spilled.VirtualInputManager:SendMouseMoveEvent(v896, v897, game)
										task.wait(0.05)
										spilled.VirtualInputManager:SendMouseButtonEvent(v896, v897, 0, true, game, 0)
										task.wait(0.05)
										spilled.VirtualInputManager:SendMouseButtonEvent(v896, v897, 0, false, game, 0)

										return true
									end
									task.spawn(function()
										local Chests = spilled.Interface:WaitForChild("Chests")
										local Free = Chests:WaitForChild("Free")
										local Finish = Chests:WaitForChild("Finish")

										while true do
											if spilled.v890 then
												if isActuallyVisible(Finish) then
													if canClick(Free) then
														clickButton(Free)
														task.wait(7 + math.random(0.5, 1))
													end

													if canClick(Finish) then
														clickButton(Finish)
														task.wait(2)
													end

													while isActuallyVisible(Finish) do
														task.wait(1)
													end

													continue
												end
											end

											task.wait(1)
										end
									end)
									task.spawn(function()
										local Chests = spilled.Interface:WaitForChild("Chests")
										local Premium = Chests:WaitForChild("Premium")
										local Finish = Chests:WaitForChild("Finish")

										while true do
											if spilled.v891 and isActuallyVisible(Finish) then
												if canClick(Premium) then
													clickButton(Premium)
													task.wait(7 + math.random(0.5, 1))
												end

												if canClick(Finish) then
													clickButton(Finish)
													task.wait(2)
												end

												while isActuallyVisible(Finish) do
													task.wait(1)
												end
											else
												task.wait(1)
											end
										end
									end)
									spilled.Raids = spilled.t2.Raids
									spilled.r85_6 = spilled.Raids
									spilled.AddToggle9 = spilled.Raids.AddToggle
									spilled.s38 = "AutoPremiumChest"
									spilled.t66 = {
										Title = "Start Premium Chest"
									}
									spilled.AutoPremiumChest = spilled.t1.AutoPremiumChest or false
									spilled.t66.Default = spilled.AutoPremiumChest
									spilled.t66.Callback = function(p108)
										spilled.v891 = p108
										spilled.t1.AutoPremiumChest = p108
										SaveSettings()
									end
									spilled.AddToggle9(spilled.r85_6, spilled.s38, spilled.t66)
									spilled.Raids2 = spilled.t2.Raids
									spilled.r85_8 = spilled.Raids2
									spilled.AddToggle10 = spilled.Raids2.AddToggle
									spilled.s39 = "AutoFreeChest"
									spilled.t67 = {
										Title = "Start Free Chest"
									}
									spilled.AutoFreeChest = spilled.t1.AutoFreeChest or false
									spilled.t67.Default = spilled.AutoFreeChest
									spilled.t67.Callback = function(p109)
										spilled.v890 = p109
										spilled.t1.AutoFreeChest = p109
										SaveSettings()
									end
									spilled.AddToggle10(spilled.r85_8, spilled.s39, spilled.t67)
									spilled.v903 = false
									findButton = function(p110, p111)
										if p110 then
											searchRecursive = function(p112)
												if p112.Name == p111 and p112:IsA("GuiButton") then
													return p112
												end

												local v904, v905, v906 = pairs(p112:GetChildren())
												local v907

												repeat
													local v908 = table.pack(v904(v905, v906))

													if not v908[1] then
														return nil
													end

													v906 = v908[1]
													v907 = searchRecursive(v908[2])
												until v907

												return v907
											end

											return searchRecursive(p110)
										end

										return nil
									end
									findButtonByText = function(p113, p114)
										if p113 then
											searchRecursive = function(p115)
												if p115:IsA("GuiButton") or p115:IsA("TextButton") then
													local Text = p115:FindFirstChild("Text") or p115.Text

													if Text and string.find(string.lower(tostring(Text)), string.lower(p114)) then
														return p115
													end
												end

												local v910, v911, v912 = pairs(p115:GetChildren())
												local v913

												repeat
													local v914 = table.pack(v910(v911, v912))

													if not v914[1] then
														return nil
													end

													v912 = v914[1]
													v913 = searchRecursive(v914[2])
												until v913

												return v913
											end

											return searchRecursive(p113)
										end

										return nil
									end
									task.spawn(function()
										local Interface = spilled.PlayerGui:WaitForChild("Interface", 10)

										if not Interface then
											return
										end

										local v916
										local v917, v918, v919 = pairs({
											"Customisation.Family.Buttons_2.Roll",
											"Roll",
											"RollButton"
										})
										local exitTo
										local v921

										repeat
											local v922 = table.pack(v917(v918, v919))

											if not v922[1] then
												exitTo = 1

												break
											end

											v919 = v922[1]

											local v923 = string.split(v922[2], ".")

											v921 = Interface

											local v924, v925, v926 = pairs(v923)

											while true do
												local v927 = table.pack(v924(v925, v926))

												if not v927[1] then
													break
												end

												local v928 = v927[2]

												v926 = v927[1]
												v921 = v921 and v921:FindFirstChild(v928)
											end
										until v921

										if exitTo == 1 then
											local v929 = findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

											if v929 then
												while true do
													if spilled.v903 then
														if not canClick(v929) or not isActuallyVisible(v929) then
															task.wait(1)

															continue
														end

														clickButton(v929)
														task.wait(0.2 + math.random(0.1, 0.3))
													else
														task.wait(1)
													end
												end
											end
										else
											local exitTo2

											repeat
												if v921:IsA("GuiButton") then
													v916 = v921

													break
												end

												exitTo2 = nil

												while true do
													local v931 = table.pack(v917(v918, v919))

													if not v931[1] then
														break
													end

													v919 = v931[1]

													local v932 = string.split(v931[2], ".")

													v921 = Interface

													local v933, v934, v935 = pairs(v932)

													while true do
														local v936 = table.pack(v933(v934, v935))

														if not v936[1] then
															break
														end

														local v937 = v936[2]

														v935 = v936[1]
														v921 = v921 and v921:FindFirstChild(v937)
													end

													if v921 then
														exitTo2 = 1

														break
													end
												end
											until exitTo2 ~= 1

											v916 = v916 or findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

											if v916 then
												while true do
													if spilled.v903 then
														if not canClick(v916) or not isActuallyVisible(v916) then
															task.wait(1)

															continue
														end

														clickButton(v916)
														task.wait(0.2 + math.random(0.1, 0.3))
													else
														task.wait(1)
													end
												end
											end
										end
									end)

									if game.PlaceId == 13379208636 then
										MainMenu = spilled.t2.MainMenu
										v153 = MainMenu
										AddToggle = MainMenu.AddToggle
										s4 = "AutoRollToggle"
										t11 = {
											Title = "Auto Roll"
										}
										AutoRoll = spilled.t1.AutoRoll or false
										t11.Default = AutoRoll
										t11.Callback = function(p116)
											spilled.v903 = p116
											spilled.t1.AutoRoll = p116
											SaveSettings()
										end
										AddToggle(v153, s4, t11)
									end

									getgenv().selectedMap = "Shiganshina"
									getgenv().selectedDifficulty = "Hard"
									getgenv().selectedObjective = "Skirmish"
									spilled.t52 = {}
									Missions = spilled.t2.Missions
									v159 = Missions
									AddDropdown = Missions.AddDropdown
									s5 = "MapDropdown"
									t12 = {
										Title = "Select Map",
										Values = {
											"Shiganshina",
											"Trost",
											"Outskirts",
											"Giant Forest",
											"Utgard",
											"Loading Docks",
											"Stohess"
										},
										Multi = false
									}
									SelectedMap = spilled.t1.SelectedMap or "Shiganshina"
									t12.Default = SelectedMap
									t12.Callback = function(p117)
										getgenv().selectedMap = p117
										spilled.t1.SelectedMap = p117
										SaveSettings()
									end
									AddDropdown(v159, s5, t12)
									Missions2 = spilled.t2.Missions
									v165 = Missions2
									AddDropdown2 = Missions2.AddDropdown
									s6 = "DifficultyDropdown"
									t13 = {
										Title = "Select Difficulty",
										Values = {
											"Easy",
											"Normal",
											"Hard",
											"Severe",
											"Aberrant"
										},
										Multi = false
									}
									spilled.SelectedDifficulty = spilled.t1.SelectedDifficulty or "Hard"
									t13.Default = spilled.SelectedDifficulty
									t13.Callback = function(p118)
										getgenv().selectedDifficulty = p118
										spilled.t1.SelectedDifficulty = p118
										SaveSettings()
									end
									AddDropdown2(v165, s6, t13)
									Missions3 = spilled.t2.Missions
									v170 = Missions3
									AddDropdown3 = Missions3.AddDropdown
									s7 = "ObjectiveDropdown"
									spilled.t68 = {
										Title = "Select Objective",
										Values = {
											"Skirmish",
											"Breach",
											"Protect",
											"Escort",
											"Defend",
											"Stall",
											"Guard",
											"Random"
										},
										Multi = false
									}
									spilled.SelectedObjective = spilled.t1.SelectedObjective or "Skirmish"
									spilled.t68.Default = spilled.SelectedObjective
									spilled.t68.Callback = function(p119)
										getgenv().selectedObjective = p119
										spilled.t1.SelectedObjective = p119
										SaveSettings()
									end
									AddDropdown3(v170, s7, spilled.t68)
									spilled.t53 = {}
									spilled.s32 = "No Perks"
									spilled.t53[1] = spilled.s32
									spilled.t53[2] = "No Skills"
									spilled.t53[3] = "No Talents"
									spilled.t53[4] = "Nightmare"
									spilled.t53[5] = "Oddball"
									spilled.t53[6] = "Injury Prone"
									spilled.t53[7] = "Chronic Injuries"
									spilled.t53[8] = "Fog"
									spilled.t53[9] = "Glass Cannon"
									spilled.t53[10] = "Time Trial"
									spilled.t53[11] = "Boring"
									spilled.t53[12] = "Simple"
									spilled.Missions = spilled.t2.Missions
									spilled.r91_4 = spilled.Missions
									spilled.AddDropdown = spilled.Missions.AddDropdown
									spilled.s33 = "ModifierDropdown"
									spilled.t54 = {
										Title = "Modifiers",
										Description = "Select mission modifiers",
										Values = spilled.t53,
										Multi = true
									}
									spilled.SelectedModifiers = spilled.t1.SelectedModifiers or {}
									spilled.t54.Default = spilled.SelectedModifiers
									spilled.t54.Callback = function(p120)
										local v938, v939, v940 = ipairs(spilled.t53)

										while true do
											local v941 = table.pack(v938(v939, v940))

											if not v941[1] then
												break
											end

											local v942 = v941[2]

											v940 = v941[1]

											if v942 ~= "None" then
												spilled.t52[v942] = false
											end
										end

										if table.find(p120, "None") then
											spilled.t52 = {}
											spilled.t1.SelectedModifiers = {}
											SaveSettings()

											if spilled.v19 then
												spilled.lib:Notify({
													Title = "Modifiers Updated",
													Content = "Selected: None",
													Duration = 3
												})
											end

											return
										end

										local v943, v944, v945 = ipairs(p120)

										while true do
											local v946 = table.pack(v943(v944, v945))

											if not v946[1] then
												break
											end

											local v947 = v946[2]

											v945 = v946[1]
											spilled.t52[v947] = true
										end

										spilled.t1.SelectedModifiers = p120
										SaveSettings()

										if spilled.v19 then
											spilled.lib:Notify({
												Title = "Modifiers Updated",
												Content = "Selected: " .. table.concat(p120, ", "),
												Duration = 3
											})
										end
									end
									spilled.AddDropdown(spilled.r91_4, spilled.s33, spilled.t54)
									spilled.t2.Missions:AddButton({
										Title = "Start Mission (Lobby)",
										Callback = function()
											if not spilled.ReplicatedStorage:FindFirstChild("Missions") then
												return
											end

											spilled.GET:InvokeServer("Missions", "Open")
											task.wait(1.5)

											local t69 = {}
											local v949, v950, v951 = ipairs(spilled.t53)
											local v952 = v949
											local v953 = v950
											local v954 = v951

											while true do
												local v955 = table.pack(v952(v953, v954))

												if not v955[1] then
													break
												end

												local v956 = v955[2]

												v954 = v955[1]

												if spilled.t52[v956] then
													table.insert(t69, v956)
												end
											end

											spilled.v11:FireServer("S_Missions", "Create", {
												Name = getgenv().selectedMap,
												Difficulty = getgenv().selectedDifficulty,
												Type = "Missions",
												Objective = getgenv().selectedObjective
											})

											local v957 = false
											local n16 = 0
											local v959

											while n16 < 10 do
												local v960, v961, v962 = pairs(spilled.ReplicatedStorage.Missions:GetChildren())

												while true do
													local v963 = table.pack(v960(v961, v962))

													if not v963[1] then
														break
													end

													local v964 = v963[2]

													v962 = v963[1]

													local Leader = v964:FindFirstChild("Leader")

													if Leader and Leader.Value == spilled.LocalPlayer.Name then
														v959 = v964
														v957 = true

														break
													end
												end

												if v957 then
													break
												end

												task.wait(1)
												n16 += 1
											end

											if v957 and v959 then
												local v966, v967, v968 = ipairs(t69)
												local v969 = table.pack(v966(v967, v968))

												if not v969[1] then
													task.wait(1)
													spilled.v11:FireServer("S_Missions", "Start")

													return
												end

												local v970 = v969[1]

												spilled.GET:InvokeServer("S_Missions", "Modify", v969[2])

												local task_ = task

												while true do
													task_.wait(0.1)

													local v972 = table.pack(v966(v967, v970))

													if not v972[1] then
														break
													end

													v970 = v972[1]
													spilled.GET:InvokeServer("S_Missions", "Modify", v972[2])
													task_ = task
												end

												task.wait(1)
												spilled.v11:FireServer("S_Missions", "Start")
											end
										end
									})
									spilled.v819 = false
									spilled.v820 = false
									countAliveTitans = function()
										local Titans3 = workspace:FindFirstChild("Titans")

										if not Titans3 then
											return 0
										end

										local n17 = 0
										local v975, v976, v977 = ipairs(Titans3:GetChildren())

										while true do
											local v978 = table.pack(v975(v976, v977))

											if not v978[1] then
												break
											end

											v977 = v978[1]

											local Humanoid = (v978[2]):FindFirstChild("Humanoid")

											if Humanoid and Humanoid.Health > 0 then
												n17 += 1
											end
										end

										return n17
									end
									enableAutoFeatures = function()
										if not spilled.v18 then
											spilled.v18 = true
											spilled.s1 = "Gliding"
											task.spawn(killFromAbove)
										end

										spilled.v20 = true

										if spilled.Gradient then
											spilled.v820 = true
											task.spawn(improvedAutoReload)
										end
									end
									disableAutoFeatures = function()
										spilled.v18 = false
										spilled.v20 = false
										spilled.v820 = false
									end
									autoCompleteMissionLoop = function()
										while spilled.v819 do
											if countAliveTitans() == 0 then
												if spilled.v19 then
													spilled.lib:Notify({
														Title = "Mission Automation",
														Content = "All titans eliminated!",
														Duration = 3
													})
												end

												disableAutoFeatures()

												break
											end

											enableAutoFeatures()
											task.wait(math.random(120, 180) / 100)
										end
									end
									spilled.Missions2 = spilled.t2.Missions
									spilled.r93_3 = spilled.Missions2
									spilled.AddToggle5 = spilled.Missions2.AddToggle
									spilled.s34 = "AutoCompleteMission"
									spilled.t56 = {
										Title = "Start Complete Mission"
									}
									spilled.AutoCompleteMission = spilled.t1.AutoCompleteMission or false
									spilled.t56.Default = spilled.AutoCompleteMission
									spilled.t56.Callback = function(p121)
										spilled.v819 = p121
										spilled.t1.AutoCompleteMission = p121
										SaveSettings()

										if p121 then
											spilled.lib:Notify({
												Title = "Warning",
												Content = "Mission automation may attract attention. Use wisely.",
												Duration = 5
											})
											task.spawn(autoCompleteMissionLoop)
										else
											disableAutoFeatures()
										end
									end
									spilled.AddToggle5(spilled.r93_3, spilled.s34, spilled.t56)
									improvedAutoReload = function()
										while spilled.v820 do
											task.wait(0.5)

											if spilled.Gradient then
												if spilled.Gradient.Offset.X <= -0.15 then
													pcall(function()
														spilled.GET:InvokeServer("Blades", "Reload")
													end)
													task.wait(1)
												end
											end
										end
									end
									handleAutoReloadToggle = function(p122)
										if not spilled.Gradient then
											return
										end

										spilled.v820 = p122
										spilled.t1.AutoReload = p122
										SaveSettings()

										if p122 then
											task.spawn(improvedAutoReload)
										end
									end
									spilled.Automation = spilled.t2.Automation
									spilled.r93_5 = spilled.Automation
									spilled.AddToggle6 = spilled.Automation.AddToggle
									spilled.s35 = "AutoReload"
									spilled.t57 = {
										Title = "Reload Blades"
									}
									spilled.AutoReload = spilled.t1.AutoReload or false
									spilled.t57.Default = spilled.AutoReload
									spilled.t57.Callback = handleAutoReloadToggle
									spilled.AddToggle6(spilled.r93_5, spilled.s35, spilled.t57)
									spilled.ok4, spilled.result4 = pcall(function()
										return spilled.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Storage", 5):WaitForChild("Skill", 5)
									end)

									if spilled.ok4 and spilled.result4 then
										spilled.r95_3 = require(spilled.result4)
									else
										spilled.r95_3 = {}
									end

									spilled.v825 = false
									spilled.t58 = {
										["14"] = {
											lastUsed = 0,
											initialDelay = 0
										},
										["23"] = {
											lastUsed = 0,
											initialDelay = 0.4
										}
									}
									spilled.v826, spilled.v827, spilled.v828 = pairs(spilled.t58)
									spilled.r98 = spilled.v826
									spilled.r99 = spilled.v827
									spilled.r100 = spilled.v828

									while true do
										local v980 = table.pack(spilled.r98(spilled.r99, spilled.r100))

										if not v980[1] then
											break
										end

										spilled.v830 = v980[1]
										spilled.v831 = v980[2]
										spilled.r100 = v980[1]
										task.spawn(function()
											task.wait(spilled.v831.initialDelay)

											while true do
												task.wait(0.1)

												if spilled.v825 then
													local now = tick()
													local v982 = typeof(spilled.r95_3) == "table"

													if v982 then
														v982 = spilled.r95_3[spilled.v830]

														if v982 and v982.Cooldown then
															if not (v982.Cooldown <= now - spilled.v831.lastUsed) then
																continue
															end

															if pcall(function()
																spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
															end) then
																spilled.v831.lastUsed = tick()
															end
														end

														continue
													end

													if v982 and v982.Cooldown then
														if not (v982.Cooldown <= now - spilled.v831.lastUsed) then
															continue
														end

														if pcall(function()
															spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
														end) then
															spilled.v831.lastUsed = tick()
														end
													end
												end
											end
										end)
									end

									spilled.Combat = spilled.t2.Combat
									spilled.r98_1 = spilled.Combat
									spilled.AddToggle7 = spilled.Combat.AddToggle
									spilled.s36 = "TitanRipper"
									spilled.t59 = {
										Title = "Titan Ripper"
									}
									spilled.TitanRipper = spilled.t1.TitanRipper or false
									spilled.t59.Default = spilled.TitanRipper
									spilled.t59.Callback = function(p123)
										spilled.v825 = p123
										spilled.t1.TitanRipper = p123
										SaveSettings()

										if p123 then
											local v983, v984, v985 = pairs(spilled.t58)

											while true do
												local v986 = table.pack(v983(v984, v985))

												if not v986[1] then
													break
												end

												local v987 = v986[2]

												v985 = v986[1]
												v987.lastUsed = 0
												v987.initialDelayDone = false
											end

											resizeNapes()
											spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
												if descendant:IsA("BasePart") and descendant.Name == "Nape" then
													task.wait(0.1)
													descendant.Size = spilled.vector3
													descendant.CFrame = descendant.CFrame
												end
											end)
										elseif spilled.connection then
											spilled.connection:Disconnect()
											spilled.connection = nil
										end
									end
									spilled.AddToggle7(spilled.r98_1, spilled.s36, spilled.t59)
									spilled.tostring = tostring
									spilled.v838 = identifyexecutor() or ""
									spilled.v839 = spilled.tostring(spilled.v838)
									spilled.v840 = ({
										Zenith = true,
										Volt = true,
										Wave = true,
										Potassium = true,
										Seliware = true,
										SirHurt = true,
										Hydrogen = "macOS",
										MacSploit = "macOS"
									})[spilled.v839]

									if spilled.v840 == "macOS" then
										spilled.lib:Notify({
											Title = "Premium Vxeze Hub",
											Content = "Paid Executor (macOS)",
											SubContent = "Executor: " .. spilled.v839,
											Duration = 5
										})
										spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

										if spilled.CustomScreenGui2 then
											spilled.CustomScreenGui2:Destroy()
										end

										spilled.ScreenGui2 = Instance.new("ScreenGui")
										spilled.ScreenGui2.Name = "CustomScreenGui"
										spilled.ScreenGui2.Parent = spilled.PlayerGui
									elseif spilled.v840 then
										spilled.lib:Notify({
											Title = "Premium Vxeze Hub",
											Content = "Paid Executor (Windows)",
											SubContent = "Executor: " .. spilled.v839,
											Duration = 5
										})
										spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

										if spilled.CustomScreenGui2 then
											spilled.CustomScreenGui2:Destroy()
										end

										spilled.ScreenGui2 = Instance.new("ScreenGui")
										spilled.ScreenGui2.Name = "CustomScreenGui"
										spilled.ScreenGui2.Parent = spilled.PlayerGui
									else
										spilled.lib:Notify({
											Title = "Premium Vxeze Hub",
											Content = "Free Executor (Windows/Mobile)",
											SubContent = "Executor: " .. spilled.v839,
											Duration = 5
										})
										spilled.CustomScreenGui3 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

										if spilled.CustomScreenGui3 then
											spilled.CustomScreenGui3:Destroy()
										end

										spilled.ScreenGui2 = Instance.new("ScreenGui")
										spilled.ScreenGui2.Name = "CustomScreenGui"
										spilled.ScreenGui2.Parent = spilled.PlayerGui
									end

									spilled.Frame2 = Instance.new("Frame")
									spilled.Frame2.Name = "BorderFrame"
									spilled.Frame2.Parent = spilled.ScreenGui2
									spilled.Frame2.Size = UDim2.new(0, 52, 0, 52)
									spilled.Frame2.Position = UDim2.new(0, 50, 0, 50)
									spilled.Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
									spilled.Frame2.BackgroundTransparency = 0
									spilled.Frame2.BorderSizePixel = 2
									spilled.Frame2.BorderColor3 = Color3.fromRGB(0, 255, 255)
									spilled.UICorner3 = Instance.new("UICorner")
									spilled.UICorner3.CornerRadius = UDim.new(1, 0)
									spilled.UICorner3.Parent = spilled.Frame2
									spilled.ImageButton2 = Instance.new("ImageButton")
									spilled.ImageButton2.Name = "CustomButton"
									spilled.ImageButton2.Parent = spilled.Frame2
									spilled.ImageButton2.Size = UDim2.new(1, -4, 1, -4)
									spilled.ImageButton2.Position = UDim2.new(0.5, 0, 0.5, 0)
									spilled.ImageButton2.AnchorPoint = Vector2.new(0.5, 0.5)
									spilled.ImageButton2.BackgroundTransparency = 1
									spilled.ImageButton2.Image = "rbxassetid://91742863926517"
									spilled.UICorner4 = Instance.new("UICorner")
									spilled.UICorner4.CornerRadius = UDim.new(1, 0)
									spilled.UICorner4.Parent = spilled.ImageButton2
									spilled.UIStroke2 = Instance.new("UIStroke")
									spilled.UIStroke2.Thickness = 2
									spilled.UIStroke2.Color = Color3.fromRGB(0, 255, 255)
									spilled.UIStroke2.Parent = spilled.Frame2
									spilled.UIStroke2.Enabled = false
									spilled.v841 = false
									game:GetService("ContentProvider"):PreloadAsync({ spilled.ImageButton2.Image }, function()
										spilled.v841 = true
									end)
									spilled.v842 = false
									spilled.Position3 = nil
									spilled.Position4 = nil
									spilled.Size2 = spilled.ImageButton2.Size
									spilled.v843 = false
									spilled.ImageButton2.InputBegan:Connect(function(input)
										if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
											spilled.v842 = true
											spilled.Position3 = input.Position
											spilled.Position4 = spilled.Frame2.Position
											spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
												Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 0.9, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 0.9)
											}):Play()
											input.Changed:Connect(function()
												if input.UserInputState == Enum.UserInputState.End then
													spilled.v842 = false

													local t70 = {
														Size = spilled.Size2
													}

													spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t70):Play()
												end
											end)
										end
									end)
									spilled.ImageButton2.InputChanged:Connect(function(input)
										if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and spilled.v842 then
											local v989 = input.Position - spilled.Position3
											local uDim2 = UDim2.new(spilled.Position4.X.Scale, spilled.Position4.X.Offset + v989.X, spilled.Position4.Y.Scale, spilled.Position4.Y.Offset + v989.Y)

											spilled.TweenService:Create(spilled.Frame2, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
												Position = uDim2
											}):Play()
										end
									end)
									spilled.ImageButton2.MouseButton1Click:Connect(function()
										spilled.v843 = not spilled.v843
										spilled.UIStroke2.Enabled = spilled.v843

										if not spilled.v841 then
											return
										end

										if spilled.VirtualInputManager then
											task.defer(function()
												spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
												spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
											end)
										end
									end)
									spilled.ImageButton2.MouseEnter:Connect(function()
										spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
											Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 1.1, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 1.1)
										}):Play()
									end)
									spilled.ImageButton2.MouseLeave:Connect(function()
										local t71 = {
											Size = spilled.Size2
										}

										spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t71):Play()
									end)
									spilled.v845 = nil
									spilled.v846 = false
									spilled.s30 = ""
									spilled.v531 = false
									formatWithCommas = function(p124)
										local v992 = tonumber(p124)

										if not v992 then
											return "0"
										end

										local v993 = tostring(v992)
										local v994

										repeat
											v993, v994 = v993:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
										until v994 == 0

										return v993
									end
									spilled.t62 = {
										Serum = {
											"Attack Serum",
											"Armored Serum",
											"Female Serum"
										}
									}
									getDropQuantity = function(p125)
										local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
										local Interface = PlayerGui and PlayerGui:FindFirstChild("Interface")
										local Rewards = Interface and Interface:FindFirstChild("Rewards")
										local Main = Rewards and Rewards:FindFirstChild("Main")
										local Info = Main and Main:FindFirstChild("Info")
										local Main2 = Info and Info:FindFirstChild("Main")
										local Items = Main2 and Main2:FindFirstChild("Items")
										local n18 = 0

										if Items then
											local v1003, v1004, v1005 = ipairs(spilled.t62[p125] or { p125 })
											local v1006 = table.pack(v1003(v1004, v1005))

											if not v1006[1] then
												return tostring(n18)
											end

											local v1007 = v1006[2]
											local v1008 = v1006[1]

											while true do
												local v1009, v1010, v1011 = ipairs(Items:GetChildren())

												while true do
													local v1012 = table.pack(v1009(v1010, v1011))

													if not v1012[1] then
														break
													end

													local v1013 = v1012[2]

													v1011 = v1012[1]

													if v1013.Name == v1007 then
														local v1014, v1015, v1016 = pairs(v1013:GetDescendants())

														while true do
															local v1017 = table.pack(v1014(v1015, v1016))

															if not v1017[1] then
																break
															end

															local v1018 = v1017[2]

															v1016 = v1017[1]

															if v1018:IsA("TextLabel") then
																local match = v1018.Text:match("[%d,.]+")

																if match then
																	local v1020 = match:gsub(",", "")
																	local v1021 = tonumber(v1020)

																	if v1021 then
																		n18 += v1021
																	end
																end
															end
														end
													end
												end

												local v1022 = table.pack(v1003(v1004, v1008))

												if not v1022[1] then
													break
												end

												v1007 = v1022[2]
												v1008 = v1022[1]
											end
										end

										return tostring(n18)
									end
									sendMissionCompleteWebhook = function()
										local v1023 = getRetryButton()

										if not isActuallyVisible(v1023) then
											return
										end

										local Amount = getText("Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount")

										if Amount ~= "0" then
											if Amount ~= spilled.v845 then
												spilled.v845 = Amount

												local Gold = getDropQuantity("Gold")
												local xp = getDropQuantity("XP")
												local bpXp = getDropQuantity("BP_XP")
												local Gems = getDropQuantity("Gems")
												local Serum = getDropQuantity("Serum")
												local Scarf = getDropQuantity("Scarf")
												local Common_Perk = getDropQuantity("Common_Perk")
												local Rare_Perk = getDropQuantity("Rare_Perk")
												local Epic_Perk = getDropQuantity("Epic_Perk")
												local Legendary_Perk = getDropQuantity("Legendary_Perk")
												local Prestige_Scroll = getDropQuantity("Prestige_Scroll")
												local Secret_Perk = getDropQuantity("Secret_Perk")
												local Amount2 = getText("Interface.Rewards.Main.Info.Main.Stats.Damage_Dealt.Amount")
												local Amount3 = getText("Interface.Rewards.Main.Info.Main.Stats.Titans_Killed.Amount")
												local Amount4 = getText("Interface.Rewards.Main.Info.Main.Stats.Critical_Hits.Amount")
												local sentAt = os.date("%d-%b-%Y %I:%M %p")
												local t72 = {
													title = "Mission Completed! | Vxeze Hub",
													thumbnail = {
														url = "https://cdn.discordapp.com/attachments/1267902834121379851/1421078917464461352/IMG_1745.gif?ex=69467860&is=694526e0&hm=18fcc4bfff963669954d819f0e7100d023455484db51e318295df428514ddcca&"
													},
													fields = {
														{
															name = "**User:**",
															value = spilled.LocalPlayer.Name,
															inline = false
														},
														{
															name = "**Stats:**",
															value = string.format([[%s Time Taken
%s Damage Dealt
%s Titan Kills
%s Critical Hits]], Amount, formatWithCommas(Amount2:gsub(",", "")), Amount3, Amount4),
															inline = true
														},
														{
															name = "**Rewards:**",
															value = string.format("%s Gold\n%s XP\n%s Gems", formatWithCommas(Gold), formatWithCommas(xp), formatWithCommas(Gems)),
															inline = true
														},
														{
															name = "**Drops:**",
															value = string.format([[Battle Pass XP: %s
Common Perks: %s
Rare Perks: %s
Epic Perks: %s
Legendary Perks: %s
Prestige Scroll: %s]], formatWithCommas(bpXp), formatWithCommas(Common_Perk), formatWithCommas(Rare_Perk), formatWithCommas(Epic_Perk), formatWithCommas(Legendary_Perk), formatWithCommas(Prestige_Scroll)),
															inline = true
														},
														{
															name = "**Special Rewards:**",
															value = string.format("Serum: %s\nMythical Perk: %s\nScarf: %s", formatWithCommas(Serum), formatWithCommas(Secret_Perk), formatWithCommas(Scarf)),
															inline = false
														}
													},
													footer = {
														text = "Sent at: " .. sentAt
													}
												}
												local content = (tonumber(Serum) or 0) > 0

												if not content then
													content = (tonumber(Secret_Perk) or 0) > 0
												end

												if not content then
													content = (tonumber(Scarf) or 0) > 0
												end

												local t73 = {
													content = content or nil,
													embeds = { t72 }
												}

												pcall(function()
													request({
														Url = "https://discord.com/api/webhooks/1451557055918899232/89Zgwi0P6VwsN23-zTHYuF3HtYzBl0DJ-yjCjcD7Pgsy7seF3w-xsTrktD-mymmj7jwM",
														Method = "POST",
														Headers = {
															["Content-Type"] = "application/json"
														},
														Body = spilled.v10:JSONEncode(t73)
													})
												end)

												if spilled.v846 and spilled.s30 ~= "" then
													pcall(function()
														request({
															Url = spilled.s30,
															Method = "POST",
															Headers = {
																["Content-Type"] = "application/json"
															},
															Body = spilled.v10:JSONEncode(t73)
														})
													end)
												end

												return
											end
										end
									end
									task.spawn(function()
										while true do
											sendMissionCompleteWebhook()
											task.wait(1)
										end
									end)
									spilled.Webhook2 = spilled.t2.Webhook
									spilled.r122 = spilled.Webhook2
									spilled.AddToggle8 = spilled.Webhook2.AddToggle
									spilled.s37 = "SendWebhookToggle"
									spilled.t65 = {
										Title = "Enable Webhook Notifications"
									}
									spilled.SendWebhook = spilled.t1.SendWebhook or false
									spilled.t65.Default = spilled.SendWebhook
									spilled.t65.Callback = function(p126)
										spilled.v846 = p126
										spilled.t1.SendWebhook = p126
										SaveSettings()
									end
									spilled.AddToggle8(spilled.r122, spilled.s37, spilled.t65)
									spilled.Webhook3 = spilled.t2.Webhook
									spilled.r122_6 = spilled.Webhook3
									spilled.AddToggle4 = spilled.Webhook3.AddToggle
									spilled.s31 = "DisplayUsernameToggle"
								end
							end
						end
					end
				else
					default = false
					spilled.t24.Default = default
					spilled.t24.Callback = function(p127)
						spilled.v245 = p127
						spilled.t1.AutoRetry = p127
						SaveSettings()
					end
					spilled.AddToggle2(spilled.v254, spilled.s17, spilled.t24)
					u174 = false
					thread = nil
					thread2 = nil
					u177 = nil
					Automation = spilled.t2.Automation
					v179 = Automation
					AddToggle2 = Automation.AddToggle
					s8 = "AutoEscape"
					t14 = {
						Title = "Auto Escape"
					}
					AutoEscape = spilled.t1.AutoEscape or false
					t14.Default = AutoEscape
					t14.Callback = function(p128)
						u174 = p128
						spilled.t1.AutoEscape = p128
						SaveSettings()

						if u174 then
							thread = task.spawn(function()
								while u174 do
									local Interface = spilled.PlayerGui:FindFirstChild("Interface")
									local Buttons = Interface and Interface:FindFirstChild("Buttons")

									if Buttons then
										local children = Buttons:GetChildren()

										if #children > 0 then
											local v1047 = children[1]

											if v1047 ~= u177 then
												u177 = v1047
												spilled.v11:FireServer("Attacks", "Slash_Escape")
											end
										else
											u177 = nil
										end
									else
										u177 = nil
									end

									task.wait(0.1)
								end
							end)
							thread2 = task.spawn(function()
								while u174 do
									local Interface = spilled.PlayerGui:FindFirstChild("Interface")
									local Buttons = Interface and Interface:FindFirstChild("Buttons")

									if Buttons then
										local v1050, v1051, v1052 = pairs(Buttons:GetChildren())

										while true do
											local v1053 = table.pack(v1050(v1051, v1052))

											if not v1053[1] then
												break
											end

											local v1054 = v1053[2]

											v1052 = v1053[1]
											v1054:Destroy()
										end
									end

									task.wait(0.1)
								end
							end)
						else
							u174 = false
							u177 = nil
						end
					end
					AddToggle2(v179, s8, t14)
					Utilities = spilled.t2.Utilities
					v185 = Utilities
					AddToggle3 = Utilities.AddToggle
					s9 = "ToggleNotifications"
					t15 = {
						Title = "Notifications"
					}
					Notifications = spilled.t1.Notifications or false
					t15.Default = Notifications
					t15.Callback = function(p129)
						spilled.v19 = p129
						spilled.t1.Notifications = p129
						SaveSettings()
					end
					AddToggle3(v185, s9, t15)
					aristo_deletemap = spilled.ReplicatedStorage:FindFirstChild("aristo_deletemap") or Instance.new("Folder")
					aristo_deletemap.Name = "aristo_deletemap"
					aristo_deletemap.Parent = spilled.ReplicatedStorage
					Utilities2 = spilled.t2.Utilities
					v192 = Utilities2
					AddToggle4 = Utilities2.AddToggle
					s10 = "DeleteMap"
					t16 = {
						Title = "Delete Map"
					}
					DeleteMap = spilled.t1.DeleteMap or false
					t16.Default = DeleteMap
					t16.Callback = function(p130)
						spilled.t1.DeleteMap = p130
						SaveSettings()

						if p130 then
							local Climbable = workspace:FindFirstChild("Climbable")

							if Climbable then
								local Folder = Instance.new("Folder")

								Folder.Name = "Climbable"
								Folder.Parent = workspace
								Climbable.Parent = aristo_deletemap
							end

							local Unclimbable = workspace:FindFirstChild("Unclimbable")

							if Unclimbable then
								local v1058, v1059, v1060 = ipairs(Unclimbable:GetChildren())

								while true do
									local v1061 = table.pack(v1058(v1059, v1060))

									if not v1061[1] then
										break
									end

									local v1062 = v1061[2]

									v1060 = v1061[1]

									local Name = v1062.Name

									if Name ~= "Reloads" and Name ~= "Objective" and Name ~= "Cutscene" and not v1062:IsA("Terrain") and (not v1062:IsA("BasePart") or not (v1062.Size.Magnitude > 100)) then
										pcall(function()
											v1062.Parent = aristo_deletemap
										end)
									end
								end

								local Objective = Unclimbable:FindFirstChild("Objective")

								if Objective then
									local Guard = Objective:FindFirstChild("Guard")

									if Guard then
										local Collider = Guard:FindFirstChild("Collider")

										if Collider and Collider:IsA("BasePart") then
											Collider.CanTouch = false
											Collider.CanCollide = false
											Collider.Transparency = 1
										end
									end
								end
							end
						else
							local v1067, v1068, v1069 = ipairs(aristo_deletemap:GetChildren())

							while true do
								local v1070 = table.pack(v1067(v1068, v1069))

								if not v1070[1] then
									break
								end

								local v1071 = v1070[2]

								v1069 = v1070[1]

								if v1071.Name == "Climbable" then
									v1071.Parent = workspace
								elseif v1071:IsA("Instance") then
									v1071.Parent = workspace:FindFirstChild("Unclimbable") or workspace
								end
							end
						end
					end
					AddToggle4(v192, s10, t16)
					u197 = false
					Utilities3 = spilled.t2.Utilities
					v199 = Utilities3
					AddToggle5 = Utilities3.AddToggle
					s11 = "FailSafe"
					t17 = {
						Title = "Fail Safe"
					}
					FailSafe = spilled.t1.FailSafe or false
					t17.Default = FailSafe
					t17.Callback = function(p131)
						u197 = p131
						spilled.t1.FailSafe = p131
						SaveSettings()

						if p131 then
							task.delay(180, function()
								if u197 then
									pcall(function()
										spilled.GET:InvokeServer("Functions", "Retry", "Add")
									end)
								end
							end)
						end
					end
					AddToggle5(v199, s11, t17)
					Utilities4 = spilled.t2.Utilities
					v205 = Utilities4
					AddToggle6 = Utilities4.AddToggle
					s12 = "AntiInjuries"
					t18 = {
						Title = "Anti Injuries"
					}
					AntiInjuries = spilled.t1.AntiInjuries or false
					t18.Default = AntiInjuries
					t18.Callback = function(p132)
						spilled.t1.AntiInjuries = p132
						SaveSettings()

						if p132 then
							local Injuries = (spilled.LocalPlayer.Character or spilled.LocalPlayer.CharacterAdded:Wait()):WaitForChild("Injuries", 10)

							if not Injuries then
								return
							end

							local v1073, v1074, v1075 = pairs(Injuries:GetChildren())

							while true do
								local v1076 = table.pack(v1073(v1074, v1075))

								if not v1076[1] then
									break
								end

								local v1077 = v1076[2]

								v1075 = v1076[1]
								v1077:Destroy()
							end

							getgenv().AntiInjuryConnection = Injuries.ChildAdded:Connect(function(child)
								task.wait()
								child:Destroy()
							end)
						elseif getgenv().AntiInjuryConnection then
							getgenv().AntiInjuryConnection:Disconnect()
							getgenv().AntiInjuryConnection = nil
						end
					end
					AddToggle6(v205, s12, t18)
					connection = nil
					Utilities5 = spilled.t2.Utilities
					v212 = Utilities5
					AddToggle7 = Utilities5.AddToggle
					s13 = "RemoveDamageText"
					t19 = {
						Title = "Remove Damage Text"
					}
					RemoveDamageText = spilled.t1.RemoveDamageText or false
					t19.Default = RemoveDamageText
					t19.Callback = function(p133)
						spilled.t1.RemoveDamageText = p133
						SaveSettings()

						if p133 then
							local v1078, v1079, v1080 = pairs(spilled.Interface:GetDescendants())

							while true do
								local v1081 = table.pack(v1078(v1079, v1080))

								if not v1081[1] then
									break
								end

								local v1082 = v1081[2]

								v1080 = v1081[1]

								if v1082:IsA("TextLabel") and v1082.Name == "Number" then
									v1082.Visible = false
								end
							end

							connection = spilled.Interface.DescendantAdded:Connect(function(descendant)
								if descendant:IsA("TextLabel") and descendant.Name == "Number" then
									descendant.Visible = false
								end
							end)
						elseif connection then
							connection:Disconnect()
							connection = nil
						end
					end
					AddToggle7(v212, s13, t19)
					spilled.t2.Utilities:AddButton({
						Title = "Return to Lobby",
						Callback = function()
							spilled.TeleportService:Teleport(14916516914, spilled.LocalPlayer)
						end
					})
					spilled.t2.Utilities:AddButton({
						Title = "Return to Main Menu",
						Callback = function()
							spilled.TeleportService:Teleport(13379208636, spilled.LocalPlayer)
						end
					})
					spilled.t2.Utilities:AddButton({
						Title = "Force Retry",
						Callback = function()
							pcall(function()
								spilled.GET:InvokeServer("Functions", "Retry", "Add")
							end)
						end
					})
					spilled.vector3 = Vector3.new(50, 50, 50)
					t20 = {}
					spilled.connection = nil
					resizeNapes = function()
						local v1083, v1084, v1085 = pairs(workspace:GetDescendants())

						while true do
							local v1086 = table.pack(v1083(v1084, v1085))

							if not v1086[1] then
								break
							end

							local v1087 = v1086[2]

							v1085 = v1086[1]

							if v1087:IsA("BasePart") and v1087.Name == "Nape" then
								if not t20[v1087] then
									t20[v1087] = v1087.Size
								end

								v1087.Size = spilled.vector3
								v1087.CFrame = v1087.CFrame
							end
						end
					end
					Visual = spilled.t2.Visual
					v219 = Visual
					AddToggle8 = Visual.AddToggle
					s14 = "NapeExtend"
					t21 = {
						Title = "Nape Extender"
					}
					NapeExtend = spilled.t1.NapeExtend or false
					t21.Default = NapeExtend
					t21.Callback = function(p134)
						spilled.t1.NapeExtend = p134
						SaveSettings()

						if p134 then
							spilled.lib:Notify({
								Title = "Warning",
								Content = "Nape Extender is highly detectable. Use with caution.",
								Duration = 5
							})
							resizeNapes()
							spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
								if descendant:IsA("BasePart") and descendant.Name == "Nape" then
									task.wait(0.1)

									if not t20[descendant] then
										t20[descendant] = descendant.Size
									end

									descendant.Size = spilled.vector3
									descendant.CFrame = descendant.CFrame
								end
							end)
						else
							if spilled.connection then
								spilled.connection:Disconnect()
								spilled.connection = nil
							end

							local v1088, v1089, v1090 = pairs(t20)

							while true do
								local v1091 = table.pack(v1088(v1089, v1090))

								if not v1091[1] then
									break
								end

								local v1092 = v1091[1]
								local v1093 = v1091[2]

								v1090 = v1091[1]

								if v1092 and v1092.Parent then
									v1092.Size = v1093
								end
							end

							t20 = {}
						end
					end
					AddToggle8(v219, s14, t21)
					u224 = false
					color3 = Color3.fromRGB(100, 100, 100)
					vector3 = Vector3.new(10, 10, 10)
					createNapeESP = function(p135)
						if not p135:FindFirstChild("NapeESP") then
							local BoxHandleAdornment = Instance.new("BoxHandleAdornment")

							BoxHandleAdornment.Name = "NapeESP"
							BoxHandleAdornment.Adornee = p135
							BoxHandleAdornment.AlwaysOnTop = true
							BoxHandleAdornment.ZIndex = 5
							BoxHandleAdornment.Size = vector3
							BoxHandleAdornment.Transparency = 0.5
							BoxHandleAdornment.Color3 = color3
							BoxHandleAdornment.Parent = p135
						end
					end
					applyNapeESP = function()
						local Titans2 = workspace:FindFirstChild("Titans")

						if not Titans2 then
							return
						end

						local v1096, v1097, v1098 = ipairs(Titans2:GetChildren())

						while true do
							local v1099 = table.pack(v1096(v1097, v1098))

							if not v1099[1] then
								break
							end

							v1098 = v1099[1]

							local Hitboxes = (v1099[2]):FindFirstChild("Hitboxes")

							if Hitboxes then
								local Hit = Hitboxes:FindFirstChild("Hit")

								if Hit then
									local Nape = Hit:FindFirstChild("Nape")

									if Nape and Nape:IsA("BasePart") then
										createNapeESP(Nape)
									end
								end
							end
						end
					end
					removeAllNapeESP = function()
						local Titans2 = workspace:FindFirstChild("Titans")

						if not Titans2 then
							return
						end

						local v1104, v1105, v1106 = ipairs(Titans2:GetChildren())

						while true do
							local v1107 = table.pack(v1104(v1105, v1106))

							if not v1107[1] then
								break
							end

							v1106 = v1107[1]

							local Hitboxes = (v1107[2]):FindFirstChild("Hitboxes")

							if Hitboxes then
								local Hit = Hitboxes:FindFirstChild("Hit")

								if Hit then
									local Nape = Hit:FindFirstChild("Nape")

									if Nape and Nape:FindFirstChild("NapeESP") then
										Nape.NapeESP:Destroy()
									end
								end
							end
						end
					end
					updateNapeESPColor = function()
						local Titans2 = workspace:FindFirstChild("Titans")

						if not Titans2 then
							return
						end

						local v1112, v1113, v1114 = ipairs(Titans2:GetChildren())

						while true do
							local v1115 = table.pack(v1112(v1113, v1114))

							if not v1115[1] then
								break
							end

							v1114 = v1115[1]

							local Hitboxes = (v1115[2]):FindFirstChild("Hitboxes")

							if Hitboxes then
								local Hit = Hitboxes:FindFirstChild("Hit")

								if Hit then
									local Nape = Hit:FindFirstChild("Nape")

									if Nape then
										local NapeESP2 = Nape:FindFirstChild("NapeESP")

										if NapeESP2 then
											NapeESP2.Color3 = color3
										end
									end
								end
							end
						end
					end
					Titans = workspace:FindFirstChild("Titans")

					if Titans then
						Titans.ChildAdded:Connect(function(child)
							if not u224 then
								return
							end

							task.wait(0.5)

							local Hitboxes = child:FindFirstChild("Hitboxes")

							if Hitboxes then
								local Hit = Hitboxes:FindFirstChild("Hit")

								if Hit then
									local Nape = Hit:FindFirstChild("Nape")

									if Nape then
										createNapeESP(Nape)
									end
								end
							end
						end)
					end

					Visual2 = spilled.t2.Visual
					v229 = Visual2
					AddToggle9 = Visual2.AddToggle
					s15 = "NapeESP"
					t22 = {
						Title = "Nape ESP"
					}
					NapeESP = spilled.t1.NapeESP or false
					t22.Default = NapeESP
					t22.Callback = function(p136)
						u224 = p136
						spilled.t1.NapeESP = p136
						SaveSettings()

						if p136 then
							applyNapeESP()
						else
							removeAllNapeESP()
						end
					end
					AddToggle9(v229, s15, t22)
					Visual3 = spilled.t2.Visual
					v235 = Visual3
					AddColorpicker = Visual3.AddColorpicker
					s16 = "ESPColorPicker"
					t23 = {
						Title = "ESP Color"
					}
					ESPColor = spilled.t1.ESPColor or color3
					t23.Default = ESPColor
					ESPColorPicker = AddColorpicker(v235, s16, t23)
					ESPColorPicker:OnChanged(function(p137)
						color3 = p137
						spilled.t1.ESPColor = p137
						SaveSettings()
						updateNapeESPColor()
					end)
					v241 = ESPColorPicker
					SetValueRGB = ESPColorPicker.SetValueRGB
					ESPColor2 = spilled.t1.ESPColor or Color3.fromRGB(100, 100, 100)
					SetValueRGB(v241, ESPColor2)
					Skip = spilled.Interface and spilled.Interface:FindFirstChild("Skip")
					spilled.v348 = false
					shouldClickSkip = function()
						return Skip and Skip.Visible and Skip.AbsoluteSize.Magnitude > 10
					end
					pressSkipKey = function()
						updateNavigation(Skip)
						spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
						spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
						task.wait(0.01)
						updateNavigation(nil)
					end
					task.spawn(function()
						while true do
							if spilled.v348 then
								if shouldClickSkip() then
									pressSkipKey()
									task.wait(1)
								end
							end

							task.wait(0.5)
						end
					end)
					Raids = spilled.t2.Raids
					spilled.v349 = Raids
					spilled.AddToggle3 = Raids.AddToggle
					spilled.s18 = "AutoSkipCutscene"
					spilled.t26 = {
						Title = "Auto Skip Cutscene"
					}
					spilled.v889 = spilled.t1.AutoSkipCutscene

					if spilled.v889 then
						spilled.t26.Default = spilled.v889
						spilled.t26.Callback = function(p138)
							spilled.v348 = p138
							spilled.t1.AutoSkipCutscene = p138
							SaveSettings()
						end
						spilled.AddToggle3(spilled.v349, spilled.s18, spilled.t26)
						spilled.v890 = false
						spilled.v891 = false
						canClick = function(p139)
							return p139 and p139.Visible and p139.AbsoluteSize.Magnitude > 10
						end
						isActuallyVisible = function(p140)
							if not p140 then
								return false
							end

							local Parent = p140

							while true do
								if not Parent then
									return p140.AbsoluteSize.Magnitude > 10
								end

								if Parent == spilled.PlayerGui then
									return p140.AbsoluteSize.Magnitude > 10
								end

								local ok, result = pcall(function()
									return Parent.Visible
								end)

								if not ok or result then
									Parent = Parent.Parent

									continue
								end

								break
							end

							return false
						end
						clickButton = function(p141)
							if not p141 then
								return false
							end

							local AbsolutePosition = p141.AbsolutePosition
							local AbsoluteSize = p141.AbsoluteSize
							local guiInset = spilled.GuiService:GetGuiInset()
							local v1129 = AbsolutePosition.X + AbsoluteSize.X / 2
							local v1130 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

							spilled.VirtualInputManager:SendMouseMoveEvent(v1129, v1130, game)
							task.wait(0.05)
							spilled.VirtualInputManager:SendMouseButtonEvent(v1129, v1130, 0, true, game, 0)
							task.wait(0.05)
							spilled.VirtualInputManager:SendMouseButtonEvent(v1129, v1130, 0, false, game, 0)

							return true
						end
						task.spawn(function()
							local Chests = spilled.Interface:WaitForChild("Chests")
							local Free = Chests:WaitForChild("Free")
							local Finish = Chests:WaitForChild("Finish")

							while true do
								if spilled.v890 then
									if isActuallyVisible(Finish) then
										if canClick(Free) then
											clickButton(Free)
											task.wait(7 + math.random(0.5, 1))
										end

										if canClick(Finish) then
											clickButton(Finish)
											task.wait(2)
										end

										while isActuallyVisible(Finish) do
											task.wait(1)
										end

										continue
									end
								end

								task.wait(1)
							end
						end)
						task.spawn(function()
							local Chests = spilled.Interface:WaitForChild("Chests")
							local Premium = Chests:WaitForChild("Premium")
							local Finish = Chests:WaitForChild("Finish")

							while true do
								if spilled.v891 and isActuallyVisible(Finish) then
									if canClick(Premium) then
										clickButton(Premium)
										task.wait(7 + math.random(0.5, 1))
									end

									if canClick(Finish) then
										clickButton(Finish)
										task.wait(2)
									end

									while isActuallyVisible(Finish) do
										task.wait(1)
									end
								else
									task.wait(1)
								end
							end
						end)
						spilled.Raids = spilled.t2.Raids
						spilled.r85_6 = spilled.Raids
						spilled.AddToggle9 = spilled.Raids.AddToggle
						spilled.s38 = "AutoPremiumChest"
						spilled.t66 = {
							Title = "Start Premium Chest"
						}
						spilled.AutoPremiumChest = spilled.t1.AutoPremiumChest or false
						spilled.t66.Default = spilled.AutoPremiumChest
						spilled.t66.Callback = function(p142)
							spilled.v891 = p142
							spilled.t1.AutoPremiumChest = p142
							SaveSettings()
						end
						spilled.AddToggle9(spilled.r85_6, spilled.s38, spilled.t66)
						spilled.Raids2 = spilled.t2.Raids
						spilled.r85_8 = spilled.Raids2
						spilled.AddToggle10 = spilled.Raids2.AddToggle
						spilled.s39 = "AutoFreeChest"
						spilled.t67 = {
							Title = "Start Free Chest"
						}
						spilled.AutoFreeChest = spilled.t1.AutoFreeChest or false
						spilled.t67.Default = spilled.AutoFreeChest
						spilled.t67.Callback = function(p143)
							spilled.v890 = p143
							spilled.t1.AutoFreeChest = p143
							SaveSettings()
						end
						spilled.AddToggle10(spilled.r85_8, spilled.s39, spilled.t67)
						spilled.v903 = false
						findButton = function(p144, p145)
							if p144 then
								searchRecursive = function(p146)
									if p146.Name == p145 and p146:IsA("GuiButton") then
										return p146
									end

									local v1137, v1138, v1139 = pairs(p146:GetChildren())
									local v1140

									repeat
										local v1141 = table.pack(v1137(v1138, v1139))

										if not v1141[1] then
											return nil
										end

										v1139 = v1141[1]
										v1140 = searchRecursive(v1141[2])
									until v1140

									return v1140
								end

								return searchRecursive(p144)
							end

							return nil
						end
						findButtonByText = function(p147, p148)
							if p147 then
								searchRecursive = function(p149)
									if p149:IsA("GuiButton") or p149:IsA("TextButton") then
										local Text = p149:FindFirstChild("Text") or p149.Text

										if Text and string.find(string.lower(tostring(Text)), string.lower(p148)) then
											return p149
										end
									end

									local v1143, v1144, v1145 = pairs(p149:GetChildren())
									local v1146

									repeat
										local v1147 = table.pack(v1143(v1144, v1145))

										if not v1147[1] then
											return nil
										end

										v1145 = v1147[1]
										v1146 = searchRecursive(v1147[2])
									until v1146

									return v1146
								end

								return searchRecursive(p147)
							end

							return nil
						end
						task.spawn(function()
							local Interface = spilled.PlayerGui:WaitForChild("Interface", 10)

							if not Interface then
								return
							end

							local v1149
							local v1150, v1151, v1152 = pairs({
								"Customisation.Family.Buttons_2.Roll",
								"Roll",
								"RollButton"
							})
							local exitTo
							local v1154

							repeat
								local v1155 = table.pack(v1150(v1151, v1152))

								if not v1155[1] then
									exitTo = 1

									break
								end

								v1152 = v1155[1]

								local v1156 = string.split(v1155[2], ".")

								v1154 = Interface

								local v1157, v1158, v1159 = pairs(v1156)

								while true do
									local v1160 = table.pack(v1157(v1158, v1159))

									if not v1160[1] then
										break
									end

									local v1161 = v1160[2]

									v1159 = v1160[1]
									v1154 = v1154 and v1154:FindFirstChild(v1161)
								end
							until v1154

							if exitTo == 1 then
								local v1162 = findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

								if v1162 then
									while true do
										if spilled.v903 then
											if not canClick(v1162) or not isActuallyVisible(v1162) then
												task.wait(1)

												continue
											end

											clickButton(v1162)
											task.wait(0.2 + math.random(0.1, 0.3))
										else
											task.wait(1)
										end
									end
								end
							else
								local exitTo2

								repeat
									if v1154:IsA("GuiButton") then
										v1149 = v1154

										break
									end

									exitTo2 = nil

									while true do
										local v1164 = table.pack(v1150(v1151, v1152))

										if not v1164[1] then
											break
										end

										v1152 = v1164[1]

										local v1165 = string.split(v1164[2], ".")

										v1154 = Interface

										local v1166, v1167, v1168 = pairs(v1165)

										while true do
											local v1169 = table.pack(v1166(v1167, v1168))

											if not v1169[1] then
												break
											end

											local v1170 = v1169[2]

											v1168 = v1169[1]
											v1154 = v1154 and v1154:FindFirstChild(v1170)
										end

										if v1154 then
											exitTo2 = 1

											break
										end
									end
								until exitTo2 ~= 1

								v1149 = v1149 or findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

								if v1149 then
									while true do
										if spilled.v903 then
											if not canClick(v1149) or not isActuallyVisible(v1149) then
												task.wait(1)

												continue
											end

											clickButton(v1149)
											task.wait(0.2 + math.random(0.1, 0.3))
										else
											task.wait(1)
										end
									end
								end
							end
						end)

						if game.PlaceId == 13379208636 then
							MainMenu = spilled.t2.MainMenu
							v153 = MainMenu
							AddToggle = MainMenu.AddToggle
							s4 = "AutoRollToggle"
							t11 = {
								Title = "Auto Roll"
							}
							AutoRoll = spilled.t1.AutoRoll or false
							t11.Default = AutoRoll
							t11.Callback = function(p150)
								spilled.v903 = p150
								spilled.t1.AutoRoll = p150
								SaveSettings()
							end
							AddToggle(v153, s4, t11)
						end

						getgenv().selectedMap = "Shiganshina"
						getgenv().selectedDifficulty = "Hard"
						getgenv().selectedObjective = "Skirmish"
						spilled.t52 = {}
						Missions = spilled.t2.Missions
						v159 = Missions
						AddDropdown = Missions.AddDropdown
						s5 = "MapDropdown"
						t12 = {
							Title = "Select Map",
							Values = {
								"Shiganshina",
								"Trost",
								"Outskirts",
								"Giant Forest",
								"Utgard",
								"Loading Docks",
								"Stohess"
							},
							Multi = false
						}
						SelectedMap = spilled.t1.SelectedMap or "Shiganshina"
						t12.Default = SelectedMap
						t12.Callback = function(p151)
							getgenv().selectedMap = p151
							spilled.t1.SelectedMap = p151
							SaveSettings()
						end
						AddDropdown(v159, s5, t12)
						Missions2 = spilled.t2.Missions
						v165 = Missions2
						AddDropdown2 = Missions2.AddDropdown
						s6 = "DifficultyDropdown"
						t13 = {
							Title = "Select Difficulty",
							Values = {
								"Easy",
								"Normal",
								"Hard",
								"Severe",
								"Aberrant"
							},
							Multi = false
						}
						spilled.SelectedDifficulty = spilled.t1.SelectedDifficulty or "Hard"
						t13.Default = spilled.SelectedDifficulty
						t13.Callback = function(p152)
							getgenv().selectedDifficulty = p152
							spilled.t1.SelectedDifficulty = p152
							SaveSettings()
						end
						AddDropdown2(v165, s6, t13)
						Missions3 = spilled.t2.Missions
						v170 = Missions3
						AddDropdown3 = Missions3.AddDropdown
						s7 = "ObjectiveDropdown"
						spilled.t68 = {
							Title = "Select Objective",
							Values = {
								"Skirmish",
								"Breach",
								"Protect",
								"Escort",
								"Defend",
								"Stall",
								"Guard",
								"Random"
							},
							Multi = false
						}
						spilled.SelectedObjective = spilled.t1.SelectedObjective or "Skirmish"
						spilled.t68.Default = spilled.SelectedObjective
						spilled.t68.Callback = function(p153)
							getgenv().selectedObjective = p153
							spilled.t1.SelectedObjective = p153
							SaveSettings()
						end
						AddDropdown3(v170, s7, spilled.t68)
						spilled.t53 = {}
						spilled.s32 = "No Perks"
						spilled.t53[1] = spilled.s32
						spilled.t53[2] = "No Skills"
						spilled.t53[3] = "No Talents"
						spilled.t53[4] = "Nightmare"
						spilled.t53[5] = "Oddball"
						spilled.t53[6] = "Injury Prone"
						spilled.t53[7] = "Chronic Injuries"
						spilled.t53[8] = "Fog"
						spilled.t53[9] = "Glass Cannon"
						spilled.t53[10] = "Time Trial"
						spilled.t53[11] = "Boring"
						spilled.t53[12] = "Simple"
						spilled.Missions = spilled.t2.Missions
						spilled.r91_4 = spilled.Missions
						spilled.AddDropdown = spilled.Missions.AddDropdown
						spilled.s33 = "ModifierDropdown"
						spilled.t54 = {
							Title = "Modifiers",
							Description = "Select mission modifiers",
							Values = spilled.t53,
							Multi = true
						}
						spilled.SelectedModifiers = spilled.t1.SelectedModifiers or {}
						spilled.t54.Default = spilled.SelectedModifiers
						spilled.t54.Callback = function(p154)
							local v1171, v1172, v1173 = ipairs(spilled.t53)

							while true do
								local v1174 = table.pack(v1171(v1172, v1173))

								if not v1174[1] then
									break
								end

								local v1175 = v1174[2]

								v1173 = v1174[1]

								if v1175 ~= "None" then
									spilled.t52[v1175] = false
								end
							end

							if table.find(p154, "None") then
								spilled.t52 = {}
								spilled.t1.SelectedModifiers = {}
								SaveSettings()

								if spilled.v19 then
									spilled.lib:Notify({
										Title = "Modifiers Updated",
										Content = "Selected: None",
										Duration = 3
									})
								end

								return
							end

							local v1176, v1177, v1178 = ipairs(p154)

							while true do
								local v1179 = table.pack(v1176(v1177, v1178))

								if not v1179[1] then
									break
								end

								local v1180 = v1179[2]

								v1178 = v1179[1]
								spilled.t52[v1180] = true
							end

							spilled.t1.SelectedModifiers = p154
							SaveSettings()

							if spilled.v19 then
								spilled.lib:Notify({
									Title = "Modifiers Updated",
									Content = "Selected: " .. table.concat(p154, ", "),
									Duration = 3
								})
							end
						end
						spilled.AddDropdown(spilled.r91_4, spilled.s33, spilled.t54)
						spilled.t2.Missions:AddButton({
							Title = "Start Mission (Lobby)",
							Callback = function()
								if not spilled.ReplicatedStorage:FindFirstChild("Missions") then
									return
								end

								spilled.GET:InvokeServer("Missions", "Open")
								task.wait(1.5)

								local t74 = {}
								local v1182, v1183, v1184 = ipairs(spilled.t53)
								local v1185 = v1182
								local v1186 = v1183
								local v1187 = v1184

								while true do
									local v1188 = table.pack(v1185(v1186, v1187))

									if not v1188[1] then
										break
									end

									local v1189 = v1188[2]

									v1187 = v1188[1]

									if spilled.t52[v1189] then
										table.insert(t74, v1189)
									end
								end

								spilled.v11:FireServer("S_Missions", "Create", {
									Name = getgenv().selectedMap,
									Difficulty = getgenv().selectedDifficulty,
									Type = "Missions",
									Objective = getgenv().selectedObjective
								})

								local v1190 = false
								local n19 = 0
								local v1192

								while n19 < 10 do
									local v1193, v1194, v1195 = pairs(spilled.ReplicatedStorage.Missions:GetChildren())

									while true do
										local v1196 = table.pack(v1193(v1194, v1195))

										if not v1196[1] then
											break
										end

										local v1197 = v1196[2]

										v1195 = v1196[1]

										local Leader = v1197:FindFirstChild("Leader")

										if Leader and Leader.Value == spilled.LocalPlayer.Name then
											v1192 = v1197
											v1190 = true

											break
										end
									end

									if v1190 then
										break
									end

									task.wait(1)
									n19 += 1
								end

								if v1190 and v1192 then
									local v1199, v1200, v1201 = ipairs(t74)
									local v1202 = table.pack(v1199(v1200, v1201))

									if not v1202[1] then
										task.wait(1)
										spilled.v11:FireServer("S_Missions", "Start")

										return
									end

									local v1203 = v1202[1]

									spilled.GET:InvokeServer("S_Missions", "Modify", v1202[2])

									local task_ = task

									while true do
										task_.wait(0.1)

										local v1205 = table.pack(v1199(v1200, v1203))

										if not v1205[1] then
											break
										end

										v1203 = v1205[1]
										spilled.GET:InvokeServer("S_Missions", "Modify", v1205[2])
										task_ = task
									end

									task.wait(1)
									spilled.v11:FireServer("S_Missions", "Start")
								end
							end
						})
						spilled.v819 = false
						spilled.v820 = false
						countAliveTitans = function()
							local Titans2 = workspace:FindFirstChild("Titans")

							if not Titans2 then
								return 0
							end

							local n20 = 0
							local v1208, v1209, v1210 = ipairs(Titans2:GetChildren())

							while true do
								local v1211 = table.pack(v1208(v1209, v1210))

								if not v1211[1] then
									break
								end

								v1210 = v1211[1]

								local Humanoid = (v1211[2]):FindFirstChild("Humanoid")

								if Humanoid and Humanoid.Health > 0 then
									n20 += 1
								end
							end

							return n20
						end
						enableAutoFeatures = function()
							if not spilled.v18 then
								spilled.v18 = true
								spilled.s1 = "Gliding"
								task.spawn(killFromAbove)
							end

							spilled.v20 = true

							if spilled.Gradient then
								spilled.v820 = true
								task.spawn(improvedAutoReload)
							end
						end
						disableAutoFeatures = function()
							spilled.v18 = false
							spilled.v20 = false
							spilled.v820 = false
						end
						autoCompleteMissionLoop = function()
							while spilled.v819 do
								if countAliveTitans() == 0 then
									if spilled.v19 then
										spilled.lib:Notify({
											Title = "Mission Automation",
											Content = "All titans eliminated!",
											Duration = 3
										})
									end

									disableAutoFeatures()

									break
								end

								enableAutoFeatures()
								task.wait(math.random(120, 180) / 100)
							end
						end
						spilled.Missions2 = spilled.t2.Missions
						spilled.r93_3 = spilled.Missions2
						spilled.AddToggle5 = spilled.Missions2.AddToggle
						spilled.s34 = "AutoCompleteMission"
						spilled.t56 = {
							Title = "Start Complete Mission"
						}
						spilled.AutoCompleteMission = spilled.t1.AutoCompleteMission or false
						spilled.t56.Default = spilled.AutoCompleteMission
						spilled.t56.Callback = function(p155)
							spilled.v819 = p155
							spilled.t1.AutoCompleteMission = p155
							SaveSettings()

							if p155 then
								spilled.lib:Notify({
									Title = "Warning",
									Content = "Mission automation may attract attention. Use wisely.",
									Duration = 5
								})
								task.spawn(autoCompleteMissionLoop)
							else
								disableAutoFeatures()
							end
						end
						spilled.AddToggle5(spilled.r93_3, spilled.s34, spilled.t56)
						improvedAutoReload = function()
							while spilled.v820 do
								task.wait(0.5)

								if spilled.Gradient then
									if spilled.Gradient.Offset.X <= -0.15 then
										pcall(function()
											spilled.GET:InvokeServer("Blades", "Reload")
										end)
										task.wait(1)
									end
								end
							end
						end
						handleAutoReloadToggle = function(p156)
							if not spilled.Gradient then
								return
							end

							spilled.v820 = p156
							spilled.t1.AutoReload = p156
							SaveSettings()

							if p156 then
								task.spawn(improvedAutoReload)
							end
						end
						spilled.Automation = spilled.t2.Automation
						spilled.r93_5 = spilled.Automation
						spilled.AddToggle6 = spilled.Automation.AddToggle
						spilled.s35 = "AutoReload"
						spilled.t57 = {
							Title = "Reload Blades"
						}
						spilled.AutoReload = spilled.t1.AutoReload or false
						spilled.t57.Default = spilled.AutoReload
						spilled.t57.Callback = handleAutoReloadToggle
						spilled.AddToggle6(spilled.r93_5, spilled.s35, spilled.t57)
						spilled.ok4, spilled.result4 = pcall(function()
							return spilled.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Storage", 5):WaitForChild("Skill", 5)
						end)

						if spilled.ok4 and spilled.result4 then
							spilled.r95_3 = require(spilled.result4)
						else
							spilled.r95_3 = {}
						end

						spilled.v825 = false
						spilled.t58 = {
							["14"] = {
								lastUsed = 0,
								initialDelay = 0
							},
							["23"] = {
								lastUsed = 0,
								initialDelay = 0.4
							}
						}
						spilled.v826, spilled.v827, spilled.v828 = pairs(spilled.t58)
						spilled.r98 = spilled.v826
						spilled.r99 = spilled.v827
						spilled.r100 = spilled.v828

						while true do
							local v1213 = table.pack(spilled.r98(spilled.r99, spilled.r100))

							if not v1213[1] then
								break
							end

							spilled.v830 = v1213[1]
							spilled.v831 = v1213[2]
							spilled.r100 = v1213[1]
							task.spawn(function()
								task.wait(spilled.v831.initialDelay)

								while true do
									task.wait(0.1)

									if spilled.v825 then
										local now = tick()
										local v1215 = typeof(spilled.r95_3) == "table"

										if v1215 then
											v1215 = spilled.r95_3[spilled.v830]

											if v1215 and v1215.Cooldown then
												if not (v1215.Cooldown <= now - spilled.v831.lastUsed) then
													continue
												end

												if pcall(function()
													spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
												end) then
													spilled.v831.lastUsed = tick()
												end
											end

											continue
										end

										if v1215 and v1215.Cooldown then
											if not (v1215.Cooldown <= now - spilled.v831.lastUsed) then
												continue
											end

											if pcall(function()
												spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
											end) then
												spilled.v831.lastUsed = tick()
											end
										end
									end
								end
							end)
						end

						spilled.Combat = spilled.t2.Combat
						spilled.r98_1 = spilled.Combat
						spilled.AddToggle7 = spilled.Combat.AddToggle
						spilled.s36 = "TitanRipper"
						spilled.t59 = {
							Title = "Titan Ripper"
						}
						spilled.TitanRipper = spilled.t1.TitanRipper or false
						spilled.t59.Default = spilled.TitanRipper
						spilled.t59.Callback = function(p157)
							spilled.v825 = p157
							spilled.t1.TitanRipper = p157
							SaveSettings()

							if p157 then
								local v1216, v1217, v1218 = pairs(spilled.t58)

								while true do
									local v1219 = table.pack(v1216(v1217, v1218))

									if not v1219[1] then
										break
									end

									local v1220 = v1219[2]

									v1218 = v1219[1]
									v1220.lastUsed = 0
									v1220.initialDelayDone = false
								end

								resizeNapes()
								spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
									if descendant:IsA("BasePart") and descendant.Name == "Nape" then
										task.wait(0.1)
										descendant.Size = spilled.vector3
										descendant.CFrame = descendant.CFrame
									end
								end)
							elseif spilled.connection then
								spilled.connection:Disconnect()
								spilled.connection = nil
							end
						end
						spilled.AddToggle7(spilled.r98_1, spilled.s36, spilled.t59)
						spilled.tostring = tostring
						spilled.v838 = identifyexecutor() or ""
						spilled.v839 = spilled.tostring(spilled.v838)
						spilled.v840 = ({
							Zenith = true,
							Volt = true,
							Wave = true,
							Potassium = true,
							Seliware = true,
							SirHurt = true,
							Hydrogen = "macOS",
							MacSploit = "macOS"
						})[spilled.v839]

						if spilled.v840 == "macOS" then
							spilled.lib:Notify({
								Title = "Premium Vxeze Hub",
								Content = "Paid Executor (macOS)",
								SubContent = "Executor: " .. spilled.v839,
								Duration = 5
							})
							spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

							if spilled.CustomScreenGui2 then
								spilled.CustomScreenGui2:Destroy()
							end

							spilled.ScreenGui2 = Instance.new("ScreenGui")
							spilled.ScreenGui2.Name = "CustomScreenGui"
							spilled.ScreenGui2.Parent = spilled.PlayerGui
						elseif spilled.v840 then
							spilled.lib:Notify({
								Title = "Premium Vxeze Hub",
								Content = "Paid Executor (Windows)",
								SubContent = "Executor: " .. spilled.v839,
								Duration = 5
							})
							spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

							if spilled.CustomScreenGui2 then
								spilled.CustomScreenGui2:Destroy()
							end

							spilled.ScreenGui2 = Instance.new("ScreenGui")
							spilled.ScreenGui2.Name = "CustomScreenGui"
							spilled.ScreenGui2.Parent = spilled.PlayerGui
						else
							spilled.lib:Notify({
								Title = "Premium Vxeze Hub",
								Content = "Free Executor (Windows/Mobile)",
								SubContent = "Executor: " .. spilled.v839,
								Duration = 5
							})
							spilled.CustomScreenGui3 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

							if spilled.CustomScreenGui3 then
								spilled.CustomScreenGui3:Destroy()
							end

							spilled.ScreenGui2 = Instance.new("ScreenGui")
							spilled.ScreenGui2.Name = "CustomScreenGui"
							spilled.ScreenGui2.Parent = spilled.PlayerGui
						end

						spilled.Frame2 = Instance.new("Frame")
						spilled.Frame2.Name = "BorderFrame"
						spilled.Frame2.Parent = spilled.ScreenGui2
						spilled.Frame2.Size = UDim2.new(0, 52, 0, 52)
						spilled.Frame2.Position = UDim2.new(0, 50, 0, 50)
						spilled.Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
						spilled.Frame2.BackgroundTransparency = 0
						spilled.Frame2.BorderSizePixel = 2
						spilled.Frame2.BorderColor3 = Color3.fromRGB(0, 255, 255)
						spilled.UICorner3 = Instance.new("UICorner")
						spilled.UICorner3.CornerRadius = UDim.new(1, 0)
						spilled.UICorner3.Parent = spilled.Frame2
						spilled.ImageButton2 = Instance.new("ImageButton")
						spilled.ImageButton2.Name = "CustomButton"
						spilled.ImageButton2.Parent = spilled.Frame2
						spilled.ImageButton2.Size = UDim2.new(1, -4, 1, -4)
						spilled.ImageButton2.Position = UDim2.new(0.5, 0, 0.5, 0)
						spilled.ImageButton2.AnchorPoint = Vector2.new(0.5, 0.5)
						spilled.ImageButton2.BackgroundTransparency = 1
						spilled.ImageButton2.Image = "rbxassetid://91742863926517"
						spilled.UICorner4 = Instance.new("UICorner")
						spilled.UICorner4.CornerRadius = UDim.new(1, 0)
						spilled.UICorner4.Parent = spilled.ImageButton2
						spilled.UIStroke2 = Instance.new("UIStroke")
						spilled.UIStroke2.Thickness = 2
						spilled.UIStroke2.Color = Color3.fromRGB(0, 255, 255)
						spilled.UIStroke2.Parent = spilled.Frame2
						spilled.UIStroke2.Enabled = false
						spilled.v841 = false
						game:GetService("ContentProvider"):PreloadAsync({ spilled.ImageButton2.Image }, function()
							spilled.v841 = true
						end)
						spilled.v842 = false
						spilled.Position3 = nil
						spilled.Position4 = nil
						spilled.Size2 = spilled.ImageButton2.Size
						spilled.v843 = false
						spilled.ImageButton2.InputBegan:Connect(function(input)
							if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
								spilled.v842 = true
								spilled.Position3 = input.Position
								spilled.Position4 = spilled.Frame2.Position
								spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
									Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 0.9, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 0.9)
								}):Play()
								input.Changed:Connect(function()
									if input.UserInputState == Enum.UserInputState.End then
										spilled.v842 = false

										local t75 = {
											Size = spilled.Size2
										}

										spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t75):Play()
									end
								end)
							end
						end)
						spilled.ImageButton2.InputChanged:Connect(function(input)
							if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and spilled.v842 then
								local v1222 = input.Position - spilled.Position3
								local uDim2 = UDim2.new(spilled.Position4.X.Scale, spilled.Position4.X.Offset + v1222.X, spilled.Position4.Y.Scale, spilled.Position4.Y.Offset + v1222.Y)

								spilled.TweenService:Create(spilled.Frame2, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
									Position = uDim2
								}):Play()
							end
						end)
						spilled.ImageButton2.MouseButton1Click:Connect(function()
							spilled.v843 = not spilled.v843
							spilled.UIStroke2.Enabled = spilled.v843

							if not spilled.v841 then
								return
							end

							if spilled.VirtualInputManager then
								task.defer(function()
									spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
									spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
								end)
							end
						end)
						spilled.ImageButton2.MouseEnter:Connect(function()
							spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
								Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 1.1, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 1.1)
							}):Play()
						end)
						spilled.ImageButton2.MouseLeave:Connect(function()
							local t76 = {
								Size = spilled.Size2
							}

							spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t76):Play()
						end)
						spilled.v845 = nil
						spilled.v846 = false
						spilled.s30 = ""
						spilled.v531 = false
						formatWithCommas = function(p158)
							local v1225 = tonumber(p158)

							if not v1225 then
								return "0"
							end

							local v1226 = tostring(v1225)
							local v1227

							repeat
								v1226, v1227 = v1226:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
							until v1227 == 0

							return v1226
						end
						spilled.t62 = {
							Serum = {
								"Attack Serum",
								"Armored Serum",
								"Female Serum"
							}
						}
						getDropQuantity = function(p159)
							local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
							local Interface = PlayerGui and PlayerGui:FindFirstChild("Interface")
							local Rewards = Interface and Interface:FindFirstChild("Rewards")
							local Main = Rewards and Rewards:FindFirstChild("Main")
							local Info = Main and Main:FindFirstChild("Info")
							local Main2 = Info and Info:FindFirstChild("Main")
							local Items = Main2 and Main2:FindFirstChild("Items")
							local n21 = 0

							if Items then
								local v1236, v1237, v1238 = ipairs(spilled.t62[p159] or { p159 })
								local v1239 = table.pack(v1236(v1237, v1238))

								if not v1239[1] then
									return tostring(n21)
								end

								local v1240 = v1239[2]
								local v1241 = v1239[1]

								while true do
									local v1242, v1243, v1244 = ipairs(Items:GetChildren())

									while true do
										local v1245 = table.pack(v1242(v1243, v1244))

										if not v1245[1] then
											break
										end

										local v1246 = v1245[2]

										v1244 = v1245[1]

										if v1246.Name == v1240 then
											local v1247, v1248, v1249 = pairs(v1246:GetDescendants())

											while true do
												local v1250 = table.pack(v1247(v1248, v1249))

												if not v1250[1] then
													break
												end

												local v1251 = v1250[2]

												v1249 = v1250[1]

												if v1251:IsA("TextLabel") then
													local match = v1251.Text:match("[%d,.]+")

													if match then
														local v1253 = match:gsub(",", "")
														local v1254 = tonumber(v1253)

														if v1254 then
															n21 += v1254
														end
													end
												end
											end
										end
									end

									local v1255 = table.pack(v1236(v1237, v1241))

									if not v1255[1] then
										break
									end

									v1240 = v1255[2]
									v1241 = v1255[1]
								end
							end

							return tostring(n21)
						end
						sendMissionCompleteWebhook = function()
							local v1256 = getRetryButton()

							if not isActuallyVisible(v1256) then
								return
							end

							local Amount = getText("Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount")

							if Amount ~= "0" then
								if Amount ~= spilled.v845 then
									spilled.v845 = Amount

									local Gold = getDropQuantity("Gold")
									local xp = getDropQuantity("XP")
									local bpXp = getDropQuantity("BP_XP")
									local Gems = getDropQuantity("Gems")
									local Serum = getDropQuantity("Serum")
									local Scarf = getDropQuantity("Scarf")
									local Common_Perk = getDropQuantity("Common_Perk")
									local Rare_Perk = getDropQuantity("Rare_Perk")
									local Epic_Perk = getDropQuantity("Epic_Perk")
									local Legendary_Perk = getDropQuantity("Legendary_Perk")
									local Prestige_Scroll = getDropQuantity("Prestige_Scroll")
									local Secret_Perk = getDropQuantity("Secret_Perk")
									local Amount2 = getText("Interface.Rewards.Main.Info.Main.Stats.Damage_Dealt.Amount")
									local Amount3 = getText("Interface.Rewards.Main.Info.Main.Stats.Titans_Killed.Amount")
									local Amount4 = getText("Interface.Rewards.Main.Info.Main.Stats.Critical_Hits.Amount")
									local sentAt = os.date("%d-%b-%Y %I:%M %p")
									local t77 = {
										title = "Mission Completed! | Vxeze Hub",
										thumbnail = {
											url = "https://cdn.discordapp.com/attachments/1267902834121379851/1421078917464461352/IMG_1745.gif?ex=69467860&is=694526e0&hm=18fcc4bfff963669954d819f0e7100d023455484db51e318295df428514ddcca&"
										},
										fields = {
											{
												name = "**User:**",
												value = spilled.LocalPlayer.Name,
												inline = false
											},
											{
												name = "**Stats:**",
												value = string.format([[%s Time Taken
%s Damage Dealt
%s Titan Kills
%s Critical Hits]], Amount, formatWithCommas(Amount2:gsub(",", "")), Amount3, Amount4),
												inline = true
											},
											{
												name = "**Rewards:**",
												value = string.format("%s Gold\n%s XP\n%s Gems", formatWithCommas(Gold), formatWithCommas(xp), formatWithCommas(Gems)),
												inline = true
											},
											{
												name = "**Drops:**",
												value = string.format([[Battle Pass XP: %s
Common Perks: %s
Rare Perks: %s
Epic Perks: %s
Legendary Perks: %s
Prestige Scroll: %s]], formatWithCommas(bpXp), formatWithCommas(Common_Perk), formatWithCommas(Rare_Perk), formatWithCommas(Epic_Perk), formatWithCommas(Legendary_Perk), formatWithCommas(Prestige_Scroll)),
												inline = true
											},
											{
												name = "**Special Rewards:**",
												value = string.format("Serum: %s\nMythical Perk: %s\nScarf: %s", formatWithCommas(Serum), formatWithCommas(Secret_Perk), formatWithCommas(Scarf)),
												inline = false
											}
										},
										footer = {
											text = "Sent at: " .. sentAt
										}
									}
									local content = (tonumber(Serum) or 0) > 0

									if not content then
										content = (tonumber(Secret_Perk) or 0) > 0
									end

									if not content then
										content = (tonumber(Scarf) or 0) > 0
									end

									local t78 = {
										content = content or nil,
										embeds = { t77 }
									}

									pcall(function()
										request({
											Url = "https://discord.com/api/webhooks/1451557055918899232/89Zgwi0P6VwsN23-zTHYuF3HtYzBl0DJ-yjCjcD7Pgsy7seF3w-xsTrktD-mymmj7jwM",
											Method = "POST",
											Headers = {
												["Content-Type"] = "application/json"
											},
											Body = spilled.v10:JSONEncode(t78)
										})
									end)

									if spilled.v846 and spilled.s30 ~= "" then
										pcall(function()
											request({
												Url = spilled.s30,
												Method = "POST",
												Headers = {
													["Content-Type"] = "application/json"
												},
												Body = spilled.v10:JSONEncode(t78)
											})
										end)
									end

									return
								end
							end
						end
						task.spawn(function()
							while true do
								sendMissionCompleteWebhook()
								task.wait(1)
							end
						end)
						spilled.Webhook2 = spilled.t2.Webhook
						spilled.r122 = spilled.Webhook2
						spilled.AddToggle8 = spilled.Webhook2.AddToggle
						spilled.s37 = "SendWebhookToggle"
						spilled.t65 = {
							Title = "Enable Webhook Notifications"
						}
						spilled.SendWebhook = spilled.t1.SendWebhook or false
						spilled.t65.Default = spilled.SendWebhook
						spilled.t65.Callback = function(p160)
							spilled.v846 = p160
							spilled.t1.SendWebhook = p160
							SaveSettings()
						end
						spilled.AddToggle8(spilled.r122, spilled.s37, spilled.t65)
						spilled.Webhook3 = spilled.t2.Webhook
						spilled.r122_6 = spilled.Webhook3
						spilled.AddToggle4 = spilled.Webhook3.AddToggle
						spilled.s31 = "DisplayUsernameToggle"
					else
						spilled.v889 = false
						spilled.t26.Default = spilled.v889
						spilled.t26.Callback = function(p161)
							spilled.v348 = p161
							spilled.t1.AutoSkipCutscene = p161
							SaveSettings()
						end
						spilled.AddToggle3(spilled.v349, spilled.s18, spilled.t26)
						spilled.v890 = false
						spilled.v891 = false
						canClick = function(p162)
							return p162 and p162.Visible and p162.AbsoluteSize.Magnitude > 10
						end
						isActuallyVisible = function(p163)
							if not p163 then
								return false
							end

							local Parent = p163

							while true do
								if not Parent then
									return p163.AbsoluteSize.Magnitude > 10
								end

								if Parent == spilled.PlayerGui then
									return p163.AbsoluteSize.Magnitude > 10
								end

								local ok, result = pcall(function()
									return Parent.Visible
								end)

								if not ok or result then
									Parent = Parent.Parent

									continue
								end

								break
							end

							return false
						end
						clickButton = function(p164)
							if not p164 then
								return false
							end

							local AbsolutePosition = p164.AbsolutePosition
							local AbsoluteSize = p164.AbsoluteSize
							local guiInset = spilled.GuiService:GetGuiInset()
							local v1283 = AbsolutePosition.X + AbsoluteSize.X / 2
							local v1284 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

							spilled.VirtualInputManager:SendMouseMoveEvent(v1283, v1284, game)
							task.wait(0.05)
							spilled.VirtualInputManager:SendMouseButtonEvent(v1283, v1284, 0, true, game, 0)
							task.wait(0.05)
							spilled.VirtualInputManager:SendMouseButtonEvent(v1283, v1284, 0, false, game, 0)

							return true
						end
						task.spawn(function()
							local Chests = spilled.Interface:WaitForChild("Chests")
							local Free = Chests:WaitForChild("Free")
							local Finish = Chests:WaitForChild("Finish")

							while true do
								if spilled.v890 then
									if isActuallyVisible(Finish) then
										if canClick(Free) then
											clickButton(Free)
											task.wait(7 + math.random(0.5, 1))
										end

										if canClick(Finish) then
											clickButton(Finish)
											task.wait(2)
										end

										while isActuallyVisible(Finish) do
											task.wait(1)
										end

										continue
									end
								end

								task.wait(1)
							end
						end)
						task.spawn(function()
							local Chests = spilled.Interface:WaitForChild("Chests")
							local Premium = Chests:WaitForChild("Premium")
							local Finish = Chests:WaitForChild("Finish")

							while true do
								if spilled.v891 and isActuallyVisible(Finish) then
									if canClick(Premium) then
										clickButton(Premium)
										task.wait(7 + math.random(0.5, 1))
									end

									if canClick(Finish) then
										clickButton(Finish)
										task.wait(2)
									end

									while isActuallyVisible(Finish) do
										task.wait(1)
									end
								else
									task.wait(1)
								end
							end
						end)
						spilled.Raids = spilled.t2.Raids
						spilled.r85_6 = spilled.Raids
						spilled.AddToggle9 = spilled.Raids.AddToggle
						spilled.s38 = "AutoPremiumChest"
						spilled.t66 = {
							Title = "Start Premium Chest"
						}
						spilled.AutoPremiumChest = spilled.t1.AutoPremiumChest or false
						spilled.t66.Default = spilled.AutoPremiumChest
						spilled.t66.Callback = function(p165)
							spilled.v891 = p165
							spilled.t1.AutoPremiumChest = p165
							SaveSettings()
						end
						spilled.AddToggle9(spilled.r85_6, spilled.s38, spilled.t66)
						spilled.Raids2 = spilled.t2.Raids
						spilled.r85_8 = spilled.Raids2
						spilled.AddToggle10 = spilled.Raids2.AddToggle
						spilled.s39 = "AutoFreeChest"
						spilled.t67 = {
							Title = "Start Free Chest"
						}
						spilled.AutoFreeChest = spilled.t1.AutoFreeChest or false
						spilled.t67.Default = spilled.AutoFreeChest
						spilled.t67.Callback = function(p166)
							spilled.v890 = p166
							spilled.t1.AutoFreeChest = p166
							SaveSettings()
						end
						spilled.AddToggle10(spilled.r85_8, spilled.s39, spilled.t67)
						spilled.v903 = false
						findButton = function(p167, p168)
							if p167 then
								searchRecursive = function(p169)
									if p169.Name == p168 and p169:IsA("GuiButton") then
										return p169
									end

									local v1291, v1292, v1293 = pairs(p169:GetChildren())
									local v1294

									repeat
										local v1295 = table.pack(v1291(v1292, v1293))

										if not v1295[1] then
											return nil
										end

										v1293 = v1295[1]
										v1294 = searchRecursive(v1295[2])
									until v1294

									return v1294
								end

								return searchRecursive(p167)
							end

							return nil
						end
						findButtonByText = function(p170, p171)
							if p170 then
								searchRecursive = function(p172)
									if p172:IsA("GuiButton") or p172:IsA("TextButton") then
										local Text = p172:FindFirstChild("Text") or p172.Text

										if Text and string.find(string.lower(tostring(Text)), string.lower(p171)) then
											return p172
										end
									end

									local v1297, v1298, v1299 = pairs(p172:GetChildren())
									local v1300

									repeat
										local v1301 = table.pack(v1297(v1298, v1299))

										if not v1301[1] then
											return nil
										end

										v1299 = v1301[1]
										v1300 = searchRecursive(v1301[2])
									until v1300

									return v1300
								end

								return searchRecursive(p170)
							end

							return nil
						end
						task.spawn(function()
							local Interface = spilled.PlayerGui:WaitForChild("Interface", 10)

							if not Interface then
								return
							end

							local v1303
							local v1304, v1305, v1306 = pairs({
								"Customisation.Family.Buttons_2.Roll",
								"Roll",
								"RollButton"
							})
							local exitTo
							local v1308

							repeat
								local v1309 = table.pack(v1304(v1305, v1306))

								if not v1309[1] then
									exitTo = 1

									break
								end

								v1306 = v1309[1]

								local v1310 = string.split(v1309[2], ".")

								v1308 = Interface

								local v1311, v1312, v1313 = pairs(v1310)

								while true do
									local v1314 = table.pack(v1311(v1312, v1313))

									if not v1314[1] then
										break
									end

									local v1315 = v1314[2]

									v1313 = v1314[1]
									v1308 = v1308 and v1308:FindFirstChild(v1315)
								end
							until v1308

							if exitTo == 1 then
								local v1316 = findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

								if v1316 then
									while true do
										if spilled.v903 then
											if not canClick(v1316) or not isActuallyVisible(v1316) then
												task.wait(1)

												continue
											end

											clickButton(v1316)
											task.wait(0.2 + math.random(0.1, 0.3))
										else
											task.wait(1)
										end
									end
								end
							else
								local exitTo2

								repeat
									if v1308:IsA("GuiButton") then
										v1303 = v1308

										break
									end

									exitTo2 = nil

									while true do
										local v1318 = table.pack(v1304(v1305, v1306))

										if not v1318[1] then
											break
										end

										v1306 = v1318[1]

										local v1319 = string.split(v1318[2], ".")

										v1308 = Interface

										local v1320, v1321, v1322 = pairs(v1319)

										while true do
											local v1323 = table.pack(v1320(v1321, v1322))

											if not v1323[1] then
												break
											end

											local v1324 = v1323[2]

											v1322 = v1323[1]
											v1308 = v1308 and v1308:FindFirstChild(v1324)
										end

										if v1308 then
											exitTo2 = 1

											break
										end
									end
								until exitTo2 ~= 1

								v1303 = v1303 or findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

								if v1303 then
									while true do
										if spilled.v903 then
											if not canClick(v1303) or not isActuallyVisible(v1303) then
												task.wait(1)

												continue
											end

											clickButton(v1303)
											task.wait(0.2 + math.random(0.1, 0.3))
										else
											task.wait(1)
										end
									end
								end
							end
						end)

						if game.PlaceId == 13379208636 then
							MainMenu = spilled.t2.MainMenu
							v153 = MainMenu
							AddToggle = MainMenu.AddToggle
							s4 = "AutoRollToggle"
							t11 = {
								Title = "Auto Roll"
							}
							AutoRoll = spilled.t1.AutoRoll or false
							t11.Default = AutoRoll
							t11.Callback = function(p173)
								spilled.v903 = p173
								spilled.t1.AutoRoll = p173
								SaveSettings()
							end
							AddToggle(v153, s4, t11)
						end

						getgenv().selectedMap = "Shiganshina"
						getgenv().selectedDifficulty = "Hard"
						getgenv().selectedObjective = "Skirmish"
						spilled.t52 = {}
						Missions = spilled.t2.Missions
						v159 = Missions
						AddDropdown = Missions.AddDropdown
						s5 = "MapDropdown"
						t12 = {
							Title = "Select Map",
							Values = {
								"Shiganshina",
								"Trost",
								"Outskirts",
								"Giant Forest",
								"Utgard",
								"Loading Docks",
								"Stohess"
							},
							Multi = false
						}
						SelectedMap = spilled.t1.SelectedMap or "Shiganshina"
						t12.Default = SelectedMap
						t12.Callback = function(p174)
							getgenv().selectedMap = p174
							spilled.t1.SelectedMap = p174
							SaveSettings()
						end
						AddDropdown(v159, s5, t12)
						Missions2 = spilled.t2.Missions
						v165 = Missions2
						AddDropdown2 = Missions2.AddDropdown
						s6 = "DifficultyDropdown"
						t13 = {
							Title = "Select Difficulty",
							Values = {
								"Easy",
								"Normal",
								"Hard",
								"Severe",
								"Aberrant"
							},
							Multi = false
						}
						spilled.SelectedDifficulty = spilled.t1.SelectedDifficulty or "Hard"
						t13.Default = spilled.SelectedDifficulty
						t13.Callback = function(p175)
							getgenv().selectedDifficulty = p175
							spilled.t1.SelectedDifficulty = p175
							SaveSettings()
						end
						AddDropdown2(v165, s6, t13)
						Missions3 = spilled.t2.Missions
						v170 = Missions3
						AddDropdown3 = Missions3.AddDropdown
						s7 = "ObjectiveDropdown"
						spilled.t68 = {
							Title = "Select Objective",
							Values = {
								"Skirmish",
								"Breach",
								"Protect",
								"Escort",
								"Defend",
								"Stall",
								"Guard",
								"Random"
							},
							Multi = false
						}
						spilled.SelectedObjective = spilled.t1.SelectedObjective or "Skirmish"
						spilled.t68.Default = spilled.SelectedObjective
						spilled.t68.Callback = function(p176)
							getgenv().selectedObjective = p176
							spilled.t1.SelectedObjective = p176
							SaveSettings()
						end
						AddDropdown3(v170, s7, spilled.t68)
						spilled.t53 = {}
						spilled.s32 = "No Perks"
						spilled.t53[1] = spilled.s32
						spilled.t53[2] = "No Skills"
						spilled.t53[3] = "No Talents"
						spilled.t53[4] = "Nightmare"
						spilled.t53[5] = "Oddball"
						spilled.t53[6] = "Injury Prone"
						spilled.t53[7] = "Chronic Injuries"
						spilled.t53[8] = "Fog"
						spilled.t53[9] = "Glass Cannon"
						spilled.t53[10] = "Time Trial"
						spilled.t53[11] = "Boring"
						spilled.t53[12] = "Simple"
						spilled.Missions = spilled.t2.Missions
						spilled.r91_4 = spilled.Missions
						spilled.AddDropdown = spilled.Missions.AddDropdown
						spilled.s33 = "ModifierDropdown"
						spilled.t54 = {
							Title = "Modifiers",
							Description = "Select mission modifiers",
							Values = spilled.t53,
							Multi = true
						}
						spilled.SelectedModifiers = spilled.t1.SelectedModifiers or {}
						spilled.t54.Default = spilled.SelectedModifiers
						spilled.t54.Callback = function(p177)
							local v1325, v1326, v1327 = ipairs(spilled.t53)

							while true do
								local v1328 = table.pack(v1325(v1326, v1327))

								if not v1328[1] then
									break
								end

								local v1329 = v1328[2]

								v1327 = v1328[1]

								if v1329 ~= "None" then
									spilled.t52[v1329] = false
								end
							end

							if table.find(p177, "None") then
								spilled.t52 = {}
								spilled.t1.SelectedModifiers = {}
								SaveSettings()

								if spilled.v19 then
									spilled.lib:Notify({
										Title = "Modifiers Updated",
										Content = "Selected: None",
										Duration = 3
									})
								end

								return
							end

							local v1330, v1331, v1332 = ipairs(p177)

							while true do
								local v1333 = table.pack(v1330(v1331, v1332))

								if not v1333[1] then
									break
								end

								local v1334 = v1333[2]

								v1332 = v1333[1]
								spilled.t52[v1334] = true
							end

							spilled.t1.SelectedModifiers = p177
							SaveSettings()

							if spilled.v19 then
								spilled.lib:Notify({
									Title = "Modifiers Updated",
									Content = "Selected: " .. table.concat(p177, ", "),
									Duration = 3
								})
							end
						end
						spilled.AddDropdown(spilled.r91_4, spilled.s33, spilled.t54)
						spilled.t2.Missions:AddButton({
							Title = "Start Mission (Lobby)",
							Callback = function()
								if not spilled.ReplicatedStorage:FindFirstChild("Missions") then
									return
								end

								spilled.GET:InvokeServer("Missions", "Open")
								task.wait(1.5)

								local t79 = {}
								local v1336, v1337, v1338 = ipairs(spilled.t53)
								local v1339 = v1336
								local v1340 = v1337
								local v1341 = v1338

								while true do
									local v1342 = table.pack(v1339(v1340, v1341))

									if not v1342[1] then
										break
									end

									local v1343 = v1342[2]

									v1341 = v1342[1]

									if spilled.t52[v1343] then
										table.insert(t79, v1343)
									end
								end

								spilled.v11:FireServer("S_Missions", "Create", {
									Name = getgenv().selectedMap,
									Difficulty = getgenv().selectedDifficulty,
									Type = "Missions",
									Objective = getgenv().selectedObjective
								})

								local v1344 = false
								local n22 = 0
								local v1346

								while n22 < 10 do
									local v1347, v1348, v1349 = pairs(spilled.ReplicatedStorage.Missions:GetChildren())

									while true do
										local v1350 = table.pack(v1347(v1348, v1349))

										if not v1350[1] then
											break
										end

										local v1351 = v1350[2]

										v1349 = v1350[1]

										local Leader = v1351:FindFirstChild("Leader")

										if Leader and Leader.Value == spilled.LocalPlayer.Name then
											v1346 = v1351
											v1344 = true

											break
										end
									end

									if v1344 then
										break
									end

									task.wait(1)
									n22 += 1
								end

								if v1344 and v1346 then
									local v1353, v1354, v1355 = ipairs(t79)
									local v1356 = table.pack(v1353(v1354, v1355))

									if not v1356[1] then
										task.wait(1)
										spilled.v11:FireServer("S_Missions", "Start")

										return
									end

									local v1357 = v1356[1]

									spilled.GET:InvokeServer("S_Missions", "Modify", v1356[2])

									local task_ = task

									while true do
										task_.wait(0.1)

										local v1359 = table.pack(v1353(v1354, v1357))

										if not v1359[1] then
											break
										end

										v1357 = v1359[1]
										spilled.GET:InvokeServer("S_Missions", "Modify", v1359[2])
										task_ = task
									end

									task.wait(1)
									spilled.v11:FireServer("S_Missions", "Start")
								end
							end
						})
						spilled.v819 = false
						spilled.v820 = false
						countAliveTitans = function()
							local Titans2 = workspace:FindFirstChild("Titans")

							if not Titans2 then
								return 0
							end

							local n23 = 0
							local v1362, v1363, v1364 = ipairs(Titans2:GetChildren())

							while true do
								local v1365 = table.pack(v1362(v1363, v1364))

								if not v1365[1] then
									break
								end

								v1364 = v1365[1]

								local Humanoid = (v1365[2]):FindFirstChild("Humanoid")

								if Humanoid and Humanoid.Health > 0 then
									n23 += 1
								end
							end

							return n23
						end
						enableAutoFeatures = function()
							if not spilled.v18 then
								spilled.v18 = true
								spilled.s1 = "Gliding"
								task.spawn(killFromAbove)
							end

							spilled.v20 = true

							if spilled.Gradient then
								spilled.v820 = true
								task.spawn(improvedAutoReload)
							end
						end
						disableAutoFeatures = function()
							spilled.v18 = false
							spilled.v20 = false
							spilled.v820 = false
						end
						autoCompleteMissionLoop = function()
							while spilled.v819 do
								if countAliveTitans() == 0 then
									if spilled.v19 then
										spilled.lib:Notify({
											Title = "Mission Automation",
											Content = "All titans eliminated!",
											Duration = 3
										})
									end

									disableAutoFeatures()

									break
								end

								enableAutoFeatures()
								task.wait(math.random(120, 180) / 100)
							end
						end
						spilled.Missions2 = spilled.t2.Missions
						spilled.r93_3 = spilled.Missions2
						spilled.AddToggle5 = spilled.Missions2.AddToggle
						spilled.s34 = "AutoCompleteMission"
						spilled.t56 = {
							Title = "Start Complete Mission"
						}
						spilled.AutoCompleteMission = spilled.t1.AutoCompleteMission or false
						spilled.t56.Default = spilled.AutoCompleteMission
						spilled.t56.Callback = function(p178)
							spilled.v819 = p178
							spilled.t1.AutoCompleteMission = p178
							SaveSettings()

							if p178 then
								spilled.lib:Notify({
									Title = "Warning",
									Content = "Mission automation may attract attention. Use wisely.",
									Duration = 5
								})
								task.spawn(autoCompleteMissionLoop)
							else
								disableAutoFeatures()
							end
						end
						spilled.AddToggle5(spilled.r93_3, spilled.s34, spilled.t56)
						improvedAutoReload = function()
							while spilled.v820 do
								task.wait(0.5)

								if spilled.Gradient then
									if spilled.Gradient.Offset.X <= -0.15 then
										pcall(function()
											spilled.GET:InvokeServer("Blades", "Reload")
										end)
										task.wait(1)
									end
								end
							end
						end
						handleAutoReloadToggle = function(p179)
							if not spilled.Gradient then
								return
							end

							spilled.v820 = p179
							spilled.t1.AutoReload = p179
							SaveSettings()

							if p179 then
								task.spawn(improvedAutoReload)
							end
						end
						spilled.Automation = spilled.t2.Automation
						spilled.r93_5 = spilled.Automation
						spilled.AddToggle6 = spilled.Automation.AddToggle
						spilled.s35 = "AutoReload"
						spilled.t57 = {
							Title = "Reload Blades"
						}
						spilled.AutoReload = spilled.t1.AutoReload or false
						spilled.t57.Default = spilled.AutoReload
						spilled.t57.Callback = handleAutoReloadToggle
						spilled.AddToggle6(spilled.r93_5, spilled.s35, spilled.t57)
						spilled.ok4, spilled.result4 = pcall(function()
							return spilled.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Storage", 5):WaitForChild("Skill", 5)
						end)

						if spilled.ok4 and spilled.result4 then
							spilled.r95_3 = require(spilled.result4)
						else
							spilled.r95_3 = {}
						end

						spilled.v825 = false
						spilled.t58 = {
							["14"] = {
								lastUsed = 0,
								initialDelay = 0
							},
							["23"] = {
								lastUsed = 0,
								initialDelay = 0.4
							}
						}
						spilled.v826, spilled.v827, spilled.v828 = pairs(spilled.t58)
						spilled.r98 = spilled.v826
						spilled.r99 = spilled.v827
						spilled.r100 = spilled.v828

						while true do
							local v1367 = table.pack(spilled.r98(spilled.r99, spilled.r100))

							if not v1367[1] then
								break
							end

							spilled.v830 = v1367[1]
							spilled.v831 = v1367[2]
							spilled.r100 = v1367[1]
							task.spawn(function()
								task.wait(spilled.v831.initialDelay)

								while true do
									task.wait(0.1)

									if spilled.v825 then
										local now = tick()
										local v1369 = typeof(spilled.r95_3) == "table"

										if v1369 then
											v1369 = spilled.r95_3[spilled.v830]

											if v1369 and v1369.Cooldown then
												if not (v1369.Cooldown <= now - spilled.v831.lastUsed) then
													continue
												end

												if pcall(function()
													spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
												end) then
													spilled.v831.lastUsed = tick()
												end
											end

											continue
										end

										if v1369 and v1369.Cooldown then
											if not (v1369.Cooldown <= now - spilled.v831.lastUsed) then
												continue
											end

											if pcall(function()
												spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
											end) then
												spilled.v831.lastUsed = tick()
											end
										end
									end
								end
							end)
						end

						spilled.Combat = spilled.t2.Combat
						spilled.r98_1 = spilled.Combat
						spilled.AddToggle7 = spilled.Combat.AddToggle
						spilled.s36 = "TitanRipper"
						spilled.t59 = {
							Title = "Titan Ripper"
						}
						spilled.TitanRipper = spilled.t1.TitanRipper or false
						spilled.t59.Default = spilled.TitanRipper
						spilled.t59.Callback = function(p180)
							spilled.v825 = p180
							spilled.t1.TitanRipper = p180
							SaveSettings()

							if p180 then
								local v1370, v1371, v1372 = pairs(spilled.t58)

								while true do
									local v1373 = table.pack(v1370(v1371, v1372))

									if not v1373[1] then
										break
									end

									local v1374 = v1373[2]

									v1372 = v1373[1]
									v1374.lastUsed = 0
									v1374.initialDelayDone = false
								end

								resizeNapes()
								spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
									if descendant:IsA("BasePart") and descendant.Name == "Nape" then
										task.wait(0.1)
										descendant.Size = spilled.vector3
										descendant.CFrame = descendant.CFrame
									end
								end)
							elseif spilled.connection then
								spilled.connection:Disconnect()
								spilled.connection = nil
							end
						end
						spilled.AddToggle7(spilled.r98_1, spilled.s36, spilled.t59)
						spilled.tostring = tostring
						spilled.v838 = identifyexecutor() or ""
						spilled.v839 = spilled.tostring(spilled.v838)
						spilled.v840 = ({
							Zenith = true,
							Volt = true,
							Wave = true,
							Potassium = true,
							Seliware = true,
							SirHurt = true,
							Hydrogen = "macOS",
							MacSploit = "macOS"
						})[spilled.v839]

						if spilled.v840 == "macOS" then
							spilled.lib:Notify({
								Title = "Premium Vxeze Hub",
								Content = "Paid Executor (macOS)",
								SubContent = "Executor: " .. spilled.v839,
								Duration = 5
							})
							spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

							if spilled.CustomScreenGui2 then
								spilled.CustomScreenGui2:Destroy()
							end

							spilled.ScreenGui2 = Instance.new("ScreenGui")
							spilled.ScreenGui2.Name = "CustomScreenGui"
							spilled.ScreenGui2.Parent = spilled.PlayerGui
						elseif spilled.v840 then
							spilled.lib:Notify({
								Title = "Premium Vxeze Hub",
								Content = "Paid Executor (Windows)",
								SubContent = "Executor: " .. spilled.v839,
								Duration = 5
							})
							spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

							if spilled.CustomScreenGui2 then
								spilled.CustomScreenGui2:Destroy()
							end

							spilled.ScreenGui2 = Instance.new("ScreenGui")
							spilled.ScreenGui2.Name = "CustomScreenGui"
							spilled.ScreenGui2.Parent = spilled.PlayerGui
						else
							spilled.lib:Notify({
								Title = "Premium Vxeze Hub",
								Content = "Free Executor (Windows/Mobile)",
								SubContent = "Executor: " .. spilled.v839,
								Duration = 5
							})
							spilled.CustomScreenGui3 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

							if spilled.CustomScreenGui3 then
								spilled.CustomScreenGui3:Destroy()
							end

							spilled.ScreenGui2 = Instance.new("ScreenGui")
							spilled.ScreenGui2.Name = "CustomScreenGui"
							spilled.ScreenGui2.Parent = spilled.PlayerGui
						end

						spilled.Frame2 = Instance.new("Frame")
						spilled.Frame2.Name = "BorderFrame"
						spilled.Frame2.Parent = spilled.ScreenGui2
						spilled.Frame2.Size = UDim2.new(0, 52, 0, 52)
						spilled.Frame2.Position = UDim2.new(0, 50, 0, 50)
						spilled.Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
						spilled.Frame2.BackgroundTransparency = 0
						spilled.Frame2.BorderSizePixel = 2
						spilled.Frame2.BorderColor3 = Color3.fromRGB(0, 255, 255)
						spilled.UICorner3 = Instance.new("UICorner")
						spilled.UICorner3.CornerRadius = UDim.new(1, 0)
						spilled.UICorner3.Parent = spilled.Frame2
						spilled.ImageButton2 = Instance.new("ImageButton")
						spilled.ImageButton2.Name = "CustomButton"
						spilled.ImageButton2.Parent = spilled.Frame2
						spilled.ImageButton2.Size = UDim2.new(1, -4, 1, -4)
						spilled.ImageButton2.Position = UDim2.new(0.5, 0, 0.5, 0)
						spilled.ImageButton2.AnchorPoint = Vector2.new(0.5, 0.5)
						spilled.ImageButton2.BackgroundTransparency = 1
						spilled.ImageButton2.Image = "rbxassetid://91742863926517"
						spilled.UICorner4 = Instance.new("UICorner")
						spilled.UICorner4.CornerRadius = UDim.new(1, 0)
						spilled.UICorner4.Parent = spilled.ImageButton2
						spilled.UIStroke2 = Instance.new("UIStroke")
						spilled.UIStroke2.Thickness = 2
						spilled.UIStroke2.Color = Color3.fromRGB(0, 255, 255)
						spilled.UIStroke2.Parent = spilled.Frame2
						spilled.UIStroke2.Enabled = false
						spilled.v841 = false
						game:GetService("ContentProvider"):PreloadAsync({ spilled.ImageButton2.Image }, function()
							spilled.v841 = true
						end)
						spilled.v842 = false
						spilled.Position3 = nil
						spilled.Position4 = nil
						spilled.Size2 = spilled.ImageButton2.Size
						spilled.v843 = false
						spilled.ImageButton2.InputBegan:Connect(function(input)
							if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
								spilled.v842 = true
								spilled.Position3 = input.Position
								spilled.Position4 = spilled.Frame2.Position
								spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
									Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 0.9, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 0.9)
								}):Play()
								input.Changed:Connect(function()
									if input.UserInputState == Enum.UserInputState.End then
										spilled.v842 = false

										local t80 = {
											Size = spilled.Size2
										}

										spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t80):Play()
									end
								end)
							end
						end)
						spilled.ImageButton2.InputChanged:Connect(function(input)
							if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and spilled.v842 then
								local v1376 = input.Position - spilled.Position3
								local uDim2 = UDim2.new(spilled.Position4.X.Scale, spilled.Position4.X.Offset + v1376.X, spilled.Position4.Y.Scale, spilled.Position4.Y.Offset + v1376.Y)

								spilled.TweenService:Create(spilled.Frame2, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
									Position = uDim2
								}):Play()
							end
						end)
						spilled.ImageButton2.MouseButton1Click:Connect(function()
							spilled.v843 = not spilled.v843
							spilled.UIStroke2.Enabled = spilled.v843

							if not spilled.v841 then
								return
							end

							if spilled.VirtualInputManager then
								task.defer(function()
									spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
									spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
								end)
							end
						end)
						spilled.ImageButton2.MouseEnter:Connect(function()
							spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
								Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 1.1, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 1.1)
							}):Play()
						end)
						spilled.ImageButton2.MouseLeave:Connect(function()
							local t81 = {
								Size = spilled.Size2
							}

							spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t81):Play()
						end)
						spilled.v845 = nil
						spilled.v846 = false
						spilled.s30 = ""
						spilled.v531 = false
						formatWithCommas = function(p181)
							local v1379 = tonumber(p181)

							if not v1379 then
								return "0"
							end

							local v1380 = tostring(v1379)
							local v1381

							repeat
								v1380, v1381 = v1380:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
							until v1381 == 0

							return v1380
						end
						spilled.t62 = {
							Serum = {
								"Attack Serum",
								"Armored Serum",
								"Female Serum"
							}
						}
						getDropQuantity = function(p182)
							local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
							local Interface = PlayerGui and PlayerGui:FindFirstChild("Interface")
							local Rewards = Interface and Interface:FindFirstChild("Rewards")
							local Main = Rewards and Rewards:FindFirstChild("Main")
							local Info = Main and Main:FindFirstChild("Info")
							local Main2 = Info and Info:FindFirstChild("Main")
							local Items = Main2 and Main2:FindFirstChild("Items")
							local n24 = 0

							if Items then
								local v1390, v1391, v1392 = ipairs(spilled.t62[p182] or { p182 })
								local v1393 = table.pack(v1390(v1391, v1392))

								if not v1393[1] then
									return tostring(n24)
								end

								local v1394 = v1393[2]
								local v1395 = v1393[1]

								while true do
									local v1396, v1397, v1398 = ipairs(Items:GetChildren())

									while true do
										local v1399 = table.pack(v1396(v1397, v1398))

										if not v1399[1] then
											break
										end

										local v1400 = v1399[2]

										v1398 = v1399[1]

										if v1400.Name == v1394 then
											local v1401, v1402, v1403 = pairs(v1400:GetDescendants())

											while true do
												local v1404 = table.pack(v1401(v1402, v1403))

												if not v1404[1] then
													break
												end

												local v1405 = v1404[2]

												v1403 = v1404[1]

												if v1405:IsA("TextLabel") then
													local match = v1405.Text:match("[%d,.]+")

													if match then
														local v1407 = match:gsub(",", "")
														local v1408 = tonumber(v1407)

														if v1408 then
															n24 += v1408
														end
													end
												end
											end
										end
									end

									local v1409 = table.pack(v1390(v1391, v1395))

									if not v1409[1] then
										break
									end

									v1394 = v1409[2]
									v1395 = v1409[1]
								end
							end

							return tostring(n24)
						end
						sendMissionCompleteWebhook = function()
							local v1410 = getRetryButton()

							if not isActuallyVisible(v1410) then
								return
							end

							local Amount = getText("Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount")

							if Amount ~= "0" then
								if Amount ~= spilled.v845 then
									spilled.v845 = Amount

									local Gold = getDropQuantity("Gold")
									local xp = getDropQuantity("XP")
									local bpXp = getDropQuantity("BP_XP")
									local Gems = getDropQuantity("Gems")
									local Serum = getDropQuantity("Serum")
									local Scarf = getDropQuantity("Scarf")
									local Common_Perk = getDropQuantity("Common_Perk")
									local Rare_Perk = getDropQuantity("Rare_Perk")
									local Epic_Perk = getDropQuantity("Epic_Perk")
									local Legendary_Perk = getDropQuantity("Legendary_Perk")
									local Prestige_Scroll = getDropQuantity("Prestige_Scroll")
									local Secret_Perk = getDropQuantity("Secret_Perk")
									local Amount2 = getText("Interface.Rewards.Main.Info.Main.Stats.Damage_Dealt.Amount")
									local Amount3 = getText("Interface.Rewards.Main.Info.Main.Stats.Titans_Killed.Amount")
									local Amount4 = getText("Interface.Rewards.Main.Info.Main.Stats.Critical_Hits.Amount")
									local sentAt = os.date("%d-%b-%Y %I:%M %p")
									local t82 = {
										title = "Mission Completed! | Vxeze Hub",
										thumbnail = {
											url = "https://cdn.discordapp.com/attachments/1267902834121379851/1421078917464461352/IMG_1745.gif?ex=69467860&is=694526e0&hm=18fcc4bfff963669954d819f0e7100d023455484db51e318295df428514ddcca&"
										},
										fields = {
											{
												name = "**User:**",
												value = spilled.LocalPlayer.Name,
												inline = false
											},
											{
												name = "**Stats:**",
												value = string.format([[%s Time Taken
%s Damage Dealt
%s Titan Kills
%s Critical Hits]], Amount, formatWithCommas(Amount2:gsub(",", "")), Amount3, Amount4),
												inline = true
											},
											{
												name = "**Rewards:**",
												value = string.format("%s Gold\n%s XP\n%s Gems", formatWithCommas(Gold), formatWithCommas(xp), formatWithCommas(Gems)),
												inline = true
											},
											{
												name = "**Drops:**",
												value = string.format([[Battle Pass XP: %s
Common Perks: %s
Rare Perks: %s
Epic Perks: %s
Legendary Perks: %s
Prestige Scroll: %s]], formatWithCommas(bpXp), formatWithCommas(Common_Perk), formatWithCommas(Rare_Perk), formatWithCommas(Epic_Perk), formatWithCommas(Legendary_Perk), formatWithCommas(Prestige_Scroll)),
												inline = true
											},
											{
												name = "**Special Rewards:**",
												value = string.format("Serum: %s\nMythical Perk: %s\nScarf: %s", formatWithCommas(Serum), formatWithCommas(Secret_Perk), formatWithCommas(Scarf)),
												inline = false
											}
										},
										footer = {
											text = "Sent at: " .. sentAt
										}
									}
									local content = (tonumber(Serum) or 0) > 0

									if not content then
										content = (tonumber(Secret_Perk) or 0) > 0
									end

									if not content then
										content = (tonumber(Scarf) or 0) > 0
									end

									local t83 = {
										content = content or nil,
										embeds = { t82 }
									}

									pcall(function()
										request({
											Url = "https://discord.com/api/webhooks/1451557055918899232/89Zgwi0P6VwsN23-zTHYuF3HtYzBl0DJ-yjCjcD7Pgsy7seF3w-xsTrktD-mymmj7jwM",
											Method = "POST",
											Headers = {
												["Content-Type"] = "application/json"
											},
											Body = spilled.v10:JSONEncode(t83)
										})
									end)

									if spilled.v846 and spilled.s30 ~= "" then
										pcall(function()
											request({
												Url = spilled.s30,
												Method = "POST",
												Headers = {
													["Content-Type"] = "application/json"
												},
												Body = spilled.v10:JSONEncode(t83)
											})
										end)
									end

									return
								end
							end
						end
						task.spawn(function()
							while true do
								sendMissionCompleteWebhook()
								task.wait(1)
							end
						end)
						spilled.Webhook2 = spilled.t2.Webhook
						spilled.r122 = spilled.Webhook2
						spilled.AddToggle8 = spilled.Webhook2.AddToggle
						spilled.s37 = "SendWebhookToggle"
						spilled.t65 = {
							Title = "Enable Webhook Notifications"
						}
						spilled.SendWebhook = spilled.t1.SendWebhook or false
						spilled.t65.Default = spilled.SendWebhook
						spilled.t65.Callback = function(p183)
							spilled.v846 = p183
							spilled.t1.SendWebhook = p183
							SaveSettings()
						end
						spilled.AddToggle8(spilled.r122, spilled.s37, spilled.t65)
						spilled.Webhook3 = spilled.t2.Webhook
						spilled.r122_6 = spilled.Webhook3
						spilled.AddToggle4 = spilled.Webhook3.AddToggle
						spilled.s31 = "DisplayUsernameToggle"
					end
				end
			end
		else
			spilled.t10.Default = false
			spilled.t10.Callback = handleAutoRefillToggle
			spilled.AddToggle(spilled.v151, spilled.s3, spilled.t10)
			spilled.v245 = false
			updateNavigation = function(p184)
				if p184 then
					spilled.GuiService.SelectedObject = p184
				end
			end
			pressRetryKey = function(p185)
				updateNavigation(p185)
				spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
				spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
				task.wait(0.01)
				updateNavigation(nil)
			end
			shouldClickRetry = function()
				local Interface = spilled.LocalPlayer:FindFirstChild("PlayerGui") and spilled.LocalPlayer.PlayerGui:FindFirstChild("Interface")
				local Rewards = Interface and Interface:FindFirstChild("Rewards")
				local Main = Rewards and Rewards:FindFirstChild("Main")
				local Info = Main and Main:FindFirstChild("Info")
				local Main2 = Info and Info:FindFirstChild("Main")
				local Buttons = Main2 and Main2:FindFirstChild("Buttons")
				local Retry = Buttons and Buttons:FindFirstChild("Retry")

				if Retry and Rewards and Rewards.Visible and Main and Main.Visible and Retry.Visible and Retry.AbsoluteSize.Magnitude > 10 then
					return Retry
				end

				return nil
			end
			task.spawn(function()
				while true do
					if spilled.v245 then
						local v1438 = shouldClickRetry()

						if v1438 then
							task.wait(1)

							if shouldClickRetry() then
								pressRetryKey(v1438)
								task.wait(3.5)
							end
						end
					end

					task.wait(0.5)
				end
			end)

			do
				local Automation2 = spilled.t2.Automation

				spilled.v254 = Automation2
				spilled.AddToggle2 = Automation2.AddToggle
			end

			spilled.s17 = "AutoRetryToggle"
			spilled.t24 = {
				Title = "Start Retry"
			}
			default = spilled.t1.AutoRetry

			if default then
				spilled.t24.Default = default
				spilled.t24.Callback = function(p186)
					spilled.v245 = p186
					spilled.t1.AutoRetry = p186
					SaveSettings()
				end
				spilled.AddToggle2(spilled.v254, spilled.s17, spilled.t24)
				u174 = false
				thread = nil
				thread2 = nil
				u177 = nil
				Automation = spilled.t2.Automation
				v179 = Automation
				AddToggle2 = Automation.AddToggle
				s8 = "AutoEscape"
				t14 = {
					Title = "Auto Escape"
				}
				AutoEscape = spilled.t1.AutoEscape or false
				t14.Default = AutoEscape
				t14.Callback = function(p187)
					u174 = p187
					spilled.t1.AutoEscape = p187
					SaveSettings()

					if u174 then
						thread = task.spawn(function()
							while u174 do
								local Interface = spilled.PlayerGui:FindFirstChild("Interface")
								local Buttons = Interface and Interface:FindFirstChild("Buttons")

								if Buttons then
									local children = Buttons:GetChildren()

									if #children > 0 then
										local v1443 = children[1]

										if v1443 ~= u177 then
											u177 = v1443
											spilled.v11:FireServer("Attacks", "Slash_Escape")
										end
									else
										u177 = nil
									end
								else
									u177 = nil
								end

								task.wait(0.1)
							end
						end)
						thread2 = task.spawn(function()
							while u174 do
								local Interface = spilled.PlayerGui:FindFirstChild("Interface")
								local Buttons = Interface and Interface:FindFirstChild("Buttons")

								if Buttons then
									local v1446, v1447, v1448 = pairs(Buttons:GetChildren())

									while true do
										local v1449 = table.pack(v1446(v1447, v1448))

										if not v1449[1] then
											break
										end

										local v1450 = v1449[2]

										v1448 = v1449[1]
										v1450:Destroy()
									end
								end

								task.wait(0.1)
							end
						end)
					else
						u174 = false
						u177 = nil
					end
				end
				AddToggle2(v179, s8, t14)
				Utilities = spilled.t2.Utilities
				v185 = Utilities
				AddToggle3 = Utilities.AddToggle
				s9 = "ToggleNotifications"
				t15 = {
					Title = "Notifications"
				}
				Notifications = spilled.t1.Notifications or false
				t15.Default = Notifications
				t15.Callback = function(p188)
					spilled.v19 = p188
					spilled.t1.Notifications = p188
					SaveSettings()
				end
				AddToggle3(v185, s9, t15)
				aristo_deletemap = spilled.ReplicatedStorage:FindFirstChild("aristo_deletemap") or Instance.new("Folder")
				aristo_deletemap.Name = "aristo_deletemap"
				aristo_deletemap.Parent = spilled.ReplicatedStorage
				Utilities2 = spilled.t2.Utilities
				v192 = Utilities2
				AddToggle4 = Utilities2.AddToggle
				s10 = "DeleteMap"
				t16 = {
					Title = "Delete Map"
				}
				DeleteMap = spilled.t1.DeleteMap or false
				t16.Default = DeleteMap
				t16.Callback = function(p189)
					spilled.t1.DeleteMap = p189
					SaveSettings()

					if p189 then
						local Climbable = workspace:FindFirstChild("Climbable")

						if Climbable then
							local Folder = Instance.new("Folder")

							Folder.Name = "Climbable"
							Folder.Parent = workspace
							Climbable.Parent = aristo_deletemap
						end

						local Unclimbable = workspace:FindFirstChild("Unclimbable")

						if Unclimbable then
							local v1454, v1455, v1456 = ipairs(Unclimbable:GetChildren())

							while true do
								local v1457 = table.pack(v1454(v1455, v1456))

								if not v1457[1] then
									break
								end

								local v1458 = v1457[2]

								v1456 = v1457[1]

								local Name = v1458.Name

								if Name ~= "Reloads" and Name ~= "Objective" and Name ~= "Cutscene" and not v1458:IsA("Terrain") and (not v1458:IsA("BasePart") or not (v1458.Size.Magnitude > 100)) then
									pcall(function()
										v1458.Parent = aristo_deletemap
									end)
								end
							end

							local Objective = Unclimbable:FindFirstChild("Objective")

							if Objective then
								local Guard = Objective:FindFirstChild("Guard")

								if Guard then
									local Collider = Guard:FindFirstChild("Collider")

									if Collider and Collider:IsA("BasePart") then
										Collider.CanTouch = false
										Collider.CanCollide = false
										Collider.Transparency = 1
									end
								end
							end
						end
					else
						local v1463, v1464, v1465 = ipairs(aristo_deletemap:GetChildren())

						while true do
							local v1466 = table.pack(v1463(v1464, v1465))

							if not v1466[1] then
								break
							end

							local v1467 = v1466[2]

							v1465 = v1466[1]

							if v1467.Name == "Climbable" then
								v1467.Parent = workspace
							elseif v1467:IsA("Instance") then
								v1467.Parent = workspace:FindFirstChild("Unclimbable") or workspace
							end
						end
					end
				end
				AddToggle4(v192, s10, t16)
				u197 = false
				Utilities3 = spilled.t2.Utilities
				v199 = Utilities3
				AddToggle5 = Utilities3.AddToggle
				s11 = "FailSafe"
				t17 = {
					Title = "Fail Safe"
				}
				FailSafe = spilled.t1.FailSafe or false
				t17.Default = FailSafe
				t17.Callback = function(p190)
					u197 = p190
					spilled.t1.FailSafe = p190
					SaveSettings()

					if p190 then
						task.delay(180, function()
							if u197 then
								pcall(function()
									spilled.GET:InvokeServer("Functions", "Retry", "Add")
								end)
							end
						end)
					end
				end
				AddToggle5(v199, s11, t17)
				Utilities4 = spilled.t2.Utilities
				v205 = Utilities4
				AddToggle6 = Utilities4.AddToggle
				s12 = "AntiInjuries"
				t18 = {
					Title = "Anti Injuries"
				}
				AntiInjuries = spilled.t1.AntiInjuries or false
				t18.Default = AntiInjuries
				t18.Callback = function(p191)
					spilled.t1.AntiInjuries = p191
					SaveSettings()

					if p191 then
						local Injuries = (spilled.LocalPlayer.Character or spilled.LocalPlayer.CharacterAdded:Wait()):WaitForChild("Injuries", 10)

						if not Injuries then
							return
						end

						local v1469, v1470, v1471 = pairs(Injuries:GetChildren())

						while true do
							local v1472 = table.pack(v1469(v1470, v1471))

							if not v1472[1] then
								break
							end

							local v1473 = v1472[2]

							v1471 = v1472[1]
							v1473:Destroy()
						end

						getgenv().AntiInjuryConnection = Injuries.ChildAdded:Connect(function(child)
							task.wait()
							child:Destroy()
						end)
					elseif getgenv().AntiInjuryConnection then
						getgenv().AntiInjuryConnection:Disconnect()
						getgenv().AntiInjuryConnection = nil
					end
				end
				AddToggle6(v205, s12, t18)
				connection = nil
				Utilities5 = spilled.t2.Utilities
				v212 = Utilities5
				AddToggle7 = Utilities5.AddToggle
				s13 = "RemoveDamageText"
				t19 = {
					Title = "Remove Damage Text"
				}
				RemoveDamageText = spilled.t1.RemoveDamageText or false
				t19.Default = RemoveDamageText
				t19.Callback = function(p192)
					spilled.t1.RemoveDamageText = p192
					SaveSettings()

					if p192 then
						local v1474, v1475, v1476 = pairs(spilled.Interface:GetDescendants())

						while true do
							local v1477 = table.pack(v1474(v1475, v1476))

							if not v1477[1] then
								break
							end

							local v1478 = v1477[2]

							v1476 = v1477[1]

							if v1478:IsA("TextLabel") and v1478.Name == "Number" then
								v1478.Visible = false
							end
						end

						connection = spilled.Interface.DescendantAdded:Connect(function(descendant)
							if descendant:IsA("TextLabel") and descendant.Name == "Number" then
								descendant.Visible = false
							end
						end)
					elseif connection then
						connection:Disconnect()
						connection = nil
					end
				end
				AddToggle7(v212, s13, t19)
				spilled.t2.Utilities:AddButton({
					Title = "Return to Lobby",
					Callback = function()
						spilled.TeleportService:Teleport(14916516914, spilled.LocalPlayer)
					end
				})
				spilled.t2.Utilities:AddButton({
					Title = "Return to Main Menu",
					Callback = function()
						spilled.TeleportService:Teleport(13379208636, spilled.LocalPlayer)
					end
				})
				spilled.t2.Utilities:AddButton({
					Title = "Force Retry",
					Callback = function()
						pcall(function()
							spilled.GET:InvokeServer("Functions", "Retry", "Add")
						end)
					end
				})
				spilled.vector3 = Vector3.new(50, 50, 50)
				t20 = {}
				spilled.connection = nil
				resizeNapes = function()
					local v1479, v1480, v1481 = pairs(workspace:GetDescendants())

					while true do
						local v1482 = table.pack(v1479(v1480, v1481))

						if not v1482[1] then
							break
						end

						local v1483 = v1482[2]

						v1481 = v1482[1]

						if v1483:IsA("BasePart") and v1483.Name == "Nape" then
							if not t20[v1483] then
								t20[v1483] = v1483.Size
							end

							v1483.Size = spilled.vector3
							v1483.CFrame = v1483.CFrame
						end
					end
				end
				Visual = spilled.t2.Visual
				v219 = Visual
				AddToggle8 = Visual.AddToggle
				s14 = "NapeExtend"
				t21 = {
					Title = "Nape Extender"
				}
				NapeExtend = spilled.t1.NapeExtend or false
				t21.Default = NapeExtend
				t21.Callback = function(p193)
					spilled.t1.NapeExtend = p193
					SaveSettings()

					if p193 then
						spilled.lib:Notify({
							Title = "Warning",
							Content = "Nape Extender is highly detectable. Use with caution.",
							Duration = 5
						})
						resizeNapes()
						spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
							if descendant:IsA("BasePart") and descendant.Name == "Nape" then
								task.wait(0.1)

								if not t20[descendant] then
									t20[descendant] = descendant.Size
								end

								descendant.Size = spilled.vector3
								descendant.CFrame = descendant.CFrame
							end
						end)
					else
						if spilled.connection then
							spilled.connection:Disconnect()
							spilled.connection = nil
						end

						local v1484, v1485, v1486 = pairs(t20)

						while true do
							local v1487 = table.pack(v1484(v1485, v1486))

							if not v1487[1] then
								break
							end

							local v1488 = v1487[1]
							local v1489 = v1487[2]

							v1486 = v1487[1]

							if v1488 and v1488.Parent then
								v1488.Size = v1489
							end
						end

						t20 = {}
					end
				end
				AddToggle8(v219, s14, t21)
				u224 = false
				color3 = Color3.fromRGB(100, 100, 100)
				vector3 = Vector3.new(10, 10, 10)
				createNapeESP = function(p194)
					if not p194:FindFirstChild("NapeESP") then
						local BoxHandleAdornment = Instance.new("BoxHandleAdornment")

						BoxHandleAdornment.Name = "NapeESP"
						BoxHandleAdornment.Adornee = p194
						BoxHandleAdornment.AlwaysOnTop = true
						BoxHandleAdornment.ZIndex = 5
						BoxHandleAdornment.Size = vector3
						BoxHandleAdornment.Transparency = 0.5
						BoxHandleAdornment.Color3 = color3
						BoxHandleAdornment.Parent = p194
					end
				end
				applyNapeESP = function()
					local Titans2 = workspace:FindFirstChild("Titans")

					if not Titans2 then
						return
					end

					local v1492, v1493, v1494 = ipairs(Titans2:GetChildren())

					while true do
						local v1495 = table.pack(v1492(v1493, v1494))

						if not v1495[1] then
							break
						end

						v1494 = v1495[1]

						local Hitboxes = (v1495[2]):FindFirstChild("Hitboxes")

						if Hitboxes then
							local Hit = Hitboxes:FindFirstChild("Hit")

							if Hit then
								local Nape = Hit:FindFirstChild("Nape")

								if Nape and Nape:IsA("BasePart") then
									createNapeESP(Nape)
								end
							end
						end
					end
				end
				removeAllNapeESP = function()
					local Titans2 = workspace:FindFirstChild("Titans")

					if not Titans2 then
						return
					end

					local v1500, v1501, v1502 = ipairs(Titans2:GetChildren())

					while true do
						local v1503 = table.pack(v1500(v1501, v1502))

						if not v1503[1] then
							break
						end

						v1502 = v1503[1]

						local Hitboxes = (v1503[2]):FindFirstChild("Hitboxes")

						if Hitboxes then
							local Hit = Hitboxes:FindFirstChild("Hit")

							if Hit then
								local Nape = Hit:FindFirstChild("Nape")

								if Nape and Nape:FindFirstChild("NapeESP") then
									Nape.NapeESP:Destroy()
								end
							end
						end
					end
				end
				updateNapeESPColor = function()
					local Titans2 = workspace:FindFirstChild("Titans")

					if not Titans2 then
						return
					end

					local v1508, v1509, v1510 = ipairs(Titans2:GetChildren())

					while true do
						local v1511 = table.pack(v1508(v1509, v1510))

						if not v1511[1] then
							break
						end

						v1510 = v1511[1]

						local Hitboxes = (v1511[2]):FindFirstChild("Hitboxes")

						if Hitboxes then
							local Hit = Hitboxes:FindFirstChild("Hit")

							if Hit then
								local Nape = Hit:FindFirstChild("Nape")

								if Nape then
									local NapeESP2 = Nape:FindFirstChild("NapeESP")

									if NapeESP2 then
										NapeESP2.Color3 = color3
									end
								end
							end
						end
					end
				end
				Titans = workspace:FindFirstChild("Titans")

				if Titans then
					Titans.ChildAdded:Connect(function(child)
						if not u224 then
							return
						end

						task.wait(0.5)

						local Hitboxes = child:FindFirstChild("Hitboxes")

						if Hitboxes then
							local Hit = Hitboxes:FindFirstChild("Hit")

							if Hit then
								local Nape = Hit:FindFirstChild("Nape")

								if Nape then
									createNapeESP(Nape)
								end
							end
						end
					end)
				end

				Visual2 = spilled.t2.Visual
				v229 = Visual2
				AddToggle9 = Visual2.AddToggle
				s15 = "NapeESP"
				t22 = {
					Title = "Nape ESP"
				}
				NapeESP = spilled.t1.NapeESP or false
				t22.Default = NapeESP
				t22.Callback = function(p195)
					u224 = p195
					spilled.t1.NapeESP = p195
					SaveSettings()

					if p195 then
						applyNapeESP()
					else
						removeAllNapeESP()
					end
				end
				AddToggle9(v229, s15, t22)
				Visual3 = spilled.t2.Visual
				v235 = Visual3
				AddColorpicker = Visual3.AddColorpicker
				s16 = "ESPColorPicker"
				t23 = {
					Title = "ESP Color"
				}
				ESPColor = spilled.t1.ESPColor or color3
				t23.Default = ESPColor
				ESPColorPicker = AddColorpicker(v235, s16, t23)
				ESPColorPicker:OnChanged(function(p196)
					color3 = p196
					spilled.t1.ESPColor = p196
					SaveSettings()
					updateNapeESPColor()
				end)
				v241 = ESPColorPicker
				SetValueRGB = ESPColorPicker.SetValueRGB
				ESPColor2 = spilled.t1.ESPColor or Color3.fromRGB(100, 100, 100)
				SetValueRGB(v241, ESPColor2)
				Skip = spilled.Interface and spilled.Interface:FindFirstChild("Skip")
				spilled.v348 = false
				shouldClickSkip = function()
					return Skip and Skip.Visible and Skip.AbsoluteSize.Magnitude > 10
				end
				pressSkipKey = function()
					updateNavigation(Skip)
					spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
					spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
					task.wait(0.01)
					updateNavigation(nil)
				end
				task.spawn(function()
					while true do
						if spilled.v348 then
							if shouldClickSkip() then
								pressSkipKey()
								task.wait(1)
							end
						end

						task.wait(0.5)
					end
				end)
				Raids = spilled.t2.Raids
				spilled.v349 = Raids
				spilled.AddToggle3 = Raids.AddToggle
				spilled.s18 = "AutoSkipCutscene"
				spilled.t26 = {
					Title = "Auto Skip Cutscene"
				}
				spilled.v889 = spilled.t1.AutoSkipCutscene

				if spilled.v889 then
					spilled.t26.Default = spilled.v889
					spilled.t26.Callback = function(p197)
						spilled.v348 = p197
						spilled.t1.AutoSkipCutscene = p197
						SaveSettings()
					end
					spilled.AddToggle3(spilled.v349, spilled.s18, spilled.t26)
					spilled.v890 = false
					spilled.v891 = false
					canClick = function(p198)
						return p198 and p198.Visible and p198.AbsoluteSize.Magnitude > 10
					end
					isActuallyVisible = function(p199)
						if not p199 then
							return false
						end

						local Parent = p199

						while true do
							if not Parent then
								return p199.AbsoluteSize.Magnitude > 10
							end

							if Parent == spilled.PlayerGui then
								return p199.AbsoluteSize.Magnitude > 10
							end

							local ok, result = pcall(function()
								return Parent.Visible
							end)

							if not ok or result then
								Parent = Parent.Parent

								continue
							end

							break
						end

						return false
					end
					clickButton = function(p200)
						if not p200 then
							return false
						end

						local AbsolutePosition = p200.AbsolutePosition
						local AbsoluteSize = p200.AbsoluteSize
						local guiInset = spilled.GuiService:GetGuiInset()
						local v1525 = AbsolutePosition.X + AbsoluteSize.X / 2
						local v1526 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

						spilled.VirtualInputManager:SendMouseMoveEvent(v1525, v1526, game)
						task.wait(0.05)
						spilled.VirtualInputManager:SendMouseButtonEvent(v1525, v1526, 0, true, game, 0)
						task.wait(0.05)
						spilled.VirtualInputManager:SendMouseButtonEvent(v1525, v1526, 0, false, game, 0)

						return true
					end
					task.spawn(function()
						local Chests = spilled.Interface:WaitForChild("Chests")
						local Free = Chests:WaitForChild("Free")
						local Finish = Chests:WaitForChild("Finish")

						while true do
							if spilled.v890 then
								if isActuallyVisible(Finish) then
									if canClick(Free) then
										clickButton(Free)
										task.wait(7 + math.random(0.5, 1))
									end

									if canClick(Finish) then
										clickButton(Finish)
										task.wait(2)
									end

									while isActuallyVisible(Finish) do
										task.wait(1)
									end

									continue
								end
							end

							task.wait(1)
						end
					end)
					task.spawn(function()
						local Chests = spilled.Interface:WaitForChild("Chests")
						local Premium = Chests:WaitForChild("Premium")
						local Finish = Chests:WaitForChild("Finish")

						while true do
							if spilled.v891 and isActuallyVisible(Finish) then
								if canClick(Premium) then
									clickButton(Premium)
									task.wait(7 + math.random(0.5, 1))
								end

								if canClick(Finish) then
									clickButton(Finish)
									task.wait(2)
								end

								while isActuallyVisible(Finish) do
									task.wait(1)
								end
							else
								task.wait(1)
							end
						end
					end)
					spilled.Raids = spilled.t2.Raids
					spilled.r85_6 = spilled.Raids
					spilled.AddToggle9 = spilled.Raids.AddToggle
					spilled.s38 = "AutoPremiumChest"
					spilled.t66 = {
						Title = "Start Premium Chest"
					}
					spilled.AutoPremiumChest = spilled.t1.AutoPremiumChest or false
					spilled.t66.Default = spilled.AutoPremiumChest
					spilled.t66.Callback = function(p201)
						spilled.v891 = p201
						spilled.t1.AutoPremiumChest = p201
						SaveSettings()
					end
					spilled.AddToggle9(spilled.r85_6, spilled.s38, spilled.t66)
					spilled.Raids2 = spilled.t2.Raids
					spilled.r85_8 = spilled.Raids2
					spilled.AddToggle10 = spilled.Raids2.AddToggle
					spilled.s39 = "AutoFreeChest"
					spilled.t67 = {
						Title = "Start Free Chest"
					}
					spilled.AutoFreeChest = spilled.t1.AutoFreeChest or false
					spilled.t67.Default = spilled.AutoFreeChest
					spilled.t67.Callback = function(p202)
						spilled.v890 = p202
						spilled.t1.AutoFreeChest = p202
						SaveSettings()
					end
					spilled.AddToggle10(spilled.r85_8, spilled.s39, spilled.t67)
					spilled.v903 = false
					findButton = function(p203, p204)
						if p203 then
							searchRecursive = function(p205)
								if p205.Name == p204 and p205:IsA("GuiButton") then
									return p205
								end

								local v1533, v1534, v1535 = pairs(p205:GetChildren())
								local v1536

								repeat
									local v1537 = table.pack(v1533(v1534, v1535))

									if not v1537[1] then
										return nil
									end

									v1535 = v1537[1]
									v1536 = searchRecursive(v1537[2])
								until v1536

								return v1536
							end

							return searchRecursive(p203)
						end

						return nil
					end
					findButtonByText = function(p206, p207)
						if p206 then
							searchRecursive = function(p208)
								if p208:IsA("GuiButton") or p208:IsA("TextButton") then
									local Text = p208:FindFirstChild("Text") or p208.Text

									if Text and string.find(string.lower(tostring(Text)), string.lower(p207)) then
										return p208
									end
								end

								local v1539, v1540, v1541 = pairs(p208:GetChildren())
								local v1542

								repeat
									local v1543 = table.pack(v1539(v1540, v1541))

									if not v1543[1] then
										return nil
									end

									v1541 = v1543[1]
									v1542 = searchRecursive(v1543[2])
								until v1542

								return v1542
							end

							return searchRecursive(p206)
						end

						return nil
					end
					task.spawn(function()
						local Interface = spilled.PlayerGui:WaitForChild("Interface", 10)

						if not Interface then
							return
						end

						local v1545
						local v1546, v1547, v1548 = pairs({
							"Customisation.Family.Buttons_2.Roll",
							"Roll",
							"RollButton"
						})
						local exitTo
						local v1550

						repeat
							local v1551 = table.pack(v1546(v1547, v1548))

							if not v1551[1] then
								exitTo = 1

								break
							end

							v1548 = v1551[1]

							local v1552 = string.split(v1551[2], ".")

							v1550 = Interface

							local v1553, v1554, v1555 = pairs(v1552)

							while true do
								local v1556 = table.pack(v1553(v1554, v1555))

								if not v1556[1] then
									break
								end

								local v1557 = v1556[2]

								v1555 = v1556[1]
								v1550 = v1550 and v1550:FindFirstChild(v1557)
							end
						until v1550

						if exitTo == 1 then
							local v1558 = findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

							if v1558 then
								while true do
									if spilled.v903 then
										if not canClick(v1558) or not isActuallyVisible(v1558) then
											task.wait(1)

											continue
										end

										clickButton(v1558)
										task.wait(0.2 + math.random(0.1, 0.3))
									else
										task.wait(1)
									end
								end
							end
						else
							local exitTo2

							repeat
								if v1550:IsA("GuiButton") then
									v1545 = v1550

									break
								end

								exitTo2 = nil

								while true do
									local v1560 = table.pack(v1546(v1547, v1548))

									if not v1560[1] then
										break
									end

									v1548 = v1560[1]

									local v1561 = string.split(v1560[2], ".")

									v1550 = Interface

									local v1562, v1563, v1564 = pairs(v1561)

									while true do
										local v1565 = table.pack(v1562(v1563, v1564))

										if not v1565[1] then
											break
										end

										local v1566 = v1565[2]

										v1564 = v1565[1]
										v1550 = v1550 and v1550:FindFirstChild(v1566)
									end

									if v1550 then
										exitTo2 = 1

										break
									end
								end
							until exitTo2 ~= 1

							v1545 = v1545 or findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

							if v1545 then
								while true do
									if spilled.v903 then
										if not canClick(v1545) or not isActuallyVisible(v1545) then
											task.wait(1)

											continue
										end

										clickButton(v1545)
										task.wait(0.2 + math.random(0.1, 0.3))
									else
										task.wait(1)
									end
								end
							end
						end
					end)

					if game.PlaceId == 13379208636 then
						MainMenu = spilled.t2.MainMenu
						v153 = MainMenu
						AddToggle = MainMenu.AddToggle
						s4 = "AutoRollToggle"
						t11 = {
							Title = "Auto Roll"
						}
						AutoRoll = spilled.t1.AutoRoll or false
						t11.Default = AutoRoll
						t11.Callback = function(p209)
							spilled.v903 = p209
							spilled.t1.AutoRoll = p209
							SaveSettings()
						end
						AddToggle(v153, s4, t11)
					end

					getgenv().selectedMap = "Shiganshina"
					getgenv().selectedDifficulty = "Hard"
					getgenv().selectedObjective = "Skirmish"
					spilled.t52 = {}
					Missions = spilled.t2.Missions
					v159 = Missions
					AddDropdown = Missions.AddDropdown
					s5 = "MapDropdown"
					t12 = {
						Title = "Select Map",
						Values = {
							"Shiganshina",
							"Trost",
							"Outskirts",
							"Giant Forest",
							"Utgard",
							"Loading Docks",
							"Stohess"
						},
						Multi = false
					}
					SelectedMap = spilled.t1.SelectedMap or "Shiganshina"
					t12.Default = SelectedMap
					t12.Callback = function(p210)
						getgenv().selectedMap = p210
						spilled.t1.SelectedMap = p210
						SaveSettings()
					end
					AddDropdown(v159, s5, t12)
					Missions2 = spilled.t2.Missions
					v165 = Missions2
					AddDropdown2 = Missions2.AddDropdown
					s6 = "DifficultyDropdown"
					t13 = {
						Title = "Select Difficulty",
						Values = {
							"Easy",
							"Normal",
							"Hard",
							"Severe",
							"Aberrant"
						},
						Multi = false
					}
					spilled.SelectedDifficulty = spilled.t1.SelectedDifficulty or "Hard"
					t13.Default = spilled.SelectedDifficulty
					t13.Callback = function(p211)
						getgenv().selectedDifficulty = p211
						spilled.t1.SelectedDifficulty = p211
						SaveSettings()
					end
					AddDropdown2(v165, s6, t13)
					Missions3 = spilled.t2.Missions
					v170 = Missions3
					AddDropdown3 = Missions3.AddDropdown
					s7 = "ObjectiveDropdown"
					spilled.t68 = {
						Title = "Select Objective",
						Values = {
							"Skirmish",
							"Breach",
							"Protect",
							"Escort",
							"Defend",
							"Stall",
							"Guard",
							"Random"
						},
						Multi = false
					}
					spilled.SelectedObjective = spilled.t1.SelectedObjective or "Skirmish"
					spilled.t68.Default = spilled.SelectedObjective
					spilled.t68.Callback = function(p212)
						getgenv().selectedObjective = p212
						spilled.t1.SelectedObjective = p212
						SaveSettings()
					end
					AddDropdown3(v170, s7, spilled.t68)
					spilled.t53 = {}
					spilled.s32 = "No Perks"
					spilled.t53[1] = spilled.s32
					spilled.t53[2] = "No Skills"
					spilled.t53[3] = "No Talents"
					spilled.t53[4] = "Nightmare"
					spilled.t53[5] = "Oddball"
					spilled.t53[6] = "Injury Prone"
					spilled.t53[7] = "Chronic Injuries"
					spilled.t53[8] = "Fog"
					spilled.t53[9] = "Glass Cannon"
					spilled.t53[10] = "Time Trial"
					spilled.t53[11] = "Boring"
					spilled.t53[12] = "Simple"
					spilled.Missions = spilled.t2.Missions
					spilled.r91_4 = spilled.Missions
					spilled.AddDropdown = spilled.Missions.AddDropdown
					spilled.s33 = "ModifierDropdown"
					spilled.t54 = {
						Title = "Modifiers",
						Description = "Select mission modifiers",
						Values = spilled.t53,
						Multi = true
					}
					spilled.SelectedModifiers = spilled.t1.SelectedModifiers or {}
					spilled.t54.Default = spilled.SelectedModifiers
					spilled.t54.Callback = function(p213)
						local v1567, v1568, v1569 = ipairs(spilled.t53)

						while true do
							local v1570 = table.pack(v1567(v1568, v1569))

							if not v1570[1] then
								break
							end

							local v1571 = v1570[2]

							v1569 = v1570[1]

							if v1571 ~= "None" then
								spilled.t52[v1571] = false
							end
						end

						if table.find(p213, "None") then
							spilled.t52 = {}
							spilled.t1.SelectedModifiers = {}
							SaveSettings()

							if spilled.v19 then
								spilled.lib:Notify({
									Title = "Modifiers Updated",
									Content = "Selected: None",
									Duration = 3
								})
							end

							return
						end

						local v1572, v1573, v1574 = ipairs(p213)

						while true do
							local v1575 = table.pack(v1572(v1573, v1574))

							if not v1575[1] then
								break
							end

							local v1576 = v1575[2]

							v1574 = v1575[1]
							spilled.t52[v1576] = true
						end

						spilled.t1.SelectedModifiers = p213
						SaveSettings()

						if spilled.v19 then
							spilled.lib:Notify({
								Title = "Modifiers Updated",
								Content = "Selected: " .. table.concat(p213, ", "),
								Duration = 3
							})
						end
					end
					spilled.AddDropdown(spilled.r91_4, spilled.s33, spilled.t54)
					spilled.t2.Missions:AddButton({
						Title = "Start Mission (Lobby)",
						Callback = function()
							if not spilled.ReplicatedStorage:FindFirstChild("Missions") then
								return
							end

							spilled.GET:InvokeServer("Missions", "Open")
							task.wait(1.5)

							local t84 = {}
							local v1578, v1579, v1580 = ipairs(spilled.t53)
							local v1581 = v1578
							local v1582 = v1579
							local v1583 = v1580

							while true do
								local v1584 = table.pack(v1581(v1582, v1583))

								if not v1584[1] then
									break
								end

								local v1585 = v1584[2]

								v1583 = v1584[1]

								if spilled.t52[v1585] then
									table.insert(t84, v1585)
								end
							end

							spilled.v11:FireServer("S_Missions", "Create", {
								Name = getgenv().selectedMap,
								Difficulty = getgenv().selectedDifficulty,
								Type = "Missions",
								Objective = getgenv().selectedObjective
							})

							local v1586 = false
							local n25 = 0
							local v1588

							while n25 < 10 do
								local v1589, v1590, v1591 = pairs(spilled.ReplicatedStorage.Missions:GetChildren())

								while true do
									local v1592 = table.pack(v1589(v1590, v1591))

									if not v1592[1] then
										break
									end

									local v1593 = v1592[2]

									v1591 = v1592[1]

									local Leader = v1593:FindFirstChild("Leader")

									if Leader and Leader.Value == spilled.LocalPlayer.Name then
										v1588 = v1593
										v1586 = true

										break
									end
								end

								if v1586 then
									break
								end

								task.wait(1)
								n25 += 1
							end

							if v1586 and v1588 then
								local v1595, v1596, v1597 = ipairs(t84)
								local v1598 = table.pack(v1595(v1596, v1597))

								if not v1598[1] then
									task.wait(1)
									spilled.v11:FireServer("S_Missions", "Start")

									return
								end

								local v1599 = v1598[1]

								spilled.GET:InvokeServer("S_Missions", "Modify", v1598[2])

								local task_ = task

								while true do
									task_.wait(0.1)

									local v1601 = table.pack(v1595(v1596, v1599))

									if not v1601[1] then
										break
									end

									v1599 = v1601[1]
									spilled.GET:InvokeServer("S_Missions", "Modify", v1601[2])
									task_ = task
								end

								task.wait(1)
								spilled.v11:FireServer("S_Missions", "Start")
							end
						end
					})
					spilled.v819 = false
					spilled.v820 = false
					countAliveTitans = function()
						local Titans2 = workspace:FindFirstChild("Titans")

						if not Titans2 then
							return 0
						end

						local n26 = 0
						local v1604, v1605, v1606 = ipairs(Titans2:GetChildren())

						while true do
							local v1607 = table.pack(v1604(v1605, v1606))

							if not v1607[1] then
								break
							end

							v1606 = v1607[1]

							local Humanoid = (v1607[2]):FindFirstChild("Humanoid")

							if Humanoid and Humanoid.Health > 0 then
								n26 += 1
							end
						end

						return n26
					end
					enableAutoFeatures = function()
						if not spilled.v18 then
							spilled.v18 = true
							spilled.s1 = "Gliding"
							task.spawn(killFromAbove)
						end

						spilled.v20 = true

						if spilled.Gradient then
							spilled.v820 = true
							task.spawn(improvedAutoReload)
						end
					end
					disableAutoFeatures = function()
						spilled.v18 = false
						spilled.v20 = false
						spilled.v820 = false
					end
					autoCompleteMissionLoop = function()
						while spilled.v819 do
							if countAliveTitans() == 0 then
								if spilled.v19 then
									spilled.lib:Notify({
										Title = "Mission Automation",
										Content = "All titans eliminated!",
										Duration = 3
									})
								end

								disableAutoFeatures()

								break
							end

							enableAutoFeatures()
							task.wait(math.random(120, 180) / 100)
						end
					end
					spilled.Missions2 = spilled.t2.Missions
					spilled.r93_3 = spilled.Missions2
					spilled.AddToggle5 = spilled.Missions2.AddToggle
					spilled.s34 = "AutoCompleteMission"
					spilled.t56 = {
						Title = "Start Complete Mission"
					}
					spilled.AutoCompleteMission = spilled.t1.AutoCompleteMission or false
					spilled.t56.Default = spilled.AutoCompleteMission
					spilled.t56.Callback = function(p214)
						spilled.v819 = p214
						spilled.t1.AutoCompleteMission = p214
						SaveSettings()

						if p214 then
							spilled.lib:Notify({
								Title = "Warning",
								Content = "Mission automation may attract attention. Use wisely.",
								Duration = 5
							})
							task.spawn(autoCompleteMissionLoop)
						else
							disableAutoFeatures()
						end
					end
					spilled.AddToggle5(spilled.r93_3, spilled.s34, spilled.t56)
					improvedAutoReload = function()
						while spilled.v820 do
							task.wait(0.5)

							if spilled.Gradient then
								if spilled.Gradient.Offset.X <= -0.15 then
									pcall(function()
										spilled.GET:InvokeServer("Blades", "Reload")
									end)
									task.wait(1)
								end
							end
						end
					end
					handleAutoReloadToggle = function(p215)
						if not spilled.Gradient then
							return
						end

						spilled.v820 = p215
						spilled.t1.AutoReload = p215
						SaveSettings()

						if p215 then
							task.spawn(improvedAutoReload)
						end
					end
					spilled.Automation = spilled.t2.Automation
					spilled.r93_5 = spilled.Automation
					spilled.AddToggle6 = spilled.Automation.AddToggle
					spilled.s35 = "AutoReload"
					spilled.t57 = {
						Title = "Reload Blades"
					}
					spilled.AutoReload = spilled.t1.AutoReload or false
					spilled.t57.Default = spilled.AutoReload
					spilled.t57.Callback = handleAutoReloadToggle
					spilled.AddToggle6(spilled.r93_5, spilled.s35, spilled.t57)
					spilled.ok4, spilled.result4 = pcall(function()
						return spilled.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Storage", 5):WaitForChild("Skill", 5)
					end)

					if spilled.ok4 and spilled.result4 then
						spilled.r95_3 = require(spilled.result4)
					else
						spilled.r95_3 = {}
					end

					spilled.v825 = false
					spilled.t58 = {
						["14"] = {
							lastUsed = 0,
							initialDelay = 0
						},
						["23"] = {
							lastUsed = 0,
							initialDelay = 0.4
						}
					}
					spilled.v826, spilled.v827, spilled.v828 = pairs(spilled.t58)
					spilled.r98 = spilled.v826
					spilled.r99 = spilled.v827
					spilled.r100 = spilled.v828

					while true do
						local v1609 = table.pack(spilled.r98(spilled.r99, spilled.r100))

						if not v1609[1] then
							break
						end

						spilled.v830 = v1609[1]
						spilled.v831 = v1609[2]
						spilled.r100 = v1609[1]
						task.spawn(function()
							task.wait(spilled.v831.initialDelay)

							while true do
								task.wait(0.1)

								if spilled.v825 then
									local now = tick()
									local v1611 = typeof(spilled.r95_3) == "table"

									if v1611 then
										v1611 = spilled.r95_3[spilled.v830]

										if v1611 and v1611.Cooldown then
											if not (v1611.Cooldown <= now - spilled.v831.lastUsed) then
												continue
											end

											if pcall(function()
												spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
											end) then
												spilled.v831.lastUsed = tick()
											end
										end

										continue
									end

									if v1611 and v1611.Cooldown then
										if not (v1611.Cooldown <= now - spilled.v831.lastUsed) then
											continue
										end

										if pcall(function()
											spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
										end) then
											spilled.v831.lastUsed = tick()
										end
									end
								end
							end
						end)
					end

					spilled.Combat = spilled.t2.Combat
					spilled.r98_1 = spilled.Combat
					spilled.AddToggle7 = spilled.Combat.AddToggle
					spilled.s36 = "TitanRipper"
					spilled.t59 = {
						Title = "Titan Ripper"
					}
					spilled.TitanRipper = spilled.t1.TitanRipper or false
					spilled.t59.Default = spilled.TitanRipper
					spilled.t59.Callback = function(p216)
						spilled.v825 = p216
						spilled.t1.TitanRipper = p216
						SaveSettings()

						if p216 then
							local v1612, v1613, v1614 = pairs(spilled.t58)

							while true do
								local v1615 = table.pack(v1612(v1613, v1614))

								if not v1615[1] then
									break
								end

								local v1616 = v1615[2]

								v1614 = v1615[1]
								v1616.lastUsed = 0
								v1616.initialDelayDone = false
							end

							resizeNapes()
							spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
								if descendant:IsA("BasePart") and descendant.Name == "Nape" then
									task.wait(0.1)
									descendant.Size = spilled.vector3
									descendant.CFrame = descendant.CFrame
								end
							end)
						elseif spilled.connection then
							spilled.connection:Disconnect()
							spilled.connection = nil
						end
					end
					spilled.AddToggle7(spilled.r98_1, spilled.s36, spilled.t59)
					spilled.tostring = tostring
					spilled.v838 = identifyexecutor() or ""
					spilled.v839 = spilled.tostring(spilled.v838)
					spilled.v840 = ({
						Zenith = true,
						Volt = true,
						Wave = true,
						Potassium = true,
						Seliware = true,
						SirHurt = true,
						Hydrogen = "macOS",
						MacSploit = "macOS"
					})[spilled.v839]

					if spilled.v840 == "macOS" then
						spilled.lib:Notify({
							Title = "Premium Vxeze Hub",
							Content = "Paid Executor (macOS)",
							SubContent = "Executor: " .. spilled.v839,
							Duration = 5
						})
						spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

						if spilled.CustomScreenGui2 then
							spilled.CustomScreenGui2:Destroy()
						end

						spilled.ScreenGui2 = Instance.new("ScreenGui")
						spilled.ScreenGui2.Name = "CustomScreenGui"
						spilled.ScreenGui2.Parent = spilled.PlayerGui
					elseif spilled.v840 then
						spilled.lib:Notify({
							Title = "Premium Vxeze Hub",
							Content = "Paid Executor (Windows)",
							SubContent = "Executor: " .. spilled.v839,
							Duration = 5
						})
						spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

						if spilled.CustomScreenGui2 then
							spilled.CustomScreenGui2:Destroy()
						end

						spilled.ScreenGui2 = Instance.new("ScreenGui")
						spilled.ScreenGui2.Name = "CustomScreenGui"
						spilled.ScreenGui2.Parent = spilled.PlayerGui
					else
						spilled.lib:Notify({
							Title = "Premium Vxeze Hub",
							Content = "Free Executor (Windows/Mobile)",
							SubContent = "Executor: " .. spilled.v839,
							Duration = 5
						})
						spilled.CustomScreenGui3 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

						if spilled.CustomScreenGui3 then
							spilled.CustomScreenGui3:Destroy()
						end

						spilled.ScreenGui2 = Instance.new("ScreenGui")
						spilled.ScreenGui2.Name = "CustomScreenGui"
						spilled.ScreenGui2.Parent = spilled.PlayerGui
					end

					spilled.Frame2 = Instance.new("Frame")
					spilled.Frame2.Name = "BorderFrame"
					spilled.Frame2.Parent = spilled.ScreenGui2
					spilled.Frame2.Size = UDim2.new(0, 52, 0, 52)
					spilled.Frame2.Position = UDim2.new(0, 50, 0, 50)
					spilled.Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
					spilled.Frame2.BackgroundTransparency = 0
					spilled.Frame2.BorderSizePixel = 2
					spilled.Frame2.BorderColor3 = Color3.fromRGB(0, 255, 255)
					spilled.UICorner3 = Instance.new("UICorner")
					spilled.UICorner3.CornerRadius = UDim.new(1, 0)
					spilled.UICorner3.Parent = spilled.Frame2
					spilled.ImageButton2 = Instance.new("ImageButton")
					spilled.ImageButton2.Name = "CustomButton"
					spilled.ImageButton2.Parent = spilled.Frame2
					spilled.ImageButton2.Size = UDim2.new(1, -4, 1, -4)
					spilled.ImageButton2.Position = UDim2.new(0.5, 0, 0.5, 0)
					spilled.ImageButton2.AnchorPoint = Vector2.new(0.5, 0.5)
					spilled.ImageButton2.BackgroundTransparency = 1
					spilled.ImageButton2.Image = "rbxassetid://91742863926517"
					spilled.UICorner4 = Instance.new("UICorner")
					spilled.UICorner4.CornerRadius = UDim.new(1, 0)
					spilled.UICorner4.Parent = spilled.ImageButton2
					spilled.UIStroke2 = Instance.new("UIStroke")
					spilled.UIStroke2.Thickness = 2
					spilled.UIStroke2.Color = Color3.fromRGB(0, 255, 255)
					spilled.UIStroke2.Parent = spilled.Frame2
					spilled.UIStroke2.Enabled = false
					spilled.v841 = false
					game:GetService("ContentProvider"):PreloadAsync({ spilled.ImageButton2.Image }, function()
						spilled.v841 = true
					end)
					spilled.v842 = false
					spilled.Position3 = nil
					spilled.Position4 = nil
					spilled.Size2 = spilled.ImageButton2.Size
					spilled.v843 = false
					spilled.ImageButton2.InputBegan:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							spilled.v842 = true
							spilled.Position3 = input.Position
							spilled.Position4 = spilled.Frame2.Position
							spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
								Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 0.9, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 0.9)
							}):Play()
							input.Changed:Connect(function()
								if input.UserInputState == Enum.UserInputState.End then
									spilled.v842 = false

									local t85 = {
										Size = spilled.Size2
									}

									spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t85):Play()
								end
							end)
						end
					end)
					spilled.ImageButton2.InputChanged:Connect(function(input)
						if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and spilled.v842 then
							local v1618 = input.Position - spilled.Position3
							local uDim2 = UDim2.new(spilled.Position4.X.Scale, spilled.Position4.X.Offset + v1618.X, spilled.Position4.Y.Scale, spilled.Position4.Y.Offset + v1618.Y)

							spilled.TweenService:Create(spilled.Frame2, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
								Position = uDim2
							}):Play()
						end
					end)
					spilled.ImageButton2.MouseButton1Click:Connect(function()
						spilled.v843 = not spilled.v843
						spilled.UIStroke2.Enabled = spilled.v843

						if not spilled.v841 then
							return
						end

						if spilled.VirtualInputManager then
							task.defer(function()
								spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
								spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
							end)
						end
					end)
					spilled.ImageButton2.MouseEnter:Connect(function()
						spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 1.1, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 1.1)
						}):Play()
					end)
					spilled.ImageButton2.MouseLeave:Connect(function()
						local t86 = {
							Size = spilled.Size2
						}

						spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t86):Play()
					end)
					spilled.v845 = nil
					spilled.v846 = false
					spilled.s30 = ""
					spilled.v531 = false
					formatWithCommas = function(p217)
						local v1621 = tonumber(p217)

						if not v1621 then
							return "0"
						end

						local v1622 = tostring(v1621)
						local v1623

						repeat
							v1622, v1623 = v1622:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
						until v1623 == 0

						return v1622
					end
					spilled.t62 = {
						Serum = {
							"Attack Serum",
							"Armored Serum",
							"Female Serum"
						}
					}
					getDropQuantity = function(p218)
						local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
						local Interface = PlayerGui and PlayerGui:FindFirstChild("Interface")
						local Rewards = Interface and Interface:FindFirstChild("Rewards")
						local Main = Rewards and Rewards:FindFirstChild("Main")
						local Info = Main and Main:FindFirstChild("Info")
						local Main2 = Info and Info:FindFirstChild("Main")
						local Items = Main2 and Main2:FindFirstChild("Items")
						local n27 = 0

						if Items then
							local v1632, v1633, v1634 = ipairs(spilled.t62[p218] or { p218 })
							local v1635 = table.pack(v1632(v1633, v1634))

							if not v1635[1] then
								return tostring(n27)
							end

							local v1636 = v1635[2]
							local v1637 = v1635[1]

							while true do
								local v1638, v1639, v1640 = ipairs(Items:GetChildren())

								while true do
									local v1641 = table.pack(v1638(v1639, v1640))

									if not v1641[1] then
										break
									end

									local v1642 = v1641[2]

									v1640 = v1641[1]

									if v1642.Name == v1636 then
										local v1643, v1644, v1645 = pairs(v1642:GetDescendants())

										while true do
											local v1646 = table.pack(v1643(v1644, v1645))

											if not v1646[1] then
												break
											end

											local v1647 = v1646[2]

											v1645 = v1646[1]

											if v1647:IsA("TextLabel") then
												local match = v1647.Text:match("[%d,.]+")

												if match then
													local v1649 = match:gsub(",", "")
													local v1650 = tonumber(v1649)

													if v1650 then
														n27 += v1650
													end
												end
											end
										end
									end
								end

								local v1651 = table.pack(v1632(v1633, v1637))

								if not v1651[1] then
									break
								end

								v1636 = v1651[2]
								v1637 = v1651[1]
							end
						end

						return tostring(n27)
					end
					sendMissionCompleteWebhook = function()
						local v1652 = getRetryButton()

						if not isActuallyVisible(v1652) then
							return
						end

						local Amount = getText("Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount")

						if Amount ~= "0" then
							if Amount ~= spilled.v845 then
								spilled.v845 = Amount

								local Gold = getDropQuantity("Gold")
								local xp = getDropQuantity("XP")
								local bpXp = getDropQuantity("BP_XP")
								local Gems = getDropQuantity("Gems")
								local Serum = getDropQuantity("Serum")
								local Scarf = getDropQuantity("Scarf")
								local Common_Perk = getDropQuantity("Common_Perk")
								local Rare_Perk = getDropQuantity("Rare_Perk")
								local Epic_Perk = getDropQuantity("Epic_Perk")
								local Legendary_Perk = getDropQuantity("Legendary_Perk")
								local Prestige_Scroll = getDropQuantity("Prestige_Scroll")
								local Secret_Perk = getDropQuantity("Secret_Perk")
								local Amount2 = getText("Interface.Rewards.Main.Info.Main.Stats.Damage_Dealt.Amount")
								local Amount3 = getText("Interface.Rewards.Main.Info.Main.Stats.Titans_Killed.Amount")
								local Amount4 = getText("Interface.Rewards.Main.Info.Main.Stats.Critical_Hits.Amount")
								local sentAt = os.date("%d-%b-%Y %I:%M %p")
								local t87 = {
									title = "Mission Completed! | Vxeze Hub",
									thumbnail = {
										url = "https://cdn.discordapp.com/attachments/1267902834121379851/1421078917464461352/IMG_1745.gif?ex=69467860&is=694526e0&hm=18fcc4bfff963669954d819f0e7100d023455484db51e318295df428514ddcca&"
									},
									fields = {
										{
											name = "**User:**",
											value = spilled.LocalPlayer.Name,
											inline = false
										},
										{
											name = "**Stats:**",
											value = string.format([[%s Time Taken
%s Damage Dealt
%s Titan Kills
%s Critical Hits]], Amount, formatWithCommas(Amount2:gsub(",", "")), Amount3, Amount4),
											inline = true
										},
										{
											name = "**Rewards:**",
											value = string.format("%s Gold\n%s XP\n%s Gems", formatWithCommas(Gold), formatWithCommas(xp), formatWithCommas(Gems)),
											inline = true
										},
										{
											name = "**Drops:**",
											value = string.format([[Battle Pass XP: %s
Common Perks: %s
Rare Perks: %s
Epic Perks: %s
Legendary Perks: %s
Prestige Scroll: %s]], formatWithCommas(bpXp), formatWithCommas(Common_Perk), formatWithCommas(Rare_Perk), formatWithCommas(Epic_Perk), formatWithCommas(Legendary_Perk), formatWithCommas(Prestige_Scroll)),
											inline = true
										},
										{
											name = "**Special Rewards:**",
											value = string.format("Serum: %s\nMythical Perk: %s\nScarf: %s", formatWithCommas(Serum), formatWithCommas(Secret_Perk), formatWithCommas(Scarf)),
											inline = false
										}
									},
									footer = {
										text = "Sent at: " .. sentAt
									}
								}
								local content = (tonumber(Serum) or 0) > 0

								if not content then
									content = (tonumber(Secret_Perk) or 0) > 0
								end

								if not content then
									content = (tonumber(Scarf) or 0) > 0
								end

								local t88 = {
									content = content or nil,
									embeds = { t87 }
								}

								pcall(function()
									request({
										Url = "https://discord.com/api/webhooks/1451557055918899232/89Zgwi0P6VwsN23-zTHYuF3HtYzBl0DJ-yjCjcD7Pgsy7seF3w-xsTrktD-mymmj7jwM",
										Method = "POST",
										Headers = {
											["Content-Type"] = "application/json"
										},
										Body = spilled.v10:JSONEncode(t88)
									})
								end)

								if spilled.v846 and spilled.s30 ~= "" then
									pcall(function()
										request({
											Url = spilled.s30,
											Method = "POST",
											Headers = {
												["Content-Type"] = "application/json"
											},
											Body = spilled.v10:JSONEncode(t88)
										})
									end)
								end

								return
							end
						end
					end
					task.spawn(function()
						while true do
							sendMissionCompleteWebhook()
							task.wait(1)
						end
					end)
					spilled.Webhook2 = spilled.t2.Webhook
					spilled.r122 = spilled.Webhook2
					spilled.AddToggle8 = spilled.Webhook2.AddToggle
					spilled.s37 = "SendWebhookToggle"
					spilled.t65 = {
						Title = "Enable Webhook Notifications"
					}
					spilled.SendWebhook = spilled.t1.SendWebhook or false
					spilled.t65.Default = spilled.SendWebhook
					spilled.t65.Callback = function(p219)
						spilled.v846 = p219
						spilled.t1.SendWebhook = p219
						SaveSettings()
					end
					spilled.AddToggle8(spilled.r122, spilled.s37, spilled.t65)
					spilled.Webhook3 = spilled.t2.Webhook
					spilled.r122_6 = spilled.Webhook3
					spilled.AddToggle4 = spilled.Webhook3.AddToggle
					spilled.s31 = "DisplayUsernameToggle"
				else
					spilled.v889 = false
					spilled.t26.Default = spilled.v889
					spilled.t26.Callback = function(p220)
						spilled.v348 = p220
						spilled.t1.AutoSkipCutscene = p220
						SaveSettings()
					end
					spilled.AddToggle3(spilled.v349, spilled.s18, spilled.t26)
					spilled.v890 = false
					spilled.v891 = false
					canClick = function(p221)
						return p221 and p221.Visible and p221.AbsoluteSize.Magnitude > 10
					end
					isActuallyVisible = function(p222)
						if not p222 then
							return false
						end

						local Parent = p222

						while true do
							if not Parent then
								return p222.AbsoluteSize.Magnitude > 10
							end

							if Parent == spilled.PlayerGui then
								return p222.AbsoluteSize.Magnitude > 10
							end

							local ok, result = pcall(function()
								return Parent.Visible
							end)

							if not ok or result then
								Parent = Parent.Parent

								continue
							end

							break
						end

						return false
					end
					clickButton = function(p223)
						if not p223 then
							return false
						end

						local AbsolutePosition = p223.AbsolutePosition
						local AbsoluteSize = p223.AbsoluteSize
						local guiInset = spilled.GuiService:GetGuiInset()
						local v1679 = AbsolutePosition.X + AbsoluteSize.X / 2
						local v1680 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

						spilled.VirtualInputManager:SendMouseMoveEvent(v1679, v1680, game)
						task.wait(0.05)
						spilled.VirtualInputManager:SendMouseButtonEvent(v1679, v1680, 0, true, game, 0)
						task.wait(0.05)
						spilled.VirtualInputManager:SendMouseButtonEvent(v1679, v1680, 0, false, game, 0)

						return true
					end
					task.spawn(function()
						local Chests = spilled.Interface:WaitForChild("Chests")
						local Free = Chests:WaitForChild("Free")
						local Finish = Chests:WaitForChild("Finish")

						while true do
							if spilled.v890 then
								if isActuallyVisible(Finish) then
									if canClick(Free) then
										clickButton(Free)
										task.wait(7 + math.random(0.5, 1))
									end

									if canClick(Finish) then
										clickButton(Finish)
										task.wait(2)
									end

									while isActuallyVisible(Finish) do
										task.wait(1)
									end

									continue
								end
							end

							task.wait(1)
						end
					end)
					task.spawn(function()
						local Chests = spilled.Interface:WaitForChild("Chests")
						local Premium = Chests:WaitForChild("Premium")
						local Finish = Chests:WaitForChild("Finish")

						while true do
							if spilled.v891 and isActuallyVisible(Finish) then
								if canClick(Premium) then
									clickButton(Premium)
									task.wait(7 + math.random(0.5, 1))
								end

								if canClick(Finish) then
									clickButton(Finish)
									task.wait(2)
								end

								while isActuallyVisible(Finish) do
									task.wait(1)
								end
							else
								task.wait(1)
							end
						end
					end)
					spilled.Raids = spilled.t2.Raids
					spilled.r85_6 = spilled.Raids
					spilled.AddToggle9 = spilled.Raids.AddToggle
					spilled.s38 = "AutoPremiumChest"
					spilled.t66 = {
						Title = "Start Premium Chest"
					}
					spilled.AutoPremiumChest = spilled.t1.AutoPremiumChest or false
					spilled.t66.Default = spilled.AutoPremiumChest
					spilled.t66.Callback = function(p224)
						spilled.v891 = p224
						spilled.t1.AutoPremiumChest = p224
						SaveSettings()
					end
					spilled.AddToggle9(spilled.r85_6, spilled.s38, spilled.t66)
					spilled.Raids2 = spilled.t2.Raids
					spilled.r85_8 = spilled.Raids2
					spilled.AddToggle10 = spilled.Raids2.AddToggle
					spilled.s39 = "AutoFreeChest"
					spilled.t67 = {
						Title = "Start Free Chest"
					}
					spilled.AutoFreeChest = spilled.t1.AutoFreeChest or false
					spilled.t67.Default = spilled.AutoFreeChest
					spilled.t67.Callback = function(p225)
						spilled.v890 = p225
						spilled.t1.AutoFreeChest = p225
						SaveSettings()
					end
					spilled.AddToggle10(spilled.r85_8, spilled.s39, spilled.t67)
					spilled.v903 = false
					findButton = function(p226, p227)
						if p226 then
							searchRecursive = function(p228)
								if p228.Name == p227 and p228:IsA("GuiButton") then
									return p228
								end

								local v1687, v1688, v1689 = pairs(p228:GetChildren())
								local v1690

								repeat
									local v1691 = table.pack(v1687(v1688, v1689))

									if not v1691[1] then
										return nil
									end

									v1689 = v1691[1]
									v1690 = searchRecursive(v1691[2])
								until v1690

								return v1690
							end

							return searchRecursive(p226)
						end

						return nil
					end
					findButtonByText = function(p229, p230)
						if p229 then
							searchRecursive = function(p231)
								if p231:IsA("GuiButton") or p231:IsA("TextButton") then
									local Text = p231:FindFirstChild("Text") or p231.Text

									if Text and string.find(string.lower(tostring(Text)), string.lower(p230)) then
										return p231
									end
								end

								local v1693, v1694, v1695 = pairs(p231:GetChildren())
								local v1696

								repeat
									local v1697 = table.pack(v1693(v1694, v1695))

									if not v1697[1] then
										return nil
									end

									v1695 = v1697[1]
									v1696 = searchRecursive(v1697[2])
								until v1696

								return v1696
							end

							return searchRecursive(p229)
						end

						return nil
					end
					task.spawn(function()
						local Interface = spilled.PlayerGui:WaitForChild("Interface", 10)

						if not Interface then
							return
						end

						local v1699
						local v1700, v1701, v1702 = pairs({
							"Customisation.Family.Buttons_2.Roll",
							"Roll",
							"RollButton"
						})
						local exitTo
						local v1704

						repeat
							local v1705 = table.pack(v1700(v1701, v1702))

							if not v1705[1] then
								exitTo = 1

								break
							end

							v1702 = v1705[1]

							local v1706 = string.split(v1705[2], ".")

							v1704 = Interface

							local v1707, v1708, v1709 = pairs(v1706)

							while true do
								local v1710 = table.pack(v1707(v1708, v1709))

								if not v1710[1] then
									break
								end

								local v1711 = v1710[2]

								v1709 = v1710[1]
								v1704 = v1704 and v1704:FindFirstChild(v1711)
							end
						until v1704

						if exitTo == 1 then
							local v1712 = findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

							if v1712 then
								while true do
									if spilled.v903 then
										if not canClick(v1712) or not isActuallyVisible(v1712) then
											task.wait(1)

											continue
										end

										clickButton(v1712)
										task.wait(0.2 + math.random(0.1, 0.3))
									else
										task.wait(1)
									end
								end
							end
						else
							local exitTo2

							repeat
								if v1704:IsA("GuiButton") then
									v1699 = v1704

									break
								end

								exitTo2 = nil

								while true do
									local v1714 = table.pack(v1700(v1701, v1702))

									if not v1714[1] then
										break
									end

									v1702 = v1714[1]

									local v1715 = string.split(v1714[2], ".")

									v1704 = Interface

									local v1716, v1717, v1718 = pairs(v1715)

									while true do
										local v1719 = table.pack(v1716(v1717, v1718))

										if not v1719[1] then
											break
										end

										local v1720 = v1719[2]

										v1718 = v1719[1]
										v1704 = v1704 and v1704:FindFirstChild(v1720)
									end

									if v1704 then
										exitTo2 = 1

										break
									end
								end
							until exitTo2 ~= 1

							v1699 = v1699 or findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

							if v1699 then
								while true do
									if spilled.v903 then
										if not canClick(v1699) or not isActuallyVisible(v1699) then
											task.wait(1)

											continue
										end

										clickButton(v1699)
										task.wait(0.2 + math.random(0.1, 0.3))
									else
										task.wait(1)
									end
								end
							end
						end
					end)

					if game.PlaceId == 13379208636 then
						MainMenu = spilled.t2.MainMenu
						v153 = MainMenu
						AddToggle = MainMenu.AddToggle
						s4 = "AutoRollToggle"
						t11 = {
							Title = "Auto Roll"
						}
						AutoRoll = spilled.t1.AutoRoll or false
						t11.Default = AutoRoll
						t11.Callback = function(p232)
							spilled.v903 = p232
							spilled.t1.AutoRoll = p232
							SaveSettings()
						end
						AddToggle(v153, s4, t11)
					end

					getgenv().selectedMap = "Shiganshina"
					getgenv().selectedDifficulty = "Hard"
					getgenv().selectedObjective = "Skirmish"
					spilled.t52 = {}
					Missions = spilled.t2.Missions
					v159 = Missions
					AddDropdown = Missions.AddDropdown
					s5 = "MapDropdown"
					t12 = {
						Title = "Select Map",
						Values = {
							"Shiganshina",
							"Trost",
							"Outskirts",
							"Giant Forest",
							"Utgard",
							"Loading Docks",
							"Stohess"
						},
						Multi = false
					}
					SelectedMap = spilled.t1.SelectedMap or "Shiganshina"
					t12.Default = SelectedMap
					t12.Callback = function(p233)
						getgenv().selectedMap = p233
						spilled.t1.SelectedMap = p233
						SaveSettings()
					end
					AddDropdown(v159, s5, t12)
					Missions2 = spilled.t2.Missions
					v165 = Missions2
					AddDropdown2 = Missions2.AddDropdown
					s6 = "DifficultyDropdown"
					t13 = {
						Title = "Select Difficulty",
						Values = {
							"Easy",
							"Normal",
							"Hard",
							"Severe",
							"Aberrant"
						},
						Multi = false
					}
					spilled.SelectedDifficulty = spilled.t1.SelectedDifficulty or "Hard"
					t13.Default = spilled.SelectedDifficulty
					t13.Callback = function(p234)
						getgenv().selectedDifficulty = p234
						spilled.t1.SelectedDifficulty = p234
						SaveSettings()
					end
					AddDropdown2(v165, s6, t13)
					Missions3 = spilled.t2.Missions
					v170 = Missions3
					AddDropdown3 = Missions3.AddDropdown
					s7 = "ObjectiveDropdown"
					spilled.t68 = {
						Title = "Select Objective",
						Values = {
							"Skirmish",
							"Breach",
							"Protect",
							"Escort",
							"Defend",
							"Stall",
							"Guard",
							"Random"
						},
						Multi = false
					}
					spilled.SelectedObjective = spilled.t1.SelectedObjective or "Skirmish"
					spilled.t68.Default = spilled.SelectedObjective
					spilled.t68.Callback = function(p235)
						getgenv().selectedObjective = p235
						spilled.t1.SelectedObjective = p235
						SaveSettings()
					end
					AddDropdown3(v170, s7, spilled.t68)
					spilled.t53 = {}
					spilled.s32 = "No Perks"
					spilled.t53[1] = spilled.s32
					spilled.t53[2] = "No Skills"
					spilled.t53[3] = "No Talents"
					spilled.t53[4] = "Nightmare"
					spilled.t53[5] = "Oddball"
					spilled.t53[6] = "Injury Prone"
					spilled.t53[7] = "Chronic Injuries"
					spilled.t53[8] = "Fog"
					spilled.t53[9] = "Glass Cannon"
					spilled.t53[10] = "Time Trial"
					spilled.t53[11] = "Boring"
					spilled.t53[12] = "Simple"
					spilled.Missions = spilled.t2.Missions
					spilled.r91_4 = spilled.Missions
					spilled.AddDropdown = spilled.Missions.AddDropdown
					spilled.s33 = "ModifierDropdown"
					spilled.t54 = {
						Title = "Modifiers",
						Description = "Select mission modifiers",
						Values = spilled.t53,
						Multi = true
					}
					spilled.SelectedModifiers = spilled.t1.SelectedModifiers or {}
					spilled.t54.Default = spilled.SelectedModifiers
					spilled.t54.Callback = function(p236)
						local v1721, v1722, v1723 = ipairs(spilled.t53)

						while true do
							local v1724 = table.pack(v1721(v1722, v1723))

							if not v1724[1] then
								break
							end

							local v1725 = v1724[2]

							v1723 = v1724[1]

							if v1725 ~= "None" then
								spilled.t52[v1725] = false
							end
						end

						if table.find(p236, "None") then
							spilled.t52 = {}
							spilled.t1.SelectedModifiers = {}
							SaveSettings()

							if spilled.v19 then
								spilled.lib:Notify({
									Title = "Modifiers Updated",
									Content = "Selected: None",
									Duration = 3
								})
							end

							return
						end

						local v1726, v1727, v1728 = ipairs(p236)

						while true do
							local v1729 = table.pack(v1726(v1727, v1728))

							if not v1729[1] then
								break
							end

							local v1730 = v1729[2]

							v1728 = v1729[1]
							spilled.t52[v1730] = true
						end

						spilled.t1.SelectedModifiers = p236
						SaveSettings()

						if spilled.v19 then
							spilled.lib:Notify({
								Title = "Modifiers Updated",
								Content = "Selected: " .. table.concat(p236, ", "),
								Duration = 3
							})
						end
					end
					spilled.AddDropdown(spilled.r91_4, spilled.s33, spilled.t54)
					spilled.t2.Missions:AddButton({
						Title = "Start Mission (Lobby)",
						Callback = function()
							if not spilled.ReplicatedStorage:FindFirstChild("Missions") then
								return
							end

							spilled.GET:InvokeServer("Missions", "Open")
							task.wait(1.5)

							local t89 = {}
							local v1732, v1733, v1734 = ipairs(spilled.t53)
							local v1735 = v1732
							local v1736 = v1733
							local v1737 = v1734

							while true do
								local v1738 = table.pack(v1735(v1736, v1737))

								if not v1738[1] then
									break
								end

								local v1739 = v1738[2]

								v1737 = v1738[1]

								if spilled.t52[v1739] then
									table.insert(t89, v1739)
								end
							end

							spilled.v11:FireServer("S_Missions", "Create", {
								Name = getgenv().selectedMap,
								Difficulty = getgenv().selectedDifficulty,
								Type = "Missions",
								Objective = getgenv().selectedObjective
							})

							local v1740 = false
							local n28 = 0
							local v1742

							while n28 < 10 do
								local v1743, v1744, v1745 = pairs(spilled.ReplicatedStorage.Missions:GetChildren())

								while true do
									local v1746 = table.pack(v1743(v1744, v1745))

									if not v1746[1] then
										break
									end

									local v1747 = v1746[2]

									v1745 = v1746[1]

									local Leader = v1747:FindFirstChild("Leader")

									if Leader and Leader.Value == spilled.LocalPlayer.Name then
										v1742 = v1747
										v1740 = true

										break
									end
								end

								if v1740 then
									break
								end

								task.wait(1)
								n28 += 1
							end

							if v1740 and v1742 then
								local v1749, v1750, v1751 = ipairs(t89)
								local v1752 = table.pack(v1749(v1750, v1751))

								if not v1752[1] then
									task.wait(1)
									spilled.v11:FireServer("S_Missions", "Start")

									return
								end

								local v1753 = v1752[1]

								spilled.GET:InvokeServer("S_Missions", "Modify", v1752[2])

								local task_ = task

								while true do
									task_.wait(0.1)

									local v1755 = table.pack(v1749(v1750, v1753))

									if not v1755[1] then
										break
									end

									v1753 = v1755[1]
									spilled.GET:InvokeServer("S_Missions", "Modify", v1755[2])
									task_ = task
								end

								task.wait(1)
								spilled.v11:FireServer("S_Missions", "Start")
							end
						end
					})
					spilled.v819 = false
					spilled.v820 = false
					countAliveTitans = function()
						local Titans2 = workspace:FindFirstChild("Titans")

						if not Titans2 then
							return 0
						end

						local n29 = 0
						local v1758, v1759, v1760 = ipairs(Titans2:GetChildren())

						while true do
							local v1761 = table.pack(v1758(v1759, v1760))

							if not v1761[1] then
								break
							end

							v1760 = v1761[1]

							local Humanoid = (v1761[2]):FindFirstChild("Humanoid")

							if Humanoid and Humanoid.Health > 0 then
								n29 += 1
							end
						end

						return n29
					end
					enableAutoFeatures = function()
						if not spilled.v18 then
							spilled.v18 = true
							spilled.s1 = "Gliding"
							task.spawn(killFromAbove)
						end

						spilled.v20 = true

						if spilled.Gradient then
							spilled.v820 = true
							task.spawn(improvedAutoReload)
						end
					end
					disableAutoFeatures = function()
						spilled.v18 = false
						spilled.v20 = false
						spilled.v820 = false
					end
					autoCompleteMissionLoop = function()
						while spilled.v819 do
							if countAliveTitans() == 0 then
								if spilled.v19 then
									spilled.lib:Notify({
										Title = "Mission Automation",
										Content = "All titans eliminated!",
										Duration = 3
									})
								end

								disableAutoFeatures()

								break
							end

							enableAutoFeatures()
							task.wait(math.random(120, 180) / 100)
						end
					end
					spilled.Missions2 = spilled.t2.Missions
					spilled.r93_3 = spilled.Missions2
					spilled.AddToggle5 = spilled.Missions2.AddToggle
					spilled.s34 = "AutoCompleteMission"
					spilled.t56 = {
						Title = "Start Complete Mission"
					}
					spilled.AutoCompleteMission = spilled.t1.AutoCompleteMission or false
					spilled.t56.Default = spilled.AutoCompleteMission
					spilled.t56.Callback = function(p237)
						spilled.v819 = p237
						spilled.t1.AutoCompleteMission = p237
						SaveSettings()

						if p237 then
							spilled.lib:Notify({
								Title = "Warning",
								Content = "Mission automation may attract attention. Use wisely.",
								Duration = 5
							})
							task.spawn(autoCompleteMissionLoop)
						else
							disableAutoFeatures()
						end
					end
					spilled.AddToggle5(spilled.r93_3, spilled.s34, spilled.t56)
					improvedAutoReload = function()
						while spilled.v820 do
							task.wait(0.5)

							if spilled.Gradient then
								if spilled.Gradient.Offset.X <= -0.15 then
									pcall(function()
										spilled.GET:InvokeServer("Blades", "Reload")
									end)
									task.wait(1)
								end
							end
						end
					end
					handleAutoReloadToggle = function(p238)
						if not spilled.Gradient then
							return
						end

						spilled.v820 = p238
						spilled.t1.AutoReload = p238
						SaveSettings()

						if p238 then
							task.spawn(improvedAutoReload)
						end
					end
					spilled.Automation = spilled.t2.Automation
					spilled.r93_5 = spilled.Automation
					spilled.AddToggle6 = spilled.Automation.AddToggle
					spilled.s35 = "AutoReload"
					spilled.t57 = {
						Title = "Reload Blades"
					}
					spilled.AutoReload = spilled.t1.AutoReload or false
					spilled.t57.Default = spilled.AutoReload
					spilled.t57.Callback = handleAutoReloadToggle
					spilled.AddToggle6(spilled.r93_5, spilled.s35, spilled.t57)
					spilled.ok4, spilled.result4 = pcall(function()
						return spilled.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Storage", 5):WaitForChild("Skill", 5)
					end)

					if spilled.ok4 and spilled.result4 then
						spilled.r95_3 = require(spilled.result4)
					else
						spilled.r95_3 = {}
					end

					spilled.v825 = false
					spilled.t58 = {
						["14"] = {
							lastUsed = 0,
							initialDelay = 0
						},
						["23"] = {
							lastUsed = 0,
							initialDelay = 0.4
						}
					}
					spilled.v826, spilled.v827, spilled.v828 = pairs(spilled.t58)
					spilled.r98 = spilled.v826
					spilled.r99 = spilled.v827
					spilled.r100 = spilled.v828

					while true do
						local v1763 = table.pack(spilled.r98(spilled.r99, spilled.r100))

						if not v1763[1] then
							break
						end

						spilled.v830 = v1763[1]
						spilled.v831 = v1763[2]
						spilled.r100 = v1763[1]
						task.spawn(function()
							task.wait(spilled.v831.initialDelay)

							while true do
								task.wait(0.1)

								if spilled.v825 then
									local now = tick()
									local v1765 = typeof(spilled.r95_3) == "table"

									if v1765 then
										v1765 = spilled.r95_3[spilled.v830]

										if v1765 and v1765.Cooldown then
											if not (v1765.Cooldown <= now - spilled.v831.lastUsed) then
												continue
											end

											if pcall(function()
												spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
											end) then
												spilled.v831.lastUsed = tick()
											end
										end

										continue
									end

									if v1765 and v1765.Cooldown then
										if not (v1765.Cooldown <= now - spilled.v831.lastUsed) then
											continue
										end

										if pcall(function()
											spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
										end) then
											spilled.v831.lastUsed = tick()
										end
									end
								end
							end
						end)
					end

					spilled.Combat = spilled.t2.Combat
					spilled.r98_1 = spilled.Combat
					spilled.AddToggle7 = spilled.Combat.AddToggle
					spilled.s36 = "TitanRipper"
					spilled.t59 = {
						Title = "Titan Ripper"
					}
					spilled.TitanRipper = spilled.t1.TitanRipper or false
					spilled.t59.Default = spilled.TitanRipper
					spilled.t59.Callback = function(p239)
						spilled.v825 = p239
						spilled.t1.TitanRipper = p239
						SaveSettings()

						if p239 then
							local v1766, v1767, v1768 = pairs(spilled.t58)

							while true do
								local v1769 = table.pack(v1766(v1767, v1768))

								if not v1769[1] then
									break
								end

								local v1770 = v1769[2]

								v1768 = v1769[1]
								v1770.lastUsed = 0
								v1770.initialDelayDone = false
							end

							resizeNapes()
							spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
								if descendant:IsA("BasePart") and descendant.Name == "Nape" then
									task.wait(0.1)
									descendant.Size = spilled.vector3
									descendant.CFrame = descendant.CFrame
								end
							end)
						elseif spilled.connection then
							spilled.connection:Disconnect()
							spilled.connection = nil
						end
					end
					spilled.AddToggle7(spilled.r98_1, spilled.s36, spilled.t59)
					spilled.tostring = tostring
					spilled.v838 = identifyexecutor() or ""
					spilled.v839 = spilled.tostring(spilled.v838)
					spilled.v840 = ({
						Zenith = true,
						Volt = true,
						Wave = true,
						Potassium = true,
						Seliware = true,
						SirHurt = true,
						Hydrogen = "macOS",
						MacSploit = "macOS"
					})[spilled.v839]

					if spilled.v840 == "macOS" then
						spilled.lib:Notify({
							Title = "Premium Vxeze Hub",
							Content = "Paid Executor (macOS)",
							SubContent = "Executor: " .. spilled.v839,
							Duration = 5
						})
						spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

						if spilled.CustomScreenGui2 then
							spilled.CustomScreenGui2:Destroy()
						end

						spilled.ScreenGui2 = Instance.new("ScreenGui")
						spilled.ScreenGui2.Name = "CustomScreenGui"
						spilled.ScreenGui2.Parent = spilled.PlayerGui
					elseif spilled.v840 then
						spilled.lib:Notify({
							Title = "Premium Vxeze Hub",
							Content = "Paid Executor (Windows)",
							SubContent = "Executor: " .. spilled.v839,
							Duration = 5
						})
						spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

						if spilled.CustomScreenGui2 then
							spilled.CustomScreenGui2:Destroy()
						end

						spilled.ScreenGui2 = Instance.new("ScreenGui")
						spilled.ScreenGui2.Name = "CustomScreenGui"
						spilled.ScreenGui2.Parent = spilled.PlayerGui
					else
						spilled.lib:Notify({
							Title = "Premium Vxeze Hub",
							Content = "Free Executor (Windows/Mobile)",
							SubContent = "Executor: " .. spilled.v839,
							Duration = 5
						})
						spilled.CustomScreenGui3 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

						if spilled.CustomScreenGui3 then
							spilled.CustomScreenGui3:Destroy()
						end

						spilled.ScreenGui2 = Instance.new("ScreenGui")
						spilled.ScreenGui2.Name = "CustomScreenGui"
						spilled.ScreenGui2.Parent = spilled.PlayerGui
					end

					spilled.Frame2 = Instance.new("Frame")
					spilled.Frame2.Name = "BorderFrame"
					spilled.Frame2.Parent = spilled.ScreenGui2
					spilled.Frame2.Size = UDim2.new(0, 52, 0, 52)
					spilled.Frame2.Position = UDim2.new(0, 50, 0, 50)
					spilled.Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
					spilled.Frame2.BackgroundTransparency = 0
					spilled.Frame2.BorderSizePixel = 2
					spilled.Frame2.BorderColor3 = Color3.fromRGB(0, 255, 255)
					spilled.UICorner3 = Instance.new("UICorner")
					spilled.UICorner3.CornerRadius = UDim.new(1, 0)
					spilled.UICorner3.Parent = spilled.Frame2
					spilled.ImageButton2 = Instance.new("ImageButton")
					spilled.ImageButton2.Name = "CustomButton"
					spilled.ImageButton2.Parent = spilled.Frame2
					spilled.ImageButton2.Size = UDim2.new(1, -4, 1, -4)
					spilled.ImageButton2.Position = UDim2.new(0.5, 0, 0.5, 0)
					spilled.ImageButton2.AnchorPoint = Vector2.new(0.5, 0.5)
					spilled.ImageButton2.BackgroundTransparency = 1
					spilled.ImageButton2.Image = "rbxassetid://91742863926517"
					spilled.UICorner4 = Instance.new("UICorner")
					spilled.UICorner4.CornerRadius = UDim.new(1, 0)
					spilled.UICorner4.Parent = spilled.ImageButton2
					spilled.UIStroke2 = Instance.new("UIStroke")
					spilled.UIStroke2.Thickness = 2
					spilled.UIStroke2.Color = Color3.fromRGB(0, 255, 255)
					spilled.UIStroke2.Parent = spilled.Frame2
					spilled.UIStroke2.Enabled = false
					spilled.v841 = false
					game:GetService("ContentProvider"):PreloadAsync({ spilled.ImageButton2.Image }, function()
						spilled.v841 = true
					end)
					spilled.v842 = false
					spilled.Position3 = nil
					spilled.Position4 = nil
					spilled.Size2 = spilled.ImageButton2.Size
					spilled.v843 = false
					spilled.ImageButton2.InputBegan:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							spilled.v842 = true
							spilled.Position3 = input.Position
							spilled.Position4 = spilled.Frame2.Position
							spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
								Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 0.9, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 0.9)
							}):Play()
							input.Changed:Connect(function()
								if input.UserInputState == Enum.UserInputState.End then
									spilled.v842 = false

									local t90 = {
										Size = spilled.Size2
									}

									spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t90):Play()
								end
							end)
						end
					end)
					spilled.ImageButton2.InputChanged:Connect(function(input)
						if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and spilled.v842 then
							local v1772 = input.Position - spilled.Position3
							local uDim2 = UDim2.new(spilled.Position4.X.Scale, spilled.Position4.X.Offset + v1772.X, spilled.Position4.Y.Scale, spilled.Position4.Y.Offset + v1772.Y)

							spilled.TweenService:Create(spilled.Frame2, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
								Position = uDim2
							}):Play()
						end
					end)
					spilled.ImageButton2.MouseButton1Click:Connect(function()
						spilled.v843 = not spilled.v843
						spilled.UIStroke2.Enabled = spilled.v843

						if not spilled.v841 then
							return
						end

						if spilled.VirtualInputManager then
							task.defer(function()
								spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
								spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
							end)
						end
					end)
					spilled.ImageButton2.MouseEnter:Connect(function()
						spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 1.1, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 1.1)
						}):Play()
					end)
					spilled.ImageButton2.MouseLeave:Connect(function()
						local t91 = {
							Size = spilled.Size2
						}

						spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t91):Play()
					end)
					spilled.v845 = nil
					spilled.v846 = false
					spilled.s30 = ""
					spilled.v531 = false
					formatWithCommas = function(p240)
						local v1775 = tonumber(p240)

						if not v1775 then
							return "0"
						end

						local v1776 = tostring(v1775)
						local v1777

						repeat
							v1776, v1777 = v1776:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
						until v1777 == 0

						return v1776
					end
					spilled.t62 = {
						Serum = {
							"Attack Serum",
							"Armored Serum",
							"Female Serum"
						}
					}
					getDropQuantity = function(p241)
						local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
						local Interface = PlayerGui and PlayerGui:FindFirstChild("Interface")
						local Rewards = Interface and Interface:FindFirstChild("Rewards")
						local Main = Rewards and Rewards:FindFirstChild("Main")
						local Info = Main and Main:FindFirstChild("Info")
						local Main2 = Info and Info:FindFirstChild("Main")
						local Items = Main2 and Main2:FindFirstChild("Items")
						local n30 = 0

						if Items then
							local v1786, v1787, v1788 = ipairs(spilled.t62[p241] or { p241 })
							local v1789 = table.pack(v1786(v1787, v1788))

							if not v1789[1] then
								return tostring(n30)
							end

							local v1790 = v1789[2]
							local v1791 = v1789[1]

							while true do
								local v1792, v1793, v1794 = ipairs(Items:GetChildren())

								while true do
									local v1795 = table.pack(v1792(v1793, v1794))

									if not v1795[1] then
										break
									end

									local v1796 = v1795[2]

									v1794 = v1795[1]

									if v1796.Name == v1790 then
										local v1797, v1798, v1799 = pairs(v1796:GetDescendants())

										while true do
											local v1800 = table.pack(v1797(v1798, v1799))

											if not v1800[1] then
												break
											end

											local v1801 = v1800[2]

											v1799 = v1800[1]

											if v1801:IsA("TextLabel") then
												local match = v1801.Text:match("[%d,.]+")

												if match then
													local v1803 = match:gsub(",", "")
													local v1804 = tonumber(v1803)

													if v1804 then
														n30 += v1804
													end
												end
											end
										end
									end
								end

								local v1805 = table.pack(v1786(v1787, v1791))

								if not v1805[1] then
									break
								end

								v1790 = v1805[2]
								v1791 = v1805[1]
							end
						end

						return tostring(n30)
					end
					sendMissionCompleteWebhook = function()
						local v1806 = getRetryButton()

						if not isActuallyVisible(v1806) then
							return
						end

						local Amount = getText("Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount")

						if Amount ~= "0" then
							if Amount ~= spilled.v845 then
								spilled.v845 = Amount

								local Gold = getDropQuantity("Gold")
								local xp = getDropQuantity("XP")
								local bpXp = getDropQuantity("BP_XP")
								local Gems = getDropQuantity("Gems")
								local Serum = getDropQuantity("Serum")
								local Scarf = getDropQuantity("Scarf")
								local Common_Perk = getDropQuantity("Common_Perk")
								local Rare_Perk = getDropQuantity("Rare_Perk")
								local Epic_Perk = getDropQuantity("Epic_Perk")
								local Legendary_Perk = getDropQuantity("Legendary_Perk")
								local Prestige_Scroll = getDropQuantity("Prestige_Scroll")
								local Secret_Perk = getDropQuantity("Secret_Perk")
								local Amount2 = getText("Interface.Rewards.Main.Info.Main.Stats.Damage_Dealt.Amount")
								local Amount3 = getText("Interface.Rewards.Main.Info.Main.Stats.Titans_Killed.Amount")
								local Amount4 = getText("Interface.Rewards.Main.Info.Main.Stats.Critical_Hits.Amount")
								local sentAt = os.date("%d-%b-%Y %I:%M %p")
								local t92 = {
									title = "Mission Completed! | Vxeze Hub",
									thumbnail = {
										url = "https://cdn.discordapp.com/attachments/1267902834121379851/1421078917464461352/IMG_1745.gif?ex=69467860&is=694526e0&hm=18fcc4bfff963669954d819f0e7100d023455484db51e318295df428514ddcca&"
									},
									fields = {
										{
											name = "**User:**",
											value = spilled.LocalPlayer.Name,
											inline = false
										},
										{
											name = "**Stats:**",
											value = string.format([[%s Time Taken
%s Damage Dealt
%s Titan Kills
%s Critical Hits]], Amount, formatWithCommas(Amount2:gsub(",", "")), Amount3, Amount4),
											inline = true
										},
										{
											name = "**Rewards:**",
											value = string.format("%s Gold\n%s XP\n%s Gems", formatWithCommas(Gold), formatWithCommas(xp), formatWithCommas(Gems)),
											inline = true
										},
										{
											name = "**Drops:**",
											value = string.format([[Battle Pass XP: %s
Common Perks: %s
Rare Perks: %s
Epic Perks: %s
Legendary Perks: %s
Prestige Scroll: %s]], formatWithCommas(bpXp), formatWithCommas(Common_Perk), formatWithCommas(Rare_Perk), formatWithCommas(Epic_Perk), formatWithCommas(Legendary_Perk), formatWithCommas(Prestige_Scroll)),
											inline = true
										},
										{
											name = "**Special Rewards:**",
											value = string.format("Serum: %s\nMythical Perk: %s\nScarf: %s", formatWithCommas(Serum), formatWithCommas(Secret_Perk), formatWithCommas(Scarf)),
											inline = false
										}
									},
									footer = {
										text = "Sent at: " .. sentAt
									}
								}
								local content = (tonumber(Serum) or 0) > 0

								if not content then
									content = (tonumber(Secret_Perk) or 0) > 0
								end

								if not content then
									content = (tonumber(Scarf) or 0) > 0
								end

								local t93 = {
									content = content or nil,
									embeds = { t92 }
								}

								pcall(function()
									request({
										Url = "https://discord.com/api/webhooks/1451557055918899232/89Zgwi0P6VwsN23-zTHYuF3HtYzBl0DJ-yjCjcD7Pgsy7seF3w-xsTrktD-mymmj7jwM",
										Method = "POST",
										Headers = {
											["Content-Type"] = "application/json"
										},
										Body = spilled.v10:JSONEncode(t93)
									})
								end)

								if spilled.v846 and spilled.s30 ~= "" then
									pcall(function()
										request({
											Url = spilled.s30,
											Method = "POST",
											Headers = {
												["Content-Type"] = "application/json"
											},
											Body = spilled.v10:JSONEncode(t93)
										})
									end)
								end

								return
							end
						end
					end
					task.spawn(function()
						while true do
							sendMissionCompleteWebhook()
							task.wait(1)
						end
					end)
					spilled.Webhook2 = spilled.t2.Webhook
					spilled.r122 = spilled.Webhook2
					spilled.AddToggle8 = spilled.Webhook2.AddToggle
					spilled.s37 = "SendWebhookToggle"
					spilled.t65 = {
						Title = "Enable Webhook Notifications"
					}
					spilled.SendWebhook = spilled.t1.SendWebhook or false
					spilled.t65.Default = spilled.SendWebhook
					spilled.t65.Callback = function(p242)
						spilled.v846 = p242
						spilled.t1.SendWebhook = p242
						SaveSettings()
					end
					spilled.AddToggle8(spilled.r122, spilled.s37, spilled.t65)
					spilled.Webhook3 = spilled.t2.Webhook
					spilled.r122_6 = spilled.Webhook3
					spilled.AddToggle4 = spilled.Webhook3.AddToggle
					spilled.s31 = "DisplayUsernameToggle"
				end
			else
				spilled.t24.Default = false
				spilled.t24.Callback = function(p243)
					spilled.v245 = p243
					spilled.t1.AutoRetry = p243
					SaveSettings()
				end
				spilled.AddToggle2(spilled.v254, spilled.s17, spilled.t24)
				u174 = false
				thread = nil
				thread2 = nil
				u177 = nil
				spilled.t2.Automation:AddToggle("AutoEscape", {
					Title = "Auto Escape",
					Default = spilled.t1.AutoEscape or false,
					Callback = function(p244)
						u174 = p244
						spilled.t1.AutoEscape = p244
						SaveSettings()

						if u174 then
							thread = task.spawn(function()
								while u174 do
									local Interface = spilled.PlayerGui:FindFirstChild("Interface")
									local Buttons = Interface and Interface:FindFirstChild("Buttons")

									if Buttons then
										local children = Buttons:GetChildren()

										if #children > 0 then
											local v1830 = children[1]

											if v1830 ~= u177 then
												u177 = v1830
												spilled.v11:FireServer("Attacks", "Slash_Escape")
											end
										else
											u177 = nil
										end
									else
										u177 = nil
									end

									task.wait(0.1)
								end
							end)
							thread2 = task.spawn(function()
								while u174 do
									local Interface = spilled.PlayerGui:FindFirstChild("Interface")
									local Buttons = Interface and Interface:FindFirstChild("Buttons")

									if Buttons then
										local v1833, v1834, v1835 = pairs(Buttons:GetChildren())

										while true do
											local v1836 = table.pack(v1833(v1834, v1835))

											if not v1836[1] then
												break
											end

											local v1837 = v1836[2]

											v1835 = v1836[1]
											v1837:Destroy()
										end
									end

									task.wait(0.1)
								end
							end)
						else
							u174 = false
							u177 = nil
						end
					end
				})
				spilled.t2.Utilities:AddToggle("ToggleNotifications", {
					Title = "Notifications",
					Default = spilled.t1.Notifications or false,
					Callback = function(p245)
						spilled.v19 = p245
						spilled.t1.Notifications = p245
						SaveSettings()
					end
				})
				aristo_deletemap = spilled.ReplicatedStorage:FindFirstChild("aristo_deletemap") or Instance.new("Folder")
				aristo_deletemap.Name = "aristo_deletemap"
				aristo_deletemap.Parent = spilled.ReplicatedStorage
				spilled.t2.Utilities:AddToggle("DeleteMap", {
					Title = "Delete Map",
					Default = spilled.t1.DeleteMap or false,
					Callback = function(p246)
						spilled.t1.DeleteMap = p246
						SaveSettings()

						if p246 then
							local Climbable = workspace:FindFirstChild("Climbable")

							if Climbable then
								local Folder = Instance.new("Folder")

								Folder.Name = "Climbable"
								Folder.Parent = workspace
								Climbable.Parent = aristo_deletemap
							end

							local Unclimbable = workspace:FindFirstChild("Unclimbable")

							if Unclimbable then
								local v1841, v1842, v1843 = ipairs(Unclimbable:GetChildren())

								while true do
									local v1844 = table.pack(v1841(v1842, v1843))

									if not v1844[1] then
										break
									end

									local v1845 = v1844[2]

									v1843 = v1844[1]

									local Name = v1845.Name

									if Name ~= "Reloads" and Name ~= "Objective" and Name ~= "Cutscene" and not v1845:IsA("Terrain") and (not v1845:IsA("BasePart") or not (v1845.Size.Magnitude > 100)) then
										pcall(function()
											v1845.Parent = aristo_deletemap
										end)
									end
								end

								local Objective = Unclimbable:FindFirstChild("Objective")

								if Objective then
									local Guard = Objective:FindFirstChild("Guard")

									if Guard then
										local Collider = Guard:FindFirstChild("Collider")

										if Collider and Collider:IsA("BasePart") then
											Collider.CanTouch = false
											Collider.CanCollide = false
											Collider.Transparency = 1
										end
									end
								end
							end
						else
							local v1850, v1851, v1852 = ipairs(aristo_deletemap:GetChildren())

							while true do
								local v1853 = table.pack(v1850(v1851, v1852))

								if not v1853[1] then
									break
								end

								local v1854 = v1853[2]

								v1852 = v1853[1]

								if v1854.Name == "Climbable" then
									v1854.Parent = workspace
								elseif v1854:IsA("Instance") then
									v1854.Parent = workspace:FindFirstChild("Unclimbable") or workspace
								end
							end
						end
					end
				})
				u197 = false
				spilled.t2.Utilities:AddToggle("FailSafe", {
					Title = "Fail Safe",
					Default = spilled.t1.FailSafe or false,
					Callback = function(p247)
						u197 = p247
						spilled.t1.FailSafe = p247
						SaveSettings()

						if p247 then
							task.delay(180, function()
								if u197 then
									pcall(function()
										spilled.GET:InvokeServer("Functions", "Retry", "Add")
									end)
								end
							end)
						end
					end
				})
				spilled.t2.Utilities:AddToggle("AntiInjuries", {
					Title = "Anti Injuries",
					Default = spilled.t1.AntiInjuries or false,
					Callback = function(p248)
						spilled.t1.AntiInjuries = p248
						SaveSettings()

						if p248 then
							local Injuries = (spilled.LocalPlayer.Character or spilled.LocalPlayer.CharacterAdded:Wait()):WaitForChild("Injuries", 10)

							if not Injuries then
								return
							end

							local v1856, v1857, v1858 = pairs(Injuries:GetChildren())

							while true do
								local v1859 = table.pack(v1856(v1857, v1858))

								if not v1859[1] then
									break
								end

								local v1860 = v1859[2]

								v1858 = v1859[1]
								v1860:Destroy()
							end

							getgenv().AntiInjuryConnection = Injuries.ChildAdded:Connect(function(child)
								task.wait()
								child:Destroy()
							end)
						elseif getgenv().AntiInjuryConnection then
							getgenv().AntiInjuryConnection:Disconnect()
							getgenv().AntiInjuryConnection = nil
						end
					end
				})
				connection = nil
				spilled.t2.Utilities:AddToggle("RemoveDamageText", {
					Title = "Remove Damage Text",
					Default = spilled.t1.RemoveDamageText or false,
					Callback = function(p249)
						spilled.t1.RemoveDamageText = p249
						SaveSettings()

						if p249 then
							local v1861, v1862, v1863 = pairs(spilled.Interface:GetDescendants())

							while true do
								local v1864 = table.pack(v1861(v1862, v1863))

								if not v1864[1] then
									break
								end

								local v1865 = v1864[2]

								v1863 = v1864[1]

								if v1865:IsA("TextLabel") and v1865.Name == "Number" then
									v1865.Visible = false
								end
							end

							connection = spilled.Interface.DescendantAdded:Connect(function(descendant)
								if descendant:IsA("TextLabel") and descendant.Name == "Number" then
									descendant.Visible = false
								end
							end)
						elseif connection then
							connection:Disconnect()
							connection = nil
						end
					end
				})
				spilled.t2.Utilities:AddButton({
					Title = "Return to Lobby",
					Callback = function()
						spilled.TeleportService:Teleport(14916516914, spilled.LocalPlayer)
					end
				})
				spilled.t2.Utilities:AddButton({
					Title = "Return to Main Menu",
					Callback = function()
						spilled.TeleportService:Teleport(13379208636, spilled.LocalPlayer)
					end
				})
				spilled.t2.Utilities:AddButton({
					Title = "Force Retry",
					Callback = function()
						pcall(function()
							spilled.GET:InvokeServer("Functions", "Retry", "Add")
						end)
					end
				})
				spilled.vector3 = Vector3.new(50, 50, 50)
				t20 = {}
				spilled.connection = nil
				resizeNapes = function()
					local v1866, v1867, v1868 = pairs(workspace:GetDescendants())

					while true do
						local v1869 = table.pack(v1866(v1867, v1868))

						if not v1869[1] then
							break
						end

						local v1870 = v1869[2]

						v1868 = v1869[1]

						if v1870:IsA("BasePart") and v1870.Name == "Nape" then
							if not t20[v1870] then
								t20[v1870] = v1870.Size
							end

							v1870.Size = spilled.vector3
							v1870.CFrame = v1870.CFrame
						end
					end
				end
				spilled.t2.Visual:AddToggle("NapeExtend", {
					Title = "Nape Extender",
					Default = spilled.t1.NapeExtend or false,
					Callback = function(p250)
						spilled.t1.NapeExtend = p250
						SaveSettings()

						if p250 then
							spilled.lib:Notify({
								Title = "Warning",
								Content = "Nape Extender is highly detectable. Use with caution.",
								Duration = 5
							})
							resizeNapes()
							spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
								if descendant:IsA("BasePart") and descendant.Name == "Nape" then
									task.wait(0.1)

									if not t20[descendant] then
										t20[descendant] = descendant.Size
									end

									descendant.Size = spilled.vector3
									descendant.CFrame = descendant.CFrame
								end
							end)
						else
							if spilled.connection then
								spilled.connection:Disconnect()
								spilled.connection = nil
							end

							local v1871, v1872, v1873 = pairs(t20)

							while true do
								local v1874 = table.pack(v1871(v1872, v1873))

								if not v1874[1] then
									break
								end

								local v1875 = v1874[1]
								local v1876 = v1874[2]

								v1873 = v1874[1]

								if v1875 and v1875.Parent then
									v1875.Size = v1876
								end
							end

							t20 = {}
						end
					end
				})
				u224 = false
				color3 = Color3.fromRGB(100, 100, 100)
				vector3 = Vector3.new(10, 10, 10)
				createNapeESP = function(p251)
					if not p251:FindFirstChild("NapeESP") then
						local BoxHandleAdornment = Instance.new("BoxHandleAdornment")

						BoxHandleAdornment.Name = "NapeESP"
						BoxHandleAdornment.Adornee = p251
						BoxHandleAdornment.AlwaysOnTop = true
						BoxHandleAdornment.ZIndex = 5
						BoxHandleAdornment.Size = vector3
						BoxHandleAdornment.Transparency = 0.5
						BoxHandleAdornment.Color3 = color3
						BoxHandleAdornment.Parent = p251
					end
				end
				applyNapeESP = function()
					local Titans2 = workspace:FindFirstChild("Titans")

					if not Titans2 then
						return
					end

					local v1879, v1880, v1881 = ipairs(Titans2:GetChildren())

					while true do
						local v1882 = table.pack(v1879(v1880, v1881))

						if not v1882[1] then
							break
						end

						v1881 = v1882[1]

						local Hitboxes = (v1882[2]):FindFirstChild("Hitboxes")

						if Hitboxes then
							local Hit = Hitboxes:FindFirstChild("Hit")

							if Hit then
								local Nape = Hit:FindFirstChild("Nape")

								if Nape and Nape:IsA("BasePart") then
									createNapeESP(Nape)
								end
							end
						end
					end
				end
				removeAllNapeESP = function()
					local Titans2 = workspace:FindFirstChild("Titans")

					if not Titans2 then
						return
					end

					local v1887, v1888, v1889 = ipairs(Titans2:GetChildren())

					while true do
						local v1890 = table.pack(v1887(v1888, v1889))

						if not v1890[1] then
							break
						end

						v1889 = v1890[1]

						local Hitboxes = (v1890[2]):FindFirstChild("Hitboxes")

						if Hitboxes then
							local Hit = Hitboxes:FindFirstChild("Hit")

							if Hit then
								local Nape = Hit:FindFirstChild("Nape")

								if Nape and Nape:FindFirstChild("NapeESP") then
									Nape.NapeESP:Destroy()
								end
							end
						end
					end
				end
				updateNapeESPColor = function()
					local Titans2 = workspace:FindFirstChild("Titans")

					if not Titans2 then
						return
					end

					local v1895, v1896, v1897 = ipairs(Titans2:GetChildren())

					while true do
						local v1898 = table.pack(v1895(v1896, v1897))

						if not v1898[1] then
							break
						end

						v1897 = v1898[1]

						local Hitboxes = (v1898[2]):FindFirstChild("Hitboxes")

						if Hitboxes then
							local Hit = Hitboxes:FindFirstChild("Hit")

							if Hit then
								local Nape = Hit:FindFirstChild("Nape")

								if Nape then
									local NapeESP2 = Nape:FindFirstChild("NapeESP")

									if NapeESP2 then
										NapeESP2.Color3 = color3
									end
								end
							end
						end
					end
				end
				Titans = workspace:FindFirstChild("Titans")

				if Titans then
					Titans.ChildAdded:Connect(function(child)
						if not u224 then
							return
						end

						task.wait(0.5)

						local Hitboxes = child:FindFirstChild("Hitboxes")

						if Hitboxes then
							local Hit = Hitboxes:FindFirstChild("Hit")

							if Hit then
								local Nape = Hit:FindFirstChild("Nape")

								if Nape then
									createNapeESP(Nape)
								end
							end
						end
					end)
				end

				spilled.t2.Visual:AddToggle("NapeESP", {
					Title = "Nape ESP",
					Default = spilled.t1.NapeESP or false,
					Callback = function(p252)
						u224 = p252
						spilled.t1.NapeESP = p252
						SaveSettings()

						if p252 then
							applyNapeESP()
						else
							removeAllNapeESP()
						end
					end
				})
				ESPColorPicker = spilled.t2.Visual:AddColorpicker("ESPColorPicker", {
					Title = "ESP Color",
					Default = spilled.t1.ESPColor or color3
				})
				ESPColorPicker:OnChanged(function(p253)
					color3 = p253
					spilled.t1.ESPColor = p253
					SaveSettings()
					updateNapeESPColor()
				end)
				ESPColorPicker:SetValueRGB(spilled.t1.ESPColor or Color3.fromRGB(100, 100, 100))
				Skip = spilled.Interface and spilled.Interface:FindFirstChild("Skip")
				spilled.v348 = false
				shouldClickSkip = function()
					return Skip and Skip.Visible and Skip.AbsoluteSize.Magnitude > 10
				end
				pressSkipKey = function()
					updateNavigation(Skip)
					spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
					spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
					task.wait(0.01)
					updateNavigation(nil)
				end
				task.spawn(function()
					while true do
						if spilled.v348 then
							if shouldClickSkip() then
								pressSkipKey()
								task.wait(1)
							end
						end

						task.wait(0.5)
					end
				end)
				Raids = spilled.t2.Raids
				spilled.v349 = Raids
				spilled.AddToggle3 = Raids.AddToggle
				spilled.s18 = "AutoSkipCutscene"
				spilled.t26 = {
					Title = "Auto Skip Cutscene"
				}
				spilled.v889 = spilled.t1.AutoSkipCutscene

				if spilled.v889 then
					spilled.t26.Default = spilled.v889
					spilled.t26.Callback = function(p254)
						spilled.v348 = p254
						spilled.t1.AutoSkipCutscene = p254
						SaveSettings()
					end
					spilled.AddToggle3(spilled.v349, spilled.s18, spilled.t26)
					spilled.v890 = false
					spilled.v891 = false
					canClick = function(p255)
						return p255 and p255.Visible and p255.AbsoluteSize.Magnitude > 10
					end
					isActuallyVisible = function(p256)
						if not p256 then
							return false
						end

						local Parent = p256

						while true do
							if not Parent then
								return p256.AbsoluteSize.Magnitude > 10
							end

							if Parent == spilled.PlayerGui then
								return p256.AbsoluteSize.Magnitude > 10
							end

							local ok, result = pcall(function()
								return Parent.Visible
							end)

							if not ok or result then
								Parent = Parent.Parent

								continue
							end

							break
						end

						return false
					end
					clickButton = function(p257)
						if not p257 then
							return false
						end

						local AbsolutePosition = p257.AbsolutePosition
						local AbsoluteSize = p257.AbsoluteSize
						local guiInset = spilled.GuiService:GetGuiInset()
						local v1912 = AbsolutePosition.X + AbsoluteSize.X / 2
						local v1913 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

						spilled.VirtualInputManager:SendMouseMoveEvent(v1912, v1913, game)
						task.wait(0.05)
						spilled.VirtualInputManager:SendMouseButtonEvent(v1912, v1913, 0, true, game, 0)
						task.wait(0.05)
						spilled.VirtualInputManager:SendMouseButtonEvent(v1912, v1913, 0, false, game, 0)

						return true
					end
					task.spawn(function()
						local Chests = spilled.Interface:WaitForChild("Chests")
						local Free = Chests:WaitForChild("Free")
						local Finish = Chests:WaitForChild("Finish")

						while true do
							if spilled.v890 then
								if isActuallyVisible(Finish) then
									if canClick(Free) then
										clickButton(Free)
										task.wait(7 + math.random(0.5, 1))
									end

									if canClick(Finish) then
										clickButton(Finish)
										task.wait(2)
									end

									while isActuallyVisible(Finish) do
										task.wait(1)
									end

									continue
								end
							end

							task.wait(1)
						end
					end)
					task.spawn(function()
						local Chests = spilled.Interface:WaitForChild("Chests")
						local Premium = Chests:WaitForChild("Premium")
						local Finish = Chests:WaitForChild("Finish")

						while true do
							if spilled.v891 and isActuallyVisible(Finish) then
								if canClick(Premium) then
									clickButton(Premium)
									task.wait(7 + math.random(0.5, 1))
								end

								if canClick(Finish) then
									clickButton(Finish)
									task.wait(2)
								end

								while isActuallyVisible(Finish) do
									task.wait(1)
								end
							else
								task.wait(1)
							end
						end
					end)
					spilled.Raids = spilled.t2.Raids
					spilled.r85_6 = spilled.Raids
					spilled.AddToggle9 = spilled.Raids.AddToggle
					spilled.s38 = "AutoPremiumChest"
					spilled.t66 = {
						Title = "Start Premium Chest"
					}
					spilled.AutoPremiumChest = spilled.t1.AutoPremiumChest or false
					spilled.t66.Default = spilled.AutoPremiumChest
					spilled.t66.Callback = function(p258)
						spilled.v891 = p258
						spilled.t1.AutoPremiumChest = p258
						SaveSettings()
					end
					spilled.AddToggle9(spilled.r85_6, spilled.s38, spilled.t66)
					spilled.Raids2 = spilled.t2.Raids
					spilled.r85_8 = spilled.Raids2
					spilled.AddToggle10 = spilled.Raids2.AddToggle
					spilled.s39 = "AutoFreeChest"
					spilled.t67 = {
						Title = "Start Free Chest"
					}
					spilled.AutoFreeChest = spilled.t1.AutoFreeChest or false
					spilled.t67.Default = spilled.AutoFreeChest
					spilled.t67.Callback = function(p259)
						spilled.v890 = p259
						spilled.t1.AutoFreeChest = p259
						SaveSettings()
					end
					spilled.AddToggle10(spilled.r85_8, spilled.s39, spilled.t67)
					spilled.v903 = false
					findButton = function(p260, p261)
						if p260 then
							searchRecursive = function(p262)
								if p262.Name == p261 and p262:IsA("GuiButton") then
									return p262
								end

								local v1920, v1921, v1922 = pairs(p262:GetChildren())
								local v1923

								repeat
									local v1924 = table.pack(v1920(v1921, v1922))

									if not v1924[1] then
										return nil
									end

									v1922 = v1924[1]
									v1923 = searchRecursive(v1924[2])
								until v1923

								return v1923
							end

							return searchRecursive(p260)
						end

						return nil
					end
					findButtonByText = function(p263, p264)
						if p263 then
							searchRecursive = function(p265)
								if p265:IsA("GuiButton") or p265:IsA("TextButton") then
									local Text = p265:FindFirstChild("Text") or p265.Text

									if Text and string.find(string.lower(tostring(Text)), string.lower(p264)) then
										return p265
									end
								end

								local v1926, v1927, v1928 = pairs(p265:GetChildren())
								local v1929

								repeat
									local v1930 = table.pack(v1926(v1927, v1928))

									if not v1930[1] then
										return nil
									end

									v1928 = v1930[1]
									v1929 = searchRecursive(v1930[2])
								until v1929

								return v1929
							end

							return searchRecursive(p263)
						end

						return nil
					end
					task.spawn(function()
						local Interface = spilled.PlayerGui:WaitForChild("Interface", 10)

						if not Interface then
							return
						end

						local v1932
						local v1933, v1934, v1935 = pairs({
							"Customisation.Family.Buttons_2.Roll",
							"Roll",
							"RollButton"
						})
						local exitTo
						local v1937

						repeat
							local v1938 = table.pack(v1933(v1934, v1935))

							if not v1938[1] then
								exitTo = 1

								break
							end

							v1935 = v1938[1]

							local v1939 = string.split(v1938[2], ".")

							v1937 = Interface

							local v1940, v1941, v1942 = pairs(v1939)

							while true do
								local v1943 = table.pack(v1940(v1941, v1942))

								if not v1943[1] then
									break
								end

								local v1944 = v1943[2]

								v1942 = v1943[1]
								v1937 = v1937 and v1937:FindFirstChild(v1944)
							end
						until v1937

						if exitTo == 1 then
							local v1945 = findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

							if v1945 then
								while true do
									if spilled.v903 then
										if not canClick(v1945) or not isActuallyVisible(v1945) then
											task.wait(1)

											continue
										end

										clickButton(v1945)
										task.wait(0.2 + math.random(0.1, 0.3))
									else
										task.wait(1)
									end
								end
							end
						else
							local exitTo2

							repeat
								if v1937:IsA("GuiButton") then
									v1932 = v1937

									break
								end

								exitTo2 = nil

								while true do
									local v1947 = table.pack(v1933(v1934, v1935))

									if not v1947[1] then
										break
									end

									v1935 = v1947[1]

									local v1948 = string.split(v1947[2], ".")

									v1937 = Interface

									local v1949, v1950, v1951 = pairs(v1948)

									while true do
										local v1952 = table.pack(v1949(v1950, v1951))

										if not v1952[1] then
											break
										end

										local v1953 = v1952[2]

										v1951 = v1952[1]
										v1937 = v1937 and v1937:FindFirstChild(v1953)
									end

									if v1937 then
										exitTo2 = 1

										break
									end
								end
							until exitTo2 ~= 1

							v1932 = v1932 or findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

							if v1932 then
								while true do
									if spilled.v903 then
										if not canClick(v1932) or not isActuallyVisible(v1932) then
											task.wait(1)

											continue
										end

										clickButton(v1932)
										task.wait(0.2 + math.random(0.1, 0.3))
									else
										task.wait(1)
									end
								end
							end
						end
					end)

					if game.PlaceId == 13379208636 then
						MainMenu = spilled.t2.MainMenu
						v153 = MainMenu
						AddToggle = MainMenu.AddToggle
						s4 = "AutoRollToggle"
						t11 = {
							Title = "Auto Roll"
						}
						AutoRoll = spilled.t1.AutoRoll or false
						t11.Default = AutoRoll
						t11.Callback = function(p266)
							spilled.v903 = p266
							spilled.t1.AutoRoll = p266
							SaveSettings()
						end
						AddToggle(v153, s4, t11)
					end

					getgenv().selectedMap = "Shiganshina"
					getgenv().selectedDifficulty = "Hard"
					getgenv().selectedObjective = "Skirmish"
					spilled.t52 = {}
					Missions = spilled.t2.Missions
					v159 = Missions
					AddDropdown = Missions.AddDropdown
					s5 = "MapDropdown"
					t12 = {
						Title = "Select Map",
						Values = {
							"Shiganshina",
							"Trost",
							"Outskirts",
							"Giant Forest",
							"Utgard",
							"Loading Docks",
							"Stohess"
						},
						Multi = false
					}
					SelectedMap = spilled.t1.SelectedMap or "Shiganshina"
					t12.Default = SelectedMap
					t12.Callback = function(p267)
						getgenv().selectedMap = p267
						spilled.t1.SelectedMap = p267
						SaveSettings()
					end
					AddDropdown(v159, s5, t12)
					Missions2 = spilled.t2.Missions
					v165 = Missions2
					AddDropdown2 = Missions2.AddDropdown
					s6 = "DifficultyDropdown"
					t13 = {
						Title = "Select Difficulty",
						Values = {
							"Easy",
							"Normal",
							"Hard",
							"Severe",
							"Aberrant"
						},
						Multi = false
					}
					spilled.SelectedDifficulty = spilled.t1.SelectedDifficulty or "Hard"
					t13.Default = spilled.SelectedDifficulty
					t13.Callback = function(p268)
						getgenv().selectedDifficulty = p268
						spilled.t1.SelectedDifficulty = p268
						SaveSettings()
					end
					AddDropdown2(v165, s6, t13)
					Missions3 = spilled.t2.Missions
					v170 = Missions3
					AddDropdown3 = Missions3.AddDropdown
					s7 = "ObjectiveDropdown"
					spilled.t68 = {
						Title = "Select Objective",
						Values = {
							"Skirmish",
							"Breach",
							"Protect",
							"Escort",
							"Defend",
							"Stall",
							"Guard",
							"Random"
						},
						Multi = false
					}
					spilled.SelectedObjective = spilled.t1.SelectedObjective or "Skirmish"
					spilled.t68.Default = spilled.SelectedObjective
					spilled.t68.Callback = function(p269)
						getgenv().selectedObjective = p269
						spilled.t1.SelectedObjective = p269
						SaveSettings()
					end
					AddDropdown3(v170, s7, spilled.t68)
					spilled.t53 = {}
					spilled.s32 = "No Perks"
					spilled.t53[1] = spilled.s32
					spilled.t53[2] = "No Skills"
					spilled.t53[3] = "No Talents"
					spilled.t53[4] = "Nightmare"
					spilled.t53[5] = "Oddball"
					spilled.t53[6] = "Injury Prone"
					spilled.t53[7] = "Chronic Injuries"
					spilled.t53[8] = "Fog"
					spilled.t53[9] = "Glass Cannon"
					spilled.t53[10] = "Time Trial"
					spilled.t53[11] = "Boring"
					spilled.t53[12] = "Simple"
					spilled.Missions = spilled.t2.Missions
					spilled.r91_4 = spilled.Missions
					spilled.AddDropdown = spilled.Missions.AddDropdown
					spilled.s33 = "ModifierDropdown"
					spilled.t54 = {
						Title = "Modifiers",
						Description = "Select mission modifiers",
						Values = spilled.t53,
						Multi = true
					}
					spilled.SelectedModifiers = spilled.t1.SelectedModifiers or {}
					spilled.t54.Default = spilled.SelectedModifiers
					spilled.t54.Callback = function(p270)
						local v1954, v1955, v1956 = ipairs(spilled.t53)

						while true do
							local v1957 = table.pack(v1954(v1955, v1956))

							if not v1957[1] then
								break
							end

							local v1958 = v1957[2]

							v1956 = v1957[1]

							if v1958 ~= "None" then
								spilled.t52[v1958] = false
							end
						end

						if table.find(p270, "None") then
							spilled.t52 = {}
							spilled.t1.SelectedModifiers = {}
							SaveSettings()

							if spilled.v19 then
								spilled.lib:Notify({
									Title = "Modifiers Updated",
									Content = "Selected: None",
									Duration = 3
								})
							end

							return
						end

						local v1959, v1960, v1961 = ipairs(p270)

						while true do
							local v1962 = table.pack(v1959(v1960, v1961))

							if not v1962[1] then
								break
							end

							local v1963 = v1962[2]

							v1961 = v1962[1]
							spilled.t52[v1963] = true
						end

						spilled.t1.SelectedModifiers = p270
						SaveSettings()

						if spilled.v19 then
							spilled.lib:Notify({
								Title = "Modifiers Updated",
								Content = "Selected: " .. table.concat(p270, ", "),
								Duration = 3
							})
						end
					end
					spilled.AddDropdown(spilled.r91_4, spilled.s33, spilled.t54)
					spilled.t2.Missions:AddButton({
						Title = "Start Mission (Lobby)",
						Callback = function()
							if not spilled.ReplicatedStorage:FindFirstChild("Missions") then
								return
							end

							spilled.GET:InvokeServer("Missions", "Open")
							task.wait(1.5)

							local t94 = {}
							local v1965, v1966, v1967 = ipairs(spilled.t53)
							local v1968 = v1965
							local v1969 = v1966
							local v1970 = v1967

							while true do
								local v1971 = table.pack(v1968(v1969, v1970))

								if not v1971[1] then
									break
								end

								local v1972 = v1971[2]

								v1970 = v1971[1]

								if spilled.t52[v1972] then
									table.insert(t94, v1972)
								end
							end

							spilled.v11:FireServer("S_Missions", "Create", {
								Name = getgenv().selectedMap,
								Difficulty = getgenv().selectedDifficulty,
								Type = "Missions",
								Objective = getgenv().selectedObjective
							})

							local v1973 = false
							local n31 = 0
							local v1975

							while n31 < 10 do
								local v1976, v1977, v1978 = pairs(spilled.ReplicatedStorage.Missions:GetChildren())

								while true do
									local v1979 = table.pack(v1976(v1977, v1978))

									if not v1979[1] then
										break
									end

									local v1980 = v1979[2]

									v1978 = v1979[1]

									local Leader = v1980:FindFirstChild("Leader")

									if Leader and Leader.Value == spilled.LocalPlayer.Name then
										v1975 = v1980
										v1973 = true

										break
									end
								end

								if v1973 then
									break
								end

								task.wait(1)
								n31 += 1
							end

							if v1973 and v1975 then
								local v1982, v1983, v1984 = ipairs(t94)
								local v1985 = table.pack(v1982(v1983, v1984))

								if not v1985[1] then
									task.wait(1)
									spilled.v11:FireServer("S_Missions", "Start")

									return
								end

								local v1986 = v1985[1]

								spilled.GET:InvokeServer("S_Missions", "Modify", v1985[2])

								local task_ = task

								while true do
									task_.wait(0.1)

									local v1988 = table.pack(v1982(v1983, v1986))

									if not v1988[1] then
										break
									end

									v1986 = v1988[1]
									spilled.GET:InvokeServer("S_Missions", "Modify", v1988[2])
									task_ = task
								end

								task.wait(1)
								spilled.v11:FireServer("S_Missions", "Start")
							end
						end
					})
					spilled.v819 = false
					spilled.v820 = false
					countAliveTitans = function()
						local Titans2 = workspace:FindFirstChild("Titans")

						if not Titans2 then
							return 0
						end

						local n32 = 0
						local v1991, v1992, v1993 = ipairs(Titans2:GetChildren())

						while true do
							local v1994 = table.pack(v1991(v1992, v1993))

							if not v1994[1] then
								break
							end

							v1993 = v1994[1]

							local Humanoid = (v1994[2]):FindFirstChild("Humanoid")

							if Humanoid and Humanoid.Health > 0 then
								n32 += 1
							end
						end

						return n32
					end
					enableAutoFeatures = function()
						if not spilled.v18 then
							spilled.v18 = true
							spilled.s1 = "Gliding"
							task.spawn(killFromAbove)
						end

						spilled.v20 = true

						if spilled.Gradient then
							spilled.v820 = true
							task.spawn(improvedAutoReload)
						end
					end
					disableAutoFeatures = function()
						spilled.v18 = false
						spilled.v20 = false
						spilled.v820 = false
					end
					autoCompleteMissionLoop = function()
						while spilled.v819 do
							if countAliveTitans() == 0 then
								if spilled.v19 then
									spilled.lib:Notify({
										Title = "Mission Automation",
										Content = "All titans eliminated!",
										Duration = 3
									})
								end

								disableAutoFeatures()

								break
							end

							enableAutoFeatures()
							task.wait(math.random(120, 180) / 100)
						end
					end
					spilled.Missions2 = spilled.t2.Missions
					spilled.r93_3 = spilled.Missions2
					spilled.AddToggle5 = spilled.Missions2.AddToggle
					spilled.s34 = "AutoCompleteMission"
					spilled.t56 = {
						Title = "Start Complete Mission"
					}
					spilled.AutoCompleteMission = spilled.t1.AutoCompleteMission or false
					spilled.t56.Default = spilled.AutoCompleteMission
					spilled.t56.Callback = function(p271)
						spilled.v819 = p271
						spilled.t1.AutoCompleteMission = p271
						SaveSettings()

						if p271 then
							spilled.lib:Notify({
								Title = "Warning",
								Content = "Mission automation may attract attention. Use wisely.",
								Duration = 5
							})
							task.spawn(autoCompleteMissionLoop)
						else
							disableAutoFeatures()
						end
					end
					spilled.AddToggle5(spilled.r93_3, spilled.s34, spilled.t56)
					improvedAutoReload = function()
						while spilled.v820 do
							task.wait(0.5)

							if spilled.Gradient then
								if spilled.Gradient.Offset.X <= -0.15 then
									pcall(function()
										spilled.GET:InvokeServer("Blades", "Reload")
									end)
									task.wait(1)
								end
							end
						end
					end
					handleAutoReloadToggle = function(p272)
						if not spilled.Gradient then
							return
						end

						spilled.v820 = p272
						spilled.t1.AutoReload = p272
						SaveSettings()

						if p272 then
							task.spawn(improvedAutoReload)
						end
					end
					spilled.Automation = spilled.t2.Automation
					spilled.r93_5 = spilled.Automation
					spilled.AddToggle6 = spilled.Automation.AddToggle
					spilled.s35 = "AutoReload"
					spilled.t57 = {
						Title = "Reload Blades"
					}
					spilled.AutoReload = spilled.t1.AutoReload or false
					spilled.t57.Default = spilled.AutoReload
					spilled.t57.Callback = handleAutoReloadToggle
					spilled.AddToggle6(spilled.r93_5, spilled.s35, spilled.t57)
					spilled.ok4, spilled.result4 = pcall(function()
						return spilled.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Storage", 5):WaitForChild("Skill", 5)
					end)

					if spilled.ok4 and spilled.result4 then
						spilled.r95_3 = require(spilled.result4)
					else
						spilled.r95_3 = {}
					end

					spilled.v825 = false
					spilled.t58 = {
						["14"] = {
							lastUsed = 0,
							initialDelay = 0
						},
						["23"] = {
							lastUsed = 0,
							initialDelay = 0.4
						}
					}
					spilled.v826, spilled.v827, spilled.v828 = pairs(spilled.t58)
					spilled.r98 = spilled.v826
					spilled.r99 = spilled.v827
					spilled.r100 = spilled.v828

					while true do
						local v1996 = table.pack(spilled.r98(spilled.r99, spilled.r100))

						if not v1996[1] then
							break
						end

						spilled.v830 = v1996[1]
						spilled.v831 = v1996[2]
						spilled.r100 = v1996[1]
						task.spawn(function()
							task.wait(spilled.v831.initialDelay)

							while true do
								task.wait(0.1)

								if spilled.v825 then
									local now = tick()
									local v1998 = typeof(spilled.r95_3) == "table"

									if v1998 then
										v1998 = spilled.r95_3[spilled.v830]

										if v1998 and v1998.Cooldown then
											if not (v1998.Cooldown <= now - spilled.v831.lastUsed) then
												continue
											end

											if pcall(function()
												spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
											end) then
												spilled.v831.lastUsed = tick()
											end
										end

										continue
									end

									if v1998 and v1998.Cooldown then
										if not (v1998.Cooldown <= now - spilled.v831.lastUsed) then
											continue
										end

										if pcall(function()
											spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
										end) then
											spilled.v831.lastUsed = tick()
										end
									end
								end
							end
						end)
					end

					spilled.Combat = spilled.t2.Combat
					spilled.r98_1 = spilled.Combat
					spilled.AddToggle7 = spilled.Combat.AddToggle
					spilled.s36 = "TitanRipper"
					spilled.t59 = {
						Title = "Titan Ripper"
					}
					spilled.TitanRipper = spilled.t1.TitanRipper or false
					spilled.t59.Default = spilled.TitanRipper
					spilled.t59.Callback = function(p273)
						spilled.v825 = p273
						spilled.t1.TitanRipper = p273
						SaveSettings()

						if p273 then
							local v1999, v2000, v2001 = pairs(spilled.t58)

							while true do
								local v2002 = table.pack(v1999(v2000, v2001))

								if not v2002[1] then
									break
								end

								local v2003 = v2002[2]

								v2001 = v2002[1]
								v2003.lastUsed = 0
								v2003.initialDelayDone = false
							end

							resizeNapes()
							spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
								if descendant:IsA("BasePart") and descendant.Name == "Nape" then
									task.wait(0.1)
									descendant.Size = spilled.vector3
									descendant.CFrame = descendant.CFrame
								end
							end)
						elseif spilled.connection then
							spilled.connection:Disconnect()
							spilled.connection = nil
						end
					end
					spilled.AddToggle7(spilled.r98_1, spilled.s36, spilled.t59)
					spilled.tostring = tostring
					spilled.v838 = identifyexecutor() or ""
					spilled.v839 = spilled.tostring(spilled.v838)
					spilled.v840 = ({
						Zenith = true,
						Volt = true,
						Wave = true,
						Potassium = true,
						Seliware = true,
						SirHurt = true,
						Hydrogen = "macOS",
						MacSploit = "macOS"
					})[spilled.v839]

					if spilled.v840 == "macOS" then
						spilled.lib:Notify({
							Title = "Premium Vxeze Hub",
							Content = "Paid Executor (macOS)",
							SubContent = "Executor: " .. spilled.v839,
							Duration = 5
						})
						spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

						if spilled.CustomScreenGui2 then
							spilled.CustomScreenGui2:Destroy()
						end

						spilled.ScreenGui2 = Instance.new("ScreenGui")
						spilled.ScreenGui2.Name = "CustomScreenGui"
						spilled.ScreenGui2.Parent = spilled.PlayerGui
					elseif spilled.v840 then
						spilled.lib:Notify({
							Title = "Premium Vxeze Hub",
							Content = "Paid Executor (Windows)",
							SubContent = "Executor: " .. spilled.v839,
							Duration = 5
						})
						spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

						if spilled.CustomScreenGui2 then
							spilled.CustomScreenGui2:Destroy()
						end

						spilled.ScreenGui2 = Instance.new("ScreenGui")
						spilled.ScreenGui2.Name = "CustomScreenGui"
						spilled.ScreenGui2.Parent = spilled.PlayerGui
					else
						spilled.lib:Notify({
							Title = "Premium Vxeze Hub",
							Content = "Free Executor (Windows/Mobile)",
							SubContent = "Executor: " .. spilled.v839,
							Duration = 5
						})
						spilled.CustomScreenGui3 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

						if spilled.CustomScreenGui3 then
							spilled.CustomScreenGui3:Destroy()
						end

						spilled.ScreenGui2 = Instance.new("ScreenGui")
						spilled.ScreenGui2.Name = "CustomScreenGui"
						spilled.ScreenGui2.Parent = spilled.PlayerGui
					end

					spilled.Frame2 = Instance.new("Frame")
					spilled.Frame2.Name = "BorderFrame"
					spilled.Frame2.Parent = spilled.ScreenGui2
					spilled.Frame2.Size = UDim2.new(0, 52, 0, 52)
					spilled.Frame2.Position = UDim2.new(0, 50, 0, 50)
					spilled.Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
					spilled.Frame2.BackgroundTransparency = 0
					spilled.Frame2.BorderSizePixel = 2
					spilled.Frame2.BorderColor3 = Color3.fromRGB(0, 255, 255)
					spilled.UICorner3 = Instance.new("UICorner")
					spilled.UICorner3.CornerRadius = UDim.new(1, 0)
					spilled.UICorner3.Parent = spilled.Frame2
					spilled.ImageButton2 = Instance.new("ImageButton")
					spilled.ImageButton2.Name = "CustomButton"
					spilled.ImageButton2.Parent = spilled.Frame2
					spilled.ImageButton2.Size = UDim2.new(1, -4, 1, -4)
					spilled.ImageButton2.Position = UDim2.new(0.5, 0, 0.5, 0)
					spilled.ImageButton2.AnchorPoint = Vector2.new(0.5, 0.5)
					spilled.ImageButton2.BackgroundTransparency = 1
					spilled.ImageButton2.Image = "rbxassetid://91742863926517"
					spilled.UICorner4 = Instance.new("UICorner")
					spilled.UICorner4.CornerRadius = UDim.new(1, 0)
					spilled.UICorner4.Parent = spilled.ImageButton2
					spilled.UIStroke2 = Instance.new("UIStroke")
					spilled.UIStroke2.Thickness = 2
					spilled.UIStroke2.Color = Color3.fromRGB(0, 255, 255)
					spilled.UIStroke2.Parent = spilled.Frame2
					spilled.UIStroke2.Enabled = false
					spilled.v841 = false
					game:GetService("ContentProvider"):PreloadAsync({ spilled.ImageButton2.Image }, function()
						spilled.v841 = true
					end)
					spilled.v842 = false
					spilled.Position3 = nil
					spilled.Position4 = nil
					spilled.Size2 = spilled.ImageButton2.Size
					spilled.v843 = false
					spilled.ImageButton2.InputBegan:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							spilled.v842 = true
							spilled.Position3 = input.Position
							spilled.Position4 = spilled.Frame2.Position
							spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
								Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 0.9, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 0.9)
							}):Play()
							input.Changed:Connect(function()
								if input.UserInputState == Enum.UserInputState.End then
									spilled.v842 = false

									local t95 = {
										Size = spilled.Size2
									}

									spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t95):Play()
								end
							end)
						end
					end)
					spilled.ImageButton2.InputChanged:Connect(function(input)
						if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and spilled.v842 then
							local v2005 = input.Position - spilled.Position3
							local uDim2 = UDim2.new(spilled.Position4.X.Scale, spilled.Position4.X.Offset + v2005.X, spilled.Position4.Y.Scale, spilled.Position4.Y.Offset + v2005.Y)

							spilled.TweenService:Create(spilled.Frame2, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
								Position = uDim2
							}):Play()
						end
					end)
					spilled.ImageButton2.MouseButton1Click:Connect(function()
						spilled.v843 = not spilled.v843
						spilled.UIStroke2.Enabled = spilled.v843

						if not spilled.v841 then
							return
						end

						if spilled.VirtualInputManager then
							task.defer(function()
								spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
								spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
							end)
						end
					end)
					spilled.ImageButton2.MouseEnter:Connect(function()
						spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 1.1, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 1.1)
						}):Play()
					end)
					spilled.ImageButton2.MouseLeave:Connect(function()
						local t96 = {
							Size = spilled.Size2
						}

						spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t96):Play()
					end)
					spilled.v845 = nil
					spilled.v846 = false
					spilled.s30 = ""
					spilled.v531 = false
					formatWithCommas = function(p274)
						local v2008 = tonumber(p274)

						if not v2008 then
							return "0"
						end

						local v2009 = tostring(v2008)
						local v2010

						repeat
							v2009, v2010 = v2009:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
						until v2010 == 0

						return v2009
					end
					spilled.t62 = {
						Serum = {
							"Attack Serum",
							"Armored Serum",
							"Female Serum"
						}
					}
					getDropQuantity = function(p275)
						local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
						local Interface = PlayerGui and PlayerGui:FindFirstChild("Interface")
						local Rewards = Interface and Interface:FindFirstChild("Rewards")
						local Main = Rewards and Rewards:FindFirstChild("Main")
						local Info = Main and Main:FindFirstChild("Info")
						local Main2 = Info and Info:FindFirstChild("Main")
						local Items = Main2 and Main2:FindFirstChild("Items")
						local n33 = 0

						if Items then
							local v2019, v2020, v2021 = ipairs(spilled.t62[p275] or { p275 })
							local v2022 = table.pack(v2019(v2020, v2021))

							if not v2022[1] then
								return tostring(n33)
							end

							local v2023 = v2022[2]
							local v2024 = v2022[1]

							while true do
								local v2025, v2026, v2027 = ipairs(Items:GetChildren())

								while true do
									local v2028 = table.pack(v2025(v2026, v2027))

									if not v2028[1] then
										break
									end

									local v2029 = v2028[2]

									v2027 = v2028[1]

									if v2029.Name == v2023 then
										local v2030, v2031, v2032 = pairs(v2029:GetDescendants())

										while true do
											local v2033 = table.pack(v2030(v2031, v2032))

											if not v2033[1] then
												break
											end

											local v2034 = v2033[2]

											v2032 = v2033[1]

											if v2034:IsA("TextLabel") then
												local match = v2034.Text:match("[%d,.]+")

												if match then
													local v2036 = match:gsub(",", "")
													local v2037 = tonumber(v2036)

													if v2037 then
														n33 += v2037
													end
												end
											end
										end
									end
								end

								local v2038 = table.pack(v2019(v2020, v2024))

								if not v2038[1] then
									break
								end

								v2023 = v2038[2]
								v2024 = v2038[1]
							end
						end

						return tostring(n33)
					end
					sendMissionCompleteWebhook = function()
						local v2039 = getRetryButton()

						if not isActuallyVisible(v2039) then
							return
						end

						local Amount = getText("Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount")

						if Amount ~= "0" then
							if Amount ~= spilled.v845 then
								spilled.v845 = Amount

								local Gold = getDropQuantity("Gold")
								local xp = getDropQuantity("XP")
								local bpXp = getDropQuantity("BP_XP")
								local Gems = getDropQuantity("Gems")
								local Serum = getDropQuantity("Serum")
								local Scarf = getDropQuantity("Scarf")
								local Common_Perk = getDropQuantity("Common_Perk")
								local Rare_Perk = getDropQuantity("Rare_Perk")
								local Epic_Perk = getDropQuantity("Epic_Perk")
								local Legendary_Perk = getDropQuantity("Legendary_Perk")
								local Prestige_Scroll = getDropQuantity("Prestige_Scroll")
								local Secret_Perk = getDropQuantity("Secret_Perk")
								local Amount2 = getText("Interface.Rewards.Main.Info.Main.Stats.Damage_Dealt.Amount")
								local Amount3 = getText("Interface.Rewards.Main.Info.Main.Stats.Titans_Killed.Amount")
								local Amount4 = getText("Interface.Rewards.Main.Info.Main.Stats.Critical_Hits.Amount")
								local sentAt = os.date("%d-%b-%Y %I:%M %p")
								local t97 = {
									title = "Mission Completed! | Vxeze Hub",
									thumbnail = {
										url = "https://cdn.discordapp.com/attachments/1267902834121379851/1421078917464461352/IMG_1745.gif?ex=69467860&is=694526e0&hm=18fcc4bfff963669954d819f0e7100d023455484db51e318295df428514ddcca&"
									},
									fields = {
										{
											name = "**User:**",
											value = spilled.LocalPlayer.Name,
											inline = false
										},
										{
											name = "**Stats:**",
											value = string.format([[%s Time Taken
%s Damage Dealt
%s Titan Kills
%s Critical Hits]], Amount, formatWithCommas(Amount2:gsub(",", "")), Amount3, Amount4),
											inline = true
										},
										{
											name = "**Rewards:**",
											value = string.format("%s Gold\n%s XP\n%s Gems", formatWithCommas(Gold), formatWithCommas(xp), formatWithCommas(Gems)),
											inline = true
										},
										{
											name = "**Drops:**",
											value = string.format([[Battle Pass XP: %s
Common Perks: %s
Rare Perks: %s
Epic Perks: %s
Legendary Perks: %s
Prestige Scroll: %s]], formatWithCommas(bpXp), formatWithCommas(Common_Perk), formatWithCommas(Rare_Perk), formatWithCommas(Epic_Perk), formatWithCommas(Legendary_Perk), formatWithCommas(Prestige_Scroll)),
											inline = true
										},
										{
											name = "**Special Rewards:**",
											value = string.format("Serum: %s\nMythical Perk: %s\nScarf: %s", formatWithCommas(Serum), formatWithCommas(Secret_Perk), formatWithCommas(Scarf)),
											inline = false
										}
									},
									footer = {
										text = "Sent at: " .. sentAt
									}
								}
								local content = (tonumber(Serum) or 0) > 0

								if not content then
									content = (tonumber(Secret_Perk) or 0) > 0
								end

								if not content then
									content = (tonumber(Scarf) or 0) > 0
								end

								local t98 = {
									content = content or nil,
									embeds = { t97 }
								}

								pcall(function()
									request({
										Url = "https://discord.com/api/webhooks/1451557055918899232/89Zgwi0P6VwsN23-zTHYuF3HtYzBl0DJ-yjCjcD7Pgsy7seF3w-xsTrktD-mymmj7jwM",
										Method = "POST",
										Headers = {
											["Content-Type"] = "application/json"
										},
										Body = spilled.v10:JSONEncode(t98)
									})
								end)

								if spilled.v846 and spilled.s30 ~= "" then
									pcall(function()
										request({
											Url = spilled.s30,
											Method = "POST",
											Headers = {
												["Content-Type"] = "application/json"
											},
											Body = spilled.v10:JSONEncode(t98)
										})
									end)
								end

								return
							end
						end
					end
					task.spawn(function()
						while true do
							sendMissionCompleteWebhook()
							task.wait(1)
						end
					end)
					spilled.Webhook2 = spilled.t2.Webhook
					spilled.r122 = spilled.Webhook2
					spilled.AddToggle8 = spilled.Webhook2.AddToggle
					spilled.s37 = "SendWebhookToggle"
					spilled.t65 = {
						Title = "Enable Webhook Notifications"
					}
					spilled.SendWebhook = spilled.t1.SendWebhook or false
					spilled.t65.Default = spilled.SendWebhook
					spilled.t65.Callback = function(p276)
						spilled.v846 = p276
						spilled.t1.SendWebhook = p276
						SaveSettings()
					end
					spilled.AddToggle8(spilled.r122, spilled.s37, spilled.t65)
					spilled.Webhook3 = spilled.t2.Webhook
					spilled.r122_6 = spilled.Webhook3
					spilled.AddToggle4 = spilled.Webhook3.AddToggle
					spilled.s31 = "DisplayUsernameToggle"
				else
					spilled.v889 = false
					spilled.t26.Default = spilled.v889
					spilled.t26.Callback = function(p277)
						spilled.v348 = p277
						spilled.t1.AutoSkipCutscene = p277
						SaveSettings()
					end
					spilled.AddToggle3(spilled.v349, spilled.s18, spilled.t26)
					spilled.v890 = false
					spilled.v891 = false
					canClick = function(p278)
						return p278 and p278.Visible and p278.AbsoluteSize.Magnitude > 10
					end
					isActuallyVisible = function(p279)
						if not p279 then
							return false
						end

						local Parent = p279

						while true do
							if not Parent then
								return p279.AbsoluteSize.Magnitude > 10
							end

							if Parent == spilled.PlayerGui then
								return p279.AbsoluteSize.Magnitude > 10
							end

							local ok, result = pcall(function()
								return Parent.Visible
							end)

							if not ok or result then
								Parent = Parent.Parent

								continue
							end

							break
						end

						return false
					end
					clickButton = function(p280)
						if not p280 then
							return false
						end

						local AbsolutePosition = p280.AbsolutePosition
						local AbsoluteSize = p280.AbsoluteSize
						local guiInset = spilled.GuiService:GetGuiInset()
						local v2066 = AbsolutePosition.X + AbsoluteSize.X / 2
						local v2067 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

						spilled.VirtualInputManager:SendMouseMoveEvent(v2066, v2067, game)
						task.wait(0.05)
						spilled.VirtualInputManager:SendMouseButtonEvent(v2066, v2067, 0, true, game, 0)
						task.wait(0.05)
						spilled.VirtualInputManager:SendMouseButtonEvent(v2066, v2067, 0, false, game, 0)

						return true
					end
					task.spawn(function()
						local Chests = spilled.Interface:WaitForChild("Chests")
						local Free = Chests:WaitForChild("Free")
						local Finish = Chests:WaitForChild("Finish")

						while true do
							if spilled.v890 then
								if isActuallyVisible(Finish) then
									if canClick(Free) then
										clickButton(Free)
										task.wait(7 + math.random(0.5, 1))
									end

									if canClick(Finish) then
										clickButton(Finish)
										task.wait(2)
									end

									while isActuallyVisible(Finish) do
										task.wait(1)
									end

									continue
								end
							end

							task.wait(1)
						end
					end)
					task.spawn(function()
						local Chests = spilled.Interface:WaitForChild("Chests")
						local Premium = Chests:WaitForChild("Premium")
						local Finish = Chests:WaitForChild("Finish")

						while true do
							if spilled.v891 and isActuallyVisible(Finish) then
								if canClick(Premium) then
									clickButton(Premium)
									task.wait(7 + math.random(0.5, 1))
								end

								if canClick(Finish) then
									clickButton(Finish)
									task.wait(2)
								end

								while isActuallyVisible(Finish) do
									task.wait(1)
								end
							else
								task.wait(1)
							end
						end
					end)
					spilled.Raids = spilled.t2.Raids
					spilled.r85_6 = spilled.Raids
					spilled.AddToggle9 = spilled.Raids.AddToggle
					spilled.s38 = "AutoPremiumChest"
					spilled.t66 = {
						Title = "Start Premium Chest"
					}
					spilled.AutoPremiumChest = spilled.t1.AutoPremiumChest or false
					spilled.t66.Default = spilled.AutoPremiumChest
					spilled.t66.Callback = function(p281)
						spilled.v891 = p281
						spilled.t1.AutoPremiumChest = p281
						SaveSettings()
					end
					spilled.AddToggle9(spilled.r85_6, spilled.s38, spilled.t66)
					spilled.Raids2 = spilled.t2.Raids
					spilled.r85_8 = spilled.Raids2
					spilled.AddToggle10 = spilled.Raids2.AddToggle
					spilled.s39 = "AutoFreeChest"
					spilled.t67 = {
						Title = "Start Free Chest"
					}
					spilled.AutoFreeChest = spilled.t1.AutoFreeChest or false
					spilled.t67.Default = spilled.AutoFreeChest
					spilled.t67.Callback = function(p282)
						spilled.v890 = p282
						spilled.t1.AutoFreeChest = p282
						SaveSettings()
					end
					spilled.AddToggle10(spilled.r85_8, spilled.s39, spilled.t67)
					spilled.v903 = false
					findButton = function(p283, p284)
						if p283 then
							searchRecursive = function(p285)
								if p285.Name == p284 and p285:IsA("GuiButton") then
									return p285
								end

								local v2074, v2075, v2076 = pairs(p285:GetChildren())
								local v2077

								repeat
									local v2078 = table.pack(v2074(v2075, v2076))

									if not v2078[1] then
										return nil
									end

									v2076 = v2078[1]
									v2077 = searchRecursive(v2078[2])
								until v2077

								return v2077
							end

							return searchRecursive(p283)
						end

						return nil
					end
					findButtonByText = function(p286, p287)
						if p286 then
							searchRecursive = function(p288)
								if p288:IsA("GuiButton") or p288:IsA("TextButton") then
									local Text = p288:FindFirstChild("Text") or p288.Text

									if Text and string.find(string.lower(tostring(Text)), string.lower(p287)) then
										return p288
									end
								end

								local v2080, v2081, v2082 = pairs(p288:GetChildren())
								local v2083

								repeat
									local v2084 = table.pack(v2080(v2081, v2082))

									if not v2084[1] then
										return nil
									end

									v2082 = v2084[1]
									v2083 = searchRecursive(v2084[2])
								until v2083

								return v2083
							end

							return searchRecursive(p286)
						end

						return nil
					end
					task.spawn(function()
						local Interface = spilled.PlayerGui:WaitForChild("Interface", 10)

						if not Interface then
							return
						end

						local v2086
						local v2087, v2088, v2089 = pairs({
							"Customisation.Family.Buttons_2.Roll",
							"Roll",
							"RollButton"
						})
						local exitTo
						local v2091

						repeat
							local v2092 = table.pack(v2087(v2088, v2089))

							if not v2092[1] then
								exitTo = 1

								break
							end

							v2089 = v2092[1]

							local v2093 = string.split(v2092[2], ".")

							v2091 = Interface

							local v2094, v2095, v2096 = pairs(v2093)

							while true do
								local v2097 = table.pack(v2094(v2095, v2096))

								if not v2097[1] then
									break
								end

								local v2098 = v2097[2]

								v2096 = v2097[1]
								v2091 = v2091 and v2091:FindFirstChild(v2098)
							end
						until v2091

						if exitTo == 1 then
							local v2099 = findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

							if v2099 then
								while true do
									if spilled.v903 then
										if not canClick(v2099) or not isActuallyVisible(v2099) then
											task.wait(1)

											continue
										end

										clickButton(v2099)
										task.wait(0.2 + math.random(0.1, 0.3))
									else
										task.wait(1)
									end
								end
							end
						else
							local exitTo2

							repeat
								if v2091:IsA("GuiButton") then
									v2086 = v2091

									break
								end

								exitTo2 = nil

								while true do
									local v2101 = table.pack(v2087(v2088, v2089))

									if not v2101[1] then
										break
									end

									v2089 = v2101[1]

									local v2102 = string.split(v2101[2], ".")

									v2091 = Interface

									local v2103, v2104, v2105 = pairs(v2102)

									while true do
										local v2106 = table.pack(v2103(v2104, v2105))

										if not v2106[1] then
											break
										end

										local v2107 = v2106[2]

										v2105 = v2106[1]
										v2091 = v2091 and v2091:FindFirstChild(v2107)
									end

									if v2091 then
										exitTo2 = 1

										break
									end
								end
							until exitTo2 ~= 1

							v2086 = v2086 or findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

							if v2086 then
								while true do
									if spilled.v903 then
										if not canClick(v2086) or not isActuallyVisible(v2086) then
											task.wait(1)

											continue
										end

										clickButton(v2086)
										task.wait(0.2 + math.random(0.1, 0.3))
									else
										task.wait(1)
									end
								end
							end
						end
					end)

					if game.PlaceId == 13379208636 then
						MainMenu = spilled.t2.MainMenu
						v153 = MainMenu
						AddToggle = MainMenu.AddToggle
						s4 = "AutoRollToggle"
						t11 = {
							Title = "Auto Roll"
						}
						AutoRoll = spilled.t1.AutoRoll or false
						t11.Default = AutoRoll
						t11.Callback = function(p289)
							spilled.v903 = p289
							spilled.t1.AutoRoll = p289
							SaveSettings()
						end
						AddToggle(v153, s4, t11)
					end

					getgenv().selectedMap = "Shiganshina"
					getgenv().selectedDifficulty = "Hard"
					getgenv().selectedObjective = "Skirmish"
					spilled.t52 = {}
					Missions = spilled.t2.Missions
					v159 = Missions
					AddDropdown = Missions.AddDropdown
					s5 = "MapDropdown"
					t12 = {
						Title = "Select Map",
						Values = {
							"Shiganshina",
							"Trost",
							"Outskirts",
							"Giant Forest",
							"Utgard",
							"Loading Docks",
							"Stohess"
						},
						Multi = false
					}
					SelectedMap = spilled.t1.SelectedMap or "Shiganshina"
					t12.Default = SelectedMap
					t12.Callback = function(p290)
						getgenv().selectedMap = p290
						spilled.t1.SelectedMap = p290
						SaveSettings()
					end
					AddDropdown(v159, s5, t12)
					Missions2 = spilled.t2.Missions
					v165 = Missions2
					AddDropdown2 = Missions2.AddDropdown
					s6 = "DifficultyDropdown"
					t13 = {
						Title = "Select Difficulty",
						Values = {
							"Easy",
							"Normal",
							"Hard",
							"Severe",
							"Aberrant"
						},
						Multi = false
					}
					spilled.SelectedDifficulty = spilled.t1.SelectedDifficulty or "Hard"
					t13.Default = spilled.SelectedDifficulty
					t13.Callback = function(p291)
						getgenv().selectedDifficulty = p291
						spilled.t1.SelectedDifficulty = p291
						SaveSettings()
					end
					AddDropdown2(v165, s6, t13)
					Missions3 = spilled.t2.Missions
					v170 = Missions3
					AddDropdown3 = Missions3.AddDropdown
					s7 = "ObjectiveDropdown"
					spilled.t68 = {
						Title = "Select Objective",
						Values = {
							"Skirmish",
							"Breach",
							"Protect",
							"Escort",
							"Defend",
							"Stall",
							"Guard",
							"Random"
						},
						Multi = false
					}
					spilled.SelectedObjective = spilled.t1.SelectedObjective or "Skirmish"
					spilled.t68.Default = spilled.SelectedObjective
					spilled.t68.Callback = function(p292)
						getgenv().selectedObjective = p292
						spilled.t1.SelectedObjective = p292
						SaveSettings()
					end
					AddDropdown3(v170, s7, spilled.t68)
					spilled.t53 = {}
					spilled.s32 = "No Perks"
					spilled.t53[1] = spilled.s32
					spilled.t53[2] = "No Skills"
					spilled.t53[3] = "No Talents"
					spilled.t53[4] = "Nightmare"
					spilled.t53[5] = "Oddball"
					spilled.t53[6] = "Injury Prone"
					spilled.t53[7] = "Chronic Injuries"
					spilled.t53[8] = "Fog"
					spilled.t53[9] = "Glass Cannon"
					spilled.t53[10] = "Time Trial"
					spilled.t53[11] = "Boring"
					spilled.t53[12] = "Simple"
					spilled.Missions = spilled.t2.Missions
					spilled.r91_4 = spilled.Missions
					spilled.AddDropdown = spilled.Missions.AddDropdown
					spilled.s33 = "ModifierDropdown"
					spilled.t54 = {
						Title = "Modifiers",
						Description = "Select mission modifiers",
						Values = spilled.t53,
						Multi = true
					}
					spilled.SelectedModifiers = spilled.t1.SelectedModifiers or {}
					spilled.t54.Default = spilled.SelectedModifiers
					spilled.t54.Callback = function(p293)
						local v2108, v2109, v2110 = ipairs(spilled.t53)

						while true do
							local v2111 = table.pack(v2108(v2109, v2110))

							if not v2111[1] then
								break
							end

							local v2112 = v2111[2]

							v2110 = v2111[1]

							if v2112 ~= "None" then
								spilled.t52[v2112] = false
							end
						end

						if table.find(p293, "None") then
							spilled.t52 = {}
							spilled.t1.SelectedModifiers = {}
							SaveSettings()

							if spilled.v19 then
								spilled.lib:Notify({
									Title = "Modifiers Updated",
									Content = "Selected: None",
									Duration = 3
								})
							end

							return
						end

						local v2113, v2114, v2115 = ipairs(p293)

						while true do
							local v2116 = table.pack(v2113(v2114, v2115))

							if not v2116[1] then
								break
							end

							local v2117 = v2116[2]

							v2115 = v2116[1]
							spilled.t52[v2117] = true
						end

						spilled.t1.SelectedModifiers = p293
						SaveSettings()

						if spilled.v19 then
							spilled.lib:Notify({
								Title = "Modifiers Updated",
								Content = "Selected: " .. table.concat(p293, ", "),
								Duration = 3
							})
						end
					end
					spilled.AddDropdown(spilled.r91_4, spilled.s33, spilled.t54)
					spilled.t2.Missions:AddButton({
						Title = "Start Mission (Lobby)",
						Callback = function()
							if not spilled.ReplicatedStorage:FindFirstChild("Missions") then
								return
							end

							spilled.GET:InvokeServer("Missions", "Open")
							task.wait(1.5)

							local t99 = {}
							local v2119, v2120, v2121 = ipairs(spilled.t53)
							local v2122 = v2119
							local v2123 = v2120
							local v2124 = v2121

							while true do
								local v2125 = table.pack(v2122(v2123, v2124))

								if not v2125[1] then
									break
								end

								local v2126 = v2125[2]

								v2124 = v2125[1]

								if spilled.t52[v2126] then
									table.insert(t99, v2126)
								end
							end

							spilled.v11:FireServer("S_Missions", "Create", {
								Name = getgenv().selectedMap,
								Difficulty = getgenv().selectedDifficulty,
								Type = "Missions",
								Objective = getgenv().selectedObjective
							})

							local v2127 = false
							local n34 = 0
							local v2129

							while n34 < 10 do
								local v2130, v2131, v2132 = pairs(spilled.ReplicatedStorage.Missions:GetChildren())

								while true do
									local v2133 = table.pack(v2130(v2131, v2132))

									if not v2133[1] then
										break
									end

									local v2134 = v2133[2]

									v2132 = v2133[1]

									local Leader = v2134:FindFirstChild("Leader")

									if Leader and Leader.Value == spilled.LocalPlayer.Name then
										v2129 = v2134
										v2127 = true

										break
									end
								end

								if v2127 then
									break
								end

								task.wait(1)
								n34 += 1
							end

							if v2127 and v2129 then
								local v2136, v2137, v2138 = ipairs(t99)
								local v2139 = table.pack(v2136(v2137, v2138))

								if not v2139[1] then
									task.wait(1)
									spilled.v11:FireServer("S_Missions", "Start")

									return
								end

								local v2140 = v2139[1]

								spilled.GET:InvokeServer("S_Missions", "Modify", v2139[2])

								local task_ = task

								while true do
									task_.wait(0.1)

									local v2142 = table.pack(v2136(v2137, v2140))

									if not v2142[1] then
										break
									end

									v2140 = v2142[1]
									spilled.GET:InvokeServer("S_Missions", "Modify", v2142[2])
									task_ = task
								end

								task.wait(1)
								spilled.v11:FireServer("S_Missions", "Start")
							end
						end
					})
					spilled.v819 = false
					spilled.v820 = false
					countAliveTitans = function()
						local Titans2 = workspace:FindFirstChild("Titans")

						if not Titans2 then
							return 0
						end

						local n35 = 0
						local v2145, v2146, v2147 = ipairs(Titans2:GetChildren())

						while true do
							local v2148 = table.pack(v2145(v2146, v2147))

							if not v2148[1] then
								break
							end

							v2147 = v2148[1]

							local Humanoid = (v2148[2]):FindFirstChild("Humanoid")

							if Humanoid and Humanoid.Health > 0 then
								n35 += 1
							end
						end

						return n35
					end
					enableAutoFeatures = function()
						if not spilled.v18 then
							spilled.v18 = true
							spilled.s1 = "Gliding"
							task.spawn(killFromAbove)
						end

						spilled.v20 = true

						if spilled.Gradient then
							spilled.v820 = true
							task.spawn(improvedAutoReload)
						end
					end
					disableAutoFeatures = function()
						spilled.v18 = false
						spilled.v20 = false
						spilled.v820 = false
					end
					autoCompleteMissionLoop = function()
						while spilled.v819 do
							if countAliveTitans() == 0 then
								if spilled.v19 then
									spilled.lib:Notify({
										Title = "Mission Automation",
										Content = "All titans eliminated!",
										Duration = 3
									})
								end

								disableAutoFeatures()

								break
							end

							enableAutoFeatures()
							task.wait(math.random(120, 180) / 100)
						end
					end
					spilled.Missions2 = spilled.t2.Missions
					spilled.r93_3 = spilled.Missions2
					spilled.AddToggle5 = spilled.Missions2.AddToggle
					spilled.s34 = "AutoCompleteMission"
					spilled.t56 = {
						Title = "Start Complete Mission"
					}
					spilled.AutoCompleteMission = spilled.t1.AutoCompleteMission or false
					spilled.t56.Default = spilled.AutoCompleteMission
					spilled.t56.Callback = function(p294)
						spilled.v819 = p294
						spilled.t1.AutoCompleteMission = p294
						SaveSettings()

						if p294 then
							spilled.lib:Notify({
								Title = "Warning",
								Content = "Mission automation may attract attention. Use wisely.",
								Duration = 5
							})
							task.spawn(autoCompleteMissionLoop)
						else
							disableAutoFeatures()
						end
					end
					spilled.AddToggle5(spilled.r93_3, spilled.s34, spilled.t56)
					improvedAutoReload = function()
						while spilled.v820 do
							task.wait(0.5)

							if spilled.Gradient then
								if spilled.Gradient.Offset.X <= -0.15 then
									pcall(function()
										spilled.GET:InvokeServer("Blades", "Reload")
									end)
									task.wait(1)
								end
							end
						end
					end
					handleAutoReloadToggle = function(p295)
						if not spilled.Gradient then
							return
						end

						spilled.v820 = p295
						spilled.t1.AutoReload = p295
						SaveSettings()

						if p295 then
							task.spawn(improvedAutoReload)
						end
					end
					spilled.Automation = spilled.t2.Automation
					spilled.r93_5 = spilled.Automation
					spilled.AddToggle6 = spilled.Automation.AddToggle
					spilled.s35 = "AutoReload"
					spilled.t57 = {
						Title = "Reload Blades"
					}
					spilled.AutoReload = spilled.t1.AutoReload or false
					spilled.t57.Default = spilled.AutoReload
					spilled.t57.Callback = handleAutoReloadToggle
					spilled.AddToggle6(spilled.r93_5, spilled.s35, spilled.t57)
					spilled.ok4, spilled.result4 = pcall(function()
						return spilled.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Storage", 5):WaitForChild("Skill", 5)
					end)

					if spilled.ok4 and spilled.result4 then
						spilled.r95_3 = require(spilled.result4)
					else
						spilled.r95_3 = {}
					end

					spilled.v825 = false
					spilled.t58 = {
						["14"] = {
							lastUsed = 0,
							initialDelay = 0
						},
						["23"] = {
							lastUsed = 0,
							initialDelay = 0.4
						}
					}
					spilled.v826, spilled.v827, spilled.v828 = pairs(spilled.t58)
					spilled.r98 = spilled.v826
					spilled.r99 = spilled.v827
					spilled.r100 = spilled.v828

					while true do
						local v2150 = table.pack(spilled.r98(spilled.r99, spilled.r100))

						if not v2150[1] then
							break
						end

						spilled.v830 = v2150[1]
						spilled.v831 = v2150[2]
						spilled.r100 = v2150[1]
						task.spawn(function()
							task.wait(spilled.v831.initialDelay)

							while true do
								task.wait(0.1)

								if spilled.v825 then
									local now = tick()
									local v2152 = typeof(spilled.r95_3) == "table"

									if v2152 then
										v2152 = spilled.r95_3[spilled.v830]

										if v2152 and v2152.Cooldown then
											if not (v2152.Cooldown <= now - spilled.v831.lastUsed) then
												continue
											end

											if pcall(function()
												spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
											end) then
												spilled.v831.lastUsed = tick()
											end
										end

										continue
									end

									if v2152 and v2152.Cooldown then
										if not (v2152.Cooldown <= now - spilled.v831.lastUsed) then
											continue
										end

										if pcall(function()
											spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
										end) then
											spilled.v831.lastUsed = tick()
										end
									end
								end
							end
						end)
					end

					spilled.Combat = spilled.t2.Combat
					spilled.r98_1 = spilled.Combat
					spilled.AddToggle7 = spilled.Combat.AddToggle
					spilled.s36 = "TitanRipper"
					spilled.t59 = {
						Title = "Titan Ripper"
					}
					spilled.TitanRipper = spilled.t1.TitanRipper or false
					spilled.t59.Default = spilled.TitanRipper
					spilled.t59.Callback = function(p296)
						spilled.v825 = p296
						spilled.t1.TitanRipper = p296
						SaveSettings()

						if p296 then
							local v2153, v2154, v2155 = pairs(spilled.t58)

							while true do
								local v2156 = table.pack(v2153(v2154, v2155))

								if not v2156[1] then
									break
								end

								local v2157 = v2156[2]

								v2155 = v2156[1]
								v2157.lastUsed = 0
								v2157.initialDelayDone = false
							end

							resizeNapes()
							spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
								if descendant:IsA("BasePart") and descendant.Name == "Nape" then
									task.wait(0.1)
									descendant.Size = spilled.vector3
									descendant.CFrame = descendant.CFrame
								end
							end)
						elseif spilled.connection then
							spilled.connection:Disconnect()
							spilled.connection = nil
						end
					end
					spilled.AddToggle7(spilled.r98_1, spilled.s36, spilled.t59)
					spilled.tostring = tostring
					spilled.v838 = identifyexecutor() or ""
					spilled.v839 = spilled.tostring(spilled.v838)
					spilled.v840 = ({
						Zenith = true,
						Volt = true,
						Wave = true,
						Potassium = true,
						Seliware = true,
						SirHurt = true,
						Hydrogen = "macOS",
						MacSploit = "macOS"
					})[spilled.v839]

					if spilled.v840 == "macOS" then
						spilled.lib:Notify({
							Title = "Premium Vxeze Hub",
							Content = "Paid Executor (macOS)",
							SubContent = "Executor: " .. spilled.v839,
							Duration = 5
						})
						spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

						if spilled.CustomScreenGui2 then
							spilled.CustomScreenGui2:Destroy()
						end

						spilled.ScreenGui2 = Instance.new("ScreenGui")
						spilled.ScreenGui2.Name = "CustomScreenGui"
						spilled.ScreenGui2.Parent = spilled.PlayerGui
					elseif spilled.v840 then
						spilled.lib:Notify({
							Title = "Premium Vxeze Hub",
							Content = "Paid Executor (Windows)",
							SubContent = "Executor: " .. spilled.v839,
							Duration = 5
						})
						spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

						if spilled.CustomScreenGui2 then
							spilled.CustomScreenGui2:Destroy()
						end

						spilled.ScreenGui2 = Instance.new("ScreenGui")
						spilled.ScreenGui2.Name = "CustomScreenGui"
						spilled.ScreenGui2.Parent = spilled.PlayerGui
					else
						spilled.lib:Notify({
							Title = "Premium Vxeze Hub",
							Content = "Free Executor (Windows/Mobile)",
							SubContent = "Executor: " .. spilled.v839,
							Duration = 5
						})
						spilled.CustomScreenGui3 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

						if spilled.CustomScreenGui3 then
							spilled.CustomScreenGui3:Destroy()
						end

						spilled.ScreenGui2 = Instance.new("ScreenGui")
						spilled.ScreenGui2.Name = "CustomScreenGui"
						spilled.ScreenGui2.Parent = spilled.PlayerGui
					end

					spilled.Frame2 = Instance.new("Frame")
					spilled.Frame2.Name = "BorderFrame"
					spilled.Frame2.Parent = spilled.ScreenGui2
					spilled.Frame2.Size = UDim2.new(0, 52, 0, 52)
					spilled.Frame2.Position = UDim2.new(0, 50, 0, 50)
					spilled.Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
					spilled.Frame2.BackgroundTransparency = 0
					spilled.Frame2.BorderSizePixel = 2
					spilled.Frame2.BorderColor3 = Color3.fromRGB(0, 255, 255)
					spilled.UICorner3 = Instance.new("UICorner")
					spilled.UICorner3.CornerRadius = UDim.new(1, 0)
					spilled.UICorner3.Parent = spilled.Frame2
					spilled.ImageButton2 = Instance.new("ImageButton")
					spilled.ImageButton2.Name = "CustomButton"
					spilled.ImageButton2.Parent = spilled.Frame2
					spilled.ImageButton2.Size = UDim2.new(1, -4, 1, -4)
					spilled.ImageButton2.Position = UDim2.new(0.5, 0, 0.5, 0)
					spilled.ImageButton2.AnchorPoint = Vector2.new(0.5, 0.5)
					spilled.ImageButton2.BackgroundTransparency = 1
					spilled.ImageButton2.Image = "rbxassetid://91742863926517"
					spilled.UICorner4 = Instance.new("UICorner")
					spilled.UICorner4.CornerRadius = UDim.new(1, 0)
					spilled.UICorner4.Parent = spilled.ImageButton2
					spilled.UIStroke2 = Instance.new("UIStroke")
					spilled.UIStroke2.Thickness = 2
					spilled.UIStroke2.Color = Color3.fromRGB(0, 255, 255)
					spilled.UIStroke2.Parent = spilled.Frame2
					spilled.UIStroke2.Enabled = false
					spilled.v841 = false
					game:GetService("ContentProvider"):PreloadAsync({ spilled.ImageButton2.Image }, function()
						spilled.v841 = true
					end)
					spilled.v842 = false
					spilled.Position3 = nil
					spilled.Position4 = nil
					spilled.Size2 = spilled.ImageButton2.Size
					spilled.v843 = false
					spilled.ImageButton2.InputBegan:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							spilled.v842 = true
							spilled.Position3 = input.Position
							spilled.Position4 = spilled.Frame2.Position
							spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
								Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 0.9, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 0.9)
							}):Play()
							input.Changed:Connect(function()
								if input.UserInputState == Enum.UserInputState.End then
									spilled.v842 = false

									local t100 = {
										Size = spilled.Size2
									}

									spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t100):Play()
								end
							end)
						end
					end)
					spilled.ImageButton2.InputChanged:Connect(function(input)
						if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and spilled.v842 then
							local v2159 = input.Position - spilled.Position3
							local uDim2 = UDim2.new(spilled.Position4.X.Scale, spilled.Position4.X.Offset + v2159.X, spilled.Position4.Y.Scale, spilled.Position4.Y.Offset + v2159.Y)

							spilled.TweenService:Create(spilled.Frame2, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
								Position = uDim2
							}):Play()
						end
					end)
					spilled.ImageButton2.MouseButton1Click:Connect(function()
						spilled.v843 = not spilled.v843
						spilled.UIStroke2.Enabled = spilled.v843

						if not spilled.v841 then
							return
						end

						if spilled.VirtualInputManager then
							task.defer(function()
								spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
								spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
							end)
						end
					end)
					spilled.ImageButton2.MouseEnter:Connect(function()
						spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 1.1, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 1.1)
						}):Play()
					end)
					spilled.ImageButton2.MouseLeave:Connect(function()
						local t101 = {
							Size = spilled.Size2
						}

						spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t101):Play()
					end)
					spilled.v845 = nil
					spilled.v846 = false
					spilled.s30 = ""
					spilled.v531 = false
					formatWithCommas = function(p297)
						local v2162 = tonumber(p297)

						if not v2162 then
							return "0"
						end

						local v2163 = tostring(v2162)
						local v2164

						repeat
							v2163, v2164 = v2163:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
						until v2164 == 0

						return v2163
					end
					spilled.t62 = {
						Serum = {
							"Attack Serum",
							"Armored Serum",
							"Female Serum"
						}
					}
					getDropQuantity = function(p298)
						local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
						local Interface = PlayerGui and PlayerGui:FindFirstChild("Interface")
						local Rewards = Interface and Interface:FindFirstChild("Rewards")
						local Main = Rewards and Rewards:FindFirstChild("Main")
						local Info = Main and Main:FindFirstChild("Info")
						local Main2 = Info and Info:FindFirstChild("Main")
						local Items = Main2 and Main2:FindFirstChild("Items")
						local n36 = 0

						if Items then
							local v2173, v2174, v2175 = ipairs(spilled.t62[p298] or { p298 })
							local v2176 = table.pack(v2173(v2174, v2175))

							if not v2176[1] then
								return tostring(n36)
							end

							local v2177 = v2176[2]
							local v2178 = v2176[1]

							while true do
								local v2179, v2180, v2181 = ipairs(Items:GetChildren())

								while true do
									local v2182 = table.pack(v2179(v2180, v2181))

									if not v2182[1] then
										break
									end

									local v2183 = v2182[2]

									v2181 = v2182[1]

									if v2183.Name == v2177 then
										local v2184, v2185, v2186 = pairs(v2183:GetDescendants())

										while true do
											local v2187 = table.pack(v2184(v2185, v2186))

											if not v2187[1] then
												break
											end

											local v2188 = v2187[2]

											v2186 = v2187[1]

											if v2188:IsA("TextLabel") then
												local match = v2188.Text:match("[%d,.]+")

												if match then
													local v2190 = match:gsub(",", "")
													local v2191 = tonumber(v2190)

													if v2191 then
														n36 += v2191
													end
												end
											end
										end
									end
								end

								local v2192 = table.pack(v2173(v2174, v2178))

								if not v2192[1] then
									break
								end

								v2177 = v2192[2]
								v2178 = v2192[1]
							end
						end

						return tostring(n36)
					end
					sendMissionCompleteWebhook = function()
						local v2193 = getRetryButton()

						if not isActuallyVisible(v2193) then
							return
						end

						local Amount = getText("Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount")

						if Amount ~= "0" then
							if Amount ~= spilled.v845 then
								spilled.v845 = Amount

								local Gold = getDropQuantity("Gold")
								local xp = getDropQuantity("XP")
								local bpXp = getDropQuantity("BP_XP")
								local Gems = getDropQuantity("Gems")
								local Serum = getDropQuantity("Serum")
								local Scarf = getDropQuantity("Scarf")
								local Common_Perk = getDropQuantity("Common_Perk")
								local Rare_Perk = getDropQuantity("Rare_Perk")
								local Epic_Perk = getDropQuantity("Epic_Perk")
								local Legendary_Perk = getDropQuantity("Legendary_Perk")
								local Prestige_Scroll = getDropQuantity("Prestige_Scroll")
								local Secret_Perk = getDropQuantity("Secret_Perk")
								local Amount2 = getText("Interface.Rewards.Main.Info.Main.Stats.Damage_Dealt.Amount")
								local Amount3 = getText("Interface.Rewards.Main.Info.Main.Stats.Titans_Killed.Amount")
								local Amount4 = getText("Interface.Rewards.Main.Info.Main.Stats.Critical_Hits.Amount")
								local sentAt = os.date("%d-%b-%Y %I:%M %p")
								local t102 = {
									title = "Mission Completed! | Vxeze Hub",
									thumbnail = {
										url = "https://cdn.discordapp.com/attachments/1267902834121379851/1421078917464461352/IMG_1745.gif?ex=69467860&is=694526e0&hm=18fcc4bfff963669954d819f0e7100d023455484db51e318295df428514ddcca&"
									},
									fields = {
										{
											name = "**User:**",
											value = spilled.LocalPlayer.Name,
											inline = false
										},
										{
											name = "**Stats:**",
											value = string.format([[%s Time Taken
%s Damage Dealt
%s Titan Kills
%s Critical Hits]], Amount, formatWithCommas(Amount2:gsub(",", "")), Amount3, Amount4),
											inline = true
										},
										{
											name = "**Rewards:**",
											value = string.format("%s Gold\n%s XP\n%s Gems", formatWithCommas(Gold), formatWithCommas(xp), formatWithCommas(Gems)),
											inline = true
										},
										{
											name = "**Drops:**",
											value = string.format([[Battle Pass XP: %s
Common Perks: %s
Rare Perks: %s
Epic Perks: %s
Legendary Perks: %s
Prestige Scroll: %s]], formatWithCommas(bpXp), formatWithCommas(Common_Perk), formatWithCommas(Rare_Perk), formatWithCommas(Epic_Perk), formatWithCommas(Legendary_Perk), formatWithCommas(Prestige_Scroll)),
											inline = true
										},
										{
											name = "**Special Rewards:**",
											value = string.format("Serum: %s\nMythical Perk: %s\nScarf: %s", formatWithCommas(Serum), formatWithCommas(Secret_Perk), formatWithCommas(Scarf)),
											inline = false
										}
									},
									footer = {
										text = "Sent at: " .. sentAt
									}
								}
								local content = (tonumber(Serum) or 0) > 0

								if not content then
									content = (tonumber(Secret_Perk) or 0) > 0
								end

								if not content then
									content = (tonumber(Scarf) or 0) > 0
								end

								local t103 = {
									content = content or nil,
									embeds = { t102 }
								}

								pcall(function()
									request({
										Url = "https://discord.com/api/webhooks/1451557055918899232/89Zgwi0P6VwsN23-zTHYuF3HtYzBl0DJ-yjCjcD7Pgsy7seF3w-xsTrktD-mymmj7jwM",
										Method = "POST",
										Headers = {
											["Content-Type"] = "application/json"
										},
										Body = spilled.v10:JSONEncode(t103)
									})
								end)

								if spilled.v846 and spilled.s30 ~= "" then
									pcall(function()
										request({
											Url = spilled.s30,
											Method = "POST",
											Headers = {
												["Content-Type"] = "application/json"
											},
											Body = spilled.v10:JSONEncode(t103)
										})
									end)
								end

								return
							end
						end
					end
					task.spawn(function()
						while true do
							sendMissionCompleteWebhook()
							task.wait(1)
						end
					end)
					spilled.Webhook2 = spilled.t2.Webhook
					spilled.r122 = spilled.Webhook2
					spilled.AddToggle8 = spilled.Webhook2.AddToggle
					spilled.s37 = "SendWebhookToggle"
					spilled.t65 = {
						Title = "Enable Webhook Notifications"
					}
					spilled.SendWebhook = spilled.t1.SendWebhook or false
					spilled.t65.Default = spilled.SendWebhook
					spilled.t65.Callback = function(p299)
						spilled.v846 = p299
						spilled.t1.SendWebhook = p299
						SaveSettings()
					end
					spilled.AddToggle8(spilled.r122, spilled.s37, spilled.t65)
					spilled.Webhook3 = spilled.t2.Webhook
					spilled.r122_6 = spilled.Webhook3
					spilled.AddToggle4 = spilled.Webhook3.AddToggle
					spilled.s31 = "DisplayUsernameToggle"
				end
			end
		end
	end
else
	makefolder("Vxeze_Hub_Premium/AOT_Revolution")
	spilled.t1 = {}
	LoadSettings = function()
		if isfile(spilled.v12) then
			local ok, result = pcall(function()
				return spilled.v10:JSONDecode(readfile(spilled.v12))
			end)

			if ok and result and type(result) == "table" then
				spilled.t1 = result

				return true
			end
		end

		return false
	end
	SaveSettings = function()
		local ok, result = pcall(function()
			return spilled.v10:JSONEncode(spilled.t1)
		end)

		if not ok or not result then
			return false
		end

		writefile(spilled.v12, result)

		return true
	end
	ResetSettings = function()
		if isfile(spilled.v12) then
			delfile(spilled.v12)
		end

		spilled.t1 = {}
	end
	LoadSettings()
	spilled.lib = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

	local v2218 = spilled.lib:CreateWindow({
		Title = "Vxeze Hub [ Premium ]",
		SubTitle = "Attack on Titan Revolution",
		TabWidth = 160,
		Size = UDim2.fromOffset(500, 350),
		Acrylic = false,
		Theme = "Dark",
		MinimizeKey = Enum.KeyCode.LeftControl
	})

	spilled.t2 = {
		Status = v2218:AddTab({
			Title = "Status",
			Icon = "align-end-vertical"
		}),
		Combat = v2218:AddTab({
			Title = "Main",
			Icon = "code"
		}),
		Automation = v2218:AddTab({
			Title = "Stack",
			Icon = "component"
		}),
		Visual = v2218:AddTab({
			Title = "Visual",
			Icon = "user"
		}),
		Utilities = v2218:AddTab({
			Title = "Utilities",
			Icon = "shield"
		}),
		Missions = v2218:AddTab({
			Title = "Missions",
			Icon = "leaf"
		}),
		Raids = v2218:AddTab({
			Title = "Raids",
			Icon = "cherry"
		}),
		Webhook = v2218:AddTab({
			Title = "Webhook",
			Icon = "cog"
		})
	}

	if game.PlaceId == 13379208636 then
		spilled.t2.MainMenu = v2218:AddTab({
			Title = "Main Menu",
			Icon = ""
		})
	end

	local LocalPlayer = game.Players.LocalPlayer

	spilled.t2.Status:AddSection("Information")

	local v2220 = spilled.t2.Status:AddParagraph({
		Title = "⏰ Game Time",
		Content = "Loading..."
	})
	local v2221 = spilled.t2.Status:AddParagraph({
		Title = "💻 System Info",
		Content = "Loading..."
	})

	UpdateTime = function()
		local v2222 = math.floor(workspace.DistributedGameTime + 0.5)

		v2220:SetDesc(string.format("%02d:%02d:%02d", math.floor(v2222 / 3600) % 24, math.floor(v2222 / 60) % 60, v2222 % 60))
	end
	task.spawn(function()
		while task.wait() do
			pcall(UpdateTime)
		end
	end)
	UpdateInfo = function()
		local realPhysicsFPS = workspace:GetRealPhysicsFPS()

		v2221:SetDesc(string.format("[FPS] %d\n[Ping] %s\n[Game] %s\n[Player] %s\n[Executor] %s", realPhysicsFPS, game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValueString(), game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name, LocalPlayer.Name, identifyexecutor and identifyexecutor() or "Unknown"))
	end
	task.spawn(function()
		while task.wait() do
			pcall(UpdateInfo)
		end
	end)
	spilled.t2.Status:AddSection("Discord Servers")
	spilled.t2.Status:AddButton({
		Title = "Copy Discord Link",
		Description = "Vxeze Hub | Studio",
		Callback = function()
			setclipboard("discord.gg/mBz72XX6MS")
			spilled.lib:Notify({
				Title = "Copied!",
				Content = "discord.gg/mBz72XX6MS",
				Duration = 2
			})
		end
	})
	v2218:SelectTab(spilled.t2.Combat)

	local n37 = 300

	spilled.v18 = false
	spilled.s1 = "Teleportation"
	spilled.v19 = true

	local n38 = 0

	spilled.v20 = false

	local n39 = 5
	local n40 = 100
	local t104 = {}

	showKillNotification = function(p300)
		if not spilled.v19 then
			return
		end

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "TitanNotif_" .. tick()
		ScreenGui.ResetOnSpawn = false
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.Parent = spilled.CoreGui

		local Frame = Instance.new("Frame")

		Frame.Size = UDim2.new(0, 190, 0, 75)
		Frame.Position = UDim2.new(1, 20, 0, 10 + #t104 * 80)
		Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
		Frame.BorderSizePixel = 2
		Frame.BorderColor3 = Color3.fromRGB(184, 164, 101)
		Frame.Parent = ScreenGui

		local TextLabel = Instance.new("TextLabel", Frame)

		TextLabel.Size = UDim2.new(0.65, 0, 1, 0)
		TextLabel.Position = UDim2.new(0, 5, 0, 0)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Text = "Successfully\nHit:"
		TextLabel.TextColor3 = Color3.fromRGB(184, 164, 101)
		TextLabel.Font = Enum.Font.Fantasy
		TextLabel.TextScaled = true
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel.TextYAlignment = Enum.TextYAlignment.Center

		local TextLabel2 = Instance.new("TextLabel", Frame)

		TextLabel2.Size = UDim2.new(0, 60, 0.5, 0)
		TextLabel2.Position = UDim2.new(1, -65, 0, 0)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Text = tostring(p300)
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.Font = Enum.Font.Fantasy
		TextLabel2.TextScaled = true
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Right
		TextLabel2.TextYAlignment = Enum.TextYAlignment.Bottom

		local TextLabel3 = Instance.new("TextLabel", Frame)

		TextLabel3.Size = UDim2.new(0.6, 0, 0.5, 0)
		TextLabel3.Position = UDim2.new(1, -115, 0.5, 0)
		TextLabel3.BackgroundTransparency = 1
		TextLabel3.Text = "Titans"
		TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel3.Font = Enum.Font.Fantasy
		TextLabel3.TextScaled = true
		TextLabel3.TextXAlignment = Enum.TextXAlignment.Right
		TextLabel3.TextYAlignment = Enum.TextYAlignment.Top
		table.insert(t104, ScreenGui)
		spilled.TweenService:Create(Frame, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
			Position = UDim2.new(1, -210, 0, 10 + (#t104 - 1) * 80)
		}):Play()
		task.delay(5, function()
			spilled.TweenService:Create(Frame, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
				Position = UDim2.new(1, 20, Frame.Position.Y.Scale, Frame.Position.Y.Offset),
				BackgroundTransparency = 1
			}):Play()
			task.wait(0.4)
			ScreenGui:Destroy()

			local v2234, v2235, v2236 = ipairs(t104)

			while true do
				local v2237 = table.pack(v2234(v2235, v2236))

				if not v2237[1] then
					break
				end

				local v2238 = v2237[1]

				v2236 = v2237[1]

				if v2237[2] == ScreenGui then
					table.remove(t104, v2238)

					break
				end
			end

			local v2239, v2240, v2241 = ipairs(t104)
			local Frame2

			while true do
				local v2243 = table.pack(v2239(v2240, v2241))

				if not v2243[1] then
					break
				end

				local v2244 = v2243[1]

				v2241 = v2243[1]

				local Frame3 = (v2243[2]):FindFirstChildWhichIsA("Frame")

				if Frame3 then
					local r16 = spilled.TweenService
					local Create = spilled.TweenService.Create
					local v2248 = Frame3
					local tweenInfo = TweenInfo.new(0.3)

					while true do
						Create(r16, v2248, tweenInfo, {
							Position = UDim2.new(1, -210, 0, 10 + (v2244 - 1) * 80)
						}):Play()

						local exitTo

						while true do
							local v2251 = table.pack(v2239(v2240, v2241))

							if not v2251[1] then
								break
							end

							v2244 = v2251[1]
							v2241 = v2251[1]
							Frame2 = (v2251[2]):FindFirstChildWhichIsA("Frame")

							if Frame2 then
								exitTo = 1

								break
							end
						end

						if exitTo ~= 1 then
							break
						end

						r16 = spilled.TweenService
						Create = spilled.TweenService.Create
						v2248 = Frame2
						tweenInfo = TweenInfo.new(0.3)
					end

					return
				end
			end
		end)
	end
	getClosestValidNape = function()
		local Titans = workspace:FindFirstChild("Titans")

		if not Titans then
			return nil
		end

		local t105 = {
			"Attack_Titan",
			"Female_Titan",
			"Armored_Titan"
		}
		local v2254, v2255, v2256 = ipairs(t105)
		local exitTo
		local Nape

		while true do
			local v2259 = table.pack(v2254(v2255, v2256))

			if not v2259[1] then
				exitTo = 1

				break
			end

			v2256 = v2259[1]

			local v2260 = Titans:FindFirstChild(v2259[2])

			if not v2260 or not v2260:FindFirstChild("Humanoid") or not (v2260.Humanoid.Health > 0) then
				continue
			end

			local Hit = v2260:FindFirstChild("Hitboxes") and v2260.Hitboxes:FindFirstChild("Hit")

			Nape = Hit and Hit:FindFirstChild("Nape")

			if Nape and Nape:IsA("BasePart") then
				break
			end
		end

		local v2262

		if exitTo == 1 then
			v2262 = nil

			local huge = math.huge
			local v2264, v2265, v2266 = ipairs(Titans:GetChildren())

			while true do
				local v2267 = table.pack(v2264(v2265, v2266))

				if not v2267[1] then
					break
				end

				local v2268 = v2267[2]

				v2266 = v2267[1]

				if not table.find(t105, v2268.Name) then
					local Hitboxes = v2268:FindFirstChild("Hitboxes")

					if Hitboxes then
						local Hit = Hitboxes:FindFirstChild("Hit")

						if Hit then
							local Nape2 = Hit:FindFirstChild("Nape")
							local Humanoid = v2268:FindFirstChildWhichIsA("Humanoid")

							if Nape2 and Nape2:IsA("BasePart") and Nape2:IsDescendantOf(workspace) and Humanoid and Humanoid.Health > 0 then
								local Magnitude = (spilled.HumanoidRootPart.Position - Nape2.Position).Magnitude

								if Magnitude < huge then
									v2262 = Nape2
									huge = Magnitude
								end
							end
						end
					end
				end
			end
		else
			local exitTo3

			while not Nape:IsDescendantOf(workspace) do
				local exitTo2

				while true do
					local v2276 = table.pack(v2254(v2255, v2256))

					if not v2276[1] then
						exitTo2 = 1

						break
					end

					v2256 = v2276[1]

					local v2277 = Titans:FindFirstChild(v2276[2])

					if not v2277 or not v2277:FindFirstChild("Humanoid") or not (v2277.Humanoid.Health > 0) then
						continue
					end

					local Hit = v2277:FindFirstChild("Hitboxes") and v2277.Hitboxes:FindFirstChild("Hit")

					Nape = Hit and Hit:FindFirstChild("Nape")

					if Nape and Nape:IsA("BasePart") then
						break
					end
				end

				if exitTo2 == 1 then
					exitTo3 = 1

					break
				end
			end

			if exitTo3 ~= 1 then
				return Nape
			end

			v2262 = nil

			local huge = math.huge
			local v2280, v2281, v2282 = ipairs(Titans:GetChildren())

			while true do
				local v2283 = table.pack(v2280(v2281, v2282))

				if not v2283[1] then
					break
				end

				local v2284 = v2283[2]

				v2282 = v2283[1]

				if not table.find(t105, v2284.Name) then
					local Hitboxes = v2284:FindFirstChild("Hitboxes")

					if Hitboxes then
						local Hit = Hitboxes:FindFirstChild("Hit")

						if Hit then
							local Nape2 = Hit:FindFirstChild("Nape")
							local Humanoid = v2284:FindFirstChildWhichIsA("Humanoid")

							if Nape2 and Nape2:IsA("BasePart") and Nape2:IsDescendantOf(workspace) and Humanoid and Humanoid.Health > 0 then
								local Magnitude = (spilled.HumanoidRootPart.Position - Nape2.Position).Magnitude

								if Magnitude < huge then
									v2262 = Nape2
									huge = Magnitude
								end
							end
						end
					end
				end
			end
		end

		return v2262
	end
	getLegitDamage = function(p301)
		local Character = spilled.LocalPlayer.Character

		if not Character or not Character:FindFirstChild("HumanoidRootPart") then
			return 0, 0.25
		end

		local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

		return math.clamp(math.floor(HumanoidRootPart.AssemblyLinearVelocity.Magnitude * 2 + (HumanoidRootPart.Position - p301.Position).Magnitude / 4) * (math.random(95, 105) / 100), 200, 300), math.random(20, 30) / 100
	end

	local t106 = {}
	local connection

	killFromAbove = function()
		repeat
			task.wait()
		until spilled.v11

		task.wait(n39)

		if connection then
			connection:Disconnect()
		end

		connection = spilled.RunService.Heartbeat:Connect(function()
			if spilled.v18 and spilled.Character then
				if spilled.HumanoidRootPart and not (spilled.Character.Humanoid.Health <= 0) then
					local v2294 = getClosestValidNape()

					if not v2294 or not v2294:IsDescendantOf(workspace) then
						return
					end

					local Model = v2294:FindFirstAncestorWhichIsA("Model")
					local Humanoid = Model and Model:FindFirstChildWhichIsA("Humanoid")

					if not Humanoid or Humanoid.Health <= 0 then
						return
					end

					local v2297 = v2294.Position + Vector3.new(math.random(-5, 5), n40, math.random(-5, 5))

					if spilled.s1 == "Gliding" then
						spilled.HumanoidRootPart.AssemblyLinearVelocity = (v2297 - spilled.HumanoidRootPart.Position).Unit * n37
					else
						spilled.HumanoidRootPart.CFrame = CFrame.new(v2297)
					end

					local Magnitude = (spilled.HumanoidRootPart.Position - v2294.Position).Magnitude
					local fullName = v2294:GetFullName()

					if Magnitude <= 1500 then
						local v2300, v2301

						if not t106[fullName] then
							t106[fullName] = tick()
							v2300, v2301 = getLegitDamage(v2294)

							if pcall(function()
								spilled.v11:FireServer("Attacks", "Slash", true)
								task.wait(0.08)
								spilled.v11:FireServer("Hitboxes", "Register", v2294, v2300, v2301)
							end) then
								n38 += 1
								showKillNotification(n38)
							end
						elseif tick() - t106[fullName] >= 1.5 then
							t106[fullName] = tick()
							v2300, v2301 = getLegitDamage(v2294)

							if pcall(function()
								spilled.v11:FireServer("Attacks", "Slash", true)
								task.wait(0.08)
								spilled.v11:FireServer("Hitboxes", "Register", v2294, v2300, v2301)
							end) then
								n38 += 1
								showKillNotification(n38)
							end
						end
					end

					return
				end
			end
		end)
	end
	spilled.t2.Combat:AddToggle("AutoKillTitans", {
		Title = "Start Titan Elimination",
		Description = "Do not complete mission in under 17 seconds",
		Default = spilled.t1.AutoKillTitans or false,
		Callback = function(p302)
			spilled.v18 = p302
			spilled.t1.AutoKillTitans = p302
			SaveSettings()

			if p302 then
				spilled.lib:Notify({
					Title = "Warning",
					Content = "Use sparingly to avoid detection.",
					Duration = 5
				})
				task.spawn(killFromAbove)
			end
		end
	})
	spilled.t2.Combat:AddDropdown("MoveMode", {
		Title = "Movement Mode",
		Values = {
			"Teleportation",
			"Gliding"
		},
		Default = spilled.t1.MoveMode or 1,
		Callback = function(p303)
			spilled.s1 = p303
			spilled.t1.MoveMode = p303
			SaveSettings()
		end
	})
	spilled.t2.Combat:AddSlider("StartDelaySlider", {
		Title = "Farming Delay",
		Description = "Minimum 20 seconds for Thunder Spears / Minimum 10 seconds for Blades",
		Default = spilled.t1.StartDelay or 5,
		Min = 1,
		Max = 50,
		Rounding = 0,
		Callback = function(p304)
			n39 = p304
			spilled.t1.StartDelay = p304
			SaveSettings()
		end
	})
	spilled.t2.Combat:AddSlider("FlySpeedSlider", {
		Title = "Gliding Speed",
		Default = spilled.t1.FlySpeed or 300,
		Min = 50,
		Max = 500,
		Rounding = 0,
		Callback = function(p305)
			n37 = p305
			spilled.t1.FlySpeed = p305
			SaveSettings()
		end
	})
	spilled.t2.Combat:AddSlider("FlyHeightSlider", {
		Title = "Altitude",
		Default = spilled.t1.FlyHeight or 100,
		Min = 50,
		Max = 300,
		Rounding = 0,
		Callback = function(p306)
			n40 = p306
			spilled.t1.FlyHeight = p306
			SaveSettings()
		end
	})

	local u2302 = false
	local u2303
	local u2304 = false
	local s40 = "Safe"
	local n41 = 1.5

	getCurrentSpearSlot = function()
		local Spears = spilled.PlayerGui.Interface.HUD.Main.Top.Spears.Spears

		if not Spears or not Spears:IsA("TextLabel") then
			return "0", false
		end

		local v2308 = tonumber(Spears.Text:match("^(%d+)") or "0")

		return tostring(v2308), v2308 > 0
	end
	getClosestNapes = function(p307)
		local t107 = {
			"Female_Titan",
			"Attack_Titan",
			"Armored_Titan"
		}
		local t108 = {}
		local v2311, v2312, v2313 = ipairs(workspace.Titans:GetChildren())

		while true do
			local v2314 = table.pack(v2311(v2312, v2313))

			if not v2314[1] then
				break
			end

			local v2315 = v2314[2]

			v2313 = v2314[1]

			if table.find(t107, v2315.Name) then
				local Humanoid = v2315:FindFirstChild("Humanoid")
				local Hit = v2315:FindFirstChild("Hitboxes") and v2315.Hitboxes:FindFirstChild("Hit")
				local Nape = Hit and Hit:FindFirstChild("Nape")

				if Humanoid and Humanoid.Health > 0 and Nape and Nape:IsA("BasePart") then
					table.insert(t108, {
						part = Nape,
						dist = (spilled.HumanoidRootPart.Position - Nape.Position).Magnitude
					})
				end
			end
		end

		local F_0_ = F_0
		local l_0_ = l_0
		local n_0_ = n_0

		if not (#t108 > 0) then
			local v2322, v2323, v2324 = ipairs(workspace.Titans:GetChildren())

			while true do
				local v2325 = table.pack(v2322(v2323, v2324))

				if not v2325[1] then
					break
				end

				local v2326 = v2325[2]

				v2324 = v2325[1]

				if not table.find(t107, v2326.Name) then
					local Humanoid = v2326:FindFirstChild("Humanoid")
					local Hit = v2326:FindFirstChild("Hitboxes") and v2326.Hitboxes:FindFirstChild("Hit")
					local Nape = Hit and Hit:FindFirstChild("Nape")

					if Humanoid and Humanoid.Health > 0 and Nape and Nape:IsA("BasePart") then
						table.insert(t108, {
							part = Nape,
							dist = (spilled.HumanoidRootPart.Position - Nape.Position).Magnitude
						})
					end
				end
			end

			table.sort(t108, function(p308, p309)
				return p308.dist < p309.dist
			end)

			local t109 = {}
			local v2331 = math.min(p307, #t108)

			for i = 1, v2331 do
				table.insert(t109, t108[i].part)
			end

			return t109
		end

		table.sort(t108, function(p310, p311)
			return p310.dist < p311.dist
		end)

		local t110 = {}
		local n42 = 1
		local v2335 = math.min(p307, #t108)
		local v2336

		if n42 <= v2335 then
			v2336 = n42

			while true do
				table.insert(t110, t108[v2336].part)
				F_0_ += n_0_

				if not (n_0_ <= 0) then
					if F_0_ <= l_0_ then
						v2336 = F_0_

						continue
					end

					break
				end

				if F_0_ >= l_0_ then
					v2336 = F_0_

					continue
				end

				break
			end
		end

		return t110
	end
	spilled.RunService.Heartbeat:Connect(function()
		if u2302 then
			if u2303 and spilled.Character and spilled.HumanoidRootPart and spilled.HumanoidRootPart.Parent == spilled.Character and spilled.Character.Humanoid.Health > 0 then
				spilled.HumanoidRootPart.Velocity = Vector3.zero
				spilled.HumanoidRootPart.CFrame = CFrame.new(u2303)
			end
		end
	end)
	autoTS_KillLoop = function()
		local u2337 = true

		while u2304 do
			task.wait(n41)

			if spilled.Character and spilled.Character:FindFirstChild("Humanoid") and spilled.Character.Humanoid.Health > 0 then
				pcall(function()
					if workspace:FindFirstChild("Debris") then
						if workspace.Debris:FindFirstChild("Roar") then
							repeat
								task.wait(0.1)
							until not workspace.Debris:FindFirstChild("Roar")
						end
					end

					local v2338, v2339 = getCurrentSpearSlot()

					if v2339 then
						local v2340 = getClosestNapes(s40 == "Risk" and math.random(10, 15) or math.random(3, 5))

						if #v2340 > 0 then
							u2303 = v2340[1].Position + Vector3.new(0, n40, 0)

							if (spilled.HumanoidRootPart.Position - u2303).Magnitude > 150 then
								spilled.Character:PivotTo(CFrame.new(u2303))
							else
								spilled.HumanoidRootPart.CFrame = CFrame.new(u2303)
							end

							u2302 = true

							if u2337 then
								task.wait(n39)
								u2337 = false
							end

							spilled.GET:InvokeServer("Spears", "S_Fire", v2338)

							local v2341, v2342, v2343 = ipairs(v2340)

							while true do
								local v2344 = table.pack(v2341(v2342, v2343))

								if not v2344[1] then
									break
								end

								local v2345 = v2344[2]

								v2343 = v2344[1]

								if v2345 and v2345.Position then
									spilled.v11:FireServer("Spears", "S_Explode", v2345.Position, 0.50130305592038504, 450.20495501920487)
								end
							end

							task.wait(math.random(2, 3))
						else
							u2302 = false
							u2303 = nil
						end
					else
						u2302 = false
						u2303 = nil
					end
				end)
			end
		end
	end
	handleAutoTS_Toggle = function(p312)
		u2304 = p312
		spilled.t1.AutoThunderSpears = p312
		SaveSettings()

		if p312 then
			task.spawn(autoTS_KillLoop)
		end
	end
	spilled.t2.Combat:AddToggle("AutoThunderSpears", {
		Title = "Start Thunder Spears",
		Default = spilled.t1.AutoThunderSpears or false,
		Callback = handleAutoTS_Toggle
	})
	spilled.t2.Combat:AddDropdown("KillModeDropdown", {
		Title = "Kill Mode",
		Values = {
			"Safe",
			"Risk"
		},
		Multi = false,
		Default = spilled.t1.KillMode or "Safe",
		Callback = function(p313)
			s40 = p313
			spilled.t1.KillMode = p313
			SaveSettings()
		end
	})
	spilled.t2.Combat:AddSlider("TSDelaySlider", {
		Title = "Thunder Spears Delay",
		Default = spilled.t1.TSDelay or 1.5,
		Min = 0.9,
		Max = 4,
		Rounding = 1,
		Callback = function(p314)
			n41 = p314
			spilled.t1.TSDelay = p314
			SaveSettings()

			if p314 < 1 and spilled.v19 then
				spilled.lib:Notify({
					Title = "Start Thunder Spears",
					Content = "Delay less than 1s may increase detection risk.",
					Duration = 3
				})
			end
		end
	})
	findRefill = function()
		local Reloads = workspace:FindFirstChild("Unclimbable") and workspace.Unclimbable:FindFirstChild("Reloads")

		if not Reloads then
			return nil
		end

		local v2347, v2348, v2349 = ipairs(Reloads:GetChildren())
		local v2350

		repeat
			local v2351 = table.pack(v2347(v2348, v2349))

			if not v2351[1] then
				return nil
			end

			v2350 = v2351[2]
			v2349 = v2351[1]
		until v2350:FindFirstChild("Refill")

		return v2350.Refill
	end
	isBladesZero = function()
		local Sets = spilled.PlayerGui:FindFirstChild("Interface", true) and spilled.PlayerGui.Interface.HUD.Main.Top.Blades:FindFirstChild("Sets", true)

		if Sets and Sets:IsA("TextLabel") then
			return tonumber(Sets.Text:match("^(%d+)") or "0") == 0
		end

		return false
	end
	isSpearsZero = function()
		local Spears = spilled.PlayerGui:FindFirstChild("Interface", true) and spilled.PlayerGui.Interface.HUD.Main.Top.Spears:FindFirstChild("Spears", true)

		if Spears and Spears:IsA("TextLabel") then
			return tonumber(Spears.Text:match("^(%d+)") or "0") == 0
		end

		return false
	end
	improvedAutoRefill = function()
		while spilled.v20 do
			task.wait(1)

			if spilled.Character then
				if spilled.Character:FindFirstChild("Humanoid") then
					if spilled.Character.Humanoid.Health > 0 then
						local v2354 = findRefill()

						if v2354 then
							local v2355 = isBladesZero()
							local v2356 = isSpearsZero()

							if v2355 or v2356 then
								if (spilled.HumanoidRootPart.Position - v2354.Position).Magnitude > 10 then
									spilled.HumanoidRootPart.CFrame = CFrame.new(v2354.Position + Vector3.new(0, 5, 0))
									task.wait(0.5)
								end

								pcall(function()
									spilled.v11:FireServer("Attacks", "Reload", v2354)
								end)
								task.wait(1)
							end
						end
					end
				end
			end
		end
	end
	handleAutoRefillToggle = function(p315)
		spilled.v20 = p315
		spilled.t1.AutoRefill = p315
		SaveSettings()

		if p315 then
			task.spawn(improvedAutoRefill)
		end
	end
	spilled.t2.Automation:AddToggle("AutoRefillToggle", {
		Title = "Load Refill",
		Default = spilled.t1.AutoRefill or false,
		Callback = handleAutoRefillToggle
	})

	local u2357 = false

	updateNavigation = function(p316)
		if p316 then
			spilled.GuiService.SelectedObject = p316
		end
	end
	pressRetryKey = function(p317)
		updateNavigation(p317)
		spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
		spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
		task.wait(0.01)
		updateNavigation(nil)
	end
	shouldClickRetry = function()
		local Interface = spilled.LocalPlayer:FindFirstChild("PlayerGui") and spilled.LocalPlayer.PlayerGui:FindFirstChild("Interface")
		local Rewards = Interface and Interface:FindFirstChild("Rewards")
		local Main = Rewards and Rewards:FindFirstChild("Main")
		local Info = Main and Main:FindFirstChild("Info")
		local Main2 = Info and Info:FindFirstChild("Main")
		local Buttons = Main2 and Main2:FindFirstChild("Buttons")
		local Retry = Buttons and Buttons:FindFirstChild("Retry")

		if Retry and Rewards and Rewards.Visible and Main and Main.Visible and Retry.Visible and Retry.AbsoluteSize.Magnitude > 10 then
			return Retry
		end

		return nil
	end
	task.spawn(function()
		while true do
			if u2357 then
				local v2365 = shouldClickRetry()

				if v2365 then
					task.wait(1)

					if shouldClickRetry() then
						pressRetryKey(v2365)
						task.wait(3.5)
					end
				end
			end

			task.wait(0.5)
		end
	end)
	spilled.t2.Automation:AddToggle("AutoRetryToggle", {
		Title = "Start Retry",
		Default = spilled.t1.AutoRetry or false,
		Callback = function(p318)
			u2357 = p318
			spilled.t1.AutoRetry = p318
			SaveSettings()
		end
	})

	local u2366 = false
	local thread
	local thread2
	local u2369

	spilled.t2.Automation:AddToggle("AutoEscape", {
		Title = "Auto Escape",
		Default = spilled.t1.AutoEscape or false,
		Callback = function(p319)
			u2366 = p319
			spilled.t1.AutoEscape = p319
			SaveSettings()

			if u2366 then
				thread = task.spawn(function()
					while u2366 do
						local Interface = spilled.PlayerGui:FindFirstChild("Interface")
						local Buttons = Interface and Interface:FindFirstChild("Buttons")

						if Buttons then
							local children = Buttons:GetChildren()

							if #children > 0 then
								local v2373 = children[1]

								if v2373 ~= u2369 then
									u2369 = v2373
									spilled.v11:FireServer("Attacks", "Slash_Escape")
								end
							else
								u2369 = nil
							end
						else
							u2369 = nil
						end

						task.wait(0.1)
					end
				end)
				thread2 = task.spawn(function()
					while u2366 do
						local Interface = spilled.PlayerGui:FindFirstChild("Interface")
						local Buttons = Interface and Interface:FindFirstChild("Buttons")

						if Buttons then
							local v2376, v2377, v2378 = pairs(Buttons:GetChildren())

							while true do
								local v2379 = table.pack(v2376(v2377, v2378))

								if not v2379[1] then
									break
								end

								local v2380 = v2379[2]

								v2378 = v2379[1]
								v2380:Destroy()
							end
						end

						task.wait(0.1)
					end
				end)
			else
				u2366 = false
				u2369 = nil
			end
		end
	})
	spilled.t2.Utilities:AddToggle("ToggleNotifications", {
		Title = "Notifications",
		Default = spilled.t1.Notifications or false,
		Callback = function(p320)
			spilled.v19 = p320
			spilled.t1.Notifications = p320
			SaveSettings()
		end
	})

	local aristo_deletemap = spilled.ReplicatedStorage:FindFirstChild("aristo_deletemap") or Instance.new("Folder")

	aristo_deletemap.Name = "aristo_deletemap"
	aristo_deletemap.Parent = spilled.ReplicatedStorage
	spilled.t2.Utilities:AddToggle("DeleteMap", {
		Title = "Delete Map",
		Default = spilled.t1.DeleteMap or false,
		Callback = function(p321)
			spilled.t1.DeleteMap = p321
			SaveSettings()

			if p321 then
				local Climbable = workspace:FindFirstChild("Climbable")

				if Climbable then
					local Folder = Instance.new("Folder")

					Folder.Name = "Climbable"
					Folder.Parent = workspace
					Climbable.Parent = aristo_deletemap
				end

				local Unclimbable = workspace:FindFirstChild("Unclimbable")

				if Unclimbable then
					local v2385, v2386, v2387 = ipairs(Unclimbable:GetChildren())

					while true do
						local v2388 = table.pack(v2385(v2386, v2387))

						if not v2388[1] then
							break
						end

						local v2389 = v2388[2]

						v2387 = v2388[1]

						local Name = v2389.Name

						if Name ~= "Reloads" and Name ~= "Objective" and Name ~= "Cutscene" and not v2389:IsA("Terrain") and (not v2389:IsA("BasePart") or not (v2389.Size.Magnitude > 100)) then
							pcall(function()
								v2389.Parent = aristo_deletemap
							end)
						end
					end

					local Objective = Unclimbable:FindFirstChild("Objective")

					if Objective then
						local Guard = Objective:FindFirstChild("Guard")

						if Guard then
							local Collider = Guard:FindFirstChild("Collider")

							if Collider and Collider:IsA("BasePart") then
								Collider.CanTouch = false
								Collider.CanCollide = false
								Collider.Transparency = 1
							end
						end
					end
				end
			else
				local v2394, v2395, v2396 = ipairs(aristo_deletemap:GetChildren())

				while true do
					local v2397 = table.pack(v2394(v2395, v2396))

					if not v2397[1] then
						break
					end

					local v2398 = v2397[2]

					v2396 = v2397[1]

					if v2398.Name == "Climbable" then
						v2398.Parent = workspace
					elseif v2398:IsA("Instance") then
						v2398.Parent = workspace:FindFirstChild("Unclimbable") or workspace
					end
				end
			end
		end
	})

	local u2399 = false

	spilled.t2.Utilities:AddToggle("FailSafe", {
		Title = "Fail Safe",
		Default = spilled.t1.FailSafe or false,
		Callback = function(p322)
			u2399 = p322
			spilled.t1.FailSafe = p322
			SaveSettings()

			if p322 then
				task.delay(180, function()
					if u2399 then
						pcall(function()
							spilled.GET:InvokeServer("Functions", "Retry", "Add")
						end)
					end
				end)
			end
		end
	})
	spilled.t2.Utilities:AddToggle("AntiInjuries", {
		Title = "Anti Injuries",
		Default = spilled.t1.AntiInjuries or false,
		Callback = function(p323)
			spilled.t1.AntiInjuries = p323
			SaveSettings()

			if p323 then
				local Injuries = (spilled.LocalPlayer.Character or spilled.LocalPlayer.CharacterAdded:Wait()):WaitForChild("Injuries", 10)

				if not Injuries then
					return
				end

				local v2401, v2402, v2403 = pairs(Injuries:GetChildren())

				while true do
					local v2404 = table.pack(v2401(v2402, v2403))

					if not v2404[1] then
						break
					end

					local v2405 = v2404[2]

					v2403 = v2404[1]
					v2405:Destroy()
				end

				getgenv().AntiInjuryConnection = Injuries.ChildAdded:Connect(function(child)
					task.wait()
					child:Destroy()
				end)
			elseif getgenv().AntiInjuryConnection then
				getgenv().AntiInjuryConnection:Disconnect()
				getgenv().AntiInjuryConnection = nil
			end
		end
	})

	local connection2

	spilled.t2.Utilities:AddToggle("RemoveDamageText", {
		Title = "Remove Damage Text",
		Default = spilled.t1.RemoveDamageText or false,
		Callback = function(p324)
			spilled.t1.RemoveDamageText = p324
			SaveSettings()

			if p324 then
				local v2407, v2408, v2409 = pairs(spilled.Interface:GetDescendants())

				while true do
					local v2410 = table.pack(v2407(v2408, v2409))

					if not v2410[1] then
						break
					end

					local v2411 = v2410[2]

					v2409 = v2410[1]

					if v2411:IsA("TextLabel") and v2411.Name == "Number" then
						v2411.Visible = false
					end
				end

				connection2 = spilled.Interface.DescendantAdded:Connect(function(descendant)
					if descendant:IsA("TextLabel") and descendant.Name == "Number" then
						descendant.Visible = false
					end
				end)
			elseif connection2 then
				connection2:Disconnect()
				connection2 = nil
			end
		end
	})
	spilled.t2.Utilities:AddButton({
		Title = "Return to Lobby",
		Callback = function()
			spilled.TeleportService:Teleport(14916516914, spilled.LocalPlayer)
		end
	})
	spilled.t2.Utilities:AddButton({
		Title = "Return to Main Menu",
		Callback = function()
			spilled.TeleportService:Teleport(13379208636, spilled.LocalPlayer)
		end
	})
	spilled.t2.Utilities:AddButton({
		Title = "Force Retry",
		Callback = function()
			pcall(function()
				spilled.GET:InvokeServer("Functions", "Retry", "Add")
			end)
		end
	})
	spilled.vector3 = Vector3.new(50, 50, 50)

	local t111 = {}

	spilled.connection = nil
	resizeNapes = function()
		local v2413, v2414, v2415 = pairs(workspace:GetDescendants())

		while true do
			local v2416 = table.pack(v2413(v2414, v2415))

			if not v2416[1] then
				break
			end

			local v2417 = v2416[2]

			v2415 = v2416[1]

			if v2417:IsA("BasePart") and v2417.Name == "Nape" then
				if not t111[v2417] then
					t111[v2417] = v2417.Size
				end

				v2417.Size = spilled.vector3
				v2417.CFrame = v2417.CFrame
			end
		end
	end
	spilled.t2.Visual:AddToggle("NapeExtend", {
		Title = "Nape Extender",
		Default = spilled.t1.NapeExtend or false,
		Callback = function(p325)
			spilled.t1.NapeExtend = p325
			SaveSettings()

			if p325 then
				spilled.lib:Notify({
					Title = "Warning",
					Content = "Nape Extender is highly detectable. Use with caution.",
					Duration = 5
				})
				resizeNapes()
				spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
					if descendant:IsA("BasePart") and descendant.Name == "Nape" then
						task.wait(0.1)

						if not t111[descendant] then
							t111[descendant] = descendant.Size
						end

						descendant.Size = spilled.vector3
						descendant.CFrame = descendant.CFrame
					end
				end)
			else
				if spilled.connection then
					spilled.connection:Disconnect()
					spilled.connection = nil
				end

				local v2418, v2419, v2420 = pairs(t111)

				while true do
					local v2421 = table.pack(v2418(v2419, v2420))

					if not v2421[1] then
						break
					end

					local v2422 = v2421[1]
					local v2423 = v2421[2]

					v2420 = v2421[1]

					if v2422 and v2422.Parent then
						v2422.Size = v2423
					end
				end

				t111 = {}
			end
		end
	})

	local u2424 = false
	local color3 = Color3.fromRGB(100, 100, 100)
	local vector3 = Vector3.new(10, 10, 10)

	createNapeESP = function(p326)
		if not p326:FindFirstChild("NapeESP") then
			local BoxHandleAdornment = Instance.new("BoxHandleAdornment")

			BoxHandleAdornment.Name = "NapeESP"
			BoxHandleAdornment.Adornee = p326
			BoxHandleAdornment.AlwaysOnTop = true
			BoxHandleAdornment.ZIndex = 5
			BoxHandleAdornment.Size = vector3
			BoxHandleAdornment.Transparency = 0.5
			BoxHandleAdornment.Color3 = color3
			BoxHandleAdornment.Parent = p326
		end
	end
	applyNapeESP = function()
		local Titans = workspace:FindFirstChild("Titans")

		if not Titans then
			return
		end

		local v2429, v2430, v2431 = ipairs(Titans:GetChildren())

		while true do
			local v2432 = table.pack(v2429(v2430, v2431))

			if not v2432[1] then
				break
			end

			v2431 = v2432[1]

			local Hitboxes = (v2432[2]):FindFirstChild("Hitboxes")

			if Hitboxes then
				local Hit = Hitboxes:FindFirstChild("Hit")

				if Hit then
					local Nape = Hit:FindFirstChild("Nape")

					if Nape and Nape:IsA("BasePart") then
						createNapeESP(Nape)
					end
				end
			end
		end
	end
	removeAllNapeESP = function()
		local Titans = workspace:FindFirstChild("Titans")

		if not Titans then
			return
		end

		local v2437, v2438, v2439 = ipairs(Titans:GetChildren())

		while true do
			local v2440 = table.pack(v2437(v2438, v2439))

			if not v2440[1] then
				break
			end

			v2439 = v2440[1]

			local Hitboxes = (v2440[2]):FindFirstChild("Hitboxes")

			if Hitboxes then
				local Hit = Hitboxes:FindFirstChild("Hit")

				if Hit then
					local Nape = Hit:FindFirstChild("Nape")

					if Nape and Nape:FindFirstChild("NapeESP") then
						Nape.NapeESP:Destroy()
					end
				end
			end
		end
	end
	updateNapeESPColor = function()
		local Titans = workspace:FindFirstChild("Titans")

		if not Titans then
			return
		end

		local v2445, v2446, v2447 = ipairs(Titans:GetChildren())

		while true do
			local v2448 = table.pack(v2445(v2446, v2447))

			if not v2448[1] then
				break
			end

			v2447 = v2448[1]

			local Hitboxes = (v2448[2]):FindFirstChild("Hitboxes")

			if Hitboxes then
				local Hit = Hitboxes:FindFirstChild("Hit")

				if Hit then
					local Nape = Hit:FindFirstChild("Nape")

					if Nape then
						local NapeESP = Nape:FindFirstChild("NapeESP")

						if NapeESP then
							NapeESP.Color3 = color3
						end
					end
				end
			end
		end
	end

	local Titans = workspace:FindFirstChild("Titans")

	if Titans then
		Titans.ChildAdded:Connect(function(child)
			if not u2424 then
				return
			end

			task.wait(0.5)

			local Hitboxes = child:FindFirstChild("Hitboxes")

			if Hitboxes then
				local Hit = Hitboxes:FindFirstChild("Hit")

				if Hit then
					local Nape = Hit:FindFirstChild("Nape")

					if Nape then
						createNapeESP(Nape)
					end
				end
			end
		end)
	end

	spilled.t2.Visual:AddToggle("NapeESP", {
		Title = "Nape ESP",
		Default = spilled.t1.NapeESP or false,
		Callback = function(p327)
			u2424 = p327
			spilled.t1.NapeESP = p327
			SaveSettings()

			if p327 then
				applyNapeESP()
			else
				removeAllNapeESP()
			end
		end
	})

	local ESPColorPicker = spilled.t2.Visual:AddColorpicker("ESPColorPicker", {
		Title = "ESP Color",
		Default = spilled.t1.ESPColor or color3
	})

	ESPColorPicker:OnChanged(function(p328)
		color3 = p328
		spilled.t1.ESPColor = p328
		SaveSettings()
		updateNapeESPColor()
	end)
	ESPColorPicker:SetValueRGB(spilled.t1.ESPColor or Color3.fromRGB(100, 100, 100))

	local Skip = spilled.Interface and spilled.Interface:FindFirstChild("Skip")

	spilled.v348 = false
	shouldClickSkip = function()
		return Skip and Skip.Visible and Skip.AbsoluteSize.Magnitude > 10
	end
	pressSkipKey = function()
		updateNavigation(Skip)
		spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
		spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
		task.wait(0.01)
		updateNavigation(nil)
	end
	task.spawn(function()
		while true do
			if spilled.v348 then
				if shouldClickSkip() then
					pressSkipKey()
					task.wait(1)
				end
			end

			task.wait(0.5)
		end
	end)

	local Raids = spilled.t2.Raids

	spilled.v349 = Raids
	spilled.AddToggle3 = Raids.AddToggle
	spilled.s18 = "AutoSkipCutscene"
	spilled.t26 = {
		Title = "Auto Skip Cutscene"
	}
	spilled.AutoSkipCutscene = spilled.t1.AutoSkipCutscene

	if spilled.AutoSkipCutscene then
		spilled.t26.Default = spilled.AutoSkipCutscene
		spilled.t26.Callback = function(p329)
			spilled.v348 = p329
			spilled.t1.AutoSkipCutscene = p329
			SaveSettings()
		end
		spilled.AddToggle3(spilled.v349, spilled.s18, spilled.t26)
		spilled.v420 = false
		spilled.v421 = false
		canClick = function(p330)
			return p330 and p330.Visible and p330.AbsoluteSize.Magnitude > 10
		end
		isActuallyVisible = function(p331)
			if not p331 then
				return false
			end

			local Parent = p331

			while true do
				if not Parent then
					return p331.AbsoluteSize.Magnitude > 10
				end

				if Parent == spilled.PlayerGui then
					return p331.AbsoluteSize.Magnitude > 10
				end

				local ok, result = pcall(function()
					return Parent.Visible
				end)

				if not ok or result then
					Parent = Parent.Parent

					continue
				end

				break
			end

			return false
		end
		clickButton = function(p332)
			if not p332 then
				return false
			end

			local AbsolutePosition = p332.AbsolutePosition
			local AbsoluteSize = p332.AbsoluteSize
			local guiInset = spilled.GuiService:GetGuiInset()
			local v2466 = AbsolutePosition.X + AbsoluteSize.X / 2
			local v2467 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

			spilled.VirtualInputManager:SendMouseMoveEvent(v2466, v2467, game)
			task.wait(0.05)
			spilled.VirtualInputManager:SendMouseButtonEvent(v2466, v2467, 0, true, game, 0)
			task.wait(0.05)
			spilled.VirtualInputManager:SendMouseButtonEvent(v2466, v2467, 0, false, game, 0)

			return true
		end
		task.spawn(function()
			local Chests = spilled.Interface:WaitForChild("Chests")
			local Free = Chests:WaitForChild("Free")
			local Finish = Chests:WaitForChild("Finish")

			while true do
				if spilled.v420 then
					if isActuallyVisible(Finish) then
						if canClick(Free) then
							clickButton(Free)
							task.wait(7 + math.random(0.5, 1))
						end

						if canClick(Finish) then
							clickButton(Finish)
							task.wait(2)
						end

						while isActuallyVisible(Finish) do
							task.wait(1)
						end

						continue
					end
				end

				task.wait(1)
			end
		end)
		task.spawn(function()
			local Chests = spilled.Interface:WaitForChild("Chests")
			local Premium = Chests:WaitForChild("Premium")
			local Finish = Chests:WaitForChild("Finish")

			while true do
				if spilled.v421 and isActuallyVisible(Finish) then
					if canClick(Premium) then
						clickButton(Premium)
						task.wait(7 + math.random(0.5, 1))
					end

					if canClick(Finish) then
						clickButton(Finish)
						task.wait(2)
					end

					while isActuallyVisible(Finish) do
						task.wait(1)
					end
				else
					task.wait(1)
				end
			end
		end)
		spilled.t2.Raids:AddToggle("AutoPremiumChest", {
			Title = "Start Premium Chest",
			Default = spilled.t1.AutoPremiumChest or false,
			Callback = function(p333)
				spilled.v421 = p333
				spilled.t1.AutoPremiumChest = p333
				SaveSettings()
			end
		})
		spilled.t2.Raids:AddToggle("AutoFreeChest", {
			Title = "Start Free Chest",
			Default = spilled.t1.AutoFreeChest or false,
			Callback = function(p334)
				spilled.v420 = p334
				spilled.t1.AutoFreeChest = p334
				SaveSettings()
			end
		})
		spilled.v434 = false
		findButton = function(p335, p336)
			if p335 then
				searchRecursive = function(p337)
					if p337.Name == p336 and p337:IsA("GuiButton") then
						return p337
					end

					local v2474, v2475, v2476 = pairs(p337:GetChildren())
					local v2477

					repeat
						local v2478 = table.pack(v2474(v2475, v2476))

						if not v2478[1] then
							return nil
						end

						v2476 = v2478[1]
						v2477 = searchRecursive(v2478[2])
					until v2477

					return v2477
				end

				return searchRecursive(p335)
			end

			return nil
		end
		findButtonByText = function(p338, p339)
			if p338 then
				searchRecursive = function(p340)
					if p340:IsA("GuiButton") or p340:IsA("TextButton") then
						local Text = p340:FindFirstChild("Text") or p340.Text

						if Text and string.find(string.lower(tostring(Text)), string.lower(p339)) then
							return p340
						end
					end

					local v2480, v2481, v2482 = pairs(p340:GetChildren())
					local v2483

					repeat
						local v2484 = table.pack(v2480(v2481, v2482))

						if not v2484[1] then
							return nil
						end

						v2482 = v2484[1]
						v2483 = searchRecursive(v2484[2])
					until v2483

					return v2483
				end

				return searchRecursive(p338)
			end

			return nil
		end
		task.spawn(function()
			local Interface = spilled.PlayerGui:WaitForChild("Interface", 10)

			if not Interface then
				return
			end

			local v2486
			local v2487, v2488, v2489 = pairs({
				"Customisation.Family.Buttons_2.Roll",
				"Roll",
				"RollButton"
			})
			local exitTo
			local v2491

			repeat
				local v2492 = table.pack(v2487(v2488, v2489))

				if not v2492[1] then
					exitTo = 1

					break
				end

				v2489 = v2492[1]

				local v2493 = string.split(v2492[2], ".")

				v2491 = Interface

				local v2494, v2495, v2496 = pairs(v2493)

				while true do
					local v2497 = table.pack(v2494(v2495, v2496))

					if not v2497[1] then
						break
					end

					local v2498 = v2497[2]

					v2496 = v2497[1]
					v2491 = v2491 and v2491:FindFirstChild(v2498)
				end
			until v2491

			if exitTo == 1 then
				local v2499 = findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

				if v2499 then
					while true do
						if spilled.v434 then
							if not canClick(v2499) or not isActuallyVisible(v2499) then
								task.wait(1)

								continue
							end

							clickButton(v2499)
							task.wait(0.2 + math.random(0.1, 0.3))
						else
							task.wait(1)
						end
					end
				end
			else
				local exitTo2

				repeat
					if v2491:IsA("GuiButton") then
						v2486 = v2491

						break
					end

					exitTo2 = nil

					while true do
						local v2501 = table.pack(v2487(v2488, v2489))

						if not v2501[1] then
							break
						end

						v2489 = v2501[1]

						local v2502 = string.split(v2501[2], ".")

						v2491 = Interface

						local v2503, v2504, v2505 = pairs(v2502)

						while true do
							local v2506 = table.pack(v2503(v2504, v2505))

							if not v2506[1] then
								break
							end

							local v2507 = v2506[2]

							v2505 = v2506[1]
							v2491 = v2491 and v2491:FindFirstChild(v2507)
						end

						if v2491 then
							exitTo2 = 1

							break
						end
					end
				until exitTo2 ~= 1

				v2486 = v2486 or findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

				if v2486 then
					while true do
						if spilled.v434 then
							if not canClick(v2486) or not isActuallyVisible(v2486) then
								task.wait(1)

								continue
							end

							clickButton(v2486)
							task.wait(0.2 + math.random(0.1, 0.3))
						else
							task.wait(1)
						end
					end
				end
			end
		end)

		if game.PlaceId == 13379208636 then
			spilled.t2.MainMenu:AddToggle("AutoRollToggle", {
				Title = "Auto Roll",
				Default = spilled.t1.AutoRoll or false,
				Callback = function(p341)
					spilled.v434 = p341
					spilled.t1.AutoRoll = p341
					SaveSettings()
				end
			})
		end

		getgenv().selectedMap = "Shiganshina"
		getgenv().selectedDifficulty = "Hard"
		getgenv().selectedObjective = "Skirmish"
		spilled.t38 = {}
		spilled.t2.Missions:AddDropdown("MapDropdown", {
			Title = "Select Map",
			Values = {
				"Shiganshina",
				"Trost",
				"Outskirts",
				"Giant Forest",
				"Utgard",
				"Loading Docks",
				"Stohess"
			},
			Multi = false,
			Default = spilled.t1.SelectedMap or "Shiganshina",
			Callback = function(p342)
				getgenv().selectedMap = p342
				spilled.t1.SelectedMap = p342
				SaveSettings()
			end
		})
		spilled.t2.Missions:AddDropdown("DifficultyDropdown", {
			Title = "Select Difficulty",
			Values = {
				"Easy",
				"Normal",
				"Hard",
				"Severe",
				"Aberrant"
			},
			Multi = false,
			Default = spilled.t1.SelectedDifficulty or "Hard",
			Callback = function(p343)
				getgenv().selectedDifficulty = p343
				spilled.t1.SelectedDifficulty = p343
				SaveSettings()
			end
		})
		spilled.t2.Missions:AddDropdown("ObjectiveDropdown", {
			Title = "Select Objective",
			Values = {
				"Skirmish",
				"Breach",
				"Protect",
				"Escort",
				"Defend",
				"Stall",
				"Guard",
				"Random"
			},
			Multi = false,
			Default = spilled.t1.SelectedObjective or "Skirmish",
			Callback = function(p344)
				getgenv().selectedObjective = p344
				spilled.t1.SelectedObjective = p344
				SaveSettings()
			end
		})
		spilled.t39 = {
			"No Perks",
			"No Skills",
			"No Talents",
			"Nightmare",
			"Oddball",
			"Injury Prone",
			"Chronic Injuries",
			"Fog",
			"Glass Cannon",
			"Time Trial",
			"Boring",
			"Simple"
		}
		spilled.t2.Missions:AddDropdown("ModifierDropdown", {
			Title = "Modifiers",
			Description = "Select mission modifiers",
			Values = spilled.t39,
			Multi = true,
			Default = spilled.t1.SelectedModifiers or {},
			Callback = function(p345)
				local v2508, v2509, v2510 = ipairs(spilled.t39)

				while true do
					local v2511 = table.pack(v2508(v2509, v2510))

					if not v2511[1] then
						break
					end

					local v2512 = v2511[2]

					v2510 = v2511[1]

					if v2512 ~= "None" then
						spilled.t38[v2512] = false
					end
				end

				if table.find(p345, "None") then
					spilled.t38 = {}
					spilled.t1.SelectedModifiers = {}
					SaveSettings()

					if spilled.v19 then
						spilled.lib:Notify({
							Title = "Modifiers Updated",
							Content = "Selected: None",
							Duration = 3
						})
					end

					return
				end

				local v2513, v2514, v2515 = ipairs(p345)

				while true do
					local v2516 = table.pack(v2513(v2514, v2515))

					if not v2516[1] then
						break
					end

					local v2517 = v2516[2]

					v2515 = v2516[1]
					spilled.t38[v2517] = true
				end

				spilled.t1.SelectedModifiers = p345
				SaveSettings()

				if spilled.v19 then
					spilled.lib:Notify({
						Title = "Modifiers Updated",
						Content = "Selected: " .. table.concat(p345, ", "),
						Duration = 3
					})
				end
			end
		})
		spilled.t2.Missions:AddButton({
			Title = "Start Mission (Lobby)",
			Callback = function()
				if not spilled.ReplicatedStorage:FindFirstChild("Missions") then
					return
				end

				spilled.GET:InvokeServer("Missions", "Open")
				task.wait(1.5)

				local t112 = {}
				local v2519, v2520, v2521 = ipairs(spilled.t39)
				local v2522 = v2519
				local v2523 = v2520
				local v2524 = v2521

				while true do
					local v2525 = table.pack(v2522(v2523, v2524))

					if not v2525[1] then
						break
					end

					local v2526 = v2525[2]

					v2524 = v2525[1]

					if spilled.t38[v2526] then
						table.insert(t112, v2526)
					end
				end

				spilled.v11:FireServer("S_Missions", "Create", {
					Name = getgenv().selectedMap,
					Difficulty = getgenv().selectedDifficulty,
					Type = "Missions",
					Objective = getgenv().selectedObjective
				})

				local v2527 = false
				local n43 = 0
				local v2529

				while n43 < 10 do
					local v2530, v2531, v2532 = pairs(spilled.ReplicatedStorage.Missions:GetChildren())

					while true do
						local v2533 = table.pack(v2530(v2531, v2532))

						if not v2533[1] then
							break
						end

						local v2534 = v2533[2]

						v2532 = v2533[1]

						local Leader = v2534:FindFirstChild("Leader")

						if Leader and Leader.Value == spilled.LocalPlayer.Name then
							v2529 = v2534
							v2527 = true

							break
						end
					end

					if v2527 then
						break
					end

					task.wait(1)
					n43 += 1
				end

				if v2527 and v2529 then
					local v2536, v2537, v2538 = ipairs(t112)
					local v2539 = table.pack(v2536(v2537, v2538))

					if not v2539[1] then
						task.wait(1)
						spilled.v11:FireServer("S_Missions", "Start")

						return
					end

					local v2540 = v2539[1]

					spilled.GET:InvokeServer("S_Missions", "Modify", v2539[2])

					local task_ = task

					while true do
						task_.wait(0.1)

						local v2542 = table.pack(v2536(v2537, v2540))

						if not v2542[1] then
							break
						end

						v2540 = v2542[1]
						spilled.GET:InvokeServer("S_Missions", "Modify", v2542[2])
						task_ = task
					end

					task.wait(1)
					spilled.v11:FireServer("S_Missions", "Start")
				end
			end
		})
		spilled.v504 = false
		spilled.v505 = false
		countAliveTitans = function()
			local Titans2 = workspace:FindFirstChild("Titans")

			if not Titans2 then
				return 0
			end

			local n44 = 0
			local v2545, v2546, v2547 = ipairs(Titans2:GetChildren())

			while true do
				local v2548 = table.pack(v2545(v2546, v2547))

				if not v2548[1] then
					break
				end

				v2547 = v2548[1]

				local Humanoid = (v2548[2]):FindFirstChild("Humanoid")

				if Humanoid and Humanoid.Health > 0 then
					n44 += 1
				end
			end

			return n44
		end
		enableAutoFeatures = function()
			if not spilled.v18 then
				spilled.v18 = true
				spilled.s1 = "Gliding"
				task.spawn(killFromAbove)
			end

			spilled.v20 = true

			if spilled.Gradient then
				spilled.v505 = true
				task.spawn(improvedAutoReload)
			end
		end
		disableAutoFeatures = function()
			spilled.v18 = false
			spilled.v20 = false
			spilled.v505 = false
		end
		autoCompleteMissionLoop = function()
			while spilled.v504 do
				if countAliveTitans() == 0 then
					if spilled.v19 then
						spilled.lib:Notify({
							Title = "Mission Automation",
							Content = "All titans eliminated!",
							Duration = 3
						})
					end

					disableAutoFeatures()

					break
				end

				enableAutoFeatures()
				task.wait(math.random(120, 180) / 100)
			end
		end
		spilled.t2.Missions:AddToggle("AutoCompleteMission", {
			Title = "Start Complete Mission",
			Default = spilled.t1.AutoCompleteMission or false,
			Callback = function(p346)
				spilled.v504 = p346
				spilled.t1.AutoCompleteMission = p346
				SaveSettings()

				if p346 then
					spilled.lib:Notify({
						Title = "Warning",
						Content = "Mission automation may attract attention. Use wisely.",
						Duration = 5
					})
					task.spawn(autoCompleteMissionLoop)
				else
					disableAutoFeatures()
				end
			end
		})
		improvedAutoReload = function()
			while spilled.v505 do
				task.wait(0.5)

				if spilled.Gradient then
					if spilled.Gradient.Offset.X <= -0.15 then
						pcall(function()
							spilled.GET:InvokeServer("Blades", "Reload")
						end)
						task.wait(1)
					end
				end
			end
		end
		handleAutoReloadToggle = function(p347)
			if not spilled.Gradient then
				return
			end

			spilled.v505 = p347
			spilled.t1.AutoReload = p347
			SaveSettings()

			if p347 then
				task.spawn(improvedAutoReload)
			end
		end
		spilled.t2.Automation:AddToggle("AutoReload", {
			Title = "Reload Blades",
			Default = spilled.t1.AutoReload or false,
			Callback = handleAutoReloadToggle
		})
		spilled.ok3, spilled.result3 = pcall(function()
			return spilled.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Storage", 5):WaitForChild("Skill", 5)
		end)

		if spilled.ok3 and spilled.result3 then
			spilled.r95_7 = require(spilled.result3)
		else
			spilled.r95_7 = {}
		end

		spilled.v510 = false
		spilled.t41 = {
			["14"] = {
				lastUsed = 0,
				initialDelay = 0
			},
			["23"] = {
				lastUsed = 0,
				initialDelay = 0.4
			}
		}
		spilled.v511, spilled.v512, spilled.v513 = pairs(spilled.t41)

		while true do
			local v2550 = table.pack(spilled.v511(spilled.v512, spilled.v513))

			if not v2550[1] then
				break
			end

			spilled.v515 = v2550[1]
			spilled.v516 = v2550[2]
			spilled.v513 = v2550[1]
			task.spawn(function()
				task.wait(spilled.v516.initialDelay)

				while true do
					task.wait(0.1)

					if spilled.v510 then
						local now = tick()
						local v2552 = typeof(spilled.r95_7) == "table"

						if v2552 then
							v2552 = spilled.r95_7[spilled.v515]

							if v2552 and v2552.Cooldown then
								if not (v2552.Cooldown <= now - spilled.v516.lastUsed) then
									continue
								end

								if pcall(function()
									spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v515, false)
								end) then
									spilled.v516.lastUsed = tick()
								end
							end

							continue
						end

						if v2552 and v2552.Cooldown then
							if not (v2552.Cooldown <= now - spilled.v516.lastUsed) then
								continue
							end

							if pcall(function()
								spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v515, false)
							end) then
								spilled.v516.lastUsed = tick()
							end
						end
					end
				end
			end)
		end

		spilled.t2.Combat:AddToggle("TitanRipper", {
			Title = "Titan Ripper",
			Default = spilled.t1.TitanRipper or false,
			Callback = function(p348)
				spilled.v510 = p348
				spilled.t1.TitanRipper = p348
				SaveSettings()

				if p348 then
					local v2553, v2554, v2555 = pairs(spilled.t41)

					while true do
						local v2556 = table.pack(v2553(v2554, v2555))

						if not v2556[1] then
							break
						end

						local v2557 = v2556[2]

						v2555 = v2556[1]
						v2557.lastUsed = 0
						v2557.initialDelayDone = false
					end

					resizeNapes()
					spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
						if descendant:IsA("BasePart") and descendant.Name == "Nape" then
							task.wait(0.1)
							descendant.Size = spilled.vector3
							descendant.CFrame = descendant.CFrame
						end
					end)
				elseif spilled.connection then
					spilled.connection:Disconnect()
					spilled.connection = nil
				end
			end
		})
		spilled.v523 = tostring(identifyexecutor() or "")
		spilled.v524 = ({
			Zenith = true,
			Volt = true,
			Wave = true,
			Potassium = true,
			Seliware = true,
			SirHurt = true,
			Hydrogen = "macOS",
			MacSploit = "macOS"
		})[spilled.v523]

		if spilled.v524 == "macOS" then
			spilled.lib:Notify({
				Title = "Premium Vxeze Hub",
				Content = "Paid Executor (macOS)",
				SubContent = "Executor: " .. spilled.v523,
				Duration = 5
			})
		elseif spilled.v524 then
			spilled.lib:Notify({
				Title = "Premium Vxeze Hub",
				Content = "Paid Executor (Windows)",
				SubContent = "Executor: " .. spilled.v523,
				Duration = 5
			})
		else
			spilled.lib:Notify({
				Title = "Premium Vxeze Hub",
				Content = "Free Executor (Windows/Mobile)",
				SubContent = "Executor: " .. spilled.v523,
				Duration = 5
			})
		end

		spilled.CustomScreenGui = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

		if spilled.CustomScreenGui then
			spilled.CustomScreenGui:Destroy()
		end

		spilled.ScreenGui = Instance.new("ScreenGui")
		spilled.ScreenGui.Name = "CustomScreenGui"
		spilled.ScreenGui.Parent = spilled.PlayerGui
		spilled.Frame = Instance.new("Frame")
		spilled.Frame.Name = "BorderFrame"
		spilled.Frame.Parent = spilled.ScreenGui
		spilled.Frame.Size = UDim2.new(0, 52, 0, 52)
		spilled.Frame.Position = UDim2.new(0, 50, 0, 50)
		spilled.Frame.BackgroundColor3 = Color3.new(1, 1, 1)
		spilled.Frame.BackgroundTransparency = 0
		spilled.Frame.BorderSizePixel = 2
		spilled.Frame.BorderColor3 = Color3.fromRGB(0, 255, 255)
		spilled.UICorner = Instance.new("UICorner")
		spilled.UICorner.CornerRadius = UDim.new(1, 0)
		spilled.UICorner.Parent = spilled.Frame
		spilled.ImageButton = Instance.new("ImageButton")
		spilled.ImageButton.Name = "CustomButton"
		spilled.ImageButton.Parent = spilled.Frame
		spilled.ImageButton.Size = UDim2.new(1, -4, 1, -4)
		spilled.ImageButton.Position = UDim2.new(0.5, 0, 0.5, 0)
		spilled.ImageButton.AnchorPoint = Vector2.new(0.5, 0.5)
		spilled.ImageButton.BackgroundTransparency = 1
		spilled.ImageButton.Image = "rbxassetid://91742863926517"
		spilled.UICorner2 = Instance.new("UICorner")
		spilled.UICorner2.CornerRadius = UDim.new(1, 0)
		spilled.UICorner2.Parent = spilled.ImageButton
		spilled.UIStroke = Instance.new("UIStroke")
		spilled.UIStroke.Thickness = 2
		spilled.UIStroke.Color = Color3.fromRGB(0, 255, 255)
		spilled.UIStroke.Parent = spilled.Frame
		spilled.UIStroke.Enabled = false
		spilled.v525 = false
		game:GetService("ContentProvider"):PreloadAsync({ spilled.ImageButton.Image }, function()
			spilled.v525 = true
		end)
		spilled.v526 = false
		spilled.Position = nil
		spilled.Position2 = nil
		spilled.Size = spilled.ImageButton.Size
		spilled.v527 = false
		spilled.ImageButton.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				spilled.v526 = true
				spilled.Position = input.Position
				spilled.Position2 = spilled.Frame.Position
				spilled.TweenService:Create(spilled.ImageButton, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = UDim2.new(spilled.Size.X.Scale, spilled.Size.X.Offset * 0.9, spilled.Size.Y.Scale, spilled.Size.Y.Offset * 0.9)
				}):Play()
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						spilled.v526 = false

						local t113 = {
							Size = spilled.Size
						}

						spilled.TweenService:Create(spilled.ImageButton, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t113):Play()
					end
				end)
			end
		end)
		spilled.ImageButton.InputChanged:Connect(function(input)
			if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and spilled.v526 then
				local v2559 = input.Position - spilled.Position
				local uDim2 = UDim2.new(spilled.Position2.X.Scale, spilled.Position2.X.Offset + v2559.X, spilled.Position2.Y.Scale, spilled.Position2.Y.Offset + v2559.Y)

				spilled.TweenService:Create(spilled.Frame, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
					Position = uDim2
				}):Play()
			end
		end)
		spilled.ImageButton.MouseButton1Click:Connect(function()
			spilled.v527 = not spilled.v527
			spilled.UIStroke.Enabled = spilled.v527

			if not spilled.v525 then
				return
			end

			if spilled.VirtualInputManager then
				task.defer(function()
					spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
					spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
				end)
			end
		end)
		spilled.ImageButton.MouseEnter:Connect(function()
			spilled.TweenService:Create(spilled.ImageButton, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(spilled.Size.X.Scale, spilled.Size.X.Offset * 1.1, spilled.Size.Y.Scale, spilled.Size.Y.Offset * 1.1)
			}):Play()
		end)
		spilled.ImageButton.MouseLeave:Connect(function()
			local t114 = {
				Size = spilled.Size
			}

			spilled.TweenService:Create(spilled.ImageButton, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t114):Play()
		end)
		spilled.v529 = nil
		spilled.v530 = false
		spilled.s30 = ""
		spilled.v531 = false
		formatWithCommas = function(p349)
			local v2562 = tonumber(p349)

			if not v2562 then
				return "0"
			end

			local v2563 = tostring(v2562)
			local v2564

			repeat
				v2563, v2564 = v2563:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
			until v2564 == 0

			return v2563
		end
		spilled.t44 = {
			Serum = {
				"Attack Serum",
				"Armored Serum",
				"Female Serum"
			}
		}
		getDropQuantity = function(p350)
			local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
			local Interface = PlayerGui and PlayerGui:FindFirstChild("Interface")
			local Rewards = Interface and Interface:FindFirstChild("Rewards")
			local Main = Rewards and Rewards:FindFirstChild("Main")
			local Info = Main and Main:FindFirstChild("Info")
			local Main2 = Info and Info:FindFirstChild("Main")
			local Items = Main2 and Main2:FindFirstChild("Items")
			local n45 = 0

			if Items then
				local v2573, v2574, v2575 = ipairs(spilled.t44[p350] or { p350 })
				local v2576 = table.pack(v2573(v2574, v2575))

				if not v2576[1] then
					return tostring(n45)
				end

				local v2577 = v2576[2]
				local v2578 = v2576[1]

				while true do
					local v2579, v2580, v2581 = ipairs(Items:GetChildren())

					while true do
						local v2582 = table.pack(v2579(v2580, v2581))

						if not v2582[1] then
							break
						end

						local v2583 = v2582[2]

						v2581 = v2582[1]

						if v2583.Name == v2577 then
							local v2584, v2585, v2586 = pairs(v2583:GetDescendants())

							while true do
								local v2587 = table.pack(v2584(v2585, v2586))

								if not v2587[1] then
									break
								end

								local v2588 = v2587[2]

								v2586 = v2587[1]

								if v2588:IsA("TextLabel") then
									local match = v2588.Text:match("[%d,.]+")

									if match then
										local v2590 = match:gsub(",", "")
										local v2591 = tonumber(v2590)

										if v2591 then
											n45 += v2591
										end
									end
								end
							end
						end
					end

					local v2592 = table.pack(v2573(v2574, v2578))

					if not v2592[1] then
						break
					end

					v2577 = v2592[2]
					v2578 = v2592[1]
				end
			end

			return tostring(n45)
		end
		sendMissionCompleteWebhook = function()
			local v2593 = getRetryButton()

			if not isActuallyVisible(v2593) then
				return
			end

			local Amount = getText("Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount")

			if Amount ~= "0" then
				if Amount ~= spilled.v529 then
					spilled.v529 = Amount

					local Gold = getDropQuantity("Gold")
					local xp = getDropQuantity("XP")
					local bpXp = getDropQuantity("BP_XP")
					local Gems = getDropQuantity("Gems")
					local Serum = getDropQuantity("Serum")
					local Scarf = getDropQuantity("Scarf")
					local Common_Perk = getDropQuantity("Common_Perk")
					local Rare_Perk = getDropQuantity("Rare_Perk")
					local Epic_Perk = getDropQuantity("Epic_Perk")
					local Legendary_Perk = getDropQuantity("Legendary_Perk")
					local Prestige_Scroll = getDropQuantity("Prestige_Scroll")
					local Secret_Perk = getDropQuantity("Secret_Perk")
					local Amount2 = getText("Interface.Rewards.Main.Info.Main.Stats.Damage_Dealt.Amount")
					local Amount3 = getText("Interface.Rewards.Main.Info.Main.Stats.Titans_Killed.Amount")
					local Amount4 = getText("Interface.Rewards.Main.Info.Main.Stats.Critical_Hits.Amount")
					local sentAt = os.date("%d-%b-%Y %I:%M %p")
					local t115 = {
						title = "Mission Completed! | Vxeze Hub",
						thumbnail = {
							url = "https://cdn.discordapp.com/attachments/1267902834121379851/1421078917464461352/IMG_1745.gif?ex=69467860&is=694526e0&hm=18fcc4bfff963669954d819f0e7100d023455484db51e318295df428514ddcca&"
						},
						fields = {
							{
								name = "**User:**",
								value = spilled.LocalPlayer.Name,
								inline = false
							},
							{
								name = "**Stats:**",
								value = string.format([[%s Time Taken
%s Damage Dealt
%s Titan Kills
%s Critical Hits]], Amount, formatWithCommas(Amount2:gsub(",", "")), Amount3, Amount4),
								inline = true
							},
							{
								name = "**Rewards:**",
								value = string.format("%s Gold\n%s XP\n%s Gems", formatWithCommas(Gold), formatWithCommas(xp), formatWithCommas(Gems)),
								inline = true
							},
							{
								name = "**Drops:**",
								value = string.format([[Battle Pass XP: %s
Common Perks: %s
Rare Perks: %s
Epic Perks: %s
Legendary Perks: %s
Prestige Scroll: %s]], formatWithCommas(bpXp), formatWithCommas(Common_Perk), formatWithCommas(Rare_Perk), formatWithCommas(Epic_Perk), formatWithCommas(Legendary_Perk), formatWithCommas(Prestige_Scroll)),
								inline = true
							},
							{
								name = "**Special Rewards:**",
								value = string.format("Serum: %s\nMythical Perk: %s\nScarf: %s", formatWithCommas(Serum), formatWithCommas(Secret_Perk), formatWithCommas(Scarf)),
								inline = false
							}
						},
						footer = {
							text = "Sent at: " .. sentAt
						}
					}
					local content = (tonumber(Serum) or 0) > 0

					if not content then
						content = (tonumber(Secret_Perk) or 0) > 0
					end

					if not content then
						content = (tonumber(Scarf) or 0) > 0
					end

					local t116 = {
						content = content or nil,
						embeds = { t115 }
					}

					pcall(function()
						request({
							Url = "https://discord.com/api/webhooks/1451557055918899232/89Zgwi0P6VwsN23-zTHYuF3HtYzBl0DJ-yjCjcD7Pgsy7seF3w-xsTrktD-mymmj7jwM",
							Method = "POST",
							Headers = {
								["Content-Type"] = "application/json"
							},
							Body = spilled.v10:JSONEncode(t116)
						})
					end)

					if spilled.v530 and spilled.s30 ~= "" then
						pcall(function()
							request({
								Url = spilled.s30,
								Method = "POST",
								Headers = {
									["Content-Type"] = "application/json"
								},
								Body = spilled.v10:JSONEncode(t116)
							})
						end)
					end

					return
				end
			end
		end
		task.spawn(function()
			while true do
				sendMissionCompleteWebhook()
				task.wait(1)
			end
		end)
		spilled.t2.Webhook:AddToggle("SendWebhookToggle", {
			Title = "Enable Webhook Notifications",
			Default = spilled.t1.SendWebhook or false,
			Callback = function(p351)
				spilled.v530 = p351
				spilled.t1.SendWebhook = p351
				SaveSettings()
			end
		})
		spilled.Webhook = spilled.t2.Webhook
		spilled.r122_6 = spilled.Webhook
		spilled.AddToggle4 = spilled.Webhook.AddToggle
		spilled.s31 = "DisplayUsernameToggle"
	else
		spilled.t26.Default = false
		spilled.t26.Callback = function(p352)
			spilled.v348 = p352
			spilled.t1.AutoSkipCutscene = p352
			SaveSettings()
		end
		spilled.AddToggle3(spilled.v349, spilled.s18, spilled.t26)
		spilled.v890 = false
		spilled.v891 = false
		canClick = function(p353)
			return p353 and p353.Visible and p353.AbsoluteSize.Magnitude > 10
		end
		isActuallyVisible = function(p354)
			if not p354 then
				return false
			end

			local Parent = p354

			while true do
				if not Parent then
					return p354.AbsoluteSize.Magnitude > 10
				end

				if Parent == spilled.PlayerGui then
					return p354.AbsoluteSize.Magnitude > 10
				end

				local ok, result = pcall(function()
					return Parent.Visible
				end)

				if not ok or result then
					Parent = Parent.Parent

					continue
				end

				break
			end

			return false
		end
		clickButton = function(p355)
			if not p355 then
				return false
			end

			local AbsolutePosition = p355.AbsolutePosition
			local AbsoluteSize = p355.AbsoluteSize
			local guiInset = spilled.GuiService:GetGuiInset()
			local v2620 = AbsolutePosition.X + AbsoluteSize.X / 2
			local v2621 = AbsolutePosition.Y + AbsoluteSize.Y / 2 + guiInset.Y

			spilled.VirtualInputManager:SendMouseMoveEvent(v2620, v2621, game)
			task.wait(0.05)
			spilled.VirtualInputManager:SendMouseButtonEvent(v2620, v2621, 0, true, game, 0)
			task.wait(0.05)
			spilled.VirtualInputManager:SendMouseButtonEvent(v2620, v2621, 0, false, game, 0)

			return true
		end
		task.spawn(function()
			local Chests = spilled.Interface:WaitForChild("Chests")
			local Free = Chests:WaitForChild("Free")
			local Finish = Chests:WaitForChild("Finish")

			while true do
				if spilled.v890 then
					if isActuallyVisible(Finish) then
						if canClick(Free) then
							clickButton(Free)
							task.wait(7 + math.random(0.5, 1))
						end

						if canClick(Finish) then
							clickButton(Finish)
							task.wait(2)
						end

						while isActuallyVisible(Finish) do
							task.wait(1)
						end

						continue
					end
				end

				task.wait(1)
			end
		end)
		task.spawn(function()
			local Chests = spilled.Interface:WaitForChild("Chests")
			local Premium = Chests:WaitForChild("Premium")
			local Finish = Chests:WaitForChild("Finish")

			while true do
				if spilled.v891 and isActuallyVisible(Finish) then
					if canClick(Premium) then
						clickButton(Premium)
						task.wait(7 + math.random(0.5, 1))
					end

					if canClick(Finish) then
						clickButton(Finish)
						task.wait(2)
					end

					while isActuallyVisible(Finish) do
						task.wait(1)
					end
				else
					task.wait(1)
				end
			end
		end)
		spilled.t2.Raids:AddToggle("AutoPremiumChest", {
			Title = "Start Premium Chest",
			Default = spilled.t1.AutoPremiumChest or false,
			Callback = function(p356)
				spilled.v891 = p356
				spilled.t1.AutoPremiumChest = p356
				SaveSettings()
			end
		})
		spilled.t2.Raids:AddToggle("AutoFreeChest", {
			Title = "Start Free Chest",
			Default = spilled.t1.AutoFreeChest or false,
			Callback = function(p357)
				spilled.v890 = p357
				spilled.t1.AutoFreeChest = p357
				SaveSettings()
			end
		})
		spilled.v903 = false
		findButton = function(p358, p359)
			if p358 then
				searchRecursive = function(p360)
					if p360.Name == p359 and p360:IsA("GuiButton") then
						return p360
					end

					local v2628, v2629, v2630 = pairs(p360:GetChildren())
					local v2631

					repeat
						local v2632 = table.pack(v2628(v2629, v2630))

						if not v2632[1] then
							return nil
						end

						v2630 = v2632[1]
						v2631 = searchRecursive(v2632[2])
					until v2631

					return v2631
				end

				return searchRecursive(p358)
			end

			return nil
		end
		findButtonByText = function(p361, p362)
			if p361 then
				searchRecursive = function(p363)
					if p363:IsA("GuiButton") or p363:IsA("TextButton") then
						local Text = p363:FindFirstChild("Text") or p363.Text

						if Text and string.find(string.lower(tostring(Text)), string.lower(p362)) then
							return p363
						end
					end

					local v2634, v2635, v2636 = pairs(p363:GetChildren())
					local v2637

					repeat
						local v2638 = table.pack(v2634(v2635, v2636))

						if not v2638[1] then
							return nil
						end

						v2636 = v2638[1]
						v2637 = searchRecursive(v2638[2])
					until v2637

					return v2637
				end

				return searchRecursive(p361)
			end

			return nil
		end
		task.spawn(function()
			local Interface = spilled.PlayerGui:WaitForChild("Interface", 10)

			if not Interface then
				return
			end

			local v2640
			local v2641, v2642, v2643 = pairs({
				"Customisation.Family.Buttons_2.Roll",
				"Roll",
				"RollButton"
			})
			local exitTo
			local v2645

			repeat
				local v2646 = table.pack(v2641(v2642, v2643))

				if not v2646[1] then
					exitTo = 1

					break
				end

				v2643 = v2646[1]

				local v2647 = string.split(v2646[2], ".")

				v2645 = Interface

				local v2648, v2649, v2650 = pairs(v2647)

				while true do
					local v2651 = table.pack(v2648(v2649, v2650))

					if not v2651[1] then
						break
					end

					local v2652 = v2651[2]

					v2650 = v2651[1]
					v2645 = v2645 and v2645:FindFirstChild(v2652)
				end
			until v2645

			if exitTo == 1 then
				local v2653 = findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

				if v2653 then
					while true do
						if spilled.v903 then
							if not canClick(v2653) or not isActuallyVisible(v2653) then
								task.wait(1)

								continue
							end

							clickButton(v2653)
							task.wait(0.2 + math.random(0.1, 0.3))
						else
							task.wait(1)
						end
					end
				end
			else
				local exitTo2

				repeat
					if v2645:IsA("GuiButton") then
						v2640 = v2645

						break
					end

					exitTo2 = nil

					while true do
						local v2655 = table.pack(v2641(v2642, v2643))

						if not v2655[1] then
							break
						end

						v2643 = v2655[1]

						local v2656 = string.split(v2655[2], ".")

						v2645 = Interface

						local v2657, v2658, v2659 = pairs(v2656)

						while true do
							local v2660 = table.pack(v2657(v2658, v2659))

							if not v2660[1] then
								break
							end

							local v2661 = v2660[2]

							v2659 = v2660[1]
							v2645 = v2645 and v2645:FindFirstChild(v2661)
						end

						if v2645 then
							exitTo2 = 1

							break
						end
					end
				until exitTo2 ~= 1

				v2640 = v2640 or findButton(Interface, "Roll") or findButtonByText(Interface, "roll")

				if v2640 then
					while true do
						if spilled.v903 then
							if not canClick(v2640) or not isActuallyVisible(v2640) then
								task.wait(1)

								continue
							end

							clickButton(v2640)
							task.wait(0.2 + math.random(0.1, 0.3))
						else
							task.wait(1)
						end
					end
				end
			end
		end)

		if game.PlaceId == 13379208636 then
			spilled.t2.MainMenu:AddToggle("AutoRollToggle", {
				Title = "Auto Roll",
				Default = spilled.t1.AutoRoll or false,
				Callback = function(p364)
					spilled.v903 = p364
					spilled.t1.AutoRoll = p364
					SaveSettings()
				end
			})
		end

		getgenv().selectedMap = "Shiganshina"
		getgenv().selectedDifficulty = "Hard"
		getgenv().selectedObjective = "Skirmish"
		spilled.t52 = {}
		spilled.t2.Missions:AddDropdown("MapDropdown", {
			Title = "Select Map",
			Values = {
				"Shiganshina",
				"Trost",
				"Outskirts",
				"Giant Forest",
				"Utgard",
				"Loading Docks",
				"Stohess"
			},
			Multi = false,
			Default = spilled.t1.SelectedMap or "Shiganshina",
			Callback = function(p365)
				getgenv().selectedMap = p365
				spilled.t1.SelectedMap = p365
				SaveSettings()
			end
		})
		spilled.t2.Missions:AddDropdown("DifficultyDropdown", {
			Title = "Select Difficulty",
			Values = {
				"Easy",
				"Normal",
				"Hard",
				"Severe",
				"Aberrant"
			},
			Multi = false,
			Default = spilled.t1.SelectedDifficulty or "Hard",
			Callback = function(p366)
				getgenv().selectedDifficulty = p366
				spilled.t1.SelectedDifficulty = p366
				SaveSettings()
			end
		})
		spilled.t2.Missions:AddDropdown("ObjectiveDropdown", {
			Title = "Select Objective",
			Values = {
				"Skirmish",
				"Breach",
				"Protect",
				"Escort",
				"Defend",
				"Stall",
				"Guard",
				"Random"
			},
			Multi = false,
			Default = spilled.t1.SelectedObjective or "Skirmish",
			Callback = function(p367)
				getgenv().selectedObjective = p367
				spilled.t1.SelectedObjective = p367
				SaveSettings()
			end
		})
		spilled.t53 = {
			"No Perks",
			"No Skills",
			"No Talents",
			"Nightmare",
			"Oddball",
			"Injury Prone",
			"Chronic Injuries",
			"Fog",
			"Glass Cannon",
			"Time Trial",
			"Boring",
			"Simple"
		}
		spilled.t2.Missions:AddDropdown("ModifierDropdown", {
			Title = "Modifiers",
			Description = "Select mission modifiers",
			Values = spilled.t53,
			Multi = true,
			Default = spilled.t1.SelectedModifiers or {},
			Callback = function(p368)
				local v2662, v2663, v2664 = ipairs(spilled.t53)

				while true do
					local v2665 = table.pack(v2662(v2663, v2664))

					if not v2665[1] then
						break
					end

					local v2666 = v2665[2]

					v2664 = v2665[1]

					if v2666 ~= "None" then
						spilled.t52[v2666] = false
					end
				end

				if table.find(p368, "None") then
					spilled.t52 = {}
					spilled.t1.SelectedModifiers = {}
					SaveSettings()

					if spilled.v19 then
						spilled.lib:Notify({
							Title = "Modifiers Updated",
							Content = "Selected: None",
							Duration = 3
						})
					end

					return
				end

				local v2667, v2668, v2669 = ipairs(p368)

				while true do
					local v2670 = table.pack(v2667(v2668, v2669))

					if not v2670[1] then
						break
					end

					local v2671 = v2670[2]

					v2669 = v2670[1]
					spilled.t52[v2671] = true
				end

				spilled.t1.SelectedModifiers = p368
				SaveSettings()

				if spilled.v19 then
					spilled.lib:Notify({
						Title = "Modifiers Updated",
						Content = "Selected: " .. table.concat(p368, ", "),
						Duration = 3
					})
				end
			end
		})
		spilled.t2.Missions:AddButton({
			Title = "Start Mission (Lobby)",
			Callback = function()
				if not spilled.ReplicatedStorage:FindFirstChild("Missions") then
					return
				end

				spilled.GET:InvokeServer("Missions", "Open")
				task.wait(1.5)

				local t117 = {}
				local v2673, v2674, v2675 = ipairs(spilled.t53)
				local v2676 = v2673
				local v2677 = v2674
				local v2678 = v2675

				while true do
					local v2679 = table.pack(v2676(v2677, v2678))

					if not v2679[1] then
						break
					end

					local v2680 = v2679[2]

					v2678 = v2679[1]

					if spilled.t52[v2680] then
						table.insert(t117, v2680)
					end
				end

				spilled.v11:FireServer("S_Missions", "Create", {
					Name = getgenv().selectedMap,
					Difficulty = getgenv().selectedDifficulty,
					Type = "Missions",
					Objective = getgenv().selectedObjective
				})

				local v2681 = false
				local n46 = 0
				local v2683

				while n46 < 10 do
					local v2684, v2685, v2686 = pairs(spilled.ReplicatedStorage.Missions:GetChildren())

					while true do
						local v2687 = table.pack(v2684(v2685, v2686))

						if not v2687[1] then
							break
						end

						local v2688 = v2687[2]

						v2686 = v2687[1]

						local Leader = v2688:FindFirstChild("Leader")

						if Leader and Leader.Value == spilled.LocalPlayer.Name then
							v2683 = v2688
							v2681 = true

							break
						end
					end

					if v2681 then
						break
					end

					task.wait(1)
					n46 += 1
				end

				if v2681 and v2683 then
					local v2690, v2691, v2692 = ipairs(t117)
					local v2693 = table.pack(v2690(v2691, v2692))

					if not v2693[1] then
						task.wait(1)
						spilled.v11:FireServer("S_Missions", "Start")

						return
					end

					local v2694 = v2693[1]

					spilled.GET:InvokeServer("S_Missions", "Modify", v2693[2])

					local task_ = task

					while true do
						task_.wait(0.1)

						local v2696 = table.pack(v2690(v2691, v2694))

						if not v2696[1] then
							break
						end

						v2694 = v2696[1]
						spilled.GET:InvokeServer("S_Missions", "Modify", v2696[2])
						task_ = task
					end

					task.wait(1)
					spilled.v11:FireServer("S_Missions", "Start")
				end
			end
		})
		spilled.v819 = false
		spilled.v820 = false
		countAliveTitans = function()
			local Titans2 = workspace:FindFirstChild("Titans")

			if not Titans2 then
				return 0
			end

			local n47 = 0
			local v2699, v2700, v2701 = ipairs(Titans2:GetChildren())

			while true do
				local v2702 = table.pack(v2699(v2700, v2701))

				if not v2702[1] then
					break
				end

				v2701 = v2702[1]

				local Humanoid = (v2702[2]):FindFirstChild("Humanoid")

				if Humanoid and Humanoid.Health > 0 then
					n47 += 1
				end
			end

			return n47
		end
		enableAutoFeatures = function()
			if not spilled.v18 then
				spilled.v18 = true
				spilled.s1 = "Gliding"
				task.spawn(killFromAbove)
			end

			spilled.v20 = true

			if spilled.Gradient then
				spilled.v820 = true
				task.spawn(improvedAutoReload)
			end
		end
		disableAutoFeatures = function()
			spilled.v18 = false
			spilled.v20 = false
			spilled.v820 = false
		end
		autoCompleteMissionLoop = function()
			while spilled.v819 do
				if countAliveTitans() == 0 then
					if spilled.v19 then
						spilled.lib:Notify({
							Title = "Mission Automation",
							Content = "All titans eliminated!",
							Duration = 3
						})
					end

					disableAutoFeatures()

					break
				end

				enableAutoFeatures()
				task.wait(math.random(120, 180) / 100)
			end
		end
		spilled.t2.Missions:AddToggle("AutoCompleteMission", {
			Title = "Start Complete Mission",
			Default = spilled.t1.AutoCompleteMission or false,
			Callback = function(p369)
				spilled.v819 = p369
				spilled.t1.AutoCompleteMission = p369
				SaveSettings()

				if p369 then
					spilled.lib:Notify({
						Title = "Warning",
						Content = "Mission automation may attract attention. Use wisely.",
						Duration = 5
					})
					task.spawn(autoCompleteMissionLoop)
				else
					disableAutoFeatures()
				end
			end
		})
		improvedAutoReload = function()
			while spilled.v820 do
				task.wait(0.5)

				if spilled.Gradient then
					if spilled.Gradient.Offset.X <= -0.15 then
						pcall(function()
							spilled.GET:InvokeServer("Blades", "Reload")
						end)
						task.wait(1)
					end
				end
			end
		end
		handleAutoReloadToggle = function(p370)
			if not spilled.Gradient then
				return
			end

			spilled.v820 = p370
			spilled.t1.AutoReload = p370
			SaveSettings()

			if p370 then
				task.spawn(improvedAutoReload)
			end
		end
		spilled.t2.Automation:AddToggle("AutoReload", {
			Title = "Reload Blades",
			Default = spilled.t1.AutoReload or false,
			Callback = handleAutoReloadToggle
		})
		spilled.ok4, spilled.result4 = pcall(function()
			return spilled.ReplicatedStorage:WaitForChild("Modules", 5):WaitForChild("Storage", 5):WaitForChild("Skill", 5)
		end)

		if spilled.ok4 and spilled.result4 then
			spilled.r95_3 = require(spilled.result4)
		else
			spilled.r95_3 = {}
		end

		spilled.v825 = false
		spilled.t58 = {
			["14"] = {
				lastUsed = 0,
				initialDelay = 0
			},
			["23"] = {
				lastUsed = 0,
				initialDelay = 0.4
			}
		}
		spilled.r98, spilled.r99, spilled.r100 = pairs(spilled.t58)

		while true do
			local v2704 = table.pack(spilled.r98(spilled.r99, spilled.r100))

			if not v2704[1] then
				break
			end

			spilled.v830 = v2704[1]
			spilled.v831 = v2704[2]
			spilled.r100 = v2704[1]
			task.spawn(function()
				task.wait(spilled.v831.initialDelay)

				while true do
					task.wait(0.1)

					if spilled.v825 then
						local now = tick()
						local v2706 = typeof(spilled.r95_3) == "table"

						if v2706 then
							v2706 = spilled.r95_3[spilled.v830]

							if v2706 and v2706.Cooldown then
								if not (v2706.Cooldown <= now - spilled.v831.lastUsed) then
									continue
								end

								if pcall(function()
									spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
								end) then
									spilled.v831.lastUsed = tick()
								end
							end

							continue
						end

						if v2706 and v2706.Cooldown then
							if not (v2706.Cooldown <= now - spilled.v831.lastUsed) then
								continue
							end

							if pcall(function()
								spilled.GET:InvokeServer("S_Skills", "Usage", spilled.v830, false)
							end) then
								spilled.v831.lastUsed = tick()
							end
						end
					end
				end
			end)
		end

		spilled.t2.Combat:AddToggle("TitanRipper", {
			Title = "Titan Ripper",
			Default = spilled.t1.TitanRipper or false,
			Callback = function(p371)
				spilled.v825 = p371
				spilled.t1.TitanRipper = p371
				SaveSettings()

				if p371 then
					local v2707, v2708, v2709 = pairs(spilled.t58)

					while true do
						local v2710 = table.pack(v2707(v2708, v2709))

						if not v2710[1] then
							break
						end

						local v2711 = v2710[2]

						v2709 = v2710[1]
						v2711.lastUsed = 0
						v2711.initialDelayDone = false
					end

					resizeNapes()
					spilled.connection = workspace.DescendantAdded:Connect(function(descendant)
						if descendant:IsA("BasePart") and descendant.Name == "Nape" then
							task.wait(0.1)
							descendant.Size = spilled.vector3
							descendant.CFrame = descendant.CFrame
						end
					end)
				elseif spilled.connection then
					spilled.connection:Disconnect()
					spilled.connection = nil
				end
			end
		})
		spilled.v839 = tostring(identifyexecutor() or "")
		spilled.v840 = ({
			Zenith = true,
			Volt = true,
			Wave = true,
			Potassium = true,
			Seliware = true,
			SirHurt = true,
			Hydrogen = "macOS",
			MacSploit = "macOS"
		})[spilled.v839]

		if spilled.v840 == "macOS" then
			spilled.lib:Notify({
				Title = "Premium Vxeze Hub",
				Content = "Paid Executor (macOS)",
				SubContent = "Executor: " .. spilled.v839,
				Duration = 5
			})
			spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

			if spilled.CustomScreenGui2 then
				spilled.CustomScreenGui2:Destroy()
			end

			spilled.ScreenGui2 = Instance.new("ScreenGui")
			spilled.ScreenGui2.Name = "CustomScreenGui"
			spilled.ScreenGui2.Parent = spilled.PlayerGui
		elseif spilled.v840 then
			spilled.lib:Notify({
				Title = "Premium Vxeze Hub",
				Content = "Paid Executor (Windows)",
				SubContent = "Executor: " .. spilled.v839,
				Duration = 5
			})
			spilled.CustomScreenGui2 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

			if spilled.CustomScreenGui2 then
				spilled.CustomScreenGui2:Destroy()
			end

			spilled.ScreenGui2 = Instance.new("ScreenGui")
			spilled.ScreenGui2.Name = "CustomScreenGui"
			spilled.ScreenGui2.Parent = spilled.PlayerGui
		else
			spilled.lib:Notify({
				Title = "Premium Vxeze Hub",
				Content = "Free Executor (Windows/Mobile)",
				SubContent = "Executor: " .. spilled.v839,
				Duration = 5
			})
			spilled.CustomScreenGui3 = spilled.PlayerGui:FindFirstChild("CustomScreenGui")

			if spilled.CustomScreenGui3 then
				spilled.CustomScreenGui3:Destroy()
			end

			spilled.ScreenGui2 = Instance.new("ScreenGui")
			spilled.ScreenGui2.Name = "CustomScreenGui"
			spilled.ScreenGui2.Parent = spilled.PlayerGui
		end

		spilled.Frame2 = Instance.new("Frame")
		spilled.Frame2.Name = "BorderFrame"
		spilled.Frame2.Parent = spilled.ScreenGui2
		spilled.Frame2.Size = UDim2.new(0, 52, 0, 52)
		spilled.Frame2.Position = UDim2.new(0, 50, 0, 50)
		spilled.Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
		spilled.Frame2.BackgroundTransparency = 0
		spilled.Frame2.BorderSizePixel = 2
		spilled.Frame2.BorderColor3 = Color3.fromRGB(0, 255, 255)
		spilled.UICorner3 = Instance.new("UICorner")
		spilled.UICorner3.CornerRadius = UDim.new(1, 0)
		spilled.UICorner3.Parent = spilled.Frame2
		spilled.ImageButton2 = Instance.new("ImageButton")
		spilled.ImageButton2.Name = "CustomButton"
		spilled.ImageButton2.Parent = spilled.Frame2
		spilled.ImageButton2.Size = UDim2.new(1, -4, 1, -4)
		spilled.ImageButton2.Position = UDim2.new(0.5, 0, 0.5, 0)
		spilled.ImageButton2.AnchorPoint = Vector2.new(0.5, 0.5)
		spilled.ImageButton2.BackgroundTransparency = 1
		spilled.ImageButton2.Image = "rbxassetid://91742863926517"
		spilled.UICorner4 = Instance.new("UICorner")
		spilled.UICorner4.CornerRadius = UDim.new(1, 0)
		spilled.UICorner4.Parent = spilled.ImageButton2
		spilled.UIStroke2 = Instance.new("UIStroke")
		spilled.UIStroke2.Thickness = 2
		spilled.UIStroke2.Color = Color3.fromRGB(0, 255, 255)
		spilled.UIStroke2.Parent = spilled.Frame2
		spilled.UIStroke2.Enabled = false
		spilled.v841 = false
		game:GetService("ContentProvider"):PreloadAsync({ spilled.ImageButton2.Image }, function()
			spilled.v841 = true
		end)
		spilled.v842 = false
		spilled.Position3 = nil
		spilled.Position4 = nil
		spilled.Size2 = spilled.ImageButton2.Size
		spilled.v843 = false
		spilled.ImageButton2.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				spilled.v842 = true
				spilled.Position3 = input.Position
				spilled.Position4 = spilled.Frame2.Position
				spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 0.9, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 0.9)
				}):Play()
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						spilled.v842 = false

						local t118 = {
							Size = spilled.Size2
						}

						spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t118):Play()
					end
				end)
			end
		end)
		spilled.ImageButton2.InputChanged:Connect(function(input)
			if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and spilled.v842 then
				local v2713 = input.Position - spilled.Position3
				local uDim2 = UDim2.new(spilled.Position4.X.Scale, spilled.Position4.X.Offset + v2713.X, spilled.Position4.Y.Scale, spilled.Position4.Y.Offset + v2713.Y)

				spilled.TweenService:Create(spilled.Frame2, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
					Position = uDim2
				}):Play()
			end
		end)
		spilled.ImageButton2.MouseButton1Click:Connect(function()
			spilled.v843 = not spilled.v843
			spilled.UIStroke2.Enabled = spilled.v843

			if not spilled.v841 then
				return
			end

			if spilled.VirtualInputManager then
				task.defer(function()
					spilled.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
					spilled.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
				end)
			end
		end)
		spilled.ImageButton2.MouseEnter:Connect(function()
			spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(spilled.Size2.X.Scale, spilled.Size2.X.Offset * 1.1, spilled.Size2.Y.Scale, spilled.Size2.Y.Offset * 1.1)
			}):Play()
		end)
		spilled.ImageButton2.MouseLeave:Connect(function()
			local t119 = {
				Size = spilled.Size2
			}

			spilled.TweenService:Create(spilled.ImageButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), t119):Play()
		end)
		spilled.v845 = nil
		spilled.v846 = false
		spilled.s30 = ""
		spilled.v531 = false
		formatWithCommas = function(p372)
			local v2716 = tonumber(p372)

			if not v2716 then
				return "0"
			end

			local v2717 = tostring(v2716)
			local v2718

			repeat
				v2717, v2718 = v2717:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
			until v2718 == 0

			return v2717
		end
		spilled.t62 = {
			Serum = {
				"Attack Serum",
				"Armored Serum",
				"Female Serum"
			}
		}
		getDropQuantity = function(p373)
			local PlayerGui = spilled.LocalPlayer:FindFirstChild("PlayerGui")
			local Interface = PlayerGui and PlayerGui:FindFirstChild("Interface")
			local Rewards = Interface and Interface:FindFirstChild("Rewards")
			local Main = Rewards and Rewards:FindFirstChild("Main")
			local Info = Main and Main:FindFirstChild("Info")
			local Main2 = Info and Info:FindFirstChild("Main")
			local Items = Main2 and Main2:FindFirstChild("Items")
			local n48 = 0

			if Items then
				local v2727, v2728, v2729 = ipairs(spilled.t62[p373] or { p373 })
				local v2730 = table.pack(v2727(v2728, v2729))

				if not v2730[1] then
					return tostring(n48)
				end

				local v2731 = v2730[2]
				local v2732 = v2730[1]

				while true do
					local v2733, v2734, v2735 = ipairs(Items:GetChildren())

					while true do
						local v2736 = table.pack(v2733(v2734, v2735))

						if not v2736[1] then
							break
						end

						local v2737 = v2736[2]

						v2735 = v2736[1]

						if v2737.Name == v2731 then
							local v2738, v2739, v2740 = pairs(v2737:GetDescendants())

							while true do
								local v2741 = table.pack(v2738(v2739, v2740))

								if not v2741[1] then
									break
								end

								local v2742 = v2741[2]

								v2740 = v2741[1]

								if v2742:IsA("TextLabel") then
									local match = v2742.Text:match("[%d,.]+")

									if match then
										local v2744 = match:gsub(",", "")
										local v2745 = tonumber(v2744)

										if v2745 then
											n48 += v2745
										end
									end
								end
							end
						end
					end

					local v2746 = table.pack(v2727(v2728, v2732))

					if not v2746[1] then
						break
					end

					v2731 = v2746[2]
					v2732 = v2746[1]
				end
			end

			return tostring(n48)
		end
		sendMissionCompleteWebhook = function()
			local v2747 = getRetryButton()

			if not isActuallyVisible(v2747) then
				return
			end

			local Amount = getText("Interface.Rewards.Main.Info.Main.Stats.Time_Taken.Amount")

			if Amount ~= "0" then
				if Amount ~= spilled.v845 then
					spilled.v845 = Amount

					local Gold = getDropQuantity("Gold")
					local xp = getDropQuantity("XP")
					local bpXp = getDropQuantity("BP_XP")
					local Gems = getDropQuantity("Gems")
					local Serum = getDropQuantity("Serum")
					local Scarf = getDropQuantity("Scarf")
					local Common_Perk = getDropQuantity("Common_Perk")
					local Rare_Perk = getDropQuantity("Rare_Perk")
					local Epic_Perk = getDropQuantity("Epic_Perk")
					local Legendary_Perk = getDropQuantity("Legendary_Perk")
					local Prestige_Scroll = getDropQuantity("Prestige_Scroll")
					local Secret_Perk = getDropQuantity("Secret_Perk")
					local Amount2 = getText("Interface.Rewards.Main.Info.Main.Stats.Damage_Dealt.Amount")
					local Amount3 = getText("Interface.Rewards.Main.Info.Main.Stats.Titans_Killed.Amount")
					local Amount4 = getText("Interface.Rewards.Main.Info.Main.Stats.Critical_Hits.Amount")
					local sentAt = os.date("%d-%b-%Y %I:%M %p")
					local t120 = {
						title = "Mission Completed! | Vxeze Hub",
						thumbnail = {
							url = "https://cdn.discordapp.com/attachments/1267902834121379851/1421078917464461352/IMG_1745.gif?ex=69467860&is=694526e0&hm=18fcc4bfff963669954d819f0e7100d023455484db51e318295df428514ddcca&"
						},
						fields = {
							{
								name = "**User:**",
								value = spilled.LocalPlayer.Name,
								inline = false
							},
							{
								name = "**Stats:**",
								value = string.format([[%s Time Taken
%s Damage Dealt
%s Titan Kills
%s Critical Hits]], Amount, formatWithCommas(Amount2:gsub(",", "")), Amount3, Amount4),
								inline = true
							},
							{
								name = "**Rewards:**",
								value = string.format("%s Gold\n%s XP\n%s Gems", formatWithCommas(Gold), formatWithCommas(xp), formatWithCommas(Gems)),
								inline = true
							},
							{
								name = "**Drops:**",
								value = string.format([[Battle Pass XP: %s
Common Perks: %s
Rare Perks: %s
Epic Perks: %s
Legendary Perks: %s
Prestige Scroll: %s]], formatWithCommas(bpXp), formatWithCommas(Common_Perk), formatWithCommas(Rare_Perk), formatWithCommas(Epic_Perk), formatWithCommas(Legendary_Perk), formatWithCommas(Prestige_Scroll)),
								inline = true
							},
							{
								name = "**Special Rewards:**",
								value = string.format("Serum: %s\nMythical Perk: %s\nScarf: %s", formatWithCommas(Serum), formatWithCommas(Secret_Perk), formatWithCommas(Scarf)),
								inline = false
							}
						},
						footer = {
							text = "Sent at: " .. sentAt
						}
					}
					local content = (tonumber(Serum) or 0) > 0

					if not content then
						content = (tonumber(Secret_Perk) or 0) > 0
					end

					if not content then
						content = (tonumber(Scarf) or 0) > 0
					end

					local t121 = {
						content = content or nil,
						embeds = { t120 }
					}

					pcall(function()
						request({
							Url = "https://discord.com/api/webhooks/1451557055918899232/89Zgwi0P6VwsN23-zTHYuF3HtYzBl0DJ-yjCjcD7Pgsy7seF3w-xsTrktD-mymmj7jwM",
							Method = "POST",
							Headers = {
								["Content-Type"] = "application/json"
							},
							Body = spilled.v10:JSONEncode(t121)
						})
					end)

					if spilled.v846 and spilled.s30 ~= "" then
						pcall(function()
							request({
								Url = spilled.s30,
								Method = "POST",
								Headers = {
									["Content-Type"] = "application/json"
								},
								Body = spilled.v10:JSONEncode(t121)
							})
						end)
					end

					return
				end
			end
		end
		task.spawn(function()
			while true do
				sendMissionCompleteWebhook()
				task.wait(1)
			end
		end)
		spilled.t2.Webhook:AddToggle("SendWebhookToggle", {
			Title = "Enable Webhook Notifications",
			Default = spilled.t1.SendWebhook or false,
			Callback = function(p374)
				spilled.v846 = p374
				spilled.t1.SendWebhook = p374
				SaveSettings()
			end
		})
		spilled.Webhook3 = spilled.t2.Webhook
		spilled.r122_6 = spilled.Webhook3
		spilled.AddToggle4 = spilled.Webhook3.AddToggle
		spilled.s31 = "DisplayUsernameToggle"
	end
end

spilled.AddToggle4(spilled.r122_6, spilled.s31, {
	Title = "Display Username",
	Default = spilled.t1.DisplayUsername or false,
	Callback = function(p375)
		spilled.v531 = p375
		spilled.t1.DisplayUsername = p375
		SaveSettings()
	end
})
spilled.t2.Webhook:AddInput("WebhookInput", {
	Title = "Webhook URL",
	Placeholder = "https://discord.com/api/webhooks/...",
	Finished = true,
	Callback = function(p376)
		spilled.s30 = p376
		spilled.t1.WebhookURL = p376
		SaveSettings()
	end
})
spilled.t2.Utilities:AddButton({
	Title = "Reset Settings",
	Callback = function()
		ResetSettings()
		spilled.lib:Notify({
			Title = "Settings Reset",
			Content = "All settings have been reset to default.",
			Duration = 5
		})
	end
})
