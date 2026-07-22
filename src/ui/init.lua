local UI = {}

UI.theme = {
	background = Color3.fromRGB(18, 20, 24),
	surface = Color3.fromRGB(32, 36, 42),
	accent = Color3.fromRGB(0, 170, 255),
	text = Color3.fromRGB(245, 247, 250),
	mutedText = Color3.fromRGB(170, 178, 188),
}

---Return a copy of the default theme with optional overrides.
---@param overrides table
---@return table
function UI.getTheme(overrides)
	local theme = table.clone(UI.theme)

	for key, value in pairs(overrides or {}) do
		theme[key] = value
	end

	return theme
end

return UI
