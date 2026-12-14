---@module 'lazy'
---@type LazySpec
return {
  { -- You can easily change to a different colorscheme.
    -- Change the name of the colorscheme plugin below, and then
    -- change the command in the config to whatever the name of that colorscheme is.
    --
    -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
    'folke/tokyonight.nvim',
    priority = 1000, -- Make sure to load this before all the other start plugins.
    config = function()
      ---@diagnostic disable-next-line: missing-fields
      require('tokyonight').setup {
        style = 'night', -- Used when 'background' is dark
        light_style = 'day', -- Used when 'background' is light
        styles = {
          comments = { italic = false }, -- Disable italics in comments
        },
      }

      -- Load the colorscheme here.
      -- Plain 'tokyonight' follows the 'background' option, which Neovim sets
      -- from the terminal's background color. A suffixed name such as
      -- 'tokyonight-night' forces one style and ignores the terminal theme.
      vim.cmd.colorscheme 'tokyonight'
    end,
  },
}
-- vim: ts=2 sts=2 sw=2 et
