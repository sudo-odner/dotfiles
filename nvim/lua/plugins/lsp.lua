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
        opts = {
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
