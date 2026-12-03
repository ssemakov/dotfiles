-- Soften flash's f/t/F/T highlight: no grey backdrop, matches get a subtle bg
-- tint and keep their syntax fg. `s` jump labels stay loud (char mode only).
local function set_hl()
  vim.api.nvim_set_hl(0, "FlashCharMatch", { bg = "#3a4a63" }) -- raise to taste
end

return {
  "folke/flash.nvim",
  init = function()
    set_hl()
    vim.api.nvim_create_autocmd("ColorScheme", { callback = set_hl })
  end,
  opts = {
    modes = {
      char = {
        highlight = {
          backdrop = false,
          groups = { match = "FlashCharMatch", current = "FlashCharMatch", label = "FlashCharMatch" },
        },
      },
    },
  },
}
