
local group = vim.api.nvim_create_augroup("UserConfig", {
  clear = true,
})

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = { "java", "lua", "rust", "nix", "json", "yaml", "toml"},
  callback = function()
    vim.opt_local.expandtab = true
  end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  callback = function()
    vim.highlight.on_yank()
  end,
})

