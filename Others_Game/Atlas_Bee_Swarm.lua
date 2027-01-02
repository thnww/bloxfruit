while not (game:IsLoaded() ~= false and game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("LoadingScreenGui") ~= nil and game:GetService("Players").LocalPlayer.PlayerGui.LoadingScreenGui.LoadingMessage.Visible ~= true) do
	task.wait()
end
local VirtualInputManager = game:GetService("VirtualInputManager")
local PathfindingService = game:GetService("PathfindingService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local localPlayer = game:GetService("Players").LocalPlayer
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
if game.PlaceId ~= 15579077077 and game.PlaceId ~= 15679230881 then
	TeleportService:Teleport(15579077077, localPlayer)
	return
end
if localPlayer.UserId == 3049989742 then
	return game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Error", Text = "table index is nil", Duration = 5 })
end
local StarterGui
if localPlayer.UserId == 2011594783 then
	StarterGui = game:GetService("StarterGui")
	return StarterGui:SetCore("SendNotification", { Title = "Error", Text = "table index is nil", Duration = 5 })
end
if localPlayer.UserId == 5643986803 then
	StarterGui = game:GetService("StarterGui")
	return StarterGui:SetCore("SendNotification", { Title = "Error", Text = "table index is nil", Duration = 5 })
end
if localPlayer.UserId == 4240500432 then
	StarterGui = game:GetService("StarterGui")
	return StarterGui:SetCore("SendNotification", { Title = "Error", Text = "table index is nil", Duration = 5 })
end
if localPlayer.UserId == 3273886582 then
	StarterGui = game:GetService("StarterGui")
	return StarterGui:SetCore("SendNotification", { Title = "Error", Text = "table index is nil", Duration = 5 })
end
if localPlayer.UserId == 6001256454 then
	StarterGui = game:GetService("StarterGui")
	return StarterGui:SetCore("SendNotification", { Title = "Error", Text = "table index is nil", Duration = 5 })
end
if localPlayer.UserId == 6004795951 then
	StarterGui = game:GetService("StarterGui")
	return StarterGui:SetCore("SendNotification", { Title = "Error", Text = "table index is nil", Duration = 5 })
end
if localPlayer.UserId == 3801409752 then
	StarterGui = game:GetService("StarterGui")
	return StarterGui:SetCore("SendNotification", { Title = "Error", Text = "table index is nil", Duration = 5 })
end
if localPlayer.UserId == 4106903444 then
	StarterGui = game:GetService("StarterGui")
	return StarterGui:SetCore("SendNotification", { Title = "Error", Text = "table index is nil", Duration = 5 })
end
if localPlayer.UserId == 4875308344 then
	StarterGui = game:GetService("StarterGui")
	return StarterGui:SetCore("SendNotification", {
		Title = "Error",
		Text = "table index is nil",
		Duration = 5,
	})
end
if identifyexecutor ~= nil and identifyexecutor():find("Solara") ~= nil then
	return game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = "Warning",
		Text = "Your executor is not supported",
		Duration = 15,
	})
end
local options = {
	autofarm = {
		enabled = false,
		autodig = false,
		farmcombococonuts = true,
		comboamount = 0,
		farmcoconuts = true,
		farmflowers = true,
		farmleaves = true,
		ignorehoneytokens = false,
	},
	antilag = {
		norender = false,
		bssui = false,
		tokens = false,
		particles = false,
		flowers = false,
		textures = false,
		decorations = false,
		players = false,
		main = false,
	},
	misc = {
		mobiletoggle = false,
		time = false,
		serverhop = false,
		stickerplanters = false,
		stickers = false,
		discardstickers = false,
		discardselect = false,
		stickerboard = true,
		wanted = false,
	},
	webhook = { enabled = false, url = "" },
}
local options2 = { honeyatstart = localPlayer.CoreStats.Honey.Value, start = os.time() }
local function getHumanoidRootPart()
	return localPlayer.Character:WaitForChild("HumanoidRootPart")
end
local function getHumanoid()
	return localPlayer.Character:WaitForChild("Humanoid")
end
local path = PathfindingService:CreatePath({ AgentRadius = getHumanoidRootPart().Size.X, WaypointSpacing = 15 })
local module4, handleProperties
local str = "Stop"
module4 = { [str] = function(options3)
	if getHumanoid().health ~= 0 then
		if options3.completed ~= nil then
			options3.completed = true
			options3.break1 = true
		end
		getHumanoid():MoveTo(getHumanoidRootPart().Position)
	end
end }
handleProperties = function(properties, result)
	for k, property in pairs(properties) do
		if type(property) == "table" and type(result[k]) == "table" then
			str(property, result[k])
		elseif result[k] ~= nil then
			properties[k] = result[k]
		end
	end
end
local function saveFile()
	writefile("atlashivehub-" .. localPlayer.Name .. ".json", HttpService:JSONEncode(options))
end
local function getState()
	local startTime = tick()
	while true do
		if getHumanoid().Jump ~= true and getHumanoid():GetState() ~= Enum.HumanoidStateType.Freefall and getHumanoid():GetState() ~= Enum.HumanoidStateType.Landed and localPlayer.Character:FindFirstChild("Glider") == nil then
			return
		end
		if not (tick() - startTime < 3) then
			return
		end
		RunService.Heartbeat:Wait()
	end
end
local function enable()
	local connections = {}
	pcall(function()
		for _, connection in pairs(getconnections(UserInputService.JumpRequest)) do
			table.insert(connections, connection)
			connection:Disable()
		end
	end)
	getHumanoid().Jump = true
	for _, connection in ipairs(connections) do
		connection:Enable()
	end
end
local function getMagnitude(position2, arg2)
	local position = getHumanoidRootPart().Position
	local v_48 = arg2 and Vector3.new(position2.X, getHumanoidRootPart().Position.Y, position2.Z)
	return (position - (v_48 or position2)).magnitude
end
local function checkState(k)
	if k:FindFirstChildOfClass("Decal") ~= nil then
		local texture = k:FindFirstChildOfClass("Decal").Texture
		if texture ~= "rbxassetid://1472135114" and texture ~= "rbxassetid://2028574353" then
			return
		end
		return true
	end
end
local function fn7(value)
	local amount = tonumber(math.round(value))
	if amount == 0 then
		return "0"
	end
	local inRange = amount < 0
	local amount2 = math.abs(amount)
	local text = ""
	local count = 0
	local names = { "k", "M", "B", "T", "Qd", "Qn", "Sx", "Sp", "O", "N" }
	math.floor(math.log10(amount2) + 1)
	while amount2 > 999 do
		count += 1
		local name = names[count] or "?"
		amount2 /= 1000
		text = math.floor(amount2 * 100) / 100 .. name
	end
	if count == 0 then
		text = tostring(amount2)
	end
	if inRange then
		text = "-" .. text
	end
	return text
end
local module = {
	list = {},
	Add = function(self2, key, callback)
		local thread = task.spawn(callback)
		if thread then
			self2.list[key] = thread
		end
	end,
	Get = function(self2, key)
		return self2.list[key]
	end,
	Cancel = function(self2, key)
		local v_48 = self2.list[key]
		if v_48 ~= nil then
			pcall(function()
				task.cancel(v_48)
			end)
			self2.list[key] = nil
		end
	end,
	CancelAll = function(self2)
		for k, value in pairs(self2.list) do
			pcall(function()
				task.cancel(value)
			end)
			self2.list[k] = nil
		end
	end,
}
local module2
module2 = {
	list = {},
	Add = function(self2, key, arg2)
		self2.list[key] = arg2
	end,
	Get = function(self2, key)
		return self2.list[key]
	end,
	Cancel = function(self2, key)
		local connection = self2.list[key]
		if connection ~= nil then
			pcall(function()
				connection:Disconnect()
			end)
			self2.list[key] = nil
		end
	end,
	CancelAll = function(self2)
		for k, connection in pairs(module2.list) do
			pcall(function()
				connection:Disconnect()
			end)
			self2.list[k] = nil
		end
	end,
}
local object, text, visible, list, ScrollingFrame5, ScrollingFrame6, TextButton5, uicolor, backgroundColor3, backgroundColor32
local backgroundColor33, backgroundColor34, point, ScreenGui, ImageLabel
do
	local name = ""
	object = {}
	local CoreGui = game:GetService("CoreGui")
	local d12h9hf8391fy8931 = CoreGui:FindFirstChild("d12h9hf8391fy8931", true)
	if d12h9hf8391fy8931 ~= nil then
		local BoolValue = Instance.new("BoolValue")
		BoolValue.Name = "S"
		BoolValue.Parent = d12h9hf8391fy8931.Parent
	end
	text = "Atlas v1.0"
	visible = true
	list = {}
	ScrollingFrame5 = nil
	ScrollingFrame6 = nil
	TextButton5 = nil
	uicolor = Color3.fromRGB(41, 74, 122)
	local backgroundColor35 = Color3.fromRGB(21, 22, 23)
	backgroundColor3 = Color3.fromRGB(30, 30, 30)
	backgroundColor32 = Color3.fromRGB(42, 42, 42)
	backgroundColor33 = Color3.fromRGB(52, 53, 56)
	backgroundColor34 = Color3.fromRGB(65, 67, 71)
	if _G.uicolor ~= nil then
		uicolor = _G.uicolor
	end
	if _G.title ~= nil and _G.title:lower():find("atlas") ~= nil and _G.title:lower():find("pre") == nil then
		text = _G.title
	end
	Vector2.new(450, 280)
	point = Vector2.new(450, 280)
	local parts = ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz1234567890"):split("")
	for i = 1, 12 do
		name ..= parts[math.random(1, #parts)]
	end
	ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = name
	ScreenGui.Parent = CoreGui
	ImageLabel = _G.background ~= nil and Instance.new("ImageLabel") or Instance.new("Frame")
	ImageLabel.Name = "Window"
	ImageLabel.Active = true
	ImageLabel.BackgroundColor3 = backgroundColor35
end
ImageLabel.BorderSizePixel = 0
ImageLabel.ClipsDescendants = true
ImageLabel.Position = UDim2.new(0, 20, 0, 20)
ImageLabel.Size = UDim2.new(0, point.X, 0, point.Y)
ImageLabel.Parent = ScreenGui
local ImageLabel5 = ImageLabel
local inRange = ScreenGui.AbsoluteSize.X >= 750 and ScreenGui.AbsoluteSize.Y >= 400
if _G.background ~= nil then
	ImageLabel.Image = _G.background
end
local BoolValue = Instance.new("BoolValue")
BoolValue.Name = "d12h9hf8391fy8931"
BoolValue.Parent = ImageLabel
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 5)
UICorner.Parent = ImageLabel
do
	local Frame = Instance.new("Frame")
	Frame.Name = "Bar"
	Frame.BackgroundColor3 = uicolor
	Frame.BorderSizePixel = 0
	Frame.Size = UDim2.new(1, 0, 0, 25)
	Frame.Parent = ImageLabel
	local UICorner2 = Instance.new("UICorner")
	UICorner2.CornerRadius = UDim.new(0, 5)
	UICorner2.Parent = Frame
	local TextLabel = Instance.new("TextLabel")
	TextLabel.Name = "Title"
	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.Text = text
	TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel.TextSize = 14
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.Position = UDim2.new(0, 10, 0, 0)
	TextLabel.Size = UDim2.new(0.5, -10, 0, 25)
	TextLabel.Parent = Frame
	local ImageButton = Instance.new("ImageButton")
	ImageButton.Name = "Indicator"
	ImageButton.BackgroundTransparency = 1
	ImageButton.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"
	ImageButton.Position = UDim2.new(1, -25, 0, 2.5)
	ImageButton.Rotation = 90
	ImageButton.Size = UDim2.new(0, 20, 0, 20)
	ImageButton.Parent = Frame
	local Frame2 = Instance.new("Frame")
	Frame2.BackgroundColor3 = uicolor
	Frame2.BorderSizePixel = 0
	Frame2.Position = UDim2.new(0, 0, 0.85, 0)
	Frame2.Size = UDim2.new(1, 0, 0, 4)
	Frame2.Parent = Frame
	local active = nil
	local position = nil
	local position2 = nil
	module2:Add("barstart", Frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			active = true
			position = input.Position
			position2 = ImageLabel.Position
			module2:Add("barexit", input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					active = nil
				end
			end))
			return
		end
		if input.UserInputType == Enum.UserInputType.Touch then
			active = true
			position = input.Position
			position2 = ImageLabel.Position
			module2:Add("barexit", input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					active = nil
				end
			end))
		end
	end))
	module2:Add("bardrag", UserInputService.InputChanged:Connect(function(input)
		if active == true then
			local point2
			if input.UserInputType == Enum.UserInputType.MouseMovement then
				point2 = input.Position - position
				ImageLabel.Position = UDim2.new(position2.X.Scale, position2.X.Offset + point2.X, position2.Y.Scale, position2.Y.Offset + point2.Y)
				return
			end
			if input.UserInputType == Enum.UserInputType.Touch then
				point2 = input.Position - position
				ImageLabel.Position = UDim2.new(position2.X.Scale, position2.X.Offset + point2.X, position2.Y.Scale, position2.Y.Offset + point2.Y)
			end
		end
	end))
	module2:Add("toggle", ImageButton.MouseButton1Click:Connect(function()
		visible = not visible
		Frame.Frame.Visible = visible
		TweenService:Create(ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = visible and UDim2.new(0, point.X, 0, point.Y) or UDim2.new(0, point.X, 0, 25) }):Play()
		TweenService:Create(ImageButton, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Rotation = visible and 90 or 180 }):Play()
	end))
end
local ScrollingFrame
do
	local Frame = Instance.new("Frame")
	Frame.Name = "TabButtons"
	Frame.BackgroundColor3 = backgroundColor3
	Frame.BackgroundTransparency = 1
	Frame.BorderSizePixel = 0
	Frame.Position = UDim2.new(0, 0, 0, 25)
	Frame.Size = UDim2.new(0, 90, 1, -25)
	Frame.Parent = ImageLabel
	ScrollingFrame = Instance.new("ScrollingFrame")
	ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ScrollingFrame.BackgroundTransparency = 1
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.CanvasSize = UDim2.new()
	ScrollingFrame.ScrollBarThickness = 0
	ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
	ScrollingFrame.Position = UDim2.new(0, 5, 0, 5)
	ScrollingFrame.Size = UDim2.new(1, -10, 1, -10)
	ScrollingFrame.Parent = Frame
	local UIListLayout = Instance.new("UIListLayout")
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 4)
	UIListLayout.Parent = ScrollingFrame
	if inRange == true then
		Frame.BackgroundTransparency = 0
		ImageLabel.Size = UDim2.new(0, 750, 0, 400)
		local point2 = Vector2.new(750, 400)
		point = Vector2.new(750, 400)
		local UICorner2 = Instance.new("UICorner")
		UICorner2.CornerRadius = UDim.new(0, 5)
		UICorner2.Parent = Frame
		local Frame2 = Instance.new("Frame")
		Frame2.Name = "Resize"
		Frame2.BackgroundTransparency = 1
		Frame2.BorderSizePixel = 0
		Frame2.Position = UDim2.new(1, -20, 1, -20)
		Frame2.Size = UDim2.new(0, 20, 0, 20)
		Frame2.Parent = ImageLabel
		local active = nil
		module2:Add("resizestart", Frame2.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				active = true
				module2:Add("resizeexit", input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						active = nil
					end
				end))
				return
			end
			if input.UserInputType == Enum.UserInputType.Touch then
				active = true
				module2:Add("resizeexit", input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						active = nil
					end
				end))
			end
		end))
		module2:Add("resizedrag", UserInputService.InputChanged:Connect(function(input)
			if active == true and visible == true and not (input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch) then
				if options2.inset == nil then
					local ScreenGui2 = Instance.new("ScreenGui")
					ScreenGui2.SafeAreaCompatibility = Enum.SafeAreaCompatibility.FullscreenExtension
					ScreenGui2.ScreenInsets = Enum.ScreenInsets.None
					ScreenGui2.Enabled = false
					ScreenGui2.Parent = game.CoreGui
					options2.inset = ScreenGui2.AbsolutePosition
					ScreenGui2:Destroy()
				end
				local point3 = UserInputService:GetMouseLocation() + options2.inset + Vector2.new(3, 3)
				local x = point3.X - ImageLabel.AbsolutePosition.X
				local y = point3.Y - ImageLabel.AbsolutePosition.Y
				if point2.X <= x and point2.Y <= y then
					ImageLabel.Size = UDim2.new(0, x, 0, y)
					point = Vector2.new(x, y)
				elseif point2.X <= x then
					ImageLabel.Size = UDim2.new(0, x, 0, point2.Y)
					point = Vector2.new(x, point2.Y)
				elseif point2.Y <= y then
					ImageLabel.Size = UDim2.new(0, point2.X, 0, y)
					point = Vector2.new(point2.X, y)
				else
					ImageLabel.Size = UDim2.new(0, point2.X, 0, point2.Y)
					point = Vector2.new(point2.X, point2.Y)
				end
			end
		end))
	end
