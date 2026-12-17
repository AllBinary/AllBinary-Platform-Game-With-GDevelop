--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
--
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
--
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
--
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDGameLayer = {}
package.loaded["org.allbinary.game.layer.GDGameLayer"] = GDGameLayer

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

local GL = java_lazy("javax.microedition.khronos.opengles.GL")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local NullGraphics = java_lazy("javax.microedition.lcdui.NullGraphics")
local Animation = java_lazy("org.allbinary.animation.Animation")
local AnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local BasicAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.BasicAnimationInterfaceFactoryInterface")
local IndexedAnimation = java_lazy("org.allbinary.animation.IndexedAnimation")
local NullIndexedAnimationFactory = java_lazy("org.allbinary.animation.NullIndexedAnimationFactory")
local RotationAnimation = java_lazy("org.allbinary.animation.RotationAnimation")
local TextChangeListener = require("org.allbinary.animation.text.TextChangeListener")
local Processor = require("org.allbinary.canvas.Processor")
local CombatBaseBehavior = java_lazy("org.allbinary.game.combat.CombatBaseBehavior")
local DamageableBaseBehavior = java_lazy("org.allbinary.game.combat.damage.DamageableBaseBehavior")
local GDDestroyableSimpleBehavior = java_lazy("org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local Group = java_lazy("org.allbinary.game.identification.Group")
local MultiPlayerGameLayer = require("org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer")
local RemoteInfo = java_lazy("org.allbinary.game.multiplayer.layer.RemoteInfo")
local VelocityProperties = java_lazy("org.allbinary.game.physics.velocity.VelocityProperties")
local DragVelocityBehavior = java_lazy("org.allbinary.game.physics.velocity.DragVelocityBehavior")
local VelocityBehaviorBase = java_lazy("org.allbinary.game.physics.velocity.VelocityBehaviorBase")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local OpenGLSurfaceChangedInterface = java_lazy("org.allbinary.image.opengles.OpenGLSurfaceChangedInterface")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local ScaleFactorFactory = java_lazy("org.allbinary.logic.math.ScaleFactorFactory")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local FrameUtil = java_lazy("org.allbinary.math.FrameUtil")
local ScaleProperties = java_lazy("org.allbinary.media.ScaleProperties")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local ViewPosition = java_lazy("org.allbinary.view.ViewPosition")
local ViewPositionBase = java_lazy("org.allbinary.view.ViewPositionBase")
local TextInterface = java_lazy("org.allbinary.animation.text.TextInterface")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local GDAnimationBehaviorBase = java_lazy("org.allbinary.game.layer.GDAnimationBehaviorBase")
local GDThreedBehavior = java_lazy("org.allbinary.game.layer.GDThreedBehavior")
local GDTwodBehavior = java_lazy("org.allbinary.game.layer.GDTwodBehavior")
local ResetAnimationBehavior = java_lazy("org.allbinary.game.layer.ResetAnimationBehavior")
local ResetRotationAnimationBehavior = java_lazy("org.allbinary.game.layer.ResetRotationAnimationBehavior")
local ScalableBaseProcessor = java_lazy("org.allbinary.game.layer.ScalableBaseProcessor")
local ScalableProcessor = java_lazy("org.allbinary.game.layer.ScalableProcessor")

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

-- class table GDGameLayer is declared before the requires
GDGameLayer.__index = GDGameLayer
GDGameLayer.className = "GDGameLayer"
GDGameLayer.javaClassName = "org.allbinary.game.layer.GDGameLayer"
setmetatable(GDGameLayer, {__index = MultiPlayerGameLayer})
local MoveProcessor = {}
    MoveProcessor.__index = MoveProcessor
    MoveProcessor.className = "MoveProcessor"
    MoveProcessor.javaClassName = "org.allbinary.game.layer.GDGameLayer$MoveProcessor"
    setmetatable(MoveProcessor, {__index = Processor})
    GDGameLayer.MoveProcessor = MoveProcessor

    function MoveProcessor:_init_fields()
        if self.gameLayer_pMoveProcessor == nil then self.gameLayer_pMoveProcessor = nil end
    end
    

    function MoveProcessor._jinit(self, gameLayer)
        java_super_init(Processor, self)
        MoveProcessor._init_fields(self)
            self.gameLayer_pMoveProcessor = gameLayer
        return self
    end

    function MoveProcessor.new(...)
        local self = setmetatable({}, MoveProcessor)
        MoveProcessor._jinit(self, ...)
        return self
    end
        function MoveProcessor.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, MoveProcessor)
            MoveProcessor._jinit(self, ...)
            return self
        end
    

    -- throws Exception
    function MoveProcessor:processt(timeDelta)
            self.gameLayer_pMoveProcessor:move()
    end
    java_overload(MoveProcessor, "processt", 1, function(java_a1) return true and type(java_a1) == "number" end, "LONG:")

