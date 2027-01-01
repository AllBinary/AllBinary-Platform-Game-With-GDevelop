-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDRecolorizer = {}
package.loaded["org.allbinary.game.canvas.GDRecolorizer"] = GDRecolorizer

local Rule = {}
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

local HashMap = java_lazy("java.util.HashMap")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local GDInstructionOperands = java_lazy("org.allbinary.game.canvas.GDInstructionOperands")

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

-- Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
-- class table GDRecolorizer is declared before the requires
GDRecolorizer.__index = GDRecolorizer
GDRecolorizer.className = "GDRecolorizer"
GDRecolorizer.javaClassName = "org.allbinary.game.canvas.GDRecolorizer"
local Hsl = {}
    Hsl.__index = Hsl
    Hsl.className = "Hsl"
    Hsl.javaClassName = "org.allbinary.game.canvas.GDRecolorizer$Hsl"
    GDRecolorizer.Hsl = Hsl

    function Hsl:_init_fields()
        if self.hue == nil then self.hue = 0.0 end
        if self.saturation == nil then self.saturation = 0.0 end
        if self.lightness == nil then self.lightness = 0.0 end
    end
    

    function Hsl._jinit(self, color)
        Hsl._init_fields(self)
            self:set(color)
        return self
    end

    function Hsl.new(...)
        local self = setmetatable({}, Hsl)
        Hsl._jinit(self, ...)
        return self
    end
    

    function Hsl:set(color)
            local r = ((((color) // (1 << ((16) & 31))) & 255) + 0.0) / 255.0
            local g = ((((color) // (1 << ((8) & 31))) & 255) + 0.0) / 255.0
            local b = ((color & 255) + 0.0) / 255.0
            local high = java_fmax(r, java_fmax(g, b))
            local low = java_fmin(r, java_fmin(g, b))
            local range = high - low
            self.lightness = (high + low) / 2.0
            if rawequal(range, 0.0) then
                self.hue = 0.0
                self.saturation = 0.0
            else
                self.saturation = range / ((function() if self.lightness > 0.5 then return 2.0 - high - low else return high + low end end)())
                if rawequal(high, r) then
                    self.hue = (g - b) / range + (((function() if g < b then return 6 else return 0 end end)()) + 0.0)
                elseif rawequal(high, g) then
                    self.hue = (b - r) / range + 2.0
                else
                    self.hue = (r - g) / range + 4.0
                end
                self.hue = self.hue / (6)
            end
    end

-- class table Rule is declared before the requires
    Rule.__index = Rule
    Rule.className = "Rule"
    Rule.javaClassName = "org.allbinary.game.canvas.GDRecolorizer$Rule"
    GDRecolorizer.Rule = Rule

    function Rule:_init_fields()
        if self.from_pRule == nil then self.from_pRule = nil end
        if self.to_pRule == nil then self.to_pRule = nil end
        if self.hueScope_pRule == nil then self.hueScope_pRule = 0.0 end
        if self.saturationScope_pRule == nil then self.saturationScope_pRule = 0.0 end
        if self.lightnessScope_pRule == nil then self.lightnessScope_pRule = 0.0 end
    end
    

    function Rule._jinit(self, from, to, hue, saturation, lightness)
        Rule._init_fields(self)
            hue = hue + 0.0
            saturation = saturation + 0.0
            lightness = lightness + 0.0
            self.from_pRule = Hsl.new(from)
            self.to_pRule = Hsl.new(to)
            self.hueScope_pRule = java_fmax(0, hue / 360.0)
            self.saturationScope_pRule = java_fmax(0, saturation / 100.0)
            self.lightnessScope_pRule = java_fmax(0, lightness / 100.0)
        return self
    end

    function Rule.new(...)
        local self = setmetatable({}, Rule)
        Rule._jinit(self, ...)
        return self
    end
    

    function Rule.clamp(value)
            value = value + 0.0
            return java_fmax(0, java_fmin(1, value))
    end
    

    function Rule.wrap(value)
            value = value + 0.0
            return value - math.floor(value)
    end
    

    function Rule:matches(pixel)
            local difference = Rule.wrap(pixel.hue - self.from_pRule.hue + 0.5) - 0.5
            return (self.hueScope_pRule >= 0.5 or math.abs(difference) <= self.hueScope_pRule) and math.abs(pixel.saturation - self.from_pRule.saturation) <= self.saturationScope_pRule and math.abs(pixel.lightness - self.from_pRule.lightness) <= self.lightnessScope_pRule
    end
    

    function Rule:rgb(pixel)
            local hue = 360.0 * ((function() if rawequal(pixel.saturation, 0.0) then return self.to_pRule.hue else return Rule.wrap(pixel.hue - self.from_pRule.hue + self.to_pRule.hue) end end)())
            local saturation = (function() if pixel.lightness > 0.999 then return self.to_pRule.saturation else return Rule.clamp(pixel.saturation + self.to_pRule.saturation - self.from_pRule.saturation) end end)()
            local lightness = Rule.clamp(pixel.lightness + self.to_pRule.lightness - self.from_pRule.lightness)
            return (((((GDInstructionOperands.channel(hue, saturation, lightness, 0)) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000) | (((((GDInstructionOperands.channel(hue, saturation, lightness, 8)) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000) | GDInstructionOperands.channel(hue, saturation, lightness, 4)
    end


function GDRecolorizer:_init_fields()
    if self.rules_pGDRecolorizer == nil then self.rules_pGDRecolorizer = nil end
    if self.sources_pGDRecolorizer == nil then self.sources_pGDRecolorizer = nil end
    self.rendered_pGDRecolorizer = HashMap.new()
end

function GDRecolorizer._jinit(self, ...)
    local count = select("#", ...)
    if count == 0 then return GDRecolorizer._new0(self, ...)
    elseif count == 3 then return GDRecolorizer._new3(self, ...)
    end
    error("No constructor of GDRecolorizer takes " .. count .. " arguments")
end

function GDRecolorizer.new(...)
    local self = setmetatable({}, GDRecolorizer)
    GDRecolorizer._jinit(self, ...)
    return self
end


function GDRecolorizer._new0(self)
    GDRecolorizer._init_fields(self)
        self.rules_pGDRecolorizer = java_new_array(nil, 0)
        self.sources_pGDRecolorizer = java_new_array(nil, 0, 0)
    return self
end


function GDRecolorizer._new3(self, previous, sources, rule)
    GDRecolorizer._init_fields(self)
        self.sources_pGDRecolorizer = sources
        self.rules_pGDRecolorizer = java_new_array(nil, ((((previous.rules_pGDRecolorizer.n or #previous.rules_pGDRecolorizer) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        table.move(previous.rules_pGDRecolorizer, (0) + 1, (0) + ((previous.rules_pGDRecolorizer.n or #previous.rules_pGDRecolorizer)), (0) + 1, self.rules_pGDRecolorizer)
        self.rules_pGDRecolorizer[(previous.rules_pGDRecolorizer.n or #previous.rules_pGDRecolorizer) + 1] = rule
    return self
end


function GDRecolorizer.apply(pixels, rules)
        local pixel = Hsl.new(0)
        for i = 0, (pixels.n or #pixels) - 1 do
            do
            local color = pixels[i + 1]
            if rawequal(((((color) & 0xFFFFFFFF) >> ((24) & 31))), 0) then
                goto continue_N69398
            end
            pixel:set(color)
            for j = (rules.n or #rules) - 1, 0, -1 do
                if rules[j + 1]:matches(pixel) then
                    pixels[i + 1] = (color & (0xff000000 - 0x100000000)) | rules[j + 1]:rgb(pixel)
                    break
                end
            end
            end
            ::continue_N69398::
        end
end


function GDRecolorizer:frame(animation, frame)
        local frames = self.sources_pGDRecolorizer[math.max(0, math.min(animation, (self.sources_pGDRecolorizer.n or #self.sources_pGDRecolorizer) - 1)) + 1]
        local source = frames[require("java.lang.Math").floorMod(frame, (frames.n or #frames)) + 1]
        if not (self.rendered_pGDRecolorizer:containsKey(source)) then
            local image = source:getSource()
            local width = image:getWidth()
            local height = image:getHeight()
            local pixels = java_typed_array("I", java_new_array(0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
            image:getRGB(pixels, 0, width, 0, 0, width, height)
            GDRecolorizer.apply(pixels, self.rules_pGDRecolorizer)
            local mapped = GDWorldImage.new(image)
            mapped:setFrame(pixels)
            self.rendered_pGDRecolorizer:put(source, mapped)
        end
        return self.rendered_pGDRecolorizer:get(source)
end

GDRecolorizer.EMPTY = GDRecolorizer.new()

return GDRecolorizer

