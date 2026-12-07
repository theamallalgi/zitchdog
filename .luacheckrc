std = "lua51"
globals = { "vim" }
max_line_length = false
unused_args = false

-- INFO: sample input for the visual snapshots; changing it would change the snapshots
exclude_files = { "tests/fixtures/**" }

-- INFO: defined on _G by tests/run.lua before any spec loads
files["tests/spec/**"] = { read_globals = { "describe", "it", "eq", "ok" } }
