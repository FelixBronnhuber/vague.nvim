local M = {}

M.set_highlights = function()
  local curr_internal_conf = require("vague.config.internal").current
  local c = curr_internal_conf.colors
  local is_light = (curr_internal_conf.style == "light") or (vim.o.background == "light")

  if is_light then
    -- Light Mode Terminal Colors (Inverted logic for 0/7 mostly)
    -- 0=Black, 7=White.
    -- c.fg is dark in light mode. c.line is light in light mode.
    
    vim.g.terminal_color_0 = c.fg -- Black (Dark)
    vim.g.terminal_color_1 = c.error -- Red
    vim.g.terminal_color_2 = c.plus -- Green
    vim.g.terminal_color_3 = c.warning -- Yellow
    vim.g.terminal_color_4 = c.keyword -- Blue
    vim.g.terminal_color_5 = c.parameter -- Purple
    vim.g.terminal_color_6 = c.constant -- Cyan
    vim.g.terminal_color_7 = c.line -- White (Light)

    -- Bright variants (8-15)
    -- Using normal colors for now as they are legible.
    vim.g.terminal_color_8 = c.comment
    vim.g.terminal_color_9 = c.error
    vim.g.terminal_color_10 = c.plus
    vim.g.terminal_color_11 = c.warning
    vim.g.terminal_color_12 = c.keyword
    vim.g.terminal_color_13 = c.parameter
    vim.g.terminal_color_14 = c.constant
    vim.g.terminal_color_15 = c.line

  else
    -- Dark Mode
    vim.g.terminal_color_0 = c.line -- black
    vim.g.terminal_color_1 = c.error -- red
    vim.g.terminal_color_2 = c.plus -- green
    vim.g.terminal_color_3 = c.warning -- yellow
    vim.g.terminal_color_4 = c.keyword -- blue
    vim.g.terminal_color_5 = c.parameter -- purple
    vim.g.terminal_color_6 = c.constant -- cyan
    vim.g.terminal_color_7 = c.fg -- white
    
    vim.g.terminal_color_8 = c.comment -- gray
    vim.g.terminal_color_9 = "#e08398" -- red
    vim.g.terminal_color_10 = "#99b782" -- green
    vim.g.terminal_color_11 = "#f5cb96" -- yellow
    vim.g.terminal_color_12 = "#8ba9c1" -- blue
    vim.g.terminal_color_13 = "#c9b1ca" -- purple
    vim.g.terminal_color_14 = "#bebeda" -- cyan
    vim.g.terminal_color_15 = "#d7d7d7" -- white
  end
end
return M
