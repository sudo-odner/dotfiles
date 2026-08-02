-- ~/.config/nvim/lua/plugins/edgy.lua
return {
    "folke/edgy.nvim",
    optional = true,
    opts = function(_, opts)
        -- Исключаем neo-tree из управления edgy, чтобы он всегда открывался во float как настроено
        -- 1. Полностью очищаем neo-tree из всех списков
        for _, pos in ipairs({ "left", "right", "bottom", "top" }) do
            if opts[pos] then
                opts[pos] = vim.tbl_filter(function(edge)
                    return edge.ft ~= "neo-tree"
                end, opts[pos])
            end
        end

        -- 2. Добавляем жесткую проверку: если edgy пытается открыть neo-tree — сбрасываем
        opts.options = opts.options or {}
        local original_before_open = opts.options.before_open
        opts.options.before_open = function(win)
            local buf = vim.api.nvim_win_get_buf(win)
            local ft = vim.bo[buf].filetype
            if ft == "neo-tree" then
                return false -- Запрещаем edgy обрабатывать это окно
            end
            if original_before_open then
                return original_before_open(win)
            end
        end

        -- Секция RIGHT: vim-dadbod-ui (Список БД)
        opts.right = opts.right or {}
        table.insert(opts.right, {
            title = "Database",
            ft = "dbui",
            pinned = true,
            size = { weight = 0.3 },
            open = function()
                vim.cmd("DBUI")
            end,
        })

        -- Секция BOTTOM: Результаты SQL-запросов
        opts.bottom = opts.bottom or {}
        table.insert(opts.bottom, {
            title = "DB Query Result",
            ft = "dbout",
            size = { height = 0.4 },
        })

        -- Возвращаем обновленный opts
        return opts
    end,
}
