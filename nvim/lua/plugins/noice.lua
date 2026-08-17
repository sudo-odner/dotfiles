-- lua/plugins/noice.lua: Включаем рамки для всплывающих окон Noice LSP hover/docs
return {
    "folke/noice.nvim",
    opts = {
        presets = {
            lsp_doc_border = true, -- Добавляет рамку к hover docs и signature help
        },
    },
}
