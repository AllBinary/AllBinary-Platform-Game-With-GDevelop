-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDButtonEffect = {}
package.loaded["org.allbinary.game.layer.GDButtonEffect"] = GDButtonEffect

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDRichText = java_lazy("org.allbinary.game.layer.GDRichText")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")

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

-- State transitions for built-in sprite button effects with a single idle frame. 
-- class table GDButtonEffect is declared before the requires
GDButtonEffect.__index = GDButtonEffect
GDButtonEffect.className = "GDButtonEffect"
GDButtonEffect.javaClassName = "org.allbinary.game.layer.GDButtonEffect"

function GDButtonEffect:_init_fields()
    self.mode_pGDButtonEffect = ""
    self.state_pGDButtonEffect = ""
    self.target_f_pGDButtonEffect = ""
    self.easing_pGDButtonEffect = ""
    if self.start_pGDButtonEffect == nil then self.start_pGDButtonEffect = 0 end
    if self.duration_pGDButtonEffect == nil then self.duration_pGDButtonEffect = 0 end
    if self.from_pGDButtonEffect == nil then self.from_pGDButtonEffect = 0.0 end
    if self.to_pGDButtonEffect == nil then self.to_pGDButtonEffect = 0.0 end
    if self.value_f_pGDButtonEffect == nil then self.value_f_pGDButtonEffect = 0.0 end
    self.color_f_pGDButtonEffect = 0xffffff
    if self.fromColor_pGDButtonEffect == nil then self.fromColor_pGDButtonEffect = 0 end
    if self.toColor_pGDButtonEffect == nil then self.toColor_pGDButtonEffect = 0 end
    self.source_pGDButtonEffect = java_typed_array("I", java_new_array(0, 0))
    self.output_pGDButtonEffect = java_typed_array("I", java_new_array(0, 0))
    if self.width_pGDButtonEffect == nil then self.width_pGDButtonEffect = 0 end
    if self.height_pGDButtonEffect == nil then self.height_pGDButtonEffect = 0 end
    if self.drawWidth_pGDButtonEffect == nil then self.drawWidth_pGDButtonEffect = 0 end
    if self.drawHeight_pGDButtonEffect == nil then self.drawHeight_pGDButtonEffect = 0 end
    if self.thickness_pGDButtonEffect == nil then self.thickness_pGDButtonEffect = 0 end
    if self.edge_pGDButtonEffect == nil then self.edge_pGDButtonEffect = 0 end
    if self.outlined_pGDButtonEffect == nil then self.outlined_pGDButtonEffect = false end
    self.outline_pGDButtonEffect = java_typed_array("I", java_new_array(0, 0))
end

function GDButtonEffect._jinit(self, ...)
    local count = select("#", ...)
    if count == 0 then return GDButtonEffect._new0(self, ...)
    elseif count == 4 then return GDButtonEffect._new4(self, ...)
    end
    error("No constructor of GDButtonEffect takes " .. count .. " arguments")
end

function GDButtonEffect.new(...)
    local self = setmetatable({}, GDButtonEffect)
    GDButtonEffect._jinit(self, ...)
    return self
end


function GDButtonEffect._new0(self)
    GDButtonEffect._init_fields(self)
    return self
end


