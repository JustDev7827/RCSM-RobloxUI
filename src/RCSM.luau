local dependencies = script.Parent.Dependencies
local Settings = require(dependencies.Settings)
local Colors = require(dependencies.ColorList)
local Animation = require(dependencies.Animation)
local module = {}

function module.InitGui(Gui : ScreenGui)
	local Buttons = {}
	local Frames = {}
	
	for _, Element in Gui:GetDescendants() do -- Filters TextButtons and Frames into separate tables
		if Element:IsA("TextButton") then
			Buttons[Element] = Element
		elseif Element:IsA("Frame") then
			Frames[Element] = Element
		end
		
		if Element:IsA("GuiObject") then
			if (Element.Size.X.Offset ~= 0 or Element.Size.Y.Offset ~= 0) or (Element.Position.X.Offset ~= 0 or Element.Position.Y.Offset ~= 0) then
				warn(script.Parent.Name .. "-W002: Size/Position for " .. Element.Name .. " is measured in offset instead of scale which could lead to issues, please check the official RCSM github error documentary for fixes, this module depends heavily on Scale instead of Offset")
				if Element:IsA("TextButton") then
					Element.Text = Settings.ErrorText
					Element.BackgroundColor3 = Settings.ErrorColor
				elseif Element:IsA("Frame") then
					Element.BackgroundColor3 = Settings.ErrorColor
				end
			end
			
			if not Colors[Element.Name] then
				warn(script.Parent.Name .. "-W001: No colo(u)r configured for ".. Element.Name)
			else
				if Element.BackgroundColor3 ~= Settings.ErrorColor then
					Element.BackgroundColor3 = Colors[Element.Name]
				end
			end

			local UIStroke : UIStroke
			local UICorner : UICorner

			if Element:FindFirstChildOfClass("UIStroke") then
				UIStroke = Element:FindFirstChildOfClass("UIStroke")
			else
				UIStroke = Instance.new("UIStroke")
			end

			if Element:FindFirstChildOfClass("UICorner") then
				UICorner = Element:FindFirstChildOfClass("UICorner")
			else
				UICorner = Instance.new("UICorner")
			end

			UIStroke.Parent = Element
			UICorner.Parent = Element
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

			UIStroke.Thickness = Settings.UIStrokeThicknessScale
			UICorner.CornerRadius = Settings.UICornerRadiusScale
		end
	end
	
	for _, Element : TextButton in Buttons do -- Buttons Configuration
		if Element.Text ~= Settings.ErrorText then
			Element.Text = Element.Name
		end
		
		Element.AutoButtonColor = false
		Element.TextScaled = true
		
		Element.MouseEnter:Connect(function()
			Animation.InvertColors(Element, true)
			Animation.ScaleTo(Element, Settings.ButtonScaleMultiplier.MouseEnter)
		end)
		
		Element.MouseButton1Down:Connect(function()
			Animation.ScaleTo(Element, Settings.ButtonScaleMultiplier.MouseDown)
		end)
		
		Element.MouseLeave:Connect(function()
			Animation.InvertColors(Element, false)
			Animation.ResetSize(Element)
		end)
		
		Element.MouseButton1Up:Connect(function()
			Animation.ScaleTo(Element, Settings.ButtonScaleMultiplier.MouseEnter)
		end)
		
	end
	
	for _, Element: Frame in Frames do
		local HelperFrame = Element:FindFirstChild("HelperFrame")

		if HelperFrame and HelperFrame:IsA("BoolValue") and HelperFrame.Value then
			for _, Stuff in Element:GetChildren() do
				if Stuff:IsA("UIStroke") or Stuff:IsA("UICorner") then
					Stuff:Destroy()
				end
			end

			Element.BackgroundTransparency = 1
		end
	end
end

return module
