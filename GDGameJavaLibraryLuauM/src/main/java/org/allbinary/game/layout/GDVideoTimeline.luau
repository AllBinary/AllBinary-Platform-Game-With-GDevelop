--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layout

local GDVideoTimeline = {}
JR.loaded["org.allbinary.game.layout.GDVideoTimeline"] = GDVideoTimeline

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Double = JR.java_lazy("java.lang.Double")
local Math = JR.java_lazy("java.lang.Math")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")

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

local luau_idiv, luau_ldiv, luau_irem, luau_imul = JR.idiv, JR.ldiv, JR.irem, JR.imul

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
        if frames < 0 or stripSize < 1 or not (rate > 0.0) then
            error(require("java.lang.IllegalArgumentException").new("Invalid video dimensions"), 0)
        end
        self.frames_pGDVideoTimeline = frames
        self.stripSize_pGDVideoTimeline = stripSize
        self.rate_pGDVideoTimeline = rate
        self.loop_f_pGDVideoTimeline = loop
        self.volume_f_pGDVideoTimeline = math.max(0, math.min(100, volume))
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
        if self.frames_pGDVideoTimeline == 0 then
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
        if self.frames_pGDVideoTimeline > 0 then
            self.volume_f_pGDVideoTimeline = math.max(0, math.min(100, value))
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
        if self.frames_pGDVideoTimeline > 0 and not ((seconds ~= seconds)) then
            self.time_f_pGDVideoTimeline = math.max(0, math.min(self:duration(), seconds))
        end
end


function GDVideoTimeline:advance(milliseconds)
        if not (self.playing_f_pGDVideoTimeline) or milliseconds <= 0 then
            return
        end
        self.time_f_pGDVideoTimeline = self.time_f_pGDVideoTimeline + ((milliseconds + 0.0) * 0.001)
        if self.time_f_pGDVideoTimeline >= self:duration() then
            if self.loop_f_pGDVideoTimeline then
                self.time_f_pGDVideoTimeline = math.fmod(self.time_f_pGDVideoTimeline, (self:duration()))
            else
                self.time_f_pGDVideoTimeline = self:duration()
                self.playing_f_pGDVideoTimeline = false
            end
        end
end


function GDVideoTimeline:frame()
        return math.max(0, math.min((((self.frames_pGDVideoTimeline - 1) + 2147483648) % 4294967296 - 2147483648), JR.d2i((self.time_f_pGDVideoTimeline * self.rate_pGDVideoTimeline))))
end


function GDVideoTimeline:strip()
        return luau_idiv(self:frame(), self.stripSize_pGDVideoTimeline)
end


function GDVideoTimeline:offset()
        return luau_irem(self:frame(), self.stripSize_pGDVideoTimeline)
end

GDVideoTimeline.EMPTY = GDVideoTimeline.new(0, 1, 1, false, 0)

return GDVideoTimeline

