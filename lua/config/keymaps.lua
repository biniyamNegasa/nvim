-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Export typst to pdf
vim.api.nvim_create_user_command("TypstExport", function()
  local client = vim.lsp.get_clients({ bufnr = 0, name = "tinymist" })[1]
  if not client then
    vim.notify("tinymist is not attached to this buffer", vim.log.levels.WARN)
    return
  end

  local file = vim.api.nvim_buf_get_name(0)
  client:exec_cmd({
    title = "Export PDF",
    command = "tinymist.exportPdf",
    arguments = {
      file,
      {
        format = "pdf",
        path = file:gsub("%.typ$", ".pdf"),
        mainFile = file,
        root = vim.fn.getcwd(),
        omitArguments = false,
        ppi = 144,
      },
    },
  }, { bufnr = 0 }, function(err)
    if err then
      vim.notify("Tinymist export failed: " .. err.message, vim.log.levels.ERROR)
    else
      vim.notify("PDF exported successfully!", vim.log.levels.INFO)
    end
  end)
end, {})
