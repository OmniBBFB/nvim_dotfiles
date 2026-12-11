return {
  {
    "kaarmu/typst.vim",
    ft = "typst",
    lazy = false,
  },
  {
    'chomosuke/typst-preview.nvim',
    lazy = false, -- or ft = 'typst'
    version = '1.*',
    opts = {
      ui = {
        preview = "window",
      },
      auto_refresh = true,
      typst_path = "typst",
    }, -- lazy.nvim will implicitly calls `setup {}`
  }
}
