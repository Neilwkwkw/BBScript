local OrionLib
do
	local url = 'https://raw.githubusercontent.com/shlexware/Orion/main/source'
	local ok, result = pcall(function()
		return loadstring(game:HttpGet(url))()
	end)
	if ok and result then
		OrionLib = result
	else
		local Players = game:GetService("Players")
		local RunService = game:GetService("RunService")

		local function safeParent(gui)
			local ok, err = pcall(function()
				if RunService:IsClient() then
					local success = pcall(function()
						gui.Parent = game:GetService("CoreGui")
					end)
					if not success then
						local pl = Players.LocalPlayer
						if pl then
							gui.Parent = pl:WaitForChild("PlayerGui")
						end
					end
				else
					gui.Parent = workspace
				end
			end)
			if not ok then
				warn("Failed to parent GUI: " .. tostring(err))
			end
		end

		local function makeWindowInstance(opts)
			local screenGui = Instance.new("ScreenGui")
			screenGui.Name = opts.Name or "BlatantGUI"
			screenGui.ResetOnSpawn = false
			safeParent(screenGui)

			local mainFrame = Instance.new("Frame")
			mainFrame.Name = "MainFrame"
			mainFrame.Size = UDim2.new(0, 420, 0, 360)
			mainFrame.Position = UDim2.new(0.05, 0, 0.2, 0)
			mainFrame.BackgroundColor3 = Color3.fromRGB(20, 24, 34)
			mainFrame.BorderSizePixel = 0
			mainFrame.ClipsDescendants = true
			mainFrame.Parent = screenGui

			local mainCorner = Instance.new("UICorner")
			mainCorner.CornerRadius = UDim.new(0, 18)
			mainCorner.Parent = mainFrame

			local mainStroke = Instance.new("UIStroke")
			mainStroke.Thickness = 1
			mainStroke.Color = Color3.fromRGB(60, 70, 90)
			mainStroke.Parent = mainFrame

			local titleBar = Instance.new("Frame")
			titleBar.Name = "TitleBar"
			titleBar.Size = UDim2.new(1, 0, 0, 40)
			titleBar.BackgroundColor3 = Color3.fromRGB(11, 13, 20)
			titleBar.BorderSizePixel = 0
			titleBar.Parent = mainFrame

			local titleLabel = Instance.new("TextLabel")
			titleLabel.Name = "TitleLabel"
			titleLabel.Size = UDim2.new(0.5, -16, 1, 0)
			titleLabel.Position = UDim2.new(0, 16, 0, 0)
			titleLabel.BackgroundTransparency = 1
			titleLabel.Text = opts.Name or "Blatant"
			titleLabel.TextColor3 = Color3.fromRGB(230, 240, 255)
			titleLabel.TextScaled = true
			titleLabel.Font = Enum.Font.GothamSemibold
			titleLabel.TextXAlignment = Enum.TextXAlignment.Left
			titleLabel.Parent = titleBar

			local function createHeaderButton(symbol)
				local btn = Instance.new("TextButton")
				btn.Size = UDim2.new(0, 34, 0, 28)
				btn.BackgroundColor3 = Color3.fromRGB(35, 42, 58)
				btn.BorderSizePixel = 0
				btn.Text = symbol
				btn.TextColor3 = Color3.fromRGB(210, 220, 255)
				btn.Font = Enum.Font.GothamSemibold
				btn.TextSize = 18
				btn.Parent = titleBar

				local btnCorner = Instance.new("UICorner")
				btnCorner.CornerRadius = UDim.new(0, 10)
				btnCorner.Parent = btn
				return btn
			end

			local minButton = createHeaderButton("—")
			minButton.Position = UDim2.new(1, -86, 0, 6)

			local maxButton = createHeaderButton("▢")
			maxButton.Position = UDim2.new(1, -46, 0, 6)

			local bodyFrame = Instance.new("Frame")
			bodyFrame.Name = "Body"
			bodyFrame.Position = UDim2.new(0, 0, 0, 40)
			bodyFrame.Size = UDim2.new(1, 0, 1, -40)
			bodyFrame.BackgroundTransparency = 1
			bodyFrame.Parent = mainFrame

			local scroll = Instance.new("ScrollingFrame")
			scroll.Name = "ContentScroll"
			scroll.Size = UDim2.new(1, 0, 1, 0)
			scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
			scroll.ScrollBarThickness = 10
			scroll.BackgroundTransparency = 1
			scroll.BorderSizePixel = 0
			scroll.Parent = bodyFrame

			local scrollPadding = Instance.new("UIPadding")
			scrollPadding.PaddingTop = UDim.new(0, 12)
			scrollPadding.PaddingLeft = UDim.new(0, 16)
			scrollPadding.PaddingRight = UDim.new(0, 16)
			scrollPadding.PaddingBottom = UDim.new(0, 12)
			scrollPadding.Parent = scroll

			local listLayout = Instance.new("UIListLayout")
			listLayout.SortOrder = Enum.SortOrder.LayoutOrder
			listLayout.Padding = UDim.new(0, 14)
			listLayout.Parent = scroll

			listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				scroll.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 24)
			end)

			local normalState = { Size = mainFrame.Size, Position = mainFrame.Position }
			local maximized = false

			minButton.MouseButton1Click:Connect(function()
				bodyFrame.Visible = not bodyFrame.Visible
				if bodyFrame.Visible then
					minButton.Text = "—"
				else
					minButton.Text = "+"
				end
			end)

			maxButton.MouseButton1Click:Connect(function()
				if maximized then
					mainFrame.Size = normalState.Size
					mainFrame.Position = normalState.Position
					maxButton.Text = "▢"
				else
					normalState.Size = mainFrame.Size
					normalState.Position = mainFrame.Position
					mainFrame.Position = UDim2.new(0.02, 0, 0.06, 0)
					mainFrame.Size = UDim2.new(0.96, 0, 0.88, 0)
					maxButton.Text = "❐"
				end
				maximized = not maximized
			end)

			local Window = {}
			function Window:MakeTab(tabInfo)
				local tabFrame = Instance.new("Frame")
				 tabFrame.Name = (tabInfo and tabInfo.Name) or "Tab"
				 tabFrame.Size = UDim2.new(1, 0, 0, 0)
				 tabFrame.BackgroundTransparency = 1
				 tabFrame.AutomaticSize = Enum.AutomaticSize.Y
				 tabFrame.Parent = scroll

				 local content = Instance.new("Frame")
				 content.Name = "TabContent"
				 content.Size = UDim2.new(1, 0, 0, 0)
				 content.BackgroundTransparency = 1
				 content.AutomaticSize = Enum.AutomaticSize.Y
				 content.Parent = tabFrame

				 local layout = Instance.new("UIListLayout")
				 layout.SortOrder = Enum.SortOrder.LayoutOrder
				 layout.Padding = UDim.new(0, 10)
				 layout.Parent = content

				 local Tab = {}
				 function Tab:AddSection(section)
					 local sectionFrame = Instance.new("Frame")
					 sectionFrame.Size = UDim2.new(1, 0, 0, 28)
					 sectionFrame.BackgroundTransparency = 1
					 sectionFrame.Parent = content

					 local lbl = Instance.new("TextLabel")
					 lbl.Size = UDim2.new(1, 0, 1, 0)
					 lbl.BackgroundTransparency = 1
					 lbl.Text = section and section.Name or "Section"
					 lbl.TextColor3 = Color3.fromRGB(235, 240, 255)
					 lbl.TextScaled = true
					 lbl.Font = Enum.Font.GothamSemibold
					 lbl.TextXAlignment = Enum.TextXAlignment.Left
					 lbl.Parent = sectionFrame
				 end

				 local function createControlFrame(height)
					 local frame = Instance.new("Frame")
					 frame.Size = UDim2.new(1, 0, 0, height or 42)
					 frame.BackgroundColor3 = Color3.fromRGB(28, 34, 46)
					 frame.BorderSizePixel = 0
					 frame.Parent = content

					 local corner = Instance.new("UICorner")
					 corner.CornerRadius = UDim.new(0, 10)
					 corner.Parent = frame

					 local padding = Instance.new("UIPadding")
					 padding.PaddingTop = UDim.new(0, 10)
					 padding.PaddingBottom = UDim.new(0, 10)
					 padding.PaddingLeft = UDim.new(0, 14)
					 padding.PaddingRight = UDim.new(0, 14)
					 padding.Parent = frame

					 return frame
				 end

				 function Tab:AddToggle(opts)
					 local frame = createControlFrame(42)
					 local label = Instance.new("TextLabel")
					 label.Size = UDim2.new(0.7, 0, 1, 0)
					 label.BackgroundTransparency = 1
					 label.Text = (opts and opts.Name) or "Toggle"
					 label.TextColor3 = Color3.fromRGB(235, 240, 255)
					 label.TextScaled = true
					 label.TextXAlignment = Enum.TextXAlignment.Left
					 label.Parent = frame

					 local toggle = Instance.new("TextButton")
					 toggle.Size = UDim2.new(0.28, 0, 0.7, 0)
					 toggle.Position = UDim2.new(0.72, 0, 0.15, 0)
					 toggle.BackgroundColor3 = Color3.fromRGB(75, 84, 102)
					 toggle.TextColor3 = Color3.fromRGB(255,255,255)
					 toggle.Font = Enum.Font.GothamBold
					 toggle.TextScaled = true
					 toggle.Text = "OFF"
					 toggle.Parent = frame

					 local state = opts.Default or false
					 local function updateState()
						 if state then
							 toggle.Text = "ON"
							 toggle.BackgroundColor3 = Color3.fromRGB(92, 179, 255)
						 else
							 toggle.Text = "OFF"
							 toggle.BackgroundColor3 = Color3.fromRGB(75, 84, 102)
						 end
					 end
					 updateState()

					 toggle.MouseButton1Click:Connect(function()
						 state = not state
						 updateState()
						 if opts and opts.Callback then pcall(opts.Callback, state) end
					 end)
				 end

				 function Tab:AddSlider(opts)
					 local frame = createControlFrame(64)
					 local label = Instance.new("TextLabel")
					 label.Size = UDim2.new(1, 0, 0, 18)
					 label.BackgroundTransparency = 1
					 label.Text = (opts and opts.Name or "Slider") .. ": " .. tostring(opts.Default or 0)
					 label.TextColor3 = Color3.fromRGB(235, 240, 255)
					 label.TextScaled = true
					 label.TextXAlignment = Enum.TextXAlignment.Left
					 label.Parent = frame

					 local input = Instance.new("TextBox")
					 input.Size = UDim2.new(0.4, 0, 0, 28)
					 input.Position = UDim2.new(0, 0, 0, 26)
					 input.BackgroundColor3 = Color3.fromRGB(16, 20, 30)
					 input.TextColor3 = Color3.fromRGB(235,240,255)
					 input.Text = tostring(opts.Default or 0)
					 input.Font = Enum.Font.Gotham
					 input.TextSize = 14
					 input.Parent = frame

					 input.FocusLost:Connect(function()
						 local value = tonumber(input.Text) or (opts.Default or 0)
						 value = math.clamp(value, opts.Min or 0, opts.Max or 100)
						 label.Text = (opts and opts.Name or "Slider") .. ": " .. tostring(value)
						 input.Text = tostring(value)
						 if opts and opts.Callback then pcall(opts.Callback, value) end
					 end)
				 end

				 function Tab:AddDropdown(opts)
					 local frame = createControlFrame(42)
					 local label = Instance.new("TextLabel")
					 label.Size = UDim2.new(0.46, 0, 1, 0)
					 label.BackgroundTransparency = 1
					 label.Text = (opts and opts.Name or "Dropdown") .. ":"
					 label.TextColor3 = Color3.fromRGB(235, 240, 255)
					 label.TextScaled = true
					 label.TextXAlignment = Enum.TextXAlignment.Left
					 label.Parent = frame

					 local button = Instance.new("TextButton")
					 button.Size = UDim2.new(0.52, 0, 0.7, 0)
					 button.Position = UDim2.new(0.48, 0, 0.15, 0)
					 button.BackgroundColor3 = Color3.fromRGB(35, 42, 58)
					 button.TextColor3 = Color3.fromRGB(235,240,255)
					 button.Font = Enum.Font.GothamSemibold
					 button.TextSize = 14
					 local options = (opts and opts.Options) or {}
					 local idx = 1
					 if opts and opts.Default then
						 for i,v in ipairs(options) do if v == opts.Default then idx = i break end end
					 end
					 button.Text = options[idx] or ""
					 button.Parent = frame

					 button.MouseButton1Click:Connect(function()
						 idx = idx + 1
						 if idx > #options then idx = 1 end
						 button.Text = options[idx] or ""
						 if opts and opts.Callback then pcall(opts.Callback, options[idx]) end
					 end)
				 end

				 function Tab:AddBind(opts)
					 local frame = createControlFrame(42)
					 local label = Instance.new("TextLabel")
					 label.Size = UDim2.new(0.55, 0, 1, 0)
					 label.BackgroundTransparency = 1
					 label.Text = (opts and opts.Name or "Bind") .. ":"
					 label.TextColor3 = Color3.fromRGB(235, 240, 255)
					 label.TextScaled = true
					 label.TextXAlignment = Enum.TextXAlignment.Left
					 label.Parent = frame

					 local button = Instance.new("TextButton")
					 button.Size = UDim2.new(0.38, 0, 0.7, 0)
					 button.Position = UDim2.new(0.58, 0, 0.15, 0)
					 button.BackgroundColor3 = Color3.fromRGB(35, 42, 58)
					 button.TextColor3 = Color3.fromRGB(235,240,255)
					 button.Font = Enum.Font.GothamSemibold
					 button.TextSize = 14
					 button.Text = tostring((opts and opts.Default) or "None")
					 button.Parent = frame

					 button.MouseButton1Click:Connect(function()
						 if opts and opts.Callback then pcall(opts.Callback) end
					 end)
				 end

				 return Tab
			end

			function Window:Init() end
			return Window
		end

		OrionLib = {
			MakeWindow = makeWindowInstance,
			Init = function() end
		}
	end
