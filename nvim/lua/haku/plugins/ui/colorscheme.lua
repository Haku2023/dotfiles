return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "macchiato",
        transparent_background = true,

        custom_highlights = function(colors)
          -- All accents sourced from the official Catppuccin Macchiato palette
          -- so the scheme stays in tune (lavender-tinted, warm) instead of
          -- clashing with arbitrary cold blues.
          return {
            -- Main readability
            Normal = { fg = colors.text, bg = "NONE" },
            NormalNC = { fg = colors.subtext1, bg = "NONE" },
            Comment = { fg = colors.overlay1, italic = true },

            -- Syntax contrast — mauve is the signature Macchiato accent
            Keyword = { fg = colors.mauve, bold = true },
            Statement = { fg = colors.mauve, bold = true },
            Conditional = { fg = colors.mauve, bold = true },
            Repeat = { fg = colors.mauve, bold = true },

            Function = { fg = colors.blue, italic = true },
            Identifier = { fg = colors.text },
            String = { fg = colors.green },
            Number = { fg = colors.peach },
            Type = { fg = colors.yellow, bold = true },
            Constant = { fg = colors.peach },
            Operator = { fg = colors.sky },

            -- Treesitter groups
            ["@keyword"] = { fg = colors.mauve, bold = true },
            ["@keyword.function"] = { fg = colors.mauve, bold = true },
            ["@keyword.return"] = { fg = colors.pink, bold = true },
            ["@function"] = { fg = colors.blue, italic = true },
            ["@function.call"] = { fg = colors.blue },
            ["@function.builtin"] = { fg = colors.sapphire, italic = true },
            ["@variable"] = { fg = colors.text },
            ["@variable.member"] = { fg = colors.lavender },
            ["@variable.parameter"] = { fg = colors.maroon, italic = true },
            ["@property"] = { fg = colors.teal },
            ["@string"] = { fg = colors.green },
            ["@type"] = { fg = colors.yellow, bold = true },
            ["@type.builtin"] = { fg = colors.yellow, italic = true },
            ["@constant"] = { fg = colors.peach },
            ["@constant.builtin"] = { fg = colors.peach, bold = true },
            ["@constructor"] = { fg = colors.sapphire },
            ["@operator"] = { fg = colors.sky },
            ["@punctuation.delimiter"] = { fg = colors.overlay2 },
            ["@punctuation.bracket"] = { fg = colors.overlay2 },

            -- UI — tinted from surface/accent so selections feel native
            CursorLine = { bg = colors.surface0 },
            CursorLineNr = { fg = colors.yellow, bold = true },
            LineNr = { fg = colors.overlay0 },
            Visual = { bg = colors.surface2 },
            Search = { bg = colors.yellow, fg = colors.crust, bold = true },
            IncSearch = { bg = colors.green, fg = colors.crust, bold = true },
            CurSearch = { bg = colors.peach, fg = colors.crust, bold = true },
          }
        end,
      })
      -- vim.cmd("colorscheme catppuccin")
    end,
  },
  { "rebelot/kanagawa.nvim", name = "kanagawa", priority = 1000 },
  {
    "folke/tokyonight.nvim",
    priority = 1000,
    config = function()
      local bg = "#011628"
      local bg_dark = "#011423"
      local bg_highlight = "#143652"
      local bg_search = "#0A64AC"
      local bg_visual = "#275378"
      local fg = "#CBE0F0"
      local fg_dark = "#B4D0E9"
      local fg_gutter = "#627E97"
      local border = "#547998"
      --haku check
      -- local colors = require("tokyonight.colors").setup()
      -- print(vim.inspect(colors))

      require("tokyonight").setup({
        -- fold <<<-- {{{
        style = "moon",
        transparent = true,
        styles = {
          sidebars = "transparent",
          float = "transparent",
        },

        -- transparent telescope including fzf
        on_highlights = function(hl, c)
          local prompt = "#CBE0F0"
          hl.TelescopeNormal = {
            -- bg = c.bg_dark,
            fg = prompt,
          }
          hl.TelescopeBorder = {
            -- bg = c.bg_dark,
            -- fg = c.bg_dark,
            fg = prompt,
          }
          hl.TelescopePromptNormal = {
            -- bg = prompt,
          }
          hl.TelescopePromptBorder = {
            -- bg = prompt,
            fg = prompt,
          }
          hl.TelescopePromptTitle = {
            -- bg = prompt,
            fg = prompt,
          }
          hl.TelescopePreviewTitle = {
            -- bg = c.bg_dark,
            -- fg = c.bg_dark,
            fg = prompt,
          }
          hl.TelescopeResultsTitle = {
            -- bg = c.bg_dark,
            -- fg = c.bg_dark,
            fg = prompt,
          }
          hl.String = { fg = c.green }
          hl["@constructor"] = { fg = c.green1 }
          -- hl.String = { fg = "#FEE2AD" }
          hl["@variable"] = { fg = c.orange, bold = false }
          hl["@variable.member"] = { fg = c.teal }
          hl["@property"] = { fg = c.teal }
          -- hl["@keyword"] = { italic = false, bold = true, fg = "#FFD369" }
          hl["@keyword"] = { italic = false, bold = true, fg = c.magenta }
          hl["Function"] = { bold = false, fg = c.yellow, italic = true }
        end,
        -- transparent colorscheme tokyonight
        on_colors = function(colors)
          colors.bg = bg
          colors.bg_dark = bg_dark
          colors.bg_float = bg_dark
          colors.bg_highlight = bg_highlight
          colors.bg_popup = bg_dark
          colors.bg_search = bg_search
          colors.bg_sidebar = bg_dark
          colors.bg_statusline = bg_dark
          colors.bg_visual = bg_visual
          colors.border = border
          colors.fg = fg
          colors.fg_dark = fg_dark
          colors.fg_float = fg
          colors.fg_gutter = fg_gutter
          colors.fg_sidebar = fg_dark
          -- colors.comment = "#93DA97"
          colors.comment = "#a4aacb"

          -- colors.comment = colors.comment
        end,
      })
      --fold <<< -- }}}

      -- vim.cmd("colorscheme tokyonight")
    end,
  },

  {
    "loctvl842/monokai-pro.nvim",
    priority = 1000,
    config = function()
      require("monokai-pro").setup({
        transparent_background = true,
        terminal_colors = true,
        devicons = true, -- highlight the icons of `nvim-web-devicons`
        styles = {
          comment = { italic = true, fg = "#a4aacb" },
          keyword = { italic = false }, -- any other keyword
          type = { italic = true }, -- (preferred) int, long, char, etc
          storageclass = { italic = true }, -- static, register, volatile, etc
          structure = { italic = true }, -- struct, union, enum, etc
          parameter = { italic = true }, -- parameter pass in function
          annotation = { italic = true },
          tag_attribute = { italic = true }, -- attribute of tag in reactjs
        },
        filter = "pro", -- classic | octagon | pro | machine | ristretto | spectrum
        -- Enable this will disable filter option
        day_night = {
          enable = false, -- turn off by default
          day_filter = "pro", -- classic | octagon | pro | machine | ristretto | spectrum
          night_filter = "spectrum", -- classic | octagon | pro | machine | ristretto | spectrum
        },
        inc_search = "background", -- underline | background
        background_clear = {
          -- "float_win",
          "toggleterm",
          "telescope",
          "which-key",
          "renamer",
          "notify",
          "nvim-tree",
          -- "neo-tree",
          "bufferline", -- better used if background of `neo-tree` or `nvim-tree` is cleared
        }, -- "float_win", "toggleterm", "telescope", "which-key", "renamer", "neo-tree", "nvim-tree", "bufferline"
        plugins = {
          bufferline = {
            underline_selected = false,
            underline_visible = false,
          },
          indent_blankline = {
            context_highlight = "default", -- default | pro
            context_start_underline = false,
          },
        },
        -- ---@param c Colorscheme
        -- override = function(c) end,
        -- ---@param cs Colorscheme
        -- ---@param p ColorschemeOptions
        -- ---@param Config MonokaiProOptions
        -- ---@param hp Helper
        -- override = function(cs: Colorscheme, p: ColorschemeOptions, Config: MonokaiProOptions, hp: Helper) end,
        --
        --
        -- ...
        -- --- @param filter "classic" | "machine" | "octagon" | "pro" | "ristretto" | "spectrum"
        -- overridePalette = function(filter)
        --   return {
        --     -- dark2 = "#101014",
        --     -- dark1 = "#16161E",
        --     -- background = "#1A1B26",
        --     -- text = "#C0CAF5",
        --     -- accent1 = "#f7768e",
        --     -- accent2 = "#7aa2f7",
        --     -- accent3 = "#e0af68",
        --     -- accent4 = "#9ece6a",
        --     -- accent5 = "#0DB9D7",
        --     -- accent6 = "#9d7cd8",
        --     -- dimmed1 = "#e0af68",
        --     -- light blue
        --     -- dimmed2 = "#90a4ff",
        --     dimmed2 = "#c0c0c0",
        --
        --     -- dimmed3 = "#363b54",
        --     -- dimmed4 = "#363b54",
        --     -- dimmed5 = "#16161e",
        --   }
        -- end,
        override_palette = function(filter)
          return {
            -- dark2 = "#101014",
            -- dark1 = "#16161E",
            -- background = "#1A1B26",
            -- text = "#C0CAF5",
            -- accent1 = "#ee6188", -- wild berry / rose
            -- accent2 = "#e89b6c", -- terracotta / clay
            -- accent3 = "#e6c384", -- honey / ochre
            -- accent4 = "#a8c66c", -- moss / sage
            -- accent5 = "#7bb0a8", -- sea glass / muted teal
            -- accent6 = "#a888f8", -- wisteria / lavender
            -- dimmed1 = "#9aa37f", -- lichen
            -- dimmed2 = "#8c9078", -- driftwood (comment fg)
            -- dimmed3 = "#3a4034", -- damp bark
            -- dimmed4 = "#2c3028", -- shadowed moss (indent guides)
            -- dimmed5 = "#181a15", -- forest floor
          }
        end,
        -- ...
        -- ...
        override = function(c)
          -- Detect OS
          local is_mac = vim.fn.has("macunix") == 1 or vim.fn.has("mac") == 1
          local is_wsl = vim.fn.has("wsl") == 1
          -- Alternative: local is_mac = vim.loop.os_uname().sysname == "Darwin"
          local overrides = {
            -- Normal = { bg = "#282c34" },
            IndentBlanklineChar = { fg = c.base.dimmed4 },
            Comment = { fg = c.base.dimmed2 },
            -- ["@string"] = { fg = "#93DA97" }, -- uses your palette
            -- ["@attribute"] = { fg = "#ffd76d" },
            -- ["@type.builtin"] = { fg = "#33c4dd" },
            -- ["@type.builtin"] = { fg = "#ff8700" },
            -- colors.comment = "#93DA97"
            -- colors.comment = "#a4aacb"
            --
          }
          if is_wsl then
            -- Mac-specific overrides
            overrides.Normal = { bg = "#282c34" } -- Example: different background
            -- Add more Mac-specific highlights here
          else
            -- Linux-specific overrides
            -- Add more Linux-specific highlights here
          end
          return overrides
        end,
        -- ...
      })

      vim.cmd("colorscheme monokai-pro-octagon")
      -- Floating window background
      -- vim.api.nvim_set_hl(0, "NormalFloat", {
      --   bg = "#1E1F24",
      -- })
      -- Visual mode selection
      vim.api.nvim_set_hl(0, "Visual", {
        bg = "#505566",
        -- bg = "#684B36",
      })
      vim.api.nvim_set_hl(0, "@lsp.typemod.variable.defaultLibrary.cpp", {
        fg = "#82CAFF",
      })
      -- vim.api.nvim_set_hl(0, "@function.fortran", { link = "@label.fortran" })
      vim.api.nvim_set_hl(0, "@function.fortran", { link = "@keyword" })
      vim.api.nvim_set_hl(0, "@keyword.type.fortran", { link = "@keyword" })
      vim.api.nvim_set_hl(0, "@keyword.function.fortran", { fg = "#EE6188", bold = true })
      vim.api.nvim_set_hl(0, "@attribute.fortran", { fg = "#EE6188", bold = true })
      vim.api.nvim_set_hl(0, "@type.builtin.fortran", { fg = "#bad761", bold = false, italic = true })
      vim.api.nvim_set_hl(0, "@module.fortran", { fg = "#A777ea", bold = true })
      vim.api.nvim_set_hl(0, "@function.builtin.fortran", { fg = "#A777ea", bold = true })
      vim.api.nvim_set_hl(0, "@label.fortran", { fg = "#9cd1bb", bold = true })
      vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#FFA500", bold = true })
      vim.api.nvim_set_hl(0, "@keyword", { fg = "#A777ea", bold = true })
      vim.api.nvim_set_hl(0, "@operator", { fg = "#fa99aa", bold = true })
      vim.api.nvim_set_hl(0, "@punctuation.special.fortran", { fg = "#ffaa00", bold = true })
      vim.api.nvim_set_hl(0, "@operator.pointer.fortran", { fg = "#af87ff", bold = true })
      -- vim.api.nvim_set_hl(0, "@punctuation.bracket", { fg = "#bad761" })
      -- vim.api.nvim_set_hl(0, "@operator", { fg = "#9cd1bb", bold = true })
      --"#2aceff","#ffaa00","#A777ea", "#A888F8","#A999F9","#ff8700"

      -- Search highlights: dark yellow background with white text
      vim.api.nvim_set_hl(0, "Search", { bg = "#A888F8", fg = "#FFFFFF", bold = true })
      -- vim.api.nvim_set_hl(0, "IncSearch", { bg = "#806600", fg = "#FFFFFF", bold = true })
      vim.api.nvim_set_hl(0, "IncSearch", { bg = "#82d600", fg = "#000000", bold = true })
      vim.api.nvim_set_hl(0, "CurSearch", { bg = "#9ACD32", fg = "#000000", bold = true })
      -- vim.api.nvim_set_hl(0, "CurSearch", { bg = "#33ee00", fg = "#000000", bold = true })

      -- vim.api.nvim_set_hl(0, "Search", { bg = "#00ff00", fg = "#000000" })
      --
      --=== Start OpenMP directives for C and C++
      vim.api.nvim_set_hl(0, "CppOpenMP", {
        fg = "#ffaa00",
        -- fg = "#00D3DC",
        bold = true,
        italic = false,
      })

      local group = vim.api.nvim_create_augroup("CppOpenMPHighlight", {
        clear = true,
      })

      vim.api.nvim_create_autocmd({ "BufWinEnter", "WinEnter", "FileType" }, {
        group = group,
        callback = function()
          -- Remove the previous match
          if vim.w.cpp_omp_id then
            pcall(vim.fn.matchdelete, vim.w.cpp_omp_id)
            vim.w.cpp_omp_id = nil
          end

          -- Add a new match for C/C++
          if vim.bo.filetype == "cpp" or vim.bo.filetype == "c" then
            vim.w.cpp_omp_id = vim.fn.matchadd("CppOpenMP", [[^\s*#\s*pragma\s\+omp\>.*]], 200)
          end
        end,
      })
      --=== End OpenMP directives for C and C++
    end,
  },
}
