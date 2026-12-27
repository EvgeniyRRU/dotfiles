local gitsigns_config = require("plugins.gitsigns")

return {
  -- common plugins

  -- align text plugin
  { "junegunn/vim-easy-align" },
  -- awesome plugin for text quoting
  { "tpope/vim-surround" },
  -- commenting plugin
  { "tpope/vim-commentary" },
  -- awesome substitution plugin
  { "tpope/vim-abolish" },
  -- handy hotkeys plugin
  { "tpope/vim-unimpaired" },
  -- tracking vim session for restore
  { "tpope/vim-obsession" },
  -- handy show relativ numbers
  { "myusuf3/numbers.vim" },
  -- awesome jumping in window
  {
    "smoka7/hop.nvim",
    config = function()
      require("hop").setup({})
    end
  },
  -- jumping in word
  { "bkad/CamelCaseMotion" },
  -- close window after close buffer
  { "moll/vim-bbye" },
  -- show labels in sign columns
  { "kshenoy/vim-signature" },
  -- matching parens and more
  { "andymass/vim-matchup" },
  -- bottom line plugin
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { { "nvim-tree/nvim-web-devicons", lazy = true } },
    config = function()
      require("lualine").setup()
    end
  },
  -- file browser
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { { "nvim-tree/nvim-web-devicons", lazy = true } },
    config = function()
      require("nvim-tree").setup(require("plugins.nvim-tree"))
    end
  },

  {
    "stevearc/aerial.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("aerial").setup(require("plugins.aerial")["setup"])
    end,
  },

  -- git intagration

  -- main git plugin
  { "tpope/vim-fugitive" },
  -- diff in sign column
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup(require("plugins.gitsigns"))
    end
  },
  -- diff mode
  { "sindrets/diffview.nvim",
    dependencies = {
      { "nvim-lua/plenary.nvim" },
      { "nvim-tree/nvim-web-devicons", lazy = true }
    },
    event = "VeryLazy"
  },

  -- clojure
  { "Olical/conjure", ft = "clojure" },

  -- golang
  { "fatih/vim-go", ft = "go" },

  -- php
  { "StanAngeloff/php.vim", ft = "php" },
  { "phpactor/phpactor", ft = "php" },

  -- js and stuff
  { "pantharshit00/vim-prisma" },
  { "posva/vim-vue" },
  { "jparise/vim-graphql" },
  { "reasonml-editor/vim-reason-plus" },
  { "rescript-lang/vim-rescript" },
  { "elm-tooling/elm-vim" },

   -- markup languages
  { "digitaltoad/vim-jade", ft = "pug" },
  { "cakebaker/scss-syntax.vim", ft = "scss" },
  { "wavded/vim-stylus", ft = "stylus" },

   -- appearance
  { "arcticicestudio/nord-vim" },
  { "ayu-theme/ayu-vim" },
  {
    "navarasu/onedark.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.o.termguicolors = true
      require("onedark").setup(require("plugins.onedark")["config"])
      require("onedark").load()
    end
  },
  { "sainnhe/sonokai" },
  { "morhetz/gruvbox" },
  { "folke/tokyonight.nvim" },
  { "sainnhe/edge" },
  { "sainnhe/everforest" },
  { "catppuccin/nvim", name = "catppuccin" },
  { "bluz71/vim-moonfly-colors", name = "moonfly", lazy = false, priority = 1000 },
  { "marko-cerovac/material.nvim" },
  {
    "rebelot/kanagawa.nvim",
    config = function()
      require("kanagawa").setup(require("plugins.kanagawa")["config"])
    end,
  },

  -- add background colors to colors value
  {
    "norcalli/nvim-colorizer.lua",
    config = function()
      require("colorizer").setup()
    end
  },

  -- enhanced increment/decrement
  {
    "monaqa/dial.nvim",
    event = "VeryLazy"
  },

  -- find and replace stuff
  {
    "MagicDuck/grug-far.nvim",
    config = function()
      require("grug-far").setup(require("plugins.grug-far")["setup"])
    end,
    event = "VeryLazy"
  },

  -- lsp
  { "neovim/nvim-lspconfig" },

  -- extended quickfix
  {
    "folke/trouble.nvim",
    opts = require("plugins.trouble")["opts"],
    cmd = "Trouble",
    keys = require("plugins.trouble")["keys"],
  },

  -- notofications
  { "rcarriga/nvim-notify" },

  -- treesitter
  { 
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      require("nvim-treesitter").setup(require("plugins.treesitter")["setup"])
    end
  },
  {
    "windwp/nvim-ts-autotag",
    config = function()
      require("nvim-ts-autotag").setup()
    end
  },

  -- completion
  {
    "saghen/blink.cmp",
    dependencies = { "L3MON4D3/LuaSnip" },
    version = '1.*',
    opts = require("plugins.blink")['opts'],
    opts_extend = { "sources.default" }
  },
  { "onsails/lspkind.nvim" },
  {
    "windwp/nvim-autopairs",
    config = function()
      require("nvim-autopairs").setup({})
    end
  },

  -- code formatter
  {
    "stevearc/conform.nvim",
    event = "VeryLazy",
    config = function()
      require("conform").setup(require("plugins.conform")["setup"])
    end
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = require("plugins.whichkey")['opts'],
    keys = require("plugins.whichkey")['keys']
  },

  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    build = "cd app && yarn install",
    init = function()
      vim.g.mkdp_filetypes = { "markdown" }
    end,
    ft = { "markdown" },
  },

  -- folding plugin
  {
    "kevinhwang91/nvim-ufo",
    dependencies = { "kevinhwang91/promise-async" },
    config = function()
      require("ufo").setup({
        provider_selector = function(bufnr, filetype, buftype)
          return {"treesitter", "indent"}
        end
      })
    end
  },

  -- snippets
  { "L3MON4D3/LuaSnip",
    version = "v2.*",
    config = function()
      require("plugins.luasnips").setup()
    end
  },

  -- searching
  {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
      require("telescope").setup(require("plugins.telescope")["config"])
    end
  },


  -- test runner
  {
    "nvim-neotest/neotest",
    event = "LspAttach",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "antoinemadec/FixCursorHold.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-neotest/neotest-jest",
      "olimorris/neotest-rspec",
      "rouge8/neotest-rust",
      "mrcjkb/neotest-haskell",
      "nvim-neotest/neotest-python",
    },
    config = function()
      require("neotest").setup(require("plugins.neotest")["config"])
    end,
  },

  -- llm assistance
  {
    "olimorris/codecompanion.nvim",
    opts = {},
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    event = "VeryLazy",
    config = function()
      require("codecompanion").setup(require("plugins.codecompanion")["config"])
    end,
  },
  {
    "ravitemer/mcphub.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    build = "npm install -g mcp-hub@latest",
    event = "VeryLazy",
    config = function()
      require("mcphub").setup(require("plugins.mcphub")["config"])
    end
  }
}
