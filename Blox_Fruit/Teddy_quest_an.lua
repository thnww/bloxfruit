--// tl - thn
if getgenv().SecretQuestsHub and typeof(getgenv().SecretQuestsHub.Destroy) == "function" then
	pcall(function()
		getgenv().SecretQuestsHub:Destroy()
	end)
end
while true do
	task.wait()
	if game:IsLoaded() and game:GetService("Players").LocalPlayer then
		break
	end
end
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local ProximityPromptService = game:GetService("ProximityPromptService")
local function firePrompt(prompt)
	if not prompt or not prompt:IsA("ProximityPrompt") or not prompt.Enabled then
		return
	end
	pcall(function()
		prompt.HoldDuration = 0
		if fireproximityprompt then
			fireproximityprompt(prompt, 0)
			fireproximityprompt(prompt)
		end
	end)
end
local function setHoldDuration(descendant)
	if descendant:IsA("ProximityPrompt") then
		pcall(function()
			descendant.HoldDuration = 0
			descendant:GetPropertyChangedSignal("HoldDuration"):Connect(function()
				if descendant.HoldDuration > 0 then
					descendant.HoldDuration = 0
				end
			end)
		end)
	end
end
for _, descendant in ipairs(workspace.GetDescendants(workspace)) do
	setHoldDuration(descendant)
end
workspace.DescendantAdded:Connect(setHoldDuration)
ProximityPromptService.PromptShown:Connect(function(prompt)
	firePrompt(prompt)
end)
ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt)
	firePrompt(prompt)
end)
task.spawn(function()
	while true do
		local character = localPlayer.Character
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
		if humanoidRootPart then
			for _, prompt in ipairs(workspace:GetDescendants()) do
				if not prompt:IsA("ProximityPrompt") or not prompt.Enabled then
					continue
				end
				local parent = prompt.Parent
				local position = parent:IsA("BasePart") and parent.Position or parent:IsA("Attachment") and parent.WorldPosition or nil
				if position and ((position - humanoidRootPart.Position).Magnitude <= (prompt.MaxActivationDistance or 10) + 3) then
					firePrompt(prompt)
				end
			end
		end
		task.wait(0.3)
	end
end)
localPlayer.Idled:Connect(function()
	pcall(function()
		VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
		task.wait(1)
		VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
	end)
end)
local function invokeCommF_()
	local team = getgenv().Team or "Pirates"
	if not localPlayer.Team then
		pcall(function()
			ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam", team)
		end)
	end
end
invokeCommF_()
local samePlaceId = game.PlaceId == 2753915549 or game.PlaceId == 85211729168715
local function getCharacter()
	return localPlayer.Character
end
local function getHumanoidRootPart()
	local character = localPlayer.Character
	return character and (character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart)
end
local function getHumanoid()
	local character = localPlayer.Character
	return character and character:FindFirstChildOfClass("Humanoid")
end
local function isAlive()
	local humanoid = getHumanoid()
	local humanoidRootPart = getHumanoidRootPart()
	return humanoid and humanoidRootPart and humanoid.Health > 0
end
local function isAlive2(character)
	if not character or not character.Parent then
		return false
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
	return humanoid and humanoidRootPart and humanoid.Health > 0
end
local function handlePart(part)
	if part and part:IsA("BasePart") then
		part.Velocity = Vector3.zero
		part.RotVelocity = Vector3.zero
		part.AssemblyLinearVelocity = Vector3.zero
		part.AssemblyAngularVelocity = Vector3.zero
	end
end
local connection = nil
local function disconnectAll(enabled)
	if enabled then
		if not connection then
			connection = RunService.Stepped:Connect(function()
				local character = localPlayer.Character
				if character then
					for _, descendant in ipairs(character:GetDescendants()) do
						if descendant:IsA("BasePart") and descendant.CanCollide then
							descendant.CanCollide = false
						end
					end
				end
			end)
		end
	elseif connection then
		connection:Disconnect()
		connection = nil
	end
end
local part = Instance.new("Part")
part.Size = Vector3.new(1, 1, 1)
part.Transparency = 1
part.CanCollide = false
part.Anchored = true
part.Parent = workspace
local function setDesc() end
_G.TweenSpeed = _G.TweenSpeed or 160
_G.currentTweenID = 0
local active = false
local condition = nil
local function setAssemblyLinearVelocity()
	active = false
	_G.currentTweenID = (_G.currentTweenID or 0) + 1
	if condition then
		pcall(function()
			condition:Cancel()
		end)
		condition = nil
	end
	pcall(function()
		local part2 = getHumanoidRootPart()
		if part2 then
			local bodyClip = part2:FindFirstChild("BodyClip")
			if bodyClip then
				bodyClip:Destroy()
			end
			part2.AssemblyLinearVelocity = Vector3.zero
			part2.AssemblyAngularVelocity = Vector3.zero
		end
	end)
	pcall(function()
		if part and part.Parent then
			part.CFrame = CFrame.new(0, -5000, 0)
		end
	end)
	disconnectAll(false)
end
local function createBodyVelocity(cFrame, amount, amount2)
	if typeof(cFrame) == "Vector3" then
		cFrame = CFrame.new(cFrame)
	end
	if not (cFrame) then
		return false
	end
	local amount4 = 5
	local tweenSpeed = _G.TweenSpeed or 160
	local amount3 = nil
	if type(amount) == "number" then
		if amount <= 50 then
			amount4 = math.clamp(amount, 1, 50)
			if not (type(amount2) ~= "number" or not (amount2 > 50)) then
				tweenSpeed = amount2
			elseif type(amount2) == "function" then
				amount3 = amount2
			end
		else
			tweenSpeed = amount
			if type(amount2) == "number" and amount2 <= 50 then
				amount4 = math.clamp(amount2, 1, 50)
			end
		end
	elseif type(amount) == "function" then
		amount3 = amount
		if type(amount2) == "number" then
			if amount2 <= 50 then
				amount4 = math.clamp(amount2, 1, 50)
			else
				tweenSpeed = amount2
			end
		end
	end
	local parent = getHumanoidRootPart()
	if not parent or not isAlive() then
		return false
	end
	local position = cFrame.Position
	if (parent.Position - position).Magnitude <= amount4 then
		part.CFrame = cFrame
		parent.CFrame = cFrame
		handlePart(parent)
		return true
	end
	_G.currentTweenID = (_G.currentTweenID or 0) + 1
	local currentTweenID = _G.currentTweenID
	active = true
	disconnectAll(true)
	local bodyClip = parent:FindFirstChild("BodyClip")
	if not bodyClip then
		bodyClip = Instance.new("BodyVelocity")
		bodyClip.Name = "BodyClip"
		bodyClip.MaxForce = Vector3.new(100000, 100000, 100000)
		bodyClip.Velocity = Vector3.zero
		bodyClip.Parent = parent
	end
	local position2 = parent.Position
	local lastTime = tick()
	local lastTime2 = tick()
	local count = 0
	local skip = false
	local humanoidRootPart
	while true do
		if not active or not isAlive() then
			skip = true
			break
		end
		if _G.currentTweenID ~= currentTweenID then
			return false
		end
		if not (_G.AutoHiddenEvents) then
			skip = true
			break
		end
		humanoidRootPart = getHumanoidRootPart()
		if not (humanoidRootPart) then
			return false
		end
		if amount3 then
			local amountResult = amount3()
			if amountResult then
				cFrame = typeof(amountResult) == "Vector3" and CFrame.new(amountResult) or amountResult
				position = cFrame.Position
			end
		end
		local magnitude = (humanoidRootPart.Position - position).Magnitude
		if magnitude <= amount4 then
			break
		end
		if tick() - lastTime2 >= 0.8 then
			lastTime2 = tick()
			task.spawn(function()
				pcall(function()
					if setDesc then
						setDesc()
					end
				end)
			end)
		end
		if tick() - lastTime >= 3.5 then
			if (humanoidRootPart.Position - position2).Magnitude < 2 then
				count += 1
				humanoidRootPart.CFrame = humanoidRootPart.CFrame + Vector3.new(0, 15, 0)
				handlePart(humanoidRootPart)
				if count >= 3 then
					skip = true
					break
				end
			else
				count = 0
			end
			position2 = humanoidRootPart.Position
			lastTime = tick()
		end
		local vector = position
		if magnitude > 80 and position.Y < 60 then
			vector = Vector3.new(position.X, 60, position.Z)
		end
		local direction = (vector - humanoidRootPart.Position).Unit * math.min(tweenSpeed * math.min(task.wait(), 0.05), magnitude)
		local cframe = CFrame.new(humanoidRootPart.Position + direction)
		part.CFrame = cframe
		humanoidRootPart.CFrame = cframe
		handlePart(humanoidRootPart)
	end
	if not skip then
		part.CFrame = cFrame
		humanoidRootPart.CFrame = cFrame
		handlePart(humanoidRootPart)
		if not (not bodyClip or not bodyClip.Parent) then
			bodyClip.Velocity = Vector3.zero
		end
		return true
	end
	if bodyClip and bodyClip.Parent then
		bodyClip.Velocity = Vector3.zero
	end
	if not active or not _G.AutoHiddenEvents then
		if not (not bodyClip or not bodyClip.Parent) then
			pcall(function()
				bodyClip:Destroy()
			end)
		end
		return false
	end
	local part2 = getHumanoidRootPart()
	local hasPart = part2 ~= nil
	if hasPart then
		return (part2.Position - position).Magnitude <= amount4 + 5
	end
	return hasPart
end
local function equipTool(text)
	local selectWeapon = text or _G.SelectWeapon or "Melee"
	local character = localPlayer.Character
	if character then
		local tool = character:FindFirstChildOfClass("Tool")
		if not tool or tool.ToolTip ~= selectWeapon and (selectWeapon ~= "Melee" or tool.ToolTip ~= "Melee" and tool.ToolTip ~= "Combat") and (selectWeapon ~= "Sword" or tool.ToolTip ~= "Sword") then
			local backpack = localPlayer:FindFirstChild("Backpack")
			if backpack then
				for _, child in ipairs(backpack:GetChildren()) do
					if child:IsA("Tool") and (child.ToolTip == selectWeapon or selectWeapon == "Melee" and (child.ToolTip == "Melee" or child.ToolTip == "Combat") or selectWeapon == "Sword" and child.ToolTip == "Sword") then
						local humanoid = getHumanoid()
						if humanoid then
							humanoid:EquipTool(child)
							break
						end
					end
				end
			end
		end
	end
end
_G.BringMobEnabled = true
_G.FarmDistance = 35
local lastTime = 0
local function teleportTo(character, value)
	if _G.BringMobEnabled then
		if tick() - lastTime < 0.2 then
			return
		end
		lastTime = tick()
		if isAlive2(character) then
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
			if humanoidRootPart then
				local position = humanoidRootPart.Position
				local amount = value or 250
				local enemies = workspace:FindFirstChild("Enemies")
				if enemies then
					for _, enemy in ipairs(enemies:GetChildren()) do
						if enemy ~= character and isAlive2(enemy) and enemy.Name == character.Name then
							local humanoidRootPart2 = enemy:FindFirstChild("HumanoidRootPart") or enemy.PrimaryPart
							if humanoidRootPart2 and (humanoidRootPart2.Position - position).Magnitude <= amount then
								humanoidRootPart2.CFrame = humanoidRootPart.CFrame
								handlePart(humanoidRootPart2)
								for _, descendant in ipairs(enemy:GetDescendants()) do
									if descendant:IsA("BasePart") and descendant.CanCollide then
										descendant.CanCollide = false
									end
								end
							end
						end
					end
				end
			end
		end
	end
end
local function fireRegisterAttack(character, value, enabled, other)
	if not character or not character.Parent then
		return
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
	if not humanoid or not humanoidRootPart or humanoid.Health <= 0 then
		return
	end
	local farmDistance = other or _G.FarmDistance or 35
	local amount = value or 60
	local startTime = tick()
	local Net = nil
	local RegisterAttack = nil
	local reRegisterHit = nil
	pcall(function()
		Net = require(ReplicatedStorage.Modules.Net)
		RegisterAttack = Net:RemoteEvent("RegisterAttack")
		reRegisterHit = Net:FindFirstChild("RE/RegisterHit") or ReplicatedStorage.Modules.Net["RE/RegisterHit"]
	end)
	local items = { { character, humanoidRootPart } }
	while _G.AutoHiddenEvents and isAlive2(character) do
		if not (tick() - startTime < amount) or not getHumanoidRootPart() or not isAlive() then
			break
		end
		equipTool(_G.SelectWeapon or "Melee")
		if not enabled then
			teleportTo(character, 200)
		end
		local position = humanoidRootPart.Position
		createBodyVelocity(CFrame.lookAt(Vector3.new(position.X, position.Y + farmDistance, position.Z), position), 2)
		pcall(function()
			if RegisterAttack then
				RegisterAttack:FireServer(0.4)
			end
			if reRegisterHit then
				reRegisterHit:FireServer(humanoidRootPart, items)
			end
		end)
		task.wait(0.12)
	end
