# mirage.nvim

A dark Neovim colorscheme based on the Ayu Mirage palette.
Needs Neovim 0.12 or newer (for `vim.pack`).

## Install

```lua
vim.pack.add({ "https://github.com/SetToNiko/mirage.nvim" })

require("mirage").setup({}) -- optional, see Options

vim.cmd.colorscheme("mirage")
```

## Options

Every option is optional. These are the defaults:

```lua
require("mirage").setup({
  transparent = false,     -- true: no background, so the terminal shows through
  italic_comments = false, -- comments in italic
  bold_keywords = false,   -- if / for / return in bold
  palette = {},            -- change colours, e.g. { bg = "#1a1e29" }
  overrides = {},          -- change highlight groups (see below)
})
```

`overrides` takes a table of groups:

```lua
overrides = {
  Comment = { fg = "#888888" },
},
```

Or a function that gets the palette, so you can use Mirage's own colours:

```lua
overrides = function(p)
  return { LineNr = { fg = p.blue } }
end,
```

Call `setup()` before `colorscheme`. If you call it again later, the theme
updates at once.

## Palette

| Name | Colour | Used for |
|---|---|---|
| `bg` | `#1f2430` | the main editor background |
| `bg_light` | `#282c37` | cursor line, line numbers, floats, popup menu |
| `bg_lighter` | `#393d46` | visual selection, status line |
| `comment` | `#7e7f80` | comments, line numbers |
| `fg_dim` | `#939392` | less important text, delimiters |
| `fg` | `#cccac2` | normal text |
| `red` | `#ed8274` | variables, tags, errors |
| `orange` | `#f4a771` | numbers, constants |
| `yellow` | `#facc6e` | types, warnings |
| `green` | `#87d96c` | strings |
| `cyan` | `#90e1c6` | special characters, operators |
| `blue` | `#6dcbfa` | functions |
| `purple` | `#dabafa` | keywords |

## Supported plugins

Groups are set for Neovim's built-in UI, syntax, treesitter, LSP and
diagnostics, and for:

- mini.nvim: completion, diff, git, hipatterns, icons, indentscope, notify,
  snippets, statusline
- nvim-cmp
- neo-tree.nvim
- telescope.nvim
- mason.nvim
- render-markdown.nvim

Other plugins still work. Most link their groups to built-in ones, so they
use Mirage's colours. To change one, find its group with `:Inspect` and add it
to `overrides`.

## Editing the theme

```
colors/mirage.lua        Neovim runs this on :colorscheme mirage
lua/mirage/init.lua      setup() and the code that applies the colours
lua/mirage/palette.lua   the colours
lua/mirage/groups.lua    which colour goes where
```

To work on it, clone the repo and load it from disk instead of `vim.pack.add`:

```lua
vim.opt.runtimepath:prepend("~/mirage.nvim")
vim.cmd.colorscheme("mirage")
```

Edit `palette.lua` or `groups.lua`, save, and run `:ReloadColors` to see the
change without a restart.

This theme uses the layout of
[colorscheme-template.nvim](https://github.com/SetToNiko/colorscheme-template.nvim),
which has a step-by-step guide for making your own.
