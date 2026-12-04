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