end
_G.HideDialogue = true
local function destroyController()
	pcall(function()
		local CameraController = nil
		pcall(function()
			CameraController = require(ReplicatedStorage.Controllers.CameraController)
		end)
		if not CameraController then
			pcall(function()
				CameraController = require(ReplicatedStorage:FindFirstChild("CameraController", true))
			end)
		end
		if CameraController and typeof(debug) == "table" and typeof(debug.getupvalue) == "function" then
			local data = debug.getupvalue(CameraController.hasActiveControllers, 1)
			if typeof(data) == "table" then
				local currentCamera = workspace.CurrentCamera
				local dataEntry = currentCamera and data[currentCamera]
				if dataEntry and dataEntry.Controllers then
					while #dataEntry.Controllers > 0 do
						local controller = dataEntry.Controllers[#dataEntry.Controllers]
						local table2, remove
						if not (controller and typeof(controller) == "table") then
							table2 = table
							remove = table2.remove
							remove(dataEntry.Controllers, #dataEntry.Controllers)
						elseif typeof(controller.Destroy) == "function" then
							pcall(function()
								controller:Destroy()
							end)
						else
							table2 = table
							remove = table2.remove
							remove(dataEntry.Controllers, #dataEntry.Controllers)
						end
					end
					if dataEntry.RenderStepName then
						pcall(function()
							game:GetService("RunService"):UnbindFromRenderStep(dataEntry.RenderStepName)
						end)
					end
					dataEntry.IsScriptable = false
					data[currentCamera] = nil
				end
			end
		end
	end)
	pcall(function()
		local currentCamera = workspace.CurrentCamera
		if currentCamera then
			currentCamera.CameraType = Enum.CameraType.Custom
			local character = localPlayer.Character
			if character then
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if humanoid then
					currentCamera.CameraSubject = humanoid
				end
			end
		end
	end)
end
local function loadModule(value)
	if _G.HideDialogue or value then
		pcall(function()
			local DialogueController = require(ReplicatedStorage:FindFirstChild("DialogueController"))
			if DialogueController and DialogueController.Active then
				local activeDialogue = DialogueController.getActiveDialogue()
				if activeDialogue then
					local current = activeDialogue:getCurrent()
					local title = current and current._title
					if not (value or not title or not (title == "Hasan" or title:find("Hasan") or title:find("Secrets") or title:find("Merchant") or title:find("Adventurer"))) then
						return
					end
				end
				DialogueController.close()
				if typeof(DialogueController.hideFrame) == "function" then
					DialogueController.hideFrame()
				end
				if typeof(DialogueController.hideWindow) == "function" then
					DialogueController.hideWindow()
				end
			end
		end)
		pcall(function()
			local playerGui = localPlayer:FindFirstChild("PlayerGui")
			if playerGui then
				local main = playerGui:FindFirstChild("Main")
				if main then
					local dialogue = main:FindFirstChild("Dialogue")
					if dialogue and dialogue.Visible then
						dialogue.Visible = false
					end
					local subtitle = main:FindFirstChild("Subtitle")
					if subtitle and subtitle.Visible then
						subtitle.Visible = false
					end
					local speechBubble = main:FindFirstChild("SpeechBubble")
					if speechBubble and speechBubble.Visible then
						speechBubble.Visible = false
					end
				end
				local dialogueGui = playerGui:FindFirstChild("DialogueGui")
				if dialogueGui and dialogueGui.Enabled then
					dialogueGui.Enabled = false
				end
			end
		end)
		destroyController()
	end
end
local function loadPlayerGui()
	task.spawn(function()
		local playerGui = localPlayer:WaitForChild("PlayerGui", 10)
		local main = playerGui and playerGui:WaitForChild("Main", 10)
		local dialogue = main and main:WaitForChild("Dialogue", 10)
		if dialogue then
			dialogue:GetPropertyChangedSignal("Visible"):Connect(function()
				if _G.HideDialogue and dialogue.Visible then
					dialogue.Visible = false
					loadModule()
				end
			end)
		end
		if playerGui then
			playerGui.ChildAdded:Connect(function(child)
				if not (child.Name ~= "DialogueGui" and not child.Name:find("Dialogue") and not child.Name:find("Cutscene")) and _G.HideDialogue then
					pcall(function()
						if child:IsA("ScreenGui") then
							child.Enabled = false
						end
					end)
					loadModule()
				end
			end)
		end
	end)
end
loadPlayerGui()
local entries = {}
local lastTime2 = 0
local function findEnemies()
	local now = tick()
	if now - lastTime2 < 0.25 then
		return entries
	end
	local enemies = workspace:FindFirstChild("Enemies")
	if not (enemies) then
		return {}
	end
	entries = enemies:GetChildren()
	lastTime2 = now
	return entries
end
local remotes = ReplicatedStorage:WaitForChild("Remotes", 10)
local bonusMomentsRemoteFunction = remotes and remotes:WaitForChild("BonusMomentsRemoteFunction", 10)
local bonusMomentsRemoteEvent = remotes and remotes:WaitForChild("BonusMomentsRemoteEvent", 10)
local function formatTime()
	local Net = nil
	pcall(function()
		Net = require(ReplicatedStorage.Modules.Net)
	end)
	local RequestNextRaidHint = Net and Net:RemoteFunction("RequestNextRaidHint")
	if not (RequestNextRaidHint) then
		return { HasBoss = false, Message = "RemoteFunction RequestNextRaidHint not found" }
	end
	local ok, raw = pcall(function()
		return RequestNextRaidHint:InvokeServer()
	end)
	if not ok or not raw or typeof(raw) ~= "table" then
		return { HasBoss = false, Message = "No boss is currently in the awakening schedule." }
	end
	local boss = raw.Boss or "Unknown Boss"
	local island = raw.Island or "Unknown Island"
	local state = raw.State
	local seconds = math.floor(raw.Seconds or 0)
	local minutes = math.ceil(seconds / 60)
	return {
		HasBoss = true,
		Boss = boss,
		Island = island,
		State = state,
		Seconds = seconds,
		Minutes = minutes,
		Rumor = raw.Rumor,
		Raw = raw,
		Description = string.format("Boss [%s] at island [%s] - %d seconds remaining (~%d mins) | Status: %s", boss, island, seconds, minutes, tostring(state)),
	}
end
local function checkState()
	local enemies = workspace:FindFirstChild("Enemies")
	if enemies then
		for _, enemy in ipairs(enemies:GetChildren()) do
			if isAlive2(enemy) and enemy.Name:find("Awakened") then
				if enemy.Name:find("Warden") then
					return true, enemy, "AwakenedMobAlive"
				end
				if enemy.Name:find("Swan") then
					return true, enemy, "AwakenedMobAlive"
				end
			end
		end
	end
	local ok, result = pcall(function()
		return ReplicatedStorage:FindFirstChild("Controllers") and ReplicatedStorage.Controllers:FindFirstChild("BonusMomentsController") and require(ReplicatedStorage.Controllers.BonusMomentsController)
	end)
	if ok and result and result.GetLoadedMoments then
		local loadedMoments = result:GetLoadedMoments()
		local leverJailbreak = loadedMoments and loadedMoments["Lever Jailbreak"]
		if not (not leverJailbreak or leverJailbreak.Active ~= true or leverJailbreak.Completed) then
			return true, nil, "MomentActive"
		end
	end
	local time2 = formatTime()
	if not time2 or not time2.HasBoss then
		return false, nil, "NoRaid"
	end
	local boss = (time2.Boss or ""):lower()
	if not (boss:find("warden") or boss:find("swan") or time2.Island == "Prison") then
		return false, nil, "OtherBoss", time2
	end
	if time2.State ~= "Armed" and time2.State ~= "Triggered" and time2.State ~= "Arming" and (not ((tonumber(time2.Seconds) or 1) <= 0)) then
		return false, nil, "CountingDown", time2
	end
	return true, nil, time2.State, time2
end
local function checkState2()
	local enemies = workspace:FindFirstChild("Enemies")
	if enemies then
		for _, enemy in ipairs(enemies:GetChildren()) do
			if isAlive2(enemy) and enemy.Name:find("Awakened") then
				if enemy.Name:find("Gorilla") then
					return true, enemy, "AwakenedMobAlive"
				end
				if enemy.Name:find("King") then
					return true, enemy, "AwakenedMobAlive"
				end
			end
		end
	end
	local ok, result = pcall(function()
		return ReplicatedStorage:FindFirstChild("Controllers") and ReplicatedStorage.Controllers:FindFirstChild("BonusMomentsController") and require(ReplicatedStorage.Controllers.BonusMomentsController)
	end)
	if ok and result and result.GetLoadedMoments then
		local loadedMoments = result:GetLoadedMoments()
		local bananaTree = loadedMoments and loadedMoments["Banana Tree"]
		local bananaTreeState = bananaTree and bananaTree.MiscData and bananaTree.MiscData._bananaTreeState
		if not (not bananaTreeState or bananaTreeState.available ~= true or bananaTree.Completed) then
			return true, nil, "MomentAvailable"
		end
	end
	local time2 = formatTime()
	if not time2 or not time2.HasBoss then
		return false, nil, "NoRaid"
	end
	local boss = (time2.Boss or ""):lower()
	if not (boss:find("gorilla") or boss:find("king") or boss:find("banana") or time2.Island == "Jungle") then
		return false, nil, "OtherBoss", time2
	end
	if time2.State ~= "Armed" and time2.State ~= "Triggered" and time2.State ~= "Arming" and (not ((tonumber(time2.Seconds) or 1) <= 0)) then
		return false, nil, "CountingDown", time2
	end
	return true, nil, time2.State, time2
end
local function checkState3()
	local crowdSpectators = workspace:FindFirstChild("CrowdSpectators")
	if not (not crowdSpectators or not (#crowdSpectators:GetChildren() > 0)) then
		return true
	end
	local ok, result = pcall(function()
		return ReplicatedStorage:FindFirstChild("Controllers") and ReplicatedStorage.Controllers:FindFirstChild("BonusMomentsController") and require(ReplicatedStorage.Controllers.BonusMomentsController)
	end)
	if ok and result and result.GetLoadedMoments then
		local loadedMoments = result:GetLoadedMoments()
		local crowdFavorite = loadedMoments and loadedMoments["Crowd Favorite"]
		if crowdFavorite and crowdFavorite.Active == true then
			return true
		end
	end
	for _, child in ipairs(workspace:GetChildren()) do
		if child:IsA("BasePart") and child.Name == "Part" and (child.Position - Vector3.new(-1928.8, 34.9, -3012.7)).Magnitude < 10 then
			return true
		end
	end
	return false
end
local questEscapeFromAlcatraz = {
	Id = 1,
	Key = "Escape from Alcatraz",
	Address = "Sea1/Prison/Escape from Alcatraz",
	Name = "Quest 1: Escape from Alcatraz",
	Island = "Prison",
	IslandPos = Vector3.new(5277.8, 30, 743.1),
}
local questDonMegaloBoss = {
	Id = 2,
	Key = "Don Megalo",
	Address = "Sea1/Prison/Don Megalo",
	Name = "Quest 2: Don Megalo (Boss)",
	Island = "Prison",
	IslandPos = Vector3.new(5277.8, 30, 743.1),
}
local questLeverJailbreakAwakened = {
	Id = 3,
	Key = "Lever Jailbreak",
	Address = "Sea1/Prison/Lever Jailbreak",
	Name = "Quest 3: Lever Jailbreak (Awakened Warden)",
	Island = "Prison",
	IslandPos = Vector3.new(5328, 25, 836),
}
local questRescueHasan = {
	Id = 4,
	Key = "Rescue Hasan",
	Address = "Sea1/Desert/Rescue Hasan",
	Name = "Quest 4: Rescue Hasan",
	Island = "Desert",
	IslandPos = Vector3.new(1193.8, 30, 4430.1),
}
local questArchaeologistsTablet = {
	Id = 5,
	Key = "Archaeologist's Tablet",
	Address = "Sea1/Desert/Archaeologist's Tablet",
	Name = "Quest 5: Archaeologist's Tablet",
	Island = "Desert",
	IslandPos = Vector3.new(1193.8, 30, 4430.1),
}
local questPricklyHarvest = {
	Id = 6,
	Key = "Prickly Harvest",
	Address = "Sea1/Desert/Prickly Harvest",
	Name = "Quest 6: Prickly Harvest",
	Island = "Desert",
	IslandPos = Vector3.new(1193.8, 30, 4430.1),
}
local questLegendaryCreatorStatues = {
	Id = 7,
	Key = "Legendary Creator Statues",
	Address = "Sea1/Colosseum/Legendary Creator Statues",
	Name = "Quest 7: Legendary Creator Statues",
	Island = "Colosseum",
	IslandPos = Vector3.new(-1666.2, 30, -3241.9),
}
local questCrowdFavorite = {
	Id = 8,
	Key = "Crowd Favorite",
	Address = "Sea1/Colosseum/Crowd Favorite",
	Name = "Quest 8: Crowd Favorite",
	Island = "Colosseum",
	IslandPos = Vector3.new(-1666.2, 30, -3241.9),
}
local questKingsApprentice = {
	Id = 9,
	Key = "King's Apprentice",
	Address = "Sea1/Colosseum/King's Apprentice",
	Name = "Quest 9: King's Apprentice",
	Island = "Colosseum",
	IslandPos = Vector3.new(-1666.2, 30, -3241.9),
}
local questBreakingIce = {
	Id = 10,
	Key = "Breaking the Ice",
	Address = "Sea1/Frozen Village/Breaking the Ice",
	Name = "Quest 10: Breaking the Ice",
	Island = "Frozen Village",
	IslandPos = Vector3.new(1276.8, 30, -1472.9),
}
local questSnowman = {
	Id = 11,
	Key = "Snowman",
	Address = "Sea1/Frozen Village/Snowman",
	Name = "Quest 11: Snowman",
	Island = "Frozen Village",
	IslandPos = Vector3.new(1276.8, 30, -1472.9),
}
local questFrozenDefense = {
	Id = 12,
	Key = "Frozen Defense",
	Address = "Sea1/Frozen Village/Frozen Defense",
	Name = "Quest 12: Frozen Defense",
	Island = "Frozen Village",
	IslandPos = Vector3.new(1276.8, 30, -1472.9),
	Hidden = true,
}
local questThievingMonkey = {
	Id = 13,
	Key = "The Thieving Monkey",
	Address = "Sea1/Jungle/The Thieving Monkey",
	Name = "Quest 13: The Thieving Monkey",
	Island = "Jungle",
	IslandPos = Vector3.new(-1516.1, 30, -130.3),
}
local questZiplineRepair = {
	Id = 14,
	Key = "Zipline Repair",
	Address = "Sea1/Jungle/Zipline Repair",
	Name = "Quest 14: Zipline Repair",
	Island = "Jungle",
	IslandPos = Vector3.new(-1516.1, 30, -130.3),
}
local questBananaTreeAwakened = {
	Id = 15,
	Key = "Banana Tree",
	Address = "Sea1/Jungle/Banana Tree",
	Name = "Quest 15: Banana Tree (Awakened Gorilla King)",
	Island = "Jungle",
	IslandPos = Vector3.new(-1193.9, 20, -549.8),
}
local questFountainPipeRepair = {
	Id = 16,
	Key = "Fountain Pipe Repair",
	Address = "Sea1/Fountain/Fountain Pipe Repair",
	Name = "Quest 16: Fountain Pipe Repair",
	Island = "Fountain",
	IslandPos = Vector3.new(5657.1, 30, 4418.7),
}
local questFountainWireRepair = {
	Id = 17,
	Key = "Fountain Wire Repair",
	Address = "Sea1/Fountain/Fountain Wire Repair",
	Name = "Quest 17: Fountain Wire Repair",
	Island = "Fountain",
	IslandPos = Vector3.new(5657.1, 30, 4418.7),
	Hidden = true,
}
local questSewerGangs = {
	Id = 18,
	Key = "Sewer Gangs",
	Address = "Sea1/Fountain/Sewer Gangs",
	Name = "Quest 18: Sewer Gangs",
	Island = "Fountain",
	IslandPos = Vector3.new(5627.3, 75.3, 3881.4),
}
local questEvilSlimes = {
	Id = 19,
	Key = "Evil Slimes",
	Address = "Sea1/Magma Village/Evil Slimes",
	Name = "Quest 19: Evil Slimes",
	Island = "Magma Village",
	IslandPos = Vector3.new(-5857, 78.5, 8776),
}
local questMagmaOreExtraction = {
	Id = 20,
	Key = "Magma Ore Extraction",
	Address = "Sea1/Magma Village/Magma Ore Extraction",
	Name = "Quest 20: Magma Ore Extraction",
	Island = "Magma Village",
	IslandPos = Vector3.new(-5884.98, 5.52, 8931.41),
}
local questOneLastEruption = {
	Id = 21,
	Key = "One Last Eruption",
	Address = "Sea1/Magma Village/One Last Eruption",
	Name = "Quest 21: One Last Eruption",
	Island = "Magma Village",
	IslandPos = Vector3.new(-5528.2, 30, 8691.1),
	Hidden = true,
}
local questBattlePlans = {
	Id = 22,
	Key = "Battle Plans",
	Address = "Sea1/Marine Fortress/Battle Plans",
	Name = "Quest 22: Battle Plans",
	Island = "Marine Fortress",
	IslandPos = Vector3.new(-4935.2, 30, 4318.1),
	Hidden = true,
}
local questFortressFlagpole = {
	Id = 23,
	Key = "Fortress Flagpole",
	Address = "Sea1/Marine Fortress/Fortress Flagpole",
	Name = "Quest 23: Fortress Flagpole",
	Island = "Marine Fortress",
	IslandPos = Vector3.new(-4935.2, 30, 4318.1),
}
local questFortressUnderFire = {
	Id = 24,
	Key = "Fortress Under Fire",
	Address = "Sea1/Marine Fortress/Fortress Under Fire",
	Name = "Quest 24: Fortress Under Fire",
	Island = "Marine Fortress",
	IslandPos = Vector3.new(-4935.2, 30, 4318.1),
	Hidden = true,
}
local questEarlyAccess = {
	Id = 25,
	Key = "Early Access",
	Address = "Sea1/Middle Town/Early Access",
	Name = "Quest 25: Early Access",
	Island = "Middle Town",
	IslandPos = Vector3.new(-1044.6, 24.2, 1680.7),
}
local questLookout = {
	Id = 26,
	Key = "Lookout",
	Address = "Sea1/Middle Town/Lookout",
	Name = "Quest 26: Lookout",
	Island = "Middle Town",
	IslandPos = Vector3.new(-1130.2, 9, 1716.7),
}
local questXMarksSpot = {
	Id = 27,
	Key = "X Marks The Spot",
	Address = "Sea1/Middle Town/X Marks The Spot",
	Name = "Quest 27: X Marks The Spot",
	Island = "Middle Town",
	IslandPos = Vector3.new(-826.5, 30, 1613.3),
}
local questChefsKiss = {
	Id = 28,
	Key = "Chef's Kiss",
	Address = "Sea1/Pirate Village/Chef's Kiss",
	Name = "Quest 28: Chef's Kiss",
	Island = "Pirate Village",
	IslandPos = Vector3.new(-1133.2, 30, 4199.1),
	Hidden = true,
}
local questTavernBrawl = {
	Id = 29,
	Key = "Tavern Brawl",
	Address = "Sea1/Pirate Village/Tavern Brawl",
	Name = "Quest 29: Tavern Brawl",
	Island = "Pirate Village",
	IslandPos = Vector3.new(-1133.2, 30, 4199.1),
}
local questWindmillMaintenance = {
	Id = 30,
	Key = "Windmill Maintenance",
	Address = "Sea1/Pirate Village/Windmill Maintenance",
	Name = "Quest 30: Windmill Maintenance",
	Island = "Pirate Village",
	IslandPos = Vector3.new(945.9, 80, 1663.7),
}
local questElectricFightingTeacher = {
	Id = 31,
	Key = "Electric Fighting Teacher",
	Address = "Sea1/Sky/Electric Fighting Teacher",
	Name = "Quest 31: Electric Fighting Teacher",
	Island = "Sky",
	IslandPos = Vector3.new(-4628.9, 14, -355.7),
}
local questClownsJewels = {
	Id = 32,
	Key = "The Clown's Jewels",
	Address = "Sea1/Sky/The Clown's Jewels",
	Name = "Quest 32: The Clown's Jewels",
	Island = "Sky",
	IslandPos = Vector3.new(-4980, 560, -600),
}
local questUnexpectedGuest = {
	Id = 33,
	Key = "Unexpected Guest",
	Address = "Sea1/Sky/Unexpected Guest",
	Name = "Quest 33: Unexpected Guest",
	Island = "Sky",
	IslandPos = Vector3.new(-5035.97, 361, -1232.13),
}
local questEchoesThroughClouds = {
	Id = 34,
	Key = "Echoes Through the Clouds",
	Address = "Sea1/SkyArea2/Echoes Through the Clouds",
	Name = "Quest 34: Echoes Through the Clouds",
	Island = "SkyArea2",
	IslandPos = Vector3.new(-7069.76, 5628.45, 488.04),
}
local questTempleIntel = {
	Id = 35,
	Key = "Temple Intel",
	Address = "Sea1/SkyArea2/Temple Intel",
	Name = "Quest 35: Temple Intel",
	Island = "SkyArea2",
	IslandPos = Vector3.new(-7399, 5593.5, 334.4),
}
local questTyrantAwakens = {
	Id = 36,
	Key = "The Tyrant Awakens",
	Address = "Sea1/SkyArea2/The Tyrant Awakens",
	Name = "Quest 36: The Tyrant Awakens",
	Island = "SkyArea2",
	IslandPos = Vector3.new(-6774.6, 5725, 1237.1),
}
local questBeyondBubble = {
	Id = 37,
	Key = "Beyond the Bubble",
	Address = "Sea1/Underwater City/Beyond the Bubble",
	Name = "Quest 37: Beyond the Bubble",
	Island = "Underwater City",
	IslandPos = Vector3.new(61379.8, 30, 1221.8),
}
local questFishmanKarate = {
	Id = 38,
	Key = "Fishman Karate",
	Address = "Sea1/Underwater City/Fishman Karate",
	Name = "Quest 38: Fishman Karate",
	Island = "Underwater City",
	IslandPos = Vector3.new(61379.8, 30, 1221.8),
}
local questPearlDeep = {
	Id = 39,
	Key = "Pearl of the Deep",
	Address = "Sea1/Underwater City/Pearl of the Deep",
	Name = "Quest 39: Pearl of the Deep",
	Island = "Underwater City",
	IslandPos = Vector3.new(61379.8, 30, 1221.8),
	Hidden = true,
}
local items2 = { questEscapeFromAlcatraz, questDonMegaloBoss, questLeverJailbreakAwakened, questRescueHasan, questArchaeologistsTablet, questPricklyHarvest, questLegendaryCreatorStatues, questCrowdFavorite, questKingsApprentice, questBreakingIce, questSnowman, questFrozenDefense, questThievingMonkey, questZiplineRepair, questBananaTreeAwakened, questFountainPipeRepair, questFountainWireRepair, questSewerGangs, questEvilSlimes, questMagmaOreExtraction, questOneLastEruption, questBattlePlans, questFortressFlagpole, questFortressUnderFire, questEarlyAccess, questLookout, questXMarksSpot, questChefsKiss, questTavernBrawl, questWindmillMaintenance, questElectricFightingTeacher, questClownsJewels, questUnexpectedGuest, questEchoesThroughClouds, questTempleIntel, questTyrantAwakens, questBeyondBubble, questFishmanKarate, questPearlDeep }
local list4 = {}
local values2 = {}
local key2 = 1
local lastTime3 = 0
local thread = nil
local thread2 = nil
local thread3 = nil
local function invokeRequestBonusMomentReplication()
	local Net = nil
	pcall(function()
		Net = require(ReplicatedStorage.Modules.Net)
	end)
	if not (Net) then
		return {}
	end
	local ok, result = pcall(function()
		local RequestBonusMomentReplication = Net:RemoteFunction("RequestBonusMomentReplication")
		return RequestBonusMomentReplication and RequestBonusMomentReplication:InvokeServer({ Type = "GetMomentProgress" })
	end)
	if not ok or not result or not result.Data then
		return {}
	end
	return result.Data
end
setDesc = function() end
local function invokeEscapeFromAlcatraz()
	loadModule()
	local names = { "Puncher", "Digger", "Raft" }
	local options = {
		Puncher = Vector3.new(5482.1, 7.9, 864.6),
		Digger = Vector3.new(5351, 7.4, 1100.4),
		Raft = Vector3.new(5076.8, 10.3, 451),
	}
	local function loadModule2()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Prison/Escape from Alcatraz"] ~= true) and (not list4 or list4["Sea1/Prison/Escape from Alcatraz"] ~= true)) then
			return true
		end
		local done = false
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local escapeFromAlcatraz = loadedMoments and loadedMoments["Escape from Alcatraz"]
				if escapeFromAlcatraz and escapeFromAlcatraz.Completed == true then
					done = true
				end
			end
		end)
		return done
	end
	if not loadModule2() then
		setDesc("Quest 1: Starting Escape from Alcatraz (Prison)...")
		local function getModel(key)
			local amount = options[key]
			if not (amount) then
				return nil
			end
			local model = nil
			pcall(function()
				local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
				if BonusMomentsController.GetLoadedMoments then
					local loadedMoments = BonusMomentsController.GetLoadedMoments()
					local escapeFromAlcatraz = loadedMoments and loadedMoments["Escape from Alcatraz"]
					local prisoners = escapeFromAlcatraz and escapeFromAlcatraz.MiscData and escapeFromAlcatraz.MiscData.Prisoners and escapeFromAlcatraz.MiscData.Prisoners[key]
					if prisoners and prisoners.Model and prisoners.Model.Parent then
						local humanoid = prisoners.Model:FindFirstChildOfClass("Humanoid")
						if humanoid and humanoid.Health > 0 then
							model = prisoners.Model
						end
					end
				end
			end)
			if model then
				return model
			end
			local enemies = workspace:FindFirstChild("Enemies")
			if enemies then
				for _, enemy in ipairs(enemies:GetChildren()) do
					if not (enemy.Name ~= "Prisoner" or not isAlive2(enemy)) then
						local humanoidRootPart = enemy:FindFirstChild("HumanoidRootPart") or enemy.PrimaryPart
						if humanoidRootPart and (humanoidRootPart.Position - amount).Magnitude <= 120 then
							return enemy
						end
					end
				end
			end
			return nil
		end
		local deadline = tick() + 240
		while not (not _G.AutoHiddenEvents or not (tick() < deadline) or loadModule2()) do
			local list = {}
			for _, name in ipairs(names) do
				local model = getModel(name)
				if model and isAlive2(model) then
					table.insert(list, { type = name, model = model, pos = options[name] })
				end
			end
			local listEntry
			if #list > 0 then
				listEntry = list[math.random(#list)]
			else
				local names2 = { "Puncher", "Digger", "Raft" }
				for i = #names2, 2, -1 do
					local randomValue = math.random(i)
					local name = names2[i]
					names2[i] = names2[randomValue]
					names2[randomValue] = name
				end
				local name = names2[1]
				listEntry = { type = name, model = nil, pos = options[name] }
			end
			if listEntry then
				local type_ = listEntry.type
				local pos = listEntry.pos
				local model = listEntry.model
				setDesc("Quest 1: Flying to Prison (" .. type_ .. " Prisoner)...")
				createBodyVelocity(CFrame.new(pos + Vector3.new(0, 5, 0), pos), 5)
				task.wait(0.2)
				loadModule()
				setDesc("Quest 1: Provoking " .. type_ .. " Prisoner...")
				pcall(function()
					local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
					if BonusMomentsController.GetLoadedMoments then
						local loadedMoments = BonusMomentsController.GetLoadedMoments()
						local escapeFromAlcatraz = loadedMoments and loadedMoments["Escape from Alcatraz"]
						if escapeFromAlcatraz and escapeFromAlcatraz.MiscData and escapeFromAlcatraz.MiscData.Prisoners then
							local prisoner = escapeFromAlcatraz.MiscData.Prisoners[type_]
							if prisoner then
								if prisoner.EscapeTrack then
									prisoner.EscapeTrack:Stop(0.2)
									prisoner.EscapeTrack = nil
								end
								if prisoner.HeldItem then
									prisoner.HeldItem:Destroy()
									prisoner.HeldItem = nil
								end
								prisoner.Confronted = true
							end
						end
						if escapeFromAlcatraz and escapeFromAlcatraz.InvokeServer then
							escapeFromAlcatraz:InvokeServer("Provoke", type_)
							return
						end
					end
					if bonusMomentsRemoteFunction then
						bonusMomentsRemoteFunction:InvokeServer("Escape from Alcatraz", "Provoke", type_)
					end
				end)
				task.wait(0.3)
				loadModule()
				if not model or not isAlive2(model) then
					local startTime = tick()
					while tick() - startTime < 2 do
						model = getModel(type_)
						if model then
							if isAlive2(model) then
								break
							end
							task.wait(0.2)
						else
							task.wait(0.2)
						end
					end
				end
				if model and isAlive2(model) then
					setDesc("Quest 1: Defeating " .. type_ .. " Prisoner...")
					fireRegisterAttack(model, 60, true)
				end
				loadModule()
				task.wait(0.4)
				if loadModule2() then
					setDesc("Quest 1: Successfully completed Escape from Alcatraz!")
					break
				end
				task.wait(0.3)
			else
				task.wait(0.3)
			end
		end
		if loadModule2() then
			setDesc("Quest 1: Successfully completed Escape from Alcatraz!")
		end
		loadModule()
		return
	end
	setDesc("Quest 1: Escape from Alcatraz already completed!")
	loadModule()
end
local function invokeBonusMoments()
	loadModule()
	local function loadModule2()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Prison/Don Megalo"] ~= true) and (not list4 or list4["Sea1/Prison/Don Megalo"] ~= true)) then
			return true
		end
		local done = false
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local donMegalo = loadedMoments and loadedMoments["Don Megalo"]
				if donMegalo and donMegalo.Completed == true then
					done = true
				end
			end
		end)
		return done
	end
	if loadModule2() then
		setDesc("Quest 2: Don Megalo already completed!")
		loadModule()
		return true
	end
	setDesc("Quest 2: Starting Don Megalo (Prison)...")
	local bonusMomentLocations = workspace.Map:FindFirstChild("Prison") and workspace.Map.Prison:FindFirstChild("BonusMoment_Locations")
	if not (bonusMomentLocations) then
		return
	end
	local key = bonusMomentLocations:FindFirstChild("Key")
	local megaloGate = bonusMomentLocations:FindFirstChild("MegaloGate")
	local sharkCape = bonusMomentLocations:FindFirstChild("SharkCape")
	local rootPart = sharkCape and (sharkCape:FindFirstChild("RootPart") or sharkCape.PrimaryPart or sharkCape:FindFirstChildWhichIsA("BasePart", true))
	local position = rootPart and rootPart.Position or Vector3.new(5317.81, 276.29, 792.4)
	local position2 = megaloGate and megaloGate.Position or Vector3.new(5329.27, 223.63, 726.1)
	local position3 = key and key.Position or Vector3.new(5685.06, 57.1, 749.2)
	if bonusMomentsRemoteFunction then
		pcall(function()
			bonusMomentsRemoteFunction:InvokeServer("Don Megalo", "ClaimCape")
		end)
	end
	task.wait(0.3)
	if loadModule2() then
		setDesc("Quest 2: Successfully completed Don Megalo quest!")
		return true
	end
	local function getCharacter2()
		local packed = table.pack(findEnemies())
		for _, character in ipairs(table.unpack(packed, 1, packed.n)) do
			if not (not character.Name:find("Bouncer") and (not (character.Name:find("Megalo") or not (not character:FindFirstChild("HumanoidRootPart") or not ((character.HumanoidRootPart.Position - Vector3.new(5329, 225, 726)).Magnitude <= 120))))) then
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if humanoid and humanoid.Health > 0 then
					return character
				end
			end
		end
		local enemies = workspace:FindFirstChild("Enemies")
		if enemies then
			local packed2 = table.pack(enemies:GetChildren())
			for _, character in ipairs(table.unpack(packed2, 1, packed2.n)) do
				if not character.Name:find("Bouncer") and not character.Name:find("Megalo") then
					if not character:FindFirstChild("HumanoidRootPart") then
						continue
					end
					if not ((character.HumanoidRootPart.Position - Vector3.new(5329, 225, 726)).Magnitude <= 120) then
						continue
					end
				end
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if humanoid and humanoid.Health > 0 then
					return character
				end
			end
		end
		return nil
	end
	local character2 = getCharacter2()
	if not character2 then
		local proximityPrompt = key and key:FindFirstChildOfClass("ProximityPrompt")
		local proximityPrompt2 = megaloGate and megaloGate:FindFirstChildOfClass("ProximityPrompt")
		local proximityPrompt3 = sharkCape and sharkCape:FindFirstChildWhichIsA("ProximityPrompt", true)
		local triggered = false
		if not (not megaloGate or not (megaloGate.Position.Y > 228)) then
			triggered = true
		elseif not (not proximityPrompt3 or not proximityPrompt3.Enabled) then
			triggered = true
		elseif not (not proximityPrompt2 or proximityPrompt2.Enabled) then
			triggered = true
		end
		if not triggered then
			if not (not key or key.Transparency >= 0.9 or proximityPrompt and not proximityPrompt.Enabled) then
				setDesc("Quest 2: Flying to take Key...")
				createBodyVelocity(CFrame.new(position3 + Vector3.new(0, 3, 0)), 3, 10)
				task.wait(0.5)
				local count = 0
				while _G.AutoHiddenEvents and count < 6 do
					count += 1
					if not key or not (key.Transparency >= 0.9) then
						local proximityPrompt4 = key and key:FindFirstChildOfClass("ProximityPrompt")
						if not proximityPrompt4 or proximityPrompt4.Enabled then
							if proximityPrompt4 and proximityPrompt4.Enabled then
								pcall(function()
									fireproximityprompt(proximityPrompt4, 1)
								end)
							end
							local task2, wait
							if not bonusMomentsRemoteFunction then
								task2 = task
								wait = task2.wait
								wait(0.4)
								continue
							end
							local ok, result = pcall(function()
								return bonusMomentsRemoteFunction:InvokeServer("Don Megalo", "TakeKey")
							end)
							if not ok or result ~= true then
								task2 = task
								wait = task2.wait
								wait(0.4)
								continue
							end
						end
					end
					break
				end
			end
			loadModule()
			setDesc("Quest 2: Unlocking Megalo Gate...")
			createBodyVelocity(CFrame.new(position2 + Vector3.new(0, 3, 3)), 3, 10)
			task.wait(0.4)
			local proximityPrompt4 = megaloGate and megaloGate:FindFirstChildOfClass("ProximityPrompt")
			if proximityPrompt4 and proximityPrompt4.Enabled then
				pcall(function()
					fireproximityprompt(proximityPrompt4, 1)
				end)
			end
			if bonusMomentsRemoteFunction then
				pcall(function()
					bonusMomentsRemoteFunction:InvokeServer("Don Megalo", "Unlock")
				end)
			end
			task.wait(0.5)
		end
		loadModule()
		setDesc("Quest 2: Interacting with Shark Cape...")
		createBodyVelocity(CFrame.new(position + Vector3.new(0, 3, 0)), 3, 10)
		task.wait(0.4)
		local proximityPrompt4 = sharkCape and sharkCape:FindFirstChildWhichIsA("ProximityPrompt", true)
		if proximityPrompt4 and proximityPrompt4.Enabled then
			pcall(function()
				fireproximityprompt(proximityPrompt4, 1)
			end)
		end
		if bonusMomentsRemoteFunction then
			pcall(function()
				bonusMomentsRemoteFunction:InvokeServer("Don Megalo", "TakeCape")
			end)
		end
		task.wait(0.5)
		local startTime = tick()
		while _G.AutoHiddenEvents do
			if tick() - startTime < 8 then
				character2 = getCharacter2()
				if not character2 then
					task.wait(0.5)
					continue
				end
			end
			break
		end
	end
	if character2 and isAlive2(character2) then
		setDesc("Quest 2: Defeating " .. character2.Name .. "...")
		fireRegisterAttack(character2, 60, true)
	end
	local startTime = tick()
	while _G.AutoHiddenEvents do
		if tick() - startTime < 4 then
			local character = getCharacter2()
			if character and isAlive2(character) then
				setDesc("Quest 2: Defeating " .. character.Name .. "...")
				fireRegisterAttack(character, 60, true)
				task.wait(0.5)
				continue
			end
		end
		break
	end
	loadModule()
	setDesc("Quest 2: Claiming Shark Cape...")
	createBodyVelocity(CFrame.new(position + Vector3.new(0, 3, 0)), 3, 5)
	task.wait(0.4)
	local proximityPrompt = sharkCape and sharkCape:FindFirstChildWhichIsA("ProximityPrompt", true)
	if proximityPrompt and proximityPrompt.Enabled then
		pcall(function()
			fireproximityprompt(proximityPrompt, 1)
		end)
	end
	if bonusMomentsRemoteFunction then
		pcall(function()
			bonusMomentsRemoteFunction:InvokeServer("Don Megalo", "ClaimCape")
		end)
	end
	loadModule()
	task.wait(0.5)
	local module2 = loadModule2()
	if module2 then
		setDesc("Quest 2: Successfully completed Don Megalo quest!")
	end
	return module2
end
local function fireLeverJailbreak()
	setDesc("Quest 3: Starting Lever Jailbreak check (Prison)...")
	loadModule()
	local function loadModule2()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Prison/Lever Jailbreak"] ~= true) and (not list4 or list4["Sea1/Prison/Lever Jailbreak"] ~= true)) then
			return true
		end
		local done = false
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local leverJailbreak = loadedMoments and loadedMoments["Lever Jailbreak"]
				if leverJailbreak and leverJailbreak.Completed == true then
					done = true
				end
			end
		end)
		return done
	end
	if loadModule2() then
		setDesc("Quest 3 (Lever Jailbreak) already completed!")
		return true
	end
	local checkStateResult, enemy, state, time2 = checkState()
	if not (checkStateResult) then
		if not (state ~= "CountingDown" or not time2) then
			setDesc("Quest 3: Boss Warden not yet awakened (~" .. tostring(time2.Minutes) .. " min / " .. tostring(time2.Seconds) .. "s). Skipping...")
		elseif state ~= "OtherBoss" or not time2 then
			setDesc("Quest 3: Boss Warden not yet awakened (No Raid signal at Prison). Skipping to next quest...")
		else
			setDesc("Quest 3: Current awakened boss is not Warden (" .. tostring(time2.Boss) .. " at " .. tostring(time2.Island) .. "). Skipping...")
		end
		values2["Sea1/Prison/Lever Jailbreak"] = tick() + 60
		task.wait(1)
		return false
	end
	setDesc("Quest 3: Awakened Boss Warden triggered (" .. tostring(state) .. ")! Proceeding with Prison Jailbreak...")
	local function getEnemy()
		local enemies = workspace:FindFirstChild("Enemies")
		if enemies then
			for _, enemy2 in ipairs(enemies:GetChildren()) do
				if isAlive2(enemy2) and enemy2.Name:find("Awakened") then
					if enemy2.Name:find("Warden") then
						return enemy2
					end
					if enemy2.Name:find("Swan") then
						return enemy2
					end
				end
			end
		end
		return nil
	end
	local pos = enemy and enemy.Name:find("Awakened") and enemy or getEnemy()
	if pos then
		setDesc("Quest 3: Detected living Awakened Warden (" .. pos.Name .. ")! Eliminating...")
		fireRegisterAttack(pos, 150)
		loadModule()
		task.wait(1)
		if loadModule2() then
			setDesc("Quest 3 (Lever Jailbreak) successfully completed!")
			return true
		end
	end
	setDesc("Quest 3: Flying to Prison to pull jailbreak levers...")
	createBodyVelocity(CFrame.new(5328, 25, 836), 5)
	task.wait(0.5)
	loadModule()
	local bonusMomentLocations = nil
	local startTime = tick()
	while tick() - startTime < 8 and not (bonusMomentLocations or not _G.AutoHiddenEvents) do
		local map = workspace:FindFirstChild("Map")
		local prison = map and map:FindFirstChild("Prison")
		bonusMomentLocations = prison and prison:FindFirstChild("BonusMoment_Locations", true)
		if not bonusMomentLocations then
			task.wait(0.5)
		end
	end
	if not bonusMomentLocations then
		local map = workspace:FindFirstChild("Map")
		bonusMomentLocations = map and map:FindFirstChild("BonusMoment_Locations", true)
	end
	pcall(function()
		local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
		local getLoadedMoments = BonusMomentsController.GetLoadedMoments
		local leverJailbreak
		if getLoadedMoments then
			local loadedMoments = BonusMomentsController.GetLoadedMoments()
			leverJailbreak = loadedMoments and loadedMoments["Lever Jailbreak"]
		else
			leverJailbreak = getLoadedMoments
		end
		if leverJailbreak then
			leverJailbreak:FireServer("Init")
		end
	end)
	if bonusMomentsRemoteEvent then
		pcall(function()
			bonusMomentsRemoteEvent:FireServer("Lever Jailbreak", "Init")
		end)
	end
	task.wait(0.5)
	local levers = bonusMomentLocations and bonusMomentLocations:FindFirstChild("Levers")
	local list = {}
	if levers then
		for _, lever2 in ipairs(levers:GetChildren()) do
			local lever = lever2:FindFirstChild("Lever") or lever2:IsA("BasePart") and lever2
			if lever then
				table.insert(list, {
					model = lever2,
					part = lever,
					pos = lever.Position,
					prompt = lever2:FindFirstChildWhichIsA("ProximityPrompt", true),
				})
			end
		end
		table.sort(list, function(object, object2)
			if math.abs(object.pos.X - object2.pos.X) > 0.001 then
				return object.pos.X < object2.pos.X
			end
			return object.pos.Z < object2.pos.Z
		end)
	end
	local positions = {
		CFrame.new(5318.24, 20, 842.8),
		CFrame.new(5325.11, 20, 844),
		CFrame.new(5331.06, 20, 844.5),
		(CFrame.new(5337.93, 20, 843)),
	}
	if #list == 0 then
		for i = 1, 4 do
			table.insert(list, { pos = positions[i].Position, part = nil, prompt = nil })
		end
	end
	local function getResponse(item)
		local listEntry = list[item]
		local position = nil
		if not (not listEntry or not listEntry.pos) then
			position = Vector3.new(listEntry.pos.X, 19.8, listEntry.pos.Z + 1.6)
		elseif positions[item] then
			position = positions[item].Position
		end
		if position then
			createBodyVelocity(CFrame.lookAt(position, Vector3.new(position.X, 22.1, position.Z - 1.6)), 5)
			task.wait(0.2)
		end
		if listEntry and listEntry.prompt then
			eleverData.prompt.Enabled = true
			eleverData.prompt.HoldDuration = 0
			pcall(function()
				fireproximityprompt(listEntry.prompt, 0)
			end)
		end
		local response = nil
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			local getLoadedMoments = BonusMomentsController.GetLoadedMoments
			local leverJailbreak
			if getLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				leverJailbreak = loadedMoments and loadedMoments["Lever Jailbreak"]
			else
				leverJailbreak = getLoadedMoments
			end
			if leverJailbreak then
				response = leverJailbreak:InvokeServer("Pull", item)
			end
		end)
		if not (response or not bonusMomentsRemoteFunction) then
			pcall(function()
				response = bonusMomentsRemoteFunction:InvokeServer("Lever Jailbreak", "Pull", item)
			end)
		end
		return response
	end
	local length = #list
	local items = {}
	local triggered = false
	local count = 0
	local count2 = 0
	while not (not _G.AutoHiddenEvents or triggered or not (count < 25)) do
		count += 1
		local total = #items + 1
		if length < total then
			break
		end
		local list2 = {}
		for i = 1, length do
			local found = false
			for _, item in ipairs(items) do
				if item == i then
					found = true
					break
				end
			end
			if not found then
				table.insert(list2, i)
			end
		end
		local done = false
		for _, item in ipairs(list2) do
			if not _G.AutoHiddenEvents then
				break
			end
			setDesc(string.format("Quest 3: Pulling lever #%d (Step %d/%d, attempt %d)...", item, total, length, count))
			local data = getResponse(item)
			task.wait(0.35)
			local result = type(data) == "table" and data.Result or data
			if result == "Solved" or result == "Breach" then
				table.insert(items, item)
				triggered = true
				done = true
				setDesc("Quest 3: Levers solved successfully (Breached)! Prison gate opening...")
				pcall(function()
					local list3 = {}
					for i = 1, 23 do
						table.insert(list3, i)
					end
					if bonusMomentsRemoteFunction then
						bonusMomentsRemoteFunction:InvokeServer("Lever Jailbreak", "Release", list3)
					end
				end)
				break
			end
			if result == "Accepted" then
				table.insert(items, item)
				done = true
				count2 = 0
				setDesc(string.format("Quest 3: Lever #%d correct! Moving to next lever...", item))
				break
			end
			if result == "Reset" then
				count2 = 0
				setDesc(string.format("Quest 3: Lever #%d wrong order (Reset)! Restoring lever sequence...", item))
				task.wait(0.5)
				for _, item2 in ipairs(items) do
					getResponse(item2)
					task.wait(0.3)
				end
			elseif result == "Denied" or result == nil or result == "Stuck" then
				count2 += 1
				task.wait(0.3)
			end
		end
		if not (#items ~= 0 or not (#list2 <= count2)) then
			setDesc("Quest 3: Levers locked (Server inactive). Rechecking in 60s...")
			values2["Sea1/Prison/Lever Jailbreak"] = tick() + 60
			task.wait(1)
			return false
		end
		if not (done or triggered) then
			if not (#items > 0) then
				break
			end
			table.remove(items)
		end
	end
	if triggered then
		setDesc("Quest 3: Prison gate open! Waiting for Awakened Warden spawn...")
		local deadline = tick() + 25
		local character = nil
		while tick() < deadline and _G.AutoHiddenEvents do
			character = getEnemy()
			if character then
				break
			end
			task.wait(0.5)
		end
		if character then
			setDesc(string.format("Quest 3: Fighting and eliminating Boss %s...", character.Name))
			fireRegisterAttack(character, 150)
			loadModule()
			task.wait(1)
		else
			setDesc("Quest 3: Awakened Boss not found in range, checking completion...")
		end
	end
	task.wait(0.5)
	local module2 = loadModule2()
	if module2 then
		setDesc("Quest 3 (Lever Jailbreak) HOÀN THÀNH THÀNH CÔNG!")
		pcall(function()
			Fluent:Notify({
				Title = "Secret Quest 3",
				Content = "Quest Lever Jailbreak (Awakened Warden) completed!",
				Duration = 6,
			})
		end)
	end
	return module2
end
local function getNearestInstance()
	local function checkState4()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Desert/Rescue Hasan"] ~= true) and (not list4 or list4["Sea1/Desert/Rescue Hasan"] ~= true)) then
			return true
		end
		local BonusMomentsController = nil
		pcall(function()
			BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
		end)
		if BonusMomentsController then
			local loadedMoments = BonusMomentsController:GetLoadedMoments() and BonusMomentsController:GetLoadedMoments()["Rescue Hasan"]
			if loadedMoments and (loadedMoments.Completed or loadedMoments.Progress and loadedMoments.Progress >= 2) then
				return true
			end
		end
		return false
	end
	if checkState4() then
		return true
	end
	local BonusMomentsController = nil
	pcall(function()
		BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
	end)
	local rescueHasan = BonusMomentsController and BonusMomentsController:GetLoadedMoments() and BonusMomentsController:GetLoadedMoments()["Rescue Hasan"]
	local rescueHasan2 = workspace:FindFirstChild("Rescue Hasan") or workspace.Map:FindFirstChild("Desert") and workspace.Map.Desert:FindFirstChild("Rescue Hasan")
	local cutsceneTrigger = rescueHasan2 and rescueHasan2:FindFirstChild("CutsceneTrigger")
	local walkInPoint = rescueHasan2 and rescueHasan2:FindFirstChild("WalkInPoint")
	local vector = cutsceneTrigger and cutsceneTrigger.Position + Vector3.new(0, 3, 0) or Vector3.new(1298.85, 14, 4438.75)
	local vector2 = Vector3.new(1315, 20, 4440)
	local function destroyDisableMovement()
		local character = localPlayer and localPlayer.Character
		if character then
			local disableMovement = character:FindFirstChild("DisableMovement")
			if disableMovement then
				pcall(function()
					disableMovement:Destroy()
				end)
			end
		end
		pcall(function()
			if localPlayer then
				local playerScripts = localPlayer:FindFirstChild("PlayerScripts")
				local playerModule = playerScripts and playerScripts:FindFirstChild("PlayerModule")
				if playerModule then
					local controls = require(playerModule):GetControls()
					if controls then
						controls:Enable()
					end
				end
			end
		end)
	end
	local DialogueController = nil
	pcall(function()
		DialogueController = require(ReplicatedStorage.DialogueController)
	end)
	local function runLoadModule()
		if DialogueController and DialogueController.Active then
			local activeDialogue = DialogueController.getActiveDialogue()
			local current = activeDialogue and activeDialogue:getCurrent()
			local options = current and current._options
			if options and #options > 0 then
				pcall(function()
					DialogueController.select(options[1])
				end)
			end
			task.wait(0.3)
			pcall(function()
				DialogueController.close()
			end)
		end
		loadModule()
	end
	if not rescueHasan or not rescueHasan.Progress or rescueHasan.Progress < 1 then
		setDesc("Quest 4: Flying to Desert Pyramid Crypt (Rescue Hasan)...")
		createBodyVelocity(CFrame.new(vector))
		task.wait(0.4)
		local humanoidRootPart2 = getHumanoidRootPart()
		if humanoidRootPart2 and cutsceneTrigger then
			createBodyVelocity(cutsceneTrigger.CFrame)
			task.wait(0.2)
			pcall(function()
				if firetouchinterest then
					firetouchinterest(humanoidRootPart2, cutsceneTrigger, 0)
					task.wait(0.1)
					firetouchinterest(humanoidRootPart2, cutsceneTrigger, 1)
				end
			end)
		end
		if walkInPoint then
			createBodyVelocity(walkInPoint.CFrame)
		end
		if rescueHasan then
			pcall(function()
				rescueHasan:FireServer("StartWaves")
			end)
		end
		if bonusMomentsRemoteEvent then
			pcall(function()
				bonusMomentsRemoteEvent:FireServer("Rescue Hasan", "StartWaves")
			end)
		end
		local deadline = tick() + 3
		while tick() < deadline and _G.AutoHiddenEvents do
			runLoadModule()
			task.wait(0.3)
		end
		destroyDisableMovement()
		local function getNearestInstance2()
			local nearestCharacter = nil
			local nearestDistance = math.huge
			local enemies = workspace:FindFirstChild("Enemies")
			local characters = workspace:FindFirstChild("Characters")
			local rescueHasanScene = workspace:FindFirstChild("RescueHasanScene")
			local items = { enemies, characters, rescueHasanScene, workspace }
			for _, instance in ipairs(items) do
				if instance then
					for _, character in ipairs(instance:GetChildren()) do
						if character:IsA("Model") and not character.Name:find("Hasan") then
							local humanoid = character:FindFirstChildOfClass("Humanoid")
							local humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
							if humanoid and humanoidRootPart and humanoid.Health > 0 then
								local magnitude = (humanoidRootPart.Position - vector2).Magnitude
								if magnitude <= 180 then
									local pos = character.Name:find("Skeleton")
									local isEnemies = instance.Name == "Enemies"
									if Players:GetPlayerFromCharacter(character) == nil and (pos or isEnemies or magnitude <= 90) and magnitude < nearestDistance then
										nearestDistance = magnitude
										nearestCharacter = character
									end
								end
							end
						end
					end
				end
			end
			return nearestCharacter
		end
		setDesc("Quest 4: Scanning and defeating Skeletons in crypt...")
		local deadline2 = tick() + 120
		local count = 0
		while _G.AutoHiddenEvents and tick() < deadline2 and not checkState4() and (not rescueHasan or not (rescueHasan.Completed or not (not rescueHasan.Progress or not (rescueHasan.Progress >= 1)))) do
			local character = getNearestInstance2()
			if character then
				count = 0
				setDesc("Quest 4: Defeating " .. character.Name .. "...")
				fireRegisterAttack(character, 30, false, 35)
				task.wait(0.2)
			else
				count += 1
				if not ((not rescueHasan or not (rescueHasan.Completed or not (not rescueHasan.Progress or not (rescueHasan.Progress >= 1)))) and not (count >= 25)) then
					break
				end
				if count % 8 == 0 then
					if rescueHasan then
						pcall(function()
							rescueHasan:FireServer("StartWaves")
						end)
					end
					if bonusMomentsRemoteEvent then
						pcall(function()
							bonusMomentsRemoteEvent:FireServer("Rescue Hasan", "StartWaves")
						end)
					end
				end
				destroyDisableMovement()
				runLoadModule()
				createBodyVelocity(CFrame.new(vector2 + Vector3.new(0, 6, 0)), 15)
				task.wait(0.5)
			end
		end
		if rescueHasan then
			pcall(function()
				rescueHasan:FireServer("Interact")
			end)
		end
		if bonusMomentsRemoteEvent then
			pcall(function()
				bonusMomentsRemoteEvent:FireServer("Rescue Hasan", "Interact")
			end)
		end
		task.wait(0.5)
	end
	setDesc("Quest 4: Flying to Desert town to complete quest with Hasan...")
	local cframe = CFrame.new(862.2, 5, 4453.7)
	createBodyVelocity(cframe)
	task.wait(0.8)
	local NPCManager = nil
	pcall(function()
		NPCManager = require(ReplicatedStorage.NPCManager)
	end)
	if NPCManager then
		local npC = NPCManager.getNPCsByName("Hasan")[1]
		if npC and npC:getIfInteractable() then
			pcall(function()
				NPCManager.startDialogue(npC)
			end)
			task.wait(0.5)
			if DialogueController and DialogueController.Active then
				local activeDialogue = DialogueController.getActiveDialogue()
				local current = activeDialogue and activeDialogue:getCurrent()
				local options = current and current._options
				if options and #options > 0 then
					pcall(function()
						DialogueController.select(options[1])
					end)
				end
				task.wait(0.5)
				pcall(function()
					DialogueController.close()
				end)
			end
		end
	end
	loadModule()
	task.wait(0.5)
	return checkState4()
end
local function fireRegisterHit()
	loadModule()
	local function loadModule2()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Desert/Archaeologist's Tablet"] ~= true) and (not list4 or list4["Sea1/Desert/Archaeologist's Tablet"] ~= true)) then
			return true
		end
		local done = false
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local archaeologistSTablet = loadedMoments and loadedMoments["Archaeologist's Tablet"]
				if archaeologistSTablet and (archaeologistSTablet.Completed == true or archaeologistSTablet.Completions and archaeologistSTablet.Completions > 0) then
					done = true
				end
			end
		end)
		return done
	end
	if not loadModule2() then
		local function getChild()
			local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if not (humanoid) then
				return nil
			end
			if type(equipTool) == "function" then
				pcall(function()
					equipTool("Melee")
				end)
				task.wait(0.15)
			end
			for _, child in ipairs(character:GetChildren()) do
				if child:IsA("Tool") then
					if child.Name == "Godhuman" then
						return child
					end
					if child.Name:find("Melee") then
						return child
					end
					if child.Name:find("Combat") then
						return child
					end
					if child.Name:find("human") then
						return child
					end
					if child.Name:find("Claw") then
						return child
					end
					if child.Name:find("Karate") then
						return child
					end
					if child.Name:find("Step") then
						return child
					end
					if child.Name:find("Dragon") then
						return child
					end
				end
			end
			local backpack = localPlayer:FindFirstChild("Backpack")
			if backpack then
				for _, child in ipairs(backpack:GetChildren()) do
					if child:IsA("Tool") then
						if child.Name == "Godhuman" then
							humanoid:EquipTool(child)
							task.wait(0.3)
							return child
						end
						if child.Name:find("Melee") then
							humanoid:EquipTool(child)
							task.wait(0.3)
							return child
						end
						if child.Name:find("Combat") then
							humanoid:EquipTool(child)
							task.wait(0.3)
							return child
						end
						if child.Name:find("human") then
							humanoid:EquipTool(child)
							task.wait(0.3)
							return child
						end
						if child.Name:find("Claw") then
							humanoid:EquipTool(child)
							task.wait(0.3)
							return child
						end
						if child.Name:find("Karate") then
							humanoid:EquipTool(child)
							task.wait(0.3)
							return child
						end
						if child.Name:find("Step") then
							humanoid:EquipTool(child)
							task.wait(0.3)
							return child
						end
						if child.Name:find("Dragon") then
							humanoid:EquipTool(child)
							task.wait(0.3)
							return child
						end
					end
				end
				for _, child in ipairs(backpack:GetChildren()) do
					if child:IsA("Tool") then
						humanoid:EquipTool(child)
						task.wait(0.3)
						return child
					end
				end
			end
			return character:FindFirstChildOfClass("Tool")
		end
		local function clickMouse(position)
			local character = localPlayer.Character
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart and position then
				humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position, Vector3.new(position.X, humanoidRootPart.Position.Y, position.Z))
			end
			pcall(function()
				local VirtualInputManager = game:GetService("VirtualInputManager")
				VirtualInputManager:SendMouseButtonEvent(500, 500, 0, true, game, 1)
				task.wait(0.04)
				VirtualInputManager:SendMouseButtonEvent(500, 500, 0, false, game, 1)
			end)
			pcall(function()
				if mouse1click then
					mouse1click()
				end
			end)
			if character then
				local tool = character:FindFirstChildOfClass("Tool")
				if tool then
					pcall(function()
						tool:Activate()
					end)
				end
			end
		end
		setDesc("Quest 5: Flying to Archaeologist's Tablet ruins (Desert)...")
		local cframe = CFrame.new(1270.5, 26, 4646.7)
		createBodyVelocity(cframe)
		task.wait(0.5)
		local archaeologistSTablet = workspace:FindFirstChild("Archaeologist's Tablet") or workspace.Map:FindFirstChild("Desert") and workspace.Map.Desert:FindFirstChild("Archaeologist's Tablet")
		if not archaeologistSTablet or not archaeologistSTablet:FindFirstChild("Pillars") then
			task.wait(2)
			archaeologistSTablet = workspace:FindFirstChild("Archaeologist's Tablet") or workspace.Map:FindFirstChild("Desert") and workspace.Map.Desert:FindFirstChild("Archaeologist's Tablet")
		end
		if not archaeologistSTablet or not archaeologistSTablet:FindFirstChild("Pillars") then
			setDesc("Quest 5: Archaeologist's Tablet ruins not found in Workspace.")
			return false
		end
		local pillars = {}
		for _, pillar in ipairs(archaeologistSTablet.Pillars:GetChildren()) do
			if pillar:IsA("Model") then
				table.insert(pillars, pillar)
			end
		end
		table.sort(pillars, function(object, object2)
			return (tonumber(string.match(object.Name, "%d+")) or 0) < (tonumber(string.match(object2.Name, "%d+")) or 0)
		end)
		for _, pillar in ipairs(pillars) do
			if not _G.AutoHiddenEvents then
				break
			end
			local attribute = pillar:GetAttribute("NumHits") or 0
			if attribute < 3 then
				local stone = pillar:FindFirstChild("Stone") or pillar.PrimaryPart or pillar:FindFirstChildWhichIsA("BasePart")
				if stone then
					setDesc(string.format("Quest 5: Excavating %s (Hits: %d/3)...", pillar.Name, attribute))
					local cframe2 = CFrame.new(stone.Position + Vector3.new(0, 1.5, 2.5), stone.Position)
					createBodyVelocity(cframe2)
					task.wait(0.3)
					getChild()
					local startTime = tick()
					local attribute3 = attribute
					while _G.AutoHiddenEvents do
						if not (((pillar:GetAttribute("NumHits") or 0) < 3) and tick() - startTime < 10) then
							break
						end
						getChild()
						clickMouse(stone.Position)
						pcall(function()
							local RegisterHit = require(ReplicatedStorage.Modules.Net):RemoteEvent("RegisterHit")
							for _, child in ipairs(pillar:GetChildren()) do
								if child.Name:find("SandLayer") and child:IsA("BasePart") then
									RegisterHit:FireServer(child)
								end
							end
						end)
						task.wait(0.4)
						local attribute2 = pillar:GetAttribute("NumHits") or 0
						if attribute2 ~= attribute3 then
							attribute3 = attribute2
							setDesc(string.format("Quest 5: %s hit confirmed (%d/3)!", pillar.Name, attribute2))
						end
					end
				end
			end
		end
		setDesc("Quest 5: Excavated all 8 ancient pillars! Completing...")
		task.wait(3)
		if not loadModule2() then
			local cframe2 = CFrame.new(931.4, 5, 4198.2)
			createBodyVelocity(cframe2)
			task.wait(0.8)
			pcall(function()
				local NPCManager = require(ReplicatedStorage.NPCManager)
				local npCsByName = NPCManager.getNPCsByName("Desert Adventurer")
				if npCsByName and #npCsByName > 0 and npCsByName[1]:getIfInteractable() then
					NPCManager.startDialogue(npCsByName[1])
					task.wait(0.5)
					local DialogueController = require(ReplicatedStorage.DialogueController)
					if DialogueController.Active then
						local activeDialogue = DialogueController.getActiveDialogue()
						local current = activeDialogue and activeDialogue:getCurrent()
						local options = current and current._options
						if options and #options > 0 then
							DialogueController.select(options[1])
						end
						task.wait(0.5)
						DialogueController.close()
					end
				end
			end)
			task.wait(1)
			local module2 = loadModule2()
			if module2 then
				setDesc("Quest 5: Successfully completed Archaeologist's Tablet quest!")
			end
			return module2
		end
		setDesc("Quest 5: Successfully completed Archaeologist's Tablet quest!")
	end
	return true
end
local function invokePricklyHarvest()
	loadModule()
	local function loadModule2()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Desert/Prickly Harvest"] ~= true) and (not list4 or list4["Sea1/Desert/Prickly Harvest"] ~= true)) then
			return true
		end
		local done = false
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local pricklyHarvest = loadedMoments and loadedMoments["Prickly Harvest"]
				if pricklyHarvest then
					if pricklyHarvest.Completed == true then
						done = true
					elseif pricklyHarvest.Completions and pricklyHarvest.Completions > 0 then
						done = true
					end
				end
			end
		end)
		return done
	end
	if loadModule2() then
		return true
	end
	local function getChild()
		local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not (humanoid) then
			return nil
		end
		if type(equipTool) == "function" then
			pcall(function()
				equipTool("Melee")
			end)
			task.wait(0.15)
		end
		for _, child in ipairs(character:GetChildren()) do
			if child:IsA("Tool") then
				if child.Name == "Godhuman" then
					return child
				end
				if child.Name:find("Melee") then
					return child
				end
				if child.Name:find("Combat") then
					return child
				end
				if child.Name:find("human") then
					return child
				end
				if child.Name:find("Claw") then
					return child
				end
				if child.Name:find("Karate") then
					return child
				end
				if child.Name:find("Step") then
					return child
				end
				if child.Name:find("Dragon") then
					return child
				end
			end
		end
		local backpack = localPlayer:FindFirstChild("Backpack")
		if backpack then
			for _, child in ipairs(backpack:GetChildren()) do
				if child:IsA("Tool") then
					if child.Name == "Godhuman" then
						humanoid:EquipTool(child)
						task.wait(0.3)
						return child
					end
					if child.Name:find("Melee") then
						humanoid:EquipTool(child)
						task.wait(0.3)
						return child
					end
					if child.Name:find("Combat") then
						humanoid:EquipTool(child)
						task.wait(0.3)
						return child
					end
					if child.Name:find("human") then
						humanoid:EquipTool(child)
						task.wait(0.3)
						return child
					end
					if child.Name:find("Claw") then
						humanoid:EquipTool(child)
						task.wait(0.3)
						return child
					end
					if child.Name:find("Karate") then
						humanoid:EquipTool(child)
						task.wait(0.3)
						return child
					end
					if child.Name:find("Step") then
						humanoid:EquipTool(child)
						task.wait(0.3)
						return child
					end
					if child.Name:find("Dragon") then
						humanoid:EquipTool(child)
						task.wait(0.3)
						return child
					end
				end
			end
			for _, child in ipairs(backpack:GetChildren()) do
				if child:IsA("Tool") then
					humanoid:EquipTool(child)
					task.wait(0.3)
					return child
				end
			end
		end
		return character:FindFirstChildOfClass("Tool")
	end
	local function clickMouse(position)
		local character = localPlayer.Character
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
		if humanoidRootPart and position then
			humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position, Vector3.new(position.X, humanoidRootPart.Position.Y, position.Z))
		end
		pcall(function()
			local VirtualInputManager = game:GetService("VirtualInputManager")
			VirtualInputManager:SendMouseButtonEvent(500, 500, 0, true, game, 1)
			task.wait(0.04)
			VirtualInputManager:SendMouseButtonEvent(500, 500, 0, false, game, 1)
		end)
		pcall(function()
			if mouse1click then
				mouse1click()
			end
		end)
		if character then
			local tool = character:FindFirstChildOfClass("Tool")
			if tool then
				pcall(function()
					tool:Activate()
				end)
			end
		end
	end
	setDesc("Quest 6: Flying to Desert Merchant...")
	local cframe = CFrame.new(862, 5.5, 4452)
	createBodyVelocity(cframe)
	task.wait(0.5)
	local BonusMomentsController = nil
	pcall(function()
		BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
	end)
	local pricklyHarvest = BonusMomentsController and BonusMomentsController.GetLoadedMoments and BonusMomentsController.GetLoadedMoments()["Prickly Harvest"]
	local response = nil
	if pricklyHarvest then
		pcall(function()
			local response2, invokeServerResult = pricklyHarvest:InvokeServer("Interact")
			response = response2
		end)
	end
	if response == "Unavailable" then
		setDesc("Quest 6: Cactus has not bloomed yet (Server Cooldown). Skipping...")
		pcall(function()
			Fluent:Notify({
				Title = "Secret Quest 6 (Prickly Harvest)",
				Content = "Cactus has not bloomed yet (Server Cooldown). Wait for bloom cycle or hop server!",
				Duration = 5,
			})
		end)
		values2["Sea1/Desert/Prickly Harvest"] = tick() + 60
		task.wait(1)
		return false
	end
	local state = false
	if pricklyHarvest then
		pcall(function()
			state = pricklyHarvest:InvokeServer("TurnInReady") == true
		end)
	end
	if response == "Reward" or response == "Completed" or state then
		setDesc("Quest 6: Submitting 10 cactus flowers to Desert Merchant...")
		local NPCManager = nil
		pcall(function()
			NPCManager = require(ReplicatedStorage.NPCManager)
		end)
		local npCsByName = NPCManager and NPCManager.getNPCsByName("Desert Merchant")
		if (not (not npCsByName or not (#npCsByName > 0))) and npCsByName[1]:getIfInteractable() then
			pcall(function()
				NPCManager.startDialogue(npCsByName[1])
			end)
			task.wait(0.5)
			local DialogueController = nil
			pcall(function()
				DialogueController = require(ReplicatedStorage.DialogueController)
			end)
			if DialogueController and DialogueController.Active then
				local activeDialogue = DialogueController.getActiveDialogue()
				local current = activeDialogue and activeDialogue:getCurrent()
				local options = current and current._options
				if options and #options > 0 then
					pcall(function()
						DialogueController.select(options[1])
					end)
				end
				task.wait(0.5)
				pcall(function()
					DialogueController.close()
				end)
			end
		end
		destroyController()
		task.wait(1)
		return loadModule2()
	end
	if response == "StartQuest" then
		setDesc("Quest 6: Accepting cactus flower harvesting quest...")
		local DialogueController = nil
		pcall(function()
			DialogueController = require(ReplicatedStorage.DialogueController)
		end)
		local NPCManager = nil
		pcall(function()
			NPCManager = require(ReplicatedStorage.NPCManager)
		end)
		local npCsByName = NPCManager and NPCManager.getNPCsByName("Desert Merchant")
		if npCsByName and #npCsByName > 0 and npCsByName[1]:getIfInteractable() then
			pcall(function()
				NPCManager.startDialogue(npCsByName[1])
			end)
			task.wait(0.5)
			local deadline = tick() + 5
			while true do
				if not (tick() < deadline) or not DialogueController or not DialogueController.Active then
					pcall(function()
						if DialogueController and DialogueController.Active then
							DialogueController.close()
						end
					end)
					break
				end
				local activeDialogue = DialogueController.getActiveDialogue()
				local current = activeDialogue and activeDialogue:getCurrent()
				local options = current and current._options
				if options and #options > 0 then
					pcall(function()
						DialogueController.select(options[1])
					end)
				end
				task.wait(0.4)
			end
		end
		task.wait(0.5)
		destroyController()
	end
	destroyController()
	task.wait(0.3)
	local function getTreeType()
		local list = {}
		local desert = workspace.Map:FindFirstChild("Desert")
		local cacti = desert and desert:FindFirstChild("Cacti")
		if cacti then
			for _, child in ipairs(cacti:GetChildren()) do
				if child:IsA("Model") and child:GetAttribute("TreeType") == "Cactus" then
					table.insert(list, child)
				end
			end
		end
		if #list == 0 then
			for _, descendant in ipairs(workspace:GetDescendants()) do
				if descendant:IsA("Model") and descendant.Name == "Cactus" and descendant:GetAttribute("TreeType") == "Cactus" then
					table.insert(list, descendant)
				end
			end
		end
		return list
	end
	local deadline = tick() + 180
	while _G.AutoHiddenEvents and tick() < deadline do
		local condition2 = false
		if pricklyHarvest then
			pcall(function()
				condition2 = pricklyHarvest:InvokeServer("TurnInReady") == true
			end)
		end
		if condition2 then
			break
		end
		local list = getTreeType()
		if #list == 0 then
			task.wait(2)
			list = getTreeType()
			if #list == 0 then
				if pricklyHarvest then
					pcall(function()
						response = pricklyHarvest:InvokeServer("Interact")
					end)
					if response == "Unavailable" then
						break
					end
				end
				task.wait(2)
			end
		end
		for _, instance in ipairs(list) do
			if not (_G.AutoHiddenEvents and (not pricklyHarvest or pricklyHarvest:InvokeServer("TurnInReady") ~= true)) then
				break
			end
			local position = instance:GetPivot().Position
			setDesc(string.format("Quest 6: Flying to harvest cactus at (%.0f, %.0f, %.0f)...", position.X, position.Y, position.Z))
			local cframe2 = CFrame.new(position + Vector3.new(0, 1.5, 3), position)
			createBodyVelocity(cframe2)
			destroyController()
			task.wait(0.2)
			getChild()
			local startTime = tick()
			while _G.AutoHiddenEvents and instance.Parent do
				if not (tick() - startTime < 4) then
					break
				end
				getChild()
				clickMouse(position)
				pcall(function()
					local RegisterHit = require(ReplicatedStorage.Modules.Net):RemoteEvent("RegisterHit")
					for _, descendant in ipairs(instance:GetDescendants()) do
						if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
							RegisterHit:FireServer(descendant)
						end
					end
				end)
				task.wait(0.4)
				if pricklyHarvest and pricklyHarvest:InvokeServer("TurnInReady") == true then
					break
				end
			end
			task.wait(0.3)
		end
		task.wait(0.5)
	end
	setDesc("Quest 6: Flying back to submit flowers to Desert Merchant...")
	createBodyVelocity(cframe)
	task.wait(0.5)
	local NPCManager = nil
	pcall(function()
		NPCManager = require(ReplicatedStorage.NPCManager)
	end)
	local npCsByName = NPCManager and NPCManager.getNPCsByName("Desert Merchant")
	if npCsByName and #npCsByName > 0 and npCsByName[1]:getIfInteractable() then
		pcall(function()
			NPCManager.startDialogue(npCsByName[1])
		end)
		task.wait(0.5)
		local DialogueController = nil
		pcall(function()
			DialogueController = require(ReplicatedStorage.DialogueController)
		end)
		if DialogueController and DialogueController.Active then
			local activeDialogue = DialogueController.getActiveDialogue()
			local current = activeDialogue and activeDialogue:getCurrent()
			local options = current and current._options
			if options and #options > 0 then
				pcall(function()
					DialogueController.select(options[1])
				end)
			end
			task.wait(0.5)
			pcall(function()
				DialogueController.close()
			end)
		end
	end
	if pricklyHarvest then
		pcall(function()
			pricklyHarvest:InvokeServer("Interact")
		end)
	end
	destroyController()
	task.wait(1)
	local module2 = loadModule2()
	if module2 then
		setDesc("Quest 6: Successfully completed Prickly Harvest quest!")
	end
	return module2
end
local function autoHiddenEventsLoop()
	loadModule()
	local function loadModule2()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Colosseum/Legendary Creator Statues"] ~= true) and (not list4 or list4["Sea1/Colosseum/Legendary Creator Statues"] ~= true)) then
			return true
		end
		local done = false
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local legendaryCreatorStatues = loadedMoments and loadedMoments["Legendary Creator Statues"]
				if legendaryCreatorStatues and (legendaryCreatorStatues.Completed == true or legendaryCreatorStatues.Completions and legendaryCreatorStatues.Completions > 0) then
					done = true
				end
			end
		end)
		return done
	end
	if loadModule2() then
		return true
	end
	local melee = {
		Type = "Melee",
		Name = "Melee",
		FallbackPos = Vector3.new(-1392.6, 12.4, -2791.4),
		ModelName = "Melee1",
	}
	local sword = {
		Type = "Sword",
		Name = "Sword",
		FallbackPos = Vector3.new(-1312.6, 12.7, -2932.1),
		ModelName = "Sword1",
	}
	local gun = {
		Type = "Gun",
		Name = "Gun",
		FallbackPos = Vector3.new(-1397.6, 12.4, -2844.7),
		ModelName = "Gun1",
	}
	local fruit = {
		Type = "Fruit",
		Name = "Fruit",
		FallbackPos = Vector3.new(-1265.4, 12.5, -2872.7),
		ModelName = "Fruit1",
	}
	local items = { melee, sword, gun, fruit }
	local function getFoundItem(name, modelName, fallbackPos)
		local PodiumClient = nil
		pcall(function()
			PodiumClient = require(ReplicatedStorage.ClientComponents.PodiumClient)
		end)
		local foundItem = nil
		local model, game2
		if not PodiumClient or not PodiumClient.GetAll then
			model = foundItem
			game2 = game
			for _, podium in ipairs(game2:GetService("CollectionService"):GetTagged("Podium")) do
				if podium.Name == modelName then
					model = podium
					break
				end
				if podium.Name:find(name) then
					model = podium
					break
				end
			end
		else
			for _, item in ipairs(PodiumClient:GetAll()) do
				if item.Name == name then
					foundItem = item
					break
				end
				if item.Model and item.Model.Name:find(name) then
					foundItem = item
					break
				end
			end
			model = foundItem and foundItem.Model
			if not model then
				game2 = game
				for _, podium in ipairs(game2:GetService("CollectionService"):GetTagged("Podium")) do
					if podium.Name == modelName then
						model = podium
						break
					end
					if podium.Name:find(name) then
						model = podium
						break
					end
				end
			end
		end
		local position
		if not (model) then
			local colosseum = workspace.Map:FindFirstChild("Colosseum")
			if colosseum then
				model = colosseum:FindFirstChild(modelName, true) or colosseum:FindFirstChild(name, true)
				if model then
					position = model:GetPivot().Position
					return foundItem, model, position
				end
				model = workspace:FindFirstChild(modelName, true)
				position = fallbackPos
				if model then
					position = model:GetPivot().Position
					return foundItem, model, position
				end
				if foundItem and foundItem.Instance then
					position = foundItem.Instance.Position
				end
			else
				model = workspace:FindFirstChild(modelName, true)
				position = fallbackPos
				if model then
					position = model:GetPivot().Position
					return foundItem, model, position
				end
				if foundItem and foundItem.Instance then
					position = foundItem.Instance.Position
				end
			end
		elseif model then
			position = model:GetPivot().Position
		else
			model = workspace:FindFirstChild(modelName, true)
			position = fallbackPos
			if model then
				position = model:GetPivot().Position
				return foundItem, model, position
			end
			if foundItem and foundItem.Instance then
				position = foundItem.Instance.Position
			end
		end
		return foundItem, model, position
	end
	local function checkFoundItem(foundItem, instance)
		if not (not foundItem or foundItem.Freed ~= true) then
			return true
		end
		if instance then
			local core = instance:FindFirstChild("Core", true)
			if core then
				for _, child in ipairs(core:GetChildren()) do
					if child:IsA("ParticleEmitter") and child.Enabled then
						return true
					end
				end
			end
		end
		return false
	end
	local function getChild(type_)
		local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not (humanoid) then
			return nil
		end
		local function fromChild(child, type_2)
			if not child or not child:IsA("Tool") then
				return false
			end
			local toolTip = child.ToolTip or ""
			local name = child.Name
			if type_2 == "Melee" then
				return toolTip == "Melee" or name == "Godhuman" or name == "Combat" or name:find("Melee") or name:find("human") or name:find("Claw") or name:find("Karate") or name:find("Step") or name:find("Dragon")
			end
			if type_2 == "Sword" then
				return toolTip == "Sword"
			end
			if type_2 == "Gun" then
				return toolTip == "Gun"
			end
			if type_2 == "Fruit" then
				return toolTip == "Blox Fruit" or toolTip == "Fruit" or child:FindFirstChild("Fruit") or name:find("Fruit") or child:GetAttribute("Fruit") ~= nil
			end
			return false
		end
		for _, child in ipairs(character:GetChildren()) do
			if fromChild(child, type_) then
				return child
			end
		end
		humanoid:UnequipTools()
		task.wait(0.15)
		local backpack = localPlayer:FindFirstChild("Backpack")
		if backpack then
			for _, child in ipairs(backpack:GetChildren()) do
				if fromChild(child, type_) then
					humanoid:EquipTool(child)
					task.wait(0.25)
					return child
				end
			end
		end
		if type_ == "Gun" then
			pcall(function()
				local commF = ReplicatedStorage.Remotes:FindFirstChild("CommF_")
				if commF then
					for _, name in ipairs({ "Flintlock", "Slingshot", "Musket", "Acidum Rifle", "Kabucha", "Bizarre Rifle", "Cannon" }) do
						commF:InvokeServer("LoadItem", name)
						task.wait(0.2)
						local backpack2 = localPlayer:FindFirstChild("Backpack")
						if backpack2 and backpack2:FindFirstChild(name) then
							humanoid:EquipTool(backpack2[name])
							task.wait(0.25)
							return
						end
					end
				end
			end)
		end
		if type_ == "Sword" then
			pcall(function()
				local commF = ReplicatedStorage.Remotes:FindFirstChild("CommF_")
				if commF then
					for _, name in ipairs({ "Katana", "Cutlass", "Dual Katana", "Iron Mace", "Triple Katana" }) do
						commF:InvokeServer("LoadItem", name)
						task.wait(0.2)
						local backpack2 = localPlayer:FindFirstChild("Backpack")
						if backpack2 and backpack2:FindFirstChild(name) then
							humanoid:EquipTool(backpack2[name])
							task.wait(0.25)
							return
						end
					end
				end
			end)
		end
		for _, child in ipairs(character:GetChildren()) do
			if fromChild(child, type_) then
				return child
			end
		end
		return character:FindFirstChildOfClass("Tool")
	end
	local function fireRegisterAttack2(instance, position, type_)
		local character = localPlayer.Character
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
		if humanoidRootPart and position then
			humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position, Vector3.new(position.X, humanoidRootPart.Position.Y, position.Z))
			humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
		end
		local tool = character and character:FindFirstChildOfClass("Tool")
		if tool then
			pcall(function()
				tool:Activate()
			end)
		end
		pcall(function()
			local VirtualInputManager = game:GetService("VirtualInputManager")
			VirtualInputManager:SendMouseButtonEvent(500, 500, 0, true, game, 1)
			task.wait(0.04)
			VirtualInputManager:SendMouseButtonEvent(500, 500, 0, false, game, 1)
		end)
		pcall(function()
			if mouse1click then
				mouse1click()
			end
		end)
		pcall(function()
			local RegisterAttack = require(ReplicatedStorage.Modules.Net):RemoteEvent("RegisterAttack")
			if RegisterAttack then
				RegisterAttack:FireServer(0.4)
			end
		end)
		if type_ == "Gun" then
			pcall(function()
				local ShootGunEvent = require(ReplicatedStorage.Modules.Net):RemoteEvent("ShootGunEvent")
				if ShootGunEvent then
					local primaryPart = instance and (instance.PrimaryPart or instance:FindFirstChildWhichIsA("BasePart")) or nil
					ShootGunEvent:FireServer(position, { primaryPart })
				end
			end)
		end
		pcall(function()
			local RegisterHit = require(ReplicatedStorage.Modules.Net):RemoteEvent("RegisterHit")
			if RegisterHit and instance then
				for _, descendant in ipairs(instance:GetDescendants()) do
					if descendant:IsA("BasePart") and (not ((not (descendant:HasTag("M1HitRegistry") or descendant.Name == "podium")) and descendant.Name ~= "PodiumTouchBox" and descendant.Name ~= "RootPart")) then
						RegisterHit:FireServer(descendant)
					end
				end
			end
		end)
	end
	setDesc("Quest 7: Flying to Colosseum...")
	createBodyVelocity(CFrame.new(-1350, 35, -2860), 10)
	destroyController()
	task.wait(1.5)
	for _, item in ipairs(items) do
		if not _G.AutoHiddenEvents then
			break
		end
		local foundItem, model, position = getFoundItem(item.Name, item.ModelName, item.FallbackPos)
		if checkFoundItem(foundItem, model) then
			setDesc(string.format("Quest 7: Statue %s already lit, skipping.", item.Name))
		else
			setDesc(string.format("Quest 7: Flying to activate statue %s (%s)...", item.Name, item.Type))
			createBodyVelocity(CFrame.new(position + Vector3.new(0, 1.2, 2.4), position), 5)
			destroyController()
			task.wait(0.2)
			getChild(item.Type)
			local startTime = tick()
			while _G.AutoHiddenEvents do
				if not (tick() - startTime < 6) then
					break
				end
				getChild(item.Type)
				fireRegisterAttack2(model, position, item.Type)
				task.wait(0.4)
				if checkFoundItem(foundItem, model) then
					setDesc(string.format("Quest 7: Statue %s lit up successfully!", item.Name))
					break
				end
			end
			task.wait(0.4)
		end
	end
	setDesc("Quest 7: Waiting for 4 statues activation sequence to complete...")
	task.wait(2.5)
	destroyController()
	task.wait(1)
	local module2 = loadModule2()
	if module2 then
		setDesc("Quest 7: Successfully completed Legendary Creator Statues quest!")
	end
	return module2
end
local function getLoadedMoments2()
	loadModule()
	local function loadModule3()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Colosseum/Crowd Favorite"] ~= true) then
			return true
		end
		if list4 and list4["Sea1/Colosseum/Crowd Favorite"] == true then
			return true
		end
		local done = false
		local function loadModule2()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local crowdFavorite = loadedMoments and loadedMoments["Crowd Favorite"]
				if crowdFavorite and (crowdFavorite.Completed == true or crowdFavorite.Completions and crowdFavorite.Completions > 0) then
					done = true
				end
			end
		end
		pcall(loadModule2)
		return done
	end
	if loadModule3() then
		return true
	end
	local function getCheckStateResult()
		return checkState3()
	end
	if not (getCheckStateResult()) then
		setDesc("Quest 8: No spectators in Colosseum stands. Skipping...")
		values2["Sea1/Colosseum/Crowd Favorite"] = tick() + 300
		return false
	end
	local cframe = CFrame.new(-1733.5, 28, -3231.8)
	setDesc("Quest 8: Flying to Colosseum arena...")
	createBodyVelocity(cframe, 10)
	destroyController()
	task.wait(1.5)
	if not getCheckStateResult() then
		task.wait(0.5)
		if not getCheckStateResult() then
			setDesc("Quest 8: No spectators in the stands (Server Cooldown). Skipping...")
			values2["Sea1/Colosseum/Crowd Favorite"] = tick() + 300
			return false
		end
	end
	local list = {}
	local done = false
	pcall(function()
		local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
		local getLoadedMoments = BonusMomentsController.GetLoadedMoments
		local crowdFavorite
		if getLoadedMoments then
			local loadedMoments = BonusMomentsController.GetLoadedMoments()
			crowdFavorite = loadedMoments and loadedMoments["Crowd Favorite"]
		else
			crowdFavorite = getLoadedMoments
		end
		if crowdFavorite and crowdFavorite.MomentData and crowdFavorite.MomentData.RemoteEvents then
			local remoteEvents = crowdFavorite.MomentData.RemoteEvents
			if not crowdFavorite._Hooked then
				crowdFavorite._Hooked = true
				local showTarget = remoteEvents.ShowTarget
				remoteEvents.ShowTarget = function(value, value2)
					if typeof(value2) == "Instance" then
						table.insert(list, value2)
					end
					if showTarget then
						showTarget(value, value2)
					end
				end
				local succeeded = remoteEvents.Succeeded
				remoteEvents.Succeeded = function(...)
					done = true
					if succeeded then
						succeeded(...)
					end
				end
			end
		end
	end)
	local function getNeedsBillboard()
		local list2 = {}
		local seen = {}
		for _, item in ipairs(list) do
			if not (not item or not item.Parent or seen[item]) then
				seen[item] = true
				table.insert(list2, item)
			end
		end
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("BillboardGui") then
				local imageLabel = descendant:FindFirstChildWhichIsA("ImageLabel", true)
				if imageLabel and not (not imageLabel.Image:find("79077297788441") and not tostring(imageLabel.Image):find("79077297788441")) then
					local parent = descendant.Parent
					if not (not parent or seen[parent]) then
						seen[parent] = true
						table.insert(list2, parent)
					end
				end
			elseif not (descendant:GetAttribute("NeedsBillboard") ~= true or seen[descendant]) then
				seen[descendant] = true
				table.insert(list2, descendant)
			end
		end
		return list2
	end
	local function fireRegisterAttack2(item)
		local primaryPart = item
		if item:IsA("Model") then
			primaryPart = item.PrimaryPart or item:FindFirstChildWhichIsA("BasePart") or item
		end
		if not primaryPart or not primaryPart:IsA("BasePart") then
			return
		end
		local position = primaryPart.Position
		createBodyVelocity(CFrame.new(position + Vector3.new(0, 1.5, 3), position), 3)
		local character = localPlayer.Character
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
		if humanoidRootPart then
			humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position, Vector3.new(position.X, humanoidRootPart.Position.Y, position.Z))
			humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
		end
		local tool = character and character:FindFirstChildOfClass("Tool")
		if tool then
			pcall(function()
				tool:Activate()
			end)
		end
		pcall(function()
			local VirtualInputManager = game:GetService("VirtualInputManager")
			VirtualInputManager:SendMouseButtonEvent(500, 500, 0, true, game, 1)
			task.wait(0.04)
			VirtualInputManager:SendMouseButtonEvent(500, 500, 0, false, game, 1)
		end)
		pcall(function()
			if mouse1click then
				mouse1click()
			end
		end)
		pcall(function()
			local Net = require(ReplicatedStorage.Modules.Net)
			local RegisterAttack = Net:RemoteEvent("RegisterAttack")
			if RegisterAttack then
				RegisterAttack:FireServer(0.4)
			end
			local ShootGunEvent = Net:RemoteEvent("ShootGunEvent")
			if ShootGunEvent then
				ShootGunEvent:FireServer(position, { primaryPart })
			end
			local RegisterHit = Net:RemoteEvent("RegisterHit")
			if RegisterHit then
				RegisterHit:FireServer(primaryPart)
				for _, descendant in ipairs(item:GetDescendants()) do
					if descendant:IsA("BasePart") then
						RegisterHit:FireServer(descendant)
					end
				end
			end
		end)
	end
	setDesc("Quest 8: Spectators have arrived! Shooting target dummies...")
	local deadline = tick() + 45
	while not (not _G.AutoHiddenEvents or not (tick() < deadline) or done or loadModule3()) do
		local list2 = getNeedsBillboard()
		if #list2 > 0 then
			for _, item in ipairs(list2) do
				if not _G.AutoHiddenEvents or done or loadModule3() then
					break
				end
				if item.Parent then
					setDesc("Quest 8: Shooting target dummy...")
					fireRegisterAttack2(item)
					task.wait(0.3)
				end
			end
		else
			createBodyVelocity(cframe, 2)
			task.wait(0.4)
		end
		if (not (getCheckStateResult() or #list2 ~= 0)) and tick() - deadline > -35 then
			break
		end
	end
	setDesc("Quest 8: Waiting for crowd cheering and roses...")
	task.wait(3)
	destroyController()
	task.wait(1)
	local module3 = loadModule3()
	if module3 then
		setDesc("Quest 8: Successfully completed Crowd Favorite quest!")
	end
	return module3
end
local function fireBonusMoments()
	loadModule()
	local function loadModule2()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Colosseum/King's Apprentice"] ~= true) and (not list4 or list4["Sea1/Colosseum/King's Apprentice"] ~= true)) then
			return true
		end
		local done = false
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local kingSApprentice = loadedMoments and loadedMoments["King's Apprentice"]
				if kingSApprentice and (kingSApprentice.Completed == true or kingSApprentice.Completions and kingSApprentice.Completions > 0) then
					done = true
				end
			end
		end)
		return done
	end
	if loadModule2() then
		return true
	end
	local cframe = CFrame.new(-1851, 96, -3337.6)
	createBodyVelocity(cframe, 8)
	destroyController()
	task.wait(1.5)
	local colosseumEmperor = workspace.NPCs:FindFirstChild("Colosseum Emperor") or workspace.NPCs:FindFirstChild("ColosseumEmperor")
	if colosseumEmperor then
		local humanoidRootPart = colosseumEmperor:FindFirstChild("HumanoidRootPart") or colosseumEmperor.PrimaryPart
		if humanoidRootPart then
			createBodyVelocity(CFrame.new(humanoidRootPart.Position + Vector3.new(0, 2, 4), humanoidRootPart.Position), 4)
			task.wait(0.5)
		end
	end
	pcall(function()
		local DialogueController = require(ReplicatedStorage:FindFirstChild("DialogueController"))
		if DialogueController and DialogueController.Active then
			local activeDialogue = DialogueController.getActiveDialogue()
			if activeDialogue then
				local current = activeDialogue:getCurrent()
				local options = current and current._options
				if options and #options > 0 then
					pcall(function()
						DialogueController.select(options[1])
					end)
				end
			end
		end
	end)
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("King's Apprentice", "Interact")
	end
	task.wait(1.2)
	local vector = Vector3.new(-1726.6, 11.5, -3250.5)
	local cframe2 = CFrame.new(vector)
	createBodyVelocity(cframe2)
	task.wait(0.6)
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("King's Apprentice", "StartMatch")
	end
	task.wait(1.5)
	local deadline = tick() + 180
	local lastTime4 = tick()
	while not (not _G.AutoHiddenEvents or not (tick() < deadline) or loadModule2()) do
		local BonusMomentsController = nil
		pcall(function()
			BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
		end)
		local kingSApprentice = BonusMomentsController and BonusMomentsController:GetLoadedMoments() and BonusMomentsController:GetLoadedMoments()["King's Apprentice"]
		if not (not kingSApprentice or not (kingSApprentice.Completed or not (not kingSApprentice.Progress or not (kingSApprentice.Progress >= 1)))) then
			break
		end
		local list = {}
		for _, character in ipairs(findEnemies()) do
			if isAlive2(character) then
				local humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
				if humanoidRootPart then
					local magnitude = (humanoidRootPart.Position - vector).Magnitude
					local name = character.Name:lower()
					if magnitude <= 180 or name:find("gladiator") or name:find("apprentice") or name:find("challenger") or name:find("champion") or name:find("king") then
						table.insert(list, { mob = character, dist = magnitude })
					end
				end
			end
		end
		if #list > 0 then
			table.sort(list, function(object, object2)
				return object.dist < object2.dist
			end)
			for _, item in ipairs(list) do
				if not _G.AutoHiddenEvents or loadModule2() then
					break
				end
				if isAlive2(item.mob) then
					fireRegisterAttack(item.mob, 35)
					lastTime4 = tick()
				end
			end
		else
			createBodyVelocity(CFrame.new(vector + Vector3.new(0, 16, 0)), 3)
			task.wait(0.5)
			if tick() - lastTime4 > 12 then
				if bonusMomentsRemoteEvent then
					bonusMomentsRemoteEvent:FireServer("King's Apprentice", "StartMatch")
				end
				lastTime4 = tick()
			end
		end
		task.wait(0.3)
	end
	createBodyVelocity(cframe, 5)
	task.wait(0.5)
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("King's Apprentice", "Report")
	end
	task.wait(2)
	loadModule(true)
	destroyController()
	return (loadModule2())
end
local function fireBonusMoments2()
	loadModule()
	local function checkState4()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Frozen Village/Breaking the Ice"] ~= true) and (not list4 or list4["Sea1/Frozen Village/Breaking the Ice"] ~= true)) then
			return true
		end
		local triggered = false
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local breakingTheIce = loadedMoments and loadedMoments["Breaking the Ice"]
				if breakingTheIce then
					if breakingTheIce.Completed == true or breakingTheIce.Completions and breakingTheIce.Completions > 0 then
						triggered = true
					elseif breakingTheIce.MiscData and breakingTheIce.MiscData.Broken == true then
						triggered = true
					end
				end
			end
		end)
		if triggered then
			return true
		end
		return false
	end
	if checkState4() then
		setDesc("Quest 10: Frozen Village Iceberg already broken!")
		return true
	end
	local vector = Vector3.new(1450.3, 26, -1406.5)
	setDesc("Quest 10: Flying to Iceberg (Frozen Village)...")
	createBodyVelocity(CFrame.new(vector + Vector3.new(0, 10, 10)), 8)
	destroyController()
	task.wait(1)
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("Breaking the Ice", "Init")
	end
	task.wait(1)
	local iceberg = workspace:FindFirstChild("Iceberg")
	local iceRock = iceberg and (iceberg:FindFirstChild("IceRock") or iceberg:FindFirstChildWhichIsA("BasePart"))
	local startTime = tick()
	while not (not _G.AutoHiddenEvents or iceRock or not (tick() - startTime < 5)) do
		iceberg = workspace:FindFirstChild("Iceberg")
		iceRock = iceberg and (iceberg:FindFirstChild("IceRock") or iceberg:FindFirstChildWhichIsA("BasePart"))
		task.wait(0.5)
	end
	if (not iceRock or not iceberg or not iceberg.Parent) and checkState4() then
		setDesc("Quest 10: Iceberg completely shattered!")
		return true
	end
	local done = false
	local connection2 = nil
	if bonusMomentsRemoteEvent then
		connection2 = bonusMomentsRemoteEvent.OnClientEvent:Connect(function(kind, kind2)
			if kind == "Breaking the Ice" then
				if kind2 == "IcebergHit" then
				elseif kind2 == "IcebergBroken" or kind2 == "Completed" then
					done = true
				end
			end
		end)
	end
	setDesc("Quest 10: Equipping Melee to break iceberg...")
	if type(equipTool) == "function" then
		equipTool("Melee")
	end
	task.wait(0.4)
	setDesc("Quest 10: Simulating Melee M1 attacks to break iceberg...")
	local VirtualInputManager = game:GetService("VirtualInputManager")
	local VirtualUser2 = game:GetService("VirtualUser")
	local Net = nil
	local RegisterAttack = nil
	local RegisterHit = nil
	pcall(function()
		Net = require(ReplicatedStorage.Modules.Net)
		RegisterAttack = Net:RemoteEvent("RegisterAttack")
		RegisterHit = Net:RemoteEvent("RegisterHit") or ReplicatedStorage.Modules.Net:FindFirstChild("RE/RegisterHit")
	end)
	local deadline = tick() + 35
	while not (not _G.AutoHiddenEvents or not (tick() < deadline) or done or not (not checkState4() and not (not iceberg or not iceberg.Parent or not iceRock or not iceRock.Parent))) do
		local position = iceRock.Position
		local total = position + Vector3.new(0, 2, 6)
		local part2 = getHumanoidRootPart()
		if part2 then
			part2.CFrame = CFrame.lookAt(total, position)
			handlePart(part2)
		end
		if type(equipTool) == "function" then
			equipTool("Melee")
		end
		local character = localPlayer.Character
		local tool = character and character:FindFirstChildOfClass("Tool")
		if tool then
			pcall(function()
				tool:Activate()
			end)
		end
		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(500, 500, 0, true, game, 1)
			task.wait(0.03)
			VirtualInputManager:SendMouseButtonEvent(500, 500, 0, false, game, 1)
		end)
		pcall(function()
			if mouse1click then
				mouse1click()
			end
		end)
		pcall(function()
			VirtualUser2:Button1Down(Vector2.new(500, 500), workspace.CurrentCamera.CFrame)
			task.wait(0.03)
			VirtualUser2:Button1Up(Vector2.new(500, 500), workspace.CurrentCamera.CFrame)
		end)
		pcall(function()
			if RegisterAttack then
				RegisterAttack:FireServer(0.4)
			end
			if RegisterHit then
				RegisterHit:FireServer(iceRock)
			end
		end)
		task.wait(0.2)
	end
	if connection2 then
		connection2:Disconnect()
	end
	task.wait(1.5)
	loadModule(true)
	destroyController()
	local checkStateResult = checkState4()
	if checkStateResult then
		setDesc("Quest 10: Successfully completed Breaking the Ice quest!")
	end
	return checkStateResult
