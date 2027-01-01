--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDFlash = {}
JR.loaded["org.allbinary.game.canvas.GDFlash"] = GDFlash

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Boolean = JR.java_lazy("java.lang.Boolean")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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

-- One running flash per behavior and object, advanced in layer time. 
-- class table GDFlash is declared before the requires
GDFlash.__index = GDFlash
GDFlash.className = "GDFlash"
GDFlash.javaClassName = "org.allbinary.game.canvas.GDFlash"

function GDFlash:_init_fields()
    if self.kind_pGDFlash == nil then self.kind_pGDFlash = nil end
    if self.halfPeriod_pGDFlash == nil then self.halfPeriod_pGDFlash = 0.0 end
    if self.elapsed_pGDFlash == nil then self.elapsed_pGDFlash = 0 end
    if self.duration_pGDFlash == nil then self.duration_pGDFlash = 0 end
    if self.running_f_pGDFlash == nil then self.running_f_pGDFlash = false end
    if self.original_pGDFlash == nil then self.original_pGDFlash = false end
    if self.opacity_pGDFlash == nil then self.opacity_pGDFlash = 0.0 end
    if self.target_pGDFlash == nil then self.target_pGDFlash = 0.0 end
    if self.color_pGDFlash == nil then self.color_pGDFlash = nil end
    if self.tint_pGDFlash == nil then self.tint_pGDFlash = nil end
    self.effect_pGDFlash = ""
end


function GDFlash._jinit(self, kind, period)
    GDFlash._init_fields(self)
        self.kind_pGDFlash = kind
        self.halfPeriod_pGDFlash = period
    return self
end

function GDFlash.new(...)
    local self = setmetatable({}, GDFlash)
    GDFlash._jinit(self, ...)
    return self
end


function GDFlash:running()
        return self.running_f_pGDFlash
end


function GDFlash:period_j0()
        return self.halfPeriod_pGDFlash
end


function GDFlash:period_j1(seconds)
        self.halfPeriod_pGDFlash = math.max(0.001, seconds)
end
function GDFlash:period(...)
    local count = select("#", ...)
    if count == 0 then return self:period_j0(...) end
    if count == 1 then return self:period_j1(...) end
    error("No method period takes " .. count .. " arguments")
end
GDFlash.period__jdispatcher = GDFlash.period


-- throws Exception
function GDFlash:start(layer, state, seconds, tint, target, effect)
        if self.running_f_pGDFlash and not ((self.effect_pGDFlash == effect)) then
            self:stop(layer, state)
        end
        if not (self.running_f_pGDFlash) then
            self.color_pGDFlash = layer.gdObject.basicColor
            self.opacity_pGDFlash = layer.gdObject.opacity
            self.original_pGDFlash = (function() if (self.kind_pGDFlash == "FlashEffect") then return (string.lower(tostring(state:effects(layer):getOrDefault(effect, "false"))) == "true") else return layer:isVisible() end end)()
            self.running_f_pGDFlash = true
            self.elapsed_pGDFlash = 0
        end
        self.tint_pGDFlash = tint
        self.effect_pGDFlash = effect
        self.target_pGDFlash = math.max(0, math.min(255, target))
        self.duration_pGDFlash = (function() if seconds > 0.0 then return JR.add(self.elapsed_pGDFlash, math.max(1, math.floor(seconds * 1000.0 + 0.5))) else return 0 end end)()
        self:step(layer, state, 0)
end


-- throws Exception
function GDFlash:stop(layer, state)
        if self.running_f_pGDFlash then
            self.running_f_pGDFlash = false
            self:apply(layer, state, false, 0)
        end
end


-- throws Exception
function GDFlash:step(layer, state, delta)
        if not (self.running_f_pGDFlash) then
            return
        end
        self.elapsed_pGDFlash = self.elapsed_pGDFlash + (delta)
        if self.duration_pGDFlash > 0 and self.elapsed_pGDFlash >= self.duration_pGDFlash then
            self:stop(layer, state)
            return
        end
        local phase = (math.fmod(luau_ldiv(self.elapsed_pGDFlash, math.max(1.0, 1000.0 * self.halfPeriod_pGDFlash)), 2) + 0)
        local t = (function() if phase <= 1.0 then return phase else return 2.0 - phase end end)()
        local ease = (function() if t < 0.5 then return 4.0 * t * t * t else return 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t) end end)()
        self:apply(layer, state, phase < 1.0, ease)
end


-- throws Exception
function GDFlash:apply(layer, state, on, ease)
        do
            local switch_value = self.kind_pGDFlash
            if switch_value == "Flash" then
                layer:setVisible(on ~= self.original_pGDFlash)
                
            elseif switch_value == "FlashColor" then
                layer.gdObject.basicColor = (function() if on then return self.tint_pGDFlash else return self.color_pGDFlash end end)()
                layer:setBasicColor(layer.gdObject.basicColor)
                
            elseif switch_value == "FlashOpacity" then
                layer.gdObject.opacity = (self.opacity_pGDFlash + (self.target_pGDFlash - self.opacity_pGDFlash) * ease)
                layer:updateGDObject(0)
                
            elseif switch_value == "FlashEffect" then
                state:effects(layer):put(self.effect_pGDFlash, tostring(on ~= self.original_pGDFlash))
                
            end
        end
end

return GDFlash

