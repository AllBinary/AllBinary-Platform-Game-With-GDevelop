--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPanelControls = {}
JR.loaded["org.allbinary.game.canvas.GDPanelControls"] = GDPanelControls

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Double = JR.java_lazy("java.lang.Double")
local Math = JR.java_lazy("java.lang.Math")
local WeakHashMap = java_lazy("java.util.WeakHashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local Range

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

-- Translate panel slider limits and steps to the native 0..100 thumb position. 
-- class table GDPanelControls is declared before the requires
GDPanelControls.__index = GDPanelControls
GDPanelControls.className = "GDPanelControls"
GDPanelControls.javaClassName = "org.allbinary.game.canvas.GDPanelControls"
Range = {}
    Range.__index = Range
    Range.className = "Range"
    Range.javaClassName = "org.allbinary.game.canvas.GDPanelControls$Range"
    GDPanelControls.Range = Range

    function Range:_init_fields()
        if self.min == nil then self.min = 0.0 end
        if self.max == nil then self.max = 0.0 end
        if self.step == nil then self.step = 0.0 end
        if self.value == nil then self.value = 0.0 end
        if self.percent == nil then self.percent = 0 end
    end
    

    function Range._jinit(self, min, max, step)
        Range._init_fields(self)
            self.min = min
            self.max = max
            self.step = step
        return self
    end

    function Range.new(...)
        local self = setmetatable({}, Range)
        Range._jinit(self, ...)
        return self
    end
    

    function Range:assign(layer, input)
            local normalized = (function() if self.step > 0.0 then return JR.add(self.min, math.floor((input - self.min) / self.step + 0.5) * self.step) else return input end end)()
            self.value = math.max(self.min, math.min(self.max, normalized))
            self.percent = (function() if self.max > self.min then return JR.toint(math.floor((self.value - self.min) * 100.0 / (self.max - self.min) + 0.5)) else return 0 end end)()
            layer:setValue(self.percent)
    end


function GDPanelControls:_init_fields()
    self.values_pGDPanelControls = WeakHashMap.new()
    self.pending_pGDPanelControls = WeakHashMap.new()
end

function GDPanelControls._jinit(self)
    GDPanelControls._init_fields(self)
    return self
end

function GDPanelControls.new()
    return GDPanelControls._jinit(setmetatable({}, GDPanelControls))
end


function GDPanelControls:update(state, sliders, min, max, step, initial)
        do
            local i = 0
            while i < sliders:size() do
            local slider = sliders:get(i)
            if not (self.values_pGDPanelControls:containsKey(slider)) then
                local range = Range.new(min, max, step)
                self.values_pGDPanelControls:put(slider, range)
                range:assign(slider, (function() if self.pending_pGDPanelControls:containsKey(slider) then return self.pending_pGDPanelControls:remove(slider) else return initial end end)())
            end
            local range = self.values_pGDPanelControls:get(slider)
            if not (state:enabled(slider, "PanelSpriteSlider")) then
                if slider:Value() ~= range.percent then
                    slider:setValue(range.percent)
                end
                i = i + (1); continue
            end
            if state:pressing(slider) then
                local x = state:pressingX(slider)
                local width = math.max(1, (((slider:getX2() - slider:getXP()) + 2147483648) % 4294967296 - 2147483648))
                range:assign(slider, min + (max - min) * (((((x - slider:getXP()) + 2147483648) % 4294967296 - 2147483648)) + 0.0) / (width + 0.0))
            elseif slider:Value() ~= range.percent then
                range:assign(slider, min + (max - min) * (slider:Value() + 0.0) / 100.0)
            end
            i = i + (1)
            end
        end
end


function GDPanelControls:set(layer, value)
        if self.values_pGDPanelControls:containsKey(layer) then
            self.values_pGDPanelControls:get(layer):assign(layer, value)
        else
            self.pending_pGDPanelControls:put(layer, value)
        end
end


function GDPanelControls:get(layer)
        return (function() if self.values_pGDPanelControls:containsKey(layer) then return self.values_pGDPanelControls:get(layer).value else return layer:Value() end end)()
end


function GDPanelControls:reset()
        self.values_pGDPanelControls:clear()
        self.pending_pGDPanelControls:clear()
end

return GDPanelControls