end
local function fireBonusMoments3()
	loadModule()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Frozen Village/Snowman"] ~= true) then
		setDesc("Quest 11: Snowman quest already completed!")
		return true
	end
	local vector = Vector3.new(1276.8, 30, -1472.9)
	setDesc("Quest 11: Flying to Snowman location (Frozen Village)...")
	createBodyVelocity(CFrame.new(vector + Vector3.new(0, 10, 10)), 8)
	destroyController()
	task.wait(0.8)
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("Snowman", "Init")
	end
	task.wait(1)
	local snowmanStackRemote = ReplicatedStorage.Remotes:FindFirstChild("SnowmanStackRemote")
	local cframe = CFrame.new(vector)
	setDesc("Quest 11: Gathering snowballs and building Snowman...")
	for i = 1, 3 do
		if not _G.AutoHiddenEvents then
			break
		end
		if bonusMomentsRemoteEvent then
			bonusMomentsRemoteEvent:FireServer("Snowman", "GrabSnowball", i)
		end
		task.wait(0.3)
		if snowmanStackRemote then
			pcall(function()
				snowmanStackRemote:FireServer({ 15, 12, 10 }, cframe)
			end)
		end
		task.wait(0.3)
	end
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("Snowman", "Finished")
	end
	task.wait(1.5)
	loadModule(true)
	destroyController()
	local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
	local sea1FrozenVillageSnowmanMatches = requestBonusMomentReplication2 and requestBonusMomentReplication2["Sea1/Frozen Village/Snowman"] == true
	if sea1FrozenVillageSnowmanMatches then
		setDesc("Quest 11: Successfully completed Snowman quest!")
	end
	return sea1FrozenVillageSnowmanMatches
end
local function fireBonusMoments4()
	loadModule()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Frozen Village/Frozen Defense"] ~= true) and localPlayer:GetAttribute("FrozenDefenseYetiDefeated") ~= true) then
		setDesc("Quest 12: Frozen Defense already completed!")
		return true
	end
	setDesc("Quest 12: Starting Frozen Defense (Frozen Village)...")
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("Frozen Defense", "Init")
	end
	local Net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net") and require(ReplicatedStorage.Modules.Net)
	local RegisterAttack = Net and Net:RemoteEvent("RegisterAttack") or RegAttack
	local RegisterHit = Net and Net:RemoteEvent("RegisterHit") or RegHit
	local positions = {
		Vector3.new(1075.63, 29.8, -1872),
		Vector3.new(1308.2, 99.6, -1849.47),
		Vector3.new(1394.99, 104.25, -1591.82),
	}
	local bonusMomentLocations = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Ice") and workspace.Map.Ice:FindFirstChild("BonusMoment_Locations")
	for i, position2 in ipairs(positions) do
		if not _G.AutoHiddenEvents then
			break
		end
		local foundBonusMomentLocation = nil
		if bonusMomentLocations then
			for _, bonusMomentLocation in ipairs(bonusMomentLocations:GetChildren()) do
				if bonusMomentLocation.Name == "iceRock" and (bonusMomentLocation.Position - position2).Magnitude < 10 then
					foundBonusMomentLocation = bonusMomentLocation
					break
				end
			end
		end
		local position = foundBonusMomentLocation and foundBonusMomentLocation.Position or position2
		setDesc(string.format("Quest 12: Breaking protective ice block %d/3...", i))
		createBodyVelocity(CFrame.new(position + Vector3.new(0, 2, 5), position), 6)
		task.wait(0.2)
		if type(equipTool) == "function" then
			equipTool("Melee")
		end
		local startTime = tick()
		while _G.AutoHiddenEvents and tick() - startTime < 12 and (not foundBonusMomentLocation or foundBonusMomentLocation:GetAttribute("FrozenDefenseRockPresent") ~= false) do
			requestBonusMomentReplication = requestBonusMomentReplication()
			if getHumanoidRootPart then
				getHumanoidRootPart.CFrame = CFrame.lookAt(position + Vector3.new(0, 2, 5), position)
				handlePart(getHumanoidRootPart)
			end
			local character = localPlayer.Character
			local tool = character and character:FindFirstChildOfClass("Tool")
			if tool then
				pcall(function()
					tool:Activate()
				end)
			end
			pcall(function()
				VIM:SendMouseButtonEvent(500, 500, 0, true, game, 1)
				task.wait(0.02)
				VIM:SendMouseButtonEvent(500, 500, 0, false, game, 1)
			end)
			pcall(function()
				if mouse1click then
					mouse1click()
				end
			end)
			pcall(function()
				if RegisterAttack then
					RegisterAttack:FireServer(0.4)
				end
				if RegisterHit and foundBonusMomentLocation then
					RegisterHit:FireServer(foundBonusMomentLocation)
				end
			end)
			task.wait(0.18)
		end
	end
	setDesc("Quest 12: Tracking down and defeating Boss Yeti...")
	local startTime = tick()
	while _G.AutoHiddenEvents and tick() - startTime < 60 and localPlayer:GetAttribute("FrozenDefenseYetiDefeated") ~= true do
		local foundCharacter = nil
		for _, instance in ipairs({ workspace:FindFirstChild("Enemies"), workspace:FindFirstChild("Characters") }) do
			if instance then
				for _, character in ipairs(instance:GetChildren()) do
					if character.Name == "Yeti" then
						local humanoid = character:FindFirstChildOfClass("Humanoid")
						if humanoid and humanoid.Health > 0 then
							foundCharacter = character
							break
						end
					end
				end
			end
			if foundCharacter then
				break
			end
		end
		if foundCharacter then
			fireRegisterAttack(foundCharacter, 40, true)
		else
			task.wait(1)
		end
	end
	task.wait(1)
	loadModule(true)
	destroyController()
	local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
	local isFrozenDefenseYetiDefeated = requestBonusMomentReplication2 and requestBonusMomentReplication2["Sea1/Frozen Village/Frozen Defense"] == true or localPlayer:GetAttribute("FrozenDefenseYetiDefeated") == true
	if isFrozenDefenseYetiDefeated then
		setDesc("Quest 12: Successfully completed Frozen Defense quest!")
	end
	return isFrozenDefenseYetiDefeated
