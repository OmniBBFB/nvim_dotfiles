-- "neovim/nvim-lspconfig",
-- "williamboman/mason.nvim",
-- "williamboman/mason-lspconfig.nvim",
-- "jay-babu/mason-null-ls.nvim"
return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      {
        "williamboman/mason.nvim",
        build = ":MasonUpdate",
        config = function()
          require("mason").setup()
        end,
      },
      {
        "williamboman/mason-lspconfig.nvim",
      },
      {
        "jay-babu/mason-null-ls.nvim"
      },
    },
    config = function()
      local ts_ls_config = {
        settings = {
          typescript = {
            inlayHints = {
              includeInlayParameterNameHints = "all",
              includeInlayParameterNameHintsWhenArgumentMatchesName = false,
              includeInlayFunctionParameterTypeHints = true,
              includeInlayVariableTypeHints = true,
              includeInlayPropertyDeclarationTypeHints = true,
              includeInlayFunctionLikeReturnTypeHints = true,
              includeInlayEnumMemberValueHints = true,
            },
          },
          javascript = {
            inlayHints = {
              includeInlayParameterNameHints = "all",
              includeInlayParameterNameHintsWhenArgumentMatchesName = false,
              includeInlayFunctionParameterTypeHints = true,
              includeInlayVariableTypeHints = true,
              includeInlayPropertyDeclarationTypeHints = true,
              includeInlayFunctionLikeReturnTypeHints = true,
              includeInlayEnumMemberValueHints = true,
            },
          },
        },
      }
      vim.lsp.config("ts_ls", ts_ls_config)
      vim.lsp.config("lua_ls", {})
      local pylsp_config = {
        settings = {
          pylsp = {
            configuationSources = { "pycodestyle" },
            pycodestyle = {
              maxLineLength = 120,
            },
          },
        },
      }
      require("lspconfig").pylsp.setup(pylsp_config)
      local pyright_config = {
        settings = {
          python = {
            analysis = {
              autoSearchPaths = true,
              diagnosticMode = "workspace",
              typeCheckingMode = "off",
              useLibraryCodeForTypes = false,
            },
          },
        },
      }
      require("lspconfig").pyright.setup(pyright_config)
    end,
  }
}
