local module = {}

local defaultsizes = {}
local groups = {}
local defaulttextcolors = {}
local defaultbackgroundcolors = {}
local ts = game:GetService("TweenService")

local defaultduration = 0.2
local defaulteasingstyle = Enum.EasingStyle.Cubic
local defaulteasingdirection = Enum.EasingDirection.Out

local function getdefaultsize(element)
	if not defaultsizes[element] then
		defaultsizes[element] = element.Size
	end
	
	return defaultsizes[element]
end

function module.ScaleTo(element, scalefactor : UDim2, duration :number?, easingstyle :Enum.EasingStyle?, easingdirection :Enum.EasingDirection?)
	local tweeninfo = TweenInfo.new(
		duration or defaultduration,
		easingstyle or defaulteasingstyle,
		easingdirection or defaulteasingdirection
	)
	
	local defaultelementsize = getdefaultsize(element)
	local newelementsize = UDim2.new(
		defaultelementsize.X.Scale * scalefactor.X.Scale, 0,
		defaultelementsize.Y.Scale * scalefactor.Y.Scale, 0
	)
	local goal = {
		Size = newelementsize
	}
	local tween = ts:Create(
		element,
		tweeninfo,
		goal
	)
	tween:Play()
end

function module.ResetSize(element, duration :number?, easingstyle :Enum.EasingStyle?, easingdirection :Enum.EasingDirection?)
	local tweeinfo = TweenInfo.new(
		duration or defaultduration,
		easingstyle or defaulteasingstyle,
		easingdirection or defaulteasingdirection
	)
	local defaultelementsize = getdefaultsize(element)
	local goal = {
		Size = defaultelementsize
	}
	local tween = ts:Create(
		element,
		tweeinfo,
		goal
	)
	tween:Play()
end

function module.InvertColors(element :TextButton,invertbool :boolean, duration :number?, easingstyle :Enum.EasingStyle?, easingdirection :Enum.EasingDirection?)
	local tweeninfo = TweenInfo.new(
		duration or defaultduration,
		easingstyle or defaulteasingstyle,
		easingdirection or defaulteasingdirection
	)
	local BGColor3 = element.BackgroundColor3
	local TColor3 = element.TextColor3
	if not defaulttextcolors[element] then
		defaulttextcolors[element] = TColor3
	end
	if not defaultbackgroundcolors[element] then
		defaultbackgroundcolors[element] = BGColor3
	end
	
	local goal
	
	if invertbool then
		goal = {
			TextColor3 = defaultbackgroundcolors[element],
			BackgroundColor3 = defaulttextcolors[element]
		}
		local tween = ts:Create(
			element,
			tweeninfo,
			goal
		)
		tween:Play()
	else
		goal = {
			TextColor3 = defaulttextcolors[element],
			BackgroundColor3 = defaultbackgroundcolors[element]
		}
		local tween = ts:Create(
			element,
			tweeninfo,
			goal
		)
		tween:Play()
	end
end

return module