function GDButtonEffect._new4(self, mode, asset, thickness, outline)
    GDButtonEffect._init_fields(self)
        self.mode_pGDButtonEffect = mode
        self.thickness_pGDButtonEffect = thickness
        if not (outline:isEmpty()) then
            self.edge_pGDButtonEffect = GDRichText.rgb(outline)
        end
        if ("ButtonAnimationName" == "" or string.sub(mode, -#"ButtonAnimationName") == "ButtonAnimationName") or ("ButtonAngleTween" == "" or string.sub(mode, -#"ButtonAngleTween") == "ButtonAngleTween") then
            return
        end
        local image = GDWorldImage.load(asset)
        self.width_pGDButtonEffect = image:getWidth()
        self.height_pGDButtonEffect = image:getHeight()
        self.source_pGDButtonEffect = java_typed_array("I", java_new_array(0, (((self.width_pGDButtonEffect * self.height_pGDButtonEffect) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        image:getRGB(self.source_pGDButtonEffect, 0, self.width_pGDButtonEffect, 0, 0, self.width_pGDButtonEffect, self.height_pGDButtonEffect)
    return self
end


function GDButtonEffect:target()
        return self.target_f_pGDButtonEffect
end


function GDButtonEffect:value()
        return self.value_f_pGDButtonEffect
end


function GDButtonEffect:color()
        return self.color_f_pGDButtonEffect
end


function GDButtonEffect:ease(t)
        t = t + 0.0
        if (("easeOutQuad") == self.easing_pGDButtonEffect) then
            return t * (2.0 - t)
        end
        if (("easeInOutQuad") == self.easing_pGDButtonEffect) then
            return (function() if t < 0.5 then return 2.0 * t * t else return 1.0 - 2.0 * (1.0 - t) * (1.0 - t) end end)()
        end
        if (("easeOutBounce") == self.easing_pGDButtonEffect) then
            if t < 1.0 / 2.75 then
                return 7.5625 * t * t
            end
            local shift = (function() if t < 2.0 / 2.75 then return 1.5 else return (function() if t < 2.5 / 2.75 then return 2.25 else return 2.625 end end)() end end)()
            local bump = t - shift / 2.75
            return 7.5625 * bump * bump + ((function() if rawequal(shift, 1.5) then return 0.75 else return (function() if rawequal(shift, 2.25) then return 0.9375 else return 0.984375 end end)() end end)())
        end
        return t
end


-- throws Exception
function GDButtonEffect:update(layer, next, requested, now, easing, millis)
        local changed = not ((next == self.state_pGDButtonEffect))
        if changed then
            self.duration_pGDButtonEffect = (function() if (#self.state_pGDButtonEffect == 0) then return 0 else return millis end end)()
            self.state_pGDButtonEffect = next
            self.start_pGDButtonEffect = now
            self.easing_pGDButtonEffect = easing
            self.target_f_pGDButtonEffect = requested
            if ("ButtonAnimationName" == "" or string.sub(self.mode_pGDButtonEffect, -#"ButtonAnimationName") == "ButtonAnimationName") then
                if not ((#requested == 0)) and layer.gdObject:setAnimation(layer.gdObject:getAnimation(requested)) then
                    layer:resetAnimation()
                end
                return
            end
            if ("ButtonColorTintTween" == "" or string.sub(self.mode_pGDButtonEffect, -#"ButtonColorTintTween") == "ButtonColorTintTween") then
                self.fromColor_pGDButtonEffect = self.color_f_pGDButtonEffect
                self.toColor_pGDButtonEffect = GDRichText.rgb(requested)
            elseif not (("ButtonObjectEffects" == "" or string.sub(self.mode_pGDButtonEffect, -#"ButtonObjectEffects") == "ButtonObjectEffects")) then
                self.from_pGDButtonEffect = self.value_f_pGDButtonEffect
                self.to_pGDButtonEffect = require("java.lang.Double").parseDouble(requested)
            end
        elseif rawequal(self.duration_pGDButtonEffect, 0) then
            return
        end
        local elapsed = math.max(0, now - self.start_pGDButtonEffect)
        if elapsed >= self.duration_pGDButtonEffect then
            self.duration_pGDButtonEffect = 0
        end
        local progress = (function() if rawequal(self.duration_pGDButtonEffect, 0) then return 1 else return self:ease((elapsed + 0.0) / (self.duration_pGDButtonEffect + 0.0)) end end)()
        self.value_f_pGDButtonEffect = self.from_pGDButtonEffect + (self.to_pGDButtonEffect - self.from_pGDButtonEffect) * progress
        if ("ButtonAngleTween" == "" or string.sub(self.mode_pGDButtonEffect, -#"ButtonAngleTween") == "ButtonAngleTween") then
            layer.gdObject:setAngle((((java_round_l(self.value_f_pGDButtonEffect)) + 0x8000 & 0xFFFF) - 0x8000), layer)
            return
        end
        if ("ButtonScaleTween" == "" or string.sub(self.mode_pGDButtonEffect, -#"ButtonScaleTween") == "ButtonScaleTween") then
            layer.gdObject.scaleX = self.value_f_pGDButtonEffect
            layer.gdObject.scaleY = self.value_f_pGDButtonEffect
        end
        if ("ButtonColorTintTween" == "" or string.sub(self.mode_pGDButtonEffect, -#"ButtonColorTintTween") == "ButtonColorTintTween") then
            self.color_f_pGDButtonEffect = 0
            for shift = 0, 16, 8 do
                local a = (((((self.fromColor_pGDButtonEffect) & 0xFFFFFFFF) >> ((shift) & 31) ~ 0x80000000) - 0x80000000)) & 255
                local b = (((((self.toColor_pGDButtonEffect) & 0xFFFFFFFF) >> ((shift) & 31) ~ 0x80000000) - 0x80000000)) & 255
                self.color_f_pGDButtonEffect = self.color_f_pGDButtonEffect | (((((((((java_round_l((a + 0.0) + ((b - a) + 0.0) * progress)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) << ((shift) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000))
            end
        end
        self:rasterize(layer)
end


function GDButtonEffect:rasterize(layer)
        if rawequal((self.source_pGDButtonEffect.n or #self.source_pGDButtonEffect), 0) then
            return
        end
        local scale = ("ButtonScaleTween" == "" or string.sub(self.mode_pGDButtonEffect, -#"ButtonScaleTween") == "ButtonScaleTween")
        self.drawWidth_pGDButtonEffect = math.max(1, (function() if scale then return (((java_round_l((self.width_pGDButtonEffect + 0.0) * self.value_f_pGDButtonEffect)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return layer.gdObject.width end end)())
        self.drawHeight_pGDButtonEffect = math.max(1, (function() if scale then return (((java_round_l((self.height_pGDButtonEffect + 0.0) * self.value_f_pGDButtonEffect)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return layer.gdObject.height end end)())
        local count = (((self.drawWidth_pGDButtonEffect * self.drawHeight_pGDButtonEffect) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if (self.output_pGDButtonEffect.n or #self.output_pGDButtonEffect) < count then
            self.output_pGDButtonEffect = java_typed_array("I", java_new_array(0, count))
        end
        local grey = (("BlackAndWhite") == self.target_f_pGDButtonEffect)
        local brightness = (function() if ("ButtonObjectEffectTween" == "" or string.sub(self.mode_pGDButtonEffect, -#"ButtonObjectEffectTween") == "ButtonObjectEffectTween") then return self.value_f_pGDButtonEffect else return 1 end end)()
        local red = ((((self.color_f_pGDButtonEffect) // (1 << ((16) & 31))) & 255) + 0.0) * brightness / 255.0
        local green = ((((self.color_f_pGDButtonEffect) // (1 << ((8) & 31))) & 255) + 0.0) * brightness / 255.0
        local blue = ((self.color_f_pGDButtonEffect & 255) + 0.0) * brightness / 255.0
        for y = 0, self.drawHeight_pGDButtonEffect - 1 do
            local row = ((((java_idiv((((y * self.height_pGDButtonEffect) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.drawHeight_pGDButtonEffect)) * self.width_pGDButtonEffect) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            for x = 0, self.drawWidth_pGDButtonEffect - 1 do
                local px = self.source_pGDButtonEffect[row + java_idiv((((x * self.width_pGDButtonEffect) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.drawWidth_pGDButtonEffect) + 1]
                local r = math.min(255, java_int((((((px) // (1 << ((16) & 31))) & 255) + 0.0) * red)))
                local g = math.min(255, java_int((((((px) // (1 << ((8) & 31))) & 255) + 0.0) * green)))
                local b = math.min(255, java_int((((px & 255) + 0.0) * blue)))
                local rgb = (function() if grey then return ((((java_idiv(((((r * 299 + g * 587 + b * 114) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 1000)) * 0x010101) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return (((((r) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000) | (((((g) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000) | b end end)()
                self.output_pGDButtonEffect[y * self.drawWidth_pGDButtonEffect + x + 1] = (px & (0xff000000 - 0x100000000)) | rgb
            end
        end
        self.outlined_pGDButtonEffect = (("Outline") == self.target_f_pGDButtonEffect)
        if self.outlined_pGDButtonEffect then
            if not rawequal((self.outline_pGDButtonEffect.n or #self.outline_pGDButtonEffect), count) then
                self.outline_pGDButtonEffect = java_typed_array("I", java_new_array(0, count))
            end
            for i = 0, count - 1 do
                self.outline_pGDButtonEffect[i + 1] = (self.output_pGDButtonEffect[i + 1] & (0xff000000 - 0x100000000)) | self.edge_pGDButtonEffect
            end
        end
end


function GDButtonEffect:paint(graphics, x, y)
        if rawequal((self.output_pGDButtonEffect.n or #self.output_pGDButtonEffect), 0) then
            return false
        end
        if self.outlined_pGDButtonEffect then
            for step = 0, 16 - 1 do
                local dx = (((java_round_l((self.thickness_pGDButtonEffect + 0.0) * math.cos(java_div(step * require("java.lang.Math").PI, 8)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local dy = (((java_round_l((self.thickness_pGDButtonEffect + 0.0) * math.sin(java_div(step * require("java.lang.Math").PI, 8)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                graphics:drawRGB(self.outline_pGDButtonEffect, 0, self.drawWidth_pGDButtonEffect, (((x + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.drawWidth_pGDButtonEffect, self.drawHeight_pGDButtonEffect, true)
            end
        end
        graphics:drawRGB(self.output_pGDButtonEffect, 0, self.drawWidth_pGDButtonEffect, x, y, self.drawWidth_pGDButtonEffect, self.drawHeight_pGDButtonEffect, true)
        return true
end

GDButtonEffect.EMPTY = GDButtonEffect.new()

return GDButtonEffect

