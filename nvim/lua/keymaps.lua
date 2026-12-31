-- バッファ移動
vim.keymap.set('n', '<C-j>', ':bprev<CR>', { silent = true})
vim.keymap.set('n', '<C-k>', ':bnext<CR>', { silent = true})

vim.keymap.set("n", " ", "<Nop>", { silent = true, remap = false })
vim.g.mapleader = " "

vim.keymap.set('n', '<Leader>r', function()
  local filetype = vim.bo.filetype
  if filetype == 'tex' then
    require('tex_runner').compile()
  elseif filetype == 'markdown' then
    require('md_runner').compile()
  else
    vim.notify("No compiler for " .. filetype, vim.log.levels.WARN)
  end
end, { silent = true})

vim.keymap.set('n', '<Leader>p', function()
  if vim.bo.filetype == 'markdown' then
    require('md_runner').preview()
  else
    vim.notify("No previewer for " .. vim.bo.filetype, vim.log.levels.WARN)
  end
end, { silent = true })
