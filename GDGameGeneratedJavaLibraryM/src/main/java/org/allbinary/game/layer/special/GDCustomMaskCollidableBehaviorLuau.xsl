<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>--!nonstrict
local JR = require(("../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.special

local GDCustomMaskCollidableBehavior = {}
JR.loaded["org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior"] = GDCustomMaskCollidableBehavior

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Exception = JR.java_lazy("java.lang.Exception")
local RuntimeException = JR.java_lazy("java.lang.RuntimeException")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")
local CollidableBaseBehavior = require("org.allbinary.game.collision.CollidableBaseBehavior")
local CollidableInterfaceCompositeInterface = java_lazy("org.allbinary.game.collision.CollidableInterfaceCompositeInterface")
local Group = java_lazy("org.allbinary.game.identification.Group")
local GroupInterface = java_lazy("org.allbinary.game.identification.GroupInterface")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")
local GDCustomGameLayer = java_lazy("org.allbinary.game.layer.GDCustomGameLayer")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local BasicColorSetUtil = java_lazy("org.allbinary.graphics.color.BasicColorSetUtil")
local ForcedLogUtil = java_lazy("org.allbinary.logic.communication.log.ForcedLogUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local RectangleCollisionUtil = java_lazy("org.allbinary.math.RectangleCollisionUtil")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local GeographicMapCellType = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellType")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local GeographicMapCompositeInterface = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface")
local ViewPositionBase = java_lazy("org.allbinary.view.ViewPositionBase")
local SimpleGeographicMapCellPositionFactory = java_lazy("org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory")
local CollidableDestroyableDamageableLayer = java_lazy("org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer")
local GDCustomCollidableBehavior = java_lazy("org.allbinary.game.layer.special.GDCustomCollidableBehavior")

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

-- class table GDCustomMaskCollidableBehavior is declared before the requires
GDCustomMaskCollidableBehavior.__index = GDCustomMaskCollidableBehavior
GDCustomMaskCollidableBehavior.className = "GDCustomMaskCollidableBehavior"
GDCustomMaskCollidableBehavior.javaClassName = "org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior"
setmetatable(GDCustomMaskCollidableBehavior, {__index = CollidableBaseBehavior})

function GDCustomMaskCollidableBehavior:_init_fields()
    self.stringUtil_pGDCustomMaskCollidableBehavior = StringUtil.getInstance()
    self.rectangleCollisionUtil_pGDCustomMaskCollidableBehavior = RectangleCollisionUtil.getInstance()
    if self.conditionWIthGroupActions == nil then self.conditionWIthGroupActions = nil end
    self.COLLISION_MASK_COLOR_pGDCustomMaskCollidableBehavior = BasicColorFactory.getInstance().YELLOW
    self.basicColorUtil = BasicColorSetUtil.getInstance()
end


function GDCustomMaskCollidableBehavior._jinit(self, collidableBehavior, collidable)
    java_super_init(CollidableBaseBehavior, self, collidable)
    GDCustomMaskCollidableBehavior._init_fields(self)
        -- super(...) made self above
        self.conditionWIthGroupActions = collidableBehavior
    return self
end

function GDCustomMaskCollidableBehavior.new(...)
    local self = setmetatable({}, GDCustomMaskCollidableBehavior)
    GDCustomMaskCollidableBehavior._jinit(self, ...)
    return self
end


function GDCustomMaskCollidableBehavior:update()
        error(require("java.lang.RuntimeException").new(self.commonStrings.NOT_IMPLEMENTED), 0)
end
java_overload(GDCustomMaskCollidableBehavior, "update", 0, nil, "")


function GDCustomMaskCollidableBehavior:isCollision(ownerLayer, collisionLayer)
        if ownerLayer == collisionLayer then
            return false
        end
        local gameGlobals = GDGameGlobals.getInstance()
        local customGameLayer = (collisionLayer)
        local collisionMaskCustomGameLayer2 = ownerLayer
        local frame = collisionMaskCustomGameLayer2:getIndexedAnimationInterface():getFrame()
        local ownerMaskRectangle = collisionMaskCustomGameLayer2.rectangleArrayOfArrays[collisionMaskCustomGameLayer2.gdObject.animation + 1][frame + 1]
        local ownerMaskPoint = ownerMaskRectangle:getPoint()
        local ownerViewPosition = ownerLayer:getViewPosition()
        local ownerViewX = ownerViewPosition:getX()
        local ownerViewY = ownerViewPosition:getY()
        local viewPosition = customGameLayer:getViewPosition()
        local viewX = viewPosition:getX()
        local viewY = viewPosition:getY()
        if customGameLayer:hasCollisionMask() then
            local frame2 = customGameLayer:getIndexedAnimationInterface():getFrame()
            local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation + 1][frame2 + 1]
            local maskPoint = maskRectangle:getPoint()
            return self.rectangleCollisionUtil_pGDCustomMaskCollidableBehavior:isCollision(JR.add(ownerViewX, ownerMaskPoint:getX()), JR.add(ownerViewY, ownerMaskPoint:getY()), JR.add(JR.add(ownerViewX, ownerMaskPoint:getX()), ownerMaskRectangle:getWidth()), JR.add(JR.add(ownerViewY, ownerMaskPoint:getY()), ownerMaskRectangle:getHeight()), JR.add(viewX, maskPoint:getX()), JR.add(viewY, maskPoint:getY()), JR.add(JR.add(viewX, maskPoint:getX()), maskRectangle:getWidth()), JR.add(JR.add(viewY, maskPoint:getY()), maskRectangle:getHeight()))
        else
            return self.rectangleCollisionUtil_pGDCustomMaskCollidableBehavior:isCollision(JR.add(ownerViewX, ownerMaskPoint:getX()), JR.add(ownerViewY, ownerMaskPoint:getY()), JR.add(JR.add(ownerViewX, ownerMaskPoint:getX()), ownerMaskRectangle:getWidth()), JR.add(JR.add(ownerViewY, ownerMaskPoint:getY()), ownerMaskRectangle:getHeight()), viewX, viewY, JR.add(viewX, customGameLayer:getWidth()), JR.add(viewY, customGameLayer:getHeight()))
        end
end
java_overload(GDCustomMaskCollidableBehavior, "isCollision", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "CollidableCompositeLayer")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer")


function GDCustomMaskCollidableBehavior:isCollision2(ownerLayer, collisionLayer)
        if ownerLayer == collisionLayer then
            return false
        end
        local customGameLayer = (collisionLayer)
        if (customGameLayer:getCollidableInferface()).conditionWIthGroupActions.groupWithActionsList:size() &gt; 0 then
            if ownerLayer:getGroupInterface()[1] ~= collisionLayer:getGroupInterface()[1] then
                local collisionMackCustomGameLayer = ownerLayer
                local frame = collisionMackCustomGameLayer:getIndexedAnimationInterface():getFrame()
                local ownerMaskRectangle = collisionMackCustomGameLayer.rectangleArrayOfArrays[collisionMackCustomGameLayer.gdObject.animation + 1][frame + 1]
                local ownerMaskPoint = ownerMaskRectangle:getPoint()
                local ownerViewPosition = ownerLayer:getViewPosition()
                local ownerViewX = ownerViewPosition:getX()
                local ownerViewY = ownerViewPosition:getY()
                local viewPosition = customGameLayer:getViewPosition()
                local viewX = viewPosition:getX()
                local viewY = viewPosition:getY()
                if customGameLayer:hasCollisionMask() then
                    local frame2 = customGameLayer:getIndexedAnimationInterface():getFrame()
                    local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation + 1][frame2 + 1]
                    local maskPoint = maskRectangle:getPoint()
                    return self.rectangleCollisionUtil_pGDCustomMaskCollidableBehavior:isCollision(JR.add(ownerViewX, ownerMaskPoint:getX()), JR.add(ownerViewY, ownerMaskPoint:getY()), JR.add(JR.add(ownerViewX, ownerMaskPoint:getX()), ownerMaskRectangle:getWidth()), JR.add(JR.add(ownerViewY, ownerMaskPoint:getY()), ownerMaskRectangle:getHeight()), JR.add(viewX, maskPoint:getX()), JR.add(viewY, maskPoint:getY()), JR.add(JR.add(viewX, maskPoint:getX()), maskRectangle:getWidth()), JR.add(JR.add(viewY, maskPoint:getY()), maskRectangle:getHeight()))
                else
                    return self.rectangleCollisionUtil_pGDCustomMaskCollidableBehavior:isCollision(JR.add(ownerViewX, ownerMaskPoint:getX()), JR.add(ownerViewY, ownerMaskPoint:getY()), JR.add(JR.add(ownerViewX, ownerMaskPoint:getX()), ownerMaskRectangle:getWidth()), JR.add(JR.add(ownerViewY, ownerMaskPoint:getY()), ownerMaskRectangle:getHeight()), viewX, viewY, JR.add(viewX, customGameLayer:getWidth()), JR.add(viewY, customGameLayer:getHeight()))
                end
            end
        else
        end
        return false
