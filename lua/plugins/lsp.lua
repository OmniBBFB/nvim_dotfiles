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
      -- vim.lsp.config("ts_ls", ts_ls_config)
      require("lspconfig").ts_ls.setup(ts_ls_config)
      local lua_ls_config = {}
      -- vim.lsp.config("lua_ls", lua_ls_config)
      require("lspconfig").lua_ls.setup(lua_ls_config)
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
      -- local solagraph_config = {}
      -- require("lspconfig").solagraph.setup(solagraph_config)
      -- local ruby_ls_config = {}
      -- require("lspconfig").ruby_ls.setup(ruby_ls_config)
      -- local typst_ls_config = {
      --   cmd = { "typst-lsp" },  -- LSP 可执行文件路径，默认已加入 PATH 则无需修改
      --   filetypes = { "typst" },
      --   root_dir = require("lspconfig").util.root_pattern("*.typ", "pyproject.toml", ".git"),
      --   settings = {
      --     typst = {
      --       -- 启用格式化功能
      --       formatter = {
      --         enable = true,
      --       },
      --       -- 配置 Typst 编译器路径（如果不在 PATH 中）
      --       compiler = {
      --         path = "typst",
      --       },
      --       -- 启用代码操作（如导入缺失的包）
      --       code_actions = {
      --         enable = true,
      --       },
      --     },
      --   },
      -- }
      -- require("lspconfig").typst_lsp.setup(typst_ls_config)
      local tinymist_config = {
        settings = {
          tinymist =  {
            formatterMode = "typstyle",
            exportPdf = "onType",
            semanticTokens = "disable"
          }
        }
      }
      require("lspconfig").tinymist.setup(tinymist_config)
      local clangd_config = {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--completion-style=detailed",
          "--header-insertion=iwyu",
        }
      }
      require("lspconfig").clangd.setup(clangd_config)
    end,
  }
}
