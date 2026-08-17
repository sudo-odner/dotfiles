-- lua/plugins/lsp.lua
return {
    -- Автоматическая установка серверов и бинарников через Mason
    {
        "mason-org/mason.nvim",
        opts = {
            ensure_installed = {
                "stylua", -- Lua
                "gofumpt", -- Go (строгий форматтер)
                "goimports", -- Go (сортировка импортов)
                "black", -- Python (форматтер)
                "isort", -- Python (сортировка импортов)
                "prettier", -- JS/TS/HTML/CSS/JSON/Markdown/YAML
                "shfmt", -- Shell (bash/zsh)
                "buf", -- Protocol Buffers
            },
        },
    },

    -- Конфигурация самих LSP серверов
    {
        "neovim/nvim-lspconfig",
        init = function()
            -- Границы (border) для всплывающих окон LSP (hover / K и сигнатуры функций)
            local border = "rounded"
            vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(
                vim.lsp.handlers.hover, {
                    border = border,
                }
            )
            vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(
                vim.lsp.handlers.signatureHelp, {
                    border = border,
                }
            )
        end,
        opts = {
            -- Границы (border) для всплывающего окна диагностики
            diagnostics = {
                float = {
                    border = "rounded",
                },
            },
            -- Автоматически устанавливать LSP серверы, указанные в servers
            servers = {
                -- Lua
                lua_ls = {
                    settings = {
                        Lua = {
                            workspace = { checkThirdParty = false },
                            telemetry = { enable = false },
                            completion = { callSnippet = "Replace" },
                            diagnostics = {
                                globals = { "vim" },
                                disable = { "missing-fields" },
                            },
                        },
                    },
                },
                -- Go
                gopls = {
                    settings = {
                        gopls = {
                            gofumpt = true,
                            analyses = {
                                unusedparams = true,
                                shadow = true,
                                ST1000 = false,
                            },
                            staticcheck = true,
                        },
                    },
                },
                -- Bash
                bashls = {},
                -- Docker
                dockerls = {},
                rust_analyzer = {},
                pyright = {},
                nginx_language_server = {},
                buf_ls = {
                    -- cmd = { "buf", "lsp", "serve" },
                    -- filetypes = { "proto" },
                    -- root_dir = function(fname)
                    --   local util = require("lspconfig.util")
                    --   -- Сначала ищем buf.yaml как можно ближе к файлу (внутри shared/api/proto)
                    --   return util.root_pattern("buf.yaml", "buf.gen.yaml")(fname)
                    --     -- Если не нашли, откатываемся на корень репозитория
                    --     or util.root_pattern(".git")(fname)
                    -- end,
                },
            },
        },
    },
}
