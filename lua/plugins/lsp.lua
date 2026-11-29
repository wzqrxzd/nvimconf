-- nvim 0.11+ native LSP config; nvim-lspconfig only supplies the default lsp/*.lua configs
vim.lsp.config('clangd', {
  cmd = { "clangd" },
  filetypes = { "c", "cpp", "objc", "objcpp" },
  root_markers = { "compile_commands.json", ".git" },

  init_options = {
    fallbackFlags = {
      "-std=c++23",
    }
  }
})

vim.lsp.enable({ 'clangd', 'rust_analyzer' })
