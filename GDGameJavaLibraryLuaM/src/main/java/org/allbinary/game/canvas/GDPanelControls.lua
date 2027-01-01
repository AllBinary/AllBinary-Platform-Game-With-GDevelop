-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPanelControls = {}
package.loaded["org.allbinary.game.canvas.GDPanelControls"] = GDPanelControls

local Range = {}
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

local WeakHashMap = java_lazy("java.util.WeakHashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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

local function java_round_i(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    return (value // 1) | 0
end

local function java_round_l(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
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

-- Translate panel slider limits and steps to the native 0..100 thumb position. 
-- class table GDPanelControls is declared before the requires
GDPanelControls.__index = GDPanelControls
GDPanelControls.className = "GDPanelControls"
GDPanelControls.javaClassName = "org.allbinary.game.canvas.GDPanelControls"
-- class table Range is declared before the requires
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
            min = min + 0.0
            max = max + 0.0
            step = step + 0.0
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
            input = input + 0.0
            local normalized = (function() if self.step > 0.0 then return self.min + (java_round_l((input - self.min) / self.step) + 0.0) * self.step else return input end end)()
            self.value = java_fmax(self.min, java_fmin(self.max, normalized))
            self.percent = (function() if self.max > self.min then return (((java_round_l((self.value - self.min) * 100.0 / (self.max - self.min))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return 0 end end)()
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
        min = min + 0.0
        max = max + 0.0
        step = step + 0.0
        initial = initial + 0.0
        do
            local i = 0
            while i < sliders:size() do
            do
            local slider = sliders:get(i)
            if not (self.values_pGDPanelControls:containsKey(slider)) then
                local range = Range.new(min, max, step)
                self.values_pGDPanelControls:put(slider, range)
                range:assign(slider, (function() if self.pending_pGDPanelControls:containsKey(slider) then return self.pending_pGDPanelControls:remove(slider) else return initial end end)())
            end
            local range = self.values_pGDPanelControls:get(slider)
            if not (state:enabled(slider, "PanelSpriteSlider")) then
                if not rawequal(slider:Value(), range.percent) then
                    slider:setValue(range.percent)
                end
                goto continue_N66607
            end
            if state:pressing(slider) then
                local x = state:pressingX(slider)
                local width = math.max(1, (((slider:getX2() - slider:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                range:assign(slider, min + (max - min) * (((((x - slider:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) / (width + 0.0))
            elseif not rawequal(slider:Value(), range.percent) then
                range:assign(slider, min + (max - min) * (slider:Value() + 0.0) / 100.0)
            end
            end
            ::continue_N66607::
            i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
end


function GDPanelControls:set(layer, value)
        value = value + 0.0
        if self.values_pGDPanelControls:containsKey(layer) then
            self.values_pGDPanelControls:get(layer):assign(layer, value)
        else
            self.pending_pGDPanelControls:put(layer, value)
        end
end


function GDPanelControls:get(layer)
        return ((function() if self.values_pGDPanelControls:containsKey(layer) then return self.values_pGDPanelControls:get(layer).value else return layer:Value() end end)() + 0.0)
end


function GDPanelControls:reset()
        self.values_pGDPanelControls:clear()
        self.pending_pGDPanelControls:clear()
end

return GDPanelControls