end
do
	local Frame = Instance.new("Frame")
	Frame.Name = "SearchBox"
	Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame.BackgroundTransparency = 0.96
	Frame.BorderSizePixel = 0
	Frame.Size = UDim2.new(1, 0, 0, 23)
	Frame.Parent = ScrollingFrame
	local Frame2 = Instance.new("Frame")
	Frame2.Name = "Divider"
	Frame2.BackgroundColor3 = Color3.fromRGB(56, 56, 56)
	Frame2.BorderSizePixel = 0
	Frame2.Position = UDim2.new(0, 0, 0, 28)
	Frame2.Size = UDim2.new(1, 0, 0, 2)
	Frame2.Parent = ScrollingFrame
	local UICorner2 = Instance.new("UICorner")
	UICorner2.CornerRadius = UDim.new(0, 4)
	UICorner2.Parent = Frame
	local TextBox = Instance.new("TextBox")
	TextBox.BackgroundTransparency = 1
	TextBox.Font = Enum.Font.GothamBold
	TextBox.PlaceholderText = "Search"
	TextBox.PlaceholderColor3 = Color3.fromRGB(237, 237, 237)
	TextBox.Text = ""
	TextBox.TextColor3 = Color3.fromRGB(237, 237, 237)
	TextBox.TextSize = 11.5
	TextBox.Position = UDim2.new(0, 0, 0, 0)
	TextBox.Size = UDim2.new(1, 0, 0, 23)
	TextBox.Parent = Frame
	local ImageLabel2 = Instance.new("ImageLabel")
	ImageLabel2.Name = "SearchIcon"
	ImageLabel2.BackgroundTransparency = 1
	ImageLabel2.Image = "rbxassetid://10734943674"
	ImageLabel2.Position = UDim2.new(0, 5, 0, 5)
	ImageLabel2.Size = UDim2.new(0, 12, 0, 12)
	ImageLabel2.Parent = Frame
	module2:Add("search", TextBox.Changed:Connect(function()
		if #TextBox.Text > 0 and TextBox.Text ~= "Search" then
			for _, child in ipairs(ScrollingFrame:GetChildren()) do
				if child.ClassName == "TextButton" then
					if child.Text:lower():find(TextBox.Text:lower(), 1, true) == nil then
						child.Visible = false
					else
						child.Visible = true
					end
				end
			end
			for _, value in pairs(list) do
				if value[1]:lower():find(TextBox.Text:lower(), 1, true) ~= nil then
					value[2].Visible = true
				end
			end
			return
		end
		for _, child in ipairs(ScrollingFrame:GetChildren()) do
			if child.ClassName == "TextButton" then
				child.Visible = true
			end
		end
	end))
