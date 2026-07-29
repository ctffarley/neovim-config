return {
  'towolf/vim-helm',

  init = function()
    vim.filetype.add {
      pattern = {
        ['.*/values.*%.ya?ml'] = function(path)
          local dir = path:match '^(.*)/'
          if dir and vim.uv.fs_stat(dir .. '/Chart.yaml') then
            return 'yaml.helm-values'
          end
        end,
      },
    }
  end,
}
