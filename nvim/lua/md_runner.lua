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
  local cmd_str = string.format("npx marp --pdf %s", filename)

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

-- プレビュー表示関数
function M.preview()
  if vim.bo.filetype ~= 'markdown' then
    vim.notify("Not a markdown file", vim.log.levels.WARN)
    return
  end

  if vim.fn.executable('glow') ~= 1 then
    vim.notify("glow is not installed", vim.log.levels.ERROR)
    return
  end

  if vim.bo.modified then
    vim.cmd('silent write')
  end

  local filepath = vim.fn.expand('%:p')
  local filename = vim.fn.expand('%:t')
  local glow_cmd = { 'sh', '-c', 'glow -p -w "$(tput cols)" "$1"', '_', filepath }

  if vim.env.TMUX and vim.env.TMUX ~= '' then
    local cmd = {
      'tmux', 'display-popup', '-E',
      '-w', '85%', '-h', '85%',
      '-T', ' glow: ' .. filename .. ' ',
      '--',
    }
    vim.list_extend(cmd, glow_cmd)

    vim.system(cmd, { text = true }, function(out)
      if out.code ~= 0 and out.stderr and out.stderr ~= '' then
        vim.schedule(function()
          vim.notify("glow preview failed: " .. vim.trim(out.stderr), vim.log.levels.ERROR)
        end)
      end
    end)
    return
  end

  local width = math.floor(vim.o.columns * 0.85)
  local height = math.floor(vim.o.lines * 0.85)
  local buf = vim.api.nvim_create_buf(false, true)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = 'editor',
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = math.floor((vim.o.lines - height) / 2),
    style = 'minimal',
    border = 'single',
    title = ' glow: ' .. filename .. ' ',
    title_pos = 'center',
  })

  vim.fn.jobstart(glow_cmd, {
    term = true,
    on_exit = function()
      vim.schedule(function()
        if vim.api.nvim_win_is_valid(win) then
          vim.api.nvim_win_close(win, true)
        end
        if vim.api.nvim_buf_is_valid(buf) then
          vim.api.nvim_buf_delete(buf, { force = true })
        end
      end)
    end,
  })
  vim.cmd('startinsert')
end

return M
