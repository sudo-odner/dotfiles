-- lua/plugins/treesitter.lua
return {
    "nvim-treesitter/nvim-treesitter",
    opts = {
        indent = { enable = true }, ---@type lazyvim.TSFeat
        highlight = { enable = true }, ---@type lazyvim.TSFeat
        folds = { enable = true }, ---@type lazyvim.TSFeat
        ensure_installed = {
            -- Tools
            "diff",
            "printf",
            "query",
            "regex",
            "toml",
            "yaml",
            "html",
            "xml",
            "markdown",
            "markdown_inline",
            -- DB
            "sql",
            "cql",
            -- Dev
            "bash",
            "dockerfile",
            "nginx",
            -- Lua & vim
            "vim",
            "vimdoc",
            "lua",
            "luadoc",
            "luap",
            -- Web
            "typescript",
            "javascript",
            "jsdoc",
            "json",
            "tsx",
            "css",
            -- Golang
            "go",
            "gomod",
            "gowork",
            "gosum",
            -- C
            "c",
            -- Python
            "python",
        },
    },
}
