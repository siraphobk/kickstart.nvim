-- octo.nvim: edit and review GitHub issues, pull requests, and discussions.
-- Requires the GitHub CLI (`gh`) to be installed and authenticated.
-- plenary.nvim and telescope.nvim are already installed in `init.lua`, which runs first.
vim.pack.add { 'https://github.com/pwntester/octo.nvim' }

require('octo').setup {
  picker = 'telescope',
  -- A bare `:Octo` opens a picker of all commands.
  enable_builtin = true,
  -- Open local files on the right side of review diffs, so LSP works. The checkout must match the PR head.
  use_local_fs = true,
}

vim.keymap.set('n', '<leader>oi', '<cmd>Octo issue list<CR>', { desc = 'Octo: List GitHub [I]ssues' })
vim.keymap.set('n', '<leader>op', '<cmd>Octo pr list<CR>', { desc = 'Octo: List GitHub [P]ull requests' })
vim.keymap.set('n', '<leader>od', '<cmd>Octo discussion list<CR>', { desc = 'Octo: List GitHub [D]iscussions' })
vim.keymap.set('n', '<leader>on', '<cmd>Octo notification list<CR>', { desc = 'Octo: List GitHub [N]otifications' })
vim.keymap.set(
  'n',
  '<leader>os',
  function() require('octo.utils').create_base_search_command { include_current_repo = true } end,
  { desc = 'Octo: [S]earch GitHub' }
)
