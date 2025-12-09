# zedlight.nvim

A modern Neovim theme inspired by Zed's One Light color scheme, featuring comprehensive support for Treesitter, LSP semantic tokens, and popular plugins.

## Features

- 🎨 Based on Zed One Light color scheme
- 🌲 Full Treesitter support with modern @ groups
- 🔍 LSP semantic token highlighting
- 🔌 14+ plugin integrations
- 💻 Terminal color support
- 🪟 Configurable transparency
- ⚙️ Customizable styles (italic, bold, etc.)
- 🎯 Optimized for lazy.nvim

## Requirements

- Neovim >= 0.9.0
- `termguicolors` enabled

## Installation

### lazy.nvim

```lua
{
  "anchietajunior/zedlight.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    -- your configuration here (optional)
  },
  config = function(_, opts)
    require("zedlight").setup(opts)
    vim.cmd([[colorscheme zedlight]])
  end,
}
```

### packer.nvim

```lua
use {
  "yourusername/zedlight.nvim",
  config = function()
    require("zedlight").setup()
    vim.cmd([[colorscheme zedlight]])
  end
}
```

### vim-plug

```vim
Plug 'yourusername/zedlight.nvim'
```

Then in your `init.lua` or `init.vim`:

```lua
require("zedlight").setup()
vim.cmd([[colorscheme zedlight]])
```

## Configuration

### Default Options

```lua
require("zedlight").setup({
  transparent = false,           -- Enable transparent background
  terminal_colors = true,        -- Configure terminal colors
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
    functions = {},
    variables = {},
    sidebars = "dark",           -- "dark" or "transparent"
    floats = "dark",             -- "dark" or "transparent"
  },
  plugins = {
    all = package.loaded.lazy == nil,
    auto = true,
    -- Specific plugins can be disabled:
    -- telescope = false,
  },
  on_colors = function(colors)
    -- Modify colors before applying
    -- colors.syntax.keyword = "#ff0000"
  end,
  on_highlights = function(highlights, colors)
    -- Modify highlights after they're generated
    -- highlights.Comment = { fg = colors.syntax.comment, italic = true }
  end,
})
```

### Screenshots

<img width="1470" height="956" alt="Screenshot 2025-12-08 at 23 37 07" src="https://github.com/user-attachments/assets/dfb7e69f-7f64-4dcd-854a-d3d7f292c5cd" />

<img width="1470" height="956" alt="Screenshot 2025-12-08 at 23 37 22" src="https://github.com/user-attachments/assets/e1d4828d-a983-4f15-81d0-73df15ce10da" />


#### Transparent Background

```lua
require("zedlight").setup({
  transparent = true,
  styles = {
    sidebars = "transparent",
    floats = "transparent",
  },
})
```

#### Custom Styles

```lua
require("zedlight").setup({
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
    functions = { italic = true, bold = true },
    variables = {},
  },
})
```

#### Color Overrides

```lua
require("zedlight").setup({
  on_colors = function(colors)
    colors.syntax.keyword = "#9b59b6"  -- Change keyword color to purple
    colors.status.error = "#e74c3c"    -- Change error color
  end,
})
```

#### Highlight Overrides

```lua
require("zedlight").setup({
  on_highlights = function(hl, colors)
    hl.Comment = { fg = colors.ui.text_muted, italic = false }
    hl["@function"] = { fg = colors.syntax.func, bold = true }
  end,
})
```

## Plugin Integration

### Lualine

```lua
require('lualine').setup({
  options = {
    theme = require('zedlight').lualine()
  }
})
```

### Supported Plugins

- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
- [which-key.nvim](https://github.com/folke/which-key.nvim)
- [nvim-notify](https://github.com/rcarriga/nvim-notify)
- [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)
- [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)
- [bufferline.nvim](https://github.com/akinsho/bufferline.nvim)
- [alpha-nvim](https://github.com/goolord/alpha-nvim)
- [lazy.nvim](https://github.com/folke/lazy.nvim)
- [mason.nvim](https://github.com/williamboman/mason.nvim)
- [mini.nvim](https://github.com/echasnovski/mini.nvim)
- [nvim-navic](https://github.com/SmiteshP/nvim-navic)

## Color Palette

Access the color palette programmatically:

```lua
local colors = require("zedlight.palette").setup()

print(colors.syntax.keyword)     -- "#a449ab"
print(colors.syntax.string)      -- "#649f57"
print(colors.syntax.func)        -- "#5b79e3"
print(colors.status.error)       -- "#d36151"
```

### Main Colors

| Element | Color | Hex |
|---------|-------|-----|
| Background | ![#fafafa](https://via.placeholder.com/15/fafafa/fafafa.png) | `#fafafa` |
| Foreground | ![#242529](https://via.placeholder.com/15/242529/242529.png) | `#242529` |
| Keyword | ![#a449ab](https://via.placeholder.com/15/a449ab/a449ab.png) | `#a449ab` |
| String | ![#649f57](https://via.placeholder.com/15/649f57/649f57.png) | `#649f57` |
| Function | ![#5b79e3](https://via.placeholder.com/15/5b79e3/5b79e3.png) | `#5b79e3` |
| Type | ![#3882b7](https://via.placeholder.com/15/3882b7/3882b7.png) | `#3882b7` |
| Number | ![#ad6e25](https://via.placeholder.com/15/ad6e25/ad6e25.png) | `#ad6e25` |
| Comment | ![#a2a3a7](https://via.placeholder.com/15/a2a3a7/a2a3a7.png) | `#a2a3a7` |

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

MIT License - see [LICENSE](LICENSE) for details

## Acknowledgments

- Inspired by [Zed](https://zed.dev/) editor's One Light theme
- Based on the original [Atom One Light](https://github.com/atom/one-light-syntax) theme
- Structure inspired by [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) and [catppuccin](https://github.com/catppuccin/nvim)