end
object.AddTab = function(text4, image, value3)
	local object2 = {}
	local TextButton = Instance.new("TextButton")
	TextButton.AutoButtonColor = false
	TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextButton.BackgroundTransparency = 0.96
	TextButton.Font = Enum.Font.GothamBold
	TextButton.Text = image and "        " .. text4 or text4
	TextButton.TextColor3 = Color3.fromRGB(237, 237, 237)
	TextButton.TextSize = 11.5
	TextButton.TextXAlignment = Enum.TextXAlignment.Left
	TextButton.Size = UDim2.new(1, 0, 0, 23)
	TextButton.Parent = ScrollingFrame
	local UICorner2 = Instance.new("UICorner")
	UICorner2.CornerRadius = UDim.new(0, 4)
	UICorner2.Parent = TextButton
	local ImageLabel2 = Instance.new("ImageLabel")
	ImageLabel2.Name = "TabIcon"
	ImageLabel2.BackgroundTransparency = 1
	ImageLabel2.Image = image
	ImageLabel2.Position = UDim2.new(0, 5, 0, 5)
	ImageLabel2.Size = UDim2.new(0, 12, 0, 12)
	ImageLabel2.Parent = TextButton
	local ScrollingFrame2 = Instance.new("ScrollingFrame")
	ScrollingFrame2.Name = "Tab"
	ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ScrollingFrame2.BackgroundTransparency = 1
	ScrollingFrame2.BorderSizePixel = 0
	ScrollingFrame2.CanvasSize = UDim2.new()
	ScrollingFrame2.ScrollBarThickness = 5
	ScrollingFrame2.ScrollBarImageTransparency = 1
	ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y
	ScrollingFrame2.VerticalScrollBarInset = Enum.ScrollBarInset.None
	ScrollingFrame2.Position = UDim2.new(0, 95, 0, 30)
	ScrollingFrame2.Size = UDim2.new(1, -95, 1, -30)
	local UIPadding = Instance.new("UIPadding")
	UIPadding.PaddingBottom = UDim.new(0, 5)
	UIPadding.Parent = ScrollingFrame2
	local ScrollingFrame3 = Instance.new("ScrollingFrame")
	local Frame = Instance.new("Frame")
	local Frame2, UIListLayout
	if inRange == false then
		ScrollingFrame3:Destroy()
		Frame:Destroy()
		Frame2 = Instance.new("Frame")
		Frame2.BackgroundTransparency = 1
		Frame2.BorderSizePixel = 0
		Frame2.Size = UDim2.new(1, -5, 1, 0)
		Frame2.Parent = ScrollingFrame2
		UIListLayout = Instance.new("UIListLayout")
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 5)
		UIListLayout.Parent = Frame2
		module2:Add(text4 .. "start", TextButton.MouseEnter:Connect(function()
			if TextButton5 ~= TextButton then
				TweenService:Create(TextButton, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.93 }):Play()
			end
		end))
		module2:Add(text4 .. "exit", TextButton.MouseLeave:Connect(function()
			if TextButton5 ~= TextButton then
				TweenService:Create(TextButton, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.96 }):Play()
			end
		end))
		module2:Add(text4 .. "click", TextButton.MouseButton1Click:Connect(function()
			if TextButton5 ~= TextButton then
				ScrollingFrame5.Parent = nil
				if ScrollingFrame6 ~= nil then
					ScrollingFrame6.Parent = nil
				end
				TweenService:Create(TextButton5, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.96 }):Play()
				TweenService:Create(TextButton, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.85 }):Play()
				ScrollingFrame2.Parent = ImageLabel
				TextButton5 = TextButton
				ScrollingFrame5 = ScrollingFrame2
				if inRange == true and value3 == true then
					ScrollingFrame6 = ScrollingFrame3
					ScrollingFrame3.Parent = ImageLabel
				end
			end
		end))
		local key = "show"
		object2[key] = function()
			TweenService:Create(TextButton, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.85 }):Play()
			ScrollingFrame2.Parent = ImageLabel
			TextButton5 = TextButton
			ScrollingFrame5 = ScrollingFrame2
		end
		local key2 = "AddFolder"
		object2[key2] = function(text5, value4)
			local object3 = {}
			local visible3 = false
			local moduleSet = {}
			local ScrollingFrameSet = {}
			local amount3 = nil
			local Frame3 = Instance.new("Frame")
			Frame3.Name = "Folder"
			Frame3.BackgroundTransparency = 1
			Frame3.BorderSizePixel = 0
			Frame3.Size = UDim2.new(1, 0, 0, 23)
			Frame3.Parent = inRange == true and value4 == true and Frame or Frame2
			local TextButton2 = Instance.new("TextButton")
			TextButton2.AutoButtonColor = false
			TextButton2.BackgroundColor3 = backgroundColor32
			TextButton2.BorderSizePixel = 0
			TextButton2.Font = Enum.Font.GothamBold
			TextButton2.Text = "   " .. text5
			TextButton2.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
			TextButton2.TextSize = 13
			TextButton2.TextXAlignment = Enum.TextXAlignment.Left
			TextButton2.Size = UDim2.new(1, 0, 0, 23)
			TextButton2.Parent = Frame3
			local UICorner3 = Instance.new("UICorner")
			UICorner3.Name = "UICorner"
			UICorner3.CornerRadius = UDim.new(0, 4)
			UICorner3.Parent = TextButton2
			local ImageLabel3 = Instance.new("ImageLabel")
			ImageLabel3.Name = "Indicator"
			ImageLabel3.BackgroundTransparency = 1
			ImageLabel3.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"
			ImageLabel3.Position = UDim2.new(1, -25, 0, 1)
			ImageLabel3.Rotation = 180
			ImageLabel3.Size = UDim2.new(0, 20, 0, 20)
			ImageLabel3.Parent = TextButton2
			local Frame4 = Instance.new("Frame")
			Frame4.Name = "Box"
			Frame4.BackgroundTransparency = 1
			Frame4.BorderSizePixel = 0
			Frame4.ClipsDescendants = true
			Frame4.Position = UDim2.new(0, 0, 0, 21)
			Frame4.Size = UDim2.new(1, 0, 1, -21)
			Frame4.Parent = Frame3
			local UICorner4 = Instance.new("UICorner")
			UICorner4.Name = "UICorner"
			UICorner4.CornerRadius = UDim.new(0, 4)
			UICorner4.Parent = Frame4
			local UIListLayout2 = Instance.new("UIListLayout")
			UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout2.Padding = UDim.new(0, 4)
			UIListLayout2.Parent = Frame4
			local UIPadding2 = Instance.new("UIPadding")
			UIPadding2.Name = "UIPadding"
			UIPadding2.PaddingTop = UDim.new(0, 12)
			UIPadding2.PaddingLeft = UDim.new(0, 10)
			UIPadding2.Parent = Frame4
			local Frame5 = Instance.new("Frame")
			Frame5.Name = "Frame"
			Frame5.BackgroundColor3 = backgroundColor32
			Frame5.BorderSizePixel = 0
			Frame5.Position = UDim2.new(0, 0, 0, 18)
			Frame5.Size = UDim2.new(1, 0, 0, 5)
			Frame5.Parent = Frame3
			Frame5.Visible = false
			object3.AddHorizontalAlignment = function(value)
				local Frame6 = Instance.new("Frame")
				Frame6.Name = "HorizontalAlignment"
				Frame6.BackgroundTransparency = 1
				Frame6.BorderSizePixel = 0
				Frame6.Size = UDim2.new(1, 0, 0, value or 20)
				Frame6.Parent = Frame4
			end
			object3.AddButton = function(text2, callback, value)
				local TextButton3 = Instance.new("TextButton")
				TextButton3.Name = "Button"
				TextButton3.AutoButtonColor = false
				TextButton3.BackgroundColor3 = uicolor
				TextButton3.BorderSizePixel = 0
				TextButton3.ClipsDescendants = true
				TextButton3.Font = Enum.Font.GothamBold
				TextButton3.Text = text2
				TextButton3.TextColor3 = Color3.new(1, 1, 1)
				TextButton3.TextSize = 13
				TextButton3.Size = UDim2.new(0, value or 91, 0, 20)
				TextButton3.Parent = Frame4
				local UICorner5 = Instance.new("UICorner")
				UICorner5.Name = "UICorner"
				UICorner5.CornerRadius = UDim.new(0, 4)
				UICorner5.Parent = TextButton3
				module2:Add(text2 .. "click", TextButton3.MouseButton1Click:Connect(function()
					module:Add(text2 .. "effect", function()
						local ImageLabel4 = Instance.new("ImageLabel")
						ImageLabel4.Name = "Circle"
						ImageLabel4.BackgroundTransparency = 1
						ImageLabel4.Image = "rbxassetid://266543268"
						ImageLabel4.ImageTransparency = 0.5
						ImageLabel4.Parent = TextButton3
						local mouse = localPlayer:GetMouse()
						ImageLabel4.Position = UDim2.new(0, mouse.X - ImageLabel4.AbsolutePosition.X, 0, mouse.Y - ImageLabel4.AbsolutePosition.Y)
						local amount = 0
						if TextButton3.AbsoluteSize.Y < TextButton3.AbsoluteSize.X then
							amount = TextButton3.AbsoluteSize.X * 1.5
						elseif TextButton3.AbsoluteSize.X < TextButton3.AbsoluteSize.Y then
							amount = TextButton3.AbsoluteSize.Y * 1.5
						elseif TextButton3.AbsoluteSize.X == TextButton3.AbsoluteSize.Y then
							amount = TextButton3.AbsoluteSize.X * 1.5
						end
						ImageLabel4:TweenSizeAndPosition(UDim2.new(0, amount, 0, amount), UDim2.new(0.5, -amount / 2, 0.5, -amount / 2), "Out", "Quad", 0.5, false, nil)
						TweenService:Create(ImageLabel4, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { ImageTransparency = 1 }):Play()
						wait(0.5)
						ImageLabel4:Destroy()
					end)
					local ok, result = pcall(callback)
					if ok == false then
						warn(result)
					end
				end))
				table.insert(list, { text2, TextButton })
			end
			object3.AddLabel = function(text2)
				local TextLabel = Instance.new("TextLabel")
				TextLabel.Name = "Label"
				TextLabel.BackgroundTransparency = 1
				TextLabel.Font = Enum.Font.GothamSemibold
				TextLabel.Text = text2
				TextLabel.TextColor3 = Color3.new(1, 1, 1)
				TextLabel.TextSize = 13
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel.Size = UDim2.new(0, TextLabel.TextBounds.X + 15, 0, 17)
				TextLabel.Parent = Frame4
				table.insert(list, { text2, TextButton })
				return { Set = function(text3)
					TextLabel.Text = text3
					TextLabel.Size = UDim2.new(0, TextLabel.TextBounds.X + 15, 0, 17)
				end }
			end
			object3.AddSwitch = function(text2, callback, value, value5, arg8)
				local tbl9 = arg8 or {}
				local Frame6 = Instance.new("Frame")
				Frame6.Name = "Switch"
				Frame6.BackgroundTransparency = 1
				Frame6.BorderSizePixel = 0
				Frame6.Size = UDim2.new(1, -20, 0, 20)
				Frame6.Parent = Frame4
				local TextButton3 = Instance.new("TextButton")
				TextButton3.Name = "Switch"
				TextButton3.AutoButtonColor = false
				TextButton3.BackgroundColor3 = uicolor
				TextButton3.BackgroundTransparency = 0.4
				TextButton3.BorderSizePixel = 0
				TextButton3.Font = Enum.Font.SourceSans
				TextButton3.Text = ""
				TextButton3.TextColor3 = Color3.new(1, 1, 1)
				TextButton3.TextSize = 18
				TextButton3.Size = UDim2.new(0, 20, 0, 20)
				TextButton3.Parent = Frame6
				local UICorner5 = Instance.new("UICorner")
				UICorner5.Name = "UICorner"
				UICorner5.CornerRadius = UDim.new(0, 4)
				UICorner5.Parent = TextButton3
				local TextLabel = Instance.new("TextLabel")
				TextLabel.Name = "Title"
				TextLabel.BackgroundTransparency = 1
				TextLabel.Position = UDim2.new(1.2, 0, 0, 0)
				TextLabel.Size = UDim2.new(0, 20, 0, 20)
				TextLabel.Font = Enum.Font.GothamSemibold
				TextLabel.Text = text2
				TextLabel.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
				TextLabel.TextSize = 13
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel.Parent = TextButton3
				if tbl9.Tooltip ~= nil then
					local ImageButton = Instance.new("ImageButton")
					ImageButton.Name = "Indicator"
					ImageButton.AutoButtonColor = false
					ImageButton.BackgroundTransparency = 1
					ImageButton.Image = "rbxassetid://10723415903"
					ImageButton.ImageTransparency = 0.5
					ImageButton.Position = UDim2.new(1, -15, 0, 2.5)
					ImageButton.Size = UDim2.new(0, 15, 0, 15)
					ImageButton.Parent = Frame6
					module2:Add(text2 .. "hover", ImageButton.MouseButton1Click:Connect(function()
						object.Notify(text2, tbl9.Tooltip)
					end))
				end
				local value6 = false
				local object4 = {}
				if value then
					value6 = type(value) == "boolean" and value or false
					TextButton3.Text = value6 and utf8.char(10003) or ""
					if value5 == nil then
						local ok, result = pcall(callback, value6)
						if ok == false then
							warn(result)
						end
					end
				end
				module2:Add(text2 .. "click", TextButton3.MouseButton1Click:Connect(function()
					value6 = not value6
					TextButton3.Text = value6 and utf8.char(10003) or ""
					local ok, result = pcall(callback, value6)
					if ok == false then
						warn(result)
					end
				end))
				object4.Set = function(value2)
					value6 = type(value2) == "boolean" and value2 or false
					TextButton3.Text = value6 and utf8.char(10003) or ""
					local ok, result = pcall(callback, value6)
					if ok == false then
						warn(result)
					end
				end
				object4.SetTitle = function(text3)
					TextLabel.Text = text3
				end
				object4.IsVisible = function()
					return Frame6.Visible
				end
				object4.Visible = function(visible2)
					Frame6.Visible = visible2
				end
				table.insert(list, { text2, TextButton })
				return object4
			end
			object3.AddTextbox = function(placeholderText, callback, text2, value, arg7)
				local tbl9 = arg7 or {}
				local Frame6 = Instance.new("Frame")
				Frame6.Name = "Textbox"
				Frame6.BackgroundColor3 = backgroundColor33
				Frame6.BorderSizePixel = 0
				Frame6.Size = UDim2.new(1, -15, 0, 20)
				Frame6.Parent = Frame4
				if tbl9.Size ~= nil then
					Frame6.Size = UDim2.new(0, tbl9.Size, 0, 20)
				end
				local UICorner5 = Instance.new("UICorner")
				UICorner5.Name = "UICorner"
				UICorner5.CornerRadius = UDim.new(0, 4)
				UICorner5.Parent = Frame6
				local TextBox = Instance.new("TextBox")
				TextBox.Name = "Textbox"
				TextBox.BackgroundTransparency = 1
				TextBox.BorderSizePixel = 0
				TextBox.Font = Enum.Font.GothamBold
				TextBox.MultiLine = true
				TextBox.PlaceholderText = placeholderText
				TextBox.PlaceholderColor3 = Color3.new(0.784314, 0.784314, 0.784314)
				TextBox.Text = ""
				TextBox.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
				TextBox.TextSize = 13
				TextBox.TextXAlignment = Enum.TextXAlignment.Left
				TextBox.Position = UDim2.new(0, 10, 0, 0)
				TextBox.Size = UDim2.new(1, -10, 1, 0)
				TextBox.Parent = Frame6
				module2:Add(placeholderText .. "change", TextBox.FocusLost:Connect(function()
					if tbl9.Number == true then
						local text3 = tonumber(TextBox.Text)
						if text3 == nil then
							TextBox.Text = ""
							return
						end
						local ok, result = pcall(callback, text3)
						if ok == false then
							warn(result)
						end
					else
						local ok, result = pcall(callback, TextBox.Text)
						if ok == false then
							warn(result)
						end
					end
					if tbl9.Clear == true then
						TextBox.Text = ""
					end
				end))
				if text2 then
					TextBox.Text = text2
					if value == nil then
						local ok, result = pcall(callback, text2)
						if ok == false then
							warn(result)
						end
					end
				end
				table.insert(list, { placeholderText, TextButton })
				return { Set = function(text3)
					if not text3 then
						return
					end
					TextBox.Text = text3
					local ok, result = pcall(callback, text3)
					if ok == false then
						warn(result)
					end
				end }
			end
			object3.AddDropdown = function(text2, properties, value2, callback, handler, value5, arg11)
				local tbl9 = arg11 or {}
				local Frame6 = Instance.new("Frame")
				Frame6.Name = "Dropdown"
				Frame6.BackgroundTransparency = 1
				Frame6.BorderSizePixel = 0
				Frame6.Size = UDim2.new(0, tbl9.Width or 200, 0, 20)
				Frame6.Parent = Frame4
				local TextButton3 = Instance.new("TextButton")
				TextButton3.Name = "Button"
				TextButton3.AutoButtonColor = false
				TextButton3.BackgroundColor3 = backgroundColor33
				TextButton3.BorderSizePixel = 0
				TextButton3.Font = Enum.Font.GothamBold
				TextButton3.Text = "   " .. text2
				TextButton3.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
				TextButton3.TextSize = 13
				TextButton3.TextXAlignment = Enum.TextXAlignment.Left
				TextButton3.Size = UDim2.new(1, 0, 0, 20)
				TextButton3.Parent = Frame6
				local UICorner5 = Instance.new("UICorner")
				UICorner5.Name = "UICorner"
				UICorner5.CornerRadius = UDim.new(0, 4)
				UICorner5.Parent = TextButton3
				local ImageLabel4 = Instance.new("ImageLabel")
				ImageLabel4.Name = "Indicator"
				ImageLabel4.BackgroundTransparency = 1
				ImageLabel4.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4744658743"
				ImageLabel4.Rotation = -90
				ImageLabel4.Position = UDim2.new(1, -20, 0, 3)
				ImageLabel4.Size = UDim2.new(0, 15, 0, 15)
				ImageLabel4.Parent = TextButton3
				local Frame7 = Instance.new("Frame")
				Frame7.Name = "Box"
				Frame7.BackgroundColor3 = backgroundColor33
				Frame7.BorderSizePixel = 0
				Frame7.Position = UDim2.new(0, 0, 0, 24)
				Frame7.Size = UDim2.new(1, 0, 1, -20)
				Frame7.Parent = Frame6
				local UICorner6 = Instance.new("UICorner")
				UICorner6.Name = "UICorner"
				UICorner6.CornerRadius = UDim.new(0, 4)
				UICorner6.Parent = Frame7
				local ScrollingFrame4 = Instance.new("ScrollingFrame")
				ScrollingFrame4.Name = "Objects"
				ScrollingFrame4.BackgroundTransparency = 1
				ScrollingFrame4.BorderSizePixel = 0
				ScrollingFrame4.CanvasSize = UDim2.new()
				ScrollingFrame4.ScrollBarThickness = 6
				ScrollingFrame4.ScrollingDirection = Enum.ScrollingDirection.Y
				ScrollingFrame4.Size = UDim2.new(1, 0, 1, 0)
				ScrollingFrame4.Parent = Frame7
				ScrollingFrame4.ZIndex = 2
				local UIListLayout3 = Instance.new("UIListLayout")
				UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
				UIListLayout3.Parent = ScrollingFrame4
				local UICorner7 = Instance.new("UICorner")
				UICorner7.Name = "UICorner"
				UICorner7.CornerRadius = UDim.new(0, 4)
				UICorner7.Parent = ScrollingFrame4
				if handler then
					TextButton3.Text = "   " .. text2 .. ": " .. handler
					if value5 == nil then
						local ok, result = pcall(callback, handler)
						if ok == false then
							warn(result)
						end
					end
				end
				local active = false
				local module3 = {
					Set = function(handler2, value)
						if not handler2 then
							return
						end
						TextButton3.Text = "   " .. text2 .. ": " .. handler2
						if value == nil then
							local ok, result = pcall(callback, handler2)
							if ok == false then
								warn(result)
							end
						end
					end,
					Add = function(self2, handler2)
						local TextButton4 = Instance.new("TextButton")
						TextButton4.Name = "DropdownButton"
						TextButton4.AutoButtonColor = false
						TextButton4.BackgroundTransparency = 1
						TextButton4.BackgroundColor3 = uicolor
						TextButton4.BorderSizePixel = 0
						TextButton4.Font = Enum.Font.GothamBold
						TextButton4.Text = "   " .. handler2
						TextButton4.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
						TextButton4.TextSize = 14
						TextButton4.TextXAlignment = Enum.TextXAlignment.Left
						TextButton4.Size = UDim2.new(1, 0, 0, 20)
						TextButton4.Parent = ScrollingFrame4
						TextButton4.ZIndex = 2
						local UICorner8 = Instance.new("UICorner")
						UICorner8.Name = "UICorner"
						UICorner8.CornerRadius = UDim.new(0, 4)
						UICorner8.Parent = TextButton4
						module2:Add(handler2 .. "start", TextButton4.MouseEnter:Connect(function()
							TextButton4.BackgroundTransparency = 0
						end))
						module2:Add(handler2 .. "exit", TextButton4.MouseLeave:Connect(function()
							TextButton4.BackgroundTransparency = 1
						end))
						module2:Add(handler2 .. "click", TextButton4.MouseButton1Click:Connect(function()
							if active == true then
								if not tbl9.Noupdate then
									TextButton3.Text = "   " .. text2 .. ": " .. handler2
								end
								active = false
								ScrollingFrame4.CanvasSize = UDim2.new()
								TweenService:Create(Frame6, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = UDim2.new(0, tbl9.Width or 200, 0, 20) }):Play()
								TweenService:Create(ImageLabel4, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Rotation = active == true and 90 or -90 }):Play()
								if active == true then
									ScrollingFrameSet[ScrollingFrame4] = true
								elseif active == false then
									ScrollingFrameSet[ScrollingFrame4] = nil
								end
								local count = 0
								for k in pairs(ScrollingFrameSet) do
									local amount = (#k:GetChildren() - 2) * 20 + 5
									if amount > 160 then
										amount = 160
									end
									count += amount
								end
								Frame7.Size = UDim2.new(1, 0, 1, active == true and -25 or -20)
								TweenService:Create(Frame3, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = UDim2.new(1, 0, 0, amount3 + count) }):Play()
								local ok, result = pcall(callback, handler2)
								if ok == false then
									warn(result)
								end
							end
						end))
					end,
					Remove = function(text3)
						for _, child in ipairs(ScrollingFrame4:GetChildren()) do
							if child.ClassName == "TextButton" and child.Text == "   " .. text3 then
								child:Destroy()
								break
							end
						end
					end,
					SetTitle = function(text3)
						TextButton3.Text = "   " .. text3
						text2 = text3
					end,
					IsVisible = function()
						return Frame6.Visible
					end,
					Visible = function(visible2)
						Frame6.Visible = visible2
					end,
					Toggle = function(arg12)
						if #ScrollingFrame4:GetChildren() - 2 > 0 then
							active = arg12
							local amount = 0
							if active == true then
								amount = (#ScrollingFrame4:GetChildren() - 2) * 20 + 5
								if amount > 160 then
									ScrollingFrame4.CanvasSize = UDim2.new(1, 0, 1, amount - 160)
									amount = 160
								end
							else
								ScrollingFrame4.CanvasSize = UDim2.new()
							end
							TweenService:Create(Frame6, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = UDim2.new(0, tbl9.Width or 200, 0, amount + 20) }):Play()
							TweenService:Create(ImageLabel4, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Rotation = active == true and 90 or -90 }):Play()
							if active == true then
								ScrollingFrameSet[ScrollingFrame4] = true
							elseif active == false then
								ScrollingFrameSet[ScrollingFrame4] = nil
							end
							local count = 0
							for k in pairs(ScrollingFrameSet) do
								local amount2 = (#k:GetChildren() - 2) * 20 + 5
								if amount2 > 160 then
									amount2 = 160
								end
								count += amount2
							end
							Frame7.Size = UDim2.new(1, 0, 1, active == true and -25 or -20)
							TweenService:Create(Frame3, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = UDim2.new(1, 0, 0, amount3 + count) }):Play()
						end
					end,
				}
				module2:Add(text2 .. "click", TextButton3.MouseButton1Click:Connect(function()
					active = not active
					module3.Toggle(active)
				end))
				module:Add(text2 .. "values", function()
					if tbl9.Start ~= nil then
						module3:Add(tbl9.Start)
					end
					if properties ~= nil and value2 == true then
						local list2 = {}
						for k in pairs(properties) do
							table.insert(list2, k)
						end
						table.sort(list2)
						for _, value in ipairs(list2) do
							module3:Add(value)
							task.wait(0.01)
						end
					elseif properties ~= nil then
						for _, property in ipairs(properties) do
							module3:Add(property)
							task.wait(0.01)
						end
					end
				end)
				moduleSet[module3] = true
				table.insert(list, { text2, TextButton })
				return module3
			end
			object3.AddSlider = function(text2, callback, arg7, arg8, value, arg10)
				local minimum = arg7 or 0
				local maximum = arg8 or 100
				local tbl9 = arg10 or {}
				local Frame6 = Instance.new("Frame")
				Frame6.Name = "Slider"
				Frame6.BackgroundColor3 = backgroundColor33
				Frame6.BorderSizePixel = 0
				Frame6.Size = UDim2.new(1, -15, 0, 20)
				Frame6.Parent = Frame4
				local UICorner5 = Instance.new("UICorner")
				UICorner5.Name = "UICorner"
				UICorner5.CornerRadius = UDim.new(0, 4)
				UICorner5.Parent = Frame6
				local TextButton3 = Instance.new("TextButton")
				TextButton3.Name = "Button"
				TextButton3.Transparency = 1
				TextButton3.Size = UDim2.new(1, 0, 1, 0)
				TextButton3.Parent = Frame6
				local Frame7 = Instance.new("Frame")
				Frame7.Name = "Indicator"
				Frame7.BackgroundColor3 = backgroundColor34
				Frame7.BorderSizePixel = 0
				Frame7.Size = UDim2.new(0, 0, 0, 20)
				Frame7.Parent = Frame6
				local UICorner6 = Instance.new("UICorner")
				UICorner6.Name = "UICorner"
				UICorner6.CornerRadius = UDim.new(0, 4)
				UICorner6.Parent = Frame7
				local TextLabel = Instance.new("TextLabel")
				TextLabel.Name = "Title"
				TextLabel.BackgroundTransparency = 1
				TextLabel.Font = Enum.Font.GothamBold
				TextLabel.Text = tbl9.Left and "   " .. text2 or text2
				TextLabel.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
				TextLabel.TextSize = 13
				TextLabel.TextXAlignment = tbl9.Left and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
				TextLabel.Position = UDim2.new(tbl9.Left and 0 or 0.5, 0, 0.5, -10)
				TextLabel.Size = UDim2.new(0, 0, 0, 20)
				TextLabel.Parent = Frame6
				local TextLabel2 = Instance.new("TextLabel")
				TextLabel2.Name = "Value"
				TextLabel2.BackgroundTransparency = 1
				TextLabel2.Font = Enum.Font.GothamBold
				TextLabel2.Text = "0"
				TextLabel2.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
				TextLabel2.TextSize = 13
				TextLabel2.Position = UDim2.new(1, -45, 0.5, -10)
				TextLabel2.Size = UDim2.new(0, 45, 0, 20)
				TextLabel2.Parent = Frame6
				module2:Add(text2 .. "enter", TextButton3.MouseButton1Down:Connect(function()
					module2:Add(text2 .. "slider", UserInputService.InputChanged:Connect(function(input)
						if not (input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch) then
							local x = math.clamp(input.Position.X - Frame6.AbsolutePosition.X, 0, Frame6.AbsoluteSize.X)
							TweenService:Create(Frame7, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = UDim2.new(0, x, 0, 20) }):Play()
							local amount = minimum + x / Frame6.AbsoluteSize.X * (maximum - minimum)
							local amount2
							if tbl9.Decimal == nil then
								amount2 = math.floor(amount)
							else
								amount2 = math.round(amount * 10) / 10
							end
							TextLabel2.Text = tostring(amount2)
							local ok, result = pcall(callback, amount2)
							if ok == false then
								warn(result)
							end
							RunService.Heartbeat:Wait()
						end
					end))
				end))
				module2:Add(text2 .. "exit", UserInputService.InputEnded:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 then
						module2:Cancel(text2 .. "slider")
						return
					end
					if input.UserInputType == Enum.UserInputType.Touch then
						module2:Cancel(text2 .. "slider")
					end
				end))
				local module3 = {
					Set = function(text3)
						local amount = inRange == true and value3 == true and ImageLabel.AbsoluteSize.X * 0.5 - 47 - 5 - 10 - 15 or ImageLabel.AbsoluteSize.X - 47 - 10 - 15
						local minimum2 = math.clamp(tonumber(text3) or 0, minimum, maximum)
						local product = (minimum2 - minimum) / (maximum - minimum) * amount
						TweenService:Create(Frame7, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = UDim2.new(0, product, 0, 20) }):Play()
						local minimum3
						if tbl9.Decimal == nil then
							minimum3 = math.floor(minimum2)
						else
							minimum3 = math.round(minimum2 * 10) / 10
						end
						TextLabel2.Text = tostring(minimum3)
						local ok, result = pcall(callback, minimum3)
						if ok == false then
							warn(result)
						end
					end,
					Visible = function(visible2)
						Frame6.Visible = visible2
					end,
					SetTitle = function(text3)
						TextLabel.Text = "   " .. text3
					end,
				}
				if value then
					module3.Set(value)
				end
				table.insert(list, { text2, TextButton })
				return module3
			end
			object3.Toggle = function(visible2, value)
				if value == true and inRange == false then
					return
				end
				local index = 37
				for _, child in ipairs(Frame4:GetChildren()) do
					if child.ClassName ~= "UIPadding" and child.ClassName ~= "UIListLayout" and child.ClassName ~= "UICorner" and child.Visible == true then
						index += child.Size.Y.Offset + 4
					end
				end
				if not amount3 then
					amount3 = index
				end
				Frame5.Visible = visible2
				Frame4.BackgroundTransparency = visible2 and 0.96 or 1
				Frame4.ClipsDescendants = not visible2
				visible3 = visible2
				TweenService:Create(Frame3, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = visible2 and UDim2.new(1, 0, 0, index) or UDim2.new(1, 0, 0, 23) }):Play()
				TweenService:Create(ImageLabel3, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Rotation = visible2 and 90 or 180 }):Play()
			end
			object3.Refresh = function()
				if amount3 ~= nil then
					for k in pairs(moduleSet) do
						k.Toggle(false)
					end
					local index = 37
					for _, child in ipairs(Frame4:GetChildren()) do
						if child.ClassName ~= "UIPadding" and child.ClassName ~= "UIListLayout" and child.ClassName ~= "UICorner" and child.Visible == true then
							if child.Name == "Dropdown" then
								index += 24
							else
								index += child.Size.Y.Offset + 4
							end
						end
					end
					amount3 = index
					TweenService:Create(Frame3, TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = visible3 and UDim2.new(1, 0, 0, index) or v }):Play()
				end
			end
			object3.Visible = function(visible2)
				Frame3.Visible = visible2
			end
			module2:Add(text5 .. "toggle", TextButton2.MouseButton1Click:Connect(function()
				visible3 = not visible3
				object3.Toggle(visible3)
			end))
			table.insert(list, { text5, TextButton })
			return object3
		end
	else
		if value3 == nil then
			ScrollingFrame3:Destroy()
			Frame:Destroy()
		else
			ScrollingFrame2.Size = UDim2.new(0.5, -47.5, 1, -30)
			ScrollingFrame3.Size = ScrollingFrame2.Size
			ScrollingFrame3.Name = "Tab"
			ScrollingFrame3.AutomaticCanvasSize = Enum.AutomaticSize.Y
			ScrollingFrame3.BackgroundTransparency = 1
			ScrollingFrame3.BorderSizePixel = 0
			ScrollingFrame3.CanvasSize = UDim2.new()
			ScrollingFrame3.ScrollBarThickness = 5
			ScrollingFrame3.ScrollBarImageTransparency = 1
			ScrollingFrame3.ScrollingDirection = Enum.ScrollingDirection.Y
			ScrollingFrame3.VerticalScrollBarInset = Enum.ScrollBarInset.None
			ScrollingFrame3.Position = UDim2.new(0.5, 47.5, 0, 30)
			local UIPadding2 = Instance.new("UIPadding")
			UIPadding2.PaddingBottom = UDim.new(0, 5)
			UIPadding2.Parent = ScrollingFrame3
			Frame.BackgroundTransparency = 1
			Frame.BorderSizePixel = 0
			Frame.Size = UDim2.new(1, -5, 1, 0)
			Frame.Parent = ScrollingFrame3
			local UIListLayout2 = Instance.new("UIListLayout")
			UIListLayout2.Name = "UIListLayout"
			UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout2.Padding = UDim.new(0, 5)
			UIListLayout2.Parent = Frame
		end
		Frame2 = Instance.new("Frame")
		Frame2.BackgroundTransparency = 1
		Frame2.BorderSizePixel = 0
		Frame2.Size = UDim2.new(1, -5, 1, 0)
		Frame2.Parent = ScrollingFrame2
		UIListLayout = Instance.new("UIListLayout")
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 5)
		UIListLayout.Parent = Frame2
		module2:Add(text4 .. "start", TextButton.MouseEnter:Connect(function()
			if TextButton5 ~= TextButton then
				TweenService:Create(TextButton, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.93 }):Play()
			end
		end))
		module2:Add(text4 .. "exit", TextButton.MouseLeave:Connect(function()
			if TextButton5 ~= TextButton then
				TweenService:Create(TextButton, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.96 }):Play()
			end
		end))
		module2:Add(text4 .. "click", TextButton.MouseButton1Click:Connect(function()
			if TextButton5 ~= TextButton then
				ScrollingFrame5.Parent = nil
				if ScrollingFrame6 ~= nil then
					ScrollingFrame6.Parent = nil
				end
				TweenService:Create(TextButton5, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.96 }):Play()
				TweenService:Create(TextButton, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.85 }):Play()
				ScrollingFrame2.Parent = ImageLabel
				TextButton5 = TextButton
				ScrollingFrame5 = ScrollingFrame2
				if inRange == true and value3 == true then
					ScrollingFrame6 = ScrollingFrame3
					ScrollingFrame3.Parent = ImageLabel
				end
			end
		end))
		object2.show = function()
			TweenService:Create(TextButton, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.85 }):Play()
			ScrollingFrame2.Parent = ImageLabel
			TextButton5 = TextButton
			ScrollingFrame5 = ScrollingFrame2
		end
		object2.AddFolder = function(text5, value4)
			local object3 = {}
			local visible3 = false
			local moduleSet = {}
			local ScrollingFrameSet = {}
			local amount3 = nil
			local Frame3 = Instance.new("Frame")
			Frame3.Name = "Folder"
			Frame3.BackgroundTransparency = 1
			Frame3.BorderSizePixel = 0
			Frame3.Size = UDim2.new(1, 0, 0, 23)
			Frame3.Parent = inRange == true and value4 == true and Frame or Frame2
			local TextButton2 = Instance.new("TextButton")
			TextButton2.AutoButtonColor = false
			TextButton2.BackgroundColor3 = backgroundColor32
			TextButton2.BorderSizePixel = 0
			TextButton2.Font = Enum.Font.GothamBold
			TextButton2.Text = "   " .. text5
			TextButton2.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
			TextButton2.TextSize = 13
			TextButton2.TextXAlignment = Enum.TextXAlignment.Left
			TextButton2.Size = UDim2.new(1, 0, 0, 23)
			TextButton2.Parent = Frame3
			local UICorner3 = Instance.new("UICorner")
			UICorner3.Name = "UICorner"
			UICorner3.CornerRadius = UDim.new(0, 4)
			UICorner3.Parent = TextButton2
			local ImageLabel3 = Instance.new("ImageLabel")
			ImageLabel3.Name = "Indicator"
			ImageLabel3.BackgroundTransparency = 1
			ImageLabel3.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"
			ImageLabel3.Position = UDim2.new(1, -25, 0, 1)
			ImageLabel3.Rotation = 180
			ImageLabel3.Size = UDim2.new(0, 20, 0, 20)
			ImageLabel3.Parent = TextButton2
			local Frame4 = Instance.new("Frame")
			Frame4.Name = "Box"
			Frame4.BackgroundTransparency = 1
			Frame4.BorderSizePixel = 0
			Frame4.ClipsDescendants = true
			Frame4.Position = UDim2.new(0, 0, 0, 21)
			Frame4.Size = UDim2.new(1, 0, 1, -21)
			Frame4.Parent = Frame3
			local UICorner4 = Instance.new("UICorner")
			UICorner4.Name = "UICorner"
			UICorner4.CornerRadius = UDim.new(0, 4)
			UICorner4.Parent = Frame4
			local UIListLayout2 = Instance.new("UIListLayout")
			UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout2.Padding = UDim.new(0, 4)
			UIListLayout2.Parent = Frame4
			local UIPadding2 = Instance.new("UIPadding")
			UIPadding2.Name = "UIPadding"
			UIPadding2.PaddingTop = UDim.new(0, 12)
			UIPadding2.PaddingLeft = UDim.new(0, 10)
			UIPadding2.Parent = Frame4
			local Frame5 = Instance.new("Frame")
			Frame5.Name = "Frame"
			Frame5.BackgroundColor3 = backgroundColor32
			Frame5.BorderSizePixel = 0
			Frame5.Position = UDim2.new(0, 0, 0, 18)
			Frame5.Size = UDim2.new(1, 0, 0, 5)
			Frame5.Parent = Frame3
			Frame5.Visible = false
			object3.AddHorizontalAlignment = function(value)
				local Frame6 = Instance.new("Frame")
				Frame6.Name = "HorizontalAlignment"
				Frame6.BackgroundTransparency = 1
				Frame6.BorderSizePixel = 0
				Frame6.Size = UDim2.new(1, 0, 0, value or 20)
				Frame6.Parent = Frame4
			end
			object3.AddButton = function(text2, callback, value)
				local TextButton3 = Instance.new("TextButton")
				TextButton3.Name = "Button"
				TextButton3.AutoButtonColor = false
				TextButton3.BackgroundColor3 = uicolor
				TextButton3.BorderSizePixel = 0
				TextButton3.ClipsDescendants = true
				TextButton3.Font = Enum.Font.GothamBold
				TextButton3.Text = text2
				TextButton3.TextColor3 = Color3.new(1, 1, 1)
				TextButton3.TextSize = 13
				TextButton3.Size = UDim2.new(0, value or 91, 0, 20)
				TextButton3.Parent = Frame4
				local UICorner5 = Instance.new("UICorner")
				UICorner5.Name = "UICorner"
				UICorner5.CornerRadius = UDim.new(0, 4)
				UICorner5.Parent = TextButton3
				module2:Add(text2 .. "click", TextButton3.MouseButton1Click:Connect(function()
					module:Add(text2 .. "effect", function()
						local ImageLabel4 = Instance.new("ImageLabel")
						ImageLabel4.Name = "Circle"
						ImageLabel4.BackgroundTransparency = 1
						ImageLabel4.Image = "rbxassetid://266543268"
						ImageLabel4.ImageTransparency = 0.5
						ImageLabel4.Parent = TextButton3
						local mouse = localPlayer:GetMouse()
						ImageLabel4.Position = UDim2.new(0, mouse.X - ImageLabel4.AbsolutePosition.X, 0, mouse.Y - ImageLabel4.AbsolutePosition.Y)
						local amount = 0
						if TextButton3.AbsoluteSize.Y < TextButton3.AbsoluteSize.X then
							amount = TextButton3.AbsoluteSize.X * 1.5
						elseif TextButton3.AbsoluteSize.X < TextButton3.AbsoluteSize.Y then
							amount = TextButton3.AbsoluteSize.Y * 1.5
						elseif TextButton3.AbsoluteSize.X == TextButton3.AbsoluteSize.Y then
							amount = TextButton3.AbsoluteSize.X * 1.5
						end
						ImageLabel4:TweenSizeAndPosition(UDim2.new(0, amount, 0, amount), UDim2.new(0.5, -amount / 2, 0.5, -amount / 2), "Out", "Quad", 0.5, false, nil)
						TweenService:Create(ImageLabel4, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { ImageTransparency = 1 }):Play()
						wait(0.5)
						ImageLabel4:Destroy()
					end)
					local ok, result = pcall(callback)
					if ok == false then
						warn(result)
					end
				end))
				table.insert(list, { text2, TextButton })
			end
			object3.AddLabel = function(text2)
				local TextLabel = Instance.new("TextLabel")
				TextLabel.Name = "Label"
				TextLabel.BackgroundTransparency = 1
				TextLabel.Font = Enum.Font.GothamSemibold
				TextLabel.Text = text2
				TextLabel.TextColor3 = Color3.new(1, 1, 1)
				TextLabel.TextSize = 13
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel.Size = UDim2.new(0, TextLabel.TextBounds.X + 15, 0, 17)
				TextLabel.Parent = Frame4
				table.insert(list, { text2, TextButton })
				return { Set = function(text3)
					TextLabel.Text = text3
					TextLabel.Size = UDim2.new(0, TextLabel.TextBounds.X + 15, 0, 17)
				end }
			end
			object3.AddSwitch = function(text2, callback, value, value5, arg8)
				local tbl9 = arg8 or {}
				local Frame6 = Instance.new("Frame")
				Frame6.Name = "Switch"
				Frame6.BackgroundTransparency = 1
				Frame6.BorderSizePixel = 0
				Frame6.Size = UDim2.new(1, -20, 0, 20)
				Frame6.Parent = Frame4
				local TextButton3 = Instance.new("TextButton")
				TextButton3.Name = "Switch"
				TextButton3.AutoButtonColor = false
				TextButton3.BackgroundColor3 = uicolor
				TextButton3.BackgroundTransparency = 0.4
				TextButton3.BorderSizePixel = 0
				TextButton3.Font = Enum.Font.SourceSans
				TextButton3.Text = ""
				TextButton3.TextColor3 = Color3.new(1, 1, 1)
				TextButton3.TextSize = 18
				TextButton3.Size = UDim2.new(0, 20, 0, 20)
				TextButton3.Parent = Frame6
				local UICorner5 = Instance.new("UICorner")
				UICorner5.Name = "UICorner"
				UICorner5.CornerRadius = UDim.new(0, 4)
				UICorner5.Parent = TextButton3
				local TextLabel = Instance.new("TextLabel")
				TextLabel.Name = "Title"
				TextLabel.BackgroundTransparency = 1
				TextLabel.Position = UDim2.new(1.2, 0, 0, 0)
				TextLabel.Size = UDim2.new(0, 20, 0, 20)
				TextLabel.Font = Enum.Font.GothamSemibold
				TextLabel.Text = text2
				TextLabel.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
				TextLabel.TextSize = 13
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel.Parent = TextButton3
				if tbl9.Tooltip ~= nil then
					local ImageButton = Instance.new("ImageButton")
					ImageButton.Name = "Indicator"
					ImageButton.AutoButtonColor = false
					ImageButton.BackgroundTransparency = 1
					ImageButton.Image = "rbxassetid://10723415903"
					ImageButton.ImageTransparency = 0.5
					ImageButton.Position = UDim2.new(1, -15, 0, 2.5)
					ImageButton.Size = UDim2.new(0, 15, 0, 15)
					ImageButton.Parent = Frame6
					module2:Add(text2 .. "hover", ImageButton.MouseButton1Click:Connect(function()
						object.Notify(text2, tbl9.Tooltip)
					end))
				end
				local value6 = false
				local object4 = {}
				if value then
					value6 = type(value) == "boolean" and value or false
					TextButton3.Text = value6 and utf8.char(10003) or ""
					if value5 == nil then
						local ok, result = pcall(callback, value6)
						if ok == false then
							warn(result)
						end
					end
				end
				module2:Add(text2 .. "click", TextButton3.MouseButton1Click:Connect(function()
					value6 = not value6
					TextButton3.Text = value6 and utf8.char(10003) or ""
					local ok, result = pcall(callback, value6)
					if ok == false then
						warn(result)
					end
				end))
				object4.Set = function(value2)
					value6 = type(value2) == "boolean" and value2 or false
					TextButton3.Text = value6 and utf8.char(10003) or ""
					local ok, result = pcall(callback, value6)
					if ok == false then
						warn(result)
					end
				end
				object4.SetTitle = function(text3)
					TextLabel.Text = text3
				end
				object4.IsVisible = function()
					return Frame6.Visible
				end
				object4.Visible = function(visible2)
					Frame6.Visible = visible2
				end
				table.insert(list, { text2, TextButton })
				return object4
			end
			object3.AddTextbox = function(placeholderText, callback, text2, value, arg7)
				local tbl9 = arg7 or {}
				local Frame6 = Instance.new("Frame")
				Frame6.Name = "Textbox"
				Frame6.BackgroundColor3 = backgroundColor33
				Frame6.BorderSizePixel = 0
				Frame6.Size = UDim2.new(1, -15, 0, 20)
				Frame6.Parent = Frame4
				if tbl9.Size ~= nil then
					Frame6.Size = UDim2.new(0, tbl9.Size, 0, 20)
				end
				local UICorner5 = Instance.new("UICorner")
				UICorner5.Name = "UICorner"
				UICorner5.CornerRadius = UDim.new(0, 4)
				UICorner5.Parent = Frame6
				local TextBox = Instance.new("TextBox")
				TextBox.Name = "Textbox"
				TextBox.BackgroundTransparency = 1
				TextBox.BorderSizePixel = 0
				TextBox.Font = Enum.Font.GothamBold
				TextBox.MultiLine = true
				TextBox.PlaceholderText = placeholderText
				TextBox.PlaceholderColor3 = Color3.new(0.784314, 0.784314, 0.784314)
				TextBox.Text = ""
				TextBox.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
				TextBox.TextSize = 13
				TextBox.TextXAlignment = Enum.TextXAlignment.Left
				TextBox.Position = UDim2.new(0, 10, 0, 0)
				TextBox.Size = UDim2.new(1, -10, 1, 0)
				TextBox.Parent = Frame6
				module2:Add(placeholderText .. "change", TextBox.FocusLost:Connect(function()
					if tbl9.Number == true then
						local text3 = tonumber(TextBox.Text)
						if text3 == nil then
							TextBox.Text = ""
							return
						end
						local ok, result = pcall(callback, text3)
						if ok == false then
							warn(result)
						end
					else
						local ok, result = pcall(callback, TextBox.Text)
						if ok == false then
							warn(result)
						end
					end
					if tbl9.Clear == true then
						TextBox.Text = ""
					end
				end))
				if text2 then
					TextBox.Text = text2
					if value == nil then
						local ok, result = pcall(callback, text2)
						if ok == false then
							warn(result)
						end
					end
				end
				table.insert(list, { placeholderText, TextButton })
				return { Set = function(text3)
					if not text3 then
						return
					end
					TextBox.Text = text3
					local ok, result = pcall(callback, text3)
					if ok == false then
						warn(result)
					end
				end }
			end
			object3.AddDropdown = function(text2, properties, value2, callback, handler, value5, arg11)
				local tbl9 = arg11 or {}
				local Frame6 = Instance.new("Frame")
				Frame6.Name = "Dropdown"
				Frame6.BackgroundTransparency = 1
				Frame6.BorderSizePixel = 0
				Frame6.Size = UDim2.new(0, tbl9.Width or 200, 0, 20)
				Frame6.Parent = Frame4
				local TextButton3 = Instance.new("TextButton")
				TextButton3.Name = "Button"
				TextButton3.AutoButtonColor = false
				TextButton3.BackgroundColor3 = backgroundColor33
				TextButton3.BorderSizePixel = 0
				TextButton3.Font = Enum.Font.GothamBold
				TextButton3.Text = "   " .. text2
				TextButton3.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
				TextButton3.TextSize = 13
				TextButton3.TextXAlignment = Enum.TextXAlignment.Left
				TextButton3.Size = UDim2.new(1, 0, 0, 20)
				TextButton3.Parent = Frame6
				local UICorner5 = Instance.new("UICorner")
				UICorner5.Name = "UICorner"
				UICorner5.CornerRadius = UDim.new(0, 4)
				UICorner5.Parent = TextButton3
				local ImageLabel4 = Instance.new("ImageLabel")
				ImageLabel4.Name = "Indicator"
				ImageLabel4.BackgroundTransparency = 1
				ImageLabel4.Image = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4744658743"
				ImageLabel4.Rotation = -90
				ImageLabel4.Position = UDim2.new(1, -20, 0, 3)
				ImageLabel4.Size = UDim2.new(0, 15, 0, 15)
				ImageLabel4.Parent = TextButton3
				local Frame7 = Instance.new("Frame")
				Frame7.Name = "Box"
				Frame7.BackgroundColor3 = backgroundColor33
				Frame7.BorderSizePixel = 0
				Frame7.Position = UDim2.new(0, 0, 0, 24)
				Frame7.Size = UDim2.new(1, 0, 1, -20)
				Frame7.Parent = Frame6
				local UICorner6 = Instance.new("UICorner")
				UICorner6.Name = "UICorner"
				UICorner6.CornerRadius = UDim.new(0, 4)
				UICorner6.Parent = Frame7
				local ScrollingFrame4 = Instance.new("ScrollingFrame")
				ScrollingFrame4.Name = "Objects"
				ScrollingFrame4.BackgroundTransparency = 1
				ScrollingFrame4.BorderSizePixel = 0
				ScrollingFrame4.CanvasSize = UDim2.new()
				ScrollingFrame4.ScrollBarThickness = 6
				ScrollingFrame4.ScrollingDirection = Enum.ScrollingDirection.Y
				ScrollingFrame4.Size = UDim2.new(1, 0, 1, 0)
				ScrollingFrame4.Parent = Frame7
				ScrollingFrame4.ZIndex = 2
				local UIListLayout3 = Instance.new("UIListLayout")
				UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
				UIListLayout3.Parent = ScrollingFrame4
				local UICorner7 = Instance.new("UICorner")
				UICorner7.Name = "UICorner"
				UICorner7.CornerRadius = UDim.new(0, 4)
				UICorner7.Parent = ScrollingFrame4
				if handler then
					TextButton3.Text = "   " .. text2 .. ": " .. handler
					if value5 == nil then
						local ok, result = pcall(callback, handler)
						if ok == false then
							warn(result)
						end
					end
				end
				local active = false
				local module3 = {
					Set = function(handler2, value)
						if not handler2 then
							return
						end
						TextButton3.Text = "   " .. text2 .. ": " .. handler2
						if value == nil then
							local ok, result = pcall(callback, handler2)
							if ok == false then
								warn(result)
							end
						end
					end,
					Add = function(self2, handler2)
						local TextButton4 = Instance.new("TextButton")
						TextButton4.Name = "DropdownButton"
						TextButton4.AutoButtonColor = false
						TextButton4.BackgroundTransparency = 1
						TextButton4.BackgroundColor3 = uicolor
						TextButton4.BorderSizePixel = 0
						TextButton4.Font = Enum.Font.GothamBold
						TextButton4.Text = "   " .. handler2
						TextButton4.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
						TextButton4.TextSize = 14
						TextButton4.TextXAlignment = Enum.TextXAlignment.Left
						TextButton4.Size = UDim2.new(1, 0, 0, 20)
						TextButton4.Parent = ScrollingFrame4
						TextButton4.ZIndex = 2
						local UICorner8 = Instance.new("UICorner")
						UICorner8.Name = "UICorner"
						UICorner8.CornerRadius = UDim.new(0, 4)
						UICorner8.Parent = TextButton4
						module2:Add(handler2 .. "start", TextButton4.MouseEnter:Connect(function()
							TextButton4.BackgroundTransparency = 0
						end))
						module2:Add(handler2 .. "exit", TextButton4.MouseLeave:Connect(function()
							TextButton4.BackgroundTransparency = 1
						end))
						module2:Add(handler2 .. "click", TextButton4.MouseButton1Click:Connect(function()
							if active == true then
								if not tbl9.Noupdate then
									TextButton3.Text = "   " .. text2 .. ": " .. handler2
								end
								active = false
								ScrollingFrame4.CanvasSize = UDim2.new()
								TweenService:Create(Frame6, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = UDim2.new(0, tbl9.Width or 200, 0, 20) }):Play()
								TweenService:Create(ImageLabel4, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Rotation = active == true and 90 or -90 }):Play()
								if active == true then
									ScrollingFrameSet[ScrollingFrame4] = true
								elseif active == false then
									ScrollingFrameSet[ScrollingFrame4] = nil
								end
								local count = 0
								for k in pairs(ScrollingFrameSet) do
									local amount = (#k:GetChildren() - 2) * 20 + 5
									if amount > 160 then
										amount = 160
									end
									count += amount
								end
								Frame7.Size = UDim2.new(1, 0, 1, active == true and -25 or -20)
								TweenService:Create(Frame3, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = UDim2.new(1, 0, 0, amount3 + count) }):Play()
								local ok, result = pcall(callback, handler2)
								if ok == false then
									warn(result)
								end
							end
						end))
					end,
					Remove = function(text3)
						for _, child in ipairs(ScrollingFrame4:GetChildren()) do
							if child.ClassName == "TextButton" and child.Text == "   " .. text3 then
								child:Destroy()
								break
							end
						end
					end,
					SetTitle = function(text3)
						TextButton3.Text = "   " .. text3
						text2 = text3
					end,
					IsVisible = function()
						return Frame6.Visible
					end,
					Visible = function(visible2)
						Frame6.Visible = visible2
					end,
					Toggle = function(arg12)
						if #ScrollingFrame4:GetChildren() - 2 > 0 then
							active = arg12
							local amount = 0
							if active == true then
								amount = (#ScrollingFrame4:GetChildren() - 2) * 20 + 5
								if amount > 160 then
									ScrollingFrame4.CanvasSize = UDim2.new(1, 0, 1, amount - 160)
									amount = 160
								end
							else
								ScrollingFrame4.CanvasSize = UDim2.new()
							end
							TweenService:Create(Frame6, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = UDim2.new(0, tbl9.Width or 200, 0, amount + 20) }):Play()
							TweenService:Create(ImageLabel4, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Rotation = active == true and 90 or -90 }):Play()
							if active == true then
								ScrollingFrameSet[ScrollingFrame4] = true
							elseif active == false then
								ScrollingFrameSet[ScrollingFrame4] = nil
							end
							local count = 0
							for k in pairs(ScrollingFrameSet) do
								local amount2 = (#k:GetChildren() - 2) * 20 + 5
								if amount2 > 160 then
									amount2 = 160
								end
								count += amount2
							end
							Frame7.Size = UDim2.new(1, 0, 1, active == true and -25 or -20)
							TweenService:Create(Frame3, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = UDim2.new(1, 0, 0, amount3 + count) }):Play()
						end
					end,
				}
				module2:Add(text2 .. "click", TextButton3.MouseButton1Click:Connect(function()
					active = not active
					module3.Toggle(active)
				end))
				module:Add(text2 .. "values", function()
					if tbl9.Start ~= nil then
						module3:Add(tbl9.Start)
					end
					if properties ~= nil and value2 == true then
						local list2 = {}
						for k in pairs(properties) do
							table.insert(list2, k)
						end
						table.sort(list2)
						for _, value in ipairs(list2) do
							module3:Add(value)
							task.wait(0.01)
						end
					elseif properties ~= nil then
						for _, property in ipairs(properties) do
							module3:Add(property)
							task.wait(0.01)
						end
					end
				end)
				moduleSet[module3] = true
				table.insert(list, { text2, TextButton })
				return module3
			end
			object3.AddSlider = function(text2, callback, arg7, arg8, value, arg10)
				local minimum = arg7 or 0
				local maximum = arg8 or 100
				local tbl9 = arg10 or {}
				local Frame6 = Instance.new("Frame")
				Frame6.Name = "Slider"
				Frame6.BackgroundColor3 = backgroundColor33
				Frame6.BorderSizePixel = 0
				Frame6.Size = UDim2.new(1, -15, 0, 20)
				Frame6.Parent = Frame4
				local UICorner5 = Instance.new("UICorner")
				UICorner5.Name = "UICorner"
				UICorner5.CornerRadius = UDim.new(0, 4)
				UICorner5.Parent = Frame6
				local TextButton3 = Instance.new("TextButton")
				TextButton3.Name = "Button"
				TextButton3.Transparency = 1
				TextButton3.Size = UDim2.new(1, 0, 1, 0)
				TextButton3.Parent = Frame6
				local Frame7 = Instance.new("Frame")
				Frame7.Name = "Indicator"
				Frame7.BackgroundColor3 = backgroundColor34
				Frame7.BorderSizePixel = 0
				Frame7.Size = UDim2.new(0, 0, 0, 20)
				Frame7.Parent = Frame6
				local UICorner6 = Instance.new("UICorner")
				UICorner6.Name = "UICorner"
				UICorner6.CornerRadius = UDim.new(0, 4)
				UICorner6.Parent = Frame7
				local TextLabel = Instance.new("TextLabel")
				TextLabel.Name = "Title"
				TextLabel.BackgroundTransparency = 1
				TextLabel.Font = Enum.Font.GothamBold
				TextLabel.Text = tbl9.Left and "   " .. text2 or text2
				TextLabel.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
				TextLabel.TextSize = 13
				TextLabel.TextXAlignment = tbl9.Left and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
				TextLabel.Position = UDim2.new(tbl9.Left and 0 or 0.5, 0, 0.5, -10)
				TextLabel.Size = UDim2.new(0, 0, 0, 20)
				TextLabel.Parent = Frame6
				local TextLabel2 = Instance.new("TextLabel")
				TextLabel2.Name = "Value"
				TextLabel2.BackgroundTransparency = 1
				TextLabel2.Font = Enum.Font.GothamBold
				TextLabel2.Text = "0"
				TextLabel2.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
				TextLabel2.TextSize = 13
				TextLabel2.Position = UDim2.new(1, -45, 0.5, -10)
				TextLabel2.Size = UDim2.new(0, 45, 0, 20)
				TextLabel2.Parent = Frame6
				module2:Add(text2 .. "enter", TextButton3.MouseButton1Down:Connect(function()
					module2:Add(text2 .. "slider", UserInputService.InputChanged:Connect(function(input)
						if not (input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch) then
							local x = math.clamp(input.Position.X - Frame6.AbsolutePosition.X, 0, Frame6.AbsoluteSize.X)
							TweenService:Create(Frame7, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = UDim2.new(0, x, 0, 20) }):Play()
							local amount = minimum + x / Frame6.AbsoluteSize.X * (maximum - minimum)
							local amount2
							if tbl9.Decimal == nil then
								amount2 = math.floor(amount)
							else
								amount2 = math.round(amount * 10) / 10
							end
							TextLabel2.Text = tostring(amount2)
							local ok, result = pcall(callback, amount2)
							if ok == false then
								warn(result)
							end
							RunService.Heartbeat:Wait()
						end
					end))
				end))
				module2:Add(text2 .. "exit", UserInputService.InputEnded:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 then
						module2:Cancel(text2 .. "slider")
						return
					end
					if input.UserInputType == Enum.UserInputType.Touch then
						module2:Cancel(text2 .. "slider")
					end
				end))
				local module3 = {
					Set = function(text3)
						local amount = inRange == true and value3 == true and ImageLabel.AbsoluteSize.X * 0.5 - 47 - 5 - 10 - 15 or ImageLabel.AbsoluteSize.X - 47 - 10 - 15
						local minimum2 = math.clamp(tonumber(text3) or 0, minimum, maximum)
						local product = (minimum2 - minimum) / (maximum - minimum) * amount
						TweenService:Create(Frame7, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = UDim2.new(0, product, 0, 20) }):Play()
						local minimum3
						if tbl9.Decimal == nil then
							minimum3 = math.floor(minimum2)
						else
							minimum3 = math.round(minimum2 * 10) / 10
						end
						TextLabel2.Text = tostring(minimum3)
						local ok, result = pcall(callback, minimum3)
						if ok == false then
							warn(result)
						end
					end,
					Visible = function(visible2)
						Frame6.Visible = visible2
					end,
					SetTitle = function(text3)
						TextLabel.Text = "   " .. text3
					end,
				}
				if value then
					module3.Set(value)
				end
				table.insert(list, { text2, TextButton })
				return module3
			end
			object3.Toggle = function(visible2, value)
				if value == true and inRange == false then
					return
				end
				local index = 37
				for _, child in ipairs(Frame4:GetChildren()) do
					if child.ClassName ~= "UIPadding" and child.ClassName ~= "UIListLayout" and child.ClassName ~= "UICorner" and child.Visible == true then
						index += child.Size.Y.Offset + 4
					end
				end
				if not amount3 then
					amount3 = index
				end
				Frame5.Visible = visible2
				Frame4.BackgroundTransparency = visible2 and 0.96 or 1
				Frame4.ClipsDescendants = not visible2
				visible3 = visible2
				TweenService:Create(Frame3, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = visible2 and UDim2.new(1, 0, 0, index) or UDim2.new(1, 0, 0, 23) }):Play()
				TweenService:Create(ImageLabel3, TweenInfo.new(0.08, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Rotation = visible2 and 90 or 180 }):Play()
			end
			object3.Refresh = function()
				if amount3 ~= nil then
					for k in pairs(moduleSet) do
						k.Toggle(false)
					end
					local index = 37
					for _, child in ipairs(Frame4:GetChildren()) do
						if child.ClassName ~= "UIPadding" and child.ClassName ~= "UIListLayout" and child.ClassName ~= "UICorner" and child.Visible == true then
							if child.Name == "Dropdown" then
								index += 24
							else
								index += child.Size.Y.Offset + 4
							end
						end
					end
					amount3 = index
					TweenService:Create(Frame3, TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { Size = visible3 and UDim2.new(1, 0, 0, index) or v }):Play()
				end
			end
			object3.Visible = function(visible2)
				Frame3.Visible = visible2
			end
			module2:Add(text5 .. "toggle", TextButton2.MouseButton1Click:Connect(function()
				visible3 = not visible3
				object3.Toggle(visible3)
			end))
			table.insert(list, { text5, TextButton })
			return object3
		end
	end
	return object2
