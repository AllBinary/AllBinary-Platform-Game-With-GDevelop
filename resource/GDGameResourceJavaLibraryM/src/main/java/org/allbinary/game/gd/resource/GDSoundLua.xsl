<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:param name="GDNAME"/><xsl:param name="GD_FILE_NAME"/><xsl:param name="GD_DURATION"/><xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index + 1]"/>
<xsl:variable name="gd" select="concat('GD',$index)"/>
<xsl:variable name="prefix" select="concat($gd,'SpecialAnimation')"/>
<xsl:variable name="externals" select="/game/externalLayouts[associatedLayout=$scene/name]"/>
<xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
<xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>
<xsl:template match="/">

<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource

local GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound = {}
package.loaded["org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound"] = GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound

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

local Sound = java_lazy("org.allbinary.media.audio.Sound")
local CompositeSound = require("org.allbinary.media.audio.CompositeSound")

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

-- class table GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound is declared before the requires
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.__index = GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.className = "GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound"
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.javaClassName = "org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound"
setmetatable(GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound, {__index = CompositeSound})


function GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound._jinit(self)
    java_super_init(CompositeSound, self, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
        -- super(...) made self above
    return self
end

function GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound)
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound._jinit(self, ...)
    return self
end


function GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.getInstance()
        return GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.soundInterface
end


function GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound:getDuration()
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
end
java_overload(GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound, "getDuration", 0, nil, "")

GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.soundInterface = GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.new()

return GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound

</xsl:text>
</xsl:template>
</xsl:stylesheet>
