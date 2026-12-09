require("nvchad.configs.lspconfig").defaults()

vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      cargo = {
        buildScripts = { enable = true },
      },
      procMacro = { enable = true },
      checkOnSave = true,
      check = {
        command = "check",
      },
    },
  },
})
vim.lsp.config('vtsls', {
  cmd = { 'vtsls', '--stdio' },
  filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
  root_markers = { 'jsconfig.json', 'tsconfig.json', 'package.json', '.git' },
})

-- Names are the files in nvim-lspconfig/lsp/ ("nil_ls", not "nil"). Binaries come from the devShells.
local servers = { "html", "cssls", "rust_analyzer", "nil_ls", "clangd", "vtsls", "gopls" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