end
java_overload(GDCustomMaskCollidableBehavior, "isCollision2", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "CollidableCompositeLayer")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer")


-- throws Exception
function GDCustomMaskCollidableBehavior:collide(ownerLayer, collisionLayer)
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
                    local tempGameLayerUtil = self.TempGameLayerUtil:getInstance()
                    tempGameLayerUtil:clear()
                    tempGameLayerUtil.gameLayerArray[1] = ownerLayer
                    tempGameLayerUtil.gameLayerArray[2] = collisionLayer
                    tempGameLayerUtil:clear2()
                end
            end
        else
        end
end
java_overload(GDCustomMaskCollidableBehavior, "collide", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "CollidableCompositeLayer")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer")


function GDCustomMaskCollidableBehavior:isCollisionInterface(ownerLayer, collidableInterfaceCompositeInterface)
        ForcedLogUtil.log("No Longer Used", self)
        return false
end
java_overload(GDCustomMaskCollidableBehavior, "isCollisionInterface", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "CollidableInterfaceCompositeInterface")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableInterfaceCompositeInterface")


-- throws Exception
function GDCustomMaskCollidableBehavior:collideInterface(ownerLayer, collidableInterfaceCompositeInterface)
        ForcedLogUtil.log("No Longer Used", self)
end
java_overload(GDCustomMaskCollidableBehavior, "collideInterface", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "CollidableInterfaceCompositeInterface")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableInterfaceCompositeInterface")


