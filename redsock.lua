local unix = require 'unix'

local master = {}
local mt = { __index = master }

function master.new()
    local sock = unix.socket(unix.AF_INET, unix.SOCK_STREAM, unix.IPPROTO_TCP)
    local obj = { fd = sock, recv_buff = '' }
    return setmetatable(obj, mt)
end

function master.accept(self)
    error('not implement')
end

function master.bind(self)
    error('not implement')
end

function master.close(self)
    error('not implement')
end

function master.connect(self, host, port)
    local ok, err = unix.connect(self.fd, ParseIp(host), port)
    if err ~= nil then
        Log(kLogError, '%s' % { EncodeLua(err) })
        return nil, err
    end

    return true
end

function master.getpeername(self)
    error('not implement')
end

function master.getsockname(self)
    error('not implement')
end

function master.getstats(self)
    error('not implement')
end

function master.receive(self, pattern)
    while true do
        local len = tonumber(pattern)
        if len ~= nil then
            local buff_len = string.len(self.recv_buff)
            if buff_len >= len then
                local data = string.sub(self.recv_buff, 1, len)
                self.recv_buff = string.sub(self.recv_buff, len + 1)
                return data
            end
        elseif pattern == '*a' then
            assert('not implement')
        else
            local idx = string.find(self.recv_buff, '\r\n')
            if idx ~= nil then
                local data = string.sub(self.recv_buff, 1, idx-1)
                self.recv_buff = string.sub(self.recv_buff, idx+2)
                return data
            end
        end

        local chunk, err = unix.recv(self.fd)
        if err ~= nil then
            return nil, err
        end
        self.recv_buff = self.recv_buff .. chunk
    end
end

-- TODO: handle option i,j
function master.send(self, data)
    return unix.send(self.fd, data)
end

function master.setoption(self, option, value)
    if option == 'tcp-nodelay' then
        return unix.setsockopt(self.fd, unix.SOL_TCP, unix.TCP_NODELAY, value)
    end
end

function master.setstats(self)
    error('not implement')
end

function master.settimeout(self)
    return unix.settimeout(self.fd)
end

function master.shutdown(self)
    return unix.shutdown(self.fd,unix.SHUT_RDWR)
end

local resock = {}
function resock.tcp()
    return master:new()
end

return resock

-- {
--     "BLOCKSIZE" = 2048
--     "bind"      = function: 0x600003e5eb80
--     "choose"    = function: 0x600003e5ebe0
--     "connect"   = function: 0x1009eebee
--     "connect4"  = function: 0x600003e5eb20
--     "connect6"  = function: 0x600003e5eb50
--     "dns" = {
--         "getaddrinfo" = function: 0x1009eceef
--         "gethostname" = function: 0x1009ed36f
--         "getnameinfo" = function: 0x1009ed18a
--         "tohostname"  = function: 0x1009ed111
--         "toip"        = function: 0x1009ece68
--     }
--     "gettime"   = function: 0x1009ef8a7
--     "newtry"    = function: 0x1009ec64f
--     "protect"   = function: 0x1009ec6a4
--     "select"    = function: 0x1009ee40d
--     "sink"      = function: 0x600003e5ec70
--     "sinkt" = {
--         "close-when-done" = function: 0x600003e5ec10
--         "default"         = function: 0x600003e5ec40
--         "keep-open"       = function: 0x600003e5ec40
--     }
--     "skip"      = function: 0x1009ed6a7
--     "sleep"     = function: 0x1009ef8e9
--     "source"    = function: 0x600003e5ecd0
--     "sourcet" = {
--         "by-length"    = function: 0x60000255ec00
--         "default"      = function: 0x600003e5eca0
--         "until-closed" = function: 0x600003e5eca0
--     }
--     "tcp"       = function: 0x1009eebd0
--     "tcp6"      = function: 0x1009eebdf
--     "try"       = function: 0x600003e5ebb0
--     "udp"       = function: 0x1009efa37
--     "udp6"      = function: 0x1009efa46
-- }
