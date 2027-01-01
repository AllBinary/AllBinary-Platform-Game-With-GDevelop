--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDVoiceRecognition = {}
JR.loaded["org.allbinary.game.canvas.GDVoiceRecognition"] = GDVoiceRecognition

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")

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

-- The host decides whether and how to provide speech recognition. 
-- class table GDVoiceRecognition is declared before the requires
GDVoiceRecognition.__index = GDVoiceRecognition
GDVoiceRecognition.className = "GDVoiceRecognition"
GDVoiceRecognition.javaClassName = "org.allbinary.game.canvas.GDVoiceRecognition"

function GDVoiceRecognition:_init_fields()
    self.status_f_pGDVoiceRecognition = ""
    self.error_f_pGDVoiceRecognition = ""
    self.result_f_pGDVoiceRecognition = ""
    if self.success_f_pGDVoiceRecognition == nil then self.success_f_pGDVoiceRecognition = false end
    if self.failed_f_pGDVoiceRecognition == nil then self.failed_f_pGDVoiceRecognition = false end
end

function GDVoiceRecognition._jinit(self)
    GDVoiceRecognition._init_fields(self)
    return self
end

function GDVoiceRecognition.new()
    return GDVoiceRecognition._jinit(setmetatable({}, GDVoiceRecognition))
end


function GDVoiceRecognition:listen(language)
        self:reject("Speech recognition unavailable")
end


function GDVoiceRecognition:begin(message)
        self.success_f_pGDVoiceRecognition = false
        self.failed_f_pGDVoiceRecognition = false
        self.error_f_pGDVoiceRecognition = ""
        self.result_f_pGDVoiceRecognition = ""
        self.status_f_pGDVoiceRecognition = message
end


function GDVoiceRecognition:reject(message)
        self:begin(message)
        self.error_f_pGDVoiceRecognition = message
        self.failed_f_pGDVoiceRecognition = true
end


function GDVoiceRecognition:recognized(text)
        self:begin("Recognized")
        self.result_f_pGDVoiceRecognition = text
        self.success_f_pGDVoiceRecognition = true
end


function GDVoiceRecognition:success()
        return self.success_f_pGDVoiceRecognition
end


function GDVoiceRecognition:failed()
        return self.failed_f_pGDVoiceRecognition
end


function GDVoiceRecognition:status()
        return self.status_f_pGDVoiceRecognition
end


function GDVoiceRecognition:error()
        return self.error_f_pGDVoiceRecognition
end


function GDVoiceRecognition:result()
        return self.result_f_pGDVoiceRecognition
end

return GDVoiceRecognition

