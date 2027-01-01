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
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local GDPathMotion = java_lazy("org.allbinary.game.canvas.GDPathMotion")
local GDTitleMenu = java_lazy("org.allbinary.game.canvas.GDTitleMenu")
local GDUpgradePicker = java_lazy("org.allbinary.game.canvas.GDUpgradePicker")
local GDGamepadTester = java_lazy("org.allbinary.game.canvas.GDGamepadTester")
local GDWeaponHud = java_lazy("org.allbinary.game.canvas.GDWeaponHud")
local GDCharacterSelector = java_lazy("org.allbinary.game.canvas.GDCharacterSelector")
local GDQuestUI = java_lazy("org.allbinary.game.canvas.GDQuestUI")
local GDGameOverDialog = java_lazy("org.allbinary.game.canvas.GDGameOverDialog")
local GDDialogueBox = java_lazy("org.allbinary.game.canvas.GDDialogueBox")
local GDFlashTransition = java_lazy("org.allbinary.game.canvas.GDFlashTransition")
local GDRecolorizer = java_lazy("org.allbinary.game.canvas.GDRecolorizer")
local GDSettingsDialog = java_lazy("org.allbinary.game.canvas.GDSettingsDialog")
local GDShopDialog = java_lazy("org.allbinary.game.canvas.GDShopDialog")
local NullGraphics = java_lazy("javax.microedition.lcdui.NullGraphics")
local Animation = java_lazy("org.allbinary.animation.Animation")
local AnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local BasicAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.BasicAnimationInterfaceFactoryInterface")
local IndexedAnimation = java_lazy("org.allbinary.animation.IndexedAnimation")
local IndexedAnimationBehavior = java_lazy("org.allbinary.animation.IndexedAnimationBehavior")
local NullIndexedAnimationFactory = java_lazy("org.allbinary.animation.NullIndexedAnimationFactory")
local NullRotationAnimationFactory = java_lazy("org.allbinary.animation.NullRotationAnimationFactory")
local RotationAnimation = java_lazy("org.allbinary.animation.RotationAnimation")
local CustomTextBoxIndexedAnimationFactory = java_lazy("org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory")
local TextChangeListener = require("org.allbinary.animation.text.TextChangeListener")
local Processor = require("org.allbinary.canvas.Processor")
local CombatBaseBehavior = java_lazy("org.allbinary.game.combat.CombatBaseBehavior")
local DamageableBaseBehavior = java_lazy("org.allbinary.game.combat.damage.DamageableBaseBehavior")
local GDDestroyableSimpleBehavior = java_lazy("org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDVideoTimeline = java_lazy("org.allbinary.game.layout.GDVideoTimeline")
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
local GDAbilityBar = java_lazy("org.allbinary.game.layer.GDAbilityBar")
local GDAnimationBehaviorBase = java_lazy("org.allbinary.game.layer.GDAnimationBehaviorBase")
local GDBitmapText = java_lazy("org.allbinary.game.layer.GDBitmapText")
local GDButtonEffect = java_lazy("org.allbinary.game.layer.GDButtonEffect")
local GDCameraProjection = java_lazy("org.allbinary.game.layer.GDCameraProjection")
local GDChatBubble = java_lazy("org.allbinary.game.layer.GDChatBubble")
local GDIndividualAnimationBehavior = java_lazy("org.allbinary.game.layer.GDIndividualAnimationBehavior")
local GDLevelSelector = java_lazy("org.allbinary.game.layer.GDLevelSelector")
local GDLightMap = java_lazy("org.allbinary.game.layer.GDLightMap")
local GDMarchingField = java_lazy("org.allbinary.game.layer.GDMarchingField")
local GDMinimap = java_lazy("org.allbinary.game.layer.GDMinimap")
local GDMutableGrid = java_lazy("org.allbinary.game.layer.GDMutableGrid")
local GDParticleEmitter = java_lazy("org.allbinary.game.layer.GDParticleEmitter")
local GDPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawing")
local GDRectanglePath = java_lazy("org.allbinary.game.layer.GDRectanglePath")
local GDRenderView = java_lazy("org.allbinary.game.layer.GDRenderView")
local GDRichText = java_lazy("org.allbinary.game.layer.GDRichText")
local GDScrollView = java_lazy("org.allbinary.game.layer.GDScrollView")
local GDSkeletalSprite = java_lazy("org.allbinary.game.layer.GDSkeletalSprite")
local GDStrokeSurface = java_lazy("org.allbinary.game.layer.GDStrokeSurface")
local GDThreedBehavior = java_lazy("org.allbinary.game.layer.GDThreedBehavior")
local GDTiledScene = java_lazy("org.allbinary.game.layer.GDTiledScene")
local GDTwodBehavior = java_lazy("org.allbinary.game.layer.GDTwodBehavior")
local GDViewControl = java_lazy("org.allbinary.game.layer.GDViewControl")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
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

local function java_instanceof_interface(interface, wanted, depth)
    interface = java_real(interface)
    if interface == wanted then return true end
    if type(interface) ~= "table" or depth > 32 then return false end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_instanceof_interface(each, wanted, depth + 1) then return true end end
    end
    return false
end

local function java_instanceof(object, class)
    class = java_real(class)
    local metatable = getmetatable(object)
    while metatable do
        if metatable == class then return true end
        local interfaces = rawget(metatable, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_instanceof_interface(each, class, 0) then return true end end
        end
        local parent = getmetatable(metatable)
        metatable = parent and java_real(parent.__index)
    end
    return false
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
            if not (self.gameLayer_pGDTextChangeListener.centeredTextBox_pGDGameLayer) then
                self.gameLayer_pGDTextChangeListener:onMeasure()
            end
    end
    java_overload(GDTextChangeListener, "onMeasure", 0, nil, "")


function GDGameLayer:_init_fields()
    self.stringUtil = StringUtil.getInstance()
    self.frameUtil = FrameUtil.getInstance()
    self.scaleFactorFactory_pGDGameLayer = ScaleFactorFactory.getInstance()
    self.SCALE_FACTOR = self.scaleFactorFactory_pGDGameLayer.DEFAULT_SCALE_FACTOR
    self.SCALE_FACTOR2 = (((self.SCALE_FACTOR * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.quarterWidth = (((self:getHalfWidth()) // (1 << ((1) & 31)))) - 1
    self.quarterHeight = (((self:getHalfHeight()) // (1 << ((1) & 31)))) - 1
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
    self.tileSurfaces = GDGameLayer.NO_TILE_SURFACES
    self.spriteMask_pGDGameLayer = self
    if self.maskSource_pGDGameLayer == nil then self.maskSource_pGDGameLayer = false end
    if self.assignment_pGDGameLayer == nil then self.assignment_pGDGameLayer = 0 end
    if self.maskAssignment_pGDGameLayer == nil then self.maskAssignment_pGDGameLayer = 0 end
    self.bitmapText = GDBitmapText.EMPTY
    self.rectanglePath = GDRectanglePath.EMPTY
    self.strokeSurface = GDStrokeSurface.EMPTY
    self.abilities = GDAbilityBar.EMPTY
    if self.score_f_pGDGameLayer == nil then self.score_f_pGDGameLayer = 0.0 end
    self.viewControl = GDViewControl.EMPTY
    self.field = GDMarchingField.EMPTY
    self.fieldMask = GDMarchingField.EMPTY
    if self.barMaximum_pGDGameLayer == nil then self.barMaximum_pGDGameLayer = 0 end
    if self.barValue_f_pGDGameLayer == nil then self.barValue_f_pGDGameLayer = 0.0 end
    self.scrollView = GDScrollView.EMPTY
    self.buttonEffect = GDButtonEffect.EMPTY
    self.styledText_pGDGameLayer = GDRichText.NONE
    self.pathOverlay = GDPathMotion.EMPTY
    self.emitters = GDGameLayer.NO_EMITTERS
    if self.tiledImage == nil then self.tiledImage = false end
    if self.mirrored_pGDGameLayer == nil then self.mirrored_pGDGameLayer = false end
    if self.unitWidth_pGDGameLayer == nil then self.unitWidth_pGDGameLayer = 0 end
    if self.fullWidth_pGDGameLayer == nil then self.fullWidth_pGDGameLayer = 0 end
    self.panelMargins_pGDGameLayer = java_typed_array("I", java_new_array(0, 0))
    if self.panelTiled_pGDGameLayer == nil then self.panelTiled_pGDGameLayer = false end
    if self.textureOffsetX == nil then self.textureOffsetX = 0.0 end
    if self.textureOffsetY == nil then self.textureOffsetY = 0.0 end
    self.worldImage = GDGameLayer.NO_WORLD_IMAGE
    self.recolorizer = GDRecolorizer.EMPTY
    self.skeleton = GDSkeletalSprite.EMPTY
    self.tiledScene = GDTiledScene.EMPTY
    self.grid = GDMutableGrid.EMPTY
    if self.pathFrame_f_pGDGameLayer == nil then self.pathFrame_f_pGDGameLayer = false end
    if self.pathOriginX_pGDGameLayer == nil then self.pathOriginX_pGDGameLayer = 0.0 end
    if self.pathOriginY_pGDGameLayer == nil then self.pathOriginY_pGDGameLayer = 0.0 end
    if self.hasPathBox_f_pGDGameLayer == nil then self.hasPathBox_f_pGDGameLayer = false end
    if self.pathLeft_pGDGameLayer == nil then self.pathLeft_pGDGameLayer = 0.0 end
    if self.pathTop_pGDGameLayer == nil then self.pathTop_pGDGameLayer = 0.0 end
    if self.pathRight_pGDGameLayer == nil then self.pathRight_pGDGameLayer = 0.0 end
    if self.pathBottom_pGDGameLayer == nil then self.pathBottom_pGDGameLayer = 0.0 end
    if self.sliderAngle_pGDGameLayer == nil then self.sliderAngle_pGDGameLayer = 0 end
    if self.viewOriginX == nil then self.viewOriginX = 0 end
    self.renderView = GDRenderView.EMPTY
    self.lightMap = GDLightMap.NONE
    self.selector = GDLevelSelector.NONE
    self.minimap = GDMinimap.NONE
    self.chatBubble = GDChatBubble.NONE
    if self.viewOriginY == nil then self.viewOriginY = 0 end
    self.viewZoom = 1.0
    if self.spriteRasterWidth_pGDGameLayer == nil then self.spriteRasterWidth_pGDGameLayer = 0 end
    if self.spriteRasterHeight_pGDGameLayer == nil then self.spriteRasterHeight_pGDGameLayer = 0 end
    if self.projectWidth_pGDGameLayer == nil then self.projectWidth_pGDGameLayer = false end
    self.titleMenu = GDTitleMenu.EMPTY
    self.upgradePicker = GDUpgradePicker.EMPTY
    self.gamepadTester = GDGamepadTester.NONE
    self.weaponHud = GDWeaponHud.EMPTY
    self.characterSelector = GDCharacterSelector.EMPTY
    self.questPanel = GDQuestUI.Panel.EMPTY
    self.gameOverDialog = GDGameOverDialog.EMPTY
    self.dialogueBox = GDDialogueBox.EMPTY
    self.transition = GDFlashTransition.NONE
    self.dialog = GDSettingsDialog.EMPTY
    self.shop = GDShopDialog.EMPTY
    self.floatingLabel = ""
    self.sceneLayerVisible = true
    if self.gdObject == nil then self.gdObject = nil end
    if self.primitiveDrawing == nil then self.primitiveDrawing = nil end
    self.scalableProcessor = ScalableBaseProcessor.getInstance()
    self.moveProcessor = MoveProcessor.newEnclosed(self, self)
    self.processor = self.moveProcessor
    self.velocityBehavior = DragVelocityBehavior.instance_f
    if self.centeredTextBox_pGDGameLayer == nil then self.centeredTextBox_pGDGameLayer = false end
    self.textChangeListener_pGDGameLayer = GDTextChangeListener.newEnclosed(self, self)
    if self.placementX_pGDGameLayer == nil then self.placementX_pGDGameLayer = 0 end
    if self.placementY_pGDGameLayer == nil then self.placementY_pGDGameLayer = 0 end
    if self.hasPlacement_pGDGameLayer == nil then self.hasPlacement_pGDGameLayer = false end
    self.timedAnimation_pGDGameLayer = -(1)
    if self.animationPaused == nil then self.animationPaused = false end
    if self.pausedFrame_pGDGameLayer == nil then self.pausedFrame_pGDGameLayer = 0 end
    if self.singleFrameElapsed_pGDGameLayer == nil then self.singleFrameElapsed_pGDGameLayer = 0 end
    if self.singleFrameDuration_pGDGameLayer == nil then self.singleFrameDuration_pGDGameLayer = 0 end
    if self.textEntryActive == nil then self.textEntryActive = false end
    self.textEntryValue = ""
end


function GDGameLayer:clipToSprite(source, anchorX, anchorY)
        anchorX = anchorX + 0.0
        anchorY = anchorY + 0.0
        if rawequal(source, self) then
            return
        end
        self.spriteMask_pGDGameLayer = source
        self.maskAssignment_pGDGameLayer = source.assignment_pGDGameLayer
        source.maskSource_pGDGameLayer = true
        source.gdObject.maskAnchorX = anchorX
        source.gdObject.maskAnchorY = anchorY
end
java_overload(GDGameLayer, "clipToSprite", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,DOUBLE:,DOUBLE:")


function GDGameLayer:initPathDrawing_j4(absolute, fill, outline, thickness)
        self:initPathDrawing(absolute, fill, outline, thickness, true)
end


function GDGameLayer:initPathDrawing_j5(absolute, fill, outline, thickness, clearBetweenFrames)
        local drawing = GDPrimitiveDrawing.new()
        drawing.clearBetweenFrames = clearBetweenFrames
        drawing.absolute = absolute
        drawing:color(true, fill)
        drawing:color(false, outline)
        drawing.outlineSize = thickness
        self.primitiveDrawing = drawing
end
function GDGameLayer:initPathDrawing(...)
    local count = select("#", ...)
    if count == 4 then return self:initPathDrawing_j4(...) end
    if count == 5 then return self:initPathDrawing_j5(...) end
    local parent = getmetatable(GDGameLayer).__index
    if parent.initPathDrawing then return parent.initPathDrawing(self, ...) end
    error("No method initPathDrawing takes " .. count .. " arguments")
end
GDGameLayer.initPathDrawing__jdispatcher = GDGameLayer.initPathDrawing


function GDGameLayer:initRectanglePath(width, height, horizontal, vertical, clockwise, corner, easing)
        width = width + 0.0
        height = height + 0.0
        horizontal = horizontal + 0.0
        vertical = vertical + 0.0
        self.rectanglePath = GDRectanglePath.new(self, width, height, horizontal, vertical, clockwise, corner, easing)
end
java_overload(GDGameLayer, "initRectanglePath", 7, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "boolean" and (java_a6 == nil or type(java_a6) == "string") and (java_a7 == nil or type(java_a7) == "string") end, "DOUBLE:,DOUBLE:,DOUBLE:,DOUBLE:,BOOLEAN:,ClassOrInterfaceType:String,ClassOrInterfaceType:String")


-- throws Exception
function GDGameLayer.rectangleCoordinate(owners, property)
        if rawequal(owners:size(), 0) then
            return 0
        end
        local owner = owners:get(0)
        return (((java_round_l(owner.rectanglePath:value(property))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


-- throws Exception
function GDGameLayer:initAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys)
        self.abilities = GDAbilityBar.new(atlas, names, width, height, x, y, size, spacing, vertical, keys)
        self.gdObject:updateSize(width, height)
        self:setWidth(width)
        self:setHeight(height)
end
java_overload(GDGameLayer, "initAbilityBar", 10, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7, java_a8, java_a9, java_a10) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" and type(java_a6) == "number" and type(java_a7) == "number" and type(java_a8) == "number" and type(java_a9) == "boolean" and type(java_a10) == "boolean" end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String,INT:,INT:,INT:,INT:,INT:,INT:,BOOLEAN:,BOOLEAN:")


function GDGameLayer:control()
        if rawequal(self.viewControl, GDViewControl.EMPTY) then
            self.viewControl = GDViewControl.new()
        end
        return self.viewControl
end
java_overload(GDGameLayer, "control", 0, nil, "")


function GDGameLayer:initField(width, height, cellWidth, cellHeight)
        self.field = GDMarchingField.new(width, height, cellWidth, cellHeight)
end
java_overload(GDGameLayer, "initField", 4, function(java_a1, java_a2, java_a3, java_a4) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" end, "INT:,INT:,INT:,INT:")


-- throws Exception
function GDGameLayer:initResourceBar(maximum, value)
        value = value + 0.0
        self.barMaximum_pGDGameLayer = maximum
        self:setBarValue(value)
end
java_overload(GDGameLayer, "initResourceBar", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,DOUBLE:")


function GDGameLayer:barValue()
        return self.barValue_f_pGDGameLayer
end
java_overload(GDGameLayer, "barValue", 0, nil, "")


-- throws Exception
function GDGameLayer:setBarValue(value)
        value = value + 0.0
        self.barValue_f_pGDGameLayer = java_fmax(0, java_fmin(value, self.barMaximum_pGDGameLayer))
        local frame = (((java_round_l(self.barValue_f_pGDGameLayer)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if self.gdObject:setAnimationByIndex(frame) then
            self:resetAnimation()
        end
end
java_overload(GDGameLayer, "setBarValue", 1, function(java_a1) return true and type(java_a1) == "number" end, "DOUBLE:")


function GDGameLayer:score()
        return self.score_f_pGDGameLayer
end
java_overload(GDGameLayer, "score", 0, nil, "")


function GDGameLayer:setScore(value)
        value = value + 0.0
        self.score_f_pGDGameLayer = value
        self.bitmapText:setText("@" .. require("allbinary_java").to_string(((function() if rawequal(value, (java_long(value) + 0.0)) then return require("java.lang.Long").toString(java_long(value)) else return require("java.lang.Double").toString(value) end end)())))
end
java_overload(GDGameLayer, "setScore", 1, function(java_a1) return true and type(java_a1) == "number" end, "DOUBLE:")


-- throws Exception
function GDGameLayer:initScore(asset, metrics, width, height, rgb, value)
        value = value + 0.0
        self:initBitmapText(asset, metrics, 1.0, 0, 0xffffff, "")
        self.bitmapText:colorGlyphs("0123456789-.", rgb)
        self.gdObject:updateSize(width, height)
        self:setWidth(width)
        self:setHeight(height)
        self:setScore(value)
end
java_overload(GDGameLayer, "initScore", 6, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" and type(java_a6) == "number" end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String,INT:,INT:,INT:,DOUBLE:")


-- throws Exception
function GDGameLayer:initScrollView(asset, width, height, track, thumb)
        self.scrollView = GDScrollView.new(asset, width, height, track, thumb)
        self.gdObject:updateSize(width, height)
        self:setWidth(width)
        self:setHeight(height)
end
java_overload(GDGameLayer, "initScrollView", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or type(java_a1) == "string") and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" end, "ClassOrInterfaceType:String,INT:,INT:,INT:,INT:")


function GDGameLayer:textStyle()
        if rawequal(self.styledText_pGDGameLayer, GDRichText.NONE) then
            self.styledText_pGDGameLayer = GDRichText.new()
        end
        return self.styledText_pGDGameLayer
end
java_overload(GDGameLayer, "textStyle", 0, nil, "")


function GDGameLayer:setTextGeometry(width, height)
        self.gdObject:updateSize(width, height)
        self:setWidth(width)
        self:setHeight(height)
end
java_overload(GDGameLayer, "setTextGeometry", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


-- throws Exception
function GDGameLayer:initBitmapText(image, metrics, scale, wrap, tint, initial)
        scale = scale + 0.0
        if rawequal(self.bitmapText, GDBitmapText.EMPTY) then
            self.bitmapText = GDBitmapText.new(image, metrics, scale, wrap, tint, initial)
        end
end
java_overload(GDGameLayer, "initBitmapText", 6, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" and (java_a6 == nil or type(java_a6) == "string") end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String,DOUBLE:,INT:,INT:,ClassOrInterfaceType:String")


-- throws Exception
function GDGameLayer:reflect(source, x, y, opacity)
        self.mirrored_pGDGameLayer = true
        local original = source.gdObject
        self.gdObject.zOrder = (((original.zOrder - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        self:setPosition(x, y, self.gdObject.zOrder)
        self.gdObject.opacity = (math.max(0, math.min(255, opacity)) + 0.0)
        self.gdObject.scaleX = original.scaleX
        if original.animation < (self.initIndexedAnimationInterfaceArrayP.n or #self.initIndexedAnimationInterfaceArrayP) then
            self.gdObject.animation = original.animation
            self.initIndexedAnimationInterfaceArrayP[original.animation + 1]:setFrame(source.initIndexedAnimationInterfaceArrayP[original.animation + 1]:getFrame())
        end
        self.gdObject:setAngle((((-(original:Angle())) + 0x8000 & 0xFFFF) - 0x8000), self)
        self:updateGDObject(0)
end
java_overload(GDGameLayer, "reflect", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" end, "ClassOrInterfaceType:GDGameLayer,INT:,INT:,INT:")


function GDGameLayer:configureUnits(unitWidth, width, height)
        if rawequal(self.unitWidth_pGDGameLayer, 0) then
            self.unitWidth_pGDGameLayer = unitWidth
            self.fullWidth_pGDGameLayer = width
            self.gdObject:updateSize(width, height)
        end
end
java_overload(GDGameLayer, "configureUnits", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" end, "INT:,INT:,INT:")


function GDGameLayer:setUnits(value)
        value = value + 0.0
        if self.unitWidth_pGDGameLayer > 0 then
            self.gdObject:updateSize(java_int(java_fmax(0, java_fmin(self.fullWidth_pGDGameLayer, value * (self.unitWidth_pGDGameLayer + 0.0)))), self.gdObject.height)
        end
end
java_overload(GDGameLayer, "setUnits", 1, function(java_a1) return true and type(java_a1) == "number" end, "DOUBLE:")


function GDGameLayer:configurePanel(left, top, right, bottom, tiled)
        if rawequal((self.panelMargins_pGDGameLayer.n or #self.panelMargins_pGDGameLayer), 0) then
            self.panelMargins_pGDGameLayer = {jt = "I", left, top, right, bottom}
            self.panelTiled_pGDGameLayer = tiled
        end
end
java_overload(GDGameLayer, "configurePanel", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "boolean" end, "INT:,INT:,INT:,INT:,BOOLEAN:")


-- throws Exception
function GDGameLayer:initGrid(image, atlas, columns, rows, size, cells, solid)
        self.worldImage = {GDWorldImage.new(image)}
        self.grid = GDMutableGrid.new(self, atlas, columns, rows, size, cells, solid)
end
java_overload(GDGameLayer, "initGrid", 7, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" and (java_a6 == nil or type(java_a6) == "string") and (java_a7 == nil or type(java_a7) == "string") end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String,INT:,INT:,INT:,ClassOrInterfaceType:String,ClassOrInterfaceType:String")


-- throws Exception
function GDGameLayer:initTiledScene(image, map, mode, index, fps, speed)
        fps = fps + 0.0
        speed = speed + 0.0
        self.worldImage = {GDWorldImage.new(image)}
        self.tiledScene = GDTiledScene.new(map, mode, index, fps, speed)
end
java_overload(GDGameLayer, "initTiledScene", 6, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") and (java_a3 == nil or type(java_a3) == "string") and type(java_a4) == "number" and type(java_a5) == "number" and type(java_a6) == "number" end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:String,INT:,DOUBLE:,DOUBLE:")


function GDGameLayer:pathBox(x1, y1, x2, y2)
        local sx = math.abs(self.gdObject.scaleX)
        local sy = math.abs(self.gdObject.scaleY)
        self.pathLeft_pGDGameLayer = ((math.min(x1, x2) + 0.0) - self.pathOriginX_pGDGameLayer) * sx
        self.pathTop_pGDGameLayer = ((math.min(y1, y2) + 0.0) - self.pathOriginY_pGDGameLayer) * sy
        self.pathRight_pGDGameLayer = ((math.max(x1, x2) + 0.0) - self.pathOriginX_pGDGameLayer) * sx
        self.pathBottom_pGDGameLayer = ((math.max(y1, y2) + 0.0) - self.pathOriginY_pGDGameLayer) * sy
        self.hasPathBox_f_pGDGameLayer = true
end
java_overload(GDGameLayer, "pathBox", 4, function(java_a1, java_a2, java_a3, java_a4) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" end, "INT:,INT:,INT:,INT:")


function GDGameLayer:hasPathBox()
        return self.hasPathBox_f_pGDGameLayer and rawequal(self.gdObject:Angle(), 0)
end
java_overload(GDGameLayer, "hasPathBox", 0, nil, "")


function GDGameLayer:pathContact(other)
        return (self:getXP() + 0.0) + self.pathRight_pGDGameLayer >= (other:getXP() + 0.0) + other.pathLeft_pGDGameLayer and (other:getXP() + 0.0) + other.pathRight_pGDGameLayer >= (self:getXP() + 0.0) + self.pathLeft_pGDGameLayer and (self:getYP() + 0.0) + self.pathBottom_pGDGameLayer >= (other:getYP() + 0.0) + other.pathTop_pGDGameLayer and (other:getYP() + 0.0) + other.pathBottom_pGDGameLayer >= (self:getYP() + 0.0) + self.pathTop_pGDGameLayer
end
java_overload(GDGameLayer, "pathContact", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer")


function GDGameLayer:hasPathOrigin()
        return self.pathFrame_f_pGDGameLayer and (not rawequal(self.pathOriginX_pGDGameLayer, 0.0) or not rawequal(self.pathOriginY_pGDGameLayer, 0.0))
end
java_overload(GDGameLayer, "hasPathOrigin", 0, nil, "")


function GDGameLayer:spriteOriginX()
        return (((java_round_l(self.pathOriginX_pGDGameLayer * math.abs(self.gdObject.scaleX))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
java_overload(GDGameLayer, "spriteOriginX", 0, nil, "")


function GDGameLayer:spriteOriginY()
        return (((java_round_l(self.pathOriginY_pGDGameLayer * math.abs(self.gdObject.scaleY))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
java_overload(GDGameLayer, "spriteOriginY", 0, nil, "")


function GDGameLayer:pathContains(x, y)
        local sx = math.abs(self.gdObject.scaleX)
        local sy = math.abs(self.gdObject.scaleY)
        local dx = ((((x - self:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) + self.pathOriginX_pGDGameLayer * sx
        local dy = ((((y - self:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) + self.pathOriginY_pGDGameLayer * sy
        return dx >= 0.0 and dx < (self.gdObject.width + 0.0) * sx and dy >= 0.0 and dy < (self.gdObject.height + 0.0) * sy
end
java_overload(GDGameLayer, "pathContains", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GDGameLayer:pathFrame(frame, originX, originY)
        originX = originX + 0.0
        originY = originY + 0.0
        self.hasPathBox_f_pGDGameLayer = false
        self.worldImage = frame
        self.pathFrame_f_pGDGameLayer = true
        self.pathOriginX_pGDGameLayer = originX
        self.pathOriginY_pGDGameLayer = originY
end
java_overload(GDGameLayer, "pathFrame", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and type(java_a2) == "number" and type(java_a3) == "number" end, "ArrayType:[ClassOrInterfaceType:GDWorldImage,DOUBLE:,DOUBLE:")


function GDGameLayer:setSliderAngle(angle)
        self.sliderAngle_pGDGameLayer = (function() if GDCameraProjection.getInstance():supportsSliderRotation() then return angle else return 0 end end)()
end
java_overload(GDGameLayer, "setSliderAngle", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GDGameLayer:sliderCoordinate(x, y, horizontal)
        if rawequal(self.sliderAngle_pGDGameLayer, 0) then
            return (function() if horizontal then return x else return y end end)()
        end
        local centerX = (((((self:getXP() + self:getX2()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * 0.5
        local centerY = (((((self:getYP() + self:getY2()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * 0.5
        local angle = math.rad(self.sliderAngle_pGDGameLayer)
        local dx = (x + 0.0) - centerX
        local dy = (y + 0.0) - centerY
        return (((java_round_l((function() if horizontal then return centerX + dx * math.cos(angle) + dy * math.sin(angle) else return centerY - dx * math.sin(angle) + dy * math.cos(angle) end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
java_overload(GDGameLayer, "sliderCoordinate", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "boolean" end, "INT:,INT:,BOOLEAN:")


-- throws Exception
function GDGameLayer:initSelector(resource, total, unlocked, showStars, positions)
        if rawequal(self.selector, GDLevelSelector.NONE) then
            self.selector = GDLevelSelector.new(resource, total, unlocked, showStars, positions)
        end
end
java_overload(GDGameLayer, "initSelector", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or type(java_a1) == "string") and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "boolean" and (java_a5 == nil or (type(java_a5) == "table" and getmetatable(java_a5) == nil and (java_a5.jt == nil or java_a5.jt == "I") and (java_a5[1] == nil or math.type(java_a5[1]) == "integer"))) end, "ClassOrInterfaceType:String,INT:,INT:,BOOLEAN:,ArrayType:[INT:")


function GDGameLayer:beginMap(follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
        padding = padding + 0.0
        range = range + 0.0
        speed = speed + 0.0
        left = left + 0.0
        top = top + 0.0
        areaWidth = areaWidth + 0.0
        areaHeight = areaHeight + 0.0
        if rawequal(self.minimap, GDMinimap.NONE) then
            self.minimap = GDMinimap.new()
        end
        self.minimap:begin(self, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
end
java_overload(GDGameLayer, "beginMap", 13, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7, java_a8, java_a9, java_a10, java_a11, java_a12, java_a13) return true and type(java_a1) == "boolean" and type(java_a2) == "boolean" and type(java_a3) == "boolean" and type(java_a4) == "number" and type(java_a5) == "number" and type(java_a6) == "number" and type(java_a7) == "number" and type(java_a8) == "number" and type(java_a9) == "number" and type(java_a10) == "number" and type(java_a11) == "number" and type(java_a12) == "number" and type(java_a13) == "number" end, "BOOLEAN:,BOOLEAN:,BOOLEAN:,DOUBLE:,DOUBLE:,DOUBLE:,DOUBLE:,DOUBLE:,DOUBLE:,DOUBLE:,INT:,INT:,LONG:")


function GDGameLayer:configureCharacterSelector(labels, bounds, animations)
        self.gdObject:updateSize(bounds[1], bounds[2])
        self:updateSize()
        self.characterSelector = GDCharacterSelector.new(labels, bounds, animations)
end
java_overload(GDGameLayer, "configureCharacterSelector", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "string"))) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and (java_a2.jt == nil or java_a2.jt == "I") and (java_a2[1] == nil or math.type(java_a2[1]) == "integer"))) and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:String,ArrayType:[INT:,ArrayType:[ArrayType:")


function GDGameLayer:configureWeaponHud(width, height, hotkeys)
        self.gdObject.width = width
        self.gdObject.height = height
        self.weaponHud = GDWeaponHud.new(width, height, hotkeys)
end
java_overload(GDGameLayer, "configureWeaponHud", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "boolean" end, "INT:,INT:,BOOLEAN:")


function GDGameLayer:configureUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
        self.upgradePicker = GDUpgradePicker.new(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
end
java_overload(GDGameLayer, "configureUpgradePicker", 8, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7, java_a8) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") and (java_a3 == nil or type(java_a3) == "string") and type(java_a4) == "number" and type(java_a5) == "number" and type(java_a6) == "boolean" and type(java_a7) == "boolean" and type(java_a8) == "boolean" end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:String,INT:,INT:,BOOLEAN:,BOOLEAN:,BOOLEAN:")


function GDGameLayer:configureCenteredText(width, height)
        self.centeredTextBox_pGDGameLayer = true
        self.gdObject.width = width
        self.gdObject.height = height
        self:updateSize()
end
java_overload(GDGameLayer, "configureCenteredText", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GDGameLayer:hitTop()
        return (((self:getYP() - ((function() if self.centeredTextBox_pGDGameLayer then return java_idiv(self.gdObject.height, 2) else return 0 end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
java_overload(GDGameLayer, "hitTop", 0, nil, "")


function GDGameLayer:hitBottom()
        return (((self:getY2() - ((function() if self.centeredTextBox_pGDGameLayer then return java_idiv(self.gdObject.height, 2) else return 0 end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
java_overload(GDGameLayer, "hitBottom", 0, nil, "")


-- throws Exception
function GDGameLayer:configureTextBackdrop(resource)
        GDCameraProjection.getInstance():textBackdrop(self, resource)
end
java_overload(GDGameLayer, "configureTextBackdrop", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")


function GDGameLayer._jinit(self, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment)
    java_super_init(MultiPlayerGameLayer, self, remoteInfo, groupInterface, gdName, layerInfo, viewPosition)
    GDGameLayer._init_fields(self)
        -- super(...) made self above
        self.primitiveDrawing = primitiveDrawing
        self.gameLayerList = gameLayerList
        self.gameLayerDestroyedList = gameLayerDestroyedList
        self.behaviorList = behaviorList
        self.gdObject = gdObject
        self.animationPaused = false
        self.projectWidth_pGDGameLayer = false
        self.velocityInterface = velocityInterface
        self:initPositionXYZ(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
        self:initPosition()
        self.worldImage = gdObject.sharedFrame
        local factories = (function() if rawequal((self.worldImage.n or #self.worldImage), 0) then return animationInterfaceFactoryInterfaceArray else return GDGameLayer.SHARED_FRAME_FACTORY end end)()
        local size = (factories.n or #factories)
        local spriteProjection = GDCameraProjection.getInstance()
        local rasterLimit = (function() if AndroidUtil.isAndroid() then return GDGameLayer.MAX_ANDROID_SPRITE_EDGE else return require("java.lang.Integer").MAX_VALUE end end)()
        local targetWidth = self.gdObject:Width(NullGraphics.NULL_GRAPHICS)
        local targetHeight = self.gdObject:Height(NullGraphics.NULL_GRAPHICS)
        local longestSide = math.max(targetWidth, targetHeight)
        if longestSide > rasterLimit and targetWidth > 0 and targetHeight > 0 then
            self.spriteRasterWidth_pGDGameLayer = math.max(1, ((((java_ldiv(targetWidth * rasterLimit, longestSide))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            self.spriteRasterHeight_pGDGameLayer = math.max(1, ((((java_ldiv(targetHeight * rasterLimit, longestSide))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        else
            self.spriteRasterWidth_pGDGameLayer = 0
            self.spriteRasterHeight_pGDGameLayer = 0
        end
        for index = 0, size - 1 do
            local animationName = self.gdObject:getAnimationFromIndex(index)
            local scaleProperties = ScaleProperties.new()
            scaleProperties.scaleX = self.gdObject.initScaleX * self.gdObject.customScale
            scaleProperties.scaleY = self.gdObject.initScaleY * self.gdObject.customScale
            scaleProperties.scaleWidth = (function() if self.spriteRasterWidth_pGDGameLayer > 0 then return self.spriteRasterWidth_pGDGameLayer else return targetWidth end end)()
            scaleProperties.scaleHeight = (function() if self.spriteRasterHeight_pGDGameLayer > 0 then return self.spriteRasterHeight_pGDGameLayer else return targetHeight end end)()
            if rawequal(self.spriteRasterWidth_pGDGameLayer, 0) and not rawequal(animationName, StringUtil.getInstance().EMPTY_STRING) and ((string.find(animationName, GDGameLayer.HACK_ANIMATION_NAME, 1, true) or 0) - 1) >= 0 then
                scaleProperties.shouldScale = true
            end
            if not (java_instanceof(factories[index + 1], CustomTextBoxIndexedAnimationFactory)) then
                factories[index + 1]:setInitialScale(scaleProperties)
            end
        end
        self.initIndexedAnimationInterfaceArrayP = animationBehavior:init(self.gdObject, factories)
        for java_i_N84864, animation in require("allbinary_java").each(self.initIndexedAnimationInterfaceArrayP) do
            spriteProjection:prepareSprite(animation)
        end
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
        self.assignment_pGDGameLayer = (((self.assignment_pGDGameLayer + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        self.gamepadTester = GDGamepadTester.NONE
        self.strokeSurface = GDStrokeSurface.EMPTY
        if not rawequal(self.skeleton, GDSkeletalSprite.EMPTY) then
            self.skeleton = GDSkeletalSprite.EMPTY
            self.worldImage = GDGameLayer.NO_WORLD_IMAGE
        end
        self.spriteMask_pGDGameLayer = self
        self.maskSource_pGDGameLayer = false
        local size = (self.initIndexedAnimationInterfaceArrayP.n or #self.initIndexedAnimationInterfaceArrayP)
        for index = 0, size - 1 do
            self:resetFrameTime(self.initIndexedAnimationInterfaceArrayP[index + 1])
            self.initIndexedAnimationInterfaceArrayP[index + 1]:setFrame(self.frameUtil:getFrameForAngle((((0) + 0x8000 & 0xFFFF) - 0x8000), 1))
        end
        gdObject.angleP = self.gdObject.angleP
        self.dimensionalBehavior_pGDGameLayer:getAnimationBehavior():setAnimationArray(self.initIndexedAnimationInterfaceArrayP)
        self:setIndexedAnimationInterfaceArray(self.initIndexedAnimationInterfaceArrayP)
        self.dimensionalBehavior_pGDGameLayer:reset(self, gdObject)
        self.gdObject = gdObject
        self.animationPaused = false
        self.projectWidth_pGDGameLayer = false
        self.recolorizer = GDRecolorizer.EMPTY
        self.mirrored_pGDGameLayer = false
        self.emitters = GDGameLayer.NO_EMITTERS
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
        local x = ((((java_ldiv(self.realX, scaleFactorValue))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local y = ((((java_ldiv(self.realY, scaleFactorValue))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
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
        self.realX = (((x * scaleFactorValue) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        self.realY = (((y * scaleFactorValue) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
java_overload(GDGameLayer, "setPosition", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" end, "INT:,INT:,INT:")


function GDGameLayer:AddForceUsingPolarCoordinates_j3_1(angle, length, clearing)
        angle = angle + 0.0
        length = length + 0.0
        clearing = clearing + 0.0
        self:AddForceUsingPolarCoordinates(angle, length, clearing)
end


function GDGameLayer:AddForceUsingPolarCoordinates_j3_2(angle, length, clearing)
        angle = angle + 0.0
        length = length + 0.0
        clearing = clearing + 0.0
        local adjustedAngle = ((java_int(angle) + 0x8000 & 0xFFFF) - 0x8000)
        while adjustedAngle > 359 do
            adjustedAngle = (((adjustedAngle - (360)) + 0x8000 & 0xFFFF) - 0x8000)
        end
        while adjustedAngle < 0 do
            adjustedAngle = (((adjustedAngle + (360)) + 0x8000 & 0xFFFF) - 0x8000)
        end
        self.gdObject.forceAngle = adjustedAngle
        self.velocityInterface:setVelocityi(java_long(length) * self.SCALE_FACTOR2, adjustedAngle, 0)
        if rawequal(clearing, 1.0) then
            if rawequal(self.processor, self.moveProcessor) then
                self.processor = MoveAndUpdateProcessor.newEnclosed(self, self)
            end
        end
end
function GDGameLayer:AddForceUsingPolarCoordinates(...)
    local count = select("#", ...)
    if count == 3 then return self:AddForceUsingPolarCoordinates_j3(...) end
    local parent = getmetatable(GDGameLayer).__index
    if parent.AddForceUsingPolarCoordinates then return parent.AddForceUsingPolarCoordinates(self, ...) end
    error("No method AddForceUsingPolarCoordinates takes " .. count .. " arguments")
end
GDGameLayer.AddForceUsingPolarCoordinates__jdispatcher = GDGameLayer.AddForceUsingPolarCoordinates
function GDGameLayer:AddForceUsingPolarCoordinates_j3(...)
    local java_a1, java_a2, java_a3 = ...
    if true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" then return GDGameLayer.AddForceUsingPolarCoordinates_j3_1(self, ...) end
    return GDGameLayer.AddForceUsingPolarCoordinates_j3_2(self, ...)
end


function GDGameLayer:linearVelocityAngle()
        local vx = self:getVelocityProperties():getVelocityXBasicDecimalP():getUnscaled()
        local vy = self:getVelocityProperties():getVelocityYBasicDecimalP():getUnscaled()
        return (((java_round_l(math.deg(math.atan(vy, vx)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end
java_overload(GDGameLayer, "linearVelocityAngle", 0, nil, "")


function GDGameLayer:StopForce()
        self.velocityInterface:setVelocityi(0, 0, 0)
end
java_overload(GDGameLayer, "StopForce", 0, nil, "")


function GDGameLayer:AddForce_j2_1(x, y)
        x = x + 0.0
        y = y + 0.0
        self:AddForce((((java_round_l(x)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l(y)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
end


function GDGameLayer:AddForce_j2_2(x, y)
        self.velocityInterface:getVelocityXBasicDecimalP():setint((((x * self.SCALE_FACTOR2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        self.velocityInterface:getVelocityYBasicDecimalP():setint((((y * self.SCALE_FACTOR2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
end
function GDGameLayer:AddForce(...)
    local count = select("#", ...)
    if count == 2 then return self:AddForce_j2(...) end
    local parent = getmetatable(GDGameLayer).__index
    if parent.AddForce then return parent.AddForce(self, ...) end
    error("No method AddForce takes " .. count .. " arguments")
end
GDGameLayer.AddForce__jdispatcher = GDGameLayer.AddForce
function GDGameLayer:AddForce_j2(...)
    local java_a1, java_a2 = ...
    if true and math.type(java_a1) == "integer" and math.type(java_a2) == "integer" then return GDGameLayer.AddForce_j2_2(self, ...) end
    return GDGameLayer.AddForce_j2_1(self, ...)
end


function GDGameLayer:rememberPlacement()
        self.placementX_pGDGameLayer = self.gdObject.xP
        self.placementY_pGDGameLayer = self.gdObject.yP
        self.hasPlacement_pGDGameLayer = true
end
java_overload(GDGameLayer, "rememberPlacement", 0, nil, "")


function GDGameLayer:restorePlacement()
        if not rawequal(self.titleMenu, GDTitleMenu.EMPTY) then
            self.titleMenu:reset(self)
        end
        if not rawequal(self.upgradePicker, GDUpgradePicker.EMPTY) then
            self.upgradePicker:reset()
        end
        if not rawequal(self.characterSelector, GDCharacterSelector.EMPTY) then
            self.characterSelector:reset()
        end
        if not rawequal(self.gameOverDialog, GDGameOverDialog.EMPTY) then
            self.gameOverDialog:reset()
        end
        if not rawequal(self.dialogueBox, GDDialogueBox.EMPTY) then
            self.dialogueBox:reset()
        end
        self.transition = GDFlashTransition.NONE
        self.textEntryActive = false
        self.textEntryValue = ""
        if not rawequal(self.dialog, GDSettingsDialog.EMPTY) then
            self.dialog:reset(self)
        end
        if not rawequal(self.shop, GDShopDialog.EMPTY) then
            self.shop:reset(self)
        end
        self.floatingLabel = ""
        if self.hasPlacement_pGDGameLayer then
            self.gdObject:setX(self.placementX_pGDGameLayer)
            self.gdObject:setY(self.placementY_pGDGameLayer)
            self:updatePosition()
        end
end
java_overload(GDGameLayer, "restorePlacement", 0, nil, "")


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


-- throws Exception
function GDGameLayer:hasAnimationEnded()
        local current = self.initIndexedAnimationInterfaceArrayP[self.gdObject.animation + 1]
        return GDIndividualAnimationBehavior.hasAnimationEnded(current)
end
java_overload(GDGameLayer, "hasAnimationEnded", 0, nil, "")


function GDGameLayer:resetFrameTime(animation)
        if java_instanceof(animation:getAnimationBehavior(), IndexedAnimationBehavior) then
            local behavior = animation:getAnimationBehavior()
            behavior.elapsedTime = 0
        end
end
java_overload(GDGameLayer, "resetFrameTime", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "IndexedAnimation")) end, "ClassOrInterfaceType:IndexedAnimation")


function GDGameLayer:pauseAnimation()
        self.pausedFrame_pGDGameLayer = self:getIndexedAnimationInterface():getFrame()
        self.animationPaused = true
end
java_overload(GDGameLayer, "pauseAnimation", 0, nil, "")


function GDGameLayer:changeFrame(frame)
        self:getIndexedAnimationInterface():setFrame(frame)
        self.pausedFrame_pGDGameLayer = frame
end
java_overload(GDGameLayer, "changeFrame", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GDGameLayer:advanceSingleFrame(delta, duration)
        if not rawequal(self.timedAnimation_pGDGameLayer, self.gdObject.animation) then
            self.timedAnimation_pGDGameLayer = self.gdObject.animation
            self.singleFrameElapsed_pGDGameLayer = 0
        end
        self.singleFrameDuration_pGDGameLayer = duration
        if not (self.animationPaused) and duration >= 0 and self.singleFrameElapsed_pGDGameLayer < duration then
            self.singleFrameElapsed_pGDGameLayer = self.singleFrameElapsed_pGDGameLayer + (java_round_l((delta + 0.0) * math.abs(self.gdObject.timeScale)))
        end
end
java_overload(GDGameLayer, "advanceSingleFrame", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "LONG:,INT:")


-- throws Exception
function GDGameLayer:singleFrameEnded()
        if not rawequal(self.timedAnimation_pGDGameLayer, self.gdObject.animation) then
            return false
        end
        return self.singleFrameDuration_pGDGameLayer >= 0 and self.singleFrameElapsed_pGDGameLayer >= self.singleFrameDuration_pGDGameLayer
end
java_overload(GDGameLayer, "singleFrameEnded", 0, nil, "")


function GDGameLayer:resetAnimation()
        self.pausedFrame_pGDGameLayer = 0
        self.timedAnimation_pGDGameLayer = -(1)
        self:resetFrameTime(self.initIndexedAnimationInterfaceArrayP[self.gdObject.animation + 1])
        self.resetAnimationBehavior_pGDGameLayer:resetAnimation(self.indexedAnimationInterfaceArrayP, self.gdObject.animation)
end
java_overload(GDGameLayer, "resetAnimation", 0, nil, "")


-- throws Exception
function GDGameLayer:animate(timeDelta)
        self.velocityBehavior:reduce(self.velocityInterface, 30, 100)
        if not rawequal(self.gdObject.video, GDVideoTimeline.EMPTY) then
            local clip = self.gdObject.video
            clip:advance(timeDelta)
            self.gdObject.animation = clip:strip()
            self:changeFrame(clip:offset())
        elseif self.animationPaused then
            local current = self:getIndexedAnimationInterface()
            if not rawequal(current:getFrame(), self.pausedFrame_pGDGameLayer) and self.pausedFrame_pGDGameLayer >= 0 and self.pausedFrame_pGDGameLayer < current:getSize() then
                current:setFrame(self.pausedFrame_pGDGameLayer)
            end
        else
            self.dimensionalBehavior_pGDGameLayer:getAnimationBehavior():animate(self.gdObject, self.initIndexedAnimationInterfaceArrayP, timeDelta)
        end
        self.primitiveDrawing:nextFrame()
end
java_overload(GDGameLayer, "animate", 1, function(java_a1) return true and type(java_a1) == "number" end, "LONG:")


function GDGameLayer:updateRotation(timeDelta)
        self.dimensionalBehavior_pGDGameLayer:updateRotation(self, timeDelta)
end
java_overload(GDGameLayer, "updateRotation", 1, function(java_a1) return true and type(java_a1) == "number" end, "LONG:")


function GDGameLayer:setScaleWidth(value)
        value = value + 0.0
        self.gdObject.scaleX = value
        self.projectWidth_pGDGameLayer = GDCameraProjection.getInstance():supportsWidthScale() and rawequal(self.scalableProcessor, ScalableBaseProcessor.getInstance())
        if not (self.projectWidth_pGDGameLayer) then
            self:setScalable()
            self:updateGDObject(0)
        end
        self:updateSize()
end
java_overload(GDGameLayer, "setScaleWidth", 1, function(java_a1) return true and type(java_a1) == "number" end, "FLOAT:")


function GDGameLayer:setScalable()
        self.projectWidth_pGDGameLayer = false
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
        self:paintView(graphics, self.viewOriginX, self.viewOriginY, false)
end
java_overload(GDGameLayer, "paint", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


function GDGameLayer:paintView(graphics, originX, originY, captured)
        if self.maskSource_pGDGameLayer then
            return
        end
        local source = self.spriteMask_pGDGameLayer
        if rawequal(source, self) or not (source.maskSource_pGDGameLayer) or not rawequal(source.assignment_pGDGameLayer, self.maskAssignment_pGDGameLayer) then
            self:paintContents(graphics, originX, originY, captured)
            return
        end
        local mask = source.gdObject
        local width = java_round_i((mask.width + 0.0) * math.abs(mask.scaleX))
        local height = java_round_i((mask.height + 0.0) * math.abs(mask.scaleY))
        if width <= 0 or height <= 0 then
            return
        end
        local x = (((source:getXP() - ((function() if captured then return originX else return source.viewOriginX end end)()) - (((java_round_l((width + 0.0) * mask.maskAnchorX)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local y = (((source:getYP() - ((function() if captured then return originY else return source.viewOriginY end end)()) - (((java_round_l((height + 0.0) * mask.maskAnchorY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local clipX = graphics:getClipX()
        local clipY = graphics:getClipY()
        local clipWidth = graphics:getClipWidth()
        local clipHeight = graphics:getClipHeight()
        local projection = GDCameraProjection.getInstance()
        local saved = projection:clipViewport(graphics, x, y, width, height)
        local try_ok, try_error, try_value = pcall(function()
            self:paintContents(graphics, originX, originY, captured)
        end)
        do -- finally
            projection:restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight)
        end
        if not try_ok then error(try_error, 0) end
end
java_overload(GDGameLayer, "paintView", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "boolean" end, "ClassOrInterfaceType:Graphics,INT:,INT:,BOOLEAN:")


function GDGameLayer:paintContents(graphics, originX, originY, captured)
        if not (self.sceneLayerVisible) then
            return
        end
        if not rawequal((self.transition.n or #self.transition), 0) then
            self.transition[1]:paint(graphics)
            return
        end
        if not rawequal(self.lightMap, GDLightMap.NONE) then
            self.lightMap:paint(graphics)
            return
        end
        if not rawequal(self.chatBubble, GDChatBubble.NONE) then
            self.chatBubble:paint(graphics, self)
            return
        end
        local try_ok, try_error, try_value = pcall(function()
            java_super(MultiPlayerGameLayer, "paintFirst", 1)(self, graphics)
            local viewPosition = self:getViewPosition()
            local x = (((viewPosition:getX() - originX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local y = (((viewPosition:getY() - originY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if not rawequal(self.strokeSurface, GDStrokeSurface.EMPTY) then
                self.strokeSurface:paint(graphics, x, y)
                do return "__jreturn" end
            end
            if not (captured) and not rawequal(self.renderView, GDRenderView.EMPTY) and self.renderView:paint(graphics, x, y, self.gdObject.width, self.gdObject.height) then
                do return "__jreturn" end
            end
            local zoom = (function() if captured then return 1.0 else return self.viewZoom end end)()
            local projection = GDCameraProjection.getInstance()
            local widthScale = (function() if self.projectWidth_pGDGameLayer then return math.abs(self.gdObject.scaleX) else return 1.0 end end)()
            if rawequal(widthScale, 0.0) then
                do return "__jreturn" end
            end
            local spriteGraphics = (function() if rawequal(widthScale, 1.0) then return graphics else return projection:scaleWidth(graphics, widthScale, x) end end)()
            if self.mirrored_pGDGameLayer then
                projection:reflect(graphics, zoom, y, self.gdObject.height)
            elseif not rawequal(zoom, 1.0) then
                projection:transform(graphics, zoom)
            end
            if not rawequal(self.sliderAngle_pGDGameLayer, 0) then
                projection:rotateSlider(graphics, zoom, self.sliderAngle_pGDGameLayer, (((x + java_idiv(((((self:getX2() - self:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + java_idiv(((((self:getY2() - self:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
            local palette = self.recolorizer
            local fade = self.gdObject.opacity < 255.0 and ((function() if rawequal(palette, GDRecolorizer.EMPTY) then return rawequal((self.worldImage.n or #self.worldImage), 0) else return self.tiledImage or (self.panelMargins_pGDGameLayer.n or #self.panelMargins_pGDGameLayer) > 0 end end)())
            local previousAlpha = (function() if fade then return projection:beginOpacity(graphics, java_fmax(0.0, self.gdObject.opacity / 255.0)) else return 1.0 end end)()
            local try_ok, try_error, try_value = pcall(function()
                if not rawequal(self.field, GDMarchingField.EMPTY) then
                    self.field:paintFill(graphics)
                end
                if not rawequal(self.fieldMask, GDMarchingField.EMPTY) and (self.worldImage.n or #self.worldImage) > 0 then
                    self.fieldMask:paint(spriteGraphics, self.worldImage[1], x, y)
                    do return "__jreturn" end
                end
                if not rawequal((self.emitters.n or #self.emitters), 0) then
                    self.emitters[1]:paint(graphics, x, y)
                    do return "__jreturn" end
                end
                if not rawequal(self.pathOverlay, GDPathMotion.EMPTY) then
                    self.pathOverlay:paint(self, graphics, x, y)
                end
                if not rawequal(self.viewControl, GDViewControl.EMPTY) then
                    self.viewControl:paint(graphics, x, y)
                    do return "__jreturn" end
                end
                if not rawequal(self.dialogueBox, GDDialogueBox.EMPTY) then
                    self.dialogueBox:paint(graphics, x, y, self.gdObject.width, self.gdObject.height)
                    do return "__jreturn" end
                end
                if not rawequal(self.gameOverDialog, GDGameOverDialog.EMPTY) then
                    self.gameOverDialog:paint(graphics, x, y, self.gdObject.width, self.gdObject.height)
                    do return "__jreturn" end
                end
                if not rawequal(self.questPanel, GDQuestUI.Panel.EMPTY) then
                    self.questPanel:paint(graphics, x, y)
                    do return "__jreturn" end
                end
                if not rawequal(self.characterSelector, GDCharacterSelector.EMPTY) then
                    self.characterSelector:paint(graphics, x, y)
                    do return "__jreturn" end
                end
                if not rawequal(self.weaponHud, GDWeaponHud.EMPTY) then
                    self.weaponHud:paint(graphics, x, y, require("java.lang.System").currentTimeMillis())
                    do return "__jreturn" end
                end
                if (self.gamepadTester.n or #self.gamepadTester) > 0 then
                    self.gamepadTester[1]:paint(graphics, self, x, y)
                    do return "__jreturn" end
                end
                if not rawequal(self.upgradePicker, GDUpgradePicker.EMPTY) then
                    self.upgradePicker:paint(graphics, x, y, self.gdObject.width, self.gdObject.height)
                    do return "__jreturn" end
                end
                if not rawequal(self.abilities, GDAbilityBar.EMPTY) then
                    self.abilities:paint(graphics, x, y)
                    do return "__jreturn" end
                end
                if not rawequal(self.buttonEffect, GDButtonEffect.EMPTY) and self.buttonEffect:paint(graphics, x, y) then
                    do return "__jreturn" end
                end
                if not rawequal(self.scrollView, GDScrollView.EMPTY) then
                    self.scrollView:paint(graphics, x, y)
                    do return "__jreturn" end
                end
                if not rawequal(self.styledText_pGDGameLayer, GDRichText.NONE) and self.styledText_pGDGameLayer:paint(graphics, self, x, y) then
                    self.primitiveDrawing:paintXY(graphics, x, y)
                elseif (self.worldImage.n or #self.worldImage) > 0 or not rawequal(palette, GDRecolorizer.EMPTY) then
                    local image = (function() if rawequal(palette, GDRecolorizer.EMPTY) then return self.worldImage[1] else return palette:frame(self.gdObject.animation, self:getIndexedAnimationInterface():getFrame()) end end)()
                    if self.pathFrame_f_pGDGameLayer then
                        local sx = math.abs(self.gdObject.scaleX)
                        local sy = math.abs(self.gdObject.scaleY)
                        image:draw(graphics, (((x - (((java_round_l(self.pathOriginX_pGDGameLayer * sx)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y - (((java_round_l(self.pathOriginY_pGDGameLayer * sy)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.gdObject:Angle(), java_round_i((self.gdObject.width + 0.0) * sx), java_round_i((self.gdObject.height + 0.0) * sy))
                    elseif (self.panelMargins_pGDGameLayer.n or #self.panelMargins_pGDGameLayer) > 0 then
                        image:panel(graphics, x, y, self.gdObject.width, self.gdObject.height, self.panelMargins_pGDGameLayer, self.panelTiled_pGDGameLayer)
                    elseif self.tiledImage then
                        image:tile(graphics, x, y, self.gdObject.width, self.gdObject.height, java_int(math.floor(self.textureOffsetX)), java_int(math.floor(self.textureOffsetY)), java_int(self.gdObject.opacity))
                    else
                        local rgb = (function() if rawequal(self.gdObject.basicColor, BasicColorFactory.getInstance().NULL_COLOR) then return 0xffffff else return require("allbinary_java").number_value(self.gdObject.basicColor, "intValue") & 0xffffff end end)()
                        local opacity = math.max(0, math.min(255, java_int(self.gdObject.opacity)))
                        if rawequal(self.worldImage, self.gdObject.sharedFrame) and (self.worldImage.n or #self.worldImage) > 0 and rawequal(palette, GDRecolorizer.EMPTY) and rawequal(rgb, 0xffffff) and rawequal(opacity, 255) and rawequal(self.gdObject:Angle(), 0) and rawequal(self.gdObject.width, image:getSource():getWidth()) and rawequal(self.gdObject.height, image:getSource():getHeight()) then
                            graphics:drawImage(image:getSource(), x, y, Graphics.LEFT | Graphics.TOP)
                        else
                            image:draw(graphics, (((x - self.skeleton:offsetX(self.gdObject.width)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y - self.skeleton:offsetY(self.gdObject.height)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.gdObject:Angle(), self.gdObject.width, self.gdObject.height, (((((opacity) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000) | rgb)
                        end
                    end
                elseif rawequal(self.bitmapText, GDBitmapText.EMPTY) then
                    if self.centeredTextBox_pGDGameLayer then
                        local text = self.initIndexedAnimationInterfaceArrayP[1]
                        local textX = (((x + java_idiv(((((self.gdObject.width - text:getWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        local textY = (((y - java_idiv(text:getFontHeight(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        self.indexedAnimationInterfaceArrayP[self.gdObject.animation + 1]:paintXY(spriteGraphics, textX, textY)
                    elseif self.spriteRasterWidth_pGDGameLayer > 0 then
                        local width = self.gdObject.width
                        local height = self.gdObject.height
                        local left = spriteGraphics:getClipX()
                        local top = spriteGraphics:getClipY()
                        local clipWidth = spriteGraphics:getClipWidth()
                        local clipHeight = spriteGraphics:getClipHeight()
                        local saved = projection:clipViewport(spriteGraphics, x, y, width, height)
                        local try_ok, try_error, try_value = pcall(function()
                            local transformed = projection:viewport(spriteGraphics, x, y, (width + 0.0) / (self.spriteRasterWidth_pGDGameLayer + 0.0), (height + 0.0) / (self.spriteRasterHeight_pGDGameLayer + 0.0))
                            self.indexedAnimationInterfaceArrayP[self.gdObject.animation + 1]:paintXY(spriteGraphics, (function() if transformed then return 0 else return x end end)(), (function() if transformed then return 0 else return y end end)())
                        end)
                        do -- finally
                            projection:restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight)
                        end
                        if not try_ok then error(try_error, 0) end
                    else
                        self.indexedAnimationInterfaceArrayP[self.gdObject.animation + 1]:paintXY(spriteGraphics, x, y)
                    end
                    self.primitiveDrawing:paintXY(graphics, x, y)
                elseif self.gdObject.opacity > 0.0 then
                    self.bitmapText:paint(graphics, x, y)
                end
            end)
            do -- finally
                if fade then
                    projection:endOpacity(graphics, previousAlpha)
                end
                if not rawequal(self.sliderAngle_pGDGameLayer, 0) or self.mirrored_pGDGameLayer or not rawequal(zoom, 1.0) then
                    projection:transform(graphics, 1.0)
                end
            end
            if not try_ok then error(try_error, 0) end
            if try_ok and try_error == "__jreturn" then return try_error, try_value end
            if not rawequal(self.titleMenu, GDTitleMenu.EMPTY) then
                self.titleMenu:paint(graphics, x, y)
            end
            if not rawequal(self.dialog, GDSettingsDialog.EMPTY) then
                self.dialog:paint(graphics, x, y)
            end
            if not rawequal(self.shop, GDShopDialog.EMPTY) then
                self.shop:paint(graphics, x, y)
            end
            if not ((#self.floatingLabel == 0)) then
                GDShopDialog.paintNotice(graphics, x, y, self.floatingLabel)
            end
            if not rawequal(self.selector, GDLevelSelector.NONE) then
                self.selector:paint(graphics, x, y)
            end
            if not rawequal(self.minimap, GDMinimap.NONE) then
                self.minimap:paint(graphics, x, y)
            end
            if not (captured) and not (AndroidUtil.isAndroid()) and rawequal(self.bitmapText, GDBitmapText.EMPTY) and rawequal((self.worldImage.n or #self.worldImage), 0) then
                self:paintDebug(graphics)
            end
        end)
        if not try_ok then
            try_error = require("allbinary_java").throwable(try_error)
            if require("allbinary_java").catches(try_error, "Exception") then
                try_ok = true
                local e = try_error
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "paint", e)
            end
        end
        if not try_ok then error(try_error, 0) end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDGameLayer, "paintContents", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "boolean" end, "ClassOrInterfaceType:Graphics,INT:,INT:,BOOLEAN:")


function GDGameLayer:paintThreed(graphics)
        if not (self.sceneLayerVisible) then
            return
        end
        local try_ok, try_error, try_value = pcall(function()
            local viewPosition = self:getViewPosition()
            local x = (((viewPosition:getX() - self.viewOriginX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local y = (((viewPosition:getY() - self.viewOriginY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local z = viewPosition:getZ()
            self.indexedAnimationInterfaceArrayP[self.gdObject.animation + 1]:paintThreedXYZ(graphics, x, y, z)
            self.primitiveDrawing:paintThreedXYZ(graphics, x, y, z)
        end)
        if not try_ok then
            try_error = require("allbinary_java").throwable(try_error)
            if require("allbinary_java").catches(try_error, "Exception") then
                try_ok = true
                local e = try_error
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "paintThreed", e)
            end
        end
        if not try_ok then error(try_error, 0) end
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
        if not (self.sceneLayerVisible) then
            return
        end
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
        self:setText(require("java.lang.Integer").toString(value))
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
        if self.textEntryActive then
            return self.textEntryValue
        end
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
        stringBuffer:append(require("allbinary_java").to_string(self.gdObject))
end
java_overload(GDGameLayer, "toStringAppend", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "StringMaker")) end, "ClassOrInterfaceType:StringMaker")


function GDGameLayer:toString()
        local stringBuffer = StringMaker.new()
        self:toStringAppend(stringBuffer)
        return require("allbinary_java").to_string(stringBuffer)
end
java_overload(GDGameLayer, "toString", 0, nil, "")
GDGameLayer.__tostring = function(self) return self:toString() end

GDGameLayer.HACK_ANIMATION_NAME = "ttack"
GDGameLayer.NO_TILE_SURFACES = java_typed_array("I", java_new_array(0, 0))
GDGameLayer.NO_WORLD_IMAGE = java_new_array(nil, 0)
GDGameLayer.SHARED_FRAME_FACTORY = {NullRotationAnimationFactory.getFactoryInstance()}
GDGameLayer.NO_EMITTERS = java_new_array(nil, 0)
GDGameLayer.MAX_ANDROID_SPRITE_EDGE = 2048

return GDGameLayer

