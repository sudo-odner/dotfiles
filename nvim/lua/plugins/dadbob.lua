return {
    "kristijanhusak/vim-dadbod-ui",
    dependencies = { "tpope/vim-dadbod", lazy = true },
    cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
    keys = {
        { "<leader>D", "<cmd>DBUIToggle<cr>", desc = "Toggle DBUI" },
        { "<leader>A", "<cmd>DBUIFindBuffer<cr>", desc = "Find Buffer in DB UI" },
    },
    init = function()
        local data_path = vim.fn.stdpath("data")

        vim.g.db_ui_auto_execute_table_helpers = 1
        vim.g.db_ui_save_location = data_path .. "/dadbod_ui"
        vim.g.db_ui_show_database_icon = true
        vim.g.db_ui_tmp_query_location = data_path .. "/dadbod_ui/tmp"
        vim.g.db_ui_use_nerd_fonts = true
        vim.g.db_ui_use_nvim_notify = true

        -- NOTE: The default behavior of auto-execution of queries on save is disabled
        -- this is useful when you have a big query that you don't want to run every time
        -- you save the file running those queries can crash neovim to run use the
        -- default keymap: <leader>S
        vim.g.db_ui_execute_on_save = false

        vim.api.nvim_create_autocmd("FileType", {
            pattern = { "sql", "mysql", "plsql", "cql" },
            callback = function(args)
                local opts = { buffer = args.buf, remap = true }

                -- Выполнить запрос (весь файл или выделение в Visual)
                vim.keymap.set(
                    { "n", "v" },
                    "<leader>S",
                    "<Plug>(DBUI_ExecuteQuery)",
                    vim.tbl_extend("force", opts, { desc = "DBUI Execute Query" })
                )

                -- Сохранить запрос
                vim.keymap.set(
                    "n",
                    "<leader>W",
                    "<Plug>(DBUI_SaveQuery)",
                    vim.tbl_extend("force", opts, { desc = "DBUI Save Query" })
                )

                -- Редактировать параметры
                vim.keymap.set(
                    "n",
                    "<leader>E",
                    "<Plug>(DBUI_EditBindParameters)",
                    vim.tbl_extend("force", opts, { desc = "DBUI Edit Bind Parameters" })
                )
            end,
        })
    end,
}
