local is_zoomed = false

local function toggle_zoom()
  if is_zoomed then
    vim.cmd("wincmd =")
    is_zoomed = false
  else
    vim.cmd("wincmd _ | wincmd |")
    is_zoomed = true
  end
end

vim.keymap.set("n", "<leader>z", toggle_zoom, { desc = "Toggle window fullscreen" })

vim.keymap.set("n", "<Esc>", function()
  if is_zoomed then
    vim.cmd("wincmd =")
    is_zoomed = false
  end
  vim.cmd("nohlsearch")
end, { desc = "Restore split layout or clear search highlight" })
