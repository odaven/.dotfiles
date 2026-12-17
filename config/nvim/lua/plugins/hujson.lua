vim.filetype.add({ extension = { hujson = "hujson" } })
vim.api.nvim_create_autocmd("FileType", {
  pattern = "hujson",
  callback = function()
    vim.schedule(function()
      vim.bo.syntax = "json5"
    end)
  end,
})

return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = { hujson = { "hujsonfmt" } },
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
