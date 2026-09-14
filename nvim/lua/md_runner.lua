local M = {}

-- ステータス保持用
M.status = ""
M.is_compiling = false

-- Lualineから呼び出す関数
function M.get_status()
  return M.status
end

-- コンパイル実行関数
function M.compile()
  if vim.bo.filetype ~= 'markdown' then
    vim.notify("Not a markdown file", vim.log.levels.WARN)
    return
  end

  -- コンパイル開始
  M.is_compiling = true
  M.status = "↻ Compiling..."
  require('lualine').refresh()

  vim.cmd('write')

  local filename = vim.fn.expand('%')
  local cmd_str = string.format("npx marp -c marp.config.js --pdf %s", filename)

  vim.system({'sh', '-c', cmd_str}, { text = true }, function(out)
    vim.schedule(function()
      M.is_compiling = false

      if out.code == 0 then
        M.status = "✓ Success"
      else
        M.status = "✗ Failed"
      end

      require('lualine').refresh()

      -- 3秒後にステータスをクリア
      vim.defer_fn(function()
        if not M.is_compiling then
          M.status = ""
          require('lualine').refresh()
        end
      end, 3000)
    end)
  end)
end

return M
