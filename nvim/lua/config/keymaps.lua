map = vim.keymap.set
buf = vim.lsp.buf

-- nvim 
map("n", "<leader>q", "<cmd> bdelete <CR>", { desc = "close selected buffer" })
map("n", "<leader>sv", "<cmd> vsplit <CR>", { desc = "split vertically" })
map("n", "<leader>sh", "<cmd> split <CR>", { desc = "split horizontally" })

-- nvim-tree
map("n", "<C-n>", "<cmd> NvimTreeToggle <CR>", { desc = "[nvim-tree] toggle on/off" })

-- telescope
local telescope = require("telescope.builtin")
map("n", "<leader>ff", telescope.find_files, { desc = "[telescope] find files" })
map("n", "<leader>fg", telescope.live_grep, { desc = "[telescope] live grep" })
map("n", "<leader>fb", telescope.buffers, { desc = "[telescope] buffers" })
map("n", "<leader>fh", telescope.help_tags, { desc = "[telescope] help tags" })

-- lsp
map("n", "K", buf.hover, { desc = "[lsp] display information under cursor " })
map("n", "gd", buf.definition, { desc = "[lsp] goto definition" })
map("n", "<leader>ca", buf.code_action, { desc = "[lsp] show code actions" })

-- none-ls
map("n", "<leader>cf", buf.format, { desc = "[none-ls] format code" })

-- bufferline
map("n", ">", "<cmd> BufferLineCycleNext <CR>", { desc = "[bufferline] cycle next buffer" })
map("n", "<", "<cmd> BufferLineCyclePrev <CR>", { desc = "[bufferline] cycle prev buffer" })

-- toggleterm
map("n", "<leader>T", "<cmd> ToggleTerm  <CR>", { desc = "[toggleterm] toggle terminal"})
