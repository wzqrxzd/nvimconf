vim.opt.termguicolors = true
vim.opt.background = "dark"
local border = '#181B1E'

vim.cmd([[
augroup TransparentBackground
autocmd!
autocmd ColorScheme * highlight Normal ctermbg=none guibg=none
autocmd ColorScheme * highlight NonText ctermbg=none guibg=none
augroup END
]])

local hover = vim.lsp.buf.hover
vim.lsp.buf.hover = function(opts)
  return hover(vim.tbl_extend("keep", opts or {}, {
    border = "double",
    title = " Info ",
  }))
end

vim.cmd.colorscheme("sakura");
vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'none', fg = border })
vim.api.nvim_set_hl(0, 'StatusLineNC', { bg = 'none' })
vim.api.nvim_set_hl(0, 'StatusLine', { bg = 'none' })

vim.api.nvim_set_hl(0, 'FloatBorder', { bg = 'none', fg = border })
vim.api.nvim_set_hl(0, 'NeoTreeFloatBorder', { bg = 'none', fg = border })
vim.api.nvim_set_hl(0, 'NeoTreeFloatTitle', { bg = 'none', fg = border })
vim.api.nvim_set_hl(0, 'WinSeparator', { bg = 'none', fg = border })
vim.api.nvim_set_hl(0, 'NeoTreeWinSeparator', { bg = 'none', fg = border })
