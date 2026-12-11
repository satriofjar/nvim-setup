return {
    -- debugger for Go via delve (dlv). Install it with:
    --   go install github.com/go-delve/delve/cmd/dlv@latest
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
            "theHamsta/nvim-dap-virtual-text",
            "leoluz/nvim-dap-go",
        },
        keys = {
            { "<F5>", function() require("dap").continue() end, desc = "Debug: continue / start" },
            { "<F10>", function() require("dap").step_over() end, desc = "Debug: step over" },
            { "<F11>", function() require("dap").step_into() end, desc = "Debug: step into" },
            { "<F12>", function() require("dap").step_out() end, desc = "Debug: step out" },
            { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Debug: toggle breakpoint" },
            {
                "<leader>dB",
                function()
                    require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
                end,
                desc = "Debug: conditional breakpoint",
            },
            { "<leader>dr", function() require("dap").repl.open() end, desc = "Debug: open REPL" },
            { "<leader>dl", function() require("dap").run_last() end, desc = "Debug: run last" },
            { "<leader>dq", function() require("dap").terminate() end, desc = "Debug: terminate" },
            { "<leader>du", function() require("dapui").toggle() end, desc = "Debug: toggle UI" },
            { "<leader>dT", function() require("dap-go").debug_test() end, desc = "Debug: test under cursor" },
        },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")

            require("nvim-dap-virtual-text").setup({})
            -- registers the "Go" adapter and the :DapNew / :DapTest commands
            require("dap-go").setup({
                delve = {
                    path = "dlv",
                },
            })
            dapui.setup({})

            dap.listeners.after.event_initialized["dapui_config"] = function()
                dapui.open()
            end
            dap.listeners.before.event_terminated["dapui_config"] = function()
                dapui.close()
            end
            dap.listeners.before.event_exited["dapui_config"] = function()
                dapui.close()
            end
        end,
    },
}