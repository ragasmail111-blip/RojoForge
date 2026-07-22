-- selene: allow(undefined_variable)

return function()
	local replicatedStorage = game:GetService("ReplicatedStorage")
	local RojoForge = require(replicatedStorage:WaitForChild("RojoForge"))
	local Janitor = RojoForge.Janitor

	describe("Janitor", function()
		it("runs function cleanup tasks", function()
			local janitor = Janitor.new()
			local cleaned = false

			janitor:add(function()
				cleaned = true
			end)

			janitor:cleanup()

			expect(cleaned).to.equal(true)
		end)

		it("replaces keyed tasks", function()
			local janitor = Janitor.new()
			local count = 0

			janitor:add(function()
				count += 1
			end, nil, "task")

			janitor:add(function()
				count += 10
			end, nil, "task")

			janitor:cleanup()

			expect(count).to.equal(11)
		end)
	end)
end
