return {
    {
        'VonHeikemen/lsp-zero.nvim', branch = 'v3.x',
        config = function()
            local lsp_zero = require('lsp-zero')
            local lspconfig = require('lspconfig')
            local mason_lspconfig = require('mason-lspconfig')

            local cmp = require('cmp')
            local mason = require('mason')

            mason.setup()

            mason_lspconfig.setup({
              ensure_installed = {'tsserver', 'pyright', 'terraformls', 'jdtls'},
            })

            lsp_zero.on_attach(function(client, bufnr)
                local opts = {buffer = bufnr, remap = false}

                vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
                vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
                vim.keymap.set("n", "<leader>vws", function() vim.lsp.buf.workspace_symbol() end, opts)
                vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end, opts)
                vim.keymap.set("n", "[d", function() vim.diagnostic.goto_next() end, opts)
                vim.keymap.set("n", "]d", function() vim.diagnostic.goto_prev() end, opts)
                vim.keymap.set("n", "<leader>vca", function() vim.lsp.buf.code_action() end, opts)
                vim.keymap.set("n", "<leader>vrr", function() vim.lsp.buf.references() end, opts)
                vim.keymap.set("n", "<leader>vrn", function() vim.lsp.buf.rename() end, opts)
                vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end, opts)
            end)

            lspconfig.tsserver.setup({
                single_file_support = false,
            })

            lspconfig.pyright.setup({})
            lspconfig.terraformls.setup({})
            lspconfig.jdtls.setup({})
            lspconfig.ccls.setup({})
            lspconfig.rust_analyzer.setup({
                settings = {
                    ['rust-analyzer'] = {
                        diagnostics = {
                            enable = false;
                        }
                    }
                }
            })

            cmp.setup({
                sources = {
                    {name = 'nvim_lsp'},
                },
                mapping = {
                    ['<Tab>'] = cmp.mapping.select_next_item({behavior = 'select'}),
                    ['<cr>'] = cmp.mapping.confirm({ select = true })
                }
            })

        end,
        dependencies = {
            "neovim/nvim-lspconfig",
            'hrsh7th/cmp-nvim-lsp',
            'hrsh7th/nvim-cmp',
            'L3MON4D3/LuaSnip',
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim"
        }
    },
}

