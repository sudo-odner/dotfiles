-- lua/plugins/formatting.lua
return {
    "stevearc/conform.nvim",
    opts = {
        formatters_by_ft = {
            bash = { "shfmt" },
            lua = { "stylua" },
            go = { "goimports", "gofumpt" },
            python = { "isort", "black" },
            javascript = { "prettier" },
            javascriptreact = { "prettier" },
            typescript = { "prettier" },
            typescriptreact = { "prettier" },
            json = { "prettier" },
            yaml = { "prettier" },

            markdown = { "prettier" },
            html = { "prettier" },
            css = { "prettier" },
            sh = { "shfmt" },
            zsh = { "shfmt" },
            proto = { "buf" },
        },
        -- Можно кастомизировать аргументы для конкретных форматировщиков
        formatters = {
            shfmt = {
                prepend_args = { "-i", "2", "-ci" }, -- 2 пробела для отступов в bash
            },
        },
    },
}
