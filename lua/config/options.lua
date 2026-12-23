-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.mousemoveevent = true
vim.opt.jumpoptions = "stack"
vim.opt.relativenumber = false

-- 未安装 clipboard-provider 时，交给 Neovim 自动检测剪贴板。
if vim.fn.executable("clipboard-provider") == 1 then
  -- 用参数列表直接执行，避免每次复制或粘贴都启动 shell。
  vim.g.clipboard = {
    name = "uniclipboard",
    copy = {
      ["+"] = { "clipboard-provider", "copy" },
      ["*"] = { "clipboard-provider", "copy" },
    },
    paste = {
      ["+"] = { "clipboard-provider", "paste" },
      ["*"] = { "clipboard-provider", "paste" },
    },
    cache_enabled = 1,
  }
end

vim.g.root_spec = { ".git", "lsp" }

vim.g.lazyvim_python_lsp = "ty"
