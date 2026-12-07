-- Do the following to load zprofile automatically
local shell = vim.system({
  "/bin/zsh", "-lic", [[printf '\0%s\0' "$PATH"]],
}):wait()

if shell.code == 0 then
  local path = shell.stdout:match("%z([^%z]+)%z")
  if path then
    vim.env.PATH = path
  end
end

-- map option to meta for neovide
if vim.g.neovide then
  vim.g.neovide_input_macos_option_key_is_meta = "both"
end

-- enable ui2
require('vim._core.ui2').enable({
  enable = true, -- Whether to enable or disable the UI.
  msg = { -- Options related to the message module.
    ---@type 'cmd'|'msg' Default message target, either in the
    ---cmdline or in a separate ephemeral message window.
    ---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
    ---or table mapping |ui-messages| kinds and triggers to a target.
    targets = 'cmd',
    cmd = { -- Options related to messages in the cmdline window.
      height = 0.5 -- Maximum height while expanded for messages beyond 'cmdheight'.
    },
    dialog = { -- Options related to dialog window.
      height = 0.5, -- Maximum height.
    },
    msg = { -- Options related to msg window.
      height = 0.5, -- Maximum height.
      timeout = 4000, -- Time a message is visible in the message window.
    },
    pager = { -- Options related to message window.
      height = 1, -- Maximum height.
    },
  },
})
