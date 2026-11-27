return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },
  {
    import = "nvchad.blink.lazyspec",

    opts = {
      sources = {
        per_filetype = {
          sql = { "dbee", "buffer" },
        },
        providers = {
          dbee = { name = "Dbee", module = "cmp-dbee.blink" },
        },
      },
    },
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "kndndrj/nvim-dbee",
    dependencies = {
      "MunifTanjim/nui.nvim",
      {
        "MattiasMTS/cmp-dbee",
        branch = "ms/v2",
        ft = "sql", -- optional but good to have
        opts = {}, -- needed
      },
    },
    build = function()
      -- Install tries to automatically detect the install method.
      -- if it fails, try calling it with one of these parameters:
      --    "curl", "wget", "bitsadmin", "go"
      require("dbee").install()
    end,
    config = function()
      require("dbee").setup()
    end,
  },
  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      view = {
        float = {
          enable = true,
        },
      },
    },
  },

  -- {
  -- 	"nvim-treesitter/nvim-treesitter",
  -- 	opts = {
  -- 		ensure_installed = {
  -- 			"vim", "lua", "vimdoc",
  --      "html", "css"
  -- 		},
  -- 	},
  -- },
}
