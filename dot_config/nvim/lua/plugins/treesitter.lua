return {
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      -- Register custom parser for kulala_http so that :TSUpdate / Lazy updates do not error out
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          -- Automatically track the parser revision required by kulala.nvim
          local globals = require("kulala.globals")

          require("nvim-treesitter.parsers").kulala_http = {
            install_info = {
              url = globals.TREESITTER_REPO_URL,
              revision = globals.TREESITTER_VERSION,
              queries = "queries/kulala_http",
            },
          }
        end,
      })
    end,
  },
}
