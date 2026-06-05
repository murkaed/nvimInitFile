return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  lazy = false,  -- загружаем сразу, чтобы модуль был доступен
  config = function()
    local ok, configs = pcall(require, "nvim-treesitter.configs")
    if not ok then
      vim.notify("nvim-treesitter.configs not found, skipping setup", vim.log.levels.WARN)
      return
    end
    configs.setup({
      ensure_installed = { "lua", "vim", "javascript", "typescript", "python", "go", "rust", "c" },
      auto_install = true,
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}
