# fff-snacks.nvim

A [snacks.nvim](https://github.com/folke/snacks.nvim) source for [fff.nvim](https://github.com/dmtrKovalenko/fff.nvim).

## Installation

```lua
return {
  {
    "dmtrKovalenko/fff.nvim",
    build = function()
      require("fff.download").download_or_build_binary()
    end,
    lazy = false, -- make fff initialize on startup
  },

  {
    "Yetso/fff-snacks.nvim",
    ---@module "fff-snacks"
    ---@type fff_snacks.Config
    opts = {
      -- Optional: default options for each picker
      -- FFFfiles = { ... },
      -- FFFgrep = { grep_mode = { "fuzzy", "regex", "plain" } },
    },
    keys = {
      {
        "ff",
        function()
          require("fff-snacks").find_files()
        end,
        desc = "FFF find files",
      },
      {
        "fw",
        function()
          require("fff-snacks").live_grep()
        end,
        desc = "FFF live grep",
      },
      {
        "fz",
        function()
          require("fff-snacks").live_grep({
            grep_mode = { "fuzzy", "plain", "regex" },
          })
        end,
        desc = "FFF live grep (fuzzy)",
      },
    },
  },
}
```

Calling `setup()` is optional. It only changes the default options.

## Pickers

The plugin registers two snacks picker sources:

| Source     | Lua                                | Description                         |
| ---------- | ---------------------------------- | ----------------------------------- |
| `FFFfiles` | `require("fff-snacks").find_files()` | Find files, ranked by fff frecency |
| `FFFgrep`  | `require("fff-snacks").live_grep()`  | Live grep using fff content search |

Both functions accept any `snacks.picker.Config` option, which overrides the defaults from `setup()`.
After the sources are registered, you can also open them with `Snacks.picker.pick("FFFfiles")`.

### Grep options

| Option                 | Default                            | Description                                                         |
| ---------------------- | ---------------------------------- | ------------------------------------------------------------------- |
| `grep_mode`            | fff's `grep.modes`, or `{ "plain", "regex", "fuzzy" }` | Grep modes. The first one is active.  |
| `classify_definitions` | fff's `grep.classify_definitions` (`true` by default) | Show definitions first, separated from the other matches |
| `page_size`            | `50`                               | Number of results requested from fff                                 |

Press `<S-Tab>` in the grep input to cycle through grep modes. The current mode is shown next to the title.

### Type Hints

The plugin provides LuaCATS annotations for type hints. Available types:

- `fff_snacks.Config` - Configuration object
- `fff_snacks.GrepConfig` - Configuration for the grep picker (extends `snacks.picker.Config`)
- `fff_snacks.GrepMode` - Union type: `"plain" | "regex" | "fuzzy"`
