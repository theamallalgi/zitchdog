-- tests/run.lua
-- usage: nvim -l tests/run.lua [filter]

local root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h")
vim.opt.rtp:prepend(root)
package.path = root .. "/tests/?.lua;" .. package.path

local filter = arg[1]
local passed, failed = 0, 0
local failures = {} ---@type string[]
local scope = {} ---@type string[]

---@param name string
---@param fn fun()
function _G.describe(name, fn)
	table.insert(scope, name)
	fn()
	table.remove(scope)
end

---@param name string
---@param fn fun()
function _G.it(name, fn)
	local label = table.concat(scope, " > ") .. " > " .. name
	local ok, err = pcall(fn)
	if ok then
		passed = passed + 1
		io.write(".")
	else
		failed = failed + 1
		io.write("F")
		table.insert(failures, label .. "\n    " .. tostring(err):gsub("\n", "\n    "))
	end
end

---@param actual any
---@param expected any
---@param msg string?
function _G.eq(actual, expected, msg)
	if not vim.deep_equal(actual, expected) then
		error(
			(msg and (msg .. "\n") or "")
				.. "expected: "
				.. vim.inspect(expected)
				.. "\n  actual: "
				.. vim.inspect(actual),
			2
		)
	end
end

---@param cond any
---@param msg string?
function _G.ok(cond, msg)
	if not cond then
		error(msg or "expected a truthy value", 2)
	end
end

local specs = vim.fn.glob(root .. "/tests/spec/*_spec.lua", false, true)
for _, file in ipairs(specs) do
	if not filter or file:find(filter, 1, true) then
		local chunk, err = loadfile(file)
		if not chunk then
			failed = failed + 1
			table.insert(failures, file .. "\n    " .. err)
		else
			local ran, e = pcall(chunk)
			if not ran then
				failed = failed + 1
				table.insert(failures, file .. "\n    " .. tostring(e))
			end
		end
	end
end

print(("\n\n%d passed, %d failed"):format(passed, failed))
for _, f in ipairs(failures) do
	print("\nFAIL " .. f)
end
os.exit(failed == 0 and 0 or 1)
