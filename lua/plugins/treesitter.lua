return {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    config = function()
        local configs = require('nvim-treesitter.configs')

        configs.setup({
                      ensure_installed = { 'c', 'lua', 'vim', 'vimdoc', 'rust', 'python', 'typescript', 'javascript', 'html', 'css', 'scala', 'go', 'terraform' },
          sync_install = false,
          highlight = { enable = true },
          indent = { enable = true },

        })
    end
}