end
object.Notify = function(text2, text3)
	if ScreenGui:FindFirstChild("Tooltip") ~= nil then
		ScreenGui.Tooltip:Destroy()
	end
	local ImageLabel2 = Instance.new("ImageLabel")
	ImageLabel2.Name = "Tooltip"
	ImageLabel2.BackgroundTransparency = 1
	ImageLabel2.Image = "rbxassetid://11942813307"
	ImageLabel2.ImageColor3 = Color3.fromRGB(1, 1, 1)
	ImageLabel2.ImageTransparency = 0.3
	ImageLabel2.ScaleType = Enum.ScaleType.Slice
	ImageLabel2.SliceCenter = Rect.new(512, 512, 512, 512)
	ImageLabel2.AnchorPoint = Vector2.new(1, 1)
	ImageLabel2.Position = UDim2.new(1, -8, 1, -8)
	ImageLabel2.Size = UDim2.new(0, 250, 0, 60)
	ImageLabel2.Parent = ScreenGui
	local UIPadding = Instance.new("UIPadding")
	UIPadding.PaddingLeft = UDim.new(0, 7)
	UIPadding.Parent = ImageLabel2
	local TextLabel = Instance.new("TextLabel")
	TextLabel.Name = "Title"
	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.Text = text2
	TextLabel.TextColor3 = Color3.new(1, 1, 1)
	TextLabel.TextSize = 14
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.Position = UDim2.new(0, 10, 0, text3:find("\n") ~= nil and 7.5 or 10)
	TextLabel.Size = UDim2.new(0, 230, 0, 20)
	TextLabel.Parent = ImageLabel2
	local TextLabel2 = Instance.new("TextLabel")
	TextLabel2.Name = "Description"
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.Font = Enum.Font.GothamSemibold
	TextLabel2.Text = text3
	TextLabel2.TextColor3 = Color3.new(1, 1, 1)
	TextLabel2.TextSize = 13
	TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel2.Position = UDim2.new(0, 10, 0, text3:find("\n") ~= nil and 27.5 or 30)
	TextLabel2.Size = UDim2.new(0, 230, 0, 20)
	TextLabel2.Parent = ImageLabel2
	module:Add("Tooltip", function()
		task.wait(4)
		ImageLabel2:Destroy()
	end)
