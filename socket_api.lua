local socket = ({
  _VERSION     = '1.0',
  _DESCRIPTION = 'mock lua socket for redbean',
})


[[
  https://github.com/fengye/luasocket
  Socket
  _DEBUG, dns, gettime, newtry, protect, select, sink, skip, sleep, source, tcp, try, udp, _VERSION.

  TCP:
  accept, bind, close, connect, getpeername, getsockname,
  getstats, receive, send, setoption, setstats, settimeout, shutdown

  socket.tcp()
  client:shutdown(mode) -- TODO, unix.shutdown
  client:settimeout(value, mode) -- TODO, unix.setsockopt
  client:setstats(received, sent, age)
  client:setoption(option value) --TODO, unix.setsockopt
  client:send(data,i,j) -- TODO, unix.send/unix.write
  client:receive(pattern prefix) -- TODO, unix.recv/unix.read
  client:getstats()
  client:getsockname()
  client:getpeername()
  client:close()

  master:connect(address, port) --TODO, unix.connect
  master:getsockname()
  master:bind(address, port)
  master:listen(backlog)
  master:close()
  master:getstats()
  master:setstats(received, sent, age)
  master:settimeout(value [, mode])

  server:accept()
  server:close()
  server:getsockname()
  server:getstats()
  server:setoption(option [, value])
  server:setstats(received, sent, age)
  server:settimeout(value [, mode])

  URL:
  absolute, build, build_path, escape, parse, parse_path, unescape.
]]



function socket.tcp()
  return {

  }
end

return socket