end
local function getNearestMonkeyThiefFootstep(...)
	loadModule()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Jungle/The Thieving Monkey"] ~= true) then
		setDesc("Quest 13: The Thieving Monkey already completed!")
		return true
	end
	local vector = Vector3.new(-1679.76, 48.74, 175.64)
	setDesc("Quest 13: Visiting Adventurer NPC at Jungle island...")
	createBodyVelocity(CFrame.new(vector + Vector3.new(0, 3, 5), vector), 8)
	destroyController()
	task.wait(0.5)
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("The Thieving Monkey", "Initialize")
	end
	task.wait(0.8)
	setDesc("Quest 13: Tracking monkey footprints (MonkeyThiefFootsteps)...")
	local CollectionService = game:GetService("CollectionService")
	local function getNearestMonkeyThiefFootstep2(...)
		local monkeyThiefFootsteps = nil
		if workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Jungle") then
			monkeyThiefFootsteps = workspace.Map.Jungle:FindFirstChild("MonkeyThiefFootsteps")
		end
		if not monkeyThiefFootsteps then
			local tagged = CollectionService:GetTagged("MonkeyThiefFootsteps")
			if tagged and #tagged > 0 then
				monkeyThiefFootsteps = tagged[1]
			end
		end
		local skip = false
		local pos = nil
		if monkeyThiefFootsteps then
			local list = {}
			for _, monkeyThiefFootstep in ipairs(monkeyThiefFootsteps:GetChildren()) do
				if monkeyThiefFootstep:IsA("BasePart") then
					table.insert(list, {
						part = monkeyThiefFootstep,
						num = tonumber(string.match(monkeyThiefFootstep.Name, "%d+")) or 0,
						pos = monkeyThiefFootstep.Position,
					})
				end
			end
			if #list > 0 then
				table.sort(list, function(object, object2)
					return object.num < object2.num
				end)
				pos = list[#list].pos
			end
			if pos then
				skip = true
			end
		end
		if not skip then
			pcall(function()
				local BonusMomentsController = ReplicatedStorage:FindFirstChild("Controllers") and ReplicatedStorage.Controllers:FindFirstChild("BonusMomentsController") and require(ReplicatedStorage.Controllers.BonusMomentsController)
				if BonusMomentsController and type(BonusMomentsController.GetLoadedMoments) == "function" then
					local loadedMoments = BonusMomentsController:GetLoadedMoments()
					local theThievingMonkey = loadedMoments and loadedMoments["The Thieving Monkey"]
					local thievingMonkeyState = theThievingMonkey and theThievingMonkey.MiscData and theThievingMonkey.MiscData._thievingMonkeyState
					if thievingMonkeyState and type(thievingMonkeyState.footprints) == "table" then
						local bestValue = -1
						for k, footprint in pairs(thievingMonkeyState.footprints) do
							local amount = tonumber(string.match(k, "%d+")) or 0
							if bestValue < amount and typeof(footprint) == "CFrame" then
								bestValue = amount
								pos = footprint.Position
							end
						end
					end
				end
			end)
			if not pos then
				return nil, nil, false
			end
		end
		local part2 = nil
		local nearestDistance = math.huge
		local iterate, iterState, iterKey = ipairs(workspace:GetDescendants())
		local callback = (function(...) local step = coroutine.wrap(function(...) coroutine.yield() for k, value, firstArgItem in ... do coroutine.yield(true, k, value, firstArgItem) end return false end) step(...) return step end)(iterate, iterState, iterKey)
		local result, _, result2 = callback()
		if not (result) then
			return nil, nil, false
		end
		local result3 = result2
		while true do
			if result3:IsA("BasePart") and result3:HasTag("M1HitRegistry") and result3.Name == "Part" and result3.Parent and result3.Parent.Name == "Trunk" then
				local magnitude = (result3.Position - pos).Magnitude
				if magnitude < nearestDistance then
					nearestDistance = magnitude
					part2 = result3
				end
			end
			local result4, _, result5 = callback()
			if not (result4) then
				if not part2 or not (nearestDistance <= 40) then
					return nil, nil, false
				end
				return part2, part2.Position, true
			end
			result3 = result5
		end
	end
	local part4 = nil
	local position4 = nil
	local state = false
	local startTime = tick()
	while tick() - startTime < 2.5 do
		part4, position4, state = getNearestMonkeyThiefFootstep2()
		if state then
			break
		end
		task.wait(0.3)
	end
	local cluster = { name = "Cluster 1", pos = Vector3.new(-1821.66, 37.7, 223.98) }
	local cluster2 = { name = "Cluster 2", pos = Vector3.new(-1508.28, 44.04, 263.44) }
	local cluster3 = { name = "Cluster 3", pos = Vector3.new(-1661.06, 35.16, -49.31) }
	local cluster4 = { name = "Cluster 4", pos = Vector3.new(-1965.93, 23.13, 228.44) }
	local cluster5 = { name = "Cluster 5", pos = Vector3.new(-1862.23, 35.16, -66.45) }
	local cluster6 = { name = "Cluster 6", pos = Vector3.new(-1577.43, 34.59, 466.84) }
	local cluster7 = { name = "Cluster 7", pos = Vector3.new(-1403.98, 35.76, 348.25) }
	local cluster8 = { name = "Cluster 8", pos = Vector3.new(-1761.22, 31.95, 492.1) }
	local cluster9 = { name = "Cluster 9", pos = Vector3.new(-1336.4, 25.67, 204.24) }
	local cluster10 = { name = "Cluster 10", pos = Vector3.new(-1464.71, 26.67, -156.64) }
	local cluster11 = { name = "Cluster 11", pos = Vector3.new(-1295.3, 23.13, 14.83) }
	local cluster12 = { name = "Cluster 12", pos = Vector3.new(-1599.35, 26.67, 587.15) }
	local cluster13 = { name = "Cluster 13", pos = Vector3.new(-2070.41, 23.13, 5.44) }
	local cluster14 = { name = "Cluster 14", pos = Vector3.new(-1867.2, 26.67, -216.62) }
	local cluster15 = { name = "Cluster 15", pos = Vector3.new(-1335.45, 25.67, 484.73) }
	local cluster16 = { name = "Cluster 16", pos = Vector3.new(-1466.61, 19.33, -428.67) }
	local cluster17 = { name = "Cluster 17", pos = Vector3.new(-1088.26, 13.39, -537.32) }
	local cluster18 = { name = "Cluster 18", pos = Vector3.new(-1311.84, 18.64, -677.3) }
	local cluster19 = { name = "Cluster 19", pos = Vector3.new(-1141.2, 24.9, -681.06) }
	local clusters = { cluster, cluster2, cluster3, cluster4, cluster5, cluster6, cluster7, cluster8, cluster9, cluster10, cluster11, cluster12, cluster13, cluster14, cluster15, cluster16, cluster17, cluster18, cluster19 }
	local list = {}
	local active2 = false
	if not state or not position4 then
		active2 = true
		setDesc("Quest 13: No footprints detected, tweening to punch trees from Cluster 1 to Cluster 19 in order...")
		for _, cluster20 in ipairs(clusters) do
			local nearestDescendant = nil
			local nearestDistance = math.huge
			for _, descendant in ipairs(workspace:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") and (descendant.Position - cluster20.pos).Magnitude < 15 then
					local magnitude = (descendant.Position - cluster20.pos).Magnitude
					if magnitude < nearestDistance then
						nearestDistance = magnitude
						nearestDescendant = descendant
					end
				end
			end
			table.insert(list, { name = cluster20.name, pos = cluster20.pos, part = nearestDescendant, maxTime = 10 })
		end
	else
		setDesc(string.format("Quest 13: Found monkey tree from footprints at (%.1f, %.1f, %.1f)!", position4.X, position4.Y, position4.Z))
		table.insert(list, { name = "Footprint Tree", pos = position4, part = part4, maxTime = 60 })
	end
	local Net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net") and require(ReplicatedStorage.Modules.Net)
	local RegisterAttack = Net and Net:RemoteEvent("RegisterAttack") or RegAttack
	local RegisterHit = Net and Net:RemoteEvent("RegisterHit") or RegHit
	local position = nil
	local isModel = nil
	local connection2 = nil
	if bonusMomentsRemoteEvent then
		connection2 = bonusMomentsRemoteEvent.OnClientEvent:Connect(function(unused, value, ...)
			local items = { ... }
			local text = tostring(value)
			if not (text ~= "HatDropped" or typeof(items[2]) ~= "CFrame") then
				position = items[2].Position
			elseif text == "MonkeyFalling" or text == "MonkeyLanded" or text == "MonkeyDefeated" then
				local instance = items[1]
				if instance and typeof(instance) == "Instance" then
					isModel = instance:IsA("Model") and instance or instance:FindFirstAncestorOfClass("Model") or instance
				end
			end
		end)
	end
	local found = false
	local amount = active2 and 2 or 1
	local count = 0
	local function checkPosition(position2)
		setDesc(string.format("Quest 13: Hat drop detected at (%.1f, %.1f, %.1f)! Rushing to pick up...", position2.X, position2.Y, position2.Z))
		createBodyVelocity(CFrame.new(position2 + Vector3.new(0, 1.5, 0)))
		task.wait(0.7)
		local startTime2 = tick()
		while true do
			if not _G.AutoHiddenEvents or not (tick() - startTime2 < 10) then
				return false
			end
			local part2 = getHumanoidRootPart()
			if part2 and (part2.Position - (position2 + Vector3.new(0, 1.5, 0))).Magnitude > 3 then
				createBodyVelocity(CFrame.new(position2 + Vector3.new(0, 1.5, 0)))
			end
			for _, prompt in ipairs(workspace:GetDescendants()) do
				if prompt:IsA("ProximityPrompt") and not (not prompt.ObjectText:find("Hat") and not prompt.ActionText:find("Pick")) and fireproximityprompt then
					fireproximityprompt(prompt)
				end
			end
			if bonusMomentsRemoteEvent then
				pcall(function()
					bonusMomentsRemoteEvent:FireServer("The Thieving Monkey", "ClaimHat")
				end)
			end
			task.wait(0.3)
			local character = localPlayer.Character
			local backpack = localPlayer:FindFirstChildOfClass("Backpack")
			if not ((not character or not character:FindFirstChild("Adventurer's Hat")) and (not backpack or not backpack:FindFirstChild("Adventurer's Hat"))) then
				break
			end
		end
		found = true
		setDesc("Quest 13: Successfully picked up Adventurer's Hat into inventory!")
		return true
	end
	local function getCharacter2(pos)
		if isModel and isModel.Parent then
			local isBasePart = isModel:IsA("BasePart") and isModel or isModel:FindFirstChild("HumanoidRootPart") or isModel.PrimaryPart or isModel:FindFirstChildWhichIsA("BasePart")
			if isBasePart and (isBasePart.Position - pos).Magnitude < 100 then
				return isModel, isBasePart
			end
		end
		for _, character in ipairs(findEnemies()) do
			if not (not character.PrimaryPart or not ((character.PrimaryPart.Position - pos).Magnitude < 80)) then
				local name = character.Name:lower()
				if (name:find("monkey") or name:find("thief") or name:find("thieving")) and isAlive2(character) then
					return character, character.PrimaryPart
				end
			end
		end
		for _, character in ipairs(workspace:GetChildren()) do
			if not character:IsA("Model") or character == localPlayer.Character then
				continue
			end
			local name = character.Name:lower()
			if (name:find("monkey") or name:find("thief")) and not name:find("spawns") then
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				local humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart or character:FindFirstChildWhichIsA("BasePart")
				if not (not humanoidRootPart or not (not not ((humanoidRootPart.Position - pos).Magnitude < 80) and (not humanoid or humanoid.Health > 0))) then
					return character, humanoidRootPart
				end
			end
		end
		return nil, nil
	end
	local function fireRegisterAttack2(character2, part2)
		setDesc("Quest 13: Thieving Monkey spotted on ground! Attacking monkey...")
		local startTime2 = tick()
		while _G.AutoHiddenEvents and tick() - startTime2 < 25 and character2 and character2.Parent do
			local humanoid = character2:IsA("Model") and character2:FindFirstChildOfClass("Humanoid")
			if not (not humanoid or not (humanoid.Health <= 0)) then
				break
			end
			local character = localPlayer.Character
			local backpack = localPlayer:FindFirstChildOfClass("Backpack")
			if not ((not character or not character:FindFirstChild("Adventurer's Hat")) and (not backpack or not backpack:FindFirstChild("Adventurer's Hat"))) then
				found = true
				break
			end
			if not (not position or not checkPosition(position)) then
				found = true
				break
			end
			local position2 = nil
			for _, instance in ipairs({ workspace:FindFirstChild("_WorldOrigin"), workspace }) do
				if instance then
					local adventurerSHat = instance:FindFirstChild("Adventurer's Hat")
					if adventurerSHat then
						position2 = adventurerSHat:IsA("BasePart") and adventurerSHat.Position or adventurerSHat:FindFirstChild("Handle") and adventurerSHat.Handle.Position or adventurerSHat:GetPivot().Position
						break
					end
				end
			end
			if not (not position2 or not checkPosition(position2)) then
				found = true
				break
			end
			if type(equipTool) == "function" then
				equipTool("Melee")
			end
			local part3 = getHumanoidRootPart()
			local position3 = part2.Position
			if part3 then
				part3.CFrame = CFrame.lookAt(position3 + Vector3.new(0, 35, 0), position3)
				handlePart(part3)
			end
			local tool = character and character:FindFirstChildOfClass("Tool")
			if tool then
				pcall(function()
					tool:Activate()
				end)
			end
			pcall(function()
				VIM:SendMouseButtonEvent(500, 500, 0, true, game, 1)
				task.wait(0.02)
				VIM:SendMouseButtonEvent(500, 500, 0, false, game, 1)
			end)
			pcall(function()
				if mouse1click then
					mouse1click()
				end
			end)
			pcall(function()
				if RegisterAttack then
					RegisterAttack:FireServer(0.4)
				end
				if RegisterHit then
					RegisterHit:FireServer(part2, { { character2, part2 } })
				end
			end)
			pcall(function()
				for _, prompt in ipairs(workspace:GetDescendants()) do
					if prompt:IsA("ProximityPrompt") and not (not prompt.ObjectText:find("Hat") and not prompt.ActionText:find("Pick")) and fireproximityprompt then
						fireproximityprompt(prompt)
					end
				end
			end)
			if bonusMomentsRemoteEvent then
				pcall(function()
					bonusMomentsRemoteEvent:FireServer("The Thieving Monkey", "ClaimHat")
				end)
			end
			task.wait(0.15)
		end
	end
	local adventurerSHat
	while not (not _G.AutoHiddenEvents or found or not (count < amount)) do
		count += 1
		if active2 and count > 1 then
			setDesc("Quest 13: Repeating Cluster 1 to Cluster 19 sequence (Round 2)...")
		end
		for i, item in ipairs(list) do
			if not (_G.AutoHiddenEvents) then
				break
			end
			local character = localPlayer.Character
			local backpack = localPlayer:FindFirstChildOfClass("Backpack")
			if not ((not character or not character:FindFirstChild("Adventurer's Hat")) and (not backpack or not backpack:FindFirstChild("Adventurer's Hat"))) then
				found = true
				break
			end
			if not (not position or not checkPosition(position)) then
				found = true
				break
			end
			local pos = item.pos
			local part2 = item.part
			if active2 then
				setDesc(string.format("Quest 13: Moving to punch %s [%d/%d] at (%.1f, %.1f, %.1f)...", item.name, i, #list, pos.X, pos.Y, pos.Z))
			else
				setDesc(string.format("Quest 13: Moving to thieving monkey tree at (%.1f, %.1f, %.1f)...", pos.X, pos.Y, pos.Z))
			end
			createBodyVelocity(CFrame.lookAt(pos + Vector3.new(0, 2, 4), pos), 8)
			task.wait(0.3)
			if type(equipTool) == "function" then
				equipTool("Melee")
			end
			task.wait(0.2)
			setDesc(string.format("Quest 13: Punching %s [%d/%d] with Melee M1 to drop Hat...", item.name, i, #list))
			local startTime2 = tick()
			while _G.AutoHiddenEvents and tick() - startTime2 < item.maxTime do
				local character2 = localPlayer.Character
				local backpack2 = localPlayer:FindFirstChildOfClass("Backpack")
				if not ((not character2 or not character2:FindFirstChild("Adventurer's Hat")) and (not backpack2 or not backpack2:FindFirstChild("Adventurer's Hat"))) then
					found = true
					break
				end
				if not (not position or not checkPosition(position)) then
					found = true
					break
				end
				local position2 = nil
				local skip2 = false
				local skip = false
				for _, instance in ipairs({ workspace:FindFirstChild("_WorldOrigin"), workspace }) do
					if instance then
						adventurerSHat = instance:FindFirstChild("Adventurer's Hat")
						if adventurerSHat then
							skip = true
							break
						end
					end
				end
				if not skip then
					skip2 = true
				end
				if not skip2 then
					position2 = adventurerSHat:IsA("BasePart") and adventurerSHat.Position or adventurerSHat:FindFirstChild("Handle") and adventurerSHat.Handle.Position or adventurerSHat:GetPivot().Position
				end
				if not (not position2 or not checkPosition(position2)) then
					found = true
					break
				end
				local character3, part5 = getCharacter2(pos)
				if character3 and part5 then
					fireRegisterAttack2(character3, part5)
					if found then
						break
					end
					if position and checkPosition(position) then
						found = true
						break
					end
				end
				if active2 and tick() - startTime2 >= 3 then
					local part3, pos2, extraNearestMonkeyThiefFootstep = getNearestMonkeyThiefFootstep2()
					if extraNearestMonkeyThiefFootstep and pos2 and (pos2 - pos).Magnitude > 25 then
						setDesc(string.format("Quest 13: Footprints detected! Switching to tree at (%.1f, %.1f, %.1f)...", pos2.X, pos2.Y, pos2.Z))
						pos = pos2
						part2 = part3
						item.pos = pos2
						item.part = part3
						item.maxTime = 60
						active2 = false
						createBodyVelocity(CFrame.lookAt(pos + Vector3.new(0, 2, 4), pos), 8)
					end
				end
				if type(equipTool) == "function" then
					equipTool("Melee")
				end
				local part3 = getHumanoidRootPart()
				if part3 then
					part3.CFrame = CFrame.lookAt(pos + Vector3.new(0, 2, 4), pos)
					handlePart(part3)
				end
				local tool = character2 and character2:FindFirstChildOfClass("Tool")
				if tool then
					pcall(function()
						tool:Activate()
					end)
				end
				pcall(function()
					VIM:SendMouseButtonEvent(500, 500, 0, true, game, 1)
					task.wait(0.02)
					VIM:SendMouseButtonEvent(500, 500, 0, false, game, 1)
				end)
				pcall(function()
					if mouse1click then
						mouse1click()
					end
				end)
				pcall(function()
					VU:Button1Down(Vector2.new(500, 500), workspace.CurrentCamera.CFrame)
					task.wait(0.02)
					VU:Button1Up(Vector2.new(500, 500), workspace.CurrentCamera.CFrame)
				end)
				pcall(function()
					if RegisterAttack then
						RegisterAttack:FireServer(0.4)
					end
					if RegisterHit and part2 then
						RegisterHit:FireServer(part2)
					end
				end)
				pcall(function()
					for _, prompt in ipairs(workspace:GetDescendants()) do
						if prompt:IsA("ProximityPrompt") and not (not prompt.ObjectText:find("Hat") and not prompt.ActionText:find("Pick up")) and fireproximityprompt then
							fireproximityprompt(prompt)
						end
					end
				end)
				if bonusMomentsRemoteEvent then
					pcall(function()
						bonusMomentsRemoteEvent:FireServer("The Thieving Monkey", "ClaimHat")
					end)
				end
				task.wait(0.18)
			end
			if found then
				break
			end
		end
	end
	if connection2 then
		pcall(function()
			connection2:Disconnect()
		end)
	end
	if found then
		setDesc("Quest 13: Hat acquired! Returning Hat to Adventurer (ReturnHat)...")
		createBodyVelocity(CFrame.new(vector + Vector3.new(0, 3, 5), vector), 8)
		task.wait(0.5)
		if bonusMomentsRemoteEvent then
			bonusMomentsRemoteEvent:FireServer("The Thieving Monkey", "ReturnHat")
		end
		task.wait(1.5)
		loadModule(true)
		destroyController()
	else
		setDesc("Quest 13: Hat not acquired this round (Hat did not drop or timed out)...")
	end
	local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
	local sea1JungleTheThievingMonkeyMatches = requestBonusMomentReplication2 and requestBonusMomentReplication2["Sea1/Jungle/The Thieving Monkey"] == true
	if sea1JungleTheThievingMonkeyMatches then
		setDesc("Quest 13: Successfully completed The Thieving Monkey quest!")
	end
	return sea1JungleTheThievingMonkeyMatches
end
local function fireBonusMoments5()
	loadModule()
	local function loadModule2()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Jungle/Zipline Repair"] ~= true) and (not list4 or list4["Sea1/Jungle/Zipline Repair"] ~= true)) then
			return true
		end
		local done = false
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local ziplineRepair = loadedMoments and loadedMoments["Zipline Repair"]
				if ziplineRepair and ziplineRepair.Completed == true then
					done = true
				end
			end
		end)
		return done
	end
	if loadModule2() then
		setDesc("Quest 14: Zipline Repair already completed!")
		loadModule()
		return true
	end
	setDesc("Quest 14: Initializing Zipline Repair...")
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("Zipline Repair", "Initialize")
	end
	task.wait(0.5)
	local vector = Vector3.new(-1237.506, -2.185, -287.535)
	local vector2 = Vector3.new(-1280.912, 78.225, -247.064)
	local vector3 = Vector3.new(-1482.841, 78.085, -15.26)
	local function getGrapplingHook()
		local character = localPlayer.Character
		local grapplingHook
		if character then
			grapplingHook = character:FindFirstChild("Grappling Hook")
			if not grapplingHook then
				grapplingHook = localPlayer.Backpack:FindFirstChild("Grappling Hook")
				return grapplingHook
			end
		else
			grapplingHook = localPlayer.Backpack:FindFirstChild("Grappling Hook")
		end
		return grapplingHook
	end
	if not getGrapplingHook() then
		setDesc("Quest 14: Moving to pick up Grappling Hook...")
		createBodyVelocity(CFrame.new(vector + Vector3.new(0, 3, 0)), 8)
		task.wait(0.5)
		local startTime = tick()
		while _G.AutoHiddenEvents and tick() - startTime < 6 and not getGrapplingHook() do
			local groundPickupGrapplingHook = workspace:FindFirstChild("GroundPickupGrapplingHook")
			if groundPickupGrapplingHook then
				local proximityPrompt = groundPickupGrapplingHook:FindFirstChildWhichIsA("ProximityPrompt", true)
				if proximityPrompt and fireproximityprompt then
					pcall(function()
						fireproximityprompt(proximityPrompt)
					end)
				end
			end
			if bonusMomentsRemoteEvent then
				bonusMomentsRemoteEvent:FireServer("Zipline Repair", "PickupTool")
			end
			task.wait(0.5)
		end
	end
	if not getGrapplingHook() then
		setDesc("Quest 14: Grappling Hook tool not found, re-initializing...")
		if bonusMomentsRemoteEvent then
			bonusMomentsRemoteEvent:FireServer("Zipline Repair", "Initialize")
			task.wait(0.5)
			bonusMomentsRemoteEvent:FireServer("Zipline Repair", "PickupTool")
		end
		getGrapplingHook()
	end
	setDesc("Quest 14: Moving to Zipline station...")
	createBodyVelocity(CFrame.lookAt(vector2 + Vector3.new(0, 3, 0), vector3), 8)
	task.wait(0.4)
	local character = localPlayer.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
	if humanoidRootPart then
		humanoidRootPart.CFrame = CFrame.lookAt(vector2 + Vector3.new(0, 3, 0), vector3)
		humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
	end
	local currentCamera = workspace.CurrentCamera
	if currentCamera then
		currentCamera.CFrame = CFrame.lookAt(vector2 + Vector3.new(0, 5, 0), vector3)
	end
	local grapplingHook = getGrapplingHook()
	if grapplingHook and humanoid and grapplingHook.Parent ~= character then
		humanoid:EquipTool(grapplingHook)
		task.wait(0.4)
	end
	local targetEndpoint = nil
	pcall(function()
		local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
		if BonusMomentsController.GetLoadedMoments then
			local loadedMoments = BonusMomentsController.GetLoadedMoments()
			local ziplineRepair = loadedMoments and loadedMoments["Zipline Repair"]
			local ziplineRepairClientState = ziplineRepair and ziplineRepair.MiscData and ziplineRepair.MiscData._ziplineRepairClientState
			if ziplineRepairClientState then
				targetEndpoint = ziplineRepairClientState._targetEndpoint
				if ziplineRepairClientState._targetPosition then
					vector3 = ziplineRepairClientState._targetPosition
				end
				if ziplineRepairClientState._sourcePosition then
					vector2 = ziplineRepairClientState._sourcePosition
				end
			end
		end
	end)
	if not targetEndpoint then
		local ziplinePair = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Jungle") and workspace.Map.Jungle:FindFirstChild("ZiplinePair")
		if ziplinePair then
			for _, child in ipairs(ziplinePair:GetChildren()) do
				if child.Name == "zipline" and (child:GetPivot().Position - vector3).Magnitude < 15 then
					targetEndpoint = child:FindFirstChild("Cube.003", true) or child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart")
					break
				end
			end
		end
	end
	local ThrowController = ReplicatedStorage:FindFirstChild("Controllers") and ReplicatedStorage.Controllers:FindFirstChild("ThrowController") and require(ReplicatedStorage.Controllers.ThrowController)
	local throwable = nil
	local grapplingHook2 = getGrapplingHook()
	if ThrowController and grapplingHook2 then
		pcall(function()
			local config = ThrowController.readConfig(grapplingHook2)
			if config and config.unwrap then
				throwable = config:unwrap()
			end
		end)
	end
	local unit = (vector3 - vector2).Unit
	local options = {
		Type = "ImpactData",
		Position = vector3,
		Normal = Vector3.new(0, 1, 0),
		InverseImpactNormal = Vector3.new(0, -1, 0),
		Hit = targetEndpoint,
		Throw = {
			Type = "ThrowData",
			UID = HttpService:GenerateGUID(false),
			Throwable = throwable,
			Thrower = localPlayer,
			Aim = { Origin = vector2, Direction = unit, Speed = 400 },
			Tags = {},
		},
		Characters = {},
	}
	setDesc("Quest 14: Repairing Zipline cable with Grappling Hook...")
	local Net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net") and require(ReplicatedStorage.Modules.Net)
	local OnItemServerHit = Net and Net:RemoteEvent("OnItemServerHit")
	for i = 1, 4 do
		if loadModule2() then
			break
		end
		grapplingHook2 = getGrapplingHook()
		if grapplingHook2 and humanoid and grapplingHook2.Parent ~= character then
			humanoid:EquipTool(grapplingHook2)
			task.wait(0.2)
		end
		if humanoidRootPart then
			humanoidRootPart.CFrame = CFrame.lookAt(vector2 + Vector3.new(0, 3, 0), vector3)
			humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
		end
		if currentCamera then
			currentCamera.CFrame = CFrame.lookAt(vector2 + Vector3.new(0, 5, 0), vector3)
		end
		if grapplingHook2 then
			pcall(function()
				grapplingHook2:Activate()
			end)
		end
		pcall(function()
			local VirtualInputManager = game:GetService("VirtualInputManager")
			local viewportSize = currentCamera and currentCamera.ViewportSize or Vector2.new(1280, 720)
			VirtualInputManager:SendMouseButtonEvent(viewportSize.X / 2, viewportSize.Y / 2, 0, true, game, 1)
			task.wait(0.05)
			VirtualInputManager:SendMouseButtonEvent(viewportSize.X / 2, viewportSize.Y / 2, 0, false, game, 1)
		end)
		if OnItemServerHit and targetEndpoint then
			OnItemServerHit:FireServer(options)
		end
		task.wait(1)
	end
	loadModule(true)
	destroyController()
	local module2 = loadModule2()
	if module2 then
		setDesc("Quest 14: Successfully completed Zipline Repair quest!")
	end
	return module2
end
local function fireBonusMoments6()
	setDesc("Quest 15: Starting Banana Tree quest check (Jungle)...")
	loadModule()
	local function checkState4()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		return requestBonusMomentReplication and requestBonusMomentReplication["Sea1/Jungle/Banana Tree"] == true
	end
	if checkState4() then
		setDesc("Quest 15 (Banana Tree) already completed!")
		return true
	end
	local checkStateResult, enemy, state, time2 = checkState2()
	if not (checkStateResult) then
		if not (state ~= "CountingDown" or not time2) then
			setDesc("Quest 15: Boss Gorilla King not yet awakened (~" .. tostring(time2.Minutes) .. " min / " .. tostring(time2.Seconds) .. "s). Skipping...")
		elseif state ~= "OtherBoss" or not time2 then
			setDesc("Quest 15: Boss Gorilla King not yet awakened (No Raid signal). Skipping to next quest...")
		else
			setDesc("Quest 15: Current awakened boss is not Gorilla King (" .. tostring(time2.Boss) .. " at " .. tostring(time2.Island) .. "). Skipping...")
		end
		values2["Sea1/Jungle/Banana Tree"] = tick() + 60
		task.wait(1)
		return false
	end
	setDesc("Quest 15: CONFIRMED GORILLA KING AWAKENED! Starting Banana Tree quest...")
	local function getEnemy()
		local enemies = workspace:FindFirstChild("Enemies")
		if enemies then
			for _, enemy2 in ipairs(enemies:GetChildren()) do
				if isAlive2(enemy2) and enemy2.Name:find("Awakened") then
					if enemy2.Name:find("Gorilla") then
						return enemy2
					end
					if enemy2.Name:find("King") then
						return enemy2
					end
				end
			end
		end
		return nil
	end
	local pos = enemy and enemy.Name:find("Awakened") and enemy or getEnemy()
	if pos then
		setDesc("Quest 15: Detected living Awakened Gorilla King (" .. pos.Name .. ")! Eliminating...")
		fireRegisterAttack(pos, 120)
		task.wait(1)
		if checkState4() then
			setDesc("Quest 15 (Banana Tree) HOÀN THÀNH THÀNH CÔNG!")
			return true
		end
	end
	local vector = Vector3.new(-1193.9, 20, -549.8)
	createBodyVelocity(CFrame.new(vector + Vector3.new(0, 15, 0)), 12)
	destroyController()
	task.wait(0.5)
	if bonusMomentsRemoteEvent then
		pcall(function()
			bonusMomentsRemoteEvent:FireServer("Banana Tree", "Initialize")
		end)
	end
	task.wait(0.8)
	local tree = nil
	local cframe = nil
	local list = {}
	local BonusMomentsController = ReplicatedStorage:FindFirstChild("Controllers") and ReplicatedStorage.Controllers:FindFirstChild("BonusMomentsController") and require(ReplicatedStorage.Controllers.BonusMomentsController)
	local bananaTree = BonusMomentsController and BonusMomentsController.GetLoadedMoments and BonusMomentsController:GetLoadedMoments()["Banana Tree"]
	local bananaTreeState = bananaTree and bananaTree.MiscData and bananaTree.MiscData._bananaTreeState
	if bananaTreeState and bananaTreeState.tree and bananaTreeState.tree.Parent then
		tree = bananaTreeState.tree
		setDesc("Quest 15: Identified Banana Tree from BonusMomentsController!")
		if bananaTreeState.pileCenter then
			cframe = CFrame.lookAt(bananaTreeState.pileCenter + Vector3.new(0, 18, 12), bananaTreeState.pileCenter + Vector3.new(0, 18, 0))
		end
	end
	if not tree then
		local instance = workspace:FindFirstChild("BananaTreeFX_" .. localPlayer.UserId)
		if instance and #instance:GetChildren() > 0 then
			local model = instance:FindFirstChildWhichIsA("Model")
			local primaryPart = model and (model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart"))
			if primaryPart then
				cframe = CFrame.lookAt(primaryPart.Position + Vector3.new(0, 0, 10), primaryPart.Position)
				tree = model.Parent
				setDesc("Quest 15: Located Banana Tree via BananaTreeFX!")
			end
		end
	end
	if not tree then
		local bananaTrees = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Jungle") and workspace.Map.Jungle:FindFirstChild("BananaTrees")
		if bananaTrees then
			local position = bananaTreeState and bananaTreeState.boss and bananaTreeState.boss:GetPivot().Position or vector
			local foundBananaTree = nil
			local nearestDistance = 1e9
			for _, bananaTree2 in ipairs(bananaTrees:GetChildren()) do
				if bananaTree2:IsA("Model") then
					local magnitude = (bananaTree2:GetPivot().Position - position).Magnitude
					if magnitude < nearestDistance then
						nearestDistance = magnitude
						foundBananaTree = bananaTree2
					end
				end
			end
			tree = foundBananaTree
			setDesc("Quest 15: Using nearest Banana Tree near Boss area (Distance " .. string.format("%.1f", nearestDistance) .. " studs)!")
		end
	end
	if tree then
		local boundingBox, size = tree:GetBoundingBox()
		if not cframe then
			local position = boundingBox.Position
			cframe = CFrame.lookAt(position + Vector3.new(0, 2, 12), position)
		end
		local CollectionService = game:GetService("CollectionService")
		for _, descendant in ipairs(tree:GetDescendants()) do
			if descendant:IsA("BasePart") and CollectionService:HasTag(descendant, "M1HitRegistry") then
				table.insert(list, descendant)
			end
		end
		if #list == 0 then
			local basePart = tree:FindFirstChildWhichIsA("BasePart", true)
			if basePart then
				table.insert(list, basePart)
			end
		end
	end
	if tree and cframe then
		setDesc("Quest 15: Approaching Banana Tree and hitting tree to shake bananas down...")
		createBodyVelocity(cframe, 12)
		local parent = getHumanoidRootPart()
		local bodyVelocity = nil
		if parent then
			bodyVelocity = Instance.new("BodyVelocity")
			bodyVelocity.Name = "BananaTreeHold"
			bodyVelocity.MaxForce = Vector3.new(1000000, 1000000, 1000000)
			bodyVelocity.Velocity = Vector3.zero
			bodyVelocity.Parent = parent
		end
		equipTool(_G.SelectWeapon or "Melee")
		local Net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net") and require(ReplicatedStorage.Modules.Net)
		local RegisterAttack = Net and Net:RemoteEvent("RegisterAttack") or RegAttack
		local reRegisterHit = Net and (Net:FindFirstChild("RE/RegisterHit") or ReplicatedStorage.Modules.Net["RE/RegisterHit"]) or RegHit
		local basePart = list[1] or tree:FindFirstChildWhichIsA("BasePart", true)
		local list2 = basePart and { { tree, basePart } } or nil
		local startTime = tick()
		while _G.AutoHiddenEvents and tick() - startTime < 30 and not checkState4() do
			if getEnemy() then
				setDesc("Quest 15: Awakened Gorilla King has stirred and awakened! Engaging boss...")
				break
			end
			if parent and (parent.Position - cframe.Position).Magnitude > 3 then
				createBodyVelocity(cframe)
			end
			local character = localPlayer.Character
			local tool = character and character:FindFirstChildOfClass("Tool")
			if tool and tool:FindFirstChild("Activated") then
				pcall(function()
					tool:Activate()
				end)
			end
			pcall(function()
				local VirtualUser2 = game:GetService("VirtualUser")
				VirtualUser2:CaptureController()
				VirtualUser2:Button1Down(Vector2.new(0, 0))
				VirtualUser2:Button1Up(Vector2.new(0, 0))
			end)
			pcall(function()
				local VirtualInputManager = game:GetService("VirtualInputManager")
				local currentCamera = workspace.CurrentCamera
				local viewportSize = currentCamera and currentCamera.ViewportSize or Vector2.new(800, 600)
				VirtualInputManager:SendMouseButtonEvent(viewportSize.X / 2, viewportSize.Y / 2, 0, true, game, 1)
				VirtualInputManager:SendMouseButtonEvent(viewportSize.X / 2, viewportSize.Y / 2, 0, false, game, 1)
			end)
			pcall(function()
				if RegisterAttack then
					RegisterAttack:FireServer(0.4)
				end
				if reRegisterHit and basePart then
					reRegisterHit:FireServer(basePart, list2)
				end
			end)
			task.wait(0.2)
		end
		if bodyVelocity then
			bodyVelocity:Destroy()
		end
	end
	local character = nil
	local deadline = tick() + 20
	while _G.AutoHiddenEvents and tick() < deadline do
		character = getEnemy()
		if character then
			break
		end
		task.wait(0.5)
	end
	if not character or not isAlive2(character) then
		setDesc("Quest 15: Awakened Gorilla King not found in area, verifying progress...")
	else
		setDesc("Quest 15: Eliminating Awakened Boss " .. character.Name .. "...")
		fireRegisterAttack(character, 120)
		task.wait(1)
	end
	destroyController()
	local checkStateResult2 = checkState4()
	if checkStateResult2 then
		setDesc("Quest 15 (Banana Tree) HOÀN THÀNH THÀNH CÔNG!")
		pcall(function()
			Fluent:Notify({
				Title = "Secret Quest 15",
				Content = "Quest Banana Tree (Awakened Gorilla King) completed!",
				Duration = 6,
			})
		end)
	else
		setDesc("Quest 15 (Banana Tree) loop ended.")
	end
	return checkStateResult2
end
local function formatTime2()
	loadModule()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Fountain/Fountain Pipe Repair"] ~= true) then
		setDesc("Quest 16: Fountain Pipe Repair already completed!")
		return true
	end
	local vector = Vector3.new(5657.1, 30, 4418.7)
	setDesc("Quest 16: Flying to Fountain (Fountain City)...")
	createBodyVelocity(CFrame.new(vector + Vector3.new(0, 15, 15)), 8)
	destroyController()
	task.wait(0.5)
	local BonusMomentsController = ReplicatedStorage:FindFirstChild("Controllers") and ReplicatedStorage.Controllers:FindFirstChild("BonusMomentsController") and require(ReplicatedStorage.Controllers.BonusMomentsController)
	local fountainPipeRepair = BonusMomentsController and BonusMomentsController.GetLoadedMoments and BonusMomentsController:GetLoadedMoments()["Fountain Pipe Repair"]
	local fountainPipeRepairState = fountainPipeRepair and fountainPipeRepair.MiscData and fountainPipeRepair.MiscData._fountainPipeRepairState
	if bonusMomentsRemoteEvent then
		pcall(function()
			bonusMomentsRemoteEvent:FireServer("Fountain Pipe Repair", "Initialize")
		end)
	end
	task.wait(0.5)
	if fountainPipeRepair and fountainPipeRepair.MiscData then
		fountainPipeRepairState = fountainPipeRepair.MiscData._fountainPipeRepairState
	end
	if type(equipTool) == "function" then
		equipTool("Melee")
	end
	local Net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net") and require(ReplicatedStorage.Modules.Net)
	local RegisterAttack = Net and Net:RemoteEvent("RegisterAttack") or RegAttack
	local RegisterHit = Net and Net:RemoteEvent("RegisterHit") or RegHit
	local names = { "Pipe1", "Pipe2", "Pipe3", "Pipe4", "Pipe5", "Pipe6", "Pipe7", "Pipe8", "Pipe9" }
	local count = 0
	while _G.AutoHiddenEvents and count < 3 do
		count += 1
		local allowed = true
		if not fountainPipeRepairState or not fountainPipeRepairState.fullyRepaired then
			for _, name in ipairs(names) do
				if not _G.AutoHiddenEvents then
					break
				end
				local pipes = fountainPipeRepairState and fountainPipeRepairState.pipes and fountainPipeRepairState.pipes[name]
				if not pipes or pipes.currentSteps ~= 0 then
					allowed = false
					local part2 = pipes and pipes.part
					if not part2 then
						local fountainPipeNodes = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("FountainPipeNodes")
						if fountainPipeNodes then
							for _, fountainPipeNode in ipairs(fountainPipeNodes:GetChildren()) do
								if fountainPipeNode:GetAttribute("FountainPipeRepairId") == name then
									part2 = fountainPipeNode
									break
								end
							end
						end
					end
					if part2 then
						setDesc(string.format("Quest 16: Aligning %s (offset: %d steps)...", name, pipes and math.abs(pipes.currentSteps) or 1))
						local position = part2.Position + Vector3.new(0, 0.5, 3)
						createBodyVelocity(CFrame.lookAt(position, part2.Position), 6)
						task.wait(0.2)
						if type(equipTool) == "function" then
							equipTool("Melee")
						end
						local parent = getHumanoidRootPart()
						local pipeFloatBV = parent and (parent:FindFirstChild("PipeFloatBV") or Instance.new("BodyVelocity"))
						if pipeFloatBV and parent then
							pipeFloatBV.Name = "PipeFloatBV"
							pipeFloatBV.MaxForce = Vector3.new(1000000, 1000000, 1000000)
							pipeFloatBV.Velocity = Vector3.zero
							pipeFloatBV.Parent = parent
						end
						local currentCamera = workspace.CurrentCamera
						local items = { { part2, part2 } }
						local count2 = 0
						local amount = pipes and pipes.maxSteps and pipes.maxSteps * 2 or 8
						while _G.AutoHiddenEvents and count2 < amount do
							if not (not pipes or pipes.currentSteps ~= 0) then
								setDesc(string.format("Quest 16: %s successfully aligned (currentSteps == 0)!", name))
								break
							end
							count2 += 1
							if parent then
								parent.CFrame = CFrame.lookAt(position, part2.Position)
								handlePart(parent)
							end
							if currentCamera then
								currentCamera.CFrame = CFrame.lookAt(position + Vector3.new(0, 1, 0), part2.Position)
							end
							local character = localPlayer.Character
							local tool = character and character:FindFirstChildOfClass("Tool")
							if tool then
								pcall(function()
									tool:Activate()
								end)
							end
							pcall(function()
								if mouse1click then
									mouse1click()
								end
							end)
							pcall(function()
								VU:Button1Down(Vector2.new(500, 500), currentCamera and currentCamera.CFrame or workspace.CurrentCamera.CFrame)
								task.wait(0.02)
								VU:Button1Up(Vector2.new(500, 500), currentCamera and currentCamera.CFrame or workspace.CurrentCamera.CFrame)
							end)
							task.wait(0.05)
							pcall(function()
								if RegisterAttack then
									RegisterAttack:FireServer(0.4)
								end
							end)
							task.wait(0.05)
							pcall(function()
								if RegisterHit then
									RegisterHit:FireServer(part2, items)
									RegisterHit:FireServer(part2)
								end
							end)
							task.wait(0.3)
						end
						if pipeFloatBV and pipeFloatBV.Parent then
							pipeFloatBV:Destroy()
						end
						task.wait(0.2)
					end
				end
			end
			if not (allowed or not (not fountainPipeRepairState or not fountainPipeRepairState.fullyRepaired)) then
				continue
			end
		end
		break
	end
	setDesc("Quest 16: All 9 pipes aligned! Flying to boat to trigger launch...")
	task.wait(1.5)
	local grandBrigade = workspace:FindFirstChild("Grand Brigade")
	local fakeVehicleSeat = grandBrigade and grandBrigade:FindFirstChild("FakeVehicleSeat")
	if fakeVehicleSeat then
		createBodyVelocity(CFrame.new(fakeVehicleSeat.Position + Vector3.new(0, 2, 0)), 8)
		task.wait(1)
	else
		createBodyVelocity(CFrame.new(vector + Vector3.new(0, 25, 0)), 8)
		task.wait(0.5)
	end
	if not (not fountainPipeRepair or type(fountainPipeRepair.InvokeServer) ~= "function") then
		pcall(function()
			fountainPipeRepair:InvokeServer("TurnIn")
		end)
	elseif bonusMomentsRemoteFunction then
		pcall(function()
			bonusMomentsRemoteFunction:InvokeServer("Fountain Pipe Repair", "TurnIn")
		end)
	end
	task.wait(2)
	loadModule(true)
	destroyController()
	local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
	local sea1FountainFountainPipeRepairMatches = requestBonusMomentReplication2 and requestBonusMomentReplication2["Sea1/Fountain/Fountain Pipe Repair"] == true
	if sea1FountainFountainPipeRepairMatches then
		setDesc("Quest 16: Successfully completed Fountain Pipe Repair quest!")
	end
	return sea1FountainFountainPipeRepairMatches
end
local function checkState4()
	return true
end
local function formatTime3()
	loadModule()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Fountain/Sewer Gangs"] ~= true) then
		setDesc("Quest 18: Sewer Gangs already completed!")
		return true
	end
	local vector = Vector3.new(5627.33, 75.34, 3881.39)
	local vector2 = Vector3.new(5626.85, 73.55, 3881.27)
	local vector3 = Vector3.new(-276.2, -546.1, -127.5)
	local vector4 = Vector3.new(-252.8, -564.6, 10.1)
	local vector5 = Vector3.new(-128.3, -564.6, 10.1)
	local vector6 = Vector3.new(-128.3, -564.6, 208.6)
	local vector7 = Vector3.new(-290.5, -564.6, 208.5)
	local vector8 = Vector3.new(-454, -554.2, 208.2)
	local function checkState5()
		local part2 = getHumanoidRootPart()
		return part2 and part2.Position.Y < -400
	end
	local function getCraneBonus()
		local craneBonus = workspace.Map:FindFirstChild("Fountain") and workspace.Map.Fountain:FindFirstChild("Cranes") and workspace.Map.Fountain.Cranes:FindFirstChild("CraneBonus")
		local platform = craneBonus and craneBonus:FindFirstChild("Platform")
		local sewerEntrancePromptAttachment = platform and platform:FindFirstChild("SewerEntrancePromptAttachment")
		return craneBonus, sewerEntrancePromptAttachment and sewerEntrancePromptAttachment:FindFirstChild("SewerEntrancePrompt")
	end
	local function getChildren()
		local children = {}
		local childSet = {}
		local function getPlayerFromPart(character)
			if not character or not character:IsA("Model") or childSet[character] then
				return
			end
			if character == localPlayer.Character or Players:GetPlayerFromCharacter(character) then
				return
			end
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
			if humanoid and humanoidRootPart and humanoid.Health > 0 and humanoidRootPart.Position.Y < -400 then
				childSet[character] = true
				table.insert(children, character)
			end
		end
		local enemies = workspace:FindFirstChild("Enemies")
		if enemies then
			for _, enemy in ipairs(enemies:GetChildren()) do
				getPlayerFromPart(enemy)
			end
		end
		local sewerEnemyRooms = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("SewerEnemyRooms")
		if sewerEnemyRooms then
			for _, sewerEnemyRoom in ipairs(sewerEnemyRooms:GetChildren()) do
				getPlayerFromPart(sewerEnemyRoom)
			end
		end
		local characters = workspace:FindFirstChild("Characters")
		if characters then
			for _, character in ipairs(characters:GetChildren()) do
				getPlayerFromPart(character)
			end
		end
		for _, character in ipairs(workspace:GetChildren()) do
			if not (not character:IsA("Model") or childSet[character]) then
				getPlayerFromPart(character)
			end
		end
		return children
	end
	local function getCharacters(value)
		local list2 = getChildren()
		local characters = {}
		for _, character in ipairs(list2) do
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
			if humanoidRootPart then
				local position = humanoidRootPart.Position
				if value == 1 then
					if (position - vector3).Magnitude <= 180 or (position - vector4).Magnitude <= 150 or position.Z <= 45 then
						table.insert(characters, character)
					end
				elseif value == 2 then
					if ((position - vector5).Magnitude <= 160 or (position - vector6).Magnitude <= 160 or position.Z > 20 and position.Z < 220) and position.X > -240 then
						table.insert(characters, character)
					end
				elseif value == 3 and ((position - vector7).Magnitude <= 220 or (position - vector8).Magnitude <= 200 or position.X <= -230 and position.Z > 100) then
					table.insert(characters, character)
				end
			end
		end
		return characters
	end
	local function getPart(value)
		local text = "BreakableWall" .. tostring(value)
		local map = workspace:FindFirstChild("Map")
		local sewerSystem = map and map:FindFirstChild("SewerSystem")
		if sewerSystem then
			local breakableWalls = sewerSystem:FindFirstChild("BreakableWalls")
			if breakableWalls then
				local instance = breakableWalls:FindFirstChild(text, true)
				if instance then
					return instance:IsA("BasePart") and instance or instance:IsA("Model") and (instance.PrimaryPart or instance:FindFirstChildWhichIsA("BasePart"))
				end
			end
			local instance = sewerSystem:FindFirstChild(text, true)
			if instance then
				return instance:IsA("BasePart") and instance or instance:IsA("Model") and (instance.PrimaryPart or instance:FindFirstChildWhichIsA("BasePart"))
			end
		end
		local instance = workspace:FindFirstChild(text, true)
		if instance then
			return instance:IsA("BasePart") and instance or instance:IsA("Model") and (instance.PrimaryPart or instance:FindFirstChildWhichIsA("BasePart"))
		end
		return nil
	end
	local function formatTime4(value, vector10, other)
		local part2 = getPart(value)
		if (not (not part2 or not part2.Parent)) and not (part2.Transparency >= 0.9) and part2.CanCollide then
			setDesc(string.format("Quest 18: Breaking BreakableWall%d with M1 attacks...", value))
			local startTime = tick()
			local amount = other or 25
			local Net = nil
			local RegisterAttack = nil
			local reRegisterHit = nil
			pcall(function()
				Net = require(ReplicatedStorage.Modules.Net)
				RegisterAttack = Net:RemoteEvent("RegisterAttack")
				reRegisterHit = Net:FindFirstChild("RE/RegisterHit") or ReplicatedStorage.Modules.Net["RE/RegisterHit"]
			end)
			while true do
				if not _G.AutoHiddenEvents or not (tick() - startTime < amount) then
					return true
				end
				local part3 = getPart(value)
				if not part3 or not part3.Parent then
					setDesc(string.format("Quest 18: BreakableWall%d shattered!", value))
					return true
				end
				if not (not (part3.Transparency >= 0.9) and part3.CanCollide) then
					break
				end
				local part4 = getHumanoidRootPart()
				if not part4 or not isAlive() then
					return true
				end
				equipTool(_G.SelectWeapon or "Melee")
				local position = part3.Position
				local vector9 = Vector3.new(0, 0, 1)
				if vector10 then
					local offset = vector10 - position
					if offset.Magnitude > 0.1 then
						vector9 = offset.Unit
					end
				end
				local total = position + vector9 * 3.5
				local cframe = CFrame.lookAt(total, position)
				if (part4.Position - total).Magnitude > 3 then
					createBodyVelocity(cframe)
				end
				pcall(function()
					if RegisterAttack then
						RegisterAttack:FireServer(0.4)
					end
					if reRegisterHit then
						reRegisterHit:FireServer(part3, { { part3, part3 } })
					end
					local character = Players.LocalPlayer.Character
					local tool = character and character:FindFirstChildOfClass("Tool")
					if tool then
						tool:Activate()
					end
				end)
				task.wait(0.12)
			end
			setDesc(string.format("Quest 18: BreakableWall%d shattered!", value))
		end
		return true
	end
	local function checkState6(value, key, list2, other)
		setDesc(string.format("Quest 18: [%s] Waiting for enemies to spawn...", key))
		local startTime = tick()
		while _G.AutoHiddenEvents and tick() - startTime < 8 and not (#getCharacters(value) > 0) do
			task.wait(0.5)
		end
		setDesc(string.format("Quest 18: [%s] Eliminating all gang members...", key))
		local lastTime4 = tick()
		local amount = other or 55
		local amount2 = 1
		while true do
			if not _G.AutoHiddenEvents or not (tick() - lastTime4 < amount) then
				return true
			end
			local list = getCharacters(value)
			if #list > 0 then
				for _, character in ipairs(list) do
					if not _G.AutoHiddenEvents then
						break
					end
					if isAlive2(character) then
						setDesc(string.format("Quest 18: [%s] Defeating %s...", key, character.Name))
						fireRegisterAttack(character, 25)
						lastTime4 = tick()
					end
				end
			else
				if list2 and #list2 > 0 then
					createBodyVelocity(CFrame.new(list2[amount2] + Vector3.new(0, 4, 0)), 3)
					amount2 = amount2 % #list2 + 1
				end
				task.wait(1.5)
				if #getCharacters(value) == 0 then
					task.wait(1)
					if #getCharacters(value) == 0 then
						break
					end
				end
			end
			task.wait(0.2)
		end
		setDesc(string.format("Quest 18: [%s] All enemies cleared!", key))
		return true
	end
	if not checkState5() then
		setDesc("Quest 18: Flying to Fountain City Sewer Crane platform...")
		createBodyVelocity(CFrame.new(vector + Vector3.new(0, 3, 0)), 8)
		destroyController()
		task.wait(0.5)
		getHumanoidRootPart()
		local instance, sewerEntrancePrompt = getCraneBonus()
		if not (instance and instance:GetAttribute("SewerEntranceLifted") == true or sewerEntrancePrompt and sewerEntrancePrompt.Enabled == true) then
			local startTime = tick()
			while not (not _G.AutoHiddenEvents or checkState5()) do
				local instance2, sewerEntrancePrompt2 = getCraneBonus()
				if instance2 and instance2:GetAttribute("SewerEntranceLifted") == true or sewerEntrancePrompt2 and sewerEntrancePrompt2.Enabled == true then
					setDesc("Quest 18: Sewer Crane is now unlocked! Preparing to lift crane...")
					break
				end
				local elapsed = math.floor(tick() - startTime)
				local Lighting = game:GetService("Lighting")
				setDesc(string.format("Quest 18: Waiting on crane platform for nightfall/crane unlock... (Time: %s | %.1fh | Waited: %ds)", Lighting.TimeOfDay, Lighting.ClockTime, elapsed))
				local part2 = getHumanoidRootPart()
				if part2 and (part2.Position - vector).Magnitude > 6 then
					createBodyVelocity(CFrame.new(vector + Vector3.new(0, 1, 0)))
				end
				task.wait(1.5)
			end
			if not _G.AutoHiddenEvents then
				return false
			end
		end
		local craneBonus, sewerEntrancePrompt2 = getCraneBonus()
		local isSewerEntranceLifted = craneBonus and craneBonus:GetAttribute("SewerEntranceLifted") == true
		getHumanoidRootPart()
		while not (not _G.AutoHiddenEvents or checkState5() or isSewerEntranceLifted) do
			local prompt
			craneBonus, prompt = getCraneBonus()
			if craneBonus and craneBonus:GetAttribute("SewerEntranceLifted") == true then
				break
			end
			if not prompt or not prompt.Enabled then
				setDesc("Quest 18: Waiting for crane prompt to activate...")
			else
				setDesc("Quest 18: Pulling Sewer Crane lever (Auto Lift Crane)...")
				local sewerEntrancePromptAttachment = craneBonus.Platform:FindFirstChild("SewerEntrancePromptAttachment")
				createBodyVelocity(CFrame.new((sewerEntrancePromptAttachment and sewerEntrancePromptAttachment.WorldPosition or vector) + Vector3.new(0, 1, 0)), 1)
				task.wait(0.1)
				pcall(function()
					prompt.HoldDuration = 0
					if fireproximityprompt then
						fireproximityprompt(prompt, 0)
						fireproximityprompt(prompt)
					end
				end)
			end
			task.wait(1)
			isSewerEntranceLifted = craneBonus and craneBonus:GetAttribute("SewerEntranceLifted") == true
		end
		local startTime = tick()
		while _G.AutoHiddenEvents and tick() - startTime < 6 and not checkState5() do
			task.wait(0.5)
		end
		local isSewerEntranceLifted2 = craneBonus and craneBonus:GetAttribute("SewerEntranceLifted") == true
		if not (checkState5() or not isSewerEntranceLifted2) then
			setDesc("Quest 18: Stepping into the open sewer hatch...")
			createBodyVelocity(CFrame.new(vector2), 4)
			task.wait(1.5)
		end
		if not checkState5() then
			return false
		end
	end
	local farmDistance = _G.FarmDistance
	_G.FarmDistance = 35
	setDesc("Quest 18: Entered sewers. Navigating to Room 1 entrance...")
	createBodyVelocity(CFrame.new(vector3 + Vector3.new(0, 4, 0)), 4)
	destroyController()
	task.wait(1)
	if _G.AutoHiddenEvents then
		checkState6(1, "Room 1", { vector3, vector4 }, 60)
		if _G.AutoHiddenEvents then
			if #getCharacters(1) > 0 then
				checkState6(1, "Room 1", { vector3, vector4 }, 30)
			end
			if _G.AutoHiddenEvents then
				setDesc("Quest 18: Room 1 cleared! Locating & Breaking BreakableWall1...")
				if not getPart(1) then
					local vector9 = Vector3.new(-190.5, -564.6, 10.1)
					createBodyVelocity(CFrame.new(vector9 + Vector3.new(-4, 2, 0), vector9), 3)
				end
				formatTime4(1, vector4, 25)
				task.wait(0.5)
				if _G.AutoHiddenEvents then
					setDesc("Quest 18: Advancing into Room 2...")
					createBodyVelocity(CFrame.new(vector5 + Vector3.new(0, 4, 0)), 4)
					task.wait(0.5)
					if _G.AutoHiddenEvents then
						checkState6(2, "Room 2", { vector5, vector6 }, 60)
						if _G.AutoHiddenEvents then
							if #getCharacters(2) > 0 then
								checkState6(2, "Room 2", { vector5, vector6 }, 30)
							end
							if _G.AutoHiddenEvents then
								setDesc("Quest 18: Room 2 cleared! Locating & Breaking BreakableWall2...")
								if not getPart(2) then
									local vector9 = Vector3.new(-209.4, -564.6, 208.5)
									createBodyVelocity(CFrame.new(vector9 + Vector3.new(4, 2, 0), vector9), 3)
								end
								formatTime4(2, vector6, 25)
								task.wait(0.5)
								if _G.AutoHiddenEvents then
									setDesc("Quest 18: Advancing into Boss Room...")
									createBodyVelocity(CFrame.new(vector7 + Vector3.new(0, 4, 0)), 4)
									task.wait(0.5)
									if not (_G.AutoHiddenEvents) then
										_G.FarmDistance = farmDistance
										return false
									end
									checkState6(3, "Boss Room", { vector7, vector8 }, 75)
									setDesc("Quest 18: Waiting for SewerTreasureChest to appear...")
									local startTime = tick()
									local sewerTreasureChest = nil
									local sewerTreasureHitbox = nil
									while _G.AutoHiddenEvents and tick() - startTime < 20 do
										sewerTreasureChest = workspace:FindFirstChild("SewerTreasureChest") or workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("SewerTreasureChest", true)
										sewerTreasureHitbox = workspace:FindFirstChild("SewerTreasureHitbox") or workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("SewerTreasureHitbox", true)
										if sewerTreasureChest or sewerTreasureHitbox then
											break
										end
										task.wait(0.5)
									end
									if not (not sewerTreasureHitbox or not sewerTreasureHitbox:IsA("BasePart")) then
										setDesc("Quest 18: Touching Sewer Treasure hitbox...")
										createBodyVelocity(CFrame.new(sewerTreasureHitbox.Position + Vector3.new(0, 2, 0)), 3)
										task.wait(0.5)
									elseif sewerTreasureChest and sewerTreasureChest.PrimaryPart then
										setDesc("Quest 18: Touching Sewer Treasure chest...")
										createBodyVelocity(CFrame.new(sewerTreasureChest.PrimaryPart.Position + Vector3.new(0, 2, 0)), 3)
										task.wait(0.5)
									end
									if bonusMomentsRemoteFunction then
										pcall(function()
											bonusMomentsRemoteFunction:InvokeServer("Sewer Gangs", "ClaimTreasure")
										end)
									end
									task.wait(2)
									loadModule(true)
									destroyController()
									_G.FarmDistance = farmDistance
									local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
									local sea1FountainSewerGangsMatches = requestBonusMomentReplication2 and requestBonusMomentReplication2["Sea1/Fountain/Sewer Gangs"] == true
									if sea1FountainSewerGangsMatches then
										setDesc("Quest 18: Successfully completed Sewer Gangs quest!")
									end
									return sea1FountainSewerGangsMatches
								end
							end
							_G.FarmDistance = farmDistance
							return false
						end
					end
					_G.FarmDistance = farmDistance
					return false
				end
			end
			_G.FarmDistance = farmDistance
			return false
		end
	end
	_G.FarmDistance = farmDistance
	return false
end
local function getFound()
	loadModule()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Magma Village/Evil Slimes"] ~= true) then
		setDesc("Quest 19: Evil Slimes already completed!")
		return true
	end
	local vector = Vector3.new(-5857, 78.5, 8776)
	local done = false
	local found = false
	local part2 = nil
	local count = 0
	local connection2 = nil
	if bonusMomentsRemoteEvent then
		connection2 = bonusMomentsRemoteEvent.OnClientEvent:Connect(function(kind, kind2, value)
			if kind == "Evil Slimes" then
				if kind2 == "Setup" then
					if typeof(value) == "CFrame" then
						part2 = value
					end
				elseif kind2 == "BattleStarted" then
					done = true
				elseif kind2 == "GeyserHit" then
					count += 1
				elseif kind2 == "Completed" or kind2 == "Finale" then
					found = true
				end
			end
		end)
	end
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("Evil Slimes", "Initialize")
	end
	task.wait(0.5)
	local function getEnemies()
		local enemies2 = {}
		local enemies = workspace:FindFirstChild("Enemies")
		if enemies then
			for _, enemy in ipairs(enemies:GetChildren()) do
				if enemy:IsA("Model") and not (enemy.Name ~= "Evil Slime" and not enemy.Name:find("Slime")) and isAlive2(enemy) then
					table.insert(enemies2, enemy)
				end
			end
		end
		return enemies2
	end
	local function getSlimeGeyser()
		local slimeGeyser = nil
		local map = workspace:FindFirstChild("Map")
		local magma = map and (map:FindFirstChild("Magma") or map:FindFirstChild("Magma Village") or map:FindFirstChild("Volcano"))
		local bonusMomentLocations = magma and magma:FindFirstChild("BonusMoment_Locations", true)
		if not (bonusMomentLocations or not map) then
			bonusMomentLocations = map:FindFirstChild("BonusMoment_Locations", true)
		end
		if bonusMomentLocations then
			slimeGeyser = bonusMomentLocations:FindFirstChild("SlimeGeyser")
		end
		if not (slimeGeyser or not magma) then
			slimeGeyser = magma:FindFirstChild("SlimeGeyser", true)
		end
		if not (slimeGeyser or not map) then
			slimeGeyser = map:FindFirstChild("SlimeGeyser", true)
		end
		if not slimeGeyser then
			for _, descendant in ipairs(workspace:GetDescendants()) do
				if descendant.Name == "SlimeGeyser" then
					slimeGeyser = descendant
					break
				end
			end
		end
		local list = {}
		local rock = nil
		if slimeGeyser then
			local rock001 = slimeGeyser:FindFirstChild("Rock.001") or slimeGeyser:FindFirstChild("Rock", true)
			local cubeCell006 = slimeGeyser:FindFirstChild("Cube_cell.006") or slimeGeyser:FindFirstChild("Cube_cell", true)
			local lava001 = slimeGeyser:FindFirstChild("Lava.001") or slimeGeyser:FindFirstChild("Lava", true)
			if rock001 and rock001:IsA("BasePart") then
				rock = rock001
				table.insert(list, rock001)
			end
			if cubeCell006 and cubeCell006:IsA("BasePart") then
				rock = rock or cubeCell006
				table.insert(list, cubeCell006)
			end
			if lava001 and lava001:IsA("BasePart") then
				rock = rock or lava001
				table.insert(list, lava001)
			end
			for _, descendant in ipairs(slimeGeyser:GetDescendants()) do
				if not (not descendant:IsA("BasePart") or table.find(list, descendant)) then
					table.insert(list, descendant)
					rock = rock or descendant
				end
			end
		end
		local terrain = workspace:FindFirstChildOfClass("Terrain") or workspace.Terrain
		local slimeGeyserVent = terrain and terrain:FindFirstChild("SlimeGeyserVent")
		if slimeGeyserVent and slimeGeyserVent:IsA("BasePart") then
			table.insert(list, slimeGeyserVent)
			rock = rock or slimeGeyserVent
		end
		return slimeGeyser, list, rock
	end
	local function getChild()
		local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not (humanoid) then
			return nil
		end
		if type(equipTool) == "function" then
			pcall(function()
				equipTool("Melee")
			end)
			task.wait(0.15)
		end
		for _, child in ipairs(character:GetChildren()) do
			if child:IsA("Tool") then
				if child.ToolTip == "Melee" or child.ToolTip == "Combat" then
					return child
				end
				if child.Name:find("Melee") then
					return child
				end
				if child.Name:find("Combat") then
					return child
				end
				if child.Name:find("human") then
					return child
				end
				if child.Name:find("Karate") then
					return child
				end
				if child.Name:find("Claw") then
					return child
				end
				if child.Name:find("Step") then
					return child
				end
				if child.Name:find("Dragon") then
					return child
				end
			end
		end
		local backpack = localPlayer:FindFirstChild("Backpack")
		if backpack then
			for _, child in ipairs(backpack:GetChildren()) do
				if child:IsA("Tool") then
					if child.ToolTip == "Melee" or child.ToolTip == "Combat" then
						humanoid:EquipTool(child)
						task.wait(0.2)
						return child
					end
					if child.Name:find("Melee") then
						humanoid:EquipTool(child)
						task.wait(0.2)
						return child
					end
					if child.Name:find("Combat") then
						humanoid:EquipTool(child)
						task.wait(0.2)
						return child
					end
					if child.Name:find("human") then
						humanoid:EquipTool(child)
						task.wait(0.2)
						return child
					end
					if child.Name:find("Karate") then
						humanoid:EquipTool(child)
						task.wait(0.2)
						return child
					end
					if child.Name:find("Claw") then
						humanoid:EquipTool(child)
						task.wait(0.2)
						return child
					end
					if child.Name:find("Step") then
						humanoid:EquipTool(child)
						task.wait(0.2)
						return child
					end
					if child.Name:find("Dragon") then
						humanoid:EquipTool(child)
						task.wait(0.2)
						return child
					end
				end
			end
			for _, child in ipairs(backpack:GetChildren()) do
				if child:IsA("Tool") then
					humanoid:EquipTool(child)
					task.wait(0.2)
					return child
				end
			end
		end
		return character:FindFirstChildOfClass("Tool")
	end
	local Net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net") and require(ReplicatedStorage.Modules.Net)
	local RegisterAttack = Net and Net:RemoteEvent("RegisterAttack") or RegAttack
	local RegisterHit = Net and Net:RemoteEvent("RegisterHit", true)
	local RegisterHit2 = Net and Net:RemoteEvent("RegisterHit") or RegHit
	local instance, list, part3 = getSlimeGeyser()
	local position = part3 and part3.Position or instance and instance:IsA("PVInstance") and instance:GetPivot().Position or part2 and part2.Position or vector
	setDesc(string.format("Quest 19: Flying to SlimeGeyser (Magma Village) at (%.1f, %.1f, %.1f)...", position.X, position.Y, position.Z))
	createBodyVelocity(CFrame.new(position + Vector3.new(0, 15, 10)), 8)
	destroyController()
	task.wait(0.5)
	local _, list2, part4 = getSlimeGeyser()
	if part4 then
		position = part4.Position
	end
	if not (#getEnemies() ~= 0 or done) then
		local part5 = part4 or list2 and list2[1]
		setDesc(string.format("Quest 19: Equipping Melee and punching %s to burst slimes out...", part5 and part5.Name or "SlimeGeyser"))
		local position2 = part5 and part5.Position or position
		local amount = position2 + Vector3.new(0, 1.2, 2.5)
		createBodyVelocity(CFrame.lookAt(amount, position2), 6)
		task.wait(0.2)
		local parent = getHumanoidRootPart()
		local volcanoFloatBV = parent and (parent:FindFirstChild("VolcanoFloatBV") or Instance.new("BodyVelocity"))
		if volcanoFloatBV and parent then
			volcanoFloatBV.Name = "VolcanoFloatBV"
			volcanoFloatBV.MaxForce = Vector3.new(1000000, 1000000, 1000000)
			volcanoFloatBV.Velocity = Vector3.zero
			volcanoFloatBV.Parent = parent
		end
		local startTime = tick()
		local count2 = 1
		while _G.AutoHiddenEvents and tick() - startTime < 35 do
			local enemies = getEnemies()
			if done or #enemies > 0 or found then
				setDesc("Quest 19: Volcano cracked open! Evil Slimes are bursting out!")
				break
			end
			if #list2 == 0 then
				local _, list3 = getSlimeGeyser()
				list2 = list3
			end
			if #list2 > 0 then
				part5 = list2[(count2 - 1) % #list2 + 1]
			end
			if part5 and part5.Parent then
				position2 = part5.Position
				amount = position2 + Vector3.new(0, 1.2, 2.5)
			end
			if parent then
				parent.CFrame = CFrame.lookAt(amount, position2)
				handlePart(parent)
			end
			pcall(function()
				workspace.CurrentCamera.CFrame = CFrame.lookAt(amount + Vector3.new(0, 1.5, 0), position2)
			end)
			local child = getChild()
			if child then
				pcall(function()
					child:Activate()
				end)
			end
			pcall(function()
				VIM:SendMouseButtonEvent(500, 500, 0, true, game, 1)
				task.wait(0.02)
				VIM:SendMouseButtonEvent(500, 500, 0, false, game, 1)
			end)
			pcall(function()
				if mouse1click then
					mouse1click()
				end
			end)
			pcall(function()
				VU:Button1Down(Vector2.new(500, 500), workspace.CurrentCamera.CFrame)
				task.wait(0.02)
				VU:Button1Up(Vector2.new(500, 500), workspace.CurrentCamera.CFrame)
			end)
			pcall(function()
				if RegisterAttack then
					RegisterAttack:FireServer(0.4)
				end
			end)
			for _, instance2 in ipairs(list2) do
				if instance2 and instance2:IsA("BasePart") and instance2.Parent then
					local items = { { instance2, instance2 } }
					pcall(function()
						if RegisterHit then
							RegisterHit:FireServer(instance2, items)
							RegisterHit:FireServer(instance2)
						end
						if RegisterHit2 then
							RegisterHit2:FireServer(instance2, items)
							RegisterHit2:FireServer(instance2)
						end
					end)
				end
			end
			count2 += 1
			setDesc(string.format("Quest 19: Punching %s (Hits: %d)...", part5 and part5.Name or "Volcano", count))
			task.wait(0.2)
		end
		if volcanoFloatBV and volcanoFloatBV.Parent then
			volcanoFloatBV:Destroy()
		end
	end
	task.wait(1.5)
	setDesc("Quest 19: Defeating all Evil Slimes and split variants...")
	local deadline = tick() + 90
	local count2 = 0
	while not (not _G.AutoHiddenEvents or not (tick() < deadline) or found) do
		local enemies = getEnemies()
		if #enemies > 0 then
			count2 = 0
			local part5 = getHumanoidRootPart()
			local position2 = part5 and part5.Position or position
			table.sort(enemies, function(object, object2)
				return ((object.PrimaryPart and object.PrimaryPart.Position or Vector3.zero) - position2).Magnitude < ((object2.PrimaryPart and object2.PrimaryPart.Position or Vector3.zero) - position2).Magnitude
			end)
			local character = enemies[1]
			if character and isAlive2(character) then
				local attribute = character:GetAttribute("EvilSlimeTier") or 1
				setDesc(string.format("Quest 19: Slaying %s (Tier %s) [%d remaining]...", character.Name, tostring(attribute), #enemies))
				fireRegisterAttack(character, 25)
			end
			task.wait(0.1)
		else
			count2 += 1
			setDesc(string.format("Quest 19: Waiting for split slimes (%d/6)...", count2))
			task.wait(0.5)
			local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
			if not (not requestBonusMomentReplication2 or requestBonusMomentReplication2["Sea1/Magma Village/Evil Slimes"] ~= true) then
				found = true
				break
			end
			if count2 >= 6 then
				break
			end
			task.wait(0.1)
		end
	end
	if connection2 then
		pcall(function()
			connection2:Disconnect()
		end)
	end
	task.wait(1.5)
	loadModule(true)
	destroyController()
	local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
	local found2 = found or requestBonusMomentReplication2 and requestBonusMomentReplication2["Sea1/Magma Village/Evil Slimes"] == true
	if found2 then
		setDesc("Quest 19: Successfully completed Evil Slimes quest!")
	end
	return found2
end
local function fireBonusMoments7()
	loadModule()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Magma Village/Magma Ore Extraction"] ~= true) then
		setDesc("Quest 20: Magma Ore Extraction already completed!")
		return true
	end
	local vector = Vector3.new(-5884.98, 5.52, 8931.41)
	local vector2 = Vector3.new(-61197.5, 6830, 8866.7)
	local vector3 = Vector3.new(-60943.53, 6842.66, 9061.22)
	local function checkState5()
		local part2 = getHumanoidRootPart()
		return part2 and part2.Position.X < -20000
	end
	local Net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net") and require(ReplicatedStorage.Modules.Net)
	local function remoteEvent(part2)
		if checkState5() then
			return true, "Already in cave"
		end
		if not (Net) then
			return true, "No NetMod"
		end
		local active2 = nil
		local current = nil
		local active3 = nil
		local connection2 = nil
		pcall(function()
			connection2 = Net:RemoteEvent("MagmaCaveElevatorLocked").OnClientEvent:Connect(function(value)
				active2 = true
				current = value
			end)
		end)
		local connection3 = nil
		pcall(function()
			connection3 = Net:RemoteEvent("MagmaCaveElevatorFade").OnClientEvent:Connect(function(kind)
				if kind == "In" then
					active3 = true
				end
			end)
		end)
		local humanoidRootPart = getHumanoidRootPart()
		if part2 and humanoidRootPart then
			pcall(function()
				if firetouchinterest then
					firetouchinterest(humanoidRootPart, part2, 0)
					task.wait(0.08)
					firetouchinterest(humanoidRootPart, part2, 1)
				end
			end)
		end
		local startTime = tick()
		while tick() - startTime < 1.5 and active2 == nil and active3 == nil and not checkState5() do
			task.wait(0.05)
		end
		if connection2 then
			pcall(function()
				connection2:Disconnect()
			end)
		end
		if connection3 then
			pcall(function()
				connection3:Disconnect()
			end)
		end
		pcall(function()
			local DialogueController = ReplicatedStorage:FindFirstChild("DialogueController") and require(ReplicatedStorage.DialogueController)
			if DialogueController and DialogueController.close then
				DialogueController.close()
			end
		end)
		if active2 then
			return false, current
		end
		if active3 or checkState5() then
			return true, "Unlocked"
		end
		return nil, "No response"
	end
	if not checkState5() then
		setDesc("Quest 20: Tweening to Elevator at Magma Village (BackArea)...")
		createBodyVelocity(CFrame.new(vector + Vector3.new(0, 10, 0)), 8)
		destroyController()
		task.wait(0.2)
		local elevator = nil
		local map = workspace:FindFirstChild("Map")
		local magma = map and map:FindFirstChild("Magma")
		local backArea = magma and magma:FindFirstChild("BackArea", true)
		if backArea then
			elevator = backArea:FindFirstChild("Elevator")
		end
		if not (elevator or not magma) then
			elevator = magma:FindFirstChild("Elevator", true)
		end
		if not elevator then
			for _, descendant in ipairs(workspace:GetDescendants()) do
				if descendant.Name == "Elevator" and descendant:IsA("Model") and descendant:GetPivot().Position.X > -20000 then
					elevator = descendant
					break
				end
			end
		end
		local part2 = elevator and (elevator:FindFirstChild("Part") or elevator:FindFirstChildWhichIsA("BasePart"))
		local position = part2 and part2.Position or vector
		if getHumanoidRootPart() then
			createBodyVelocity(CFrame.new(position + Vector3.new(0, 2, 0)))
		end
		local event, extraRemoteEventResult = remoteEvent(part2)
		if event == false then
			values2["Sea1/Magma Village/Magma Ore Extraction"] = tick()
			setDesc(string.format("Quest 20: Elevator LOCKED! (%s) -> Cooldown 3m, moving to next quest...", tostring(extraRemoteEventResult)))
			task.wait(2.5)
			loadModule(true)
			return false
		end
		setDesc("Quest 20: Elevator OPEN! Descending into Magma Cave...")
		local startTime = tick()
		while _G.AutoHiddenEvents and tick() - startTime < 8 and not checkState5() do
			local part3 = getHumanoidRootPart()
			if part3 and part2 then
				if (part3.Position - (position + Vector3.new(0, 2, 0))).Magnitude > 3 then
					createBodyVelocity(CFrame.new(position + Vector3.new(0, 2, 0)))
				end
				pcall(function()
					if firetouchinterest then
						firetouchinterest(part3, part2, 0)
						task.wait(0.08)
						firetouchinterest(part3, part2, 1)
					end
				end)
			end
			task.wait(0.5)
		end
		if not checkState5() then
			values2["Sea1/Magma Village/Magma Ore Extraction"] = tick()
			setDesc("Quest 20: Elevator transition timeout. Moving to next quest...")
			task.wait(1.5)
			return false
		end
	end
	task.wait(1.5)
	destroyController()
	if bonusMomentsRemoteEvent then
		pcall(function()
			bonusMomentsRemoteEvent:FireServer("Magma Ore Extraction", "Initialize")
			bonusMomentsRemoteEvent:FireServer("Magma Ore Extraction", "Init")
		end)
	end
	local deadline = tick() + 180
	while _G.AutoHiddenEvents and tick() < deadline do
		local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
		if not requestBonusMomentReplication2 or requestBonusMomentReplication2["Sea1/Magma Village/Magma Ore Extraction"] ~= true then
			local enemies = workspace:FindFirstChild("Enemies")
			local magmaDrill = enemies and enemies:FindFirstChild("Magma Drill")
			local enemies2 = {}
			if enemies then
				for _, enemy in ipairs(enemies:GetChildren()) do
					if enemy:IsA("Model") and isAlive2(enemy) then
						if enemy.Name == "Magma Drill" then
							magmaDrill = enemy
						elseif enemy.Name:find("Prospector") or enemy.Name == "Evil Prospector" then
							table.insert(enemies2, enemy)
						end
					end
				end
			end
			if not (not magmaDrill or not isAlive2(magmaDrill)) then
				local humanoid = magmaDrill:FindFirstChildOfClass("Humanoid")
				setDesc(string.format("Quest 20: Destroying Magma Drill [HP: %d/%d]...", humanoid and math.floor(humanoid.Health) or 0, humanoid and math.floor(humanoid.MaxHealth) or 1))
				fireRegisterAttack(magmaDrill, 35)
				task.wait(0.1)
				continue
			end
			if #enemies2 > 0 then
				local part2 = getHumanoidRootPart()
				local position = part2 and part2.Position or vector2
				table.sort(enemies2, function(object, object2)
					return ((object.PrimaryPart and object.PrimaryPart.Position or Vector3.zero) - position).Magnitude < ((object2.PrimaryPart and object2.PrimaryPart.Position or Vector3.zero) - position).Magnitude
				end)
				local enemy = enemies2[1]
				if enemy and isAlive2(enemy) then
					setDesc(string.format("Quest 20: Defeating %s [%d remaining]...", enemy.Name, #enemies2))
					fireRegisterAttack(enemy, 25)
				end
				task.wait(0.1)
				continue
			end
			setDesc("Quest 20: Cave cleared! Verifying progress...")
			task.wait(1)
			local requestBonusMomentReplication3 = invokeRequestBonusMomentReplication()
			if not requestBonusMomentReplication3 or requestBonusMomentReplication3["Sea1/Magma Village/Magma Ore Extraction"] ~= true then
				task.wait(1)
				task.wait(0.1)
				continue
			end
		else
			setDesc("Quest 20: Magma Ore Extraction finished!")
		end
		break
	end
	if checkState5() then
		setDesc("Quest 20: Taking cave elevator (MagmaCave.Elevator.Part) back to surface...")
		local elevator = workspace.Map:FindFirstChild("MagmaCave") and workspace.Map.MagmaCave:FindFirstChild("Elevator", true)
		local part2 = elevator and (elevator:FindFirstChild("Part") or elevator:FindFirstChildWhichIsA("BasePart"))
		local position = part2 and part2.Position or vector3
		local humanoidRootPart = getHumanoidRootPart()
		if humanoidRootPart then
			createBodyVelocity(CFrame.new(position + Vector3.new(0, 2, 0)))
			pcall(function()
				if firetouchinterest and part2 then
					firetouchinterest(humanoidRootPart, part2, 0)
					task.wait(0.1)
					firetouchinterest(humanoidRootPart, part2, 1)
				end
			end)
		end
		task.wait(2.5)
		if checkState5() then
			createBodyVelocity(CFrame.new(vector + Vector3.new(0, 10, 0)), 12)
		end
	end
	task.wait(1)
	loadModule(true)
	destroyController()
	local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
	local sea1MagmaVillageMagmaOreExtracMatches = requestBonusMomentReplication2 and requestBonusMomentReplication2["Sea1/Magma Village/Magma Ore Extraction"] == true
	if sea1MagmaVillageMagmaOreExtracMatches then
		setDesc("Quest 20: Successfully completed Magma Ore Extraction quest!")
	end
	return sea1MagmaVillageMagmaOreExtracMatches
end
local function fireBonusMoments8()
	createBodyVelocity(CFrame.new(-5528.2, 30, 8691.1), 10)
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("One Last Eruption", "Init")
	end
	task.wait(1)
	local startTime = tick()
	while _G.AutoHiddenEvents and tick() - startTime < 45 do
		local triggered = false
		for _, character in ipairs(findEnemies()) do
			if character.PrimaryPart and (character.PrimaryPart.Position - Vector3.new(-5528.2, 30, 8691.1)).Magnitude <= 250 then
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if humanoid and humanoid.Health > 0 then
					triggered = true
					fireRegisterAttack(character)
				end
			end
		end
		if not triggered then
			break
		end
		task.wait(0.5)
	end
end
local function fireBonusMoments9()
	createBodyVelocity(CFrame.new(-4935.2, 30, 4318.1), 10)
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("Battle Plans", "Start")
	end
	task.wait(0.5)
end
local function fireBonusMoments10()
	loadModule()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Marine Fortress/Fortress Flagpole"] ~= true) then
		setDesc("Quest 23: Fortress Flagpole already completed!")
		return true
	end
	local vector = Vector3.new(-4832.3, 236, 3850.9)
	local vector2 = Vector3.new(-4711.8, 14.5, 4152.8)
	local bonusMomentsRemoteEvent2 = (ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage):FindFirstChild("BonusMomentsRemoteEvent") or bonusMomentsRemoteEvent
	setDesc("Quest 23: Flying to NPC Parlus on Marine Fortress tower...")
	createBodyVelocity(CFrame.new(vector + Vector3.new(0, 3, 0)), 8)
	destroyController()
	task.wait(0.5)
	if bonusMomentsRemoteEvent2 then
		bonusMomentsRemoteEvent2:FireServer("Fortress Flagpole", "Init")
		task.wait(0.5)
		bonusMomentsRemoteEvent2:FireServer("Fortress Flagpole", "Start")
		task.wait(1)
	end
	setDesc("Quest 23: Locating FortressRope around the island...")
	local startTime = tick()
	local fortressRope = nil
	while _G.AutoHiddenEvents and tick() - startTime < 10 do
		fortressRope = workspace:FindFirstChild("FortressRope")
		if fortressRope then
			break
		end
		task.wait(0.5)
	end
	if fortressRope then
		setDesc("Quest 23: Flying to FortressRope to pick it up...")
		createBodyVelocity(CFrame.new(fortressRope.Position + Vector3.new(0, 2.5, 0)), 6)
		task.wait(0.3)
		local startTime2 = tick()
		while _G.AutoHiddenEvents do
			if not workspace:FindFirstChild("FortressRope") or not (tick() - startTime2 < 8) then
				break
			end
			local part2 = getHumanoidRootPart()
			if part2 and fortressRope.Parent and (part2.Position - (fortressRope.Position + Vector3.new(0, 2, 0))).Magnitude > 3 then
				createBodyVelocity(CFrame.new(fortressRope.Position + Vector3.new(0, 2, 0)))
			end
			if bonusMomentsRemoteEvent2 then
				bonusMomentsRemoteEvent2:FireServer("Fortress Flagpole", "TakeRope")
			end
			task.wait(0.5)
		end
	else
		setDesc("Quest 23: FortressRope already collected or not found, proceeding...")
	end
	local fortressFlag = workspace:FindFirstChild("FortressFlag")
	local position = fortressFlag and fortressFlag:GetPivot().Position or vector2
	setDesc("Quest 23: Flying to Fortress Flagpole...")
	createBodyVelocity(CFrame.new(position + Vector3.new(0, 3, 0)), 6)
	task.wait(0.5)
	local fortressFlag2 = workspace:FindFirstChild("FortressFlag")
	local flagpolePrompt = fortressFlag2 and fortressFlag2:FindFirstChild("FlagpolePrompt")
	local proximityPrompt = flagpolePrompt and flagpolePrompt:FindFirstChildWhichIsA("ProximityPrompt")
	local startTime2 = tick()
	while _G.AutoHiddenEvents and tick() - startTime2 < 6 do
		local fortressFlag3 = workspace:FindFirstChild("FortressFlag")
		local flagpolePrompt2 = fortressFlag3 and fortressFlag3:FindFirstChild("FlagpolePrompt")
		proximityPrompt = flagpolePrompt2 and flagpolePrompt2:FindFirstChildWhichIsA("ProximityPrompt")
		if proximityPrompt and proximityPrompt.Enabled then
			break
		end
		task.wait(0.5)
	end
	if proximityPrompt and proximityPrompt.Enabled then
		setDesc("Quest 23: Triggering Flagpole prompt (Raise the Flag)...")
		proximityPrompt.HoldDuration = 0
		pcall(function()
			if fireproximityprompt then
				fireproximityprompt(proximityPrompt, 0)
				fireproximityprompt(proximityPrompt)
			end
		end)
	end
	if bonusMomentsRemoteEvent2 then
		bonusMomentsRemoteEvent2:FireServer("Fortress Flagpole", "Hoist")
	end
	task.wait(0.5)
	setDesc("Quest 23: Standing in HoistRing, defending while flag is hoisted...")
	local BonusMomentsController = nil
	pcall(function()
		BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
	end)
	local startTime3 = tick()
	while _G.AutoHiddenEvents and tick() - startTime3 < 45 do
		local fortressFlag3 = workspace:FindFirstChild("FortressFlag")
		local position2 = fortressFlag3 and fortressFlag3:GetPivot().Position or position
		local part2 = getHumanoidRootPart()
		if part2 and (part2.Position - (position2 + Vector3.new(0, 2, 0))).Magnitude > 3 then
			createBodyVelocity(CFrame.new(position2.X, position2.Y + 2, position2.Z))
		end
		local getLoadedMoments = BonusMomentsController and BonusMomentsController.GetLoadedMoments and BonusMomentsController.GetLoadedMoments()
		local fortressFlagpole = getLoadedMoments and getLoadedMoments["Fortress Flagpole"]
		if not (not fortressFlagpole or fortressFlagpole.Completed ~= true) then
			setDesc("Quest 23: Flagpole hoisting completed via BMC!")
			break
		end
		if math.floor(tick() - startTime3) % 5 == 0 then
			local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
			if not (not requestBonusMomentReplication2 or requestBonusMomentReplication2["Sea1/Marine Fortress/Fortress Flagpole"] ~= true) then
				setDesc("Quest 23: Flagpole hoisting verified by server!")
				break
			end
			task.wait(0.5)
		else
			task.wait(0.5)
		end
	end
	loadModule(true)
	destroyController()
	local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
	local sea1MarineFortressFortressFlagMatches = requestBonusMomentReplication2 and requestBonusMomentReplication2["Sea1/Marine Fortress/Fortress Flagpole"] == true
	if sea1MarineFortressFortressFlagMatches then
		setDesc("Quest 23: Successfully completed Fortress Flagpole quest!")
	end
	return sea1MarineFortressFortressFlagMatches
end
local function runCreateBodyVelocity()
	createBodyVelocity(CFrame.new(-4935.2, 30, 4318.1), 10)
	for _, character in ipairs(findEnemies()) do
		if not (not character.Name:find("Vice") and not character.Name:find("Admiral")) and character.PrimaryPart then
			fireRegisterAttack(character)
		end
	end
	task.wait(0.5)
end
local function checkState5()
	loadModule()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Middle Town/Early Access"] ~= true) then
		setDesc("Quest 25: Early Access already completed!")
		return true
	end
	local bonusMomentsRemoteFunction2 = (ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage):FindFirstChild("BonusMomentsRemoteFunction") or bonusMomentsRemoteFunction
	if not (bonusMomentsRemoteFunction2) then
		setDesc("Quest 25: BonusMomentsRemoteFunction not found!")
		return false
	end
	setDesc("Quest 25: Checking DevBros Visit event availability...")
	local state = false
	pcall(function()
		state = bonusMomentsRemoteFunction2:InvokeServer("Early Access", "IsAvailable")
	end)
	if state ~= true then
		values2["Sea1/Middle Town/Early Access"] = tick() + 3600
		setDesc("Quest 25: DevBros Visit event is currently closed! (Opens 45m/day window). Skipping to next quest...")
		task.wait(1)
		return false
	end
	setDesc("Quest 25: DevBros Visit is ACTIVE! Starting Early Access quest...")
	setDesc("Quest 25: Knocking on Tester Door...")
	createBodyVelocity(CFrame.new(-1082.7, 27.9, 1657.8), 8)
	destroyController()
	task.wait(0.5)
	pcall(function()
		bonusMomentsRemoteFunction2:InvokeServer("Early Access", "InteractTesterDoor")
	end)
	loadModule()
	task.wait(0.5)
	setDesc("Quest 25: Talking to robotmega superfan...")
	createBodyVelocity(CFrame.new(-1044.6, 24.2, 1680.7), 8)
	destroyController()
	task.wait(0.5)
	pcall(function()
		bonusMomentsRemoteFunction2:InvokeServer("Early Access", "InteractQuestGiver")
	end)
	task.wait(0.3)
	pcall(function()
		bonusMomentsRemoteFunction2:InvokeServer("Early Access", "AcceptQuest")
	end)
	loadModule()
	task.wait(0.5)
	setDesc("Quest 25: Collecting MansionKey at KeySpot...")
	createBodyVelocity(CFrame.new(-1052.2, 10.1, 1780.9), 8)
	destroyController()
	task.wait(0.5)
	pcall(function()
		bonusMomentsRemoteFunction2:InvokeServer("Early Access", "CollectKey")
	end)
	task.wait(0.5)
	setDesc("Quest 25: Infiltrating via Rear Door...")
	createBodyVelocity(CFrame.new(-1091.9, 11.7, 1809.4), 8)
	destroyController()
	task.wait(0.5)
	pcall(function()
		bonusMomentsRemoteFunction2:InvokeServer("Early Access", "InteractMansionDoor")
	end)
	setDesc("Quest 25: Infiltration in progress (hacking dev build)...")
	task.wait(8.5)
	pcall(function()
		bonusMomentsRemoteFunction2:InvokeServer("Early Access", "FinishInfiltration")
	end)
	loadModule()
	task.wait(0.5)
	setDesc("Quest 25: Returning to robotmega superfan to claim Tester role...")
	createBodyVelocity(CFrame.new(-1044.6, 24.2, 1680.7), 8)
	destroyController()
	task.wait(0.5)
	pcall(function()
		bonusMomentsRemoteFunction2:InvokeServer("Early Access", "ClaimReward")
	end)
	loadModule()
	task.wait(0.5)
	local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
	if not requestBonusMomentReplication2 or requestBonusMomentReplication2["Sea1/Middle Town/Early Access"] ~= true then
		setDesc("Quest 25: Finished attempt, checking status.")
		return
	end
	setDesc("Quest 25: Early Access successfully completed! Promoted to TESTER!")
	return true
end
local function formatTime4()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Middle Town/Lookout"] ~= true) then
		setDesc("Quest 26: Lookout already completed!")
		return true
	end
	setDesc("Quest 26: Moving to Experienced Captain at Middle Town...")
	createBodyVelocity(CFrame.new(-1130.2, 9, 1716.7), 8)
	task.wait(1)
	local function invokeLookout(...)
		local bonusMomentsController = ReplicatedStorage:FindFirstChild("Controllers") and ReplicatedStorage.Controllers:FindFirstChild("BonusMomentsController")
		local ok = bonusMomentsController and pcall(require, bonusMomentsController) and require(bonusMomentsController):GetLoadedMoments()
		local lookout = ok and ok.Lookout
		if lookout and lookout.InvokeServer then
			local ok2, result = pcall(function(...)
				return lookout:InvokeServer(...)
			end, ...)
			if ok2 and result ~= nil then
				return ok2, result
			end
		end
		local bonusMomentsRemoteFunction2 = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("BonusMomentsRemoteFunction")
		if bonusMomentsRemoteFunction2 then
			return pcall(function(...)
				return bonusMomentsRemoteFunction2:InvokeServer("Lookout", ...)
			end, ...)
		end
		return false, "No remote available"
	end
	local data = nil
	for i = 1, 6 do
		local GetProgress, result = invokeLookout("GetProgress")
		if not (not GetProgress or typeof(result) ~= "table") then
			data = result
			break
		end
		task.wait(0.5)
	end
	if not data or typeof(data) ~= "table" then
		setDesc("Quest 26: Failed to query progress from Experienced Captain. Skipping...")
		values2["Sea1/Middle Town/Lookout"] = tick() + 60
		return false
	end
	if not data.Unlocked then
		if not ((data.SecondsRemaining or 0) <= 0) then
			local secondsRemaining = data.SecondsRemaining or 28800
			local hours = math.floor(secondsRemaining / 3600)
			local minutes = math.floor(secondsRemaining % 3600 / 60)
			setDesc(string.format("Quest 26: Lookout - Captain on cooldown (%dh %dm remaining). Skipping...", hours, minutes))
			values2["Sea1/Middle Town/Lookout"] = tick() + secondsRemaining
			task.wait(1.5)
			return false
		end
		setDesc("Quest 26: Talking to Captain to advance trust (Intro)...")
		local AdvanceIntroduction, result, extraInvokeLookoutResult = invokeLookout("AdvanceIntroduction")
		if not AdvanceIntroduction or typeof(result) ~= "table" then
			setDesc("Quest 26: Failed to advance introduction. Skipping...")
			values2["Sea1/Middle Town/Lookout"] = tick() + 60
			return false
		end
		if not (result.Unlocked or extraInvokeLookoutResult == "Unlocked") then
			local secondsRemaining = result.SecondsRemaining or 28800
			local hours = math.floor(secondsRemaining / 3600)
			local minutes = math.floor(secondsRemaining % 3600 / 60)
			setDesc(string.format("Quest 26: Lookout - Visited Captain (%d/3). Cooldown %dh %dm. Skipping...", result.IntroVisits or 1, hours, minutes))
			values2["Sea1/Middle Town/Lookout"] = tick() + secondsRemaining
			task.wait(1.5)
			return false
		end
	end
	setDesc("Quest 26: Starting Lookout minigame attempt...")
	local StartAttempt, result = invokeLookout("StartAttempt")
	if not StartAttempt or typeof(result) ~= "table" or not result.Token then
		setDesc("Quest 26: Failed to start attempt. Skipping...")
		values2["Sea1/Middle Town/Lookout"] = tick() + 60
		return false
	end
	local nextRound = result
	for i = 1, 4 do
		setDesc(string.format("Quest 26: Solving Wave %d/4 (Token: %s)...", i, string.sub(tostring(nextRound.Token), 1, 8)))
		local result4 = nil
		local startTime = os.clock()
		while os.clock() - startTime < 45 do
			local ObservationFinished, result2 = invokeLookout("ObservationFinished", nextRound.Token)
			if not ObservationFinished or typeof(result2) ~= "table" then
				task.wait(1)
			else
				if result2.Ready ~= false then
					result4 = result2
					break
				end
				task.wait(math.clamp(typeof(result2.RetryAfter) == "number" and result2.RetryAfter or 1, 0.5, 5))
			end
		end
		if not result4 or not result4.TargetBoat or not result4.TargetFlagColor then
			setDesc(string.format("Quest 26: Observation wave %d timed out!", i))
			pcall(function()
				invokeLookout("AbortAttempt", nextRound.Token)
			end)
			values2["Sea1/Middle Town/Lookout"] = tick() + 60
			return false
		end
		local targetBoat = result4.TargetBoat
		local targetFlagColor = result4.TargetFlagColor
		local count = 0
		if typeof(nextRound.Manifest) == "table" then
			for _, item in ipairs(nextRound.Manifest) do
				if item.Boat == targetBoat and item.FlagColor == targetFlagColor then
					count += 1
				end
			end
		end
		setDesc(string.format("Quest 26: Wave %d Target: %s %s -> Count: %d. Submitting...", i, targetFlagColor, targetBoat, count))
		local SubmitAnswer, result2 = invokeLookout("SubmitAnswer", nextRound.Token, count)
		if not SubmitAnswer or typeof(result2) ~= "table" or not result2.Correct then
			setDesc(string.format("Quest 26: Wave %d answer rejected!", i))
			pcall(function()
				invokeLookout("AbortAttempt", nextRound.Token)
			end)
			values2["Sea1/Middle Town/Lookout"] = tick() + 60
			return false
		elseif i < 4 then
			if not result2.NextRound or not result2.NextRound.Token then
				setDesc("Quest 26: Missing next round data!")
				pcall(function()
					invokeLookout("AbortAttempt", nextRound.Token)
				end)
				return false
			end
			nextRound = result2.NextRound
			task.wait(1.5)
		elseif result2.Completed and result2.FinaleToken then
			setDesc("Quest 26: Completing Finale...")
			local FinishFinale, result3 = invokeLookout("FinishFinale", result2.FinaleToken)
			if FinishFinale and result3 == true then
				pcall(function()
					local bonusMomentsGuide = ReplicatedStorage:FindFirstChild("BonusMomentsGuide")
					if bonusMomentsGuide then
						local module = require(bonusMomentsGuide)
						if module and module.interactQuestGiver then
							module.interactQuestGiver("TravelDressrosa")
						end
					end
				end)
			end
			task.wait(1)
		end
	end
	local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
	if not requestBonusMomentReplication2 or requestBonusMomentReplication2["Sea1/Middle Town/Lookout"] ~= true then
		setDesc("Quest 26: Attempt finished, checking server progress...")
	else
		setDesc("Quest 26: Lookout successfully completed!")
	end
	return true
end
local function checkState6()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Middle Town/X Marks The Spot"] ~= true then
		setDesc("Quest 27: Preparing to solve X Marks The Spot...")
		loadModule()
		local Net = nil
		pcall(function()
			Net = require(ReplicatedStorage.Modules.Net)
		end)
		local RegisterHit = Net and Net:RemoteEvent("RegisterHit", true)
		if bonusMomentsRemoteEvent then
			bonusMomentsRemoteEvent:FireServer("X Marks The Spot", "Initialize")
			task.wait(0.5)
		end
		local bonusMomentsController = ReplicatedStorage:FindFirstChild("Controllers") and ReplicatedStorage.Controllers:FindFirstChild("BonusMomentsController")
		local module = bonusMomentsController and pcall(require, bonusMomentsController) and require(bonusMomentsController)
		local loadedMoments = module and module:GetLoadedMoments()
		local xMarksTheSpot = loadedMoments and loadedMoments["X Marks The Spot"]
		local function getState()
			if not xMarksTheSpot or not xMarksTheSpot.MomentData or not xMarksTheSpot.MomentData.RemoteEvents or not xMarksTheSpot.MomentData.RemoteEvents.Setup then
				return nil
			end
			local list = (getupvalues or debug and debug.getupvalues)(xMarksTheSpot.MomentData.RemoteEvents.Setup)
			local firstList = list and list[1]
			return firstList and firstList.getState and firstList.getState(xMarksTheSpot)
		end
		if not getState() then
			for i = 1, 5 do
				task.wait(0.5)
				if bonusMomentsRemoteEvent then
					bonusMomentsRemoteEvent:FireServer("X Marks The Spot", "Initialize")
				end
				local loadedMoments2 = module and module:GetLoadedMoments()
				xMarksTheSpot = loadedMoments2 and loadedMoments2["X Marks The Spot"]
				if getState() then
					break
				end
			end
		end
		local state = getState()
		if state and state.stage == "Tree" then
			setDesc("Quest 27: Searching for treasure tree in Middle Town...")
			local foundM1HitRegistry = nil
			for _, m1HitRegistry in ipairs(game:GetService("CollectionService"):GetTagged("M1HitRegistry")) do
				if m1HitRegistry:GetFullName():find("Town") then
					foundM1HitRegistry = m1HitRegistry
					break
				end
			end
			local position = foundM1HitRegistry and foundM1HitRegistry.Position or Vector3.new(-627.2, 14.6, 1855.7)
			createBodyVelocity(CFrame.lookAt(position + Vector3.new(0, 3, 2), position), 15)
			equipTool("Melee")
			task.wait(0.3)
			local deadline = tick() + 15
			while tick() < deadline do
				local state2 = getState()
				if not state2 or state2.stage ~= "Tree" or state2.pickupCFrame ~= nil then
					break
				end
				equipTool("Melee")
				local character = localPlayer.Character
				local tool = character and character:FindFirstChildOfClass("Tool")
				if tool then
					tool:Activate()
				end
				pcall(function()
					VirtualUser:Button1Down(Vector2.zero, workspace.CurrentCamera.CFrame)
					task.wait(0.05)
					VirtualUser:Button1Up(Vector2.zero, workspace.CurrentCamera.CFrame)
				end)
				if RegisterHit and foundM1HitRegistry and foundM1HitRegistry.Parent then
					pcall(function()
						RegisterHit:FireServer(foundM1HitRegistry)
					end)
				end
				task.wait(0.4)
			end
		end
		local state2 = getState()
		if state2 and (state2.stage == "Pickup" or state2.pickupCFrame ~= nil) then
			setDesc("Quest 27: Picking up Treasure Map...")
			createBodyVelocity(CFrame.new((state2.pickupCFrame and state2.pickupCFrame.Position or Vector3.new(-620.9, 5.4, 1848.4)) + Vector3.new(0, 2, 0)), 15)
			task.wait(0.3)
			for i = 1, 5 do
				if bonusMomentsRemoteEvent then
					bonusMomentsRemoteEvent:FireServer("X Marks The Spot", "PickupMap")
				end
				if localPlayer.Backpack and localPlayer.Backpack:FindFirstChild("Treasure Map") or localPlayer.Character and localPlayer.Character:FindFirstChild("Treasure Map") then
					break
				end
				task.wait(0.5)
			end
		end
		local deadline = tick() + 45
		while tick() < deadline do
			local state3 = getState()
			if not state3 or state3.stage ~= "Map" then
				break
			end
			local humanoid = getHumanoid()
			local treasureMap = localPlayer.Backpack and localPlayer.Backpack:FindFirstChild("Treasure Map") or localPlayer.Character and localPlayer.Character:FindFirstChild("Treasure Map")
			if treasureMap and treasureMap.Parent == localPlayer.Backpack and humanoid then
				humanoid:EquipTool(treasureMap)
				task.wait(0.2)
			end
			if state3.mapPieceCFrame then
				setDesc(string.format("Quest 27: Collecting map fragment %d/7...", (state3.checkpointIndex or 0) + 1))
				createBodyVelocity(state3.mapPieceCFrame + Vector3.new(0, 2, 0), 15)
				task.wait(0.2)
				if bonusMomentsRemoteEvent then
					bonusMomentsRemoteEvent:FireServer("X Marks The Spot", "CollectCheckpoint")
				end
				task.wait(0.6)
			else
				task.wait(0.5)
			end
		end
		local state3 = getState()
		if state3 and state3.stage == "Dig" then
			setDesc("Quest 27: Digging up treasure at X spot...")
			local xMarksTheSpot2 = workspace._WorldOrigin:FindFirstChild("PersistentParts") and workspace._WorldOrigin.PersistentParts:FindFirstChild("X Marks The Spot")
			local position = xMarksTheSpot2 and xMarksTheSpot2.Position or state3.targetCFrame and state3.targetCFrame.Position or Vector3.new(-1192.1, 5.4, 1760)
			createBodyVelocity(CFrame.lookAt(position + Vector3.new(0, 3, 2), position), 15)
			equipTool("Melee")
			task.wait(0.3)
			local deadline2 = tick() + 20
			while tick() < deadline2 do
				local state4 = getState()
				if not state4 or state4.stage ~= "Dig" and state4.hits >= 3 then
					break
				end
				equipTool("Melee")
				local character = localPlayer.Character
				local tool = character and character:FindFirstChildOfClass("Tool")
				if tool then
					tool:Activate()
				end
				pcall(function()
					VirtualUser:Button1Down(Vector2.zero, workspace.CurrentCamera.CFrame)
					task.wait(0.05)
					VirtualUser:Button1Up(Vector2.zero, workspace.CurrentCamera.CFrame)
				end)
				if RegisterHit and xMarksTheSpot2 and xMarksTheSpot2.Parent then
					pcall(function()
						RegisterHit:FireServer(xMarksTheSpot2)
					end)
				end
				task.wait(0.4)
			end
		end
		task.wait(0.5)
		getState()
		setDesc("Quest 27: Checking chest and guardian mobs...")
		local enemies = workspace:FindFirstChild("Enemies")
		if enemies then
			for _, enemy in ipairs(enemies:GetChildren()) do
				if enemy.Name:find("Skeleton") and isAlive2(enemy) then
					setDesc("Quest 27: Eliminating Desert Skeleton...")
					fireRegisterAttack(enemy)
					task.wait(0.3)
				end
			end
		end
		local persistentParts = workspace._WorldOrigin:FindFirstChild("PersistentParts")
		local buriedTreasure = persistentParts and persistentParts:FindFirstChild("Buried Treasure")
		if buriedTreasure then
			local proximityPrompt = buriedTreasure:FindFirstChildWhichIsA("ProximityPrompt", true)
			if proximityPrompt and proximityPrompt.Enabled then
				setDesc("Quest 27: Activating Buried Treasure chest...")
				createBodyVelocity(buriedTreasure:GetPivot() + Vector3.new(0, 3, 0), 15)
				firePrompt(proximityPrompt)
				task.wait(1)
			end
		end
		task.wait(1)
		local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
		if not requestBonusMomentReplication2 or requestBonusMomentReplication2["Sea1/Middle Town/X Marks The Spot"] ~= true then
			setDesc("Quest 27: Completed steps, checking server...")
		else
			setDesc("Quest 27: X Marks The Spot successfully completed!")
		end
	else
		setDesc("Quest 27 (X Marks The Spot) already completed!")
	end
	return true
end
local function invokeBonusMoments2()
	createBodyVelocity(CFrame.new(-1133.2, 30, 4199.1), 10)
	if bonusMomentsRemoteFunction then
		bonusMomentsRemoteFunction:InvokeServer("Chef's Kiss", "OpenCauldron")
		task.wait(0.3)
		bonusMomentsRemoteFunction:InvokeServer("Chef's Kiss", "Insert", 1)
		task.wait(0.3)
		bonusMomentsRemoteFunction:InvokeServer("Chef's Kiss", "Cook")
	end
	if bonusMomentsRemoteEvent then
		bonusMomentsRemoteEvent:FireServer("Chef's Kiss", "CloseCauldron")
	end
	task.wait(0.5)
end
local function fireBonusMoments11()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Pirate Village/Tavern Brawl"] ~= true then
		createBodyVelocity(CFrame.lookAt(Vector3.new(-1124.6, 24.5, 4126), Vector3.new(-1124.6, 28.7, 4139.8)), 10)
		loadModule()
		task.wait(1)
		local bonusMomentsController = ReplicatedStorage:FindFirstChild("Controllers") and ReplicatedStorage.Controllers:FindFirstChild("BonusMomentsController")
		local ok = bonusMomentsController and pcall(require, bonusMomentsController) and require(bonusMomentsController):GetLoadedMoments()
		local tavernBrawl = ok and ok["Tavern Brawl"]
		local done = false
		if tavernBrawl and tavernBrawl.MomentData and tavernBrawl.MomentData.RemoteEvents and tavernBrawl.MomentData.RemoteEvents.Setup then
			local list = (getupvalues or debug and debug.getupvalues)(tavernBrawl.MomentData.RemoteEvents.Setup)
			if list and list[6] == true then
				done = true
			end
		end
		if done or tavernBrawl and tavernBrawl.Active then
			print("[AutoQuest] Breaching Tavern Brawl door...")
			if bonusMomentsRemoteEvent then
				bonusMomentsRemoteEvent:FireServer("Tavern Brawl", "Breach")
				task.wait(0.5)
				bonusMomentsRemoteEvent:FireServer("Tavern Brawl", "TakeBreachSpot")
				task.wait(0.5)
				bonusMomentsRemoteEvent:FireServer("Tavern Brawl", "DoorsKicked")
				task.wait(0.8)
			end
			local vector2 = Vector3.new(-1133.2, 25, 4190)
			createBodyVelocity(CFrame.new(vector2), 10)
			loadModule()
			task.wait(0.5)
			if bonusMomentsRemoteEvent then
				bonusMomentsRemoteEvent:FireServer("Tavern Brawl", "BeginFight")
			end
			loadModule()
			task.wait(1)
			local startTime = tick()
			local triggered = false
			while _G.AutoHiddenEvents and tick() - startTime < 45 do
				local triggered2 = false
				local list = findEnemies()
				for _, character in ipairs(list) do
					if character.PrimaryPart and (character.PrimaryPart.Position - vector2).Magnitude <= 100 then
						local humanoid = character:FindFirstChildOfClass("Humanoid")
						if humanoid and humanoid.Health > 0 then
							triggered2 = true
							fireRegisterAttack(character)
						end
					end
				end
				if triggered2 then
					task.wait(0.3)
				else
					if triggered then
						break
					end
					triggered = true
					if bonusMomentsRemoteEvent then
						bonusMomentsRemoteEvent:FireServer("Tavern Brawl", "BeginGangUp")
					end
					loadModule()
					task.wait(1.5)
				end
			end
			local vector3 = Vector3.new(-1109.6, 26.7, 4189.1)
			createBodyVelocity(CFrame.lookAt(vector3 + Vector3.new(0, 0, 3), vector3), 10)
			task.wait(1)
			loadModule()
			if bonusMomentsRemoteEvent then
				bonusMomentsRemoteEvent:FireServer("Tavern Brawl", "ClaimReward")
			end
			loadModule()
			task.wait(0.5)
		else
			print("[AutoQuest] Quest 29 (Tavern Brawl) currently not ready (on cooldown), skipping...")
		end
		return
	end
	print("[AutoQuest] Quest 29 (Tavern Brawl) already completed!")
end
local function fireRegisterAttack2()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Pirate Village/Windmill Maintenance"] ~= true) then
		setDesc("Quest 30: Windmill Maintenance already completed!")
		return true
	end
	setDesc("Quest 30: Starting Windmill Maintenance...")
	if type(equipTool) == "function" then
		equipTool(_G.SelectWeapon or "Sword")
	end
	local vector = Vector3.new(-1249, 115, 4044)
	setDesc("Quest 30: Flying to Pirate Village Windmill...")
	createBodyVelocity(CFrame.new(vector + Vector3.new(0, 10, 15)), 12)
	destroyController()
	loadModule()
	task.wait(0.5)
	local function getWindmillRig()
		local map = workspace:FindFirstChild("Map")
		local pirate = map and map:FindFirstChild("Pirate")
		local windmillRig = pirate and pirate:FindFirstChild("WindmillRig", true)
		local windmillRig2 = windmillRig and (windmillRig:FindFirstChild("Windmill_rig", true) or windmillRig)
		local children = {}
		if windmillRig2 then
			for _, child in ipairs(windmillRig2:GetChildren()) do
				if child:IsA("BasePart") and child.Name:find("Rope") and child.Name ~= "Ropes" and child.Transparency < 0.85 then
					table.insert(children, child)
				end
			end
		end
		return windmillRig2, children
	end
	local Net = nil
	pcall(function()
		Net = require(ReplicatedStorage.Modules.Net)
	end)
	local RegisterAttack = Net and Net:RemoteEvent("RegisterAttack")
	local RegisterHit = Net and Net:RemoteEvent("RegisterHit", true)
	local RegisterHit2 = Net and Net:RemoteEvent("RegisterHit")
	local startTime = tick()
	while _G.AutoHiddenEvents and tick() - startTime < 45 do
		local list = select(2, getWindmillRig())
		if #list == 0 then
			break
		end
		for _, part2 in ipairs(list) do
			if not _G.AutoHiddenEvents then
				break
			end
			if part2 and part2.Parent and part2.Transparency < 0.85 then
				setDesc(string.format("Quest 30: Cutting %s (%d remaining)...", part2.Name, #list))
				local position = part2.Position
				local total = position + Vector3.new(0, 0.5, 2.5)
				local part3 = getHumanoidRootPart()
				if part3 then
					part3.CFrame = CFrame.lookAt(total, position)
					handlePart(part3)
				end
				pcall(function()
					workspace.CurrentCamera.CFrame = CFrame.lookAt(total + Vector3.new(0, 1.5, 0), position)
				end)
				local tool = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Tool")
				local startTime2 = tick()
				while _G.AutoHiddenEvents and part2.Transparency < 0.85 and tick() - startTime2 < 3.5 do
					if tool then
						pcall(function()
							tool:Activate()
						end)
					end
					pcall(function()
						VIM:SendMouseButtonEvent(500, 500, 0, true, game, 1)
						task.wait(0.02)
						VIM:SendMouseButtonEvent(500, 500, 0, false, game, 1)
					end)
					pcall(function()
						VU:Button1Down(Vector2.new(500, 500), workspace.CurrentCamera.CFrame)
						task.wait(0.02)
						VU:Button1Up(Vector2.new(500, 500), workspace.CurrentCamera.CFrame)
					end)
					pcall(function()
						if mouse1click then
							mouse1click()
						end
					end)
					pcall(function()
						if RegisterAttack then
							RegisterAttack:FireServer(0.4)
						end
						if RegisterHit then
							RegisterHit:FireServer(part2)
							RegisterHit:FireServer(part2, { { part2, part2 } })
						end
						if RegisterHit2 then
							RegisterHit2:FireServer(part2)
							RegisterHit2:FireServer(part2, { { part2, part2 } })
						end
					end)
					task.wait(0.18)
				end
			end
		end
		task.wait(0.3)
	end
	destroyController()
	loadModule()
	task.wait(1)
	local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
	local sea1PirateVillageWindmillMaintMatches = requestBonusMomentReplication2 and requestBonusMomentReplication2["Sea1/Pirate Village/Windmill Maintenance"] == true
	if sea1PirateVillageWindmillMaintMatches then
		setDesc("Quest 30: Windmill Maintenance completed successfully!")
	end
	return sea1PirateVillageWindmillMaintMatches
end
local function checkState7()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Sky/Electric Fighting Teacher"] ~= true) then
		setDesc("Quest 31 (Electric Fighting Teacher) already completed!")
		return true
	end
	setDesc("Quest 31: Preparing to solve Electric Fighting Teacher...")
	loadModule()
	local commF = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("CommF_")
	if not (commF) then
		return false
	end
	local Net = nil
	pcall(function()
		Net = require(ReplicatedStorage.Modules.Net)
	end)
	local RegisterHit = Net and Net:RemoteEvent("RegisterHit", true)
	local vector = Vector3.new(-4628.9, 14, -355.7)
	local response = commF:InvokeServer("ElectroQuestState")
	if response ~= 1 and response ~= 4 then
		setDesc("Quest 31: Flying to Mad Scientist to receive quest...")
		createBodyVelocity(CFrame.lookAt(vector + Vector3.new(0, 1, 2), vector), 10)
		task.wait(0.5)
		local deadline = tick() + 15
		while tick() < deadline do
			createBodyVelocity(CFrame.lookAt(vector + Vector3.new(0, 1, 2), vector), 10)
			local response2 = commF:InvokeServer("AcceptElectroQuest")
			task.wait(0.5)
			local response3 = commF:InvokeServer("ElectroQuestState")
			if response3 == 1 or response3 == 4 or response2 == 1 then
				break
			end
			task.wait(0.5)
		end
	end
	if commF:InvokeServer("ElectroQuestState") == 1 then
		setDesc("Quest 31: Searching for charged cloud on Upper Skylands...")
		local bonusMomentsController = ReplicatedStorage:FindFirstChild("Controllers") and ReplicatedStorage.Controllers:FindFirstChild("BonusMomentsController")
		local module = bonusMomentsController and pcall(require, bonusMomentsController) and require(bonusMomentsController)
		local loadedMoments = module and module:GetLoadedMoments()
		local electricFightingTeacher = loadedMoments and loadedMoments["Electric Fighting Teacher"]
		local foundM1HitRegistry = nil
		if electricFightingTeacher and electricFightingTeacher.MomentData and electricFightingTeacher.MomentData.RemoteEvents and electricFightingTeacher.MomentData.RemoteEvents.Charge then
			local result = (getupvalues or debug and debug.getupvalues)(electricFightingTeacher.MomentData.RemoteEvents.Charge)
			local list = result and result[4]
			if list then
				for k in pairs(list) do
					if k and k.Parent then
						foundM1HitRegistry = k
						break
					end
				end
			end
		end
		if not foundM1HitRegistry then
			for _, m1HitRegistry in ipairs(game:GetService("CollectionService"):GetTagged("M1HitRegistry")) do
				if m1HitRegistry:IsA("BasePart") and m1HitRegistry.Name == "cloud" and m1HitRegistry.Position.Y > 700 then
					foundM1HitRegistry = m1HitRegistry
					break
				end
			end
		end
		local position = foundM1HitRegistry and foundM1HitRegistry.Position or Vector3.new(-4997.9, 915.4, -1023.3)
		setDesc("Quest 31: Flying to Upper Skylands to strike charged cloud...")
		createBodyVelocity(CFrame.new(position + Vector3.new(0, 30, 0)), 15)
		equipTool("Melee")
		task.wait(0.5)
		local deadline = tick() + 20
		while tick() < deadline do
			local cloudPieces = workspace:FindFirstChild("CloudPieces")
			if not (not cloudPieces or not (#cloudPieces:GetChildren() > 0)) then
				break
			end
			equipTool("Melee")
			local character = localPlayer.Character
			local tool = character and character:FindFirstChildOfClass("Tool")
			if tool then
				tool:Activate()
			end
			pcall(function()
				VirtualUser:Button1Down(Vector2.zero, workspace.CurrentCamera.CFrame)
				task.wait(0.05)
				VirtualUser:Button1Up(Vector2.zero, workspace.CurrentCamera.CFrame)
			end)
			if RegisterHit and foundM1HitRegistry and foundM1HitRegistry.Parent then
				pcall(function()
					RegisterHit:FireServer(foundM1HitRegistry)
				end)
			end
			task.wait(0.3)
		end
		setDesc("Quest 31: Destroying cloud pieces to collect lightning...")
		local deadline2 = tick() + 30
		while tick() < deadline2 and commF:InvokeServer("ElectroQuestState") ~= 4 do
			local cloudPieces = workspace:FindFirstChild("CloudPieces")
			local children = cloudPieces and cloudPieces:GetChildren() or {}
			if #children == 0 then
				task.wait(0.5)
				if commF:InvokeServer("ElectroQuestState") == 4 then
					break
				end
			end
			for _, child in ipairs(children) do
				if child:IsA("BasePart") and child.Parent then
					createBodyVelocity(CFrame.new(child.Position + Vector3.new(0, 3, 0)), 15)
					equipTool("Melee")
					local character = localPlayer.Character
					local tool = character and character:FindFirstChildOfClass("Tool")
					if tool then
						tool:Activate()
					end
					pcall(function()
						VirtualUser:Button1Down(Vector2.zero, workspace.CurrentCamera.CFrame)
						task.wait(0.05)
						VirtualUser:Button1Up(Vector2.zero, workspace.CurrentCamera.CFrame)
					end)
					if RegisterHit and child.Parent then
						pcall(function()
							RegisterHit:FireServer(child)
						end)
					end
					task.wait(0.2)
				end
			end
			task.wait(0.2)
		end
	end
	setDesc("Quest 31: Returning to Mad Scientist to deliver lightning bolt...")
	createBodyVelocity(CFrame.lookAt(vector + Vector3.new(0, 1, 2), vector), 10)
	task.wait(0.5)
	for i = 1, 5 do
		local response2 = commF:InvokeServer("DeliverLightningBolt")
		task.wait(0.5)
		local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication2 or requestBonusMomentReplication2["Sea1/Sky/Electric Fighting Teacher"] ~= true) and response2 ~= 1) then
			break
		end
		task.wait(0.5)
	end
	task.wait(1)
	local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
	if not requestBonusMomentReplication2 or requestBonusMomentReplication2["Sea1/Sky/Electric Fighting Teacher"] ~= true then
		setDesc("Quest 31: Completed steps, checking server...")
	else
		setDesc("Quest 31: Electric Fighting Teacher successfully completed!")
	end
	return true
end
local function isAlive3()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Sky/The Clown's Jewels"] ~= true then
		setDesc("Quest 32: Preparing to solve The Clown's Jewels...")
		loadModule()
		local Net = nil
		pcall(function()
			Net = require(ReplicatedStorage.Modules.Net)
		end)
		local RegisterHit = Net and Net:RemoteEvent("RegisterHit", true)
		local vector = Vector3.new(-4980, 560, -600)
		createBodyVelocity(CFrame.new(vector), 10)
		task.wait(0.5)
		local CollectionService = game:GetService("CollectionService")
		local function getClownJewelsCloud()
			local clownJewelsClouds = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("PersistentParts") and workspace._WorldOrigin.PersistentParts:FindFirstChild("ClownJewelsClouds")
			return clownJewelsClouds and clownJewelsClouds:FindFirstChild("ClownJewelsCloud")
		end
		local function fireRegisterHit2(character)
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChildWhichIsA("BasePart")
			local humanoid = character:FindFirstChild("Humanoid")
			if not humanoidRootPart or not humanoid then
				return
			end
			local startTime = tick()
			while humanoid.Health > 0 and character.Parent and tick() - startTime < 20 do
				equipTool("Melee")
				if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and (localPlayer.Character.HumanoidRootPart.Position - (humanoidRootPart.Position + Vector3.new(0, 35, 0))).Magnitude > 3 then
					createBodyVelocity(CFrame.lookAt(humanoidRootPart.Position + Vector3.new(0, 35, 0), humanoidRootPart.Position), 2)
				end
				local tool = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Tool")
				if tool then
					tool:Activate()
				end
				pcall(function()
					VirtualUser:Button1Down(Vector2.zero, workspace.CurrentCamera.CFrame)
					task.wait(0.04)
					VirtualUser:Button1Up(Vector2.zero, workspace.CurrentCamera.CFrame)
				end)
				pcall(function()
					if RegisterHit then
						RegisterHit:FireServer(humanoidRootPart)
					end
				end)
				task.wait(0.1)
			end
		end
		local deadline = tick() + 180
		while true do
			if not (tick() < deadline) then
				local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
				if not requestBonusMomentReplication2 or requestBonusMomentReplication2["Sea1/Sky/The Clown's Jewels"] ~= true then
					setDesc("Quest 32: Completed Clown's Jewels operations!")
				else
					setDesc("Quest 32: The Clown's Jewels successfully completed!")
				end
				return true
			end
			local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
			if not (not requestBonusMomentReplication2 or requestBonusMomentReplication2["Sea1/Sky/The Clown's Jewels"] ~= true) then
				break
			end
			local clownJewelsChestHitbox = workspace:FindFirstChild("ClownJewelsChestHitbox")
			local clownJewelsChest = workspace:FindFirstChild("ClownJewelsChest")
			if clownJewelsChestHitbox or clownJewelsChest then
				local position = clownJewelsChestHitbox and clownJewelsChestHitbox.Position or clownJewelsChest:GetPivot().Position
				setDesc("Quest 32: Picking up Clown's Jewels Chest...")
				createBodyVelocity(CFrame.new(position), 8)
				task.wait(0.3)
				if bonusMomentsRemoteEvent then
					bonusMomentsRemoteEvent:FireServer("The Clown's Jewels", "Collect")
				end
				task.wait(1)
			else
				local clownJewelsLockedChest = workspace:FindFirstChild("ClownJewelsLockedChest")
				if clownJewelsLockedChest then
					setDesc("Quest 32: Found Locked Chest, triggering battle...")
					createBodyVelocity(CFrame.new(clownJewelsLockedChest:GetPivot().Position + Vector3.new(0, 3, 10)), 8)
					task.wait(0.5)
					if bonusMomentsRemoteEvent then
						bonusMomentsRemoteEvent:FireServer("The Clown's Jewels", "Provoke")
						task.wait(0.4)
						bonusMomentsRemoteEvent:FireServer("The Clown's Jewels", "BeginFight")
					end
					task.wait(1)
					local tagged = CollectionService:GetTagged("ClownJewelsGuard")
					if #tagged > 0 then
						setDesc(string.format("Quest 32: Eliminating %d Sky Bandits / Dark Master...", #tagged))
						for _, character in ipairs(tagged) do
							if character:FindFirstChild("Humanoid") and character.Humanoid.Health > 0 then
								fireRegisterHit2(character)
							end
						end
					end
					task.wait(1)
				else
					local part2 = getClownJewelsCloud()
					if part2 then
						setDesc("Quest 32: Following ClownJewelsCloud and attacking...")
						equipTool("Melee")
						local startTime = tick()
						while tick() - startTime < 8 and part2.Parent do
							if not (not workspace:FindFirstChild("ClownJewelsChest") and not workspace:FindFirstChild("ClownJewelsLockedChest") and not workspace:FindFirstChild("ClownJewelsChestHitbox")) then
								break
							end
							if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and (localPlayer.Character.HumanoidRootPart.Position - (part2.Position + Vector3.new(0, 10, 0))).Magnitude > 3 then
								createBodyVelocity(CFrame.new(part2.Position + Vector3.new(0, 10, 0)), 2)
							end
							local tool = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Tool")
							if tool then
								tool:Activate()
							end
							pcall(function()
								VirtualUser:Button1Down(Vector2.zero, workspace.CurrentCamera.CFrame)
								task.wait(0.04)
								VirtualUser:Button1Up(Vector2.zero, workspace.CurrentCamera.CFrame)
							end)
							pcall(function()
								if RegisterHit then
									RegisterHit:FireServer(part2)
								end
							end)
							task.wait(0.2)
						end
					else
						setDesc("Quest 32: Waiting for ClownJewelsCloud to spawn...")
						createBodyVelocity(CFrame.new(vector), 8)
					end
					task.wait(1.5)
				end
			end
			task.wait(0.5)
		end
		setDesc("Quest 32: The Clown's Jewels successfully completed!")
	else
		setDesc("Quest 32 (The Clown's Jewels) already completed!")
	end
	return true
end
local function isAlive4()
	setDesc("Quest 33: Starting Unexpected Guest quest (Sky Castle)...")
	loadModule()
	local function loadModule2()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Sky/Unexpected Guest"] ~= true) and (not list4 or list4["Sea1/Sky/Unexpected Guest"] ~= true)) then
			return true
		end
		local done = false
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local unexpectedGuest = loadedMoments and loadedMoments["Unexpected Guest"]
				if unexpectedGuest and unexpectedGuest.Completed == true then
					done = true
				end
			end
		end)
		return done
	end
	if loadModule2() then
		setDesc("Quest 33: Unexpected Guest already completed!")
	else
		local Net = nil
		pcall(function()
			Net = require(ReplicatedStorage.Modules.Net)
		end)
		local RegisterHit = Net and Net:RemoteEvent("RegisterHit", true)
		local RegisterAttack = Net and Net:RemoteEvent("RegisterAttack", true)
		local function fireRegisterAttack3(value)
			local humanoidRootPart = value:FindFirstChild("HumanoidRootPart") or value:FindFirstChildWhichIsA("BasePart")
			local humanoid = value:FindFirstChild("Humanoid")
			if not humanoidRootPart or not humanoid then
				return
			end
			local startTime = tick()
			while humanoid.Health > 0 and value.Parent and tick() - startTime < 25 do
				equipTool("Melee")
				if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and (localPlayer.Character.HumanoidRootPart.Position - (humanoidRootPart.Position + Vector3.new(0, 35, 0))).Magnitude > 3 then
					createBodyVelocity(CFrame.lookAt(humanoidRootPart.Position + Vector3.new(0, 35, 0), humanoidRootPart.Position), 2)
				end
				local tool = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Tool")
				if tool then
					tool:Activate()
				end
				pcall(function()
					VirtualUser:Button1Down(Vector2.zero, workspace.CurrentCamera.CFrame)
					task.wait(0.04)
					VirtualUser:Button1Up(Vector2.zero, workspace.CurrentCamera.CFrame)
				end)
				pcall(function()
					if RegisterAttack then
						RegisterAttack:FireServer(0)
					end
					if RegisterHit then
						RegisterHit:FireServer(humanoidRootPart)
					end
				end)
				task.wait(0.12)
			end
		end
		local function runSetDesc(vector2, amount, amount2, ...)
			local startTime = tick()
			while true do
				if not (tick() - startTime < amount2) then
					return
				end
				local skip = false
				local triggered = false
				local enemies = workspace:FindFirstChild("Enemies")
				if enemies then
					local list, iterState, iterKey = ipairs(enemies:GetChildren())
					local callback = (function(...) local step = coroutine.wrap(function(...) coroutine.yield() for k, value, firstArgItem in ... do coroutine.yield(true, k, value, firstArgItem) end return false end) step(...) return step end)(list, iterState, iterKey)
					for _, character in list, iterState, iterKey do
						while true do
							local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
							local humanoid = character:FindFirstChild("Humanoid")
							if not humanoidRootPart or not humanoid or not (humanoid.Health > 0) then
								break
							end
							local magnitude = (humanoidRootPart.Position - vector2).Magnitude
							if not (magnitude <= amount) then
								break
							end
							triggered = true
							setDesc(string.format("Quest 33: Eliminating %s (distance %.0f studs)...", character.Name, magnitude))
							fireRegisterAttack3(character)
							local result, _, result2 = callback()
							if not (result) then
								skip = true
								break
							end
							character = result2
						end
						if skip then
							break
						end
					end
				end
				if not skip and not triggered then
					return
				end
				task.wait(0.4)
			end
		end
		local vector = Vector3.new(-5035.97, 361, -1232.13)
		local vector2 = Vector3.new(-5080, 285, -1200)
		local vector3 = Vector3.new(-5170, 286, -1220)
		local vector4 = Vector3.new(-5007.9, 278.1, -1239.9)
		local vector5 = Vector3.new(-5126, 289, -1232)
		local deadline = tick() + 180
		while true do
			if not (tick() < deadline) then
				local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
				if not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Sky/Unexpected Guest"] ~= true then
					setDesc("Quest 33: Completed Unexpected Guest operations!")
				else
					setDesc("Quest 33: Unexpected Guest successfully completed!")
				end
				return true
			end
			if loadModule2() then
				break
			end
			setDesc("Quest 33: Flying to Secret Door on castle roof...")
			createBodyVelocity(CFrame.new(vector), 8)
			task.wait(0.5)
			local part2 = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Sky") and workspace.Map.Sky:FindFirstChild("SkyCastle") and workspace.Map.Sky.SkyCastle:FindFirstChild("SecretDoor") and workspace.Map.Sky.SkyCastle.SecretDoor:FindFirstChild("Part")
			if part2 then
				setDesc("Quest 33: Attacking and breaching Secret Door...")
				equipTool("Melee")
				for i = 1, 15 do
					local tool = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Tool")
					if tool then
						tool:Activate()
					end
					pcall(function()
						if RegisterAttack then
							RegisterAttack:FireServer(0)
						end
						if RegisterHit then
							RegisterHit:FireServer(part2)
						end
					end)
					task.wait(0.12)
				end
				if bonusMomentsRemoteEvent then
					bonusMomentsRemoteEvent:FireServer("Unexpected Guest", "BreakDoor")
				end
				local proximityPrompt = part2:FindFirstChildWhichIsA("ProximityPrompt")
				if proximityPrompt and fireproximityprompt then
					fireproximityprompt(proximityPrompt, 0)
					fireproximityprompt(proximityPrompt)
				end
				task.wait(1)
			end
			if bonusMomentsRemoteEvent then
				bonusMomentsRemoteEvent:FireServer("Unexpected Guest", "CutsceneDone")
			end
			setDesc("Quest 33: Entering castle interior and clearing Sky Bandits...")
			createBodyVelocity(CFrame.new(vector2), 8)
			task.wait(0.5)
			runSetDesc(vector2, 180, 25)
			setDesc("Quest 33: Approaching archway to trigger Vault guard ambush...")
			createBodyVelocity(CFrame.new(vector3), 8)
			task.wait(0.5)
			if bonusMomentsRemoteEvent then
				bonusMomentsRemoteEvent:FireServer("Unexpected Guest", "GuardsOut")
				task.wait(0.6)
				bonusMomentsRemoteEvent:FireServer("Unexpected Guest", "CutsceneDone")
			end
			task.wait(1)
			setDesc("Quest 33: Eliminating Dark Master and ambush guards...")
			runSetDesc(vector2, 200, 30)
			setDesc("Quest 33: Reading letter to obtain Vault passcode...")
			local letter = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Sky") and workspace.Map.Sky:FindFirstChild("SkyCastle") and workspace.Map.Sky.SkyCastle:FindFirstChild("SkyInterior") and workspace.Map.Sky.SkyCastle.SkyInterior:FindFirstChild("Letter")
			createBodyVelocity(CFrame.new((letter and letter.Position or vector4) + Vector3.new(0, 3, 0)), 8)
			task.wait(0.5)
			local result2 = nil
			if bonusMomentsRemoteFunction then
				for i = 1, 5 do
					local ok, result = pcall(function()
						return bonusMomentsRemoteFunction:InvokeServer("Unexpected Guest", "ReadLetter")
					end)
					if not (not ok or not result or typeof(result) ~= "string" or #result ~= 4) then
						result2 = result
						setDesc(string.format("Quest 33: Decoded Vault passcode: %s!", result2))
						break
					end
					task.wait(0.8)
				end
				if not result2 then
					pcall(function()
						local response = bonusMomentsRemoteFunction:InvokeServer("Unexpected Guest", "VaultCodes")
						if response then
							result2 = tostring(response)
						end
					end)
				end
				if not result2 then
					pcall(function()
						bonusMomentsRemoteFunction:InvokeServer("Unexpected Guest", "InspectVault")
					end)
				end
			end
			setDesc("Quest 33: Arriving at Vault and entering passcode...")
			createBodyVelocity(CFrame.new(vector5), 8)
			task.wait(0.5)
			if result2 and bonusMomentsRemoteFunction then
				pcall(function()
					bonusMomentsRemoteFunction:InvokeServer("Unexpected Guest", "TryCode", tostring(result2))
				end)
				task.wait(1.5)
			end
			setDesc("Quest 33: Collecting Vault treasure chest...")
			if bonusMomentsRemoteFunction then
				for i = 1, 6 do
					local ok, result = pcall(function()
						return bonusMomentsRemoteFunction:InvokeServer("Unexpected Guest", "TakeChest")
					end)
					if not (not ok or result ~= true) then
						setDesc("Quest 33: Successfully collected treasure chest!")
						break
					end
					task.wait(0.8)
				end
			end
			task.wait(1)
			if loadModule2() then
				setDesc("Quest 33: Unexpected Guest successfully completed!")
				return true
			end
			task.wait(1)
		end
		setDesc("Quest 33: Unexpected Guest successfully completed!")
	end
	return true
end
local function invokeBonusMoments3()
	loadModule()
	local function loadModule2()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		if not ((not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/SkyArea2/Echoes Through the Clouds"] ~= true) and (not list4 or list4["Sea1/SkyArea2/Echoes Through the Clouds"] ~= true)) then
			return true
		end
		local done = false
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local echoesThroughTheClouds = loadedMoments and loadedMoments["Echoes Through the Clouds"]
				if echoesThroughTheClouds and echoesThroughTheClouds.Completed == true then
					done = true
				end
			end
		end)
		return done
	end
	if loadModule2() then
		setDesc("Quest 34 (Echoes Through the Clouds) already completed!")
		loadModule()
		return true
	end
	local vector = Vector3.new(-7069.76, 5628.45, 488.04)
	setDesc("Quest 34: Flying to Upper Sky to Golden Bell...")
	local cframe = CFrame.lookAt(vector + Vector3.new(0, 0, 14), vector)
	local character = getCharacter() or localPlayer.Character or localPlayer.CharacterAdded:Wait()
	local humanoidRootPart = getHumanoidRootPart() or character and character:WaitForChild("HumanoidRootPart", 10)
	if humanoidRootPart then
		if humanoidRootPart.Position.Y < 4500 then
			createBodyVelocity(CFrame.new(humanoidRootPart.Position.X, 5600, humanoidRootPart.Position.Z))
		end
		createBodyVelocity(cframe)
		task.wait(0.5)
		local goldenBell = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("SkyArea2") and workspace.Map.SkyArea2:FindFirstChild("Golden Bell")
		local bell
		if goldenBell then
			bell = goldenBell:FindFirstChild("Bell", true) or goldenBell:FindFirstChildWhichIsA("BasePart", true)
			if not bell then
				bell = workspace.Map:FindFirstChild("SkyArea2") and workspace.Map.SkyArea2:FindFirstChild("Bell", true)
				if not bell then
					return false
				end
			end
		else
			bell = workspace.Map:FindFirstChild("SkyArea2") and workspace.Map.SkyArea2:FindFirstChild("Bell", true)
			if not bell then
				return false
			end
		end
		local data2 = nil
		local delayTime = 0.38
		local connection2 = nil
		local done = false
		local Net = require(ReplicatedStorage.Modules.Net)
		local RegisterAttack = Net:RemoteEvent("RegisterAttack")
		local RegisterHit = Net:RemoteEvent("RegisterHit")
		local ShootGunEvent = Net:RemoteEvent("ShootGunEvent")
		pcall(function()
			local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
			if BonusMomentsController.GetLoadedMoments then
				local loadedMoments = BonusMomentsController.GetLoadedMoments()
				local echoesThroughTheClouds = loadedMoments and loadedMoments["Echoes Through the Clouds"]
				if echoesThroughTheClouds and echoesThroughTheClouds.Active == true then
					done = true
				end
			end
		end)
		if bell and bell:FindFirstChild("EchoesBellShimmer") then
			done = true
		end
		pcall(function()
			if bonusMomentsRemoteEvent then
				connection2 = bonusMomentsRemoteEvent.OnClientEvent:Connect(function(kind, kind2, data, unused, amount)
					if kind == "Echoes Through the Clouds" then
						done = true
						if not (kind2 ~= "Listen" or type(data) ~= "table") then
							data2 = data
							if type(amount) == "number" and amount > 0.05 then
								delayTime = amount
							end
						elseif kind2 == "Finale" or kind2 == "Witness" then
							pcall(function()
								bonusMomentsRemoteFunction:InvokeServer("Echoes Through the Clouds", "WakeGod")
							end)
						end
					end
				end)
			end
		end)
		local function getChild(item)
			local character2 = localPlayer.Character
			if character2 then
				local humanoid = character2:FindFirstChildOfClass("Humanoid")
				if humanoid then
					local function checkChild(child)
						local attribute = child:GetAttribute("WeaponType") or child.ToolTip
						if not ((item ~= "Melee" or attribute ~= "Melee" and child.ToolTip ~= "Melee" and child.ToolTip ~= "Combat") and (item ~= "Sword" or attribute ~= "Sword" and child.ToolTip ~= "Sword")) then
							return true
						end
						if not (item ~= "Gun" or attribute ~= "Gun" and child.ToolTip ~= "Gun") then
							return true
						end
						if item ~= "Fruit" then
							return false
						end
						if attribute ~= "Demon Fruit" and child.ToolTip ~= "Blox Fruit" and not child.Name:find("-") then
							return false
						end
						return true
					end
					for _, child in ipairs(character2:GetChildren()) do
						if child:IsA("Tool") and checkChild(child) then
							return child
						end
					end
					for _, child in ipairs(localPlayer.Backpack:GetChildren()) do
						if child:IsA("Tool") and checkChild(child) then
							humanoid:EquipTool(child)
							task.wait(0.35)
							return child
						end
					end
					return nil
				end
			end
			return nil
		end
		local function fireRegisterAttack3(item)
			getChild(item)
			local humanoidRootPart2 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart2 then
				if not humanoidRootPart2:FindFirstChild("BellFloatHold") then
					local bodyVelocity = Instance.new("BodyVelocity")
					bodyVelocity.Name = "BellFloatHold"
					bodyVelocity.MaxForce = Vector3.new(1000000, 1000000, 1000000)
					bodyVelocity.Velocity = Vector3.zero
					bodyVelocity.Parent = humanoidRootPart2
				end
				local cframe2 = CFrame.lookAt(bell.Position + Vector3.new(0, 0, 14), bell.Position)
				if (humanoidRootPart2.Position - cframe2.Position).Magnitude > 3 then
					createBodyVelocity(cframe2)
				end
				humanoidRootPart2.AssemblyLinearVelocity = Vector3.zero
			end
			pcall(function()
				local currentCamera = workspace.CurrentCamera
				if currentCamera and bell then
					currentCamera.CFrame = CFrame.lookAt(currentCamera.CFrame.Position, bell.Position)
				end
			end)
			task.wait(0.1)
			local tool = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Tool")
			if tool then
				pcall(function()
					tool:Activate()
				end)
			end
			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:Button1Down(Vector2.zero, workspace.CurrentCamera.CFrame)
				task.wait(0.04)
				VirtualUser:Button1Up(Vector2.zero, workspace.CurrentCamera.CFrame)
			end)
			pcall(function()
				local currentCamera = workspace.CurrentCamera
				local viewportSize = currentCamera and currentCamera.ViewportSize or Vector2.new(1280, 720)
				local x = viewportSize.X / 2
				local y = viewportSize.Y / 2
				local VirtualInputManager = game:GetService("VirtualInputManager")
				VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 1)
				task.wait(0.04)
				VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 1)
			end)
			pcall(function()
				local CombatController = require(ReplicatedStorage.Controllers.CombatController)
				if CombatController and CombatController.Attack and tool then
					CombatController:Attack(tool)
				end
			end)
			if item ~= "Gun" or not ShootGunEvent then
				if RegisterAttack then
					RegisterAttack:FireServer(0.4)
				end
				if RegisterHit then
					RegisterHit:FireServer(bell)
					local fireServer = RegisterHit.FireServer
					local bell2 = bell
					local slots = {}
					local parent = goldenBell or bell.Parent
					local bell3 = bell
					local items = { parent, bell3 }
					slots[1] = items
					fireServer(RegisterHit, bell2, slots)
				end
			else
				ShootGunEvent:FireServer(bell.Position)
			end
		end
		setDesc("Quest 34: Testing Golden Bell resonance...")
		local names = { "Melee", "Sword", "Gun", "Gun", "Sword", "Melee" }
		for _, name in ipairs(names) do
			if loadModule2() or data2 then
				break
			end
			fireRegisterAttack3(name)
			task.wait(0.65)
		end
		if bonusMomentsRemoteFunction then
			pcall(function()
				bonusMomentsRemoteFunction:InvokeServer("Echoes Through the Clouds", "WakeGod")
			end)
		end
		if not (data2 or done) then
			pcall(function()
				local BonusMomentsController = require(ReplicatedStorage.Controllers.BonusMomentsController)
				if BonusMomentsController.GetLoadedMoments then
					local loadedMoments = BonusMomentsController.GetLoadedMoments()
					local echoesThroughTheClouds = loadedMoments and loadedMoments["Echoes Through the Clouds"]
					if echoesThroughTheClouds and echoesThroughTheClouds.Active == true then
						done = true
					end
				end
			end)
			if bell and bell:FindFirstChild("EchoesBellShimmer") then
				done = true
			end
		end
		if data2 or done or loadModule2() then
			local count = 0
			while _G.AutoHiddenEvents and count < 6 and not loadModule2() do
				count += 1
				if not data2 or not (#data2 > 0) then
					for _, name in ipairs(names) do
						if loadModule2() or data2 then
							break
						end
						fireRegisterAttack3(name)
						task.wait(0.65)
					end
				else
					setDesc("Quest 34: Detected Bell rhythm (" .. tostring(#data2) .. " notes)! Playing notes...")
					local data = data2
					data2 = nil
					for _, item in ipairs(data) do
						if loadModule2() then
							break
						end
						fireRegisterAttack3(tostring(item))
						task.wait(delayTime or 0.38)
					end
					task.wait(0.5)
				end
				if bonusMomentsRemoteFunction then
					pcall(function()
						bonusMomentsRemoteFunction:InvokeServer("Echoes Through the Clouds", "WakeGod")
					end)
				end
				loadModule()
				task.wait(0.5)
			end
			if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
				local bellFloatHold = localPlayer.Character.HumanoidRootPart:FindFirstChild("BellFloatHold")
				if bellFloatHold then
					bellFloatHold:Destroy()
				end
			end
			if connection2 then
				pcall(function()
					connection2:Disconnect()
				end)
			end
			local module2 = loadModule2()
			if module2 then
				setDesc("Quest 34 (Echoes Through the Clouds) HOÀN THÀNH THÀNH CÔNG!")
			else
				setDesc("Quest 34 (Echoes Through the Clouds) cycle ended.")
			end
			return module2
		end
		setDesc("Quest 34: Golden Bell event currently dormant (hourly event). Skipping to other quests...")
		if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
			local bellFloatHold = localPlayer.Character.HumanoidRootPart:FindFirstChild("BellFloatHold")
			if bellFloatHold then
				bellFloatHold:Destroy()
			end
		end
		if connection2 then
			pcall(function()
				connection2:Disconnect()
			end)
		end
	end
	return false
end
local function fireBonusMoments12()
	local vector = Vector3.new(-7389.55, 5598.91, 338.98)
	setDesc("Quest 35: Starting Temple Intel quest (Sky Temple)...")
	local function checkState8()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		return requestBonusMomentReplication and requestBonusMomentReplication["Sea1/SkyArea2/Temple Intel"] == true
	end
	if checkState8() then
		setDesc("Quest 35 (Temple Intel) already completed!")
		return true
	end
	local character = getCharacter() or localPlayer.Character or localPlayer.CharacterAdded:Wait()
	local humanoidRootPart = getHumanoidRootPart() or character and character:WaitForChild("HumanoidRootPart", 10)
	if not (humanoidRootPart) then
		return false
	end
	if humanoidRootPart.Position.Y < 4500 then
		createBodyVelocity(CFrame.new(humanoidRootPart.Position.X, 5600, humanoidRootPart.Position.Z))
	end
	createBodyVelocity(CFrame.new(vector + Vector3.new(0, 3, 0)), 200)
	loadModule()
	task.wait(0.5)
	local templeIntelPuzzle = workspace:FindFirstChild("TempleIntelPuzzle")
	if not templeIntelPuzzle then
		pcall(function()
			local bonusMomentsController = ReplicatedStorage:FindFirstChild("Controllers") and ReplicatedStorage.Controllers:FindFirstChild("BonusMomentsController")
			if bonusMomentsController then
				local loadedMoments = require(bonusMomentsController):GetLoadedMoments()
				local templeIntel = loadedMoments and loadedMoments["Temple Intel"]
				if templeIntel and templeIntel.MomentData and templeIntel.MomentData.RemoteEvents and templeIntel.MomentData.RemoteEvents.Reveal then
					templeIntel.MomentData.RemoteEvents.Reveal(templeIntel, vector, false)
				end
			end
		end)
		task.wait(0.8)
		templeIntelPuzzle = workspace:FindFirstChild("TempleIntelPuzzle")
	end
	if templeIntelPuzzle and templeIntelPuzzle:FindFirstChild("Coils") and templeIntelPuzzle.Coils:FindFirstChild("Coil1") then
		pcall(function()
			local clickDetector = templeIntelPuzzle.Coils.Coil1:FindFirstChildWhichIsA("ClickDetector", true)
			if clickDetector then
				local connections = getconnections(clickDetector.MouseClick)
				if connections and #connections > 0 then
					local upvalue = debug.getupvalues(connections[1].Function)[2]
					local upvalue2 = debug.getupvalues(upvalue)[1]
					if upvalue2 and upvalue then
						for _, item in ipairs({ "Coil1", "Coil2", "Coil3", "Coil4", "Coil5", "Coil6" }) do
							if upvalue2[item] then
								local count = 0
								while upvalue2[item].state ~= 1 and count < 6 do
									count += 1
									upvalue(item)
									while upvalue2[item].rotating do
										task.wait(0.1)
									end
									task.wait(0.2)
								end
							end
						end
					end
				end
			end
		end)
	end
	local count = 0
	while count < 5 and not checkState8() do
		count += 1
		if localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid") then
			localPlayer.Character:FindFirstChildOfClass("Humanoid"):UnequipTools()
		end
		if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and (localPlayer.Character.HumanoidRootPart.Position - (vector + Vector3.new(0, 3, 0))).Magnitude > 3 then
			createBodyVelocity(CFrame.new(vector + Vector3.new(0, 3, 0)))
		end
		if bonusMomentsRemoteEvent then
			pcall(function()
				bonusMomentsRemoteEvent:FireServer("Temple Intel", "Struck")
			end)
			task.wait(0.5)
			pcall(function()
				bonusMomentsRemoteEvent:FireServer("Temple Intel", "Solved")
			end)
		end
		setDesc("Quest 35: Waiting for Temple Intel relic handoff animation...")
		local startTime = tick()
		while tick() - startTime < 16.8 do
			if localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid") then
				localPlayer.Character:FindFirstChildOfClass("Humanoid"):UnequipTools()
			end
			if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and (localPlayer.Character.HumanoidRootPart.Position - (vector + Vector3.new(0, 3, 0))).Magnitude > 3 then
				createBodyVelocity(CFrame.new(vector + Vector3.new(0, 3, 0)))
			end
			task.wait(0.8)
		end
		setDesc("Quest 35: Receiving TakeIntel relic...")
		for i = 1, 8 do
			if not checkState8() then
				if not bonusMomentsRemoteFunction then
					task.wait(1)
					continue
				end
				local ok, result = pcall(function()
					return bonusMomentsRemoteFunction:InvokeServer("Temple Intel", "TakeIntel")
				end)
				if not ok or result ~= true then
					task.wait(1)
					continue
				end
			end
			break
		end
		loadModule()
		task.wait(0.5)
	end
	local checkStateResult = checkState8()
	if checkStateResult then
		setDesc("Quest 35 (Temple Intel) HOÀN THÀNH THÀNH CÔNG!")
	else
		setDesc("Quest 35 (Temple Intel) loop ended.")
	end
	return checkStateResult
end
local function invokeBonusMoments4()
	setDesc("Quest 36: Starting The Tyrant Awakens (Boss Wysper / Thunder God)...")
	local function checkState8()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		return requestBonusMomentReplication and requestBonusMomentReplication["Sea1/SkyArea2/The Tyrant Awakens"] == true
	end
	if checkState8() then
		setDesc("Quest 36 (The Tyrant Awakens) already completed!")
		return true
	end
	local vector = Vector3.new(-6774.6, 5725, 1237.1)
	local vector2 = Vector3.new(-7125.41, 5593.58, 111.52)
	local character = getCharacter() or localPlayer.Character or localPlayer.CharacterAdded:Wait()
	local humanoidRootPart = getHumanoidRootPart() or character and character:WaitForChild("HumanoidRootPart", 10)
	if not (humanoidRootPart) then
		return false
	end
	if humanoidRootPart.Position.Y < 4500 then
		createBodyVelocity(CFrame.new(humanoidRootPart.Position.X, 5600, humanoidRootPart.Position.Z))
	end
	local count = 0
	while count < 15 and not checkState8() do
		count += 1
		local thunderGod = nil
		local enemies = workspace:FindFirstChild("Enemies")
		if enemies then
			thunderGod = enemies:FindFirstChild("Thunder God") or enemies:FindFirstChild("Wysper")
			if not thunderGod then
				for _, enemy in ipairs(enemies:GetChildren()) do
					if not (not enemy.Name:find("Thunder") and not enemy.Name:find("God") and not enemy.Name:find("Tyrant") and not enemy.Name:find("Wysper")) and enemy:FindFirstChildOfClass("Humanoid") and enemy.Humanoid.Health > 0 then
						thunderGod = enemy
						break
					end
				end
			end
		end
		if not thunderGod or not thunderGod:FindFirstChildOfClass("Humanoid") or not (thunderGod.Humanoid.Health > 0) then
			if count % 2 == 1 then
				setDesc("Quest 36: Boss not spawned yet, patrolling Thunder Temple to awaken Thunder God...")
				createBodyVelocity(CFrame.new(vector2 + Vector3.new(0, 10, 0)), 200)
				if bonusMomentsRemoteFunction then
					pcall(function()
						bonusMomentsRemoteFunction:InvokeServer("Echoes Through the Clouds", "WakeGod")
					end)
				end
			else
				setDesc("Quest 36: Patrolling Wysper area...")
				createBodyVelocity(CFrame.new(vector + Vector3.new(0, 10, 0)), 200)
			end
			task.wait(1.5)
		else
			setDesc("Quest 36: Detected Boss " .. thunderGod.Name .. "! Eliminating...")
			fireRegisterAttack(thunderGod)
			task.wait(0.5)
		end
		loadModule()
	end
	local checkStateResult = checkState8()
	if checkStateResult then
		setDesc("Quest 36 (The Tyrant Awakens) HOÀN THÀNH THÀNH CÔNG!")
	else
		setDesc("Quest 36 (The Tyrant Awakens) loop ended.")
	end
	return checkStateResult
end
local function invokeCommF()
	setDesc("Quest 37: Starting Beyond the Bubble (Underwater Cavern)...")
	local function checkState8()
		local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
		return requestBonusMomentReplication and requestBonusMomentReplication["Sea1/Underwater City/Beyond the Bubble"] == true
	end
	if checkState8() then
		setDesc("Quest 37 (Beyond the Bubble) already completed!")
		return true
	end
	local character = getCharacter() or localPlayer.Character or localPlayer.CharacterAdded:Wait()
	local humanoidRootPart = getHumanoidRootPart() or character and character:WaitForChild("HumanoidRootPart", 10)
	if not (humanoidRootPart) then
		return false
	end
	local Net = require(ReplicatedStorage.Modules.Net)
	local commF = ReplicatedStorage.Remotes:FindFirstChild("CommF_")
	local inRange = humanoidRootPart.Position.X > 60000 and humanoidRootPart.Position.Z > 0
	local inRange2 = (humanoidRootPart.Position - Vector3.new(61690, 531.82, -1506)).Magnitude < 400
	if not (inRange or inRange2) then
		if humanoidRootPart.Position.Y > 4000 and commF then
			pcall(function()
				commF:InvokeServer("requestEntrance", Vector3.new(-4166.61, 1093.7, -347.16))
			end)
			task.wait(1)
		end
		setDesc("Quest 37: Flying to Whirlpool to enter Underwater City...")
		local vector = Vector3.new(4050.31, 20, -1814.12)
		createBodyVelocity(CFrame.new(vector), 350)
		task.wait(0.5)
		if commF then
			pcall(function()
				commF:InvokeServer("requestEntrance", Vector3.new(61163.85, 11.68, 1819.78))
			end)
			task.wait(1.5)
		end
	end
	if not inRange2 then
		setDesc("Quest 37: Entering FishmanCavern...")
		local FishmenCaveEntry = Net:RemoteEvent("FishmenCaveEntry")
		if FishmenCaveEntry then
			pcall(function()
				FishmenCaveEntry:FireServer()
			end)
			task.wait(1.5)
		end
		if (localPlayer.Character.HumanoidRootPart.Position - Vector3.new(61690, 531.82, -1506)).Magnitude >= 400 then
			local fishmenBubbles = workspace:FindFirstChild("FishmenBubbles")
			local child = fishmenBubbles and fishmenBubbles:GetChildren()[1]
			if child then
				createBodyVelocity(child.CFrame, 200)
				task.wait(0.5)
				firetouchinterest(localPlayer.Character.HumanoidRootPart, child, 0)
				firetouchinterest(localPlayer.Character.HumanoidRootPart, child, 1)
				task.wait(2)
			end
		end
	end
	local vector = Vector3.new(61696.48, 528.13, -1420.88)
	setDesc("Quest 37: Approaching CursedChest in FishmanCavern...")
	createBodyVelocity(CFrame.new(vector + Vector3.new(0, 2, 2)), 150)
	task.wait(0.5)
	if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and (localPlayer.Character.HumanoidRootPart.Position - (vector + Vector3.new(0, 2, 2))).Magnitude > 3 then
		createBodyVelocity(CFrame.new(vector + Vector3.new(0, 2, 2)))
	end
	task.wait(0.5)
	local count = 0
	while count < 10 and not checkState8() do
		count += 1
		if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and (localPlayer.Character.HumanoidRootPart.Position - (vector + Vector3.new(0, 2, 2))).Magnitude > 3 then
			createBodyVelocity(CFrame.new(vector + Vector3.new(0, 2, 2)))
		end
		setDesc("Quest 37: Opening CursedChest (Attempt " .. count .. ")...")
		if bonusMomentsRemoteFunction then
			pcall(function()
				bonusMomentsRemoteFunction:InvokeServer("Beyond the Bubble", "OpenChest")
			end)
		end
		task.wait(1.2)
		loadModule()
	end
	local checkStateResult = checkState8()
	if checkStateResult then
		setDesc("Quest 37 (Beyond the Bubble) HOÀN THÀNH THÀNH CÔNG!")
	else
		setDesc("Quest 37 (Beyond the Bubble) finished chest opening attempts.")
	end
	return checkStateResult
end
local function checkState8()
	loadModule()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Underwater City/Fishman Karate"] ~= true) then
		setDesc("Quest 38: Fishman Karate already completed!")
		return true
	end
	if not (not list4 or list4["Sea1/Underwater City/Fishman Karate"] ~= true) then
		return true
	end
	createBodyVelocity(CFrame.new(61379.8, 30, 1221.8), 10)
	loadModule()
	if bonusMomentsRemoteFunction then
		bonusMomentsRemoteFunction:InvokeServer("Fishman Karate", "Initialize")
		task.wait(0.5)
		bonusMomentsRemoteFunction:InvokeServer("Fishman Karate", "Complete")
	end
	loadModule()
	task.wait(0.5)
end
local function checkState9()
	local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
	if not (not requestBonusMomentReplication or requestBonusMomentReplication["Sea1/Underwater City/Pearl of the Deep"] ~= true) then
		setDesc("Quest 39: Pearl of the Deep already completed!")
		return true
	end
	if not (not list4 or list4["Sea1/Underwater City/Pearl of the Deep"] ~= true) then
		return true
	end
	createBodyVelocity(CFrame.new(61379.8, 30, 1221.8), 10)
	if bonusMomentsRemoteFunction then
		bonusMomentsRemoteFunction:InvokeServer("Pearl of the Deep", "OpenClam")
		task.wait(0.5)
		bonusMomentsRemoteFunction:InvokeServer("Pearl of the Deep", "ClaimPearl")
	end
	task.wait(0.5)
end
local items3 = {
	invokeEscapeFromAlcatraz,
	invokeBonusMoments,
	fireLeverJailbreak,
	getNearestInstance,
	fireRegisterHit,
	invokePricklyHarvest,
	autoHiddenEventsLoop,
	getLoadedMoments2,
	fireBonusMoments,
	fireBonusMoments2,
	fireBonusMoments3,
	function()
		return true
	end,
	getNearestMonkeyThiefFootstep,
	fireBonusMoments5,
	fireBonusMoments6,
	formatTime2,
	function()
		return true
	end,
	formatTime3,
	getFound,
	fireBonusMoments7,
	function()
		return true
	end,
	function()
		return true
	end,
	fireBonusMoments10,
	function()
		return true
	end,
	checkState5,
	formatTime4,
	checkState6,
	function()
		return true
	end,
	fireBonusMoments11,
	fireRegisterAttack2,
	checkState7,
	isAlive3,
	isAlive4,
	invokeBonusMoments3,
	fireBonusMoments12,
	invokeBonusMoments4,
	invokeCommF,
	checkState8,
	function()
		return true
	end,
}
local function setAssemblyLinearVelocity2()
	_G.AutoHiddenEvents = false
	active = false
	_G.currentTweenID = (_G.currentTweenID or 0) + 1
	setAssemblyLinearVelocity()
	if thread then
		pcall(task.cancel, thread)
		thread = nil
	end
	if thread2 then
		pcall(task.cancel, thread2)
		thread2 = nil
	end
	if thread3 then
		pcall(task.cancel, thread3)
		thread3 = nil
	end
	table.clear(values2)
	disconnectAll(false)
	pcall(function()
		local part2 = getHumanoidRootPart()
		if part2 then
			local bodyClip = part2:FindFirstChild("BodyClip")
			if bodyClip then
				bodyClip:Destroy()
			end
			part2.AssemblyLinearVelocity = Vector3.zero
			part2.AssemblyAngularVelocity = Vector3.zero
		end
	end)
	pcall(function()
		if part and part.Parent then
			part.CFrame = CFrame.new(0, -5000, 0)
		end
	end)
	loadModule()
	setDesc("Status: Stopped.")
end
local function destroy()
	if setAssemblyLinearVelocity2 then
		setAssemblyLinearVelocity2()
	end
	_G.AutoHiddenEvents = false
	active = false
	setAssemblyLinearVelocity()
	_G.currentTweenID = (_G.currentTweenID or 0) + 1
	disconnectAll(false)
	pcall(function()
		local instance = getHumanoidRootPart()
		if instance and instance:FindFirstChild("BodyClip") then
			instance.BodyClip:Destroy()
		end
	end)
	pcall(function()
		if part and part.Parent then
			part:Destroy()
		end
	end)
	loadModule()
	pcall(function()
		if Fluent and typeof(Fluent.Destroy) == "function" then
			Fluent:Destroy()
		end
	end)
	pcall(function()
		local CoreGui = game:GetService("CoreGui")
		for _, child in ipairs(CoreGui:GetChildren()) do
			if child:IsA("ScreenGui") and (child.Name == "Fluent" or child.Name == "ScreenGui" or child.Name == "UIBUTTON") and (child:FindFirstChild("AcrylicBlur") or child:FindFirstChild("Notifications") or child:FindFirstChild("Main") or child.Name == "UIBUTTON") then
				child:Destroy()
			end
		end
		for _, child in ipairs(localPlayer.PlayerGui:GetChildren()) do
			if child:IsA("ScreenGui") and (child.Name == "Fluent" or child.Name == "ScreenGui" or child.Name == "UIBUTTON") and (child:FindFirstChild("AcrylicBlur") or child:FindFirstChild("Notifications") or child:FindFirstChild("Main") or child.Name == "UIBUTTON") then
				child:Destroy()
			end
		end
	end)
	getgenv().SecretQuestsHub = nil
	print("[Secret Quests Hub] Destroyed UI and cleaned up script successfully!")
end
local function setAutoHiddenEvents()
	if not thread then
		_G.AutoHiddenEvents = true
		thread2 = task.spawn(function()
			while _G.AutoHiddenEvents do
				loadModule()
				task.wait(0.4)
			end
			thread2 = nil
		end)
		thread = task.spawn(function()
			local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
			if requestBonusMomentReplication then
				list4 = requestBonusMomentReplication
			end
			while _G.AutoHiddenEvents do
				local ok, result = pcall(function()
					if samePlaceId then
						local character = localPlayer.Character
						local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
						local humanoid = character and character:FindFirstChildOfClass("Humanoid")
						if not character or not humanoidRootPart or not humanoid or humanoid.Health <= 0 then
							setDesc("Waiting for respawn...")
							task.wait(1)
						else
							local BonusMomentInteraction = nil
							pcall(function()
								BonusMomentInteraction = require(ReplicatedStorage.Util.BonusMomentInteraction)
							end)
							if not BonusMomentInteraction or not BonusMomentInteraction.isTransformed or not BonusMomentInteraction.isTransformed(character) then
								if tick() - lastTime3 >= 4 then
									lastTime3 = tick()
									local requestBonusMomentReplication2 = invokeRequestBonusMomentReplication()
									if requestBonusMomentReplication2 then
										list4 = requestBonusMomentReplication2
									end
								end
								local item6 = nil
								local current = nil
								local item = nil
								local stored = nil
								local item2 = nil
								local saved = nil
								local item3 = nil
								local latest = nil
								local item4 = nil
								local held = nil
								for i = 1, #items2 do
									if items2[i].Id == 3 then
										item = items2[i]
										stored = i
									elseif items2[i].Id == 15 then
										item2 = items2[i]
										saved = i
									else
										if items2[i].Id == 34 then
											continue
										end
										if items2[i].Id == 8 then
											item3 = items2[i]
											latest = i
										elseif items2[i].Id == 36 then
											item4 = items2[i]
											held = i
										end
									end
								end
								if not (not item or item.Hidden or list4[item.Address] == true or not checkState()) then
									item6 = item
									current = stored
									setDesc("⭐ PRIORITY: Detected Awakened Warden! Auto selecting Quest 3...")
								end
								if not (item6 or not item2 or item2.Hidden or list4[item2.Address] == true or not checkState2()) then
									item6 = item2
									current = saved
									setDesc("⭐ PRIORITY: Detected Awakened Gorilla King! Auto selecting Quest 15...")
								end
								if not (item6 or not item4 or item4.Hidden or list4[item4.Address] == true) then
									local enemies = workspace:FindFirstChild("Enemies")
									local thunderGod = enemies and (enemies:FindFirstChild("Thunder God") or enemies:FindFirstChild("Wysper"))
									if thunderGod and thunderGod:FindFirstChildOfClass("Humanoid") and thunderGod.Humanoid.Health > 0 then
										item6 = item4
										current = held
										setDesc("⭐ PRIORITY: Detected Boss Thunder God / Wysper! Auto selecting Quest 36...")
									end
								end
								if not (item6 or not item3 or item3.Hidden or list4[item3.Address] == true or not checkState3()) then
									item6 = item3
									current = latest
									setDesc("⭐ PRIORITY: Detected Colosseum Spectators! Auto selecting Quest 8...")
								end
								if not item6 then
									for i = 1, #items2 do
										local item5 = items2[i]
										if item5.Hidden or list4[item5.Address] == true then
											continue
										end
										local amount = values2[item5.Address]
										if not amount or amount <= tick() then
											if item5.Id ~= 8 or checkState3() then
												item6 = item5
												current = i
												break
											end
											values2[item5.Address] = tick() + 300
										end
									end
								end
								if item6 then
									key2 = current
									setDesc()
									local callback = items3[item6.Id]
									if callback and _G.AutoHiddenEvents and callback() == false then
										values2[item6.Address] = values2[item6.Address] or tick() + 180
									end
									task.wait(1)
								else
									local found = false
									for i = 1, #items2 do
										local item5 = items2[i]
										if not (item5.Hidden or list4[item5.Address] == true) then
											found = true
											break
										end
									end
									if not found then
										setDesc("Congratulations! 100% of all secret quests completed!")
										setAssemblyLinearVelocity2()
										return
									end
									local triggered = false
									if not ((not item or item.Hidden or list4[item.Address] == true) and (not item2 or item2.Hidden or list4[item2.Address] == true)) then
										triggered = true
									end
									if triggered then
										setDesc("Waiting for Awakened Warden / Gorilla King (Rechecking every 8s)...")
										task.wait(8)
									else
										setDesc("All available quests on cooldown. Waiting 5s...")
										task.wait(5)
									end
								end
							else
								setDesc("Waiting for transformation effect...")
								task.wait(1)
							end
						end
						return
					end
					setAssemblyLinearVelocity2()
				end)
				if not ok then
					task.wait(1)
				end
			end
			thread = nil
		end)
	end
end
local library = loadstring(game:HttpGet("https://pastefy.app/81hFW5QA/raw"))()
local teddyHubWindow = library:CreateWindow({
	Title = "Thn [Secret Quests]",
	SubTitle = "Onwer",
	TabWidth = 160,
	Size = UDim2.fromOffset(500, 390),
	Acrylic = false,
	Theme = "Dark",
	MinimizeKey = Enum.KeyCode.End,
})
local options2 = {
	Info = teddyHubWindow:AddTab({ Title = "Info", Icon = "" }),
	Status = teddyHubWindow:AddTab({ Title = "Status", Icon = "" }),
	Main = teddyHubWindow:AddTab({ Title = "Main", Icon = "" }),
	Settings = teddyHubWindow:AddTab({ Title = "Settings", Icon = "" }),
}
pcall(function()
	if game:GetService("CoreGui"):FindFirstChild("UIBUTTON") then
		game:GetService("CoreGui"):FindFirstChild("UIBUTTON"):Destroy()
	end
end)
pcall(function()
	if localPlayer and localPlayer:FindFirstChild("PlayerGui") and localPlayer.PlayerGui:FindFirstChild("UIBUTTON") then
		localPlayer.PlayerGui:FindFirstChild("UIBUTTON"):Destroy()
	end
end)
local screenGui = Instance.new("ScreenGui")
local frame = Instance.new("Frame")
local imageButton = Instance.new("ImageButton")
local uiCorner = Instance.new("UICorner")
local uiStroke = Instance.new("UIStroke")
local VirtualInputManager = game:GetService("VirtualInputManager")
screenGui.Name = "UIBUTTON"
local function getPlayerGui()
	local ok, result = pcall(function()
		return game:GetService("CoreGui")
	end)
	if ok and result then
		local ok2, result2 = pcall(function()
			return result:GetChildren()
		end)
		if ok2 then
			return result
		end
	end
	return localPlayer:WaitForChild("PlayerGui")
end
local parent = getPlayerGui()
pcall(function()
	screenGui.Parent = parent
end)
if not screenGui.Parent then
	pcall(function()
		screenGui.Parent = localPlayer:WaitForChild("PlayerGui")
	end)
end
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
frame.Parent = screenGui
frame.BackgroundTransparency = 1
frame.Position = UDim2.new(0.15, 0, 0.16, 0)
frame.Size = UDim2.new(0, 50, 0, 50)
imageButton.Parent = frame
imageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
imageButton.BorderSizePixel = 0
imageButton.Position = UDim2.new(0, 0, 0, 0)
imageButton.Size = UDim2.new(1, 0, 1, 0)
imageButton.Image = "rbxassetid://136103435617044"
imageButton.Draggable = true
uiStroke.Parent = imageButton
uiStroke.Thickness = 3
uiStroke.Color = Color3.fromRGB(128, 0, 128)
uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
uiCorner.CornerRadius = UDim.new(1, 0)
uiCorner.Parent = imageButton
imageButton.MouseButton1Click:Connect(function()
	pcall(function()
		VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.End, false, game)
		VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.End, false, game)
	end)
end)
local HttpService_ = game:GetService("HttpService")
local autoSave = true
local active2 = true
local function checkState10()
	local options = {}
	if library and library.Options then
		for k, option in pairs(library.Options) do
			if option and option.Value ~= nil then
				options[k] = option.Value
			end
		end
	end
	options._G_SelectWeapon = _G.SelectWeapon
	options._G_TweenSpeed = _G.TweenSpeed
	options._G_BringMobEnabled = _G.BringMobEnabled
	options._G_FarmDistance = _G.FarmDistance
	options._G_HideDialogue = _G.HideDialogue
	options._G_AutoHiddenEvents = _G.AutoHiddenEvents
	options._G_FastAttack = _G.FastAttack
	options._G_AutoBuso = _G.AutoBuso
	options.AutoSave = autoSave
	local ok, result = pcall(function()
		return HttpService_:JSONEncode(options)
	end)
	if not ok or not result or not writefile then
		return false
	end
	pcall(function()
		writefile("SecretQuests_Settings.json", result)
	end)
	return true
end
local function fileExists()
	if not isfile or not readfile or not isfile("SecretQuests_Settings.json") then
		return false
	end
	local ok, result = pcall(function()
		return readfile("SecretQuests_Settings.json")
	end)
	if not ok or not result or result == "" then
		return false
	end
	local ok2, result2 = pcall(function()
		return HttpService_:JSONDecode(result)
	end)
	if not ok2 or typeof(result2) ~= "table" then
		return false
	end
	active2 = true
	for k, value in pairs(result2) do
		local options = library.Options and library.Options[k]
		if options and options.SetValue then
			pcall(function()
				options:SetValue(value)
			end)
		end
	end
	if result2._G_SelectWeapon ~= nil then
		_G.SelectWeapon = result2._G_SelectWeapon
	end
	if result2._G_TweenSpeed ~= nil then
		_G.TweenSpeed = result2._G_TweenSpeed
	end
	if result2._G_BringMobEnabled ~= nil then
		_G.BringMobEnabled = result2._G_BringMobEnabled
	end
	if result2._G_FarmDistance ~= nil then
		_G.FarmDistance = result2._G_FarmDistance
	end
	if result2._G_HideDialogue ~= nil then
		_G.HideDialogue = result2._G_HideDialogue
	end
	if result2.AutoSave ~= nil then
		autoSave = result2.AutoSave
	end
	active2 = false
	return true
end
local active3 = false
local function updateActive()
	if not active2 and autoSave and not active3 then
		active3 = true
		task.delay(0.3, function()
			active3 = false
			if not active2 then
				checkState10()
			end
		end)
	end
end
local paragraph = nil
local function updateParagraph()
	local list2 = list4 or invokeRequestBonusMomentReplication()
	local list = {}
	local count = 0
	for _, item in ipairs(items2) do
		local listEntryMatches = list2 and list2[item.Address] == true or list4 and list4[item.Address] == true
		if listEntryMatches then
			count += 1
		end
		table.insert(list, string.format("[%s] : %s", item.Name, listEntryMatches and "🟢" or "🔴"))
	end
	local title = string.format("Quests Completion Status (%d/%d)", count, #items2)
	local content = table.concat(list, "\n")
	if paragraph then
		pcall(function()
			paragraph:SetTitle(title)
			paragraph:SetDesc(content)
		end)
	else
		paragraph = options2.Status:AddParagraph({ Title = title, Content = content })
	end
end
options2.Status:AddButton({
	Title = "Refresh Status",
	Description = "Click to refresh completion status of all 39 quests",
	Callback = function()
		task.spawn(function()
			local requestBonusMomentReplication = invokeRequestBonusMomentReplication()
			if requestBonusMomentReplication and next(requestBonusMomentReplication) then
				list4 = requestBonusMomentReplication
			end
			updateParagraph()
		end)
	end,
})
task.spawn(function()
	task.wait(1.5)
	updateParagraph()
end)
local secretQuestsProgressParagraph = options2.Main:AddParagraph({ Title = "Secret Quests Progress", Content = "Loading progress from server..." })
setDesc = function(value)
	pcall(function()
		if not value then
			local count = 0
			local count2 = 0
			for _, item in ipairs(items2) do
				if not item.Hidden then
					count2 += 1
					if list4[item.Address] == true then
						count += 1
					end
				end
			end
			local item = items2[key2] or items2[1]
			local part2 = getHumanoidRootPart()
			local magnitude = part2 and math.floor((part2.Position - item.IslandPos).Magnitude) or 0
			local text = list4[item.Address] == true and "[Completed]" or "[In Progress]"
			local count3 = count * 5
			secretQuestsProgressParagraph:SetDesc(string.format([[Target: %s (%s - %dm)
Progress: %d/%d Quests | Reward: +%d Level Cap (Max Cap: %d)
Current Quest Status: %s]], item.Name, item.Island, magnitude, count, count2, count3, 2800 + count3, text))
			return
		end
		secretQuestsProgressParagraph:SetDesc(value)
	end)
end
local autoAllSecretQuestsToggle = options2.Main:AddToggle("AutoHiddenEventsToggle", {
	Title = "Auto All 39 Secret Quests",
	Description = "Automatically run quests 1 to 39 sequentially, skipping completed ones",
	Default = false,
})
autoAllSecretQuestsToggle:OnChanged(function(enabled)
	if enabled then
		if not samePlaceId then
			library:Notify({
				Title = "Secret Quests",
				Content = "Secret quests 1-39 are only for Sea 1!",
				Duration = 5,
			})
			task.spawn(function()
				task.wait(0.1)
				autoAllSecretQuestsToggle:SetValue(false)
			end)
			return
		end
		setAutoHiddenEvents()
	else
		setAssemblyLinearVelocity2()
	end
	updateActive()
end)
local items = {}
local values = {}
for _, item in ipairs(items2) do
	if not item.Hidden then
		table.insert(items, item)
		table.insert(values, string.format("[%d] %s (%s)", item.Id, item.Key, item.Island))
	end
end
local key = 1
options2.Main:AddDropdown("SelectedQuestDropdown", { Title = "Select Specific Quest", Values = values, Multi = false, Default = 1 }):OnChanged(function(value2)
	for i, value in ipairs(values) do
		if value == value2 then
			key = i
			break
		end
	end
	updateActive()
end)
options2.Main:AddButton({
	Title = "Run Selected Quest",
	Description = "Run the selected quest individually from the list above",
	Callback = function()
		if samePlaceId then
			if thread3 then
				pcall(task.cancel, thread3)
				thread3 = nil
			end
			if thread then
				pcall(task.cancel, thread)
				thread = nil
			end
			thread3 = task.spawn(function()
				_G.AutoHiddenEvents = true
				local item = items[key] or items[1]
				if item then
					key2 = item.Id
					setDesc("Running individually: " .. item.Name .. "...")
					local callback = items3[item.Id]
					if callback then
						callback()
					end
					setDesc("Completed " .. item.Name .. "!")
					_G.AutoHiddenEvents = false
					thread3 = nil
				end
			end)
			return
		end
		library:Notify({ Title = "Secret Quests", Content = "Only works in Sea 1!", Duration = 4 })
	end,
})
options2.Main:AddButton({
	Title = "Stop Current Quest",
	Description = "Immediately stop any running quest and freeze movement",
	Callback = function()
		autoAllSecretQuestsToggle:SetValue(false)
		setAssemblyLinearVelocity2()
	end,
})
local settings = options2.Settings
settings.AddDropdown(settings, "WeaponDropdown", { Title = "Combat Weapon", Values = { "Melee", "Sword" }, Multi = false, Default = "Melee" }):OnChanged(function(selectWeapon)
	_G.SelectWeapon = selectWeapon
	updateActive()
end)
options2.Settings:AddSlider("TweenSpeedSlider", {
	Title = "Tween Speed",
	Description = "Safe tween speed without rollback (100 - 300)",
	Default = 160,
	Min = 100,
	Max = 350,
	Rounding = 0,
}):OnChanged(function(tweenSpeed)
	_G.TweenSpeed = tweenSpeed
	updateActive()
end)
options2.Settings:AddToggle("BringMobToggle", { Title = "Bring Mob", Description = "Automatically bring target mobs together", Default = true }):OnChanged(function(bringMobEnabled)
	_G.BringMobEnabled = bringMobEnabled
	updateActive()
end)
options2.Settings:AddSlider("FarmDistSlider", {
	Title = "Attack Distance (Studs)",
	Description = "Safe hovering height above mobs",
	Default = 35,
	Min = 15,
	Max = 50,
	Rounding = 0,
}):OnChanged(function(farmDistance)
	_G.FarmDistance = farmDistance
	updateActive()
end)
options2.Settings:AddToggle("HideDialogueToggle", {
	Title = "Dismiss Dialogue UI (NPC / Mob)",
	Description = "Automatically dismiss dialogue popups to prevent camera locking during quests",
	Default = true,
}):OnChanged(function(hideDialogue)
	_G.HideDialogue = hideDialogue
	if hideDialogue then
		loadModule()
	end
	updateActive()
end)
options2.Settings:AddToggle("FastAttackToggle", { Title = "Fast Attack", Description = "Ultra fast attack speed for nearby mobs", Default = true }):OnChanged(function(fastAttack)
	_G.FastAttack = fastAttack
	updateActive()
end)
options2.Settings:AddToggle("AutoBusoToggle", {
	Title = "Auto Buso Haki",
	Description = "Automatically activate Buso Haki when spawned",
	Default = true,
}):OnChanged(function(autoBuso)
	_G.AutoBuso = autoBuso
	updateActive()
end)
options2.Settings:AddToggle("AutoSaveSettingsToggle", {
	Title = "Auto Save Settings",
	Description = "Automatically save settings to JSON file when modified",
	Default = true,
}):OnChanged(function(value)
	autoSave = value
end)
options2.Settings:AddButton({
	Title = "Save Settings to JSON",
	Description = "Manually save all settings to SecretQuests_Settings.json",
	Callback = function()
		if checkState10() then
			library:Notify({
				Title = "Settings Manager",
				Content = "Settings saved to SecretQuests_Settings.json successfully!",
				Duration = 3,
			})
		else
			library:Notify({ Title = "Settings Manager", Content = "Failed to save settings file!", Duration = 3 })
		end
	end,
})
options2.Settings:AddButton({
	Title = "Load Settings from JSON",
	Description = "Load and apply saved settings from SecretQuests_Settings.json",
	Callback = function()
		if fileExists() then
			library:Notify({
				Title = "Settings Manager",
				Content = "Settings loaded and applied successfully!",
				Duration = 3,
			})
		else
			library:Notify({
				Title = "Settings Manager",
				Content = "No saved settings file found or failed to read!",
				Duration = 3,
			})
		end
	end,
})
task.spawn(function()
	task.wait(0.2)
	if not fileExists() then
		checkState10()
	end
	active2 = false
end)
getgenv().SecretQuestsHub = { Destroy = destroy, Unload = destroy }
options2.Info:AddButton({
	Title = "Copy Discord Invite",
	Description = "Click to copy the Discord invite link",
	Callback = function()
		setclipboard("https://dsc.gg/thncommunity")
	end,
})
local Players2 = game:GetService("Players")
local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local RunService2 = game:GetService("RunService")
local localPlayer2 = Players2.LocalPlayer
local enemies = Workspace:WaitForChild("Enemies")
local characters = Workspace:WaitForChild("Characters")
local net = ReplicatedStorage2.Modules.Net
local reRegisterAttack = net["RE/RegisterAttack"]
local reRegisterHit = net["RE/RegisterHit"]
local foundChild = nil
local attribute = nil
local items4 = { ReplicatedStorage2.Util, ReplicatedStorage2.Common, ReplicatedStorage2.Remotes, ReplicatedStorage2.Assets, ReplicatedStorage2.FX }
for _, instance in next, items4 do
	do
		local children, getChildrenResult = instance:GetChildren()
		for _, instance2 in next, children, getChildrenResult do
			if instance2:IsA("RemoteEvent") and instance2:GetAttribute("Id") then
				foundChild = instance2
				attribute = instance2:GetAttribute("Id")
			end
		end
	end
	instance.ChildAdded:Connect(function(child)
		if child:IsA("RemoteEvent") and child:GetAttribute("Id") then
			foundChild = child
			attribute = child:GetAttribute("Id")
		end
	end)
end
local module = {
	Rate = 0.036,
	GetMob = function(self2, instance, instance2)
		local position = instance:GetPivot().Position
		local characters2 = {}
		local children, getChildrenResult = instance2:GetChildren()
		for _, character in next, children, getChildrenResult do
			local humanoid = character:FindFirstChild("Humanoid")
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if humanoid and humanoidRootPart and humanoid.Health > 0 and (humanoidRootPart.Position - position).Magnitude <= 60 then
				characters2[#characters2 + 1] = character
			end
		end
		return characters2
	end,
	Collect = function(self2, value)
		local values3 = {}
		local mob = self2:GetMob(value, enemies)
		local mob2 = self2:GetMob(value, characters)
		for i = 1, #mob do
			values3[#values3 + 1] = mob[i]
		end
		for i = 1, #mob2 do
			values3[#values3 + 1] = mob2[i]
		end
		return values3
	end,
}
local function fast(object)
	local character = localPlayer2.Character
	if character then
		local collectResult = object:Collect(character)
		if #collectResult < 1 then
			return
		end
		local values3 = {}
		for i = 1, #collectResult do
			local head = collectResult[i]:FindFirstChild("Head") or collectResult[i].PrimaryPart
			if head then
				values3[#values3 + 1] = { collectResult[i], head }
			end
		end
		if #values3 < 1 then
			return
		end
		reRegisterAttack:FireServer(module.Rate)
		reRegisterHit:FireServer(values3[1][2], values3)
	end
end
module.Fast = fast
local function invokeSeed()
	local character = localPlayer2.Character
	if character then
		local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
		if humanoidRootPart then
			local values3 = {}
			local function loadHumanoid(instance)
				local children, getChildrenResult = instance:GetChildren()
				for _, character2 in next, children, getChildrenResult do
					local humanoid = character2:FindFirstChild("Humanoid")
					local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")
					if humanoid and humanoidRootPart2 and humanoid.Health > 0 and character2 ~= character and (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude <= 60 then
						local children2, getChildrenResult2 = character2:GetChildren()
						for _, instance2 in next, children2, getChildrenResult2 do
							if instance2:IsA("BasePart") then
								values3[#values3 + 1] = { character2, instance2 }
							end
						end
					end
				end
			end
			loadHumanoid(enemies)
			loadHumanoid(characters)
			if not (#values3 < 1) then
				local response = net.seed:InvokeServer()
				reRegisterAttack:FireServer()
				local head = values3[1][1]:FindFirstChild("Head")
				if head then
					reRegisterHit:FireServer(head, values3, {})
					if foundChild then
						local bits = math.floor(Workspace:GetServerTimeNow() / 10 % 10) + 1
						foundChild:FireServer(("RE/RegisterHit"):gsub(".", function(options)
							return string.char(bit32.bxor(options:byte(), bits))
						end), bit32.bxor(attribute + 909090, response * 2), head, values3)
					end
				end
			end
		end
	end
end
pcall(function()
	require(ReplicatedStorage2.Util.CameraShaker):Stop()
end)
_G.FastAttack = _G.FastAttack ~= false
_G.AutoBuso = _G.AutoBuso ~= false
task.spawn(function()
	while task.wait(module.Rate) do
		if _G.FastAttack then
			module:Fast()
		end
	end
end)
RunService2.Heartbeat:Connect(function()
	if _G.FastAttack then
		pcall(invokeSeed)
	end
end)
task.spawn(function()
	while task.wait() do
		if _G.FastAttack then
			local character = localPlayer2.Character
			if character then
				local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart then
					local text = tostring(localPlayer2.UserId):sub(2, 4) .. tostring(coroutine.running()):sub(11, 15)
					local triggered = false
					local children, getChildrenResult = enemies:GetChildren()
					for _, character2 in next, children, getChildrenResult do
						local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")
						local humanoid = character2:FindFirstChild("Humanoid")
						if humanoidRootPart2 and humanoid and humanoid.Health > 0 and (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude <= 60 then
							if not triggered then
								reRegisterAttack:FireServer()
								triggered = true
							end
							reRegisterHit:FireServer(humanoidRootPart2, { { character2, humanoidRootPart2 } }, nil, nil, text)
						end
					end
				end
			end
		else
			task.wait(0.2)
		end
	end
end)
task.spawn(function()
	while true do
		if _G.AutoBuso then
			pcall(function()
				local character = localPlayer2.Character
				if not (not character or not character:FindFirstChild("Humanoid") or not (character.Humanoid.Health > 0) or character:FindFirstChild("HasBuso")) then
					ReplicatedStorage2:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("Buso")
				end
			end)
		end
		task.wait(1)
	end
end)
spawn(function()
	local ReplicatedStorage3 = game:GetService("ReplicatedStorage")
	local Net = require(ReplicatedStorage3.Modules.Net)
	local BonusMomentsController = require(ReplicatedStorage3.Controllers.BonusMomentsController)
	local GuideModule = require(ReplicatedStorage3.GuideModule)
	local bonusMomentsRemoteFunction2 = ReplicatedStorage3.Remotes:FindFirstChild("BonusMomentsRemoteFunction") or ReplicatedStorage3.Remotes:FindFirstChild("BonusMomentsFunction")
	local bonusMomentsRemoteEvent2 = ReplicatedStorage3.Remotes:FindFirstChild("BonusMomentsRemoteEvent") or ReplicatedStorage3.Remotes:FindFirstChild("BonusMomentsEvent")
	local BonusMomentsGuide = Net:RemoteFunction("BonusMomentsGuide")
	while true do
		pcall(function()
			local loadedMoments = BonusMomentsController:GetLoadedMoments() or {}
			local rescueHasan = loadedMoments["Rescue Hasan"]
			if not (not rescueHasan or rescueHasan.Completed or rescueHasan.Progress ~= 1 or not bonusMomentsRemoteEvent2) then
				pcall(function()
					bonusMomentsRemoteEvent2:FireServer("Rescue Hasan", "Interact")
				end)
			end
			local pricklyHarvest = loadedMoments["Prickly Harvest"]
			if not (not pricklyHarvest or pricklyHarvest.Completed) then
				local ok, result = pcall(function()
					return pricklyHarvest:InvokeServer("TurnInReady")
				end)
				if ok and result == true then
					pcall(function()
						pricklyHarvest:InvokeServer("Interact")
					end)
				end
			end
			local donMegalo = loadedMoments["Don Megalo"]
			if not (not donMegalo or donMegalo.Completed or not bonusMomentsRemoteFunction2) then
				pcall(function()
					bonusMomentsRemoteFunction2:InvokeServer("Don Megalo", "ClaimCape")
				end)
			end
			local earlyAccess = loadedMoments["Early Access"]
			if not (not earlyAccess or earlyAccess.Completed or not bonusMomentsRemoteFunction2) then
				pcall(function()
					bonusMomentsRemoteFunction2:InvokeServer("Early Access", "ClaimReward")
				end)
			end
			local tavernBrawl = loadedMoments["Tavern Brawl"]
			if not (not tavernBrawl or tavernBrawl.Completed or not bonusMomentsRemoteEvent2) then
				pcall(function()
					bonusMomentsRemoteEvent2:FireServer("Tavern Brawl", "ClaimReward")
				end)
			end
			local lookout = loadedMoments.Lookout
			if not (not lookout or lookout.Completed or not bonusMomentsRemoteFunction2) then
				pcall(function()
					bonusMomentsRemoteFunction2:InvokeServer("Lookout", "FinishFinale")
				end)
			end
			if BonusMomentsGuide then
				local seen = {}
				local npcList = GuideModule.Data.NPCList or {}
				for _, data in pairs(npcList) do
					if type(data) == "table" and data.InternalQuestName then
						seen[data.InternalQuestName] = true
					end
				end
				for _, item in ipairs({ "TravelDressrosa", "SkyAngelGuard", "DesertMerchant", "FrozenAbilityTeacher" }) do
					seen[item] = true
				end
				for k in pairs(seen) do
					pcall(function()
						BonusMomentsGuide:InvokeServer("InteractQuestGiver", k)
					end)
				end
			end
		end)
		task.wait(90)
	end
end)
