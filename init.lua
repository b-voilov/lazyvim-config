-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
local function log_message(message)
  local log_file = vim.fn.expand("~/.config/nvim/init.log")
  local file = io.open(log_file, "a")
  if file then
    file:write(message .. "\n")
    file:close()
  end
end

local alacrittyAutoGroup = vim.api.nvim_create_augroup("alacritty", { clear = true })

vim.api.nvim_create_autocmd("VimEnter", {
  group = alacrittyAutoGroup,
  callback = function()
    log_message("vimenter")
    vim.fn.system(
      "alacritty msg --socket $ALACRITTY_SOCKET config -w $ALACRITTY_WINDOW_ID options 'window.padding.x=0' 'window.padding.y=0' 'window.dynamic_padding=false'"
    )
  end,
})

vim.api.nvim_create_autocmd("VimLeavePre", {
  group = alacrittyAutoGroup,
  callback = function()
    log_message("vimexit")
    vim.fn.jobstart("alacritty msg --socket $ALACRITTY_SOCKET config -w $ALACRITTY_WINDOW_ID -r", { detach = true })
  end,
})
