return {
  { "folke/which-key.nvim", lazy = false },
  {
    "rlue/vim-barbaric",
    lazy = false,
    event = "BufRead",
    dependencies = {"lilydjwg/fcitx.vim"},
  },
  { "nvim-tree/nvim-web-devicons", lazy = true },
  {
    "catgoose/nvim-colorizer.lua",
    event = "BufReadPre",
    config = function()
      require("colorizer").setup({
        filetypes = { "*" }, -- 所有文件都生效
        default_options = {
          RGB      = true;         -- #RGB hex codes
          RRGGBB   = true;         -- #RRGGBB hex codes
          names    = true;         -- "Name" codes like Blue
          RRGGBBAA = false;        -- #RRGGBBAA hex codes
          rgb_fn   = false;        -- CSS rgb() and rgba() functions
          hsl_fn   = false;        -- CSS hsl() and hsla() functions
          css      = false;        -- Enable all CSS features: rgb_fn, hsl_fn, names, RGB, RRGGBB
          css_fn   = false;        -- Enable all CSS *functions*: rgb_fn, hsl_fn
          -- Available modes: foreground, background
          mode     = 'background'; -- Set the display mode.
        },
      })
    end,
  }
}
