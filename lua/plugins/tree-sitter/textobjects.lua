return {
  'nvim-treesitter/nvim-treesitter-textobjects',
  dependencies = { 'nvim-treesitter/nvim-treesitter' },
  config = function()
    require('nvim-treesitter-textobjects').setup({
      select = {
        lookahead = true,
        selection_modes = {
          ['@parameter.outer'] = 'v', -- charwise
          ['@function.outer'] = 'V', -- linewise
          ['@class.outer'] = '<c-v>', -- blockwise
        },
        include_surrounding_whitespace = true,
      },
    })

    local select = require('nvim-treesitter-textobjects.select')
    local move = require('nvim-treesitter-textobjects.move')
    local swap = require('nvim-treesitter-textobjects.swap')

    -- Select
    vim.keymap.set({ 'x', 'o' }, 'af', function()
      select.select_textobject('@function.outer')
    end)
    vim.keymap.set({ 'x', 'o' }, 'if', function()
      select.select_textobject('@function.inner')
    end)
    vim.keymap.set({ 'x', 'o' }, 'ac', function()
      select.select_textobject('@class.outer')
    end)
    vim.keymap.set({ 'x', 'o' }, 'ic', function()
      select.select_textobject('@class.inner')
    end)
    vim.keymap.set({ 'x', 'o' }, 'as', function()
      select.select_textobject('@local.scope', 'locals')
    end)

    -- Swap
    vim.keymap.set('n', '<leader>wn', function()
      swap.swap_next('@parameter.inner')
    end)
    vim.keymap.set('n', '<leader>wp', function()
      swap.swap_previous('@parameter.inner')
    end)

    -- Move
    vim.keymap.set({ 'n', 'x', 'o' }, ']m', function()
      move.goto_next_start('@function.outer')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, ']]', function()
      move.goto_next_start('@class.outer')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, ']o', function()
      move.goto_next_start('@loop.*')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, ']s', function()
      move.goto_next_start('@local.scope', 'locals')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, ']z', function()
      move.goto_next_start('@fold', 'folds')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, ']M', function()
      move.goto_next_end('@function.outer')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '][', function()
      move.goto_next_end('@class.outer')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[m', function()
      move.goto_previous_start('@function.outer')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[[', function()
      move.goto_previous_start('@class.outer')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[M', function()
      move.goto_previous_end('@function.outer')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[]', function()
      move.goto_previous_end('@class.outer')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, ']d', function()
      move.goto_next('@conditional.outer')
    end)
    vim.keymap.set({ 'n', 'x', 'o' }, '[d', function()
      move.goto_previous('@conditional.outer')
    end)

    -- Repeatable moves
    local ts_repeat_move = require('nvim-treesitter-textobjects.repeatable_move')
    vim.keymap.set({ 'n', 'x', 'o' }, ';', ts_repeat_move.repeat_last_move_next)
    vim.keymap.set({ 'n', 'x', 'o' }, ',', ts_repeat_move.repeat_last_move_previous)
  end,
}
