-- ~/.config/nvim/init.lua, managed by chezmoi. Plain settings and maps (leader is ",") come
-- from ~/.vimrc, shared with Vim on every machine; this file adds plugins and code help.
-- Plugin versions are pinned in lazy-lock.json; after `:Lazy update`, run
-- `chezmoi re-add ~/.config/nvim/lazy-lock.json`.

vim.cmd.source('~/.vimrc')

-- Plugins: lazy.nvim, fetched from GitHub on first start
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({ 'git', 'clone', '--filter=blob:none', '--branch=stable',
    'https://github.com/folke/lazy.nvim.git', lazypath })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  -- Shows the available keys after a pause (try pressing , and waiting)
  { 'folke/which-key.nvim', event = 'VeryLazy', opts = {} },

  -- Fuzzy finder: files, ripgrep search, buffers, help (uses fzf and rg from Homebrew)
  {
    'ibhagwan/fzf-lua',
    cmd = 'FzfLua',
    keys = {
      { '<Leader>f', '<Cmd>FzfLua files<CR>', desc = 'Find files' },
      { '<Leader>g', '<Cmd>FzfLua live_grep<CR>', desc = 'Search text (rg)' },
      { '<Leader>*', '<Cmd>FzfLua grep_cword<CR>', desc = 'Search word under cursor (rg)' },
      { '<Leader>*', '<Cmd>FzfLua grep_visual<CR>', mode = 'x', desc = 'Search selection (rg)' },
      { '<Leader>b', '<Cmd>FzfLua buffers<CR>', desc = 'Buffers' },
      { '<Leader>h', '<Cmd>FzfLua helptags<CR>', desc = 'Help' },
    },
    opts = {},
  },

  -- Tree-sitter parsers (built with the tree-sitter CLI) for highlighting
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      -- Windows: the tree-sitter CLI (an MSVC build) looks for cl.exe; use scoop's mingw gcc
      if vim.fn.has('win32') == 1 and not vim.env.CC then vim.env.CC = 'gcc' end
      require('nvim-treesitter').install({
        'bash', 'json', 'lua', 'markdown', 'markdown_inline', 'python', 'toml', 'vim', 'vimdoc',
        'yaml',
      })
      vim.api.nvim_create_autocmd('FileType', {
        callback = function() pcall(vim.treesitter.start) end,
      })
    end,
  },

  -- Git changes in the sign column; ]c / [c to jump between them
  { 'lewis6991/gitsigns.nvim', opts = {} },

  -- Completion popup (Ctrl-Y accepts, Ctrl-N / Ctrl-P move); Lua matcher, no binary download
  {
    'saghen/blink.cmp',
    version = '1.*',
    opts = { fuzzy = { implementation = 'lua' } },
  },
}, {
  rocks = { enabled = false },
})

-- Code help for Python: ruff (lint, format) and basedpyright (types), both uv tools.
-- Neovim's defaults: K hover, grn rename, gra code action, grr references, [d / ]d diagnostics.
vim.lsp.config('*', { capabilities = require('blink.cmp').get_lsp_capabilities() })
vim.lsp.config('ruff', {
  cmd = { 'ruff', 'server' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'ruff.toml', '.git' },
})
vim.lsp.config('basedpyright', {
  cmd = { 'basedpyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'setup.py', '.git' },
  settings = { basedpyright = { analysis = { typeCheckingMode = 'standard' } } },
})
vim.lsp.enable({ 'ruff', 'basedpyright' })
vim.diagnostic.config({ virtual_text = true })

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local map = function(lhs, rhs, desc)
      vim.keymap.set('n', lhs, rhs, { buffer = args.buf, desc = desc })
    end
    map('gd', vim.lsp.buf.definition, 'Go to definition')
    map('<Leader>=', function() vim.lsp.buf.format({ async = true }) end, 'Format file')
  end,
})
