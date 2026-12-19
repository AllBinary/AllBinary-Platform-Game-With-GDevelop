<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.special

local GDCustomCollidableBehavior = {}
package.loaded["org.allbinary.game.layer.special.GDCustomCollidableBehavior"] = GDCustomCollidableBehavior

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

local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
</xsl:text><xsl:for-each select="layouts"><xsl:text>local GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>SpecialAnimationGlobals = java_lazy("org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>SpecialAnimationGlobals")
</xsl:text></xsl:for-each><xsl:text>local CollidableBaseBehavior = require("org.allbinary.game.collision.CollidableBaseBehavior")
local CollidableInterfaceCompositeInterface = java_lazy("org.allbinary.game.collision.CollidableInterfaceCompositeInterface")
local Group = java_lazy("org.allbinary.game.identification.Group")
local GroupInterface = java_lazy("org.allbinary.game.identification.GroupInterface")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")
local GDCustomGameLayer = java_lazy("org.allbinary.game.layer.GDCustomGameLayer")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local ForcedLogUtil = java_lazy("org.allbinary.logic.communication.log.ForcedLogUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local GeographicMapCellType = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellType")
local GeographicMapCompositeInterface = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface")
local SimpleGeographicMapCellPositionFactory = java_lazy("org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory")
local CollidableDestroyableDamageableLayer = java_lazy("org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer")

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

local java_super_found = setmetatable({}, {__mode = "k"})
local function java_super(class, name, count)
    local byName = java_super_found[class]
    local byCount = byName and byName[name]
    local found = byCount and byCount[count]
    if found ~= nil then return found end
    local mangled = name .. "_j" .. count
    local current = class
    while type(current) == "table" do
        local method = rawget(current, mangled)
        if method == nil then
            method = rawget(current, name)
            if method ~= nil and method == rawget(current, name .. "__jdispatcher") then method = nil end
        end
        if method ~= nil then found = method break end
        local parent = getmetatable(current)
        local index = parent and parent.__index
        if index == current then index = nil end
        current = index
    end
    if found == nil then return class[name] end
    if byName == nil then byName = {} java_super_found[class] = byName end
    if byCount == nil then byCount = {} byName[name] = byCount end
    byCount[count] = found
    return found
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

-- class table GDCustomCollidableBehavior is declared before the requires
GDCustomCollidableBehavior.__index = GDCustomCollidableBehavior
GDCustomCollidableBehavior.className = "GDCustomCollidableBehavior"
GDCustomCollidableBehavior.javaClassName = "org.allbinary.game.layer.special.GDCustomCollidableBehavior"
setmetatable(GDCustomCollidableBehavior, {__index = CollidableBaseBehavior})

function GDCustomCollidableBehavior:_init_fields()
    self.stringUtil_pGDCustomCollidableBehavior = StringUtil.getInstance()
    if self.conditionWIthGroupActions == nil then self.conditionWIthGroupActions = nil end
end


function GDCustomCollidableBehavior._jinit(self, collidableBehavior, collidable)
    java_super_init(CollidableBaseBehavior, self, collidable)
    GDCustomCollidableBehavior._init_fields(self)
        -- super(...) made self above
        self.conditionWIthGroupActions = collidableBehavior
    return self
end

function GDCustomCollidableBehavior.new(...)
    local self = setmetatable({}, GDCustomCollidableBehavior)
    GDCustomCollidableBehavior._jinit(self, ...)
    return self
end


function GDCustomCollidableBehavior:isCollision(ownerLayer, collisionLayer)
        local collisionMaskCustomGameLayer = (collisionLayer)
        return java_super(CollidableBaseBehavior, "isCollision", 2)(self, ownerLayer, collisionLayer)
end
java_overload(GDCustomCollidableBehavior, "isCollision", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "CollidableCompositeLayer")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer")


function GDCustomCollidableBehavior:isCollision2(ownerLayer, collisionLayer)
        if (collisionLayer:getCollidableInferface()).conditionWIthGroupActions.groupWithActionsList:size() &gt; 0 then
            if not rawequal(ownerLayer:getGroupInterface()[1], collisionLayer:getGroupInterface()[1]) then
                return java_super(CollidableBaseBehavior, "isCollision", 2)(self, ownerLayer, collisionLayer)
            end
        else
        end
        return false
end
java_overload(GDCustomCollidableBehavior, "isCollision2", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "CollidableCompositeLayer")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer")


-- throws Exception
function GDCustomCollidableBehavior:collide(ownerLayer, collisionLayer)
        if (collisionLayer):isDestroyed() then
            return
        end
        if (ownerLayer):isDestroyed() then
            return
        end
        if self.conditionWIthGroupActions.groupWithActionsList:size() &gt; 0 then
            local groupInterfaceArray = collisionLayer:getGroupInterface()
            local size = (groupInterfaceArray.n or #groupInterfaceArray)
            local indexOfGroup = 0
            local node = nil
            for index = 0, size - 1 do
                indexOfGroup = self.conditionWIthGroupActions.groupWithActionsList:indexOf(groupInterfaceArray[index + 1])
                if indexOfGroup &gt;= 0 then
                    node = (self.conditionWIthGroupActions.actionForGroupsList:get(indexOfGroup))
                    if true then
                        error(require("java.lang.RuntimeException").new(), 0)
                    end
                    local tempGameLayerUtil = TempGameLayerUtil.getInstance()
                    tempGameLayerUtil:clear()
                    tempGameLayerUtil.gameLayerArray[1] = ownerLayer
                    tempGameLayerUtil.gameLayerArray[2] = collisionLayer
                    tempGameLayerUtil:clear2()
                end
            end
        else
        end
end
java_overload(GDCustomCollidableBehavior, "collide", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "CollidableCompositeLayer")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer")


function GDCustomCollidableBehavior:isCollisionInterface(ownerLayer, collidableInterfaceCompositeInterface)
        ForcedLogUtil.log("No Longer Used", self)
        return false
end
java_overload(GDCustomCollidableBehavior, "isCollisionInterface", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "CollidableInterfaceCompositeInterface")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableInterfaceCompositeInterface")


-- throws Exception
function GDCustomCollidableBehavior:collideInterface(ownerLayer, collidableInterfaceCompositeInterface)
        ForcedLogUtil.log("No Longer Used", self)
end
java_overload(GDCustomCollidableBehavior, "collideInterface", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "CollidableInterfaceCompositeInterface")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableInterfaceCompositeInterface")


function GDCustomCollidableBehavior:toString(ownerLayer, collisionLayer, stringBuilder)
        local size = (ownerLayer:getGroupInterface().n or #ownerLayer:getGroupInterface())
        for index = 0, size - 1 do
            stringBuilder:append(self.stringUtil_pGDCustomCollidableBehavior:toString(ownerLayer:getGroupInterface()[index + 1]))
        end
        stringBuilder:append(" != ")
        size = (collisionLayer:getGroupInterface().n or #collisionLayer:getGroupInterface())
        for index = 0, size - 1 do
            stringBuilder:append(self.stringUtil_pGDCustomCollidableBehavior:toString(collisionLayer:getGroupInterface()[index + 1]))
        end
        return tostring(stringBuilder)
end
java_overload(GDCustomCollidableBehavior, "toString", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "CollidableCompositeLayer")) and (java_a3 == nil or java_is(java_a3, "StringMaker")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:StringMaker")

return GDCustomCollidableBehavior

</xsl:text>
</xsl:template></xsl:stylesheet>
