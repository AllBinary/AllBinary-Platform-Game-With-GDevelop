--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout

local GDScreenshot = {}
JR.loaded["org.allbinary.game.layout.GDScreenshot"] = GDScreenshot

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local System = JR.java_lazy("java.lang.System")
local Exception = JR.java_lazy("java.lang.Exception")
local UnsupportedOperationException = JR.java_lazy("java.lang.UnsupportedOperationException")
local File = java_lazy("java.io.File")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value < 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

-- Capture the game's published frame through the current rendering backend. 
-- class table GDScreenshot is declared before the requires
GDScreenshot.__index = GDScreenshot
GDScreenshot.className = "GDScreenshot"
GDScreenshot.javaClassName = "org.allbinary.game.layout.GDScreenshot"

function GDScreenshot._jinit(self)
    return self
end

function GDScreenshot.new()
    return GDScreenshot._jinit(setmetatable({}, GDScreenshot))
end


function GDScreenshot.install(service)
        GDScreenshot.backend = service
end


function GDScreenshot.getInstance()
        return GDScreenshot.backend
end


function GDScreenshot:desktopPath()
        return File.new(require("java.lang.System").getProperty("user.home"), "Desktop"):getPath()
end


-- throws Exception
function GDScreenshot:save(filename)
        error(require("java.lang.UnsupportedOperationException").new("No screenshot backend installed"), 0)
end

GDScreenshot.backend = GDScreenshot.new()

return GDScreenshot

