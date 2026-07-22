local Configuration = {
	remoteFolderName = "RojoForgeRemotes",
	logLevel = "info",

	dataStore = {
		name = "RojoForgeData",
		retries = 3,
		retryDelay = 1,
	},

	featureFlags = {
		enableExampleMessages = true,
	},
}

---Copy nested configuration values so callers can safely override defaults.
---@param value table
---@return table
local function copyTable(value)
	local result = {}

	for key, entry in pairs(value) do
		if type(entry) == "table" then
			result[key] = copyTable(entry)
			continue
		end

		result[key] = entry
	end

	return result
end

---Merge overrides into a copy of the default configuration.
---@param overrides table
---@return table
function Configuration.merge(overrides)
	local result = copyTable(Configuration)

	for key, value in pairs(overrides or {}) do
		if type(value) == "table" and type(result[key]) == "table" then
			for nestedKey, nestedValue in pairs(value) do
				result[key][nestedKey] = nestedValue
			end

			continue
		end

		result[key] = value
	end

	return result
end

return Configuration
