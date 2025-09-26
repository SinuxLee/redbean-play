--main.lua

local libpath = table.concat({'', '/?.lua;', '/?/init.lua;'}, unix.getcwd())
package.path = libpath..package.path
require 'funs'
-- require('hello')
require 'help'


local platform = GetHostOs()
if platform == "WINDOWS" or platform == "XNU" then
  -- LaunchBrowser('/statusz')
end


function OnProcessCreate()
  SetLogLevel(kLogInfo)
  Log(kLogInfo,'process create...')
end

function OnServerListen()
  Log(kLogInfo,'server listen...')
end

function OnClientConnection()
  Log(kLogInfo,'one client in...')
end

function OnHttpRequest()
  SetHeader('X-Sinux-Ts', '123')
  SetHeader('Content-Language', 'en-US')
  Write('Hello Redbean\n')
  Log(kLogInfo,'one request in...')
end

-- init server
function OnServerStart()
  ProgramMaxWorkers(16)
  Log(kLogInfo,'server start...')
end

function OnWorkerStart()
  Log(kLogInfo,'worker start...')
end

function OnWorkerStop()
  Log(kLogInfo,'worker stop...')
end

function OnServerHeartbeat()
  -- Log(kLogInfo,'server hb...')
end
