-- Bootstrap Lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-----------------------------------------------------------
-- Basic Options
-----------------------------------------------------------
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.termguicolors = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.wrap = false

-----------------------------------------------------------
-- Plugins
-----------------------------------------------------------
require("lazy").setup({

  -- Core
  { "nvim-lua/plenary.nvim" },

  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate"
  },

  {
    "nvim-lualine/lualine.nvim",
    config = function()
      require("lualine").setup({ options = { theme = "auto" } })
    end
  },

  -- Dracula Theme
  {
    "Mofiqul/dracula.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd([[colorscheme dracula]])
    end
  },

  -- Which-key
  {

  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    -- your configuration comes here
    -- or leave it empty to use the default settings
    -- refer to the configuration section below
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Local Keymaps (which-key)",
    },
  },
},  

  -- LSP support 
  {
      "neovim/nvim-lspconfig",
      config = function()
        local lspconfig = require("lspconfig") 
        lspconfig.pyright.setup({})
      end  
  },    


  -- Autocompletion
  {
     "hrsh7th/nvim-cmp",
     dependencies = {
       "hrsh7th/cmp-nvim-lsp",
       "hrsh7th/cmp-buffer",
       "hrsh7th/cmp-path",
       "hrsh7th/cmp-cmdline",
       "L3MON4D3/LuaSnip",
   },
  },

  -- File navigation
  { "preservim/nerdtree" },
  { "nvim-telescope/telescope.nvim" },

  -- Git
  { "tpope/vim-fugitive" },

  -- Python development
  { "neovim/nvim-lspconfig" },
  { "williamboman/mason.nvim", config = true },
  { "williamboman/mason-lspconfig.nvim", config = function()
      require("mason-lspconfig").setup({ ensure_installed = { "pyright" } })
      require("lspconfig").pyright.setup({})
    end
  },
  
  -- Floating Terminal
  { "akinsho/toggleterm.nvim", version = "*", config = function()
      require("toggleterm").setup({
        size = 15,
        open_mapping = [[<c-\>]],
        shade_terminals = true,
        direction = "float",
      })
    end
  },

-- Dashboard with Joker Logo + Keymap Cheat Sheet
{ 
  "nvimdev/dashboard-nvim",
  event = "VimEnter",
  config = function()
    local db = require("dashboard")
    db.setup({
      theme = "doom",
      config = {
        header = {
          "",
          "",
          "",
          "      ██╗ ██████╗ ██╗  ██╗███████╗██████╗ ",
          "      ██║██╔═══██╗██║ ██╔╝██╔════╝██╔══██╗",
          "      ██║██║   ██║█████╔╝ █████╗  ██████╔╝",
          " ██   ██║██║   ██║██╔═██╗ ██╔══╝  ██╔══██╗",
          " ╚█████╔╝╚██████╔╝██║  ██╗███████╗██║  ██║",
          "  ╚════╝  ╚═════╝ ╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝",
          "",
        },
        center = {
          { icon = "  ", desc = "New File              [Space]n", action = "enew" },
          { icon = "  ", desc = "Find File             [Space]ff", action = "Telescope find_files" },
          { icon = "  ", desc = "File Explorer         [Space]e", action = "NERDTreeToggle" },
          { icon = "  ", desc = "Recent Files          [Space]fr", action = "Telescope oldfiles" },
          { icon = "  ", desc = "Python Tools          [Space]pm", action = "Mason" },
          { icon = "  ", desc = "Update Plugins        [Space]pu", action = "Lazy sync" },
          { icon = "  ", desc = "Floating Term         Ctrl+\\", action = "ToggleTerm" },
          { icon = "󰍉  ", desc = "Search in Files       [Space]fg", action = "Telescope live_grep" },
          { icon = "  ", desc = "Git Status            [Space]gf", action = "Git" },
        },
        footer = {
          "",
          "Keymap Quick Reference:",
          "[Space]n   - New file",
          "[Space]ff  - Find file",
          "[Space]fr  - Recent files",
          "[Space]e   - Toggle NERDTree",
          "[Space]fg  - Search text",
          "[Space]gf  - Git status",
          "[Space]pm  - Mason (LSP/formatters)",
          "[Space]pu  - Update plugins",
          "Ctrl+\\     - Floating terminal",
          "",
        "Lazy.nvim + Arch Linux + Joker Mode 🃏"
        },
      },
    })
  end
 },
})


-----------------------------------------------------------
-- Keymaps (Leader key = Space)
-----------------------------------------------------------
local map = vim.keymap.set
local opts = { noremap = true, silent = true }
vim.g.mapleader = " "

-- File Navigation
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", opts)
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", opts)
map("n", "<leader>e", "<cmd>NERDTreeToggle<cr>", opts)
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", opts)

-- Git
map("n", "<leader>gf", "<cmd>Git<cr>", opts)

-- Terminal
map("n", "<C-\\>", "<cmd>ToggleTerm<cr>", opts)


-- Plugins
map("n", "<leader>pu", "<cmd>Lazy sync<cr>", opts)
map("n", "<leader>pm", "<cmd>Mason<cr>", opts)


