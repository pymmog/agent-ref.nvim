# agent-ref.nvim

A lightweight Neovim plugin that copies `file:line` references to your clipboard from visual selections — handy for pasting into Claude, GitHub issues, code reviews, etc.

## Features

- Select lines in visual mode and copy a reference like `src/main.lua:12-25`
- Path is relative to your current working directory
- Fully configurable keymap and clipboard register

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "pymmog/agent-ref.nvim",
  keys = {
    { "<leader>yr", mode = "v", desc = "Copy file:lines ref" },
  },
  opts = {},
}
```

### [LazyVim](https://www.lazyvim.org/) (extras-style)

Add to `~/.config/nvim/lua/plugins/agent-ref.lua`:

```lua
return {
  {
    "pymmog/agent-ref.nvim",
    keys = {
      { "<leader>yr", mode = "v", desc = "Copy file:lines ref" },
    },
    opts = {},
  },
}
```

## Configuration

```lua
require("agent-ref").setup({
  keymap  = "<leader>yr", -- keymap in visual mode
  register = "+",         -- clipboard register ("+" = system clipboard)
  notify  = true,         -- show notification after copy
})
```

## Usage

1. Enter **visual mode** (`v` / `V`) and select one or more lines.
2. Press `<leader>yr`.
3. A reference like `lua/agent-ref/init.lua:5-18` is copied to your system clipboard.

## License

MIT
