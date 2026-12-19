local dependencies = script.Parent.Dependencies
local Settings = require(dependencies.Settings)
local Colors = require(dependencies.ColorList)
local Animation = require(dependencies.Animation)
local Overrides = require(dependencies.Overrides)
local Extras = require(dependencies.Extras)
local module = {}

local function ApplyCornerEffects(Element : GuiObject)
	local ElementOverrides = Overrides[Element.Name] or {}
	
	if not Element:FindFirstChildOfClass("UICorner") then
		local UICorner : UICorner = Instance.new("UICorner")
		UICorner.CornerRadius = ElementOverrides.CornerRadius or Settings.UICornerRadiusScale
		UICorner.Parent = Element
	end
end

local function ApplyStrokeEffects(Element : GuiObject)
	local ElementOverrides = Overrides[Element.Name] or {}
	
	if not Element:FindFirstChildOfClass("UIStroke") then
		local UIStroke : UIStroke = Instance.new("UIStroke")
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.Thickness = ElementOverrides.StrokeThickness or Settings.UIStrokeThicknessScale
		UIStroke.Parent = Element
	end
end

local function ApplyColorEffects(Element : GuiObject)	
	if not Colors[Element.Name] then
		warn(script.Name .. "-W001: No Color configured for " .. Element.Name .. ", please add a color in the color list")
	else
		Element.BackgroundColor3 = Colors[Element.Name]
	end
end

local function ApplyButtonEffects(Element : TextButton)
	local ElementOverrides = Overrides[Element.Name] or {}
	
	Element.Text = Element.Name
	Element.TextStrokeColor3 = Settings.DefaultTextStrokeColor
	Element.TextColor3 = Settings.DefaultTextColor
	Element.TextScaled = true
	Element.TextStrokeTransparency = 0
	Element.FontFace = Settings.DefaultFont

	Element.MouseEnter:Connect(function()
		Animation.ScaleTo(
			Element,
			ElementOverrides.MouseEnterScaling or Settings.ButtonScaleMultiplier.MouseEnter
		)
	end)

	Element.MouseLeave:Connect(function()
		Animation.ResetSize(Element)
	end)

	Element.MouseButton1Down:Connect(function()
		Animation.ScaleTo(
			Element,
			ElementOverrides.MouseDownScaling or Settings.ButtonScaleMultiplier.MouseDown
		)
	end)

	Element.MouseButton1Up:Connect(function()
		Animation.ResetSize(Element)
	end)
end

function module.InitGui(Gui : ScreenGui)
	
	for _,  Element in Gui:GetDescendants() do
		if Element:IsA("GuiObject") then
			
			if (Element.Size.X.Offset ~= 0 or Element.Size.Y.Offset ~= 0) or (Element.Position.X.Offset ~= 0 or Element.Position.Y.Offset ~= 0) then
				error(script.Name .. "E001: This module depend HEAVILY on scaling instead of offsets(cuz offsets suck lmao), please fix it using the AutoScale Lite plugin here: https://create.roblox.com/store/asset/1496745047/AutoScale-Lite, " .. Element.Name)
			end
			
			ApplyCornerEffects(Element)
			ApplyStrokeEffects(Element)
			ApplyColorEffects(Element)
			
			if Element:IsA("TextButton") then
				ApplyButtonEffects(Element)
			end
		end
	end
end

return module
