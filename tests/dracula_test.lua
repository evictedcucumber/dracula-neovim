vim.opt.runtimepath:prepend(vim.fn.getcwd())

local dracula = require("dracula")

local warnings = {}
vim.notify = function(message, level)
  assert(level == vim.log.levels.WARN)
  table.insert(warnings, message)
end

---@return string[] warnings raised while loading
local function load()
  warnings = {}
  vim.cmd.colorscheme("dracula")
  return warnings
end

---@param group string
local function is_set(group)
  return not vim.tbl_isempty(vim.api.nvim_get_hl(0, { name = group }))
end

local plugins = {
  mini_icons = { module = "mini.icons", group = "MiniIconsAzure" },
  mini_statusline = {
    module = "mini.statusline",
    group = "MiniStatuslineModeNormal",
  },
  harpoon = { module = "harpoon", group = "HarpoonNormal" },
  fzf_lua = { module = "fzf-lua", group = "FzfLuaNormal" },
}

local defaults = vim.api.nvim_get_hl(0, {})
assert(#load() == 0)
for group, default in pairs(defaults) do
  -- Neovim only shows these two families when debugging itself
  local internal = group == "NvimInternalError" or group:find("^RedrawDebug")
  if (default.fg or default.bg or default.sp) and not internal then
    assert(
      not vim.deep_equal(vim.api.nvim_get_hl(0, { name = group }), default),
      group .. " keeps Neovim's default colours"
    )
  end
end

assert(vim.g.colors_name == "dracula")
assert(vim.api.nvim_get_hl(0, { name = "Normal" }).bg == 0x282A36)
assert(vim.g.terminal_color_0 == "#21222C")
assert(vim.g.terminal_color_15 == "#FFFFFF")

for option, plugin in pairs(plugins) do
  assert(not is_set(plugin.group), option .. " is off by default")

  dracula.setup({ [option] = true })
  assert(vim.deep_equal(load(), {
    ("dracula: %s is enabled but %s is not installed"):format(
      option,
      plugin.module
    ),
  }))
  assert(not is_set(plugin.group), option .. " needs its plugin")

  package.preload[plugin.module] = function()
    return {}
  end
  assert(#load() == 0)
  assert(is_set(plugin.group), option .. " sets its highlights")

  dracula.setup({ [option] = false })
  load()
  assert(not is_set(plugin.group), option .. " can be turned off")
end