end
local values = {
	home = object.AddTab("Home", "rbxassetid://10723415903"),
	farming = object.AddTab("Farming", "rbxassetid://10723407389", true),
	debug = object.AddTab("Debug", "rbxassetid://10709782845", true),
}
local options3, get, handleFarmLeaves, fireStickerDiscard
do
	local hubField = game.workspace.FlowerZones["Hub Field"]
	local position3 = Vector3.new(hubField.Size.X - 10, nil, hubField.Size.Z - 10)
	local position = hubField.Position
	local function raycast(position2)
		local raycastParams = RaycastParams.new()
		raycastParams.FilterDescendantsInstances = { game.workspace.FlowerZones }
		raycastParams.FilterType = Enum.RaycastFilterType.Include
		local hit = game.workspace:Raycast(position2 - Vector3.new(0, 35, 0), Vector3.new(0, 50, 0), raycastParams)
		if hit ~= nil and hit.Instance.Parent.Name == "FlowerZones" then
			return hit.Instance
		end
	end
	local function getPosition()
		local x = position3.X
		local z = position3.Z
		local y = position.Y
		return Vector3.new(position.X + math.random(-x / 2, x / 2), y, position.Z + math.random(-z / 2, z / 2))
	end
	options3 = {
		coconuts = {},
		combococonuts = {},
		leaves = {},
		tokens = {},
	}
	if game.workspace:FindFirstChild("Collectibles") ~= nil then
		module2:Add("collectiblesAdd", game.workspace.Collectibles.ChildAdded:Connect(function(child)
			local decal = child:FindFirstChildOfClass("Decal")
			if options2.stop == nil then
				local skip = false
				if options.misc.stickers == true and child:FindFirstChild("Spots") ~= nil then
					skip = true
				end
				if not skip then
					if options.misc.stickerplanters == true and decal ~= nil and decal.Texture == "rbxassetid://15742519363" then
						skip = true
					end
					if not skip then
						if decal == nil then
							options3.tokens[child] = true
							return
						end
						if decal.Texture ~= "rbxassetid://1471848094" and decal.Texture ~= "rbxassetid://1471849394" and decal.Texture ~= "rbxassetid://1471850677" and decal.Texture ~= "http://www.roblox.com/asset/?id=4520739302" and decal.Texture ~= "rbxassetid://1987253833" and decal.Texture ~= "rbxassetid://1987257040" and decal.Texture ~= "rbxassetid://1987255318" and decal.Texture ~= "rbxassetid://6134473023" then
							options3.tokens[child] = true
							return
						end
					end
				end
				module4:Stop()
				options2.raretween = true
				getHumanoidRootPart().CFrame = CFrame.new(child.Position)
				task.wait(0.1)
				options2.raretween = nil
			else
				options3.tokens[child] = true
			end
		end))
		module2:Add("collectiblesRemove", game.workspace.Collectibles.ChildRemoved:Connect(function(child)
			options3.tokens[child] = nil
		end))
	end
	get = function(value)
		if value == true and module2:Get("particlessadd") == nil and module2:Get("particlesremove") == nil then
			module2:Add("particlesadd", game.workspace.Particles.ChildAdded:Connect(function(child)
				if child.Name == "WarningDisk" and child.Size.X > 20 and child.Size.X < 40 and not (options.autofarm.farmcoconuts ~= true and options.autofarm.farmcombococonuts ~= true) then
					options3.coconuts[child] = true
					local startTime = tick()
					while child:FindFirstChild("GuiAttach") == nil do
						if not (tick() - startTime < 0.2) then
							break
						end
						RunService.Heartbeat:Wait()
					end
					if child:FindFirstChild("GuiAttach") ~= nil then
						options3.coconuts[child] = nil
						options3.combococonuts[child] = true
					end
				end
			end))
			module2:Add("particlesremove", game.workspace.Particles.ChildRemoved:Connect(function(child)
				if child.Name == "WarningDisk" and child.Size.X > 20 and child.Size.X < 40 then
					options3.combococonuts[child] = nil
					options3.coconuts[child] = nil
				end
			end))
		elseif value == false and options.autofarm.farmcoconuts == false and options.autofarm.farmcombococonuts == false then
			module2:Cancel("particlesadd")
			module2:Cancel("particlesremove")
		end
	end
	handleFarmLeaves = function(farmLeaves)
		if farmLeaves == true and module2:Get("flowerAdd") == nil and module2:Get("flowerRemove") == nil then
			local flowers = game.workspace:FindFirstChild("Flowers")
			if flowers ~= nil then
				module2:Add("flowerAdd", flowers.DescendantAdded:Connect(function(descendant)
					if descendant.Name == "LeafBurst" then
						options3.leaves[descendant.Parent] = true
						return
					end
					if descendant.Name == "Sparkles" then
						options3.leaves[descendant.Parent] = true
					end
				end))
				module2:Add("flowerRemove", flowers.DescendantRemoving:Connect(function(descendant)
					if descendant.Name == "LeafBurst" then
						options3.leaves[descendant.Parent] = nil
						return
					end
					if descendant.Name == "Sparkles" then
						options3.leaves[descendant.Parent] = nil
					end
				end))
			end
		elseif farmLeaves == false then
			module2:Cancel("flowerAdd")
			module2:Cancel("flowerRemove")
		end
	end
	local function pressKey(value)
		getState()
		local activateButton = localPlayer.PlayerGui.ScreenGui.ActivateButton
		local startTime = tick()
		while activateButton.Position.Y.Offset < 0 do
			if not (tick() - startTime < 2) then
				break
			end
			RunService.Heartbeat:Wait()
		end
		if activateButton.Position.Y.Offset < 0 then
			return
		end
		if value ~= true then
			return activateButton.TextBox.Text
		end
		VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, nil, 0)
		VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, nil, 0)
		VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, nil)
		VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, nil)
		return true
	end
	local function walkTo(position2, value, value2)
		if getHumanoid().Health == 0 then
			error("return")
		end
		if not (value2 ~= 0 and (getMagnitude(position2, true) < (value2 or 5))) then
			getHumanoid():MoveTo(position2)
			local startTime, tickResult = tick()
			module2:Add("movetofinished", getHumanoid().MoveToFinished:Connect(function()
				tickResult = true
				module2:Cancel("movetofinished")
			end))
			if value == true then
				value = tick() + 1 + getMagnitude(position2, true) / getHumanoid().WalkSpeed
			end
			while tickResult == nil do
				if not (tick() - startTime < (value or 5)) then
					break
				end
				if not (getHumanoid().Health > 0) then
					break
				end
				if not ((value2 or 5) < getMagnitude(position2, true)) then
					break
				end
				RunService.Heartbeat:Wait()
			end
			if value2 ~= 0 and ((value2 or 5) < getMagnitude(position2, true)) then
				error("return")
			elseif (value or 5) < tick() - startTime then
				error("return")
			end
		end
	end
	local function raycast2(unused, waypoints, path2)
		module4.break1 = nil
		for k, waypoint in ipairs(waypoints) do
			if not (module4.break1 ~= true and getHumanoid().Health ~= 0) then
				break
			end
			getHumanoid():MoveTo(waypoint.Position)
			module4.completed = nil
			local startTime = tick()
			local amount = startTime + 1 + getMagnitude(waypoint.Position) / getHumanoid().WalkSpeed
			module2:Add("blocked", path2.Blocked:Connect(function(amount2)
				if k <= amount2 then
					module4.break1 = true
					module4:Stop()
				end
			end))
			module2:Add("movetofinished", getHumanoid().MoveToFinished:Connect(function()
				module4.completed = true
				module2:Cancel("movetofinished")
				module2:Cancel("blocked")
			end))
			while module4.completed == nil do
				if not (getHumanoid().Health > 0 and tick() < amount and tick() - startTime < 30) then
					break
				end
				RunService.Heartbeat:Wait()
			end
			if waypoint.Action == Enum.PathWaypointAction.Jump then
				local waypoint2 = waypoints[k - 1]
				if waypoint2 == nil then
					enable()
				elseif waypoint2.Position.Y < waypoint.Position.Y then
					enable()
				else
					local offset = waypoint.Position - waypoint2.Position
					local position2 = Vector3.new(offset.X, 0, offset.Z)
					local raycastParams = RaycastParams.new()
					raycastParams.FilterDescendantsInstances = { getHumanoid().Parent }
					raycastParams.FilterType = Enum.RaycastFilterType.Exclude
					if game.workspace:Raycast(waypoint2.Position, position2, raycastParams) ~= nil then
						enable()
					end
				end
			end
			if not (not (amount < tick()) and not (tick() - startTime > 30)) then
				module4.break1 = true
				module4:Stop()
			end
		end
	end
	local function runRaycast(value, text2)
		if getHumanoid().Health == 0 then
			error("return")
		end
		getState()
		local newVector3 = Vector3.new
		local text3 = select(2, pcall(path.ComputeAsync, path, getHumanoidRootPart().Position - newVector3(0, getHumanoidRootPart().Size.Y + 1, 0), value))
		if path.Status ~= Enum.PathStatus.Success then
			warn("No path found (" .. tostring(path.Status) .. (text3 and ", " .. text3 or "") .. (text2 and ", " .. text2 or "") .. ")")
			getHumanoid().Health = 0
			localPlayer.CharacterAdded:Wait()
			task.wait(1)
			error("return")
			return
		end
		raycast2(value, path:GetWaypoints(), path)
	end
	local function runWalkTo(position2, value)
		if getMagnitude(position2) > 10 then
			if options2.raretween == true then
				error("return")
			end
			if getMagnitude(Vector3.new(-202, 135, -10000)) < 15 then
				walkTo(position2, true)
			end
			runRaycast(position2, value)
			if getMagnitude(position2) > 10 then
				error("return")
			end
		end
	end
	local function runRaycast2()
		if raycast(getHumanoidRootPart().Position) ~= hubField then
			if options2.raretween == true then
				error("return")
			end
			if getMagnitude(Vector3.new(-202, 135, -10000)) < 15 then
				walkTo(position, true)
			end
			runRaycast(position, "Hub Field")
			if raycast(getHumanoidRootPart().Position) ~= hubField then
				error("return")
			end
		end
	end
	local settings = {
		["1629547638"] = true,
		["1471848094"] = true,
		["1471849394"] = true,
		["1471850677"] = true,
		["4520739302"] = true,
		["1987253833"] = true,
		["1987257040"] = true,
		["1987255318"] = true,
		["6134473023"] = true,
		["8277780065"] = true,
		["8277781666"] = true,
		["8277783113"] = true,
		["8310376128"] = true,
		["2319943273"] = true,
		["2495935291"] = true,
		["2495936060"] = true,
		["4483267595"] = true,
		["4483236276"] = true,
		["3030569073"] = true,
		["2028603146"] = true,
		["2545746569"] = true,
		["2529092020"] = true,
		["2504978518"] = true,
		["2584584968"] = true,
		["2542899798"] = true,
		["8054996680"] = true,
		["3027672238"] = true,
		["6299503651"] = true,
		["2306224708"] = true,
		["1674871631"] = true,
	}
	local amount4 = nil
	local function checkState2(k)
		if k:FindFirstChild("Spots") ~= nil then
			return true
		end
		local decal = k:FindFirstChildOfClass("Decal")
		if decal ~= nil and settings[decal.Texture:match("%d+")] == true then
			return true
		end
	end
	local function getText()
		local skip = false
		local autofarm = options.autofarm
		local tbl10 = nil
		if autofarm.farmcombococonuts == true then
			local comboamount = autofarm.comboamount
			local comboamount2 = options3.comboamount
			if comboamount ~= 0 and comboamount2 ~= nil and not (tick() - comboamount2.time > 30) and not (comboamount2.amount < comboamount) then
				skip = true
			end
			if not skip then
				for k in pairs(options3.combococonuts) do
					if raycast(k.Position) == hubField then
						local amount = getMagnitude(k.Position, true)
						if not (tbl10 ~= nil and not (amount < tbl10.d)) then
							tbl10 = { d = amount, v = k }
						end
					end
				end
				if tbl10 ~= nil then
					if comboamount ~= 0 then
						if comboamount2 == nil then
							options3.comboamount = { time = tick(), amount = 1 }
						elseif tick() - comboamount2.time < 30 then
							options3.comboamount = { time = comboamount2.time, amount = comboamount2.amount + 1 }
						else
							options3.comboamount = { time = tick(), amount = 1 }
						end
					end
					return "Combo Coconut", tbl10.v
				end
			end
		end
		if autofarm.farmcoconuts == true then
			for k in pairs(options3.coconuts) do
				if not (tbl10 ~= nil and not (k.Transparency < tbl10.t)) and raycast(k.Position) == hubField then
					tbl10 = { t = k.Transparency, v = k }
				end
			end
			if tbl10 ~= nil then
				return "Coconut", tbl10.v
			end
		end
		for k in pairs(options3.tokens) do
			if k.CFrame.YVector.Y == 1 and not (autofarm.ignorehoneytokens ~= false and checkState(k) ~= nil) and raycast(k.Position) == hubField then
				local skip2 = false
				local amount = getMagnitude(k.Position, true)
				if checkState2(k) == true then
					if tbl10 ~= nil and not (amount < tbl10.d) then
						skip2 = true
					end
					if not skip2 then
						tbl10 = { d = amount, v = k, prio = true }
						continue
					end
				end
				if tbl10 ~= nil then
					if tbl10.prio ~= nil then
						continue
					end
					if not (amount < tbl10.d) then
						continue
					end
				end
				tbl10 = { d = amount, v = k }
			end
		end
		if tbl10 ~= nil then
			return "Token", tbl10.v
		end
		if autofarm.farmleaves ~= true then
			return
		end
		for k in pairs(options3.leaves) do
			if raycast(k.Position) == hubField then
				local amount = getMagnitude(k.Position, true)
				if not (tbl10 ~= nil and not (amount < tbl10.d)) then
					tbl10 = { d = amount, v = k }
				end
			end
		end
		if tbl10 == nil then
			return
		end
		return "Leaf", tbl10.v
	end
	local function checkPart(part, key, arg2, value)
		if (arg2 or 4) < getMagnitude(part.Position, true) then
			getHumanoid():MoveTo(part.Position)
		end
		local sameName = part.Name == "1"
		local startTime = tick()
		while true do
			if not RunService.Heartbeat:Wait() then
				return
			end
			if sameName == false and part.Parent == nil then
				break
			end
			if (value and 5 or 3) < tick() - startTime then
				break
			end
			if value == nil and getMagnitude(part.Position, true) < (arg2 or 4) then
				break
			end
		end
		options3[key][part] = nil
		return true
	end
	local function checkPart2(part)
		getHumanoid():MoveTo(part.Position)
		local amount = tick() + 0.5 + getMagnitude(part.Position, true) / getHumanoid().WalkSpeed
		local sameName = part.Name == "1"
		local startTime = tick()
		while true do
			if not RunService.Heartbeat:Wait() then
				return
			end
			if sameName == false and part.Parent == nil then
				return
			end
			if getMagnitude(part.Position) > 200 then
				return
			end
			if part.CFrame.YVector.Y ~= 1 then
				break
			end
			if getMagnitude(part.Position, true) < 4 then
				break
			end
			if amount < tick() then
				break
			end
			if tick() - startTime > 5 then
				break
			end
		end
		options3.tokens[part] = nil
		return true
	end
	local function fn23()
		local text2, part = getText()
		if text2 == "Token" then
			return checkPart2(part)
		end
		if text2 == "Combo Coconut" then
			return checkPart(part, "combococonuts", 10, true)
		end
		if text2 == "Coconut" then
			return checkPart(part, "coconuts", 10, true)
		end
		if text2 ~= nil then
			return checkPart(part, "leaves")
		end
	end
	local function walkTo2()
		if fn23() == nil and options.autofarm.farmflowers == true and not (amount4 ~= nil and not (amount4 < tick())) then
			local position2 = getPosition()
			if position2 == nil then
				amount4 = tick() + 0.1
			else
				local amount = getMagnitude(position2, true)
				if amount > 5 then
					local amount2 = amount / getHumanoid().WalkSpeed
					local now = tick()
					local amount3 = amount2 > 1 and 1 or amount2
					amount4 = now + amount3
					getHumanoid():MoveTo(position2)
				else
					amount4 = tick() + 0.1
				end
			end
		end
	end
	local function setHealth()
		if localPlayer.CoreStats.Pollen.Value / localPlayer.CoreStats.Capacity.Value >= 1 then
			getHumanoid().Health = 0
			localPlayer.CharacterAdded:Wait()
			task.wait(1)
		end
	end
	fireStickerDiscard = function()
		while RunService.Heartbeat:Wait() do
			xpcall(function()
				if options2.raretween ~= true then
					if getHumanoid().Health == 0 then
						localPlayer.CharacterAdded:Wait()
						task.wait(1)
					end
					if options.misc.discardstickers == true then
						if options2.discard ~= nil and not (tick() - options2.discard > 5) then
							setHealth()
							runRaycast2()
							walkTo2()
							return
						end
						local count = 0
						if options.misc.discardselect ~= false then
							for _ in pairs(options.misc.discardselect) do
								count += 1
							end
						end
						if count == 0 then
							values["Auto Delete Stickers"].Set(false)
							object.Notify("Auto Delete Stickers", "No stickers selected")
						else
							options2.discard = tick()
							if options2.ClientStatCache == nil then
								options2.ClientStatCache = require(ReplicatedStorage.ClientStatCache)
							end
							local getResult = options2.ClientStatCache.Get(nil, { "Stickers" })
							if getResult ~= nil then
								for _, value in ipairs(getResult.Book) do
									setthreadidentity(5)
									local typeName = value:GetTypeName()
									setthreadidentity(8)
									if typeName ~= nil and options.misc.discardselect[typeName] == true then
										print("Discarding", typeName)
										ReplicatedStorage.Events.StickerDiscard:FireServer(value)
									end
								end
								for _, value in ipairs(getResult.Inbox) do
									setthreadidentity(5)
									local typeName = value:GetTypeName()
									setthreadidentity(8)
									if typeName ~= nil and options.misc.discardselect[typeName] == true then
										print("Discarding", typeName)
										ReplicatedStorage.Events.StickerDiscard:FireServer(value)
									end
								end
								setHealth()
								runRaycast2()
								walkTo2()
							end
						end
					else
						setHealth()
						runRaycast2()
						walkTo2()
					end
				end
			end, function(text2)
				if text2:find("return") == nil then
					setclipboard(text2)
					warn(text2)
				end
			end)
		end
	end
