-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDDeviceVibration = {}
package.loaded["org.allbinary.game.canvas.GDDeviceVibration"] = GDDeviceVibration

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


local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) > 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
end

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth > 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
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

local function java_fmax(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / a < 0 then return b end return a end
    if a >= b then return a end
    return b
end

local function java_fmin(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / b < 0 then return b end return a end
    if a <= b then return a end
    return b
end

-- A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
-- class table GDDeviceVibration is declared before the requires
GDDeviceVibration.__index = GDDeviceVibration
GDDeviceVibration.className = "GDDeviceVibration"
GDDeviceVibration.javaClassName = "org.allbinary.game.canvas.GDDeviceVibration"
local Output = {}
    Output.__index = Output
    Output.className = "Output"
    Output.javaClassName = "org.allbinary.game.canvas.GDDeviceVibration$Output"
    GDDeviceVibration.Output = Output

    function Output._jinit(self)
        return self
    end

    function Output.new()
        return Output._jinit(setmetatable({}, Output))
    end
    

    function Output:vibrate(milliseconds)
    end


function GDDeviceVibration:_init_fields()
    self.pattern_pGDDeviceVibration = GDDeviceVibration.EMPTY
    if self.index_pGDDeviceVibration == nil then self.index_pGDDeviceVibration = 0 end
    if self.remaining_pGDDeviceVibration == nil then self.remaining_pGDDeviceVibration = 0 end
    if self.pulseCount_f_pGDDeviceVibration == nil then self.pulseCount_f_pGDDeviceVibration = 0 end
    if self.lastPulse_f_pGDDeviceVibration == nil then self.lastPulse_f_pGDDeviceVibration = 0 end
end

function GDDeviceVibration._jinit(self)
    GDDeviceVibration._init_fields(self)
    return self
end

function GDDeviceVibration.new()
    return GDDeviceVibration._jinit(setmetatable({}, GDDeviceVibration))
end


function GDDeviceVibration.installPlatform(output)
        GDDeviceVibration.output = output
        GDDeviceVibration.platformInstalled = true
end


function GDDeviceVibration.installDisplay(output)
        if not (GDDeviceVibration.platformInstalled) then
            GDDeviceVibration.output = output
        end
end


function GDDeviceVibration:pulseCount()
        return self.pulseCount_f_pGDDeviceVibration
end


function GDDeviceVibration:lastPulse()
        return self.lastPulse_f_pGDDeviceVibration
end


function GDDeviceVibration:active()
        return self.index_pGDDeviceVibration < (self.pattern_pGDDeviceVibration.n or #self.pattern_pGDDeviceVibration)
end


function GDDeviceVibration:stop()
        if self:active() then
            GDDeviceVibration.output:vibrate(0)
        end
        self.pattern_pGDDeviceVibration = GDDeviceVibration.EMPTY
        self.index_pGDDeviceVibration = 0
        self.remaining_pGDDeviceVibration = 0
end


function GDDeviceVibration:start(duration)
        self:stop()
        if duration > 0 then
            self:play({jt = "I", duration})
        end
end


function GDDeviceVibration:startPattern(text)
        local parts = text:split(",", -(1))
        local values = java_typed_array("I", java_new_array(0, (parts.n or #parts)))
        for i = 0, (parts.n or #parts) - 1 do
            local try_ok, try_error, try_value = pcall(function()
                values[i + 1] = math.max(0, require("java.lang.Integer").parseInt(string.match(parts[i + 1], "^%s*(.-)%s*$")))
            end)
            if not try_ok then
                try_error = require("allbinary_java").throwable(try_error)
                if require("allbinary_java").catches(try_error, "NumberFormatException") then
                    try_ok = true
                    local invalid = try_error
                return
                end
            end
            if not try_ok then error(try_error, 0) end
        end
        self:stop()
        self:play(values)
end


function GDDeviceVibration:play(values)
        self.pattern_pGDDeviceVibration = values
        self.remaining_pGDDeviceVibration = values[1]
        self:advance(0, true)
end


function GDDeviceVibration:advance_j1(elapsed)
        if elapsed > 0 then
            self:advance(elapsed, false)
        end
end


function GDDeviceVibration:advance_j2(elapsed, starting)
        if not (self:active()) then
            return
        end
        local previous = self.index_pGDDeviceVibration
        local delta = math.max(0, elapsed)
        while self:active() and delta >= self.remaining_pGDDeviceVibration do
            delta = delta - (self.remaining_pGDDeviceVibration)
            self.index_pGDDeviceVibration = (((self.index_pGDDeviceVibration + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if self:active() then
                self.remaining_pGDDeviceVibration = self.pattern_pGDDeviceVibration[self.index_pGDDeviceVibration + 1]
            end
        end
        if not (self:active()) then
            return
        end
        self.remaining_pGDDeviceVibration = (((self.remaining_pGDDeviceVibration - ((((delta) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if rawequal((self.index_pGDDeviceVibration & 1), 0) and (not rawequal(previous, self.index_pGDDeviceVibration) or starting) then
            self.pulseCount_f_pGDDeviceVibration = (((self.pulseCount_f_pGDDeviceVibration + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self.lastPulse_f_pGDDeviceVibration = self.pattern_pGDDeviceVibration[self.index_pGDDeviceVibration + 1]
            GDDeviceVibration.output:vibrate(self.remaining_pGDDeviceVibration)
        end
end
function GDDeviceVibration:advance(...)
    local count = select("#", ...)
    if count == 1 then return self:advance_j1(...) end
    if count == 2 then return self:advance_j2(...) end
    error("No method advance takes " .. count .. " arguments")
end
GDDeviceVibration.advance__jdispatcher = GDDeviceVibration.advance

GDDeviceVibration.output = Output.new()
GDDeviceVibration.platformInstalled = false
GDDeviceVibration.EMPTY = java_typed_array("I", java_new_array(0, 0))

return GDDeviceVibration

