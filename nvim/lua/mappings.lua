local map = require('utils').map

-- common mappings
map('n', '<Leader>d', ':Bdelete<CR>', { silent = true })
map('n', '<Leader>t', ':tabclose<CR>', { silent = true })
map('n', '<Leader>T', ':tabnew<CR>', { silent = true })
map('v', '//', 'y/<C-R>"<CR>')
map('n', '<F8>', ':TagbarToggle<CR>', { silent = true })
map('n', '<F9>', ':set spell!<CR>', { silent = true })
map('t', '<Esc>', '<C-\\><C-n>', { silent = true })

-- NERDTree mappings
map('n', 'n<C-d>', ':NvimTreeClose<CR>', { silent = true })
map('n', 'n<C-f>', ':NvimTreeFindFile<CR>', { silent = true })
map('n', 'n<C-n>', ':NvimTreeOpen<CR>', { silent = true })
map('n', 'n<C-t>', ':NvimTreeToggle<CR>', { silent = true })

map('n', '<Leader>P', require("conform").format)

map('n', 'zR', require('ufo').openAllFolds)
map('n', 'zM', require('ufo').closeAllFolds)

-- leader xp -> paste registry to system clipboard
map("n", "<Leader>xp", ":call setreg('+', getreg('@'))<CR>", opts)
-- leader xc -> copy current path + line number to system clipboard
map("n", "<Leader>xc", ":call setreg('+', expand('%:.') .. ':' .. line('.'))<CR>", opts)
-- leader xf -> copy current path to system clipboard
map("n", "<Leader>xf", ":call setreg('+', expand('%:.'))<CR>", opts)
-- leader xn -> cpy just file name to system clipboard
map("n", "<Leader>xn", ":call setreg('+', expand('%:t'))<CR>", opts)
-- open tmux pane with path of current file:
map("n", "<leader>tm", ":let $VIM_DIR=expand('%:p:h')<CR>:silent !tmux split-window -hc $VIM_DIR<CR>", nosilent)

map('n', '<leader>S', '<cmd>lua require("grug-far").toggle_instance({ instanceName = "far", staticTitle = "Find and Replace" })<CR>', {
    desc = "Toggle GrugFar"
})
map('n', '<leader>sw', '<cmd>lua require("grug-far").open({ prefills = { search = vim.fn.expand("<cword>") } })<CR>', {
    desc = "Search current word"
})
map('v', '<leader>sw', ':<C-u>lua require("grug-far").with_visual_selection()<CR>', {
    desc = "Search current word"
})
map('n', '<leader>sp', '<cmd>lua require("grug-far").open({ prefills = { search = vim.fn.expand("<cword>"), paths = vim.fn.expand("%") } })<CR>', {
    desc = "Search on current file"
})

vim.cmd([[
" press <Tab> to expand or jump in a snippet. These can also be mapped separately
" via <Plug>luasnip-expand-snippet and <Plug>luasnip-jump-next.
imap <silent><expr> <Tab> luasnip#expandable() ? '<Plug>luasnip-expand-or-jump' : '<Tab>' 
" -1 for jumping backwards.

snoremap <silent> <C-b> <cmd>lua require('luasnip').jump(1)<Cr>
inoremap <silent> <C-b> <cmd>lua require('luasnip').jump(1)<Cr>
inoremap <silent> <C-z> <cmd>lua require('luasnip').jump(-1)<Cr>
snoremap <silent> <C-z> <cmd>lua require('luasnip').jump(-1)<Cr>

" For changing choices in choiceNodes (not strictly necessary for a basic setup).
imap <silent><expr> <C-n> luasnip#choice_active() ? '<Plug>luasnip-next-choice' : '<C-n>'
smap <silent><expr> <C-n> luasnip#choice_active() ? '<Plug>luasnip-next-choice' : '<C-n>'
imap <silent><expr> <C-p> luasnip#choice_active() ? '<Plug>luasnip-prev-choice' : '<C-p>'
smap <silent><expr> <C-p> luasnip#choice_active() ? '<Plug>luasnip-prev-choice' : '<C-p>'

]])

vim.g.doge_mapping = '<Leader>j'

map({ "n", "v" }, "gp", function()
  require"conform".format({ async = true })
end)

-- hop-nvim mappings
map("n", "<leader>hw", function()
  require"hop".hint_words()
end)
map("n", "<leader>hc", function()
  require"hop".hint_char1()
end)
map("n", "<leader>hC", function()
  require"hop".hint_char2()
end)

-- neotest mappings
map("n", "<leader>tt", function()
  require("neotest").run.run()
end)
map("n", "<leader>tT", function()
  require("neotest").run.run(vim.fn.expand("%"))
end)

-- dial.nvim mappings
map("n", "<C-a>", function()
    require("dial.map").manipulate("increment", "normal")
end)
map("n", "<C-x>", function()
    require("dial.map").manipulate("decrement", "normal")
end)
map("n", "g<C-a>", function()
    require("dial.map").manipulate("increment", "gnormal")
end)
map("n", "g<C-x>", function()
    require("dial.map").manipulate("decrement", "gnormal")
end)
map("v", "<C-a>", function()
    require("dial.map").manipulate("increment", "visual")
end)
map("v", "<C-x>", function()
    require("dial.map").manipulate("decrement", "visual")
end)
map("v", "g<C-a>", function()
    require("dial.map").manipulate("increment", "gvisual")
end)
map("v", "g<C-x>", function()
    require("dial.map").manipulate("decrement", "gvisual")
end)
