<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>--instancesAsString=,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name1"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name2"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name3"/><xsl:text>,:</xsl:text><xsl:value-of select="$name4"/><xsl:text>,:</xsl:text><xsl:value-of select="$name5"/><xsl:text>,:</xsl:text><xsl:value-of select="$name6"/><xsl:text>,:</xsl:text><xsl:value-of select="$name7"/><xsl:text>,Below:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources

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

local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth &gt; 32 then return false end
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

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
end

local function java_idiv(a, b)
    local q = a / b
    if q &lt; 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q &lt; 0 and q * b ~= a then q = q + 1 end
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
    if value &lt; 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

--Layout name=Phase1
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources"
setmetatable(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, {__index = SpecialAnimation})

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources:_init_fields()
    self.INVADER1_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_image_array"
    self.INVADER1_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_animation"
    self.INVADER1_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_procedural_animation"
    self.INVADER1_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_rectangle"
    self.INVADER2_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_image_array"
    self.INVADER2_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_animation"
    self.INVADER2_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_procedural_animation"
    self.INVADER2_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_rectangle"
    self.INVADER3_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array"
    self.INVADER3_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation"
    self.INVADER3_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation"
    self.INVADER3_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle"
    self.SHIP_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array"
    self.SHIP_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation"
    self.SHIP_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation"
    self.SHIP_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle"
    self.BACKGROUND_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array"
    self.BACKGROUND_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation"
    self.BACKGROUND_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation"
    self.BACKGROUND_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle"
    self.BULLET_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_image_array"
    self.BULLET_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_animation"
    self.BULLET_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_procedural_animation"
    self.BULLET_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_rectangle"
    self.LEFT_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_image_array"
    self.LEFT_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_animation"
    self.LEFT_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_procedural_animation"
    self.LEFT_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_rectangle"
    self.RIGHT_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_image_array"
    self.RIGHT_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_animation"
    self.RIGHT_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_procedural_animation"
    self.RIGHT_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_rectangle"
    self.FIRE_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_image_array"
    self.FIRE_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_animation"
    self.FIRE_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_procedural_animation"
    self.FIRE_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_rectangle"
    self.SCORETEXT_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_image_array"
    self.SCORETEXT_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_animation"
    self.SCORETEXT_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_procedural_animation"
    self.SCORETEXT_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_rectangle"
    self.SCORENUM_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_image_array"
    self.SCORENUM_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_animation"
    self.SCORENUM_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_procedural_animation"
    self.SCORENUM_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_rectangle"
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_image_array"
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_animation"
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_procedural_animation"
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_rectangle"
    self.BOMB_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_image_array"
    self.BOMB_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_animation"
    self.BOMB_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_procedural_animation"
    self.BOMB_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_rectangle"
    self.COUNT_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_image_array"
    self.COUNT_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_animation"
    self.COUNT_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_procedural_animation"
    self.COUNT_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_rectangle"
    self.BOMBTEXTNUM_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_image_array"
    self.BOMBTEXTNUM_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_animation"
    self.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_procedural_animation"
    self.BOMBTEXTNUM_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_rectangle"
    self.BASE_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_image_array"
    self.BASE_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_animation"
    self.BASE_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_procedural_animation"
    self.BASE_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_rectangle"
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources._init_fields(self)
        -- super(...) made self above
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources._jinit(self, ...)
    return self
end

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.new()

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>--instancesAsString=,:</xsl:text><xsl:value-of select="$name10"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:</xsl:text><xsl:value-of select="$name9"/><xsl:text>,:</xsl:text><xsl:value-of select="$name11"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources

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

local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth &gt; 32 then return false end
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

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
end

local function java_idiv(a, b)
    local q = a / b
    if q &lt; 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q &lt; 0 and q * b ~= a then q = q + 1 end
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
    if value &lt; 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

--Layout name=</xsl:text><xsl:value-of select="$name10"/><xsl:text>
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources"
setmetatable(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, {__index = SpecialAnimation})

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources:_init_fields()
    self.BACKGROUND_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_image_array"
    self.BACKGROUND_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_animation"
    self.BACKGROUND_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_procedural_animation"
    self.BACKGROUND_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_rectangle"
    self.TITLE_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_image_array"
    self.TITLE_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_animation"
    self.TITLE_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_procedural_animation"
    self.TITLE_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_rectangle"
    self.INSTRUCTION1_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array"
    self.INSTRUCTION1_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation"
    self.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation"
    self.INSTRUCTION1_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle"
    self.INSTRUCTION2_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array"
    self.INSTRUCTION2_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation"
    self.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation"
    self.INSTRUCTION2_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle"
    self.INSTRUCTION1B_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array"
    self.INSTRUCTION1B_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation"
    self.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation"
    self.INSTRUCTION1B_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle"
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources._init_fields(self)
        -- super(...) made self above
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources._jinit(self, ...)
    return self
end

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.new()

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[4]/name"/>
<xsl:variable name="name1" select="$scene/objects[7]/name"/>
<xsl:variable name="name2" select="$scene/objects[8]/name"/>
<xsl:variable name="name3" select="$scene/objects[9]/name"/>
<xsl:variable name="name4" select="$scene/objects[14]/name"/>
<xsl:variable name="name5" select="$scene/objects[11]/name"/>
<xsl:variable name="name6" select="$scene/objects[10]/name"/>
<xsl:variable name="name7" select="$scene/objects[15]/name"/>
<xsl:variable name="name8" select="$scene/objects[5]/name"/>
<xsl:variable name="name9" select="$scene/objects[1]/name"/>
<xsl:variable name="name10" select="$scene/objects[2]/name"/>
<xsl:variable name="name11" select="$scene/objects[3]/name"/>
<xsl:variable name="name12" select="$scene/objects[6]/name"/>
<xsl:variable name="name13" select="$scene/objects[12]/name"/>
<xsl:variable name="name14" select="$scene/objects[13]/name"/>
<xsl:variable name="name15" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