end
module2:Add("Anti AFK", localPlayer.Idled:Connect(function()
	VirtualUser:Button2Down(Vector2.new(0, 0), game.workspace.CurrentCamera.CFrame)
	task.wait(0.1)
	VirtualUser:Button2Up(Vector2.new(0, 0), game.workspace.CurrentCamera.CFrame)
end))
ImageLabel5.ChildAdded:Connect(function(child)
	if child.Name == "S" then
		module4:Stop()
		module2:CancelAll()
		module:CancelAll()
		options = nil
		options2 = nil
		tokens = nil
		ImageLabel5.Parent:Destroy()
	end
end)
do
	local home = values.home
	local Home = home.AddFolder("Home")
	home.show()
	local serverTime = game.workspace.ServerTime
	local uptimeLabel = Home.AddLabel("Uptime: 00:00:00")
	local label = Home.AddLabel("Server Uptime: " .. os.date("!%X", serverTime.Value))
	Home.AddHorizontalAlignment()
	local sessionHoneyLabel = Home.AddLabel("Session Honey: 0?")
	local honeyPerHourLabel = Home.AddLabel("Honey per Hour: 0?")
	module:Add("Stats", function()
		while task.wait(1) do
			local elapsed = os.time() - options2.start
			local amount = localPlayer.CoreStats.Honey.Value - options2.honeyatstart
			uptimeLabel.Set("Uptime: " .. os.date("!%X", elapsed))
			label.Set("Server Uptime: " .. os.date("!%X", serverTime.Value))
			sessionHoneyLabel.Set("Session Honey: " .. fn7(amount))
			honeyPerHourLabel.Set("Honey per Hour: " .. fn7(amount / elapsed * 3600))
		end
	end)
	values["Stop Everything"] = Home.AddSwitch("Stop Everything", function(stopEverything)
		if stopEverything == true then
			if module:Get("Autofarm") ~= nil then
				module:Cancel("Autofarm")
				module4:Stop()
			elseif stopEverything == false and options.autofarm.enabled == true and module:Get("Autofarm") == nil then
				module:Add("Autofarm", fireStickerDiscard)
			end
		elseif stopEverything == false and options.autofarm.enabled == true and module:Get("Autofarm") == nil then
			module:Add("Autofarm", fireStickerDiscard)
		end
		options2.stop = stopEverything == true or nil
	end)
	Home.Toggle(true)
end
if isfile("atlashivehub-" .. localPlayer.Name .. ".json") == true then
	local ok, result = pcall(HttpService.JSONDecode, HttpService, readfile("atlashivehub-" .. localPlayer.Name .. ".json"))
	if ok == true then
		handleProperties(options, result)
	else
		warn(result)
	end
