-- AstroUI provides the basis for configuring the AstroNvim User Interface
-- Configuration documentation can be found with `:h astroui`

---@type LazySpec
return {
  "AstroNvim/astroui",
  ---@type AstroUIOpts
  opts = {
    -- change colorscheme
    colorscheme = "gruvbox-baby",
    -- AstroUI allows you to easily modify highlight groups easily for any and all colorschemes
    highlights = {
      init = { -- this table overrides highlights in all themes
        -- Normal = { bg = "#000000" },
      },
      ["gruvbox-baby"] = function() -- a table of overrides/changes when applying the gruvbox-baby theme
        local c = require("gruvbox-baby.colors").config()
        return {
          SpellBad = { sp = c.error_red, undercurl = true },
          ColorColumn = { bg = c.background_light },
          CursorLineNr = { fg = c.soft_yellow },
          -- WinBar
          WinBar = { fg = c.milk, bg = c.background_light },
          WinBarNC = { fg = c.comment, bg = c.background_light },
          -- NeoTree
          NeoTreeFloatBorder = { fg = c.milk, bg = c.background_dark },
          NeoTreeFloatTitle = { fg = c.background_dark, bg = c.milk },
          NeoTreeFloatNormal = { fg = c.foreground, bg = c.background_dark },
          -- Snacks
          SnacksDashboardHeader = { fg = c.soft_yellow },
          -- TypeScript
          ["@tag.attribute.tsx"] = { fg = c.bright_yellow, italic = true },
          ["@tag.builtin.tsx"] = { link = "@tag" },
        }
      end,
    },
    status = {
      separators = {
        breadcrumbs = "  ",
      },
      providers = {
        lsp_client_names = {
          mappings = {
            copilot = "",
            emmet_ls = "",
            eslint = "󰱺",
            ocamllsp = "",
            prettierd = "",
            tailwindcss = "󱏿",
            vtsls = "󰛦",
            ["next-intl"] = "",
          },
        },
      },
    },
    -- Icons can be configured throughout the interface
    icons = {

      -- configure the loading of the lsp in the status line
      -- LSPLoading1 = "⠋",
      -- LSPLoading2 = "⠙",
      -- LSPLoading3 = "⠹",
      -- LSPLoading4 = "⠸",
      -- LSPLoading5 = "⠼",
      -- LSPLoading6 = "⠴",
      -- LSPLoading7 = "⠦",
      -- LSPLoading8 = "⠧",
      -- LSPLoading9 = "⠇",
      -- LSPLoading10 = "⠏",
    },
  },
}
