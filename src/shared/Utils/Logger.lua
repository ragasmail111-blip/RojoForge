local Logger = {}
Logger.__index = Logger

local LEVEL_PRIORITY = {
	debug = 10,
	info = 20,
	warn = 30,
	error = 40,
}

---Normalize variadic details for readable log output.
---@return string
local function formatDetails(...)
	local count = select("#", ...)
	if count == 0 then
		return ""
	end

	local values = table.create(count)

	for index = 1, count do
		values[index] = tostring(select(index, ...))
	end

	return " " .. table.concat(values, " ")
end

---Create a logger with a stable prefix.
---@param prefix string
---@param level string
---@return table
function Logger.new(prefix, level)
	local self = setmetatable({}, Logger)

	self.prefix = prefix or "RojoForge"
	self.level = level or "info"

	return self
end

---Create a child logger that inherits this logger's level.
---@param name string
---@return table
function Logger:child(name)
	return Logger.new(self.prefix .. ":" .. name, self.level)
end

---Change the minimum emitted log level.
---@param level string
function Logger:setLevel(level)
	assert(LEVEL_PRIORITY[level] ~= nil, "Unknown log level.")
	self.level = level
end

---Emit a log line when its level passes the configured threshold.
---@param level string
---@param message string
local function writeLog(self, level, message, ...)
	if LEVEL_PRIORITY[level] < LEVEL_PRIORITY[self.level] then
		return
	end

	local line = string.format(
		"[%s] [%s] %s%s",
		self.prefix,
		string.upper(level),
		tostring(message),
		formatDetails(...)
	)

	if level == "warn" or level == "error" then
		warn(line)
		return
	end

	print(line)
end

---Emit a debug log.
---@param message string
function Logger:debug(message, ...)
	writeLog(self, "debug", message, ...)
end

---Emit an info log.
---@param message string
function Logger:info(message, ...)
	writeLog(self, "info", message, ...)
end

---Emit a warning log.
---@param message string
function Logger:warn(message, ...)
	writeLog(self, "warn", message, ...)
end

---Emit an error log without throwing.
---@param message string
function Logger:error(message, ...)
	writeLog(self, "error", message, ...)
end

return Logger
