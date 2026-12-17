-- Install smart-splits.nvim and a backend
return {
  'smart-splits-nvim/smart-splits.nvim',
  version = '^3.0.0',
  dependencies = {
    { 'smart-splits-nvim/backend-zellij-lua', main = 'smart-splits-backend-zellij-lua' },
  },
  opts = {
    mux = { backend = 'smart-splits-backend-zellij-lua' },
  },
  keys = {
    -- Move between splits
    {
      '<A-h>',
      function()
        require('smart-splits').move_cursor_left()
      end,
      desc = 'Move left',
    },
    {
      '<A-j>',
      function()
        require('smart-splits').move_cursor_down()
      end,
      desc = 'Move down',
    },
    {
      '<A-k>',
      function()
        require('smart-splits').move_cursor_up()
      end,
      desc = 'Move up',
    },
    {
      '<A-l>',
      function()
        require('smart-splits').move_cursor_right()
      end,
      desc = 'Move right',
    },
  },
}
