require('telescope-remote-buffer').setup({
   fzf = "<leader>fz",
   match = "<leader>gb",
   oldfiles = "<leader>rb"
})
-- setup lsp_config here or import from part of neovim config that sets up LSP
require('remote-ssh').setup({
   -- on_attach = lsp_config.on_attach,
   -- capabilities = lsp_config.capabilities,
   -- filetype_to_server = lsp_config.filetype_to_server
})