local MoveAndUpdateProcessor = {}
    MoveAndUpdateProcessor.__index = MoveAndUpdateProcessor
    MoveAndUpdateProcessor.className = "MoveAndUpdateProcessor"
    MoveAndUpdateProcessor.javaClassName = "org.allbinary.game.layer.GDGameLayer$MoveAndUpdateProcessor"
    setmetatable(MoveAndUpdateProcessor, {__index = Processor})
    GDGameLayer.MoveAndUpdateProcessor = MoveAndUpdateProcessor

    function MoveAndUpdateProcessor:_init_fields()
        if self.gameLayer_pMoveAndUpdateProcessor == nil then self.gameLayer_pMoveAndUpdateProcessor = nil end
    end
    

    function MoveAndUpdateProcessor._jinit(self, gameLayer)
        java_super_init(Processor, self)
        MoveAndUpdateProcessor._init_fields(self)
            self.gameLayer_pMoveAndUpdateProcessor = gameLayer
        return self
    end

    function MoveAndUpdateProcessor.new(...)
        local self = setmetatable({}, MoveAndUpdateProcessor)
        MoveAndUpdateProcessor._jinit(self, ...)
        return self
    end
        function MoveAndUpdateProcessor.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, MoveAndUpdateProcessor)
            MoveAndUpdateProcessor._jinit(self, ...)
            return self
        end
    

    -- throws Exception
    function MoveAndUpdateProcessor:processt(timeDelta)
            self.gameLayer_pMoveAndUpdateProcessor:move()
            self.gameLayer_pMoveAndUpdateProcessor:updateGDObject(timeDelta)
    end
    java_overload(MoveAndUpdateProcessor, "processt", 1, function(java_a1) return true and type(java_a1) == "number" end, "LONG:")

--    private float lastScaleY = 1;
    local GDTextChangeListener = {}
    GDTextChangeListener.__index = GDTextChangeListener
    GDTextChangeListener.className = "GDTextChangeListener"
    GDTextChangeListener.javaClassName = "org.allbinary.game.layer.GDGameLayer$GDTextChangeListener"
    setmetatable(GDTextChangeListener, {__index = TextChangeListener})
    GDGameLayer.GDTextChangeListener = GDTextChangeListener

    function GDTextChangeListener:_init_fields()
        if self.gameLayer_pGDTextChangeListener == nil then self.gameLayer_pGDTextChangeListener = nil end
    end
    

    function GDTextChangeListener._jinit(self, gameLayer)
        java_super_init(TextChangeListener, self)
        GDTextChangeListener._init_fields(self)
            self.gameLayer_pGDTextChangeListener = gameLayer
        return self
    end

    function GDTextChangeListener.new(...)
        local self = setmetatable({}, GDTextChangeListener)
        GDTextChangeListener._jinit(self, ...)
        return self
    end
        function GDTextChangeListener.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, GDTextChangeListener)
            GDTextChangeListener._jinit(self, ...)
            return self
        end
    

    function GDTextChangeListener:onMeasure()
            self.gameLayer_pGDTextChangeListener:onMeasure()
    end
    java_overload(GDTextChangeListener, "onMeasure", 0, nil, "")


