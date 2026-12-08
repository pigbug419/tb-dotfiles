-- The regular init.lua lets lazy.nvim install missing plugins before this runs.
-- A plugin that is already installed may still be missing its native library.
local loaded = pcall(require, "fff.rust")
if not loaded then
  require("fff.download").download_or_build_binary()

  -- LuaJIT caches a failed require. Retry the native module after installing it.
  package.loaded["fff.rust"] = nil
  require("fff.rust")
end
