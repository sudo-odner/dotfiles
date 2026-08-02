-- lua/plugins/snacks.lua: Configure Snacks styles
return {
    "folke/snacks.nvim",
    opts = function(_, opts)
        -- Получаем текущий цвет фона темы
        local bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg
        local bg_hex = bg and string.format("#%06x", bg)

        opts.styles = opts.styles or {}
        opts.styles.float = vim.tbl_deep_extend("force", opts.styles.float or {}, {
            backdrop = {
                bg = bg_hex,
                blend = 40,
                win = {
                    -- Ограничиваем высоту оверлея, чтобы он не перекрывал статусную строку (lualine) внизу
                    height = function()
                        return vim.o.lines - vim.o.cmdheight - (vim.o.laststatus > 0 and 1 or 0)
                    end,
                    zindex = 10,
                },
            },
        })
        return opts
    end,
}
