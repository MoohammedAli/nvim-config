-- Competitive programming + terminal
--
-- CompetiTest workflow (needs the "Competitive Companion" browser extension):
--   1. <leader>pp  start listening, then click the extension's green + on a
--                  Codeforces/AtCoder/CSES problem page
--   2. the .cpp file opens from your template, with the sample tests saved
--   3. <leader>pr  compile + run all tests and compare with expected output
return {
  {
    "xeluxee/competitest.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    cmd = "CompetiTest",
    keys = {
      { "<leader>pp", "<cmd>CompetiTest receive problem<cr>", desc = "Receive problem (browser)" },
      { "<leader>pc", "<cmd>CompetiTest receive contest<cr>", desc = "Receive whole contest" },
      { "<leader>pr", "<cmd>CompetiTest run<cr>", desc = "Run all testcases" },
      { "<leader>pa", "<cmd>CompetiTest add_testcase<cr>", desc = "Add testcase" },
      { "<leader>pe", "<cmd>CompetiTest edit_testcase<cr>", desc = "Edit testcase" },
      { "<leader>pd", "<cmd>CompetiTest delete_testcase<cr>", desc = "Delete testcase" },
      { "<leader>pu", "<cmd>CompetiTest show_ui<cr>", desc = "Show last results" },
    },
    opts = {
      runner_ui = { interface = "popup" },
      compile_command = {
        cpp = { exec = "g++", args = { "-std=c++17", "-O2", "-Wall", "-DLOCAL", "$(FNAME)", "-o", "$(FNOEXT)" } },
      },
      run_command = {
        cpp = { exec = "./$(FNOEXT)" },
        python = { exec = "python3", args = { "$(FNAME)" } },
      },
      maximum_time = 2000, -- ms, like a typical time limit
      view_output_diff = true,
      -- "A. Watermelon" -> AWatermelon.cpp (no spaces in file names)
      received_problems_path = "$(CWD)/$(JAVA_TASK_CLASS).$(FEXT)",
      received_contests_directory = "$(CWD)/$(CONTEST)",
      received_contests_problems_path = "$(JAVA_TASK_CLASS).$(FEXT)",
      received_problems_prompt_path = true,
      template_file = { cpp = vim.fn.stdpath("config") .. "/templates/cp.cpp" },
    },
  },

  -- Terminal (your original <leader>t, now as a floating window)
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { "<leader>t", "<cmd>ToggleTerm<cr>", desc = "Toggle terminal" },
      { [[<C-\>]], "<cmd>ToggleTerm<cr>", mode = { "n", "t" }, desc = "Toggle terminal" },
    },
    opts = {
      direction = "float",
      float_opts = { border = "curved" },
    },
  },
}
