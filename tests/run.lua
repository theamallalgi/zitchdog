-- tests/run.lua: unit spec

-- usage: nvim -l tests/run.lua [filter]
-- INFO: loads every tests/spec/*_spec.lua, runs each it inside pcall, and prints `*` for a pass and `f` for a fail.
-- INFO: at the end it prints the totals and the full text of each failure. the exit code is 0 only if nothing failed
-- INFO: and at least one test ran.
-- INFO: colors are off when stdout is piped or redirected, or when NO_COLOR is set.

local root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h")
vim.opt.rtp:prepend(root)
package.path = root .. "/tests/?.lua;" .. package.path

local filter = arg[1]
local passed, failed = 0, 0
local failures = {} ---@type { label: string, message: string }[]
local scope = {} ---@type string[]

-- no color when piped, redirected, or when NO_COLOR is set
local uv = vim.uv or vim.loop
local useColor = uv.guess_handle(1) == "tty" and os.getenv("NO_COLOR") == nil

---@param code string
---@param text string
---@return string
local function paint(code, text)
	return useColor and ("\27[" .. code .. "m" .. text .. "\27[0m") or text
end

---@param text string
---@return string
local function green(text)
	return paint("32", text)
end

---@param text string
---@return string
local function red(text)
	return paint("31", text)
end

---@param text string
---@return string
local function yellow(text)
	return paint("33", text)
end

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
		io.write(green("*"))
	else
		failed = failed + 1
		io.write(red("f"))
		table.insert(failures, { label = label, message = (tostring(err):gsub("\n", "\n    ")) })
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
			io.write(red("f"))
			table.insert(failures, { label = file, message = err })
		else
			local ran, e = pcall(chunk)
			if not ran then
				failed = failed + 1
				io.write(red("f"))
				table.insert(failures, { label = file, message = tostring(e) })
			end
		end
	end
end

local total = passed + failed

if total == 0 then
	io.write(yellow("-"))
end

local passedText = passed > 0 and green(passed .. " passed (*)") or (passed .. " passed (*)")
local failedText = failed > 0 and red(failed .. " failed (f)") or (failed .. " failed (f)")
io.write("\n\n" .. passedText .. ", " .. failedText .. "\n")

for _, f in ipairs(failures) do
	io.write("\n" .. red("FAIL " .. f.label) .. "\n    " .. f.message .. "\n")
end

if total == 0 then
	io.write("\n" .. yellow("no tests ran") .. "\n")
end

os.exit((failed == 0 and total > 0) and 0 or 1)
