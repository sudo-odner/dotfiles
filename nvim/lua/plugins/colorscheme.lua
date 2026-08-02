-- lua/plugins/colorscheme.lua: Theme configuration
return {
    {
        "sainnhe/gruvbox-material",
        priority = 1000,
        config = function()
            vim.g.gruvbox_material_background = "medium"
            vim.g.gruvbox_material_better_performance = 1
            vim.g.gruvbox_material_enable_italic = 1

            vim.schedule(function()
                local hl = vim.api.nvim_set_hl
                local bg_color = "#282828"

                hl(0, "NeoTreeNormal", { bg = bg_color })
                hl(0, "NeoTreeNormalNC", { bg = bg_color })
                hl(0, "NeoTreeEndOfBuffer", { bg = bg_color, fg = "#918474" })
                hl(0, "NeoTreeFloatNormal", { bg = bg_color })
                hl(0, "NormalFloat", { bg = bg_color })
                hl(0, "NeoTreeFloatBorder", { fg = "#918474", bg = bg_color })
                hl(0, "FloatBorder", { fg = "#918474", bg = bg_color })
            end)
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "gruvbox-material",
        },
    },
}
