-- lua/plugins/blink.lua
return {
    "saghen/blink.cmp",
    opts = {
        completion = {
            menu = {
                border = "rounded",
                winhighlight = "Normal:BlinkCmpMenu,FloatBorder:FloatBorder,CursorLine:BlinkCmpMenuSelection,Search:None",
            },
            documentation = {
                window = {
                    border = "rounded",
                    winhighlight = "Normal:BlinkCmpDoc,FloatBorder:FloatBorder,CursorLine:BlinkCmpDocCursorLine,Search:None",
                },
            },
        },
    },
    config = function(_, opts)
        require("blink.cmp").setup(opts)

        -- Убираем заливку фона у всплывающих плашек (NormalFloat / BlinkCmpMenu)
        local set_hl = function(group, hl_opts)
            vim.api.nvim_set_hl(0, group, hl_opts)
        end

        -- Прозрачный фон меню и документации
        set_hl("BlinkCmpMenu", { bg = "NONE" })
        set_hl("BlinkCmpDoc", { bg = "NONE" })
        set_hl("Pmenu", { bg = "NONE" }) -- Стандартная группа фона меню в Neovim
        set_hl("NormalFloat", { bg = "NONE" }) -- Общий фон float-окон
    end,
}
