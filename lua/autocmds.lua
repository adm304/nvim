require "nvchad.autocmds"

-- Markdown: sem quebra de linha, para o markview desenhar as tabelas largas inteiras
-- (com wrap, cada linha longa da tabela quebra e a moldura se desmonta).
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = false
    vim.opt_local.sidescroll = 1
    vim.opt_local.sidescrolloff = 5
  end,
})