function GDCustomMaskCollidableBehavior:paint(ownerLayer, graphics)
        local try_ok, try_error, try_value = pcall(function()
            local customGameLayer = ownerLayer
            local frame = customGameLayer:getIndexedAnimationInterface():getFrame()
            local ownerMaskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation + 1][frame + 1]
            local ownerMaskPoint = ownerMaskRectangle:getPoint()
            local viewPosition = ownerLayer:getViewPosition()
            local viewX = viewPosition:getX()
            local viewY = viewPosition:getY()
            self.basicColorUtil:setBasicColorP(graphics, self.COLLISION_MASK_COLOR_pGDCustomMaskCollidableBehavior)
            graphics:drawRect(JR.add(viewX, ownerMaskPoint:getX()), JR.add(viewY, ownerMaskPoint:getY()), ownerMaskRectangle:getWidth(), ownerMaskRectangle:getHeight())
        end)
        if not try_ok then
            local e = try_error
            if JR.valueType(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(tostring(self.commonStrings.EXCEPTION) .. ownerLayer:getName(), self, self.commonStrings.CONSTRUCTOR, e)
        end
end
java_overload(GDCustomMaskCollidableBehavior, "paint", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "Graphics")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:Graphics")


function GDCustomMaskCollidableBehavior:toString(ownerLayer, collisionLayer, stringBuilder)
        local size = (ownerLayer:getGroupInterface().n or #ownerLayer:getGroupInterface())
        for index = 0, size - 1 do
            stringBuilder:append(self.stringUtil_pGDCustomMaskCollidableBehavior:toString(ownerLayer:getGroupInterface()[index + 1]))
        end
        stringBuilder:append(" != ")
        size = (collisionLayer:getGroupInterface().n or #collisionLayer:getGroupInterface())
        for index = 0, size - 1 do
            stringBuilder:append(self.stringUtil_pGDCustomMaskCollidableBehavior:toString(collisionLayer:getGroupInterface()[index + 1]))
        end
        return tostring(stringBuilder)
end
java_overload(GDCustomMaskCollidableBehavior, "toString", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "CollidableCompositeLayer")) and (java_a2 == nil or java_is(java_a2, "CollidableCompositeLayer")) and (java_a3 == nil or java_is(java_a3, "StringMaker")) end, "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:StringMaker")

return GDCustomMaskCollidableBehavior

</xsl:text>
</xsl:template></xsl:stylesheet>
