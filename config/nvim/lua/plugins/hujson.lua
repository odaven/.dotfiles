vim.filetype.add({ extension = { hujson = "jsonc" } })

return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = { jsonc = { "hujsonfmt" } },
      formatters = { hujsonfmt = { command = "hujsonfmt", stdin = true } },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        jsonls = {
          settings = {
            json = {
              schemas = {
                {
                  fileMatch = { "*.hujson" },
                  schema = { allowTrailingCommas = true },
                },
              },
            },
          },
        },
      },
    },
  },
}
