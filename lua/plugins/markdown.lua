return {
  'meanderingprogrammer/render-markdown.nvim',
  version = '8.14.0',
  -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
  dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
  lazy = false,
  ---@module 'render-markdown'
  ---@type render.md.userconfig
  opts = {
    pipe_table = { wrap = true },
    code = {
      disable_background = { 'diff', 'mermaid' },
    },
  },
}
