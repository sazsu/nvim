return {
  'fff.nvim',
  lazy = false,
  after = function()
    require('fff').setup({
      prompt = '> ',
      keymaps = {
        move_up = { '<Up>', '<C-p>' },
        move_down = { '<Down>', '<C-n>' },
      },
    })
  end,
  keys = {
    { '<leader>ff', function() require('fff').find_files() end, desc = 'FFFind files' },
    { '<leader>fg', function() require('fff').live_grep() end,  desc = 'LiFFFe grep' },
    {
      'fw',
      function() require('fff').live_grep_under_cursor() end,
      mode = { 'n', 'x' },
      desc = 'Search current word / selection',
    },
  },
}
