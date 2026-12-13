local function apply_matugen()
  local ok, c = pcall(dofile, vim.fn.expand("~/.cache/matugen/nvim-colors.lua"))
  if not ok or type(c) ~= "table" then
    c = {
      bg = "#141218", bg_alt = "#1d1b20", bg_high = "#2b2930",
      fg = "#e6e0e9", fg_muted = "#cac4d0", border = "#49454f",
      primary = "#d0bcff", on_primary = "#381e72", primary_container = "#4f378b",
      secondary = "#ccc2dc", tertiary = "#efb8c8", error = "#f2b8b5",
    }
  end

  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
  vim.o.background = "dark"
  vim.g.colors_name = "matugen"

  local hl = function(group, opts) vim.api.nvim_set_hl(0, group, opts) end

  -- Core UI & Chrome
  hl("Normal",       { fg = c.fg, bg = c.bg })
  hl("NormalFloat",  { fg = c.fg, bg = c.bg_alt })
  hl("FloatBorder",  { fg = c.border, bg = c.bg_alt })
  hl("CursorLine",   { bg = c.bg_alt })
  hl("CursorLineNr", { fg = c.primary, bold = true })
  hl("LineNr",       { fg = c.fg_muted })
  hl("Visual",       { bg = c.primary_container })
  hl("StatusLine",   { fg = c.fg, bg = c.bg_high })
  hl("StatusLineNC", { fg = c.fg_muted, bg = c.bg_alt })
  hl("WinSeparator", { fg = c.border })
  hl("Pmenu",        { fg = c.fg, bg = c.bg_alt })
  hl("PmenuSel",     { fg = c.on_primary, bg = c.primary, bold = true })
  hl("Search",       { fg = c.on_primary, bg = c.primary })

  -- Syntax & Treesitter
  hl("Comment",      { fg = c.fg_muted, italic = true })
  hl("String",       { fg = c.tertiary })
  hl("Number",       { fg = c.tertiary })
  hl("Boolean",      { fg = c.tertiary })
  hl("Function",     { fg = c.primary, bold = true })
  hl("@function",    { link = "Function" })
  hl("Keyword",      { fg = c.secondary, italic = true })
  hl("@keyword",     { link = "Keyword" })
  hl("Type",         { fg = c.secondary })
  hl("@type",        { link = "Type" })
  hl("Identifier",   { fg = c.fg })
  hl("@variable",    { link = "Identifier" })
  hl("Constant",     { fg = c.tertiary })
  hl("Operator",     { fg = c.primary })
  hl("Delimiter",    { fg = c.fg_muted })
  hl("DiagnosticError", { fg = c.error })
  hl("DiagnosticWarn",  { fg = c.tertiary })
  hl("DiagnosticInfo",  { fg = c.secondary })
  hl("DiagnosticHint",  { fg = c.primary })
end

apply_matugen()

vim.api.nvim_create_autocmd("Signal", {
  pattern = "SIGUSR1",
  callback = vim.schedule_wrap(apply_matugen),
})

return {}
