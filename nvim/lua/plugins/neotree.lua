-- ~/.config/nvim/lua/plugins/neotree.lua
return {
  "nvim-neo-tree/neo-tree.nvim",
  keys = {
    -- Переопределяем стандартные хоткеи LazyVim, чтобы они ВСЕГДА вызывали float
    {
      "<leader>e",
      function()
        require("neo-tree.command").execute({ toggle = true, position = "float" })
      end,
      desc = "Explorer NeoTree (float)",
    },
    {
      "<leader>E",
      function()
        require("neo-tree.command").execute({ toggle = true, position = "float", dir = LazyVim.root() })
      end,
      desc = "Explorer NeoTree Root (float)",
    },
    {
      "<leader>fe",
      function()
        require("neo-tree.command").execute({ toggle = true, position = "float" })
      end,
      desc = "Explorer NeoTree (float)",
    },
    {
      "<leader>fE",
      function()
        require("neo-tree.command").execute({ toggle = true, position = "float", dir = LazyVim.root() })
      end,
      desc = "Explorer NeoTree Root (float)",
    },
  },
  opts = {
    filesystem = {
      filtered_items = {
        visible = true, -- show hidden file (like .gitignore)
        hide_dotfiles = false,
        hide_gitignored = false,
      },
    },
    window = {
      position = "float",
      popup = {
        size = { height = "80%", width = "50%" },
        position = "50%",
        border = "rounded",
      },
    },
  },
  config = function(_, opts)
    require("neo-tree").setup(opts)

    -- Connect snacks to NeoTree (For float)
    local backdrop_win = nil
    local group = vim.api.nvim_create_augroup("NeoTreeSnacksBackdrop", { clear = true })

    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = "neo-tree",
      callback = function(args)
        local win = vim.fn.bufwinid(args.buf)
        if win ~= -1 and vim.api.nvim_win_get_config(win).relative ~= "" then
          if not backdrop_win or not backdrop_win:valid() then
            backdrop_win = Snacks.win({
              show = true,
              width = 0.01,
              height = 0.01,
            })
            -- Back to Neo-tree
            vim.api.nvim_set_current_win(win)
          end
        end
      end,
    })

    -- When close close snacks
    vim.api.nvim_create_autocmd("BufLeave", {
      group = group,
      pattern = "*",
      callback = function()
        if vim.bo.filetype == "neo-tree" then
          if backdrop_win and backdrop_win:valid() then
            backdrop_win:close()
            backdrop_win = nil
          end
        end
      end,
    })

    -- Delete background color (set on defalut color)
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "neo-tree",
      callback = function()
        local set_hl = function(group, hl_opts)
          vim.api.nvim_set_hl(0, group, hl_opts)
        end

        -- set_hl("NormalFloat", { bg = "NONE" })
        set_hl("NeoTreeNormal", { bg = "NONE" })
        set_hl("NeoTreeNormalNC", { bg = "NONE" })
        set_hl("NeoTreeEndOfBuffer", { bg = "NONE", fg = "NONE" })
      end,
    })
  end,
}