end

local Window = OrionLib:MakeWindow({Name = "Blatant", HidePremium = false, SaveConfig = true, ConfigFolder = "BlatantConfig"})

-- Tabs
local Tab = Window:MakeTab({
	Name = "Main",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

-- BLATANT SECTION
Tab:AddSection({ Name = "Blatant" })

Tab:AddToggle({
	Name = "Auto Parry",
	Default = false,
	Callback = function(Value)
		print("Auto Parry: " .. tostring(Value))
	end    
})

Tab:AddSlider({
	Name = "Parry Accuracy",
	Min = 0,
	Max = 100,
	Default = 32,
	Increment = 1,
	Callback = function(Value)
		print("Accuracy: " .. Value)
	end    
})

Tab:AddDropdown({
	Name = "Auto Curve Direction",
	Default = "Random",
	Options = {"Random", "Left", "Right"},
	Callback = function(Value)
		print("Curve Direction: " .. Value)
	end    
})

Tab:AddToggle({
	Name = "Cooldown Protection",
	Default = true,
	Callback = function(Value)
		print("Cooldown Protection: " .. tostring(Value))
	end    
})

-- LOBBY AUTO PARRY SECTION
Tab:AddSection({ Name = "Lobby Auto Parry" })

Tab:AddToggle({
	Name = "Lobby Auto Parry",
	Default = false,
	Callback = function(Value)
		print("Lobby Auto Parry: " .. tostring(Value))
	end    
})

Tab:AddSlider({
	Name = "Lobby Parry Accuracy",
	Min = 0,
	Max = 100,
	Default = 40,
	Increment = 1,
	Callback = function(Value)
		print("Lobby Accuracy: " .. Value)
	end    
})

Tab:AddToggle({
	Name = "Lobby Random Accuracy",
	Default = false,
	Callback = function(Value)
		print("Lobby Random: " .. tostring(Value))
	end    
})

-- MANUEL SPAM SECTION
Tab:AddSection({ Name = "Manuel Spam" })

Tab:AddToggle({
	Name = "Manuel Spam",
	Default = false,
	Callback = function(Value)
		print("Manuel Spam: " .. tostring(Value))
	end    
})

Tab:AddDropdown({
	Name = "Mode",
	Default = "Remote",
	Options = {"Remote", "Click"},
	Callback = function(Value)
		print("Mode: " .. Value)
	end    
})

Tab:AddBind({
	Name = "Spam Key",
	Default = Enum.KeyCode.E,
	Hold = false,
	Callback = function()
		print("Spam Key pressed!")
	end    
})

Tab:AddToggle({
	Name = "Spam Notify",
	Default = false,
	Callback = function(Value)
		print("Notify: " .. tostring(Value))
	end    
})

Tab:AddToggle({
	Name = "Animation Fix",
	Default = true,
	Callback = function(Value)
		print("Anim Fix: " .. tostring(Value))
	end    
})

-- AUTO SPAM PARRY SECTION
Tab:AddSection({ Name = "Auto Spam Parry" })

Tab:AddToggle({
	Name = "Auto Spam Parry",
	Default = false,
	Callback = function(Value)
		print("Auto Spam Parry: " .. tostring(Value))
	end    
})

Tab:AddDropdown({
	Name = "Mode",
	Default = "Remote",
	Options = {"Remote"},
	Callback = function(Value)
		print("Auto Spam Mode: " .. Value)
	end    
})

OrionLib:Init()
