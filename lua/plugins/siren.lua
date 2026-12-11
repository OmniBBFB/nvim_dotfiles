return {
  "OmniBBFB/siren",
  main = "siren",
  ft = "markdown",
  build = "npm ci --ignore-scripts",
  opts = {
    snacks_preview = false,
    font = "Noto Sans CJK SC",
    colors = { ["--pele-bg"] = "#1e2326", ["--pele-fg"] = "#d3c6aa" },
    -- Default keymaps live in Siren. Override opts.keymaps here if needed.
  },
  init = function(plugin)
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "markdown",
      group = vim.api.nvim_create_augroup("SirenLocalIntegration", { clear = true }),
      once = true,
      callback = function()
        dofile(plugin.dir .. "/examples/snacks-query.lua")
      end,
    })
  end,
}