function GDGameLayer:_init_fields()
    self.stringUtil = StringUtil.getInstance()
    self.frameUtil = FrameUtil.getInstance()
    self.scaleFactorFactory_pGDGameLayer = ScaleFactorFactory.getInstance()
    self.SCALE_FACTOR = self.scaleFactorFactory_pGDGameLayer.DEFAULT_SCALE_FACTOR
    self.SCALE_FACTOR2 = self.SCALE_FACTOR * 2
    self.quarterWidth = (((self:getHalfWidth()) // (1 << (1)))) - 1
    self.quarterHeight = (((self:getHalfHeight()) // (1 << (1)))) - 1
    if self.combatBaseBehaviorP == nil then self.combatBaseBehaviorP = nil end
    if self.initIndexedAnimationInterfaceArrayP == nil then self.initIndexedAnimationInterfaceArrayP = nil end
    self.indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY
    if self.resetAnimationBehavior_pGDGameLayer == nil then self.resetAnimationBehavior_pGDGameLayer = nil end
    if self.velocityInterface == nil then self.velocityInterface = nil end
    if self.realX == nil then self.realX = 0 end
    if self.realY == nil then self.realY = 0 end
    if self.dimensionalBehavior_pGDGameLayer == nil then self.dimensionalBehavior_pGDGameLayer = nil end
    if self.gameLayerList == nil then self.gameLayerList = nil end
    if self.gameLayerDestroyedList == nil then self.gameLayerDestroyedList = nil end
    if self.behaviorList == nil then self.behaviorList = nil end
    if self.rectangleArrayOfArrays == nil then self.rectangleArrayOfArrays = nil end
    self.linkedGDGameLayerList = BasicArrayListD.new()
    if self.gdObject == nil then self.gdObject = nil end
    if self.primitiveDrawing == nil then self.primitiveDrawing = nil end
    self.scalableProcessor = ScalableBaseProcessor.getInstance()
    self.moveProcessor = MoveProcessor.newEnclosed(self, self)
    self.processor = self.moveProcessor
    self.velocityBehavior = DragVelocityBehavior.instance_f
    self.textChangeListener_pGDGameLayer = GDTextChangeListener.newEnclosed(self, self)
end


function GDGameLayer._jinit(self, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment)
    java_super_init(MultiPlayerGameLayer, self, remoteInfo, groupInterface, gdName, layerInfo, viewPosition)
    GDGameLayer._init_fields(self)
        -- super(...) made self above
        self.primitiveDrawing = primitiveDrawing
        self.gameLayerList = gameLayerList
        self.gameLayerDestroyedList = gameLayerDestroyedList
        self.behaviorList = behaviorList
        self.gdObject = gdObject
        self.velocityInterface = velocityInterface
        self:initPositionXYZ(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
        self:initPosition()
        local size = (animationInterfaceFactoryInterfaceArray.n or #animationInterfaceFactoryInterfaceArray)
        for index = 0, size - 1 do
            local animationName = self.gdObject:getAnimationFromIndex(index)
            local scaleProperties = ScaleProperties.new()
            scaleProperties.scaleX = self.gdObject.initScaleX * self.gdObject.customScale
            scaleProperties.scaleY = self.gdObject.initScaleY * self.gdObject.customScale
            scaleProperties.scaleWidth = self.gdObject:Width(NullGraphics.NULL_GRAPHICS)
            scaleProperties.scaleHeight = self.gdObject:Height(NullGraphics.NULL_GRAPHICS)
            if not rawequal(animationName, StringUtil.getInstance().EMPTY_STRING) and ((string.find(animationName, GDGameLayer.HACK_ANIMATION_NAME, 1, true) or 0) - 1) >= 0 then
                scaleProperties.shouldScale = true
            end
            animationInterfaceFactoryInterfaceArray[index + 1]:setInitialScale(scaleProperties)
        end
        self.initIndexedAnimationInterfaceArrayP = animationBehavior:init(self.gdObject, animationInterfaceFactoryInterfaceArray)
        self:setIndexedAnimationInterfaceArray(self.initIndexedAnimationInterfaceArrayP)
        if self.initIndexedAnimationInterfaceArrayP[1]:getSize() >= 90 and rotationAdjustment then
            self.resetAnimationBehavior_pGDGameLayer = ResetRotationAnimationBehavior.getInstance()
        else
            self.resetAnimationBehavior_pGDGameLayer = ResetAnimationBehavior.getInstance()
        end
        animationBehavior:add(self)
        local dimensionalBehavior = nil
        if (self.initIndexedAnimationInterfaceArrayP.n or #self.initIndexedAnimationInterfaceArrayP) > 0 and self.initIndexedAnimationInterfaceArrayP[1]:isThreed() then
            dimensionalBehavior = GDThreedBehavior.new(animationBehavior, self.initIndexedAnimationInterfaceArrayP)
        else
            dimensionalBehavior = GDTwodBehavior.new(animationBehavior)
        end
        self.dimensionalBehavior_pGDGameLayer = dimensionalBehavior
        self.combatBaseBehaviorP = CombatBaseBehavior.new(DamageableBaseBehavior.getInstance(), GDDestroyableSimpleBehavior.new(self))
        self.dimensionalBehavior_pGDGameLayer:reset(self, gdObject)
        self.rectangleArrayOfArrays = rectangleArrayOfArrays
    return self
end

function GDGameLayer.new(...)
    local self = setmetatable({}, GDGameLayer)
    GDGameLayer._jinit(self, ...)
    return self
end


function GDGameLayer:hasCollisionMask()
        if not rawequal(self.rectangleArrayOfArrays, nil) and (self.rectangleArrayOfArrays.n or #self.rectangleArrayOfArrays) > 0 and (self.rectangleArrayOfArrays[1].n or #self.rectangleArrayOfArrays[1]) > 0 then
            return true
        else
            return false
        end
end
java_overload(GDGameLayer, "hasCollisionMask", 0, nil, "")


-- throws Exception
function GDGameLayer:setGDObject(gdObject)
        local size = (self.initIndexedAnimationInterfaceArrayP.n or #self.initIndexedAnimationInterfaceArrayP)
        for index = 0, size - 1 do
            self.initIndexedAnimationInterfaceArrayP[index + 1]:setFrame(self.frameUtil:getFrameForAngle(((java_int(0) + 0x8000 & 0xFFFF) - 0x8000), 1))
        end
        gdObject.angleP = self.gdObject.angleP
        self.dimensionalBehavior_pGDGameLayer:getAnimationBehavior():setAnimationArray(self.initIndexedAnimationInterfaceArrayP)
        self:setIndexedAnimationInterfaceArray(self.initIndexedAnimationInterfaceArrayP)
        self.dimensionalBehavior_pGDGameLayer:reset(self, gdObject)
        self.gdObject = gdObject
        self:initPositionXYZ(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
        self:initPosition()
        self:setDestroyed(false)
end
java_overload(GDGameLayer, "setGDObject", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) end, "ClassOrInterfaceType:GDObject")


-- throws Exception
function GDGameLayer:set(gl)
        local size = (self.initIndexedAnimationInterfaceArrayP.n or #self.initIndexedAnimationInterfaceArrayP)
        local openGLSurfaceChangedInterface = nil
        for index = 0, size - 1 do
            openGLSurfaceChangedInterface = self.initIndexedAnimationInterfaceArrayP[index + 1]
            openGLSurfaceChangedInterface:set(gl)
        end
end
java_overload(GDGameLayer, "set", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GL")) end, "ClassOrInterfaceType:GL")


function GDGameLayer:getVelocityProperties()
        return self.velocityInterface
end
java_overload(GDGameLayer, "getVelocityProperties", 0, nil, "")


function GDGameLayer:setRotation(angleAdjustment)
        self.dimensionalBehavior_pGDGameLayer:getAnimationBehavior():setRotation(self, angleAdjustment)
end
java_overload(GDGameLayer, "setRotation", 1, function(java_a1) return true and type(java_a1) == "number" end, "SHORT:")


function GDGameLayer:getInitIndexedAnimationInterfaceArray()
        return self.initIndexedAnimationInterfaceArrayP
end
java_overload(GDGameLayer, "getInitIndexedAnimationInterfaceArray", 0, nil, "")


function GDGameLayer:setIndexedAnimationInterfaceArray(animationInterface)
        self.indexedAnimationInterfaceArrayP = animationInterface
end
java_overload(GDGameLayer, "setIndexedAnimationInterfaceArray", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:IndexedAnimation")


function GDGameLayer:getIndexedAnimationInterfaceArray()
        return self.indexedAnimationInterfaceArrayP
end
java_overload(GDGameLayer, "getIndexedAnimationInterfaceArray", 0, nil, "")


function GDGameLayer:getIndexedAnimationInterface()
        return self.indexedAnimationInterfaceArrayP[self.gdObject.animation + 1]
end
java_overload(GDGameLayer, "getIndexedAnimationInterface", 0, nil, "")


function GDGameLayer:getCombatBaseBehavior()
        return self.combatBaseBehaviorP
end
java_overload(GDGameLayer, "getCombatBaseBehavior", 0, nil, "")


-- throws Exception
function GDGameLayer:damage(damage, damageType)
        self.combatBaseBehaviorP:getDamageableBaseBehavior():damage(damage, damageType)
end
java_overload(GDGameLayer, "damage", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


-- throws Exception
function GDGameLayer:getDamage(damageType)
        return self.combatBaseBehaviorP:getDamageableBaseBehavior():getDamage(damageType)
end
java_overload(GDGameLayer, "getDamage", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


-- throws Exception
function GDGameLayer:isDestroyed()
        return self.combatBaseBehaviorP:getDestroyableBaseBehavior():isDestroyed()
end
java_overload(GDGameLayer, "isDestroyed", 0, nil, "")


-- throws Exception
function GDGameLayer:setDestroyed(destroyed)
        self.gameLayerList:remove(self)
        self.gameLayerDestroyedList:add(self)
        self.combatBaseBehaviorP:getDestroyableBaseBehavior():setDestroyed(destroyed)
end
java_overload(GDGameLayer, "setDestroyed", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


function GDGameLayer:move()
        local velocityX = self.velocityInterface:getVelocityXBasicDecimalP():getUnscaled()
        local velocityY = self.velocityInterface:getVelocityYBasicDecimalP():getUnscaled()
        self.realX = self.realX + velocityX
        self.realY = self.realY + velocityY
        local scaleFactorValue = self.scaleFactorFactory_pGDGameLayer.DEFAULT_SCALE_VALUE
        local x = (java_idiv(self.realX, scaleFactorValue))
        local y = (java_idiv(self.realY, scaleFactorValue))
        java_super(MultiPlayerGameLayer, "setPosition", 3)(self, x, y, self.z)
end
java_overload(GDGameLayer, "move", 0, nil, "")


function GDGameLayer:isMovingX()
        return java_int((java_div(self.velocityInterface:getVelocityXBasicDecimalP():getScaled(), self.SCALE_FACTOR)))
end
java_overload(GDGameLayer, "isMovingX", 0, nil, "")


function GDGameLayer:isMovingY()
        return java_int((java_div(self.velocityInterface:getVelocityYBasicDecimalP():getScaled(), self.SCALE_FACTOR)))
end
java_overload(GDGameLayer, "isMovingY", 0, nil, "")


function GDGameLayer:setPosition(x, y, z)
        java_super(MultiPlayerGameLayer, "setPosition", 3)(self, x, y, z)
        local scaleFactorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
        self.realX = x * scaleFactorValue
        self.realY = y * scaleFactorValue
end
java_overload(GDGameLayer, "setPosition", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" end, "INT:,INT:,INT:")


function GDGameLayer:AddForceUsingPolarCoordinates(angle, length, clearing)
        local adjustedAngle = ((java_int(angle) + 0x8000 & 0xFFFF) - 0x8000)
        while adjustedAngle > 359 do
            adjustedAngle = ((java_int(adjustedAngle - 360) + 0x8000 & 0xFFFF) - 0x8000)
        end
        while adjustedAngle < 0 do
            adjustedAngle = ((java_int(adjustedAngle + 360) + 0x8000 & 0xFFFF) - 0x8000)
        end
        self.gdObject.forceAngle = adjustedAngle
        self.velocityInterface:setVelocityi(java_int(length) * self.SCALE_FACTOR2, adjustedAngle, 0)
        if rawequal(clearing, 1.0) then
            if rawequal(self.processor, self.moveProcessor) then
                self.processor = MoveAndUpdateProcessor.newEnclosed(self, self)
            end
        end
end
java_overload(GDGameLayer, "AddForceUsingPolarCoordinates", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" end, "FLOAT:,FLOAT:,FLOAT:")


function GDGameLayer:StopForce()
        self.velocityInterface:setVelocityi(0, 0, 0)
end
java_overload(GDGameLayer, "StopForce", 0, nil, "")


function GDGameLayer:AddForce(x, y)
        self.velocityInterface:getVelocityXBasicDecimalP():setint(x * self.SCALE_FACTOR2)
        self.velocityInterface:getVelocityYBasicDecimalP():setint(y * self.SCALE_FACTOR2)
end
java_overload(GDGameLayer, "AddForce", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GDGameLayer:updatePosition()
        self:setPosition(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
end
java_overload(GDGameLayer, "updatePosition", 0, nil, "")


function GDGameLayer:updateSize()
        self:setWidth(self.gdObject.width)
        self:setHeight(self.gdObject.height)
end
java_overload(GDGameLayer, "updateSize", 0, nil, "")


-- throws Exception
function GDGameLayer:process(timeDelta)
        self.processor:processt(timeDelta)
end
java_overload(GDGameLayer, "process", 1, function(java_a1) return true and type(java_a1) == "number" end, "LONG:")


function GDGameLayer:updateGDObject(timeDelta)
        self.gdObject:setX(self.x)
        self.gdObject:setY(self.y)
        self:updateRotation(timeDelta)
        local opacity = java_int(self.gdObject.opacity)
        if opacity < 0 then
            opacity = 0
        end
        local size = (self.initIndexedAnimationInterfaceArrayP.n or #self.initIndexedAnimationInterfaceArrayP)
        for index = 0, size - 1 do
            self.initIndexedAnimationInterfaceArrayP[index + 1]:setAlpha(opacity)
            self.scalableProcessor:process(self, self.initIndexedAnimationInterfaceArrayP[index + 1])
            if not rawequal(self.gdObject.basicColor, BasicColorFactory.getInstance().NULL_COLOR) then
                self.initIndexedAnimationInterfaceArrayP[index + 1]:changeBasicColor(self.gdObject.basicColor)
            end
        end
end
java_overload(GDGameLayer, "updateGDObject", 1, function(java_a1) return true and type(java_a1) == "number" end, "LONG:")


function GDGameLayer:resetAnimation()
        self.resetAnimationBehavior_pGDGameLayer:resetAnimation(self.indexedAnimationInterfaceArrayP, self.gdObject.animation)
end
java_overload(GDGameLayer, "resetAnimation", 0, nil, "")


-- throws Exception
function GDGameLayer:animate(timeDelta)
        self.velocityBehavior:reduce(self.velocityInterface, 30, 100)
        self.dimensionalBehavior_pGDGameLayer:getAnimationBehavior():animate(self.gdObject, self.initIndexedAnimationInterfaceArrayP, timeDelta)
        self.primitiveDrawing:nextFrame()
end
java_overload(GDGameLayer, "animate", 1, function(java_a1) return true and type(java_a1) == "number" end, "LONG:")


function GDGameLayer:updateRotation(timeDelta)
        self.dimensionalBehavior_pGDGameLayer:updateRotation(self, timeDelta)
end
java_overload(GDGameLayer, "updateRotation", 1, function(java_a1) return true and type(java_a1) == "number" end, "LONG:")


function GDGameLayer:setScalable()
        if rawequal(self.scalableProcessor, ScalableBaseProcessor.getInstance()) then
            local size = (self.initIndexedAnimationInterfaceArrayP.n or #self.initIndexedAnimationInterfaceArrayP)
            for index = 0, size - 1 do
                self.initIndexedAnimationInterfaceArrayP[index + 1]:setMaxScale(5.0, 5.0)
            end
        end
        self.scalableProcessor = ScalableProcessor.getInstance()
end
java_overload(GDGameLayer, "setScalable", 0, nil, "")


-- throws Exception
function GDGameLayer:isDestination(gdGameLayer)
        error(require("java.lang.RuntimeException").new(), 0)
end
java_overload(GDGameLayer, "isDestination", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDGameLayer:AnimationFrameCount()
        return self:getIndexedAnimationInterface():getSize()
end
java_overload(GDGameLayer, "AnimationFrameCount", 0, nil, "")


function GDGameLayer:paint(graphics)
        local try_ok, try_error, try_value = pcall(function()
            java_super(MultiPlayerGameLayer, "paintFirst", 1)(self, graphics)
            local viewPosition = self:getViewPosition()
            local x = viewPosition:getX()
            local y = viewPosition:getY()
            self.indexedAnimationInterfaceArrayP[self.gdObject.animation + 1]:paintXY(graphics, x, y)
            self.primitiveDrawing:paintXY(graphics, x, y)
            self:paintDebug(graphics)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "paint", e)
        end
end
java_overload(GDGameLayer, "paint", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


function GDGameLayer:paintThreed(graphics)
        local try_ok, try_error, try_value = pcall(function()
            local viewPosition = self:getViewPosition()
            local x = viewPosition:getX()
            local y = viewPosition:getY()
            local z = viewPosition:getZ()
            self.indexedAnimationInterfaceArrayP[self.gdObject.animation + 1]:paintThreedXYZ(graphics, x, y, z)
            self.primitiveDrawing:paintThreedXYZ(graphics, x, y, z)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "paintThreed", e)
        end
end
java_overload(GDGameLayer, "paintThreed", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


function GDGameLayer:paintPoints(graphics)
end
java_overload(GDGameLayer, "paintPoints", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


function GDGameLayer:paintAngle(angle, graphics)
        local adjustedAngle = angle
end
java_overload(GDGameLayer, "paintAngle", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and (java_a2 == nil or java_is(java_a2, "Graphics")) end, "SHORT:,ClassOrInterfaceType:Graphics")


function GDGameLayer:paintDebug(graphics)
        java_super(MultiPlayerGameLayer, "paintDebug", 1)(self, graphics)
        self:getCollidableInferface():paint(self, graphics)
end
java_overload(GDGameLayer, "paintDebug", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


function GDGameLayer:setBasicColor(basicColor)
        self.initIndexedAnimationInterfaceArrayP[1]:setBasicColorP(basicColor)
end
java_overload(GDGameLayer, "setBasicColor", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicColor")) end, "ClassOrInterfaceType:BasicColor")


function GDGameLayer:setBackgroundBasicColor(basicColor)
        self.initIndexedAnimationInterfaceArrayP[1]:setBackgroundBasicColorP(basicColor)
end
java_overload(GDGameLayer, "setBackgroundBasicColor", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicColor")) end, "ClassOrInterfaceType:BasicColor")


function GDGameLayer:setText_j1_1(value)
        self:setText(tostring(value))
end


function GDGameLayer:setText_j1_2(text)
        local textInterface = (self.initIndexedAnimationInterfaceArrayP[1])
        if rawequal(text, nil) then
            textInterface:setTextWithOnMeasure(self.stringUtil.EMPTY_STRING, self.textChangeListener_pGDGameLayer)
        else
            textInterface:setTextWithOnMeasure(text, self.textChangeListener_pGDGameLayer)
        end
end
function GDGameLayer:setText(...)
    local count = select("#", ...)
    if count == 1 then return self:setText_j1(...) end
    local parent = getmetatable(GDGameLayer).__index
    if parent.setText then return parent.setText(self, ...) end
    error("No method setText takes " .. count .. " arguments")
end
GDGameLayer.setText__jdispatcher = GDGameLayer.setText
function GDGameLayer:setText_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDGameLayer.setText_j1_1(self, ...) end
    return GDGameLayer.setText_j1_2(self, ...)
end


function GDGameLayer:onMeasure()
        error(require("java.lang.RuntimeException").new(), 0)
end
java_overload(GDGameLayer, "onMeasure", 0, nil, "")


function GDGameLayer:Text()
        local textInterface = (self.initIndexedAnimationInterfaceArrayP[1])
        return textInterface:getText()
end
java_overload(GDGameLayer, "Text", 0, nil, "")


function GDGameLayer:getDimensionalBehavior()
        return self.dimensionalBehavior_pGDGameLayer
end
java_overload(GDGameLayer, "getDimensionalBehavior", 0, nil, "")


function GDGameLayer:setValue(value)
        error(require("java.lang.RuntimeException").new(), 0)
end
java_overload(GDGameLayer, "setValue", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GDGameLayer:Value()
        error(require("java.lang.RuntimeException").new(), 0)
end
java_overload(GDGameLayer, "Value", 0, nil, "")


function GDGameLayer:toStringAppend(stringBuffer)
        java_super(MultiPlayerGameLayer, "toStringAppend", 1)(self, stringBuffer)
        if not rawequal(self.dimensionalBehavior_pGDGameLayer, nil) then
            self.dimensionalBehavior_pGDGameLayer:getAnimationBehavior():toString(self.gdObject, stringBuffer)
        end
        stringBuffer:append(tostring(self.gdObject))
end
java_overload(GDGameLayer, "toStringAppend", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "StringMaker")) end, "ClassOrInterfaceType:StringMaker")


function GDGameLayer:toString()
        local stringBuffer = StringMaker.new()
        self:toStringAppend(stringBuffer)
        return tostring(stringBuffer)
end
java_overload(GDGameLayer, "toString", 0, nil, "")
GDGameLayer.__tostring = function(self) return self:toString() end

GDGameLayer.HACK_ANIMATION_NAME = "ttack"

return GDGameLayer

