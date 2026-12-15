---@module 'snacks'

---@module 'fff_snacks'

---@alias fff_snacks.GrepMode "plain" | "regex" | "fuzzy"

---@class fff_snacks.GrepConfig: snacks.picker.Config
---@field grep_mode? fff_snacks.GrepMode[]
---@field classify_definitions? boolean|string `true`/`false`, or one of fff's modes, e.g. `"definition_only"`
---@field _is_grep_mode_plain? boolean
---@field _is_grep_mode_regex? boolean
---@field _is_grep_mode_fuzzy? boolean
---@field page_size? integer

---@class fff_snacks.GrepPicker: snacks.Picker
---@field opts fff_snacks.GrepConfig

local config = require "fff-snacks.config"

local M = {}

--- The sources' options. Same table as the config, so it includes the options from `setup()`.
M.sources = config.get_config()

local registered = false

--- Register the sources in snacks' picker config, so they also work with
--- `Snacks.picker.pick("FFFfiles")` and show up in `Snacks.picker.pickers()`.
local function register()
  if registered then
    return
  end
  registered = true
  local picker_config = require("snacks").config.picker
  -- `picker.sources` only exists if the user configured some sources themselves
  picker_config.sources = picker_config.sources or {}
  for name, source_opts in pairs(config.get_config()) do
    picker_config.sources[name] = source_opts
  end
end

---@param opts? fff_snacks.Config
function M.setup(opts)
  config.setup(opts)
  registered = false
  register()
end

---@param source string
---@param opts? snacks.picker.Config
local function pick(source, opts)
  -- works even if `setup()` was never called
  register()
  return require("snacks").picker.pick(vim.tbl_extend("force", {}, opts or {}, { source = source }))
end

---@param opts? snacks.picker.Config
function M.find_files(opts)
  return pick("FFFfiles", opts)
end

---@param opts? fff_snacks.GrepConfig
function M.live_grep(opts)
  return pick("FFFgrep", opts)
end

return M
