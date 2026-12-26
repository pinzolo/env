-- 軽い編集用の設定。できるだけ Neovim の標準機能で構成する

vim.g.mapleader = ' '

-- 表示
vim.o.number = true
vim.o.cursorline = true
vim.o.signcolumn = 'yes'
vim.o.scrolloff = 5
vim.o.list = true
vim.o.listchars = 'tab:» ,trail:·,nbsp:␣'

-- 編集
vim.o.expandtab = true
vim.o.tabstop = 2
vim.o.shiftwidth = 0 -- tabstop に合わせる
vim.o.clipboard = 'unnamedplus' -- ヤンクとペーストにシステムのクリップボードを使う
vim.o.undofile = true -- 閉じた後も undo できるようにする
vim.o.confirm = true -- 未保存で閉じるときは、エラーにせず確認する
vim.o.fileencodings = 'ucs-bom,utf-8,euc-jp,cp932'

-- 検索
vim.o.ignorecase = true
vim.o.smartcase = true

-- ウィンドウ分割
vim.o.splitright = true
vim.o.splitbelow = true

-- プラグイン（更新は :lua vim.pack.update()）
vim.pack.add({
  'https://github.com/kylechui/nvim-surround', -- ys / cs / ds で囲む文字を操作する
})

-- キー割り当て
vim.keymap.set('n', '<Esc>', '<Cmd>nohlsearch<CR>', { desc = '検索のハイライトを消す' })
vim.keymap.set('n', '<Leader>w', '<Cmd>write<CR>', { desc = '保存' })
vim.keymap.set('n', '<Leader>e', '<Cmd>Explore<CR>', { desc = 'ファイル一覧を開く' })

local group = vim.api.nvim_create_augroup('config', {})

vim.api.nvim_create_autocmd('TextYankPost', {
  group = group,
  desc = 'ヤンクした範囲を一瞬光らせる',
  callback = function()
    vim.hl.hl_op()
  end,
})

vim.api.nvim_create_autocmd('BufReadPost', {
  group = group,
  desc = '前回のカーソル位置に戻る',
  callback = function(ev)
    if vim.bo[ev.buf].filetype:match('^git') then
      return
    end
    local line = vim.api.nvim_buf_get_mark(ev.buf, '"')[1]
    if line > 0 and line <= vim.api.nvim_buf_line_count(ev.buf) then
      vim.cmd('normal! g`"')
    end
  end,
})
