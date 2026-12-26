-- Blood language: start tree-sitter highlighting + folds
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'blood',
  callback = function()
    vim.treesitter.start()
    vim.wo[0][0].foldmethod = 'expr'
    vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.wo[0][0].foldlevel = 99
  end,
})

-- Blood language server: `blood lsp` (stdio).
-- Binary NOT bundled here: comes from project's flake devShell ($PATH via direnv),
-- so server always matches project's compiler version.
vim.lsp.config('blood', {
  cmd = { 'blood', 'lsp' },
  filetypes = { 'blood' },
  capabilities = require('user.lsp').make_client_capabilities(),
  root_dir = function(bufnr, on_dir)
    -- skip silently when `blood` not on PATH (outside Blood projects)
    if vim.fn.executable('blood') ~= 1 then
      return
    end
    local name = vim.api.nvim_buf_get_name(bufnr)
    -- workspace.blood first so workspace members attach at workspace root
    local root = vim.fs.root(name, 'workspace.blood')
      or vim.fs.root(name, 'package.blood')
      or vim.fs.root(name, '.git')
    if root then
      on_dir(root)
    end
  end,
})
vim.lsp.enable('blood')
