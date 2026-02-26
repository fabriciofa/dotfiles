map = vim.keymap.set

-- telescope
local telescope = require('telescope.builtin')
map('n', '<leader>ff', telescope.find_files, { desc = '[telescope] find files' })
map('n', '<leader>fg', telescope.live_grep, { desc = '[telescope] live grep' })
map('n', '<leader>fb', telescope.buffers, { desc = '[telescope] buffers' })
map('n', '<leader>fh', telescope.help_tags, { desc = '[telescope] help tags' })

