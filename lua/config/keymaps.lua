-- Oil
vim.keymap.set("n", "-", "<cmd>Oil --float<CR>", {desc="Open current Directory in Oil"})

--telescope
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>fr', builtin.registers, { desc = 'Telescope registers' })
vim.keymap.set('n', '<leader>fj', builtin.jumplist, { desc = 'Telescope jumplist' })

-- Yanky
vim.keymap.set({"n","x"}, "<leader>p", "<cmd>YankyRingHistory<cr>")
vim.keymap.set({"n","x"}, "y", "<Plug>(YankyYank)")
vim.keymap.set({"n","x"}, "p", "<Plug>(YankyPutAfter)")
vim.keymap.set({"n","x"}, "P", "<Plug>(YankyPutBefore)")
vim.keymap.set({"n","x"}, "gp", "<Plug>(YankyGPutAfter)")
vim.keymap.set({"n","x"}, "gP", "<Plug>(YankyGPutBefore)")
vim.keymap.set("n", "]p", "<Plug>(YankyPutIndentAfterLinewise)")
vim.keymap.set("n", "[p", "<Plug>(YankyPutIndentBeforeLinewise)")
vim.keymap.set("n", "]P", "<Plug>(YankyPutIndentAfterLinewise)")
vim.keymap.set("n", "[P", "<Plug>(YankyPutIndentBeforeLinewise)")
vim.keymap.set("n", ">p", "<Plug>(YankyPutIndentAfterShiftRight)")
vim.keymap.set("n", "<p", "<Plug>(YankyPutIndentAfterShiftLeft)")
vim.keymap.set("n", ">P", "<Plug>(YankyPutIndentBeforeShiftRight)")
vim.keymap.set("n", "<P", "<Plug>(YankyPutIndentBeforeShiftLeft)")
vim.keymap.set("n", "=p", "<Plug>(YankyPutAfterFilter)")
vim.keymap.set("n", "=P", "<Plug>(YankyPutBeforeFilter)")
vim.keymap.set("n", "<c-p>", "<Plug>(YankyPreviousEntry)")
vim.keymap.set("n", "<c-n>", "<Plug>(YankyNextEntry)")

-- ToggleTerm
vim.keymap.set("t", "<C-[>", [[<C-\><C-n>]])

vim.api.nvim_create_autocmd("TermOpen", {
  callback = function(ev)
    local opts = { buffer = ev.buf }
    local function insert_at_cursor(after)
      local row, col = unpack(vim.api.nvim_win_get_cursor(0))
      local line = vim.api.nvim_get_current_line()
      local target = vim.fn.strchars(line:sub(1, col), 1)
      if after and col < #line then
        target = target + 1
      end

      -- Terminal-mode restores the live shell cursor before TermEnter fires.
      vim.api.nvim_create_autocmd("TermEnter", {
        buffer = ev.buf,
        once = true,
        callback = function()
          local shell_row, shell_col = unpack(vim.api.nvim_win_get_cursor(0))
          if shell_row ~= row then return end
          local delta = target - vim.fn.strchars(line:sub(1, shell_col), 1)
          if delta ~= 0 then
            local key = delta > 0 and string.char(6) or string.char(2)
            vim.api.nvim_chan_send(vim.bo[ev.buf].channel, key:rep(math.abs(delta)))
          end
        end,
      })
      vim.cmd.startinsert()
    end

    vim.keymap.set("n", "i", function() insert_at_cursor(false) end, opts)
    vim.keymap.set("n", "a", function() insert_at_cursor(true) end, opts)
    vim.keymap.set("n", "I", "a<C-a>", opts)
    vim.keymap.set("n", "A", "a<C-e>", opts)
  end,
})

-- Extra jumping
vim.keymap.set("n", "]]", function()
  vim.fn.search([[^\s*$]], "W")
end, { desc = "next empty line" })

vim.keymap.set("n", "[[", function()
  vim.fn.search([[^\s*$]], "bW")
end, { desc = "last empty line" })

-- Insert empty line
vim.keymap.set("n", "<leader>[", "O<Esc>")
vim.keymap.set("n", "<leader>]", "o<Esc>")

-- Move between lines or select an item in the completion menu.
vim.keymap.set("i", "<C-n>", function()
  return vim.fn.pumvisible() == 1 and "<C-n>" or "<Down>"
end, { expr = true })

vim.keymap.set("i", "<C-p>", function()
  return vim.fn.pumvisible() == 1 and "<C-p>" or "<Up>"
end, { expr = true })