end
do
	local text2 = game.PlaceId .. ".json"
	local data = isfile(text2) and HttpService:JSONDecode(readfile(text2)) or {}
	local skip = false
	if options.misc.time ~= false and not (tick() - options.misc.time > 300) then
		skip = true
	end
	if not skip then
		data = {}
		options.misc.time = tick()
		saveFile()
	end
	if data[game.JobId] == nil then
		data[game.JobId] = true
	end
	writefile(text2, HttpService:JSONEncode(data))
	local function joinServer()
		local list2 = {}
		local nextPageCursor = ""
		while nextPageCursor do
			if not (#list2 == 0 and task.wait(1)) then
				break
			end
			local request = request
			local object2 = {}
			object2.Url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Desc&limit=100" .. ("&cursor=" .. nextPageCursor or "")
			local data2 = HttpService:JSONDecode(request(object2).Body)
			if data2 and data2.data then
				coroutine.wrap(function()
					for _, data3 in next, data2.data do
						if typeof(data3) == "table" and tonumber(data3.playing) and tonumber(data3.maxPlayers) and data3.playing < data3.maxPlayers and data[data3.id] == nil then
							table.insert(list2, 1, data3.id)
						end
					end
				end)()
				nextPageCursor = data2.nextPageCursor or nextPageCursor
			end
		end
		while #list2 > 0 do
			TeleportService:TeleportToPlaceInstance(game.PlaceId, list2[math.random(1, #list2)], localPlayer)
			task.wait(1)
		end
	end
	if options.misc.stickerboard == true then
		for _, publicSticker in ipairs(game.workspace.PublicStickers:GetChildren()) do
			if publicSticker:FindFirstChild("LP") == nil then
				local module3 = require(ReplicatedStorage.Stickers.StickerPlacer)
				setthreadidentity(5)
				local partToStickerFileResult = module3.PartToStickerFile(publicSticker)
				setthreadidentity(8)
				if partToStickerFileResult == nil then
					continue
				end
				setthreadidentity(5)
				local typeName = partToStickerFileResult:GetTypeName()
				setthreadidentity(8)
				if typeName:find("Star Sign") == nil and typeName:find("Cub Skin") == nil then
					if options.misc.wanted == false then
						continue
					end
					if options.misc.wanted[typeName] ~= true then
						continue
					end
				end
				fireclickdetector(publicSticker.ClickDetector, 5)
			end
		end
	end
	if options.misc.serverhop == true then
		local sprout = game.workspace.Sprouts:FindFirstChild("Sprout")
		if sprout == nil then
			joinServer()
			return
		end
		if sprout:FindFirstChild("RainbowTag") == nil then
			joinServer()
			return
		end
		module:Add("sproutserverhop", function()
			while sprout.Parent ~= nil do
				task.wait(1)
			end
			task.wait(50)
			joinServer()
		end)
	end
	local childSet = {}
	local count = 0
	for _, child in ipairs(game.workspace:GetChildren()) do
		if child.ClassName == "Part" and child.CollisionGroup == "BoostBallBarrier" then
			childSet[child] = true
			child.CanCollide = false
		end
	end
	module2:Add("BoostBallBarrier", game.workspace.ChildAdded:Connect(function(child)
		if child.ClassName == "Part" and child.CollisionGroup == "BoostBallBarrier" then
			childSet[child] = true
			child.CanCollide = false
		end
	end))
	module:Add("BoostBallBarrier", function()
		while task.wait(30) do
			count += 1
			if count > 5 then
				childSet = {}
				count = 0
				pcall(function()
					for _, child in ipairs(game.workspace:GetChildren()) do
						if child.ClassName == "Part" and child.CollisionGroup == "BoostBallBarrier" then
							childSet[child] = true
							child.CanCollide = false
						end
					end
				end)
			else
				pcall(function()
					for k in pairs(childSet) do
						k.CanCollide = false
					end
				end)
			end
		end
	end)
	local farming = values.farming
	local Farming = farming.AddFolder("Farming")
	local farmSettingsFolder = farming.AddFolder("Farm Settings")
	local stickerSettingsFolder = farming.AddFolder("Sticker Settings", true)
	local stickerBoardFolder = farming.AddFolder("Sticker Board", true)
	Farming.AddSwitch("Autofarm", function(autofarm)
		options.autofarm.enabled = autofarm
		saveFile()
		if autofarm == true and options2.stop == nil and module:Get("Autofarm") == nil then
			module:Add("Autofarm", fireStickerDiscard)
		elseif autofarm == false and module:Get("Autofarm") ~= nil then
			module:Cancel("Autofarm")
			module4:Stop()
		end
	end, options.autofarm.enabled)
	Farming.AddSwitch("Auto Dig", function(autoDig)
		options.autofarm.autodig = autoDig
		saveFile()
		if autoDig == true and module:Get("Autodig") == nil then
			module:Add("Autodig", function()
				local module3 = require(game.ReplicatedStorage.Collectors.LocalCollect)
				while task.wait(0.1) do
					setthreadidentity(2)
					module3.Run()
					setthreadidentity(8)
				end
			end)
		elseif autoDig == false then
			module:Cancel("Autodig")
		end
	end, options.autofarm.autodig)
	Farming.Toggle(true)
	farmSettingsFolder.AddSwitch("Farm Coconuts", function(farmCoconuts)
		options.autofarm.farmcoconuts = farmCoconuts
		saveFile()
		get(farmCoconuts)
	end, options.autofarm.farmcoconuts)
	farmSettingsFolder.AddSwitch("Farm Combo Coconuts", function(farmComboCoconuts)
		options.autofarm.farmcombococonuts = farmComboCoconuts
		saveFile()
		get(farmComboCoconuts)
	end, options.autofarm.farmcombococonuts, nil, { Tooltip = "Maximum 0 Combo = No Limit" })
	farmSettingsFolder.AddSlider("Maximum Combo Amount", function(maximumComboAmount)
		options.autofarm.comboamount = maximumComboAmount
		saveFile()
	end, 0, 20, options.autofarm.comboamount, { Left = true })
	farmSettingsFolder.AddSwitch("Farm Flowers", function(farmFlowers)
		options.autofarm.farmflowers = farmFlowers
		saveFile()
	end, options.autofarm.farmflowers, true)
	farmSettingsFolder.AddSwitch("Farm Leaves", function(farmLeaves)
		options.autofarm.farmleaves = farmLeaves
		saveFile()
		handleFarmLeaves(farmLeaves)
	end, options.autofarm.farmleaves)
	farmSettingsFolder.AddSwitch("Ignore Honey Tokens", function(ignoreHoneyTokens)
		options.autofarm.ignorehoneytokens = ignoreHoneyTokens
		saveFile()
	end, options.autofarm.ignorehoneytokens, true)
	farmSettingsFolder.Toggle(true, true)
	stickerSettingsFolder.AddSwitch("Serverhop If No Sticker Sprout", function(serverhopIfNoStickerSprout)
		options.misc.serverhop = serverhopIfNoStickerSprout
		saveFile()
		if serverhopIfNoStickerSprout == true then
			if module:Get("sproutserverhop") == nil then
				local sprout = game.workspace.Sprouts:FindFirstChild("Sprout")
				if sprout ~= nil and sprout:FindFirstChild("RainbowTag") ~= nil then
					module:Add("sproutserverhop", function()
						while sprout.Parent ~= nil do
							task.wait(1)
						end
						task.wait(50)
						joinServer()
					end)
				else
					joinServer()
				end
				return
			end
			if serverhopIfNoStickerSprout == false and module:Get("sproutserverhop") ~= nil then
				module:Cancel("sproutserverhop")
			end
		elseif serverhopIfNoStickerSprout == false and module:Get("sproutserverhop") ~= nil then
			module:Cancel("sproutserverhop")
		end
	end, options.misc.serverhop, true)
	stickerSettingsFolder.AddSwitch("TP To Sticker Planters", function(tpToStickerPlanters)
		options.misc.stickerplanters = tpToStickerPlanters
		saveFile()
	end, options.misc.stickerplanters, true)
	local addSwitchResult = nil
	addSwitchResult = stickerSettingsFolder.AddSwitch("TP To Stickers", function(tpToStickers)
		if tpToStickers ~= true then
			options.misc.stickers = tpToStickers
			saveFile()
			return
		end
		if localPlayer.Character:FindFirstChild("Demon Mask") == nil then
			if localPlayer.Character:FindFirstChild("Diamond Mask") ~= nil then
				addSwitchResult.Set(false)
				object.Notify("TP To Stickers", "This is not safe to use with main accounts")
				return
			end
			if localPlayer.Character:FindFirstChild("Honey Mask") ~= nil then
				addSwitchResult.Set(false)
				object.Notify("TP To Stickers", "This is not safe to use with main accounts")
				return
			end
			options.misc.stickers = tpToStickers
			saveFile()
		else
			addSwitchResult.Set(false)
			object.Notify("TP To Stickers", "This is not safe to use with main accounts")
		end
	end, options.misc.stickers, true)
	values["Auto Delete Stickers"] = stickerSettingsFolder.AddSwitch("Auto Delete Stickers", function(autoDeleteStickers)
		options.misc.discardstickers = autoDeleteStickers
		saveFile()
	end, options.misc.discardstickers, true)
	local manageDiscardStickersDropdown = nil
	manageDiscardStickersDropdown = stickerSettingsFolder.AddDropdown("Manage Discard Stickers", nil, nil, function(option)
		options.misc.discardselect[option] = nil
		manageDiscardStickersDropdown.Remove(option)
		saveFile()
	end, nil, true, { Noupdate = true })
	if options.misc.discardselect ~= false then
		for k in pairs(options.misc.discardselect) do
			manageDiscardStickersDropdown:Add(k)
		end
	end
	stickerSettingsFolder.AddTextbox("Add Sticker", function(addSticker)
		if options.misc.discardselect == false then
			options.misc.discardselect = {}
		end
		if addSticker == "" then
			return
		end
		options.misc.discardselect[addSticker] = true
		manageDiscardStickersDropdown:Add(addSticker)
		saveFile()
	end, nil, true, { Clear = true, Size = 200 })
	stickerSettingsFolder.AddButton("Add Leaves Stickers", function()
		if options.misc.discardselect == false then
			options.misc.discardselect = {}
		end
		for _, value in ipairs({
			"Blowing Leaf",
			"Cordate Leaf",
			"Cunate Leaf",
			"Elliptic Leaf",
			"Hastate Leaf",
			"Lanceolate Leaf",
			"Lyrate Leaf",
			"Oblique Leaf",
			"Rhomboid Leaf",
			"Reniform Leaf",
			"Spatulate Leaf",
		}) do
			options.misc.discardselect[value] = true
			manageDiscardStickersDropdown:Add(value)
		end
		saveFile()
		object.Notify("Auto Delete Stickers", "Leaves added to list")
	end, 140)
	stickerSettingsFolder.Toggle(true, true)
	stickerBoardFolder.AddSwitch("Sticker Board", function(stickerBoard)
		options.misc.stickerboard = stickerBoard
		saveFile()
		if stickerBoard == true then
			module2:Add("stickerboard", game.workspace.PublicStickers.ChildAdded:Connect(function(child)
				if child:FindFirstChild("LP") == nil then
					local module3 = require(ReplicatedStorage.Stickers.StickerPlacer)
					setthreadidentity(5)
					local partToStickerFileResult = module3.PartToStickerFile(child)
					setthreadidentity(8)
					if partToStickerFileResult ~= nil then
						setthreadidentity(5)
						local typeName = partToStickerFileResult:GetTypeName()
						setthreadidentity(8)
						if typeName:find("Star Sign") == nil then
							if typeName:find("Cub Skin") ~= nil then
								fireclickdetector(child.ClickDetector, 5)
								return
							end
							if options.misc.wanted ~= false and options.misc.wanted[typeName] == true then
								fireclickdetector(child.ClickDetector, 5)
							end
						else
							fireclickdetector(child.ClickDetector, 5)
						end
					end
				end
			end))
			for _, publicSticker in ipairs(game.workspace.PublicStickers:GetChildren()) do
				if publicSticker:FindFirstChild("LP") == nil then
					local module3 = require(ReplicatedStorage.Stickers.StickerPlacer)
					setthreadidentity(5)
					local partToStickerFileResult = module3.PartToStickerFile(publicSticker)
					setthreadidentity(8)
					if partToStickerFileResult == nil then
						continue
					end
					setthreadidentity(5)
					local typeName = partToStickerFileResult:GetTypeName()
					setthreadidentity(8)
					if typeName:find("Star Sign") == nil and typeName:find("Cub Skin") == nil then
						if options.misc.wanted == false then
							continue
						end
						if options.misc.wanted[typeName] ~= true then
							continue
						end
					end
					fireclickdetector(publicSticker.ClickDetector, 5)
				end
			end
		elseif stickerBoard == false then
			module2:Cancel("stickerboard")
		end
	end, options.misc.stickerboard)
	local manageWantedStickersDropdown = nil
	manageWantedStickersDropdown = stickerBoardFolder.AddDropdown("Manage Wanted Stickers", nil, nil, function(option)
		manageWantedStickersDropdown.Remove(option)
		options.misc.wanted[option] = nil
		saveFile()
	end, nil, true, { Noupdate = true })
	if options.misc.wanted ~= false then
		for k in pairs(options.misc.wanted) do
			manageWantedStickersDropdown:Add(k)
		end
	end
	stickerBoardFolder.AddTextbox("Add To List", function(addToList)
		if options.misc.wanted == false then
			options.misc.wanted = {}
		end
		if addToList == "" then
			return
		end
		options.misc.wanted[addToList] = true
		manageWantedStickersDropdown:Add(addToList)
		saveFile()
		for _, publicSticker in ipairs(game.workspace.PublicStickers:GetChildren()) do
			if publicSticker:FindFirstChild("LP") == nil then
				local module3 = require(ReplicatedStorage.Stickers.StickerPlacer)
				setthreadidentity(5)
				local partToStickerFileResult = module3.PartToStickerFile(publicSticker)
				setthreadidentity(8)
				if partToStickerFileResult ~= nil then
					setthreadidentity(5)
					local typeName = partToStickerFileResult:GetTypeName()
					setthreadidentity(8)
					if not (typeName:find("Star Sign") == nil and typeName:find("Cub Skin") == nil and typeName ~= addToList) then
						fireclickdetector(publicSticker.ClickDetector, 5)
					end
				end
			end
		end
	end, nil, true, { Clear = true, Size = 200 })
	stickerBoardFolder.Toggle(true, true)
end
do
	local debug = values.debug
	local Debug = debug.AddFolder("Debug")
	local antiLagFolder = debug.AddFolder("Anti Lag", true)
	Debug.AddSwitch("Mobile Toggle Button", function(mobileToggleButton)
		options.misc.mobiletoggle = mobileToggleButton
		saveFile()
		local button = ImageLabel5.Parent:FindFirstChild("Button")
		if mobileToggleButton == true then
			if button == nil then
				local ImageButton = Instance.new("ImageButton")
				ImageButton.Name = "Button"
				ImageButton.BackgroundTransparency = 1
				ImageButton.Image = "rbxasset://textures/ui/TopBar/iconBase.png"
				ImageButton.Position = UDim2.new(0.5, -22, 0, -46)
				ImageButton.Size = UDim2.new(0, 44, 0, 44)
				ImageButton.Parent = ImageLabel5.Parent
				local UICorner2 = Instance.new("UICorner")
				UICorner2.Name = "UICorner"
				UICorner2.CornerRadius = UDim.new(0, 6)
				UICorner2.Parent = ImageButton
				local ImageLabel2 = Instance.new("ImageLabel")
				ImageLabel2.Name = "Image"
				ImageLabel2.BackgroundTransparency = 1
				ImageLabel2.Image = "rbxassetid://120901539385431"
				ImageLabel2.Position = UDim2.new(0, 8, 0, 8)
				ImageLabel2.Size = UDim2.new(0, 28, 0, 28)
				ImageLabel2.Parent = ImageButton
				local active = nil
				local input = nil
				local position = nil
				local position2 = nil
				module2:Add("barstart", ImageButton.InputBegan:Connect(function(input2)
					if input2.UserInputType == Enum.UserInputType.MouseButton1 then
						active = true
						position = input2.Position
						position2 = ImageButton.Position
						module2:Add("barexit", input2.Changed:Connect(function()
							if input2.UserInputState == Enum.UserInputState.End then
								active = false
							end
						end))
						return
					end
					if input2.UserInputType == Enum.UserInputType.Touch then
						active = true
						position = input2.Position
						position2 = ImageButton.Position
						module2:Add("barexit", input2.Changed:Connect(function()
							if input2.UserInputState == Enum.UserInputState.End then
								active = false
							end
						end))
					end
				end))
				module2:Add("bardraginput", ImageButton.InputChanged:Connect(function(input2)
					if input2.UserInputType == Enum.UserInputType.MouseMovement then
						input = input2
						return
					end
					if input2.UserInputType == Enum.UserInputType.Touch then
						input = input2
					end
				end))
				module2:Add("bardrag", UserInputService.InputChanged:Connect(function(input2)
					if active == true and input2 == input then
						local point2 = input2.Position - position
						ImageButton.Position = UDim2.new(position2.X.Scale, position2.X.Offset + point2.X, position2.Y.Scale, position2.Y.Offset + point2.Y)
					end
				end))
				module2:Add("mobiletoggle", ImageButton.MouseButton1Click:Connect(function()
					options2.mobiletoggle = ImageLabel5.Visible
					ImageLabel5.Visible = not ImageLabel5.Visible
				end))
			elseif button ~= nil then
				button:Destroy()
			end
		elseif button ~= nil then
			button:Destroy()
		end
	end, options.misc.mobiletoggle)
	Debug.AddSwitch("Enable Webhook", function(enableWebhook)
		options.webhook.enabled = enableWebhook
		saveFile()
		if enableWebhook == true then
			if module2:Get("webhook") == nil then
				module2:Add("webhook", localPlayer.PlayerGui.ScreenGui.Alerts.ChildAdded:Connect(function(child)
					RunService.Heartbeat:Wait()
					local text2 = child.Text
					if options.webhook.url ~= "" and text2:find("Sticker") ~= nil then
						local response = http_request({
							Method = "POST",
							Url = options.webhook.url,
							Headers = { ["Content-Type"] = "application/json" },
							Body = HttpService:JSONEncode({
								username = "Atlas BSS",
								avatar_url = "https://cdn.discordapp.com/icons/1265979210426613841/32ecbc761d04d70a099d33885de13169",
								embeds = {
									{
										author = {
											name = "Collected Sticker",
											icon_url = "https://cdn.discordapp.com/icons/1265979210426613841/32ecbc761d04d70a099d33885de13169",
										},
										description = text2:gsub("%(Sent To Sticker Inbox%)", ""):gsub("%(from Sprout%)", "") .. "\nTimestamp: <t:" .. os.time() .. ":R>",
									},
								},
							}),
						})
						if response.StatusCode ~= 200 and response.StatusCode ~= 204 then
							warn(response.Body)
						end
					end
				end))
			elseif enableWebhook == false then
				module2:Cancel("webhook")
			end
		elseif enableWebhook == false then
			module2:Cancel("webhook")
		end
	end, options.webhook.enabled)
	Debug.AddTextbox("Webhook URL", function(webhookUrl)
		options.webhook.url = webhookUrl
		saveFile()
	end, options.webhook.url, true)
	Debug.Toggle(true)
	antiLagFolder.AddSwitch("Hide Tokens", function(hideTokens)
		if hideTokens == false then
			options.antilag.tokens = hideTokens
			saveFile()
		else
			local function teleportTo(options4)
				local Part, Decal
				if options2.stop == nil then
					if options.misc.stickers ~= true then
						if options.misc.stickerplanters == true then
							if options4.Icon == "rbxassetid://15742519363" then
								module4:Stop()
								options2.raretween = true
								getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
								task.wait(0.1)
								options2.raretween = nil
							elseif options4.Icon == "rbxassetid://1471848094" then
								module4:Stop()
								options2.raretween = true
								getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
								task.wait(0.1)
								options2.raretween = nil
							elseif options4.Icon == "rbxassetid://1471849394" then
								module4:Stop()
								options2.raretween = true
								getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
								task.wait(0.1)
								options2.raretween = nil
							elseif options4.Icon == "rbxassetid://1471850677" then
								module4:Stop()
								options2.raretween = true
								getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
								task.wait(0.1)
								options2.raretween = nil
							elseif options4.Icon == "http://www.roblox.com/asset/?id=4520739302" then
								module4:Stop()
								options2.raretween = true
								getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
								task.wait(0.1)
								options2.raretween = nil
							elseif options4.Icon == "rbxassetid://1987253833" then
								module4:Stop()
								options2.raretween = true
								getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
								task.wait(0.1)
								options2.raretween = nil
							elseif options4.Icon == "rbxassetid://1987257040" then
								module4:Stop()
								options2.raretween = true
								getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
								task.wait(0.1)
								options2.raretween = nil
							elseif options4.Icon == "rbxassetid://1987255318" then
								module4:Stop()
								options2.raretween = true
								getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
								task.wait(0.1)
								options2.raretween = nil
							elseif options4.Icon == "rbxassetid://6134473023" then
								module4:Stop()
								options2.raretween = true
								getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
								task.wait(0.1)
								options2.raretween = nil
							else
								Part = Instance.new("Part")
								Part.CFrame = CFrame.new(options4.Pos)
								Part.Name = "1"
								Decal = Instance.new("Decal")
								Decal.Texture = options4.Icon
								Decal.Parent = Part
								options3.tokens[Part] = true
								task.delay(options4.Dur, function()
									if options3 ~= nil then
										options3.tokens[Part] = nil
									end
									Part:Destroy()
								end)
							end
						elseif options4.Icon == "rbxassetid://1471848094" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "rbxassetid://1471849394" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "rbxassetid://1471850677" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "http://www.roblox.com/asset/?id=4520739302" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "rbxassetid://1987253833" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "rbxassetid://1987257040" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "rbxassetid://1987255318" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "rbxassetid://6134473023" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						else
							Part = Instance.new("Part")
							Part.CFrame = CFrame.new(options4.Pos)
							Part.Name = "1"
							Decal = Instance.new("Decal")
							Decal.Texture = options4.Icon
							Decal.Parent = Part
							options3.tokens[Part] = true
							task.delay(options4.Dur, function()
								if options3 ~= nil then
									options3.tokens[Part] = nil
								end
								Part:Destroy()
							end)
						end
						return
					end
					if options4.Rainbow == true then
						module4:Stop()
						options2.raretween = true
						getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
						task.wait(0.1)
						options2.raretween = nil
						return
					end
					if options.misc.stickerplanters ~= true then
						if options4.Icon == "rbxassetid://1471848094" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "rbxassetid://1471849394" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "rbxassetid://1471850677" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "http://www.roblox.com/asset/?id=4520739302" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "rbxassetid://1987253833" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "rbxassetid://1987257040" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "rbxassetid://1987255318" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						elseif options4.Icon == "rbxassetid://6134473023" then
							module4:Stop()
							options2.raretween = true
							getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
							task.wait(0.1)
							options2.raretween = nil
						else
							Part = Instance.new("Part")
							Part.CFrame = CFrame.new(options4.Pos)
							Part.Name = "1"
							Decal = Instance.new("Decal")
							Decal.Texture = options4.Icon
							Decal.Parent = Part
							options3.tokens[Part] = true
							task.delay(options4.Dur, function()
								if options3 ~= nil then
									options3.tokens[Part] = nil
								end
								Part:Destroy()
							end)
						end
						return
					end
					if options4.Icon == "rbxassetid://15742519363" then
						module4:Stop()
						options2.raretween = true
						getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
						task.wait(0.1)
						options2.raretween = nil
						return
					end
					if options4.Icon == "rbxassetid://1471848094" then
						module4:Stop()
						options2.raretween = true
						getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
						task.wait(0.1)
						options2.raretween = nil
						return
					end
					if options4.Icon == "rbxassetid://1471849394" then
						module4:Stop()
						options2.raretween = true
						getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
						task.wait(0.1)
						options2.raretween = nil
						return
					end
					if options4.Icon == "rbxassetid://1471850677" then
						module4:Stop()
						options2.raretween = true
						getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
						task.wait(0.1)
						options2.raretween = nil
						return
					end
					if options4.Icon == "http://www.roblox.com/asset/?id=4520739302" then
						module4:Stop()
						options2.raretween = true
						getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
						task.wait(0.1)
						options2.raretween = nil
						return
					end
					if options4.Icon == "rbxassetid://1987253833" then
						module4:Stop()
						options2.raretween = true
						getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
						task.wait(0.1)
						options2.raretween = nil
						return
					end
					if options4.Icon == "rbxassetid://1987257040" then
						module4:Stop()
						options2.raretween = true
						getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
						task.wait(0.1)
						options2.raretween = nil
						return
					end
					if options4.Icon == "rbxassetid://1987255318" then
						module4:Stop()
						options2.raretween = true
						getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
						task.wait(0.1)
						options2.raretween = nil
						return
					end
					if options4.Icon ~= "rbxassetid://6134473023" then
						Part = Instance.new("Part")
						Part.CFrame = CFrame.new(options4.Pos)
						Part.Name = "1"
						Decal = Instance.new("Decal")
						Decal.Texture = options4.Icon
						Decal.Parent = Part
						options3.tokens[Part] = true
						task.delay(options4.Dur, function()
							if options3 ~= nil then
								options3.tokens[Part] = nil
							end
							Part:Destroy()
						end)
						return
					end
					module4:Stop()
					options2.raretween = true
					getHumanoidRootPart().CFrame = CFrame.new(options4.Pos)
					task.wait(0.1)
					options2.raretween = nil
				else
					Part = Instance.new("Part")
					Part.CFrame = CFrame.new(options4.Pos)
					Part.Name = "1"
					Decal = Instance.new("Decal")
					Decal.Texture = options4.Icon
					Decal.Parent = Part
					options3.tokens[Part] = true
					task.delay(options4.Dur, function()
						if options3 ~= nil then
							options3.tokens[Part] = nil
						end
						Part:Destroy()
					end)
				end
			end
			local module3 = require(ReplicatedStorage.CollectiblesAnimator)
			local collectibles = game.workspace:FindFirstChild("Collectibles")
			if collectibles ~= nil then
				collectibles:Destroy()
				options3.tokens = {}
			end
			local callback = nil
			hookfunction(module3.Spawn, function(...)
				if ... == nil or options2 == nil then
					return callback(...)
				end
				teleportTo(...)
			end)
			task.delay(5, function()
				if options ~= nil then
					options.antilag.tokens = hideTokens
					saveFile()
				end
			end)
		end
	end, options.antilag.tokens)
	antiLagFolder.AddSwitch("Hide Particles", function(hideParticles)
		if hideParticles == false then
			options.antilag.particles = hideParticles
			saveFile()
		else
			local settings = {
				AquaWave = true,
				Bubble = true,
				BubbleBloatCollect = true,
				DiamondDrain = true,
				EggShield = true,
				FallingCoal = true,
				FallingSnowflake = true,
				GoldenRake = true,
				GummyStar = true,
				Gummyball = true,
				InspireStar = true,
				JellyBeanToss = true,
				MechsquitoShot = true,
				OrbExplode = true,
				PartyPopper = true,
				PetalShuriken = true,
				PopStar = true,
				PorcelainDipperAbility = true,
				PuffshroomSporeThrow = true,
				RectPulse = true,
				RingPulse = true,
				ScorchingStar = true,
				SnowballThrow = true,
				SnowflakeBreeze = true,
				SpotlightBeam = true,
				StarSaw = true,
				StarShowerGuide = true,
				StickerTokenBeam = true,
				SweepArch = true,
				Triangulate = true,
				WaterRipple = true,
			}
			local callback = nil
			hookfunction(require(ReplicatedStorage.LocalFX).ClientRun, function(...)
				local items = {...}
				local m, W = items[1], items[2]
				if m == nil or W == nil or settings[m] == nil then
					return callback(...)
				end
			end)
			task.delay(5, function()
				if options ~= nil then
					options.antilag.particles = hideParticles
					saveFile()
				end
			end)
		end
	end, options.antilag.particles)
	antiLagFolder.AddSwitch("Hide Flowers", function(hideFlowers)
		if hideFlowers == false then
			options.antilag.flowers = hideFlowers
			saveFile()
		else
			local flowers = game.workspace:FindFirstChild("Flowers")
			if flowers ~= nil then
				flowers:Destroy()
			end
			task.delay(5, function()
				if options ~= nil then
					options.antilag.flowers = hideFlowers
					saveFile()
				end
			end)
		end
	end, options.antilag.flowers)
	antiLagFolder.AddSwitch("Destroy Textures", function(destroyTextures)
		if destroyTextures == false then
			options.antilag.textures = destroyTextures
			saveFile()
		else
			task.delay(1, function()
				for _, descendant in ipairs(game.workspace:GetDescendants()) do
					local className = descendant.ClassName
					if className ~= "BasePart" and className ~= "Part" and className ~= "WedgePart" and className ~= "TrussPart" and className ~= "UnionOperation" and className ~= "SpawnLocation" then
						local skip = false
						if className ~= "Decal" and className ~= "Texture" then
							skip = true
						end
						if not skip and descendant.Texture ~= "rbxassetid://3581259086" then
							descendant:Destroy()
						elseif className == "ParticleEmitter" then
							if descendant.Name ~= "PuffshroomSpores" then
								descendant:Destroy()
							end
						end
					elseif descendant.CollisionGroup == "BoostBallBarrier" then
						descendant:Destroy()
					else
						descendant.Material = Enum.Material.Plastic
						descendant.Reflectance = 0
					end
				end
				task.wait(5)
				if options ~= nil then
					options.antilag.textures = destroyTextures
					saveFile()
				end
			end)
		end
	end, options.antilag.textures)
	antiLagFolder.AddSwitch("Destroy Decorations", function(destroyDecorations)
		if destroyDecorations == false then
			options.antilag.decorations = destroyDecorations
			saveFile()
		else
			pcall(function()
				local amulets = game.workspace:FindFirstChild("Amulets")
				if amulets ~= nil then
					amulets:Destroy()
				end
				local shellAmulets = game.workspace:FindFirstChild("Shell Amulets")
				if shellAmulets ~= nil then
					shellAmulets:Destroy()
				end
				local stickbugAmulets = game.workspace:FindFirstChild("Stickbug Amulets")
				if stickbugAmulets ~= nil then
					stickbugAmulets:Destroy()
				end
				local ballArrowFolder = game.workspace:FindFirstChild("BallArrowFolder")
				if ballArrowFolder ~= nil then
					ballArrowFolder:Destroy()
				end
				local boostBalls = game.workspace:FindFirstChild("BoostBalls")
				if boostBalls ~= nil then
					boostBalls:Destroy()
				end
				local campsite = game.workspace:FindFirstChild("Campsite")
				if campsite ~= nil then
					campsite:Destroy()
				end
				local classicMinigame = game.workspace:FindFirstChild("ClassicMinigame")
				if classicMinigame ~= nil then
					classicMinigame:Destroy()
				end
				local cubs = game.workspace:FindFirstChild("Cubs")
				if cubs ~= nil then
					cubs:Destroy()
				end
				local faces = game.workspace:FindFirstChild("Faces")
				if faces ~= nil then
					faces:Destroy()
				end
				local windShrineModel = game.workspace:FindFirstChild("Wind Shrine Model")
				if windShrineModel ~= nil then
					windShrineModel:Destroy()
				end
				local monsterSpawners = game.workspace:FindFirstChild("MonsterSpawners")
				if monsterSpawners ~= nil then
					monsterSpawners:Destroy()
				end
				local roboBearBooth = game.workspace:FindFirstChild("RoboBearBooth")
				if roboBearBooth ~= nil then
					roboBearBooth:Destroy()
				end
				local badgeGuild = game.workspace:FindFirstChild("Badge Guild")
				if badgeGuild ~= nil then
					badgeGuild:Destroy()
				end
				local fieldDecos = game.workspace:FindFirstChild("FieldDecos")
				if fieldDecos ~= nil then
					fieldDecos:Destroy()
				end
				local platforms = game.workspace:FindFirstChild("Platforms")
				if platforms ~= nil then
					platforms:Destroy()
				end
				local planters = game.workspace:FindFirstChild("Planters")
				if planters ~= nil then
					planters:Destroy()
				end
				local gummyBox = game.workspace:FindFirstChild("GummyBox")
				if gummyBox ~= nil then
					gummyBox:Destroy()
				end
				local cave = game.workspace:FindFirstChild("Cave")
				if cave ~= nil then
					cave:Destroy()
				end
				local gates = game.workspace:FindFirstChild("Gates")
				if gates ~= nil then
					gates:Destroy()
				end
				local frame = game.workspace:FindFirstChild("Frame")
				if frame ~= nil then
					frame:Destroy()
				end
				local frogs = game.workspace:FindFirstChild("Frogs")
				if frogs ~= nil then
					frogs:Destroy()
				end
				local playerFlames = game.workspace:FindFirstChild("PlayerFlames")
				if playerFlames ~= nil then
					playerFlames:Destroy()
				end
				local bearShop1 = game.workspace:FindFirstChild("BearShop1")
				if bearShop1 ~= nil then
					bearShop1:Destroy()
				end
				local goo = game.workspace:FindFirstChild("Goo")
				if goo ~= nil then
					goo:Destroy()
				end
				local paths = game.workspace:FindFirstChild("Paths")
				if paths ~= nil then
					paths:Destroy()
				end
				local invisibleWalls = game.workspace:FindFirstChild("Invisible Walls")
				if invisibleWalls ~= nil then
					invisibleWalls:Destroy()
				end
				local leaderboards = game.workspace:FindFirstChild("Leaderboards")
				if leaderboards ~= nil then
					leaderboards:Destroy()
				end
				local territories = game.workspace:FindFirstChild("Territories")
				if territories ~= nil then
					territories:Destroy()
				end
				local theGamesEvent = game.workspace:FindFirstChild("TheGamesEvent")
				if theGamesEvent ~= nil then
					theGamesEvent:Destroy()
				end
				local theGamesWideBanners = game.workspace:FindFirstChild("TheGames_WideBanners")
				if theGamesWideBanners ~= nil then
					theGamesWideBanners:Destroy()
				end
				local decorations = game.workspace:FindFirstChild("Decorations")
				if decorations ~= nil then
					decorations:Destroy()
				end
				local beeBearHive = game.workspace:FindFirstChild("Bee Bear Hive")
				if beeBearHive ~= nil then
					beeBearHive:Destroy()
				end
				local noobBear = game.workspace:FindFirstChild("Noob Bear")
				if noobBear ~= nil then
					noobBear:Destroy()
				end
				local onettNPC = game.workspace:FindFirstChild("OnettNPC")
				if onettNPC ~= nil then
					onettNPC:Destroy()
				end
				local proBear = game.workspace:FindFirstChild("Pro Bear")
				if proBear ~= nil then
					proBear:Destroy()
				end
				local topBear = game.workspace:FindFirstChild("Top Bear")
				if topBear ~= nil then
					topBear:Destroy()
				end
				local buckoAtHQ = game.workspace:FindFirstChild("BuckoAtHQ")
				if buckoAtHQ ~= nil then
					buckoAtHQ:Destroy()
				end
				local rileyAtHQ = game.workspace:FindFirstChild("RileyAtHQ")
				if rileyAtHQ ~= nil then
					rileyAtHQ:Destroy()
				end
				local honey = game.workspace:FindFirstChild("Honey")
				if honey ~= nil then
					honey:Destroy()
				end
				local lion = game.workspace:FindFirstChild("Lion")
				if lion ~= nil then
					lion:Destroy()
				end
				local shops = game.workspace:FindFirstChild("Shops")
				if shops ~= nil then
					shops:Destroy()
				end
				local map = game.workspace:FindFirstChild("Map")
				if map ~= nil then
					map:Destroy()
				end
				local hiveDeco = game.workspace:FindFirstChild("HiveDeco")
				if hiveDeco ~= nil then
					hiveDeco:Destroy()
				end
				local hivePlatforms = game.workspace:FindFirstChild("HivePlatforms")
				if hivePlatforms ~= nil then
					hivePlatforms:Destroy()
				end
				local honeycombs = game.workspace:FindFirstChild("Honeycombs")
				if honeycombs ~= nil then
					honeycombs:Destroy()
				end
				for _, child in ipairs(game.workspace:GetChildren()) do
					if child.ClassName == "Part" and child.CollisionGroup == "BoostBallBarrier" then
						child:Destroy()
					end
				end
			end)
			task.delay(5, function()
				if options ~= nil then
					options.antilag.decorations = destroyDecorations
					saveFile()
				end
			end)
		end
	end, options.antilag.decorations)
	antiLagFolder.AddSwitch("Disable 3D Rendering", function(disable3dRendering)
		options.antilag.norender = disable3dRendering
		saveFile()
		call(RunService.Set3dRenderingEnabled, RunService, not disable3dRendering)
	end, options.antilag.norender)
	antiLagFolder.AddSwitch("Hide Other Players", function(hideOtherPlayers)
		if hideOtherPlayers == false then
			options.antilag.players = hideOtherPlayers
			saveFile()
			module2:Cancel("antilagplayers")
		else
			for _, player in game.Players:GetPlayers() do
				if player ~= localPlayer then
					player.Character:Destroy()
				end
			end
			module2:Add("antilagplayers", game.Players.PlayerAdded:Connect(function(player)
				if player ~= localPlayer then
					module2:Add(player.Name, player.CharacterAdded:Connect(function(character)
						character:Destroy()
					end))
				end
			end))
			task.delay(5, function()
				if options ~= nil then
					options.antilag.players = hideOtherPlayers
					saveFile()
				end
			end)
		end
	end, options.antilag.players)
	antiLagFolder.AddSwitch("Hide BSS UI", function(hideBssUi)
		options.antilag.bssui = hideBssUi
		saveFile()
		localPlayer.PlayerGui.ScreenGui.Enabled = not hideBssUi
	end, options.antilag.bssui)
	antiLagFolder.AddSwitch("Anti Lag", function(antiLag)
		if antiLag == false then
			options.antilag.main = antiLag
			saveFile()
			module2:Cancel("antilaglighting")
		else
			settings().Rendering.QualityLevel = "Level01"
			game.workspace.Terrain.WaterWaveSize = 0
			game.workspace.Terrain.WaterWaveSpeed = 0
			game.workspace.Terrain.WaterReflectance = 0
			game.workspace.Terrain.WaterTransparency = 0
			Lighting.GlobalShadows = false
			Lighting.FogEnd = math.huge
			Lighting.FogStart = math.huge
			Lighting.Brightness = 0
			module2:Add("antilaglighting", Lighting.Changed:Connect(function()
				Lighting.GlobalShadows = false
				Lighting.FogEnd = math.huge
				Lighting.FogStart = math.huge
				Lighting.Brightness = 0
			end))
			task.delay(5, function()
				if options ~= nil then
					options.antilag.main = antiLag
					saveFile()
				end
			end)
		end
	end, options.antilag.main)
	antiLagFolder.Toggle(true, true)
end
returnd, options.antilag.main)
	antiLagFolder.Toggle(true, true)
end
return
