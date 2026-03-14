local M = {}

local palettes = {
  dark = {
    bg = "#141415",
    inactiveBg = "#1c1c24",
    fg = "#cdcdcd",
    floatBorder = "#878787",
    line = "#252530",
    comment = "#606079",
    builtin = "#b4d4cf",
    func = "#c48282",
    string = "#e8b589",
    number = "#e0a363",
    property = "#c3c3d5",
    constant = "#aeaed1",
    parameter = "#bb9dbd",
    visual = "#333738",
    error = "#d8647e",
    warning = "#f3be7c",
    hint = "#7e98e8",
    operator = "#90a0b5",
    keyword = "#6e94b2",
    type = "#9bb4bc",
    search = "#405065",
    plus = "#7fa563",
    delta = "#f3be7c",
  },
  light = {
    bg = "#f0f0f2",
    inactiveBg = "#e6e6e8",
    fg = "#505058",
    floatBorder = "#a0a0a0",
    line = "#d8d8e0",
    comment = "#8a8a9e",
    builtin = "#5a847e",
    func = "#a85252",
    string = "#a87549",
    number = "#b07333",
    property = "#636375",
    constant = "#6e6e91",
    parameter = "#7b5d7d",
    visual = "#d0d0d8",
    error = "#c8445e",
    warning = "#c38e4c",
    hint = "#4e68b8",
    operator = "#506075",
    keyword = "#3e6482",
    type = "#5b747c",
    search = "#c0d0e5",
    plus = "#4f7533",
    delta = "#c38e4c",
  },
}

---@class VagueColorscheme.InternalConfig
local DEFAULT_SETTINGS = {

  ---@type boolean
  transparent = false,
  ---@type boolean
  bold = true,
  ---@type boolean
  italic = true,
  ---@type string
  style = nil,

  ---@param highlights table<string, vim.api.keyset.highlight>
  ---@param colors VagueColorscheme.InternalConfig.colors
  on_highlights = function(highlights, colors) end,

  ---@class VagueColorscheme.InternalConfig.colors
  colors = vim.deepcopy(palettes.dark),
}

M._DEFAULT_SETTINGS = DEFAULT_SETTINGS
M.current = M._DEFAULT_SETTINGS
M.palettes = palettes
M._user_opts = nil

local opts = type(vim.g.vague_colorscheme) == "function" and vim.g.vague_colorscheme() or vim.g.vague_colorscheme or {}

---@param user_opts VagueColorscheme.Config
M.set = function(user_opts)
  if user_opts then
    M._user_opts = user_opts
  end
  local final_opts = M._user_opts or opts

  -- Determine style
  local style = final_opts.style
  if not style then
    if vim.o.background == "light" then
      style = "light"
    else
      style = "dark"
    end
  end
  style = style or "dark"

  -- Start with defaults
  local config = vim.deepcopy(DEFAULT_SETTINGS)
  -- Set base colors based on style
  if palettes[style] then
    config.colors = vim.deepcopy(palettes[style])
    config.style = style
  end

  M.current = vim.tbl_deep_extend("force", config, final_opts)
end

return M
