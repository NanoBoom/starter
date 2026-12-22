return {
  "NanoBoom/rodeo-splits.nvim",
  cond = vim.env.HERDR_ENV == "1"
    and (
      (vim.env.RODEO_CTL_SOCKET ~= nil and vim.env.RODEO_CTL_SOCKET ~= "")
      or (vim.env.HC_TERMINAL_ID ~= nil and vim.env.HC_TERMINAL_ID ~= "")
    ),
  event = "VeryLazy",
  build = ':lua require("rodeo-splits").install_scripts()',
  config = function()
    require("rodeo-splits").setup({
      default_amount = 0.03,
      neovim_amount = 3,
      at_edge = "wrap",
      nav_at_edge = "wrap",
      unzoom_on_nav = true,
      cli_timeout_ms = 1000,
      ignored_buftypes = { "nofile", "quickfix", "prompt", "help", "terminal" },
      ignored_filetypes = {
        "NvimTree",
        -- sidebars
        "neo-tree",
        "snacks_dashboard",
        "snacks_explorer",
        "snacks_picker",
        -- DB / REPL / data sidebars
        "dadbod-ui",
        "dbout",
        -- outlines / symbols
        "aerial",
        "Outline",
        -- diagnostics / quick lists
        "Trouble",
        "quickfix",
      },
      move_cursor_same_row = false,
      rodeo_bin = nil,
      floating_zindex_max = 50,
      ignore_previewwindows = false,
      nav_keys = { left = "<C-h>", down = "<C-j>", up = "<C-k>", right = "<C-l>" },
      resize_keys = {
        left = "<M-S-Left>",
        down = "<M-S-Down>",
        up = "<M-S-Up>",
        right = "<M-S-Right>",
      },
    })
  end,
  keys = {
    {
      "<C-h>",
      function()
        require("rodeo-splits").move_cursor_left()
      end,
      desc = "Navigate left",
    },
    {
      "<C-j>",
      function()
        require("rodeo-splits").move_cursor_down()
      end,
      desc = "Navigate down",
    },
    {
      "<C-k>",
      function()
        require("rodeo-splits").move_cursor_up()
      end,
      desc = "Navigate up",
    },
    {
      "<C-l>",
      function()
        require("rodeo-splits").move_cursor_right()
      end,
      desc = "Navigate right",
    },
    {
      "<M-S-Left>",
      function()
        require("rodeo-splits").resize_left()
      end,
      desc = "Resize left",
    },
    {
      "<M-S-Down>",
      function()
        require("rodeo-splits").resize_down()
      end,
      desc = "Resize down",
    },
    {
      "<M-S-Up>",
      function()
        require("rodeo-splits").resize_up()
      end,
      desc = "Resize up",
    },
    {
      "<M-S-Right>",
      function()
        require("rodeo-splits").resize_right()
      end,
      desc = "Resize right",
    },
  },
}
