-- return {
--   "nvim-treesitter/nvim-treesitter",
--   lazy = false,
--   build = ":TSUpdate",
--   config = function()
--     if vim.loop.os_uname().sysname == "Windows_NT" then
--       require("nvim-treesitter.install").compilers = { "zig" }
--     else
--       -- Ensure treesitter compiles parsers for arm64 (system cc is universal binary)
--       require("nvim-treesitter.install").compilers = { "/usr/bin/cc" }
--     end
--     require("nvim-treesitter").install({
--       "python",
--       "powershell",
--       "json",
--       "javascript",
--       "typescript",
--       "tsx",
--       "toml",
--       "yaml",
--       "html",
--       "css",
--       "fortran",
--       "prisma",
--       "markdown",
--       "markdown_inline",
--       "svelte",
--       "graphql",
--       "bash",
--       "zsh",
--       "lua",
--       "vim",
--       "dockerfile",
--       "gitignore",
--       "query",
--       "vimdoc",
--       "c",
--       "cpp",
--       "latex",
--       "cmake",
--     })
--
--     -- use <bash> parser for <zsh> files
--     -- vim.treesitter.language.register("bash", "zsh")
--     vim.treesitter.language.register("bash", "sh")
--     vim.treesitter.language.register("html", "htmldjango")
--     vim.treesitter.language.register("cpp", "c++")
--     vim.treesitter.language.register("cpp", "foam")
--
--     -- Don't use tree-sitter for namelist files (causes errors with & syntax)
--     -- vim.treesitter.language.register("fortran", "namelist")
--
--     vim.filetype.add({
--       filename = {
--         ["skhdrc"] = "sh",
--         ["yabairc"] = "sh",
--         [".fortls"] = "json",
--       },
--       -- openfoam files added(notice there is default foam filetype detection)
--       pattern = {
--         [".*/0%.org/.*"] = "foam",
--         [".*/0%.orig/.*"] = "foam",
--         [".*/0/.*"] = "foam",
--         [".*/constant/.*"] = "foam",
--         [".*/system/.*"] = "foam",
--         [".*[Dd]ict.*"] = "foam", -- waveDict_curr_forw etc.
--         [".*[Pp]roperties.*"] = "foam",
--       },
--       extension = {
--         ejs = "html",
--         fypp = "fortran",
--         -- .nml is NOT Fortran source -> different filetype
--         nml = "namelist",
--         -- .in is ROMS input file
--         ["in"] = "ROMSin",
--       },
--     })
--
--     vim.api.nvim_create_autocmd("FileType", {
--       pattern = "codecompanion",
--       callback = function(ev)
--         vim.keymap.set("n", "gd", "<Nop>", { buffer = ev.buf, silent = true })
--       end,
--     })
--
--     -- Window-local matchadd() highlighting (below) must be decided from the
--     -- buffer actually shown in the *current window* -- NOT from the event
--     -- buffer. FileType/BufEnter also fire for buffers that aren't in the edit
--     -- window (e.g. Telescope's prompt and preview buffers), which would
--     -- otherwise clear the matches belonging to the real fortran window.
--     -- Returns the current window's filetype, or nil for floating windows
--     -- (Telescope) so their buffers never touch the edit window's matches.
--     local function active_ft()
--       local win = vim.api.nvim_get_current_win()
--       if vim.api.nvim_win_get_config(win).relative ~= "" then
--         return nil
--       end
--       return vim.bo[vim.api.nvim_win_get_buf(win)].filetype
--     end
--
--     -- Custom highlights for Fortran directives and OpenMP
--     -- fold <<<{{{
--     local fortran_groups = { fortranOpenMP = true, fortranDirective = true }
--
--     local function clear_fortran_matches()
--       for _, m in ipairs(vim.fn.getmatches()) do
--         if fortran_groups[m.group] then
--           pcall(vim.fn.matchdelete, m.id)
--         end
--       end
--     end
--
--     local function add_fortran_matches()
--       clear_fortran_matches()
--       vim.fn.matchadd("fortranOpenMP", "^\\s*!\\$.*", -1)
--       vim.fn.matchadd("fortranDirective", "^\\s*#.*", -1)
--     end
--
--     local function set_fortran_hl()
--       vim.api.nvim_set_hl(0, "fortranDirective", { fg = "#82d600", bold = true })
--       vim.api.nvim_set_hl(0, "fortranOpenMP", { fg = "#ffaa00", bold = true })
--     end
--     set_fortran_hl()
--
--     -- Re-apply highlight definitions on colorscheme reload
--     vim.api.nvim_create_autocmd("ColorScheme", { callback = set_fortran_hl })
--
--     -- Apply matches when entering a fortran buffer/window, clean up otherwise
--     vim.api.nvim_create_autocmd({ "FileType", "BufEnter", "BufWinEnter", "WinEnter" }, {
--       callback = function()
--         local ft = active_ft()
--         if ft == nil then
--           return -- floating window (Telescope): leave the edit window's matches alone
--         elseif ft == "fortran" then
--           add_fortran_matches()
--         else
--           clear_fortran_matches()
--         end
--       end,
--     })
--     --- fold >>>}}}
--
--     -- ROMS in filetype syntax highlighting
--     -- fold <<<{{{
--
--     -- Use IDs in a reserved range (1100-1199) to identify namelist matches
--     local roms_id_start = 2100
--     local roms_id_end = 2199
--
--     local function clear_romsin_matches()
--       for _, m in ipairs(vim.fn.getmatches()) do
--         if m.id >= roms_id_start and m.id <= roms_id_end then
--           pcall(vim.fn.matchdelete, m.id)
--         end
--       end
--     end
--
--     local function add_romsin_matches()
--       clear_romsin_matches()
--       local id = roms_id_start
--       local function roms_match(group, pattern, priority)
--         vim.fn.matchadd(group, pattern, priority, id)
--         id = id + 1
--       end
--       roms_match("Comment", "!.*$", 0)
--       roms_match("Comment", "#.*$", -10)
--       roms_match("String", '"[^"]*"', -10)
--       roms_match("String", "'[^']*'", -10)
--       roms_match("Number", "\\<\\d\\+\\>", -1)
--       roms_match("Number", "\\<\\d\\+\\.\\d\\+\\>", -1)
--       roms_match("Number", "\\<\\d\\+[eE][+-]\\?\\d\\+\\>", -1)
--       roms_match("Number", "\\<\\d\\+\\.\\d\\+[eE][+-]\\?\\d\\+\\>", -1)
--       roms_match("Number", "\\<\\d\\+\\.\\d\\+[dD][+-]\\?\\d\\+\\>", -1)
--       roms_match("Number", "\\<\\d\\+[dD][+-]\\?\\d\\+\\>", -1)
--       roms_match("Boolean", "\\<\\(T\\|F\\)\\>", -10)
--       roms_match("Operator", "=", -1)
--       roms_match("Operator", ",", -1)
--     end
--
--     -- Apply matches when entering a namelist buffer/window, clean up otherwise
--     vim.api.nvim_create_autocmd({ "FileType", "BufEnter", "WinEnter" }, {
--       callback = function()
--         local ft = active_ft()
--         if ft == nil then
--           return -- floating window (Telescope): leave the edit window's matches alone
--         elseif ft == "ROMSin" then
--           add_romsin_matches()
--         else
--           clear_romsin_matches()
--         end
--       end,
--     })
--     --- fold >>>}}}
--
--     -- Namelist filetype syntax highlighting
--     -- fold <<<{{{
--     vim.api.nvim_set_hl(0, "NamelistGroup", { fg = "#82d600", bold = true })
--
--     -- Use IDs in a reserved range (1100-1199) to identify namelist matches
--     local namelist_id_start = 1100
--     local namelist_id_end = 1199
--
--     local function clear_namelist_matches()
--       for _, m in ipairs(vim.fn.getmatches()) do
--         if m.id >= namelist_id_start and m.id <= namelist_id_end then
--           pcall(vim.fn.matchdelete, m.id)
--         end
--       end
--     end
--
--     local function add_namelist_matches()
--       clear_namelist_matches()
--       local id = namelist_id_start
--       local function nml_match(group, pattern, priority)
--         vim.fn.matchadd(group, pattern, priority, id)
--         id = id + 1
--       end
--       nml_match("Comment", "!.*$", 0)
--       nml_match("Comment", "#.*$", 0)
--       nml_match("NamelistGroup", "^&\\w\\+", -3)
--       nml_match("NamelistGroup", "^/", -3)
--       nml_match("String", '"[^"]*"', -1)
--       nml_match("String", "'[^']*'", -1)
--       nml_match("Number", "\\<\\d\\+\\>", -3)
--       nml_match("Number", "\\<\\d\\+\\.\\d\\+\\>", -3)
--       nml_match("Number", "\\<\\d\\+[eE][+-]\\?\\d\\+\\>", -3)
--       nml_match("Number", "\\<\\d\\+\\.\\d\\+[eE][+-]\\?\\d\\+\\>", -3)
--       nml_match("Number", "\\<\\d\\+\\.\\d\\+[dD][+-]\\?\\d\\+\\>", -3)
--       nml_match("Number", "\\<\\d\\+[dD][+-]\\?\\d\\+\\>", -3)
--       nml_match("Number", "-\\d\\+\\.\\d\\+[dD]\\?\\d\\+", -3)
--       nml_match("Boolean", "\\c\\.\\(true\\|false\\)\\.", -3)
--       nml_match("Operator", "=", -3)
--       nml_match("Operator", ",", -3)
--     end
--
--     -- Apply matches when entering a namelist buffer/window, clean up otherwise
--     vim.api.nvim_create_autocmd({ "FileType", "BufEnter", "WinEnter" }, {
--       callback = function()
--         local ft = active_ft()
--         if ft == nil then
--           return -- floating window (Telescope): leave the edit window's matches alone
--         elseif ft == "namelist" then
--           add_namelist_matches()
--         else
--           clear_namelist_matches()
--         end
--       end,
--     })
--     --- fold >>>}}}
--     ---
--     -- enable treesitter for all filetypes highlighting
--     vim.api.nvim_create_autocmd("FileType", {
--       pattern = "*",
--       callback = function()
--         pcall(vim.treesitter.start)
--       end,
--     })
--
--     -- enable treesitter for parser filetypes highlighting
--     -- local parsers = require("nvim-treesitter.parsers")
--     --
--     -- vim.api.nvim_create_autocmd("FileType", {
--     --   pattern = "*",
--     --   callback = function(args)
--     --     local ft = vim.bo[args.buf].filetype
--     --     if parsers.has_parser(ft) then
--     --       pcall(vim.treesitter.start, args.buf)
--     --     end
--     --   end,
--     -- })
--   end,
-- }
-- refine the fortran color problem, need
return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    if vim.loop.os_uname().sysname == "Windows_NT" then
      require("nvim-treesitter.install").compilers = { "zig" }
    else
      -- Ensure treesitter compiles parsers for arm64 (system cc is universal binary)
      require("nvim-treesitter.install").compilers = { "/usr/bin/cc" }
    end
    require("nvim-treesitter").install({
      "python",
      "powershell",
      "json",
      "javascript",
      "typescript",
      "tsx",
      "toml",
      "yaml",
      "html",
      "css",
      "fortran",
      "prisma",
      "markdown",
      "markdown_inline",
      "svelte",
      "graphql",
      "bash",
      "zsh",
      "lua",
      "vim",
      "dockerfile",
      "gitignore",
      "query",
      "vimdoc",
      "c",
      "cpp",
      "latex",
      "cmake",
      "glsl",
      "foam",
    })

    -- use <bash> parser for <zsh> files
    -- vim.treesitter.language.register("bash", "zsh")
    vim.treesitter.language.register("zsh", "zsh")
    vim.treesitter.language.register("bash", "sh")
    vim.treesitter.language.register("html", "htmldjango")
    vim.treesitter.language.register("cpp", "c++")
    -- vim.treesitter.language.register("cpp", "foam")

    -- Don't use tree-sitter for namelist files (causes errors with & syntax)
    -- vim.treesitter.language.register("fortran", "namelist")

    vim.filetype.add({
      filename = {
        ["skhdrc"] = "sh",
        ["yabairc"] = "sh",
        [".fortls"] = "json",
      },
      -- openfoam files added(notice there is default foam filetype detection)
      pattern = {
        [".*Work"] = "foam",
        [".*Post"] = "foam",
        [".*Dict"] = "foam",
        --   [".*/0%.org/.*"] = "foam",
        --   [".*/0%.orig/.*"] = "foam",
        --   [".*/0/.*"] = "foam",
        --   [".*/constant/.*"] = "foam",
        --   [".*/system/.*"] = "foam",
        --   [".*[Dd]ict.*"] = "foam", -- waveDict_curr_forw etc.
        --   [".*[Pp]roperties.*"] = "foam",
      },
      extension = {
        ejs = "html",
        fypp = "fortran",
        -- .nml is NOT Fortran source -> different filetype
        nml = "namelist",
        cuf = "fortran",
        -- .in is ROMS input file
        ["in"] = "ROMSin",
      },
    })

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "codecompanion",
      callback = function(ev)
        vim.keymap.set("n", "gd", "<Nop>", { buffer = ev.buf, silent = true })
      end,
    })

    -- Window-local matchadd() highlighting (below) must be decided from the
    -- buffer actually shown in the *current window* -- NOT from the event
    -- buffer. FileType/BufEnter also fire for buffers that aren't in the edit
    -- window (e.g. Telescope's prompt and preview buffers), which would
    -- otherwise clear the matches belonging to the real fortran window.
    -- Returns the current window's filetype, or nil for floating windows
    -- (Telescope) so their buffers never touch the edit window's matches.
    local function active_ft()
      local win = vim.api.nvim_get_current_win()
      if vim.api.nvim_win_get_config(win).relative ~= "" then
        return nil
      end
      return vim.bo[vim.api.nvim_win_get_buf(win)].filetype
    end

    -- Custom highlights for Fortran directives and OpenMP
    -- fold <<<{{{
    local fortran_groups = { fortranOpenMP = true, fortranDirective = true }

    local function clear_fortran_matches()
      for _, m in ipairs(vim.fn.getmatches()) do
        if fortran_groups[m.group] then
          pcall(vim.fn.matchdelete, m.id)
        end
      end
    end

    local function add_fortran_matches()
      clear_fortran_matches()
      vim.fn.matchadd("fortranOpenMP", "^\\s*!\\$.*", -1)
      vim.fn.matchadd("fortranDirective", "^\\s*#.*", -1)
    end

    local function set_fortran_hl()
      vim.api.nvim_set_hl(0, "fortranDirective", { fg = "#82d600", bold = true })
      vim.api.nvim_set_hl(0, "fortranOpenMP", { fg = "#ffaa00", bold = true })
    end
    set_fortran_hl()

    -- Re-apply highlight definitions on colorscheme reload
    vim.api.nvim_create_autocmd("ColorScheme", { callback = set_fortran_hl })

    -- Apply matches when entering a fortran buffer/window, clean up otherwise
    vim.api.nvim_create_autocmd({ "FileType", "BufEnter", "BufWinEnter", "WinEnter" }, {
      callback = function()
        local ft = active_ft()
        if ft == nil then
          return -- floating window (Telescope): leave the edit window's matches alone
        elseif ft == "fortran" then
          add_fortran_matches()
        else
          clear_fortran_matches()
        end
      end,
    })
    --- fold >>>}}}

    -- ROMS in filetype syntax highlighting
    -- fold <<<{{{

    -- Track only the matches owned by this highlighter in each window.
    local function clear_romsin_matches()
      for _, id in ipairs(vim.w.romsin_match_ids or {}) do
        pcall(vim.fn.matchdelete, id)
      end
      vim.w.romsin_match_ids = {}
    end

    local function add_romsin_matches()
      clear_romsin_matches()
      local ids = {}
      local function roms_match(group, pattern, priority)
        ids[#ids + 1] = vim.fn.matchadd(group, pattern, priority)
        vim.w.romsin_match_ids = ids
      end
      roms_match("Comment", "!.*$", 0)
      roms_match("Comment", "#.*$", -10)
      roms_match("String", '"[^"]*"', -10)
      roms_match("String", "'[^']*'", -10)
      roms_match("Number", "\\<\\d\\+\\>", -1)
      roms_match("Number", "\\<\\d\\+\\.\\d\\+\\>", -1)
      roms_match("Number", "\\<\\d\\+[eE][+-]\\?\\d\\+\\>", -1)
      roms_match("Number", "\\<\\d\\+\\.\\d\\+[eE][+-]\\?\\d\\+\\>", -1)
      roms_match("Number", "\\<\\d\\+\\.\\d\\+[dD][+-]\\?\\d\\+\\>", -1)
      roms_match("Number", "\\<\\d\\+[dD][+-]\\?\\d\\+\\>", -1)
      roms_match("Boolean", "\\<\\(T\\|F\\)\\>", -10)
      roms_match("Operator", "=", -1)
      roms_match("Operator", ",", -1)
    end

    -- Apply matches when entering a namelist buffer/window, clean up otherwise
    vim.api.nvim_create_autocmd({ "FileType", "BufEnter", "WinEnter" }, {
      callback = function()
        local ft = active_ft()
        if ft == nil then
          return -- floating window (Telescope): leave the edit window's matches alone
        elseif ft == "ROMSin" then
          add_romsin_matches()
        else
          clear_romsin_matches()
        end
      end,
    })
    --- fold >>>}}}

    -- Namelist filetype syntax highlighting
    -- fold <<<{{{
    vim.api.nvim_set_hl(0, "NamelistGroup", { fg = "#82d600", bold = true })

    -- Track only the matches owned by this highlighter in each window.
    local function clear_namelist_matches()
      for _, id in ipairs(vim.w.namelist_match_ids or {}) do
        pcall(vim.fn.matchdelete, id)
      end
      vim.w.namelist_match_ids = {}
    end

    local function add_namelist_matches()
      clear_namelist_matches()
      local ids = {}
      local function nml_match(group, pattern, priority)
        ids[#ids + 1] = vim.fn.matchadd(group, pattern, priority)
        vim.w.namelist_match_ids = ids
      end
      nml_match("Comment", "!.*$", 0)
      nml_match("Comment", "#.*$", 0)
      nml_match("NamelistGroup", "^&\\w\\+", -3)
      nml_match("NamelistGroup", "^/", -3)
      nml_match("String", '"[^"]*"', -1)
      nml_match("String", "'[^']*'", -1)
      nml_match("Number", "\\<\\d\\+\\>", -3)
      nml_match("Number", "\\<\\d\\+\\.\\d\\+\\>", -3)
      nml_match("Number", "\\<\\d\\+[eE][+-]\\?\\d\\+\\>", -3)
      nml_match("Number", "\\<\\d\\+\\.\\d\\+[eE][+-]\\?\\d\\+\\>", -3)
      nml_match("Number", "\\<\\d\\+\\.\\d\\+[dD][+-]\\?\\d\\+\\>", -3)
      nml_match("Number", "\\<\\d\\+[dD][+-]\\?\\d\\+\\>", -3)
      nml_match("Number", "-\\d\\+\\.\\d\\+[dD]\\?\\d\\+", -3)
      nml_match("Boolean", "\\c\\.\\(true\\|false\\)\\.", -3)
      nml_match("Operator", "=", -3)
      nml_match("Operator", ",", -3)
    end

    -- Apply matches when entering a namelist buffer/window, clean up otherwise
    vim.api.nvim_create_autocmd({ "FileType", "BufEnter", "WinEnter" }, {
      callback = function()
        local ft = active_ft()
        if ft == nil then
          return -- floating window (Telescope): leave the edit window's matches alone
        elseif ft == "namelist" then
          add_namelist_matches()
        else
          clear_namelist_matches()
        end
      end,
    })
    --- fold >>>}}}
    ---
    -- enable treesitter for all filetypes highlighting
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "*",
      callback = function()
        pcall(vim.treesitter.start)
      end,
    })

    -- enable treesitter for parser filetypes highlighting
    -- local parsers = require("nvim-treesitter.parsers")
    --
    -- vim.api.nvim_create_autocmd("FileType", {
    --   pattern = "*",
    --   callback = function(args)
    --     local ft = vim.bo[args.buf].filetype
    --     if parsers.has_parser(ft) then
    --       pcall(vim.treesitter.start, args.buf)
    --     end
    --   end,
    -- })
  end,
}
