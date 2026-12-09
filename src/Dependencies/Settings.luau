local module = {
	ButtonScaleMultiplier = {
		MouseEnter = UDim2.fromScale(2, 1),
		MouseDown =  UDim2.fromScale(0.5, 1)
	},
	UIStrokeThicknessScale = 2,
	UICornerRadiusScale = UDim.new(0.1, 0) ,
	UIListLayoutPadding = UDim.new(0.02, 0),
	
	DefaultFont = Font.new(
		"rbxasset://fonts/families/Balthazar.json",
		Enum.FontWeight.Regular,
		Enum.FontStyle.Normal
	),
	
	DefaultTextStrokeColor = Color3.fromHex("000000"),
	DefaultTextColor = Color3.fromHex("FFFFFF"),
	
	ErrorColor = Color3.fromHex("B3C2F2"),
	ErrorText = "look at the output and fix dis shi gang"
}

return module
