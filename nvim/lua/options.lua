-- インデント
vim.opt.autoindent = true 
vim.opt.smartindent = true
vim.opt.expandtab = true 
vim.opt.shiftwidth = 2 
vim.opt.softtabstop = 2
vim.opt.tabstop = 2

-- 検索
vim.opt.hlsearch = true -- 強調表示
vim.opt.incsearch = true -- リアルタイム表示
vim.opt.smartcase = true -- 大文字小文字を区別しない

-- 表示
vim.opt.cursorline = true 
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.showcmd = true
vim.opt.termguicolors = true
vim.opt.title = true
vim.opt.wrap = true

-- ファイル
vim.opt.autoread = true -- 外部変更を自動読み込み
vim.opt.hidden = true -- バッファ切り替え時の警告を無効化
vim.opt.swapfile = false
