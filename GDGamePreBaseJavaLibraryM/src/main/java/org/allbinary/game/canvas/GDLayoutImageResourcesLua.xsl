<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources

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

local Image = java_lazy("javax.microedition.lcdui.Image")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources")
local GDResources = java_lazy("org.allbinary.game.gd.resource.GDResources")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local ImageCache = java_lazy("org.allbinary.image.ImageCache")
local ImageCacheFactory = java_lazy("org.allbinary.image.ImageCacheFactory")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local PlatformAssetManager = java_lazy("org.allbinary.logic.system.PlatformAssetManager")
local ImageCopyUtil = java_lazy("org.allbinary.media.image.ImageCopyUtil")
local ImageScaleUtil = java_lazy("org.allbinary.media.image.ImageScaleUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")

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

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) &gt; 0 then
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
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"
setmetatable(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, {__index = SpecialAnimation})

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:_init_fields()
    self.imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = ImageCopyUtil.getInstance()
    self.imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = ImageScaleUtil.getInstance()
    self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = ImageCacheFactory.getInstance()
    self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = GDResources.getInstance()
    self.platformAssetManager_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = PlatformAssetManager.getInstance()
    self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList = BasicArrayListD.new()
    if self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray = nil end
end


-- throws Exception
function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate()
        if rawequal(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.new()
        end
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstance()
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getEnemyWidth(createIndex)
        return java_int(((self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList:get(createIndex))[1]:getWidth()))
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "getEnemyWidth", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getEnemyHeight(createIndex)
        return java_int(((self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList:get(createIndex))[1]:getHeight()))
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "getEnemyHeight", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name13"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name13"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name13"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name13"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name16"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name16"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name16"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name16"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources._init_fields(self)
        -- super(...) made self above
        self.logUtil:putF(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
        local pointFactory = PointFactory.getInstance()
        local hashTable = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getHashtableP()
        local scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        local scaleLayout = 1
        local scaleTouchButtons = 1.0
        local size = 0
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.A18_25_SPACE_SHIPS_05}
        local </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.INVADER1_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.A18_25_SPACE_SHIPS_29}
        local </xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.INVADER2_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.A18_25_SPACE_SHIPS_44}
        local </xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.INVADER3_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.PLAYER_18_25_SPACE_SHIPS_46}
        local </xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.SHIP_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BG_2}
        local </xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BACKGROUND_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.LASER}
        local </xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BULLET_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.LEFT}
        local </xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.LEFT_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.RIGHT}
        local </xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.RIGHT_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.FIRE}
        local </xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.FIRE_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.SPACESTATION_002}
        local </xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BOMB}
        local </xsl:text><xsl:value-of select="$name13"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name13"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BOMB_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BASE}
        local </xsl:text><xsl:value-of select="$name16"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name16"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BASE_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList:add(self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList:add(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList:add(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources._jinit(self, ...)
    return self
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:validateSprites(name, resourceArray, imageArray)
        local commonSeps = CommonSeps.getInstance()
        local size = (imageArray.n or #imageArray)
        local image = nil
        for index = 0, size - 1 do
            image = imageArray[index + 1]
            if image:getWidth() &gt; image:getHeight() and not rawequal(math.fmod(image:getWidth(), image:getHeight()), 0) then
                self.logUtil:put(tostring(StringMaker.new():appendint(index):append(name):appendint(java_int(image:getWidth())):append(commonSeps.COLON):appendint(java_int(image:getHeight()))), self, self.commonStrings.PROCESS, require("java.lang.Exception").new())
            end
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "validateSprites", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "string"))) and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == "table"))) end, "ClassOrInterfaceType:String,ArrayType:[ClassOrInterfaceType:String,ArrayType:[ClassOrInterfaceType:Image")

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {}
package.loaded["org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"] = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources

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

local Image = java_lazy("javax.microedition.lcdui.Image")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil")
local GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources")
local GDResources = java_lazy("org.allbinary.game.gd.resource.GDResources")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local ImageCache = java_lazy("org.allbinary.image.ImageCache")
local ImageCacheFactory = java_lazy("org.allbinary.image.ImageCacheFactory")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local PlatformAssetManager = java_lazy("org.allbinary.logic.system.PlatformAssetManager")
local ImageCopyUtil = java_lazy("org.allbinary.media.image.ImageCopyUtil")
local ImageScaleUtil = java_lazy("org.allbinary.media.image.ImageScaleUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")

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

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) &gt; 0 then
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

--Layout name=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
-- class table GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources is declared before the requires
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.__index = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.className = "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.javaClassName = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"
setmetatable(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, {__index = SpecialAnimation})

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:_init_fields()
    self.imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = ImageCopyUtil.getInstance()
    self.imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = ImageScaleUtil.getInstance()
    self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = ImageCacheFactory.getInstance()
    self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = GDResources.getInstance()
    self.platformAssetManager_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = PlatformAssetManager.getInstance()
    self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
    if self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources == nil then self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = nil end
    if self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray == nil then self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = nil end
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = nil end
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle == nil then self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = nil end
end


-- throws Exception
function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate()
        if rawequal(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_f = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.new()
        end
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstance()
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_f
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width(index)
        return self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getWidth()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height(index)
        return self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[index + 1]:getHeight()
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources._init_fields(self)
        -- super(...) made self above
        self.logUtil:putF(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
        local pointFactory = PointFactory.getInstance()
        local hashTable = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getHashtableP()
        local scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        local scaleLayout = 1
        local scaleTouchButtons = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
        local size = 0
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = {self.gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BG_2}
        local </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 = self.imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:getWithKey(self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray[1])
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = {</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0}
        hashTable:put(self.animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.BACKGROUND_IMAGE_ARRAY_NAME, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getWidth(), self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources[1]:getHeight())
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
    return self
end

function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.new(...)
    local self = setmetatable({}, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources._jinit(self, ...)
    return self
end


function GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources:validateSprites(name, resourceArray, imageArray)
        local commonSeps = CommonSeps.getInstance()
        local size = (imageArray.n or #imageArray)
        local image = nil
        for index = 0, size - 1 do
            image = imageArray[index + 1]
            if image:getWidth() &gt; image:getHeight() and not rawequal(math.fmod(image:getWidth(), image:getHeight()), 0) then
                self.logUtil:put(tostring(StringMaker.new():appendint(index):append(name):appendint(java_int(image:getWidth())):append(commonSeps.COLON):appendint(java_int(image:getHeight()))), self, self.commonStrings.PROCESS, require("java.lang.Exception").new())
            end
        end
end
java_overload(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, "validateSprites", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "string"))) and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == "table"))) end, "ClassOrInterfaceType:String,ArrayType:[ClassOrInterfaceType:String,ArrayType:[ClassOrInterfaceType:Image")

GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
