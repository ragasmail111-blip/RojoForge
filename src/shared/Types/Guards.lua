local Guards = {}

---Return whether value matches the requested Roblox type name.
---@param value any
---@param expectedType string
---@return boolean
function Guards.isType(value, expectedType)
	return typeof(value) == expectedType
end

---Assert that value matches the requested Roblox type name.
---@param name string
---@param value any
---@param expectedType string
---@return any
function Guards.assertType(name, value, expectedType)
	assert(typeof(value) == expectedType, string.format("%s must be %s.", name, expectedType))
	return value
end

---Assert that value is callable.
---@param name string
---@param value any
---@return function
function Guards.assertFunction(name, value)
	assert(type(value) == "function", string.format("%s must be a function.", name))
	return value
end

---Assert that value is a non-empty string.
---@param name string
---@param value any
---@return string
function Guards.assertNonEmptyString(name, value)
	assert(
		type(value) == "string" and value ~= "",
		string.format("%s must be a non-empty string.", name)
	)
	return value
end

return Guards
