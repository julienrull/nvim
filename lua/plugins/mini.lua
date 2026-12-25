vim.pack.add({
  'https://github.com/nvim-mini/mini.nvim',
})

require('mini.basics').setup()
require("mini.extra").setup()

require('mini.pairs').setup()
require("mini.bracketed").setup()
require("mini.bufremove").setup()

require('mini.pick').setup()
require('mini.files').setup()


require('mini.git').setup()
require('mini.diff').setup()

require('mini.completion').setup()
require('mini.cmdline').setup()



--require('mini.hues').setup({ background = '#002734', foreground = '#c0c8cc', n_hues = 0 })
  require('mini.base16').setup({
    palette = {
      base00 = '#1d2021',
      base01 = '#3c3836',
      base02 = '#504945',
      base03 = '#665c54',
      base04 = '#bdae93',
      base05 = '#d5c4a1',
      base06 = '#ebdbb2',
      base07 = '#fbf1c7',
      base08 = '#fb4934',
      base09 = '#fe8019',
      base0A = '#fabd2f',
      base0B = '#b8bb26',
      base0C = '#8ec07c',
      base0D = '#83a598',
      base0E = '#d3869b',
      base0F = '#d65d0e',
    },
    use_cterm = true,
    plugins = {
      default = false,
      ['nvim-mini/mini.nvim'] = true,
    },
  })
require('mini.icons').setup({})
require('mini.statusline').setup({})
require('mini.notify').setup()
require('mini.tabline').setup()
require('mini.trailspace').setup()







vim.keymap.set("n", "<leader>e", function() MiniFiles.open() end, { desc = "Open files explorer" })
vim.keymap.set("n", "<leader>xd", "<cmd>Pick diagnostic scope='current'<cr>", { desc = "Diagnostics (buffer)" })
vim.keymap.set("n", "<leader>xD", "<cmd>Pick diagnostic scope='all'<cr>", { desc = "Diagnostics (tous)" })
vim.keymap.set("n", "<leader>xq", "<cmd>Pick list scope='quickfix'<cr>", { desc = "Quickfix" })



local extra = require('mini.extra')

-- Pickers
vim.keymap.set('n', '<leader>ff', MiniPick.builtin.files, { desc = 'Find files' })
vim.keymap.set('n', '<leader>fg', MiniPick.builtin.grep_live, { desc = 'Live grep' })
vim.keymap.set('n', '<leader>fb', MiniPick.builtin.buffers, { desc = 'Find buffers' })

-- Pickers LSP
vim.keymap.set('n', '<leader>ss', function()
  extra.pickers.lsp({ scope = 'document_symbol' })
end, { desc = 'Document symbols' })

vim.keymap.set('n', '<leader>sS', function()
  extra.pickers.lsp({ scope = 'workspace_symbol_live' })
end, { desc = 'Workspace symbols' })

vim.keymap.set('n', '<leader>sr', function()
  extra.pickers.lsp({ scope = 'references' })
end, { desc = 'Symbol references' })

vim.keymap.set('n', '<leader>sd', function()
  extra.pickers.lsp({ scope = 'definition' })
end, { desc = 'Symbol definition' })
