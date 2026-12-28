local uv = vim.uv or vim.loop
local M = {}
function M.emit(reg, body)
  local ts = os.date("!%Y-%m-%dT%H:%M:%SZ")
  local row = vim.json.encode({ ts = ts, reg = reg, len = #body })
  io.stdout:write(row .. "\n")
end
function M.connect(sock_path)
  local pipe = uv.new_pipe(false)
  pipe:connect(sock_path, function() M.emit("a", "") end)
end
return M