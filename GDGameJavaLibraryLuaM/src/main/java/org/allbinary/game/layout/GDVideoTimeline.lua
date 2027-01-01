-- Generated Code Do Not Modify
-- package org.allbinary.game.layout

local GDVideoTimeline = {}
package.loaded["org.allbinary.game.layout.GDVideoTimeline"] = GDVideoTimeline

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

-- Playback clock for an imported silent clip with equally sized strips of video frames. 
-- class table GDVideoTimeline is declared before the requires
GDVideoTimeline.__index = GDVideoTimeline
GDVideoTimeline.className = "GDVideoTimeline"
GDVideoTimeline.javaClassName = "org.allbinary.game.layout.GDVideoTimeline"

function GDVideoTimeline:_init_fields()
    if self.frames_pGDVideoTimeline == nil then self.frames_pGDVideoTimeline = 0 end
    if self.stripSize_pGDVideoTimeline == nil then self.stripSize_pGDVideoTimeline = 0 end
    if self.rate_pGDVideoTimeline == nil then self.rate_pGDVideoTimeline = 0.0 end
    if self.time_f_pGDVideoTimeline == nil then self.time_f_pGDVideoTimeline = 0.0 end
    if self.playing_f_pGDVideoTimeline == nil then self.playing_f_pGDVideoTimeline = false end
    if self.loop_f_pGDVideoTimeline == nil then self.loop_f_pGDVideoTimeline = false end
    if self.muted_f_pGDVideoTimeline == nil then self.muted_f_pGDVideoTimeline = false end
    if self.toggleHeld_pGDVideoTimeline == nil then self.toggleHeld_pGDVideoTimeline = false end
    if self.playingAtToggle_pGDVideoTimeline == nil then self.playingAtToggle_pGDVideoTimeline = false end
    if self.volume_f_pGDVideoTimeline == nil then self.volume_f_pGDVideoTimeline = 0.0 end
end


function GDVideoTimeline._jinit(self, frames, stripSize, rate, loop, volume)
    GDVideoTimeline._init_fields(self)
        rate = rate + 0.0
        volume = volume + 0.0
        if frames < 0 or stripSize < 1 or not (rate > 0.0) then
            error(require("java.lang.IllegalArgumentException").new("Invalid video dimensions"), 0)
        end
        self.frames_pGDVideoTimeline = frames
        self.stripSize_pGDVideoTimeline = stripSize
        self.rate_pGDVideoTimeline = rate
        self.loop_f_pGDVideoTimeline = loop
        self.volume_f_pGDVideoTimeline = java_fmax(0, java_fmin(100, volume))
    return self
end

function GDVideoTimeline.new(...)
    local self = setmetatable({}, GDVideoTimeline)
    GDVideoTimeline._jinit(self, ...)
    return self
end


function GDVideoTimeline:toggleRequested(down)
        local edge = down and not (self.toggleHeld_pGDVideoTimeline) and self.frames_pGDVideoTimeline > 0
        if edge then
            self.playingAtToggle_pGDVideoTimeline = self.playing_f_pGDVideoTimeline
        end
        self.toggleHeld_pGDVideoTimeline = down and self.frames_pGDVideoTimeline > 0
        return edge
end


function GDVideoTimeline:play()
        if rawequal(self.frames_pGDVideoTimeline, 0) then
            return
        end
        if self.time_f_pGDVideoTimeline >= self:duration() then
            self.time_f_pGDVideoTimeline = 0.0
        end
        self.playing_f_pGDVideoTimeline = true
end


function GDVideoTimeline:pause()
        self.playing_f_pGDVideoTimeline = false
end


function GDVideoTimeline:playing()
        return self.playing_f_pGDVideoTimeline
end


function GDVideoTimeline:wasPlaying()
        return self.playingAtToggle_pGDVideoTimeline
end


function GDVideoTimeline:looping()
        return self.loop_f_pGDVideoTimeline
end


function GDVideoTimeline:muted()
        return self.muted_f_pGDVideoTimeline
end


function GDVideoTimeline:loop(enabled)
        if self.frames_pGDVideoTimeline > 0 then
            self.loop_f_pGDVideoTimeline = enabled
        end
end


function GDVideoTimeline:mute(enabled)
        if self.frames_pGDVideoTimeline > 0 then
            self.muted_f_pGDVideoTimeline = enabled
        end
end


function GDVideoTimeline:volume_j1(value)
        value = value + 0.0
        if self.frames_pGDVideoTimeline > 0 then
            self.volume_f_pGDVideoTimeline = java_fmax(0, java_fmin(100, value))
        end
end


function GDVideoTimeline:volume_j0()
        return self.volume_f_pGDVideoTimeline
end
function GDVideoTimeline:volume(...)
    local count = select("#", ...)
    if count == 1 then return self:volume_j1(...) end
    if count == 0 then return self:volume_j0(...) end
    error("No method volume takes " .. count .. " arguments")
end
GDVideoTimeline.volume__jdispatcher = GDVideoTimeline.volume


function GDVideoTimeline:duration()
        return (self.frames_pGDVideoTimeline + 0.0) / self.rate_pGDVideoTimeline
end


function GDVideoTimeline:time()
        return self.time_f_pGDVideoTimeline
end


function GDVideoTimeline:seek(seconds)
        seconds = seconds + 0.0
        if self.frames_pGDVideoTimeline > 0 and not ((seconds ~= seconds)) then
            self.time_f_pGDVideoTimeline = java_fmax(0, java_fmin(self:duration(), seconds))
        end
end


function GDVideoTimeline:advance(milliseconds)
        if not (self.playing_f_pGDVideoTimeline) or milliseconds <= 0 then
            return
        end
        self.time_f_pGDVideoTimeline = self.time_f_pGDVideoTimeline + ((milliseconds + 0.0) * 0.001)
        if self.time_f_pGDVideoTimeline >= self:duration() then
            if self.loop_f_pGDVideoTimeline then
                self.time_f_pGDVideoTimeline = java_fmod(self.time_f_pGDVideoTimeline, (self:duration()))
            else
                self.time_f_pGDVideoTimeline = self:duration()
                self.playing_f_pGDVideoTimeline = false
            end
        end
end


function GDVideoTimeline:frame()
        return math.max(0, math.min((((self.frames_pGDVideoTimeline - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), java_int((self.time_f_pGDVideoTimeline * self.rate_pGDVideoTimeline))))
end


function GDVideoTimeline:strip()
        return java_idiv(self:frame(), self.stripSize_pGDVideoTimeline)
end


function GDVideoTimeline:offset()
        return java_irem(self:frame(), self.stripSize_pGDVideoTimeline)
end

GDVideoTimeline.EMPTY = GDVideoTimeline.new(0, 1, 1, false, 0)

return GDVideoTimeline

