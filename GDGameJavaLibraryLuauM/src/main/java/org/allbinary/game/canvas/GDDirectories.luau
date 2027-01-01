--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDDirectories = {}
JR.loaded["org.allbinary.game.canvas.GDDirectories"] = GDDirectories

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")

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

-- Host capability for the synchronous, single-directory GDevelop action. 
-- class table GDDirectories is declared before the requires
GDDirectories.__index = GDDirectories
GDDirectories.className = "GDDirectories"
GDDirectories.javaClassName = "org.allbinary.game.canvas.GDDirectories"

function GDDirectories._jinit(self)
    return self
end

function GDDirectories.new()
    return GDDirectories._jinit(setmetatable({}, GDDirectories))
end


function GDDirectories.install(service)
        GDDirectories.service = service
end


function GDDirectories.getInstance()
        return GDDirectories.service
end


function GDDirectories:desktopPath()
        return FileSystem.DesktopPath()
end


function GDDirectories:documentsPath()
        return ""
end


function GDDirectories:makeDirectory(path)
        return false
end

GDDirectories.OK = "ok"
GDDirectories.ERROR = "error"
GDDirectories.service = GDDirectories.new()

return GDDirectories

