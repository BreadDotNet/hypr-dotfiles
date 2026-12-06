return {
  'nvim-flutter/flutter-tools.nvim',
  lazy = false,
  dependencies = {
    'mfussenegger/nvim-dap',
    'nvim-lua/plenary.nvim',
    'stevearc/dressing.nvim',
    'saghen/blink.cmp',
  },
  config = function()
    require('flutter-tools').setup {
      debugger = { enabled = true },
      fvm = true,
      lsp = {
        capabilities = require('blink.cmp').get_lsp_capabilities(),
        settings = {
          analysisExcludedFolders = {
            vim.fn.expand '$HOME/.pub-cache',
            vim.fn.expand '$HOME/fvm',
          },
          completeFunctionCalls = true,
          renameFilesWithClasses = 'prompt',
          updateImportsOnRename = true,
        },
      },
    }
    local dap = require 'dap'
    dap.listeners.after['event_dart.toolEvent'].flutter_inspector = function(session, event)
      local location = event.data
      if event.kind ~= 'navigate' or not location or location.source ~= 'flutter.inspector' then return end
      if type(location.fileUri) ~= 'string' or not vim.startswith(location.fileUri, 'file://') then return end
      local filename = vim.uri_to_fname(location.fileUri)
      vim.schedule(function()
        if dap.session() ~= session or vim.fn.filereadable(filename) ~= 1 then return end
        local win = vim.fn.bufwinid(vim.fn.bufnr(filename))
        if win == -1 then
          for _, candidate in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
            if vim.bo[vim.api.nvim_win_get_buf(candidate)].filetype == 'dart' then
              win = candidate
              break
            end
          end
        end
        if win ~= -1 then vim.api.nvim_set_current_win(win) end
        if vim.api.nvim_buf_get_name(0) ~= filename then
          vim.cmd('hide edit ' .. vim.fn.fnameescape(filename))
        end
        vim.fn.cursor(location.line, location.column or 1)
      end)
    end

    local pending_devtools
    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'dart',
      callback = function(event)
        local function map(key, action, description)
          vim.keymap.set('n', '<leader>' .. key, action, { buffer = event.buf, desc = description })
        end
        map('Fe', '<cmd>FlutterEmulators<cr>', 'Flutter: Launch emulator')
        map('Fd', '<cmd>FlutterDevices<cr>', 'Flutter: Run on device')
        map('Fi', '<cmd>FlutterInspectWidget<cr>', 'Flutter: Inspect widget')
        map('dc', function()
          if dap.session() then
            dap.continue()
          else
            vim.cmd.FlutterRun()
          end
        end, 'Flutter: Start / Continue')
        map('Fv', function()
          local session = dap.session()
          if not session or session.config.type ~= 'dart' then
            vim.notify('Start a Flutter debug session first')
            return
          end
          local tools = require 'flutter-tools.dev_tools'
          if pending_devtools == session then return end
          if tools.get_profiler_url() then
            tools.open_dev_tools()
            return
          end
          pending_devtools = session
          tools.start()
          local deadline = vim.uv.now() + 60000
          local function open_when_ready()
            if pending_devtools ~= session then return end
            if dap.session() ~= session then
              pending_devtools = nil
            elseif tools.get_profiler_url() then
              pending_devtools = nil
              tools.open_dev_tools()
            elseif vim.uv.now() >= deadline then
              pending_devtools = nil
              vim.notify('DevTools URL is not ready yet', vim.log.levels.WARN)
            else
              vim.defer_fn(open_when_ready, 250)
            end
          end
          open_when_ready()
        end, 'Flutter: Open DevTools')
      end,
    })
  end,
}

-- vim: ts=2 sts=2 sw=2 et
