return {
  "xeluxee/competitest.nvim",
  dependencies = "MunifTanjim/nui.nvim",
  cmd = "CompetiTest",
  keys = {
    { "<F5>", "<cmd>CompetiTest run<cr>", desc = "Run testcases" },
    { "<F6>", "<cmd>CompetiTest receive problem<cr>", desc = "Receive problem" },
    { "<F7>", "<cmd>CompetiTest receive contest<cr>", desc = "Receive contest" },
  },
  opts = {
    maximum_time = 10000,
    run_command = {
      python = { exec = "python3", args = { "$(FNAME)" } },
    },
    template_file = "~/competitive/template.$(FEXT)",
    received_files_extension = "py",
  },
}
