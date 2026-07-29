return { -- Highlight, edit, and navigate code
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    -- [[ Configure Treesitter ]] See `:help nvim-treesitter`

    -- Install (and keep updated, via `build` above) the parsers we want.
    -- Async: compiles on first run, no-ops once present. Some parsers (bash,
    -- lua, c, ...) ship with Neovim itself, so they highlight even before this.
    -- NOTE: compiling requires the `tree-sitter` CLI on $PATH (brew install tree-sitter-cli).
    require('nvim-treesitter').install {
      'astro',
      'bash',
      'c',
      'cpp',
      'css',
      'diff',
      'git_config',
      'git_rebase',
      'gitcommit',
      'gitignore',
      'go',
      'gomod',
      'helm',
      'html',
      'javascript',
      'json',
      'lua',
      'make',
      'markdown',
      'markdown_inline',
      'pem',
      'python',
      'query',
      'scss',
      'ssh_config',
      'svelte',
      'swift',
      'terraform',
      'toml',
      'typescript',
      'vim',
      'vimdoc',
      'yaml',
      'zig',
    }

    -- Start Treesitter for any buffer whose filetype has a parser available.
    -- `vim.treesitter.start` derives the language from the filetype; the pcall
    -- silently skips filetypes with no parser instead of erroring.
    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        if pcall(vim.treesitter.start, args.buf) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })

    -- Companion plugins worth exploring (separate installs on `main`):
    --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
    --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
  end,
}
