local path = vim.fn.stdpath("config") .. "/lua/haku/data/lang-slots_data.lua"
local disk_snapshot = vim.fn.readfile(path)
-- same with
-- local slots = vim.json.decode(table.concat(vim.fn.readfile(path),'\n'))
-- readfile returns a table of lists
-- concatenate to a string, then decode json
local slots = dofile(path)
local function save_lang_slots(lang, desc, text)
  -- add slots contents
  local ok, err = pcall(function()
    if not vim.deep_equal(vim.fn.readfile(path), disk_snapshot) then
      error("lang slots changed on disk; restart or reload before saving")
    end

    local updated = vim.deepcopy(slots)
    updated[lang] = updated[lang] or {}
    updated[lang][desc] = text
    local source = "return " .. vim.inspect(updated)
    if vim.fn.writefile(source, path) ~= 0 then
      error("Could not write " .. path)
    end
    slots = updated
    disk_snapshot = vim.fn.readfile(path)
  end)

  if not ok then
    vim.notify(tostring(err), vim.log.levels.ERROR)
    return false
  end

  vim.notify("Lang slots saved to " .. path)
  return true
end
local function paste_from_preview(lang)
  local pickers = require("telescope.pickers")
  local finders = require("telescope.finders")
  local conf = require("telescope.config").values
  local actions = require("telescope.actions")
  local action_state = require("telescope.actions.state")
  local previewers = require("telescope.previewers")

  -- local self var
  -- local data = vim.json.decode(disk_snapshot)
  -- local slot_paste = data[lang]
  local slot_paste = slots[lang] or {}
  local entries = {}
  for desc, content in pairs(slot_paste) do
    if content ~= "" then
      table.insert(entries, { desc = desc, content = content })
    end
  end

  pickers
    .new({}, {
      prompt_title = lang:sub(1, 1):upper() .. lang:sub(2) .. " Slots",
      finder = finders.new_table({
        results = entries,
        entry_maker = function(e)
          -- results list stays one line per slot; full content goes to preview
          -- local first = vim.split(e.content, "\n", { plain = true })[1]
          local display = string.format("%s", e.desc)
          return { value = e, display = display, ordinal = display }
        end,
      }),
      sorter = conf.generic_sorter({}),
      previewer = previewers.new_buffer_previewer({
        title = "Slot Contents",
        define_preview = function(self, entry)
          local lines = vim.split(entry.value.content, "\n", { plain = true })
          local preview_buf = self.state.bufnr
          local desc = entry.value.desc:lower()
          local lang_hl
          vim.api.nvim_buf_set_lines(preview_buf, 0, -1, false, lines)
          if lang == "c++" then
            lang_hl = "cpp"
          elseif lang == "react" then
            lang_hl = "typescriptreact"
          elseif lang == "CMake" and desc:find("json", 1, true) then
            lang_hl = "json"
          else
            lang_hl = lang:lower()
          end
          require("telescope.previewers.utils").highlighter(preview_buf, lang_hl)
        end,
      }),
      attach_mappings = function(bufnr, map)
        actions.select_default:replace(function()
          actions.close(bufnr)
          local sel = action_state.get_selected_entry()
          if sel then
            vim.api.nvim_put(vim.split(sel.value.content, "\n", { plain = true }), "l", true, false)
          end
        end)
        local mappings = {
          ["<C-o>"] = "new",
          ["<C-x>"] = "new",
          ["<C-v>"] = "vnew",
        }
        for key, command in pairs(mappings) do
          map({ "i", "n" }, key, function()
            local sel = action_state.get_selected_entry()
            if not sel then
              return
            end

            local desc = sel.value.desc
            local lines = vim.split(sel.value.content, "\n", { plain = true })
            actions.close(bufnr)

            vim.cmd(command)
            local edit_buf = vim.api.nvim_get_current_buf()
            vim.api.nvim_buf_set_name(edit_buf, "lang-slot://" .. edit_buf)
            vim.bo[edit_buf].buftype = "acwrite"
            vim.bo[edit_buf].bufhidden = "wipe"
            local ft = lang:lower()
            if ft == "c++" then
              vim.bo[edit_buf].filetype = "cpp"
            elseif ft == "cmake" and desc:lower():find("json", 1, true) then
              vim.bo[edit_buf].filetype = "json"
            else
              vim.bo[edit_buf].filetype = ft
            end
            -- vim.bo[edit_buf].filetype = lang:lower()
            vim.api.nvim_buf_set_lines(edit_buf, 0, -1, false, lines)
            vim.bo[edit_buf].modified = false

            vim.api.nvim_create_autocmd("BufWriteCmd", {
              buffer = edit_buf,
              callback = function()
                local edited_lines = vim.api.nvim_buf_get_lines(edit_buf, 0, -1, false)
                local text = table.concat(edited_lines, "\n")
                local slot_value = text ~= "" and text or nil
                if not save_lang_slots(lang, desc, slot_value) then
                  error("Could not save slot " .. desc)
                end

                vim.bo[edit_buf].modified = false
              end,
            })
          end)
        end
        return true
      end,
    })
    :find()
end
-- get selection
local function input_desc(lang)
  local lines = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), {
    type = vim.fn.mode(),
    exclusive = vim.o.selection == "exclusive",
  })

  local text = table.concat(lines, "\n")
  vim.ui.input({ prompt = lang:sub(1, 1):upper() .. lang:sub(2) .. " Desc: " }, function(desc)
    if desc and desc ~= "" then
      save_lang_slots(lang, desc, text)
    end
  end)
end
for _, lang in ipairs({ "python", "fortran", "zsh", "typescript", "c++", "react", "lua", "CMake" }) do
  vim.keymap.set("x", "<leader>yl" .. lang:sub(1, 1), function()
    input_desc(lang)
  end, { desc = "Yank to " .. lang .. " slots" })
  vim.keymap.set("n", "<leader>pl" .. lang:sub(1, 1), function()
    paste_from_preview(lang)
  end, { desc = "Paste from " .. lang .. " slots" })
end
-- end lang slots
