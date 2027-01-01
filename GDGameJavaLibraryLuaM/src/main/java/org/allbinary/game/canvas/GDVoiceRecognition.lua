-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDVoiceRecognition = {}
package.loaded["org.allbinary.game.canvas.GDVoiceRecognition"] = GDVoiceRecognition

require("java.lang.String")
local function java_lazy(name)
    local module
    return setmetatable({}, {__jmodule = name,
        __index = function(_, key) module = module or require(name) return module[key] end,
        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
end
local function java_real(class)
    local metatable = type(class) == "table" and getmetatable(class)
    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
    return class
end


local java_fmod = math.fmod
local function java_div_zero()
    error(require("java.lang.ArithmeticException").new("/ by zero"), 0)
end

local function java_idiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    if q == 0x80000000 then return -0x80000000 end
    return q | 0
end

local function java_ldiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    return q | 0
end

local function java_irem(a, b)
    if b == 0 then java_div_zero() end
    return java_fmod(a, b)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        if b == 0 then java_div_zero() end
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_rem(a, b)
    if b == 0 and math.type(a) == "integer" and math.type(b) == "integer" then java_div_zero() end
    return java_fmod(a, b)
end

local function java_lsar(a, n)
    n = n & 63
    if n == 63 then if a < 0 then return -1 end return 0 end
    return a // (1 << n)
end

local function java_int(value)
    if math.type(value) == "integer" then return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000 end
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_long(value)
    if math.type(value) == "integer" then return value end
    if type(value) == "string" then return java_int(value) end
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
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

