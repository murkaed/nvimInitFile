-- ============================================================================
-- Базовые настройки
-- ============================================================================
vim.g.mapleader = " "          -- лидер (пробел)
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.mouse = 'a'
vim.opt.termguicolors = true
vim.g.mapleader = " "

-- ============================================================================
-- Установка lazy.nvim
-- ============================================================================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({ { "Failed to clone lazy.nvim:\n", "ErrorMsg" }, { out, "WarningMsg" }, { "\nPress any key to exit..." } }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- ============================================================================
-- Плагины
-- ============================================================================
require("lazy").setup({
  spec = {
    -- Тема TokyoNight
    { "folke/tokyonight.nvim", lazy = false, priority = 1000, opts = { style = "night" } },

    -- Иконки и строка статуса
    { "nvim-tree/nvim-web-devicons", lazy = true },
    { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" }, opts = { options = { theme = "tokyonight" } } },

    -- Вкладки
    { "akinsho/bufferline.nvim", dependencies = { "nvim-tree/nvim-web-devicons" }, opts = {} },

    -- Подсказки клавиш
    { "folke/which-key.nvim", opts = {} },

    -- LSP и автодополнение
    { "neovim/nvim-lspconfig", config = function() vim.lsp.enable({ "pyright", "ts_ls" }) end },
    { "williamboman/mason.nvim", opts = {} },
    { "williamboman/mason-lspconfig.nvim", opts = { ensure_installed = { "pyright", "ts_ls" } } },
    { "saghen/blink.cmp", version = "*", opts = {
        sources = { default = { "lsp", "path", "snippets", "buffer" } },
        keymap = { preset = "default" },
      }
    },

    -- Утилиты
    { "windwp/nvim-autopairs", opts = {} },
    { "numToStr/Comment.nvim", opts = {} },
    { "folke/todo-comments.nvim", opts = {} },
    { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" }, opts = {} },

    -- Trouble.nvim (диагностика)
    {
      "folke/trouble.nvim",
      lazy = false,
      dependencies = { "nvim-tree/nvim-web-devicons" },
      opts = {},
      keys = {
        { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Diagnostics (Trouble)" },
        { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Buffer Diagnostics (Trouble)" },
        { "<leader>cs", "<cmd>Trouble symbols toggle<CR>", desc = "Symbols (Trouble)" },
        { "<leader>cl", "<cmd>Trouble lsp toggle<CR>", desc = "LSP Definitions / references (Trouble)" },
        { "<leader>xL", "<cmd>Trouble loclist toggle<CR>", desc = "Location List (Trouble)" },
        { "<leader>xQ", "<cmd>Trouble qflist toggle<CR>", desc = "Quickfix List (Trouble)" },
      },
    },

    -- Git Signs (отображение изменений в коде)
    {
      "lewis6991/gitsigns.nvim",
      event = "VeryLazy",
      opts = {
        signs = {
          add = { text = "▌" },
          change = { text = "▌" },
          delete = { text = "" },
          topdelete = { text = "" },
          changedelete = { text = "~" },
        },
        on_attach = function(bufnr)
          local gs = package.loaded.gitsigns
          local map = vim.keymap.set
          map('n', ']h', gs.next_hunk, { buffer = bufnr, desc = "Next hunk" })
          map('n', '[h', gs.prev_hunk, { buffer = bufnr, desc = "Prev hunk" })
          map('n', '<leader>hs', gs.stage_hunk, { buffer = bufnr, desc = "Stage hunk" })
          map('n', '<leader>hr', gs.reset_hunk, { buffer = bufnr, desc = "Reset hunk" })
          map('n', '<leader>hp', gs.preview_hunk, { buffer = bufnr, desc = "Preview hunk" })
          map('n', '<leader>hb', function() gs.blame_line({ full = true }) end, { buffer = bufnr, desc = "Blame line" })
          map('n', '<leader>hd', gs.diffthis, { buffer = bufnr, desc = "Diff this" })
        end,
      },
    },
  },
  install = { colorscheme = { "habamax" } },
  checker = { enabled = true },
})

-- ============================================================================
-- Применение темы и подсветки после загрузки lazy.nvim
-- ============================================================================
vim.api.nvim_create_autocmd("User", {
  pattern = "LazyDone",
  callback = function()
    vim.cmd("syntax on")
    vim.cmd("colorscheme tokyonight")
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(buf) and vim.api.nvim_buf_get_option(buf, "buftype") == "" then
        vim.api.nvim_buf_call(buf, function() vim.cmd("syntax on") end)
      end
    end
  end,
})

-- Автокоманда для подсветки при входе в буфер
vim.api.nvim_create_autocmd({ "BufEnter", "BufRead", "BufNewFile" }, {
  pattern = "*",
  callback = function() vim.cmd("syntax on") end,
})

-- ============================================================================
-- Горячие клавиши
-- ============================================================================
local map = vim.keymap.set
map('n', '<leader>ff', '<cmd>Telescope find_files<CR>', { desc = "Find files" })
map('n', '<leader>fg', '<cmd>Telescope live_grep<CR>', { desc = "Live grep" })
map('n', '<leader>fb', '<cmd>Telescope buffers<CR>', { desc = "Find buffers" })
map('n', '<leader>fh', '<cmd>Telescope help_tags<CR>', { desc = "Help" })

vim.cmd("colorscheme tokyonight")
vim.cmd("syntax on")
