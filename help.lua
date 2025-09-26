#!/usr/bin/env redbean -i

if GetRedbeanVersion ~= nil then
  package.path = table.concat({ '', '/?.lua;', '/?/init.lua;' }, unix.getcwd()) .. package.path
end

-- http client test
local status,header,body = Fetch('http://httpbin.org/anything/haha')
if status ~= 200 then
 print(status)
 return 0
end

local function logInfo(...)
 local arg = {...}
 Log(kLogInfo,'%s, log info' % {EncodeLua(arg)})
end

logInfo(Fetch)

Log(kLogInfo,'heaer:%s' % {EncodeLua(header)})
Log(kLogInfo,'%s' % {EncodeLua(DecodeJson(body))})

---- log test
Log(kLogWarn, 'test')

require 'funs'
local redis = require 'redis'
local client = redis.connect('127.0.0.1', 6379)
client:ping()
-- client:set('libz', 'hello libz')
dump(client:get('libz'))
dump(client:time())

-- local  m = client:monitor_messages()
-- for msg,cancle in m do
--   dump(msg)
--   cancle() -- 主动取消
-- end

client:quit()

-- server
--local sock = assert(unix.socket())  -- create ipv4 tcp socket
--assert(unix.bind(sock,ParseIp('0.0.0.0'), 9999))      -- all interfaces ephemeral port
--ip, port = assert(unix.getsockname(sock))
--print('listening on ip', FormatIp(ip), 'port', port)
--assert(unix.listen(sock))
--assert(unix.accept(sock))
--while true do
--   client, clientip, clientport = assert(unix.accept(sock))
--   print('got client ip', FormatIp(clientip), 'port', clientport)
--   unix.send(client,'hello\n')
--   unix.close(client)
--end


-- local fd = unix.socket(unix.AF_INET, unix.SOCK_STREAM, unix.IPPROTO_TCP)
-- -- unix.fcntl(fd:int, unix.F_SETFL, unix.O_NONBLOCK) -- 非阻塞模式
-- local ret,err = unix.connect(fd, ParseIp('127.0.0.1'), 6379)
-- if err ~= nil then
--   Log(kLogError,'%s' % {EncodeLua(err)})
-- end
-- print(ret)

-- ip, port = assert(unix.getsockname(fd))
-- print('listening on ip', FormatIp(ip), 'port', port)

-- ret,err = unix.setsockopt(fd, unix.SOL_TCP, unix.TCP_NODELAY, true)
-- if err ~= nil then
--   Log(kLogError,'%s' % {EncodeLua(err)})
-- end
-- print(ret)

-- ret,err = unix.setsockopt(fd, unix.SOL_SOCKET, unix.SO_RCVTIMEO, 5)
-- if err ~= nil then
--   Log(kLogError,'%s' % {EncodeLua(err)})
-- end
-- print(ret)

-- ret,err = unix.setsockopt(fd, unix.SOL_SOCKET, unix.SO_SNDTIMEO, 5)
-- if err ~= nil then
--   Log(kLogError,'%s' % {EncodeLua(err)})
-- end
-- print(ret)

-- ret,err = unix.send(fd, '*1\r\n$4\r\ninfo\r\n')
-- if err ~= nil then
--   Log(kLogError,'%s' % {EncodeLua(err)})
-- end
-- print(ret)

-- ret,err = unix.recv(fd)
-- if err ~= nil then
--   Log(kLogError,'%s' % {EncodeLua(err)})
-- end

-- print(ret)
