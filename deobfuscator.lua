local dumped = false

local function dump(src)
  if type(src) == "string" and not dumped then
    dumped = true
    local out = io.open("output.lua", "w")
    out:write(src)
    out:close()
    print("[+] dumped! (" .. #src .. " bytes)")
  end
end

loadstring = function(src, ...)
  dump(src)
  return function() end
end
load = loadstring

dofile("input.lua")
