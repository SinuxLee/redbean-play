#!/usr/bin/env redbean -i

local pack_name = 'socket.core'
if GetRedbeanVersion ~= nil then
  package.path = table.concat({ '', '/?.lua;', '/?/init.lua;' }, unix.getcwd()) .. package.path
  pack_name = 'redsock'
end

local _ = require 'lodash'
local socket = require(pack_name)

local master = socket.tcp()
_.print(master)

master:connect('127.0.0.1', 6379)
master:setoption('tcp-nodelay', true)
master:send('*1\r\n$4\r\ninfo\r\n')

local line, err = master:receive('*l')
while err == nil do
  print(line)
  line, err = master:receive('*l')
end

master:shutdown()
