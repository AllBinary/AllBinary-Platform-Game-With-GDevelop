-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDInstruction = {}
package.loaded["org.allbinary.game.canvas.GDInstruction"] = GDInstruction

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

local Array = java_lazy("java.lang.reflect.Array")
-- local Field = require("java.lang.reflect.Field")
local Modifier = java_lazy("java.lang.reflect.Modifier")
local GDStructure = java_lazy("org.allbinary.game.configuration.persistance.GDStructure")
local HashMap = java_lazy("java.util.HashMap")
local IdentityHashMap = java_lazy("java.util.IdentityHashMap")
local Map = java_lazy("java.util.Map")
local ArrayList = java_lazy("java.util.ArrayList")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDMarchingField = java_lazy("org.allbinary.game.layer.GDMarchingField")
local GDRectanglePath = java_lazy("org.allbinary.game.layer.GDRectanglePath")
local GDStrokeSurface = java_lazy("org.allbinary.game.layer.GDStrokeSurface")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDRenderView = java_lazy("org.allbinary.game.layer.GDRenderView")
local GDChatBubble = java_lazy("org.allbinary.game.layer.GDChatBubble")
local GDRichText = java_lazy("org.allbinary.game.layer.GDRichText")
local GDPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawing")
local SoftJoystickInterface = java_lazy("org.allbinary.game.layer.SoftJoystickInterface")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local GDScreenshot = java_lazy("org.allbinary.game.layout.GDScreenshot")
local GDPointer = java_lazy("org.allbinary.game.layout.GDPointer")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local TouchScreenFactory = java_lazy("org.allbinary.input.motion.button.TouchScreenFactory")
local TouchScreenTypesFactory = java_lazy("org.allbinary.input.motion.button.TouchScreenTypesFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local GDInstructionOperands = require("org.allbinary.game.canvas.GDInstructionOperands")
local ABToGBUtil = java_lazy("org.allbinary.game.canvas.ABToGBUtil")
local GDAbsorbus = java_lazy("org.allbinary.game.canvas.GDAbsorbus")
local GDCharacterSelector = java_lazy("org.allbinary.game.canvas.GDCharacterSelector")
local GDDialogueBox = java_lazy("org.allbinary.game.canvas.GDDialogueBox")
local GDDirectories = java_lazy("org.allbinary.game.canvas.GDDirectories")
local GDDungeonGenerator = java_lazy("org.allbinary.game.canvas.GDDungeonGenerator")
local GDExtensionExpression = java_lazy("org.allbinary.game.canvas.GDExtensionExpression")
local GDExtensionObjectList = java_lazy("org.allbinary.game.canvas.GDExtensionObjectList")
local GDFieldPath = java_lazy("org.allbinary.game.canvas.GDFieldPath")
local GDFlash = java_lazy("org.allbinary.game.canvas.GDFlash")
local GDFlashTransition = java_lazy("org.allbinary.game.canvas.GDFlashTransition")
local GDGameInputProcessor = java_lazy("org.allbinary.game.canvas.GDGameInputProcessor")
local GDGameOverDialog = java_lazy("org.allbinary.game.canvas.GDGameOverDialog")
local GDGamepadTester = java_lazy("org.allbinary.game.canvas.GDGamepadTester")
local GDGlobals = java_lazy("org.allbinary.game.canvas.GDGlobals")
local GDInstanceSelection = java_lazy("org.allbinary.game.canvas.GDInstanceSelection")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDJointConnector = java_lazy("org.allbinary.game.canvas.GDJointConnector")
local GDLinkedGrid = java_lazy("org.allbinary.game.canvas.GDLinkedGrid")
local GDObjectSpawner = java_lazy("org.allbinary.game.canvas.GDObjectSpawner")
local GDPhysicsWorld = java_lazy("org.allbinary.game.canvas.GDPhysicsWorld")
local GDRecolorizer = java_lazy("org.allbinary.game.canvas.GDRecolorizer")
local GDSceneGlobals = java_lazy("org.allbinary.game.canvas.GDSceneGlobals")
local GDSceneSave = java_lazy("org.allbinary.game.canvas.GDSceneSave")
local GDSettingsDialog = java_lazy("org.allbinary.game.canvas.GDSettingsDialog")
local GDShopDialog = java_lazy("org.allbinary.game.canvas.GDShopDialog")
local GDTextInputFocus = java_lazy("org.allbinary.game.canvas.GDTextInputFocus")
local GDTitleMenu = java_lazy("org.allbinary.game.canvas.GDTitleMenu")
local GDUpgradePicker = java_lazy("org.allbinary.game.canvas.GDUpgradePicker")
local GDWeaponHud = java_lazy("org.allbinary.game.canvas.GDWeaponHud")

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

-- One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
-- class table GDInstruction is declared before the requires
GDInstruction.__index = GDInstruction
GDInstruction.className = "GDInstruction"
GDInstruction.javaClassName = "org.allbinary.game.canvas.GDInstruction"
setmetatable(GDInstruction, {__index = GDInstructionOperands})
local RayMask = {}
    RayMask.__index = RayMask
    RayMask.className = "RayMask"
    RayMask.javaClassName = "org.allbinary.game.canvas.GDInstruction$RayMask"
    GDInstruction.RayMask = RayMask

    function RayMask:_init_fields()
        if self.name_f == nil then self.name_f = nil end
        if self.animation == nil then self.animation = 0 end
        if self.polygons == nil then self.polygons = nil end
    end
    

    function RayMask._jinit(self, name, animation, polygons)
        RayMask._init_fields(self)
            self.name_f = name
            self.animation = animation
            self.polygons = polygons
        return self
    end

    function RayMask.new(...)
        local self = setmetatable({}, RayMask)
        RayMask._jinit(self, ...)
        return self
    end


function GDInstruction:_init_fields()
    if self.type_pGDInstruction == nil then self.type_pGDInstruction = nil end
    if self.parameters_f_pGDInstruction == nil then self.parameters_f_pGDInstruction = nil end
    if self.inverted_pGDInstruction == nil then self.inverted_pGDInstruction = false end
    if self.channels_pGDInstruction == nil then self.channels_pGDInstruction = nil end
    if self.seenSubmissions_pGDInstruction == nil then self.seenSubmissions_pGDInstruction = 0 end
    self.creationBindings_pGDInstruction = ArrayList.new()
    self.orbitDefaults_pGDInstruction = GDInstruction.NO_ORBIT
    self.namedObjects_pGDInstruction = HashMap.new()
    self.dungeonImages_pGDInstruction = HashMap.new()
    self.sliceImages_pGDInstruction = HashMap.new()
    self.recolorImages_pGDInstruction = GDInstruction.NO_RECOLOR_IMAGES
    self.recolorNames_pGDInstruction = GDInstruction.NO_RECOLOR_NAMES
    self.targetCollision_pGDInstruction = -(1)
    if self.maskAnchorX_pGDInstruction == nil then self.maskAnchorX_pGDInstruction = 0.0 end
    if self.maskAnchorY_pGDInstruction == nil then self.maskAnchorY_pGDInstruction = 0.0 end
    self.collisionContext_pGDInstruction = GDInstruction.NO_PICK
    self.createSource_pGDInstruction = GDInstruction.NO_PICK
    self.collisionActionOffset_pGDInstruction = -(1)
    self.choiceBounds_pGDInstruction = java_typed_array("I", java_new_array(0, 0))
    self.choiceName_pGDInstruction = ""
    self.selectionBoxes_pGDInstruction = java_new_array(nil, 0)
    if self.boxColor_pGDInstruction == nil then self.boxColor_pGDInstruction = 0 end
    if self.drawingStyle_pGDInstruction == nil then self.drawingStyle_pGDInstruction = false end
    if self.roomView_pGDInstruction == nil then self.roomView_pGDInstruction = false end
    if self.initialMotionSetting_pGDInstruction == nil then self.initialMotionSetting_pGDInstruction = 0.0 end
    self.floodTiles_pGDInstruction = java_new_array(nil, 0)
    self.bubble_pGDInstruction = GDChatBubble.NONE
    self.bubbleText_pGDInstruction = java_new_array(nil, 0)
    self.bubbleInitial_pGDInstruction = java_new_array(nil, 0)
    self.resultNode_pGDInstruction = -(1)
    self.saveBindings_pGDInstruction = GDInstruction.NO_SAVE_BINDINGS
    self.sceneConditionArguments_pGDInstruction = -(1)
    if self.noticeDistance_pGDInstruction == nil then self.noticeDistance_pGDInstruction = 0.0 end
    if self.noticeSeconds_pGDInstruction == nil then self.noticeSeconds_pGDInstruction = 0.0 end
    self.directoryResult_pGDInstruction = ""
    self.testerControls_pGDInstruction = GDInstruction.NO_TESTER_CONTROLS
    if self.testerWidth_pGDInstruction == nil then self.testerWidth_pGDInstruction = 0 end
    if self.testerHeight_pGDInstruction == nil then self.testerHeight_pGDInstruction = 0 end
    if self.testerSceneWidth_pGDInstruction == nil then self.testerSceneWidth_pGDInstruction = 0 end
    if self.testerSceneHeight_pGDInstruction == nil then self.testerSceneHeight_pGDInstruction = 0 end
    self.absorptionSource_pGDInstruction = -(1)
    self.absorptionTarget_pGDInstruction = -(1)
    self.numberFilters_pGDInstruction = ArrayList.new()
    self.stringFilters_pGDInstruction = ArrayList.new()
    self.captionFilters_pGDInstruction = ArrayList.new()
    self.behaviorExpressions_pGDInstruction = HashMap.new()
    if self.behaviorAction_pGDInstruction == nil then self.behaviorAction_pGDInstruction = false end
    self.behaviorDefaults_pGDInstruction = GDInstruction.NO_DEFAULTS
    if self.accumulatedForce_pGDInstruction == nil then self.accumulatedForce_pGDInstruction = false end
    self.healthDefaults_pGDInstruction = GDInstruction.NO_HEALTH_DEFAULTS
    if self.swipeSeconds_pGDInstruction == nil then self.swipeSeconds_pGDInstruction = 0.0 end
    if self.swipeDistance_pGDInstruction == nil then self.swipeDistance_pGDInstruction = 0.0 end
    if self.pointerFilter_pGDInstruction == nil then self.pointerFilter_pGDInstruction = false end
    self.buttonFilter_pGDInstruction = ""
    if self.buttonInverted_pGDInstruction == nil then self.buttonInverted_pGDInstruction = false end
    if self.originX_pGDInstruction == nil then self.originX_pGDInstruction = 0.0 end
    if self.originY_pGDInstruction == nil then self.originY_pGDInstruction = 0.0 end
    self.objectSlot_pGDInstruction = -(1)
    if self.createdOrbitTarget_pGDInstruction == nil then self.createdOrbitTarget_pGDInstruction = false end
    if self.fieldCellWidth_pGDInstruction == nil then self.fieldCellWidth_pGDInstruction = 0 end
    if self.fieldCellHeight_pGDInstruction == nil then self.fieldCellHeight_pGDInstruction = 0 end
    if self.newestStackMember_pGDInstruction == nil then self.newestStackMember_pGDInstruction = false end
    if self.platformCollisionSelection_pGDInstruction == nil then self.platformCollisionSelection_pGDInstruction = false end
    self.collisionSlot_pGDInstruction = -(1)
    if self.iteratedCollisionTarget_pGDInstruction == nil then self.iteratedCollisionTarget_pGDInstruction = false end
    if self.pairSelection_pGDInstruction == nil then self.pairSelection_pGDInstruction = false end
    if self.movingPair_pGDInstruction == nil then self.movingPair_pGDInstruction = false end
    self.pairFrame_pGDInstruction = -(1)
    if self.previousPairX_pGDInstruction == nil then self.previousPairX_pGDInstruction = 0 end
    if self.previousPairY_pGDInstruction == nil then self.previousPairY_pGDInstruction = 0 end
    if self.unlinkOnDelete_pGDInstruction == nil then self.unlinkOnDelete_pGDInstruction = false end
    self.cameraPointer_pGDInstruction = -(1)
    if self.previousPointerX_pGDInstruction == nil then self.previousPointerX_pGDInstruction = 0 end
    if self.previousPointerY_pGDInstruction == nil then self.previousPointerY_pGDInstruction = 0 end
    if self.distanceTargets_pGDInstruction == nil then self.distanceTargets_pGDInstruction = false end
    self.spawnTarget_pGDInstruction = java_new_array(nil, 1)
    self.rayMasks_pGDInstruction = GDInstruction.NO_MASKS
end


function GDInstruction._jinit(self, scene, game, channels, type, inverted, parameters)
    java_super_init(GDInstructionOperands, self, scene, game)
    GDInstruction._init_fields(self)
        -- super(...) made self above
        self.type_pGDInstruction = type
        if (("DialogueTree::KeyPressed") == type) or (("DialogueTree::KeyReleased") == type) or (("KeyFromTextPressed") == type) or (("KeyFromTextReleased") == type) or (("AnyKeyPressed") == type) or (("AnyKeyReleased") == type) then
            GDGameInputProcessor.registerLetterInput(scene)
        end
        self.inverted_pGDInstruction = inverted
        self.channels_pGDInstruction = channels
        self.parameters_f_pGDInstruction = parameters
    return self
end

function GDInstruction.new(...)
    local self = setmetatable({}, GDInstruction)
    GDInstruction._jinit(self, ...)
    return self
end


function GDInstruction:isSubmitted(layer)
        local submissions = GDTextInputFocus.getInstance():submissions(layer)
        local submitted = submissions > self.seenSubmissions_pGDInstruction
        self.seenSubmissions_pGDInstruction = submissions
        return submitted
end
java_overload(GDInstruction, "isSubmitted", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer")


function GDInstruction:withDungeonObject(name, image, binding)
        self.dungeonImages_pGDInstruction:put(name, image)
        return self:withNamedObject(name, binding)
end
java_overload(GDInstruction, "withDungeonObject", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") and (java_a3 == nil or java_is(java_a3, "GDExtensionObjectList")) end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:GDExtensionObjectList")


function GDInstruction:withRecolorFrames(names)
        self.recolorNames_pGDInstruction = names
        return self
end
java_overload(GDInstruction, "withRecolorFrames", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ArrayType:")


-- throws Exception
function GDInstruction:recolor(layer)
        if rawequal((self.recolorImages_pGDInstruction.n or #self.recolorImages_pGDInstruction), 0) then
            if rawequal((self.recolorNames_pGDInstruction.n or #self.recolorNames_pGDInstruction), 0) then
                error(require("java.lang.IllegalStateException").new("Missing Recolorizer frames " .. require("allbinary_java").to_string(layer.gdObject.name_f)), 0)
            end
            local images = java_new_array(nil, (self.recolorNames_pGDInstruction.n or #self.recolorNames_pGDInstruction))
            for i = 0, (self.recolorNames_pGDInstruction.n or #self.recolorNames_pGDInstruction) - 1 do
                local names = self.recolorNames_pGDInstruction[i + 1]
                if rawequal((names.n or #names), 0) then
                    error(require("java.lang.IllegalStateException").new("Empty Recolorizer animation " .. require("allbinary_java").to_string(i)), 0)
                end
                images[i + 1] = java_new_array(nil, (names.n or #names))
                for j = 0, (names.n or #names) - 1 do
                    images[i + 1][j + 1] = self.state:worldImage(names[j + 1])[1]
                end
            end
            self.recolorImages_pGDInstruction = images
        end
        local from = GDInstruction.tintColor(self:s(2))
        local to = (function() if (string.find(self:p(3), "RandomColor::", 1, true) ~= nil) then return self.util:Random(0xffffff) else return GDInstruction.tintColor(self:s(3)) end end)()
        layer.recolorizer = GDRecolorizer.new(layer.recolorizer, self.recolorImages_pGDInstruction, GDRecolorizer.Rule.new(from, to, self:n(4), self:n(5), self:n(6)))
end
java_overload(GDInstruction, "recolor", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer")


function GDInstruction:withSliceSource(name, resource)
        self.sliceImages_pGDInstruction:put(name, resource)
        return self
end
java_overload(GDInstruction, "withSliceSource", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String")


-- throws Exception
function GDInstruction:sliceObjects(picked)
        local factory = self.namedObjects_pGDInstruction:get(self:p(2))
        if rawequal(factory, nil) then
            return false
        end
        self:collect(self:p(1), self.selection)
        if self.selection:isEmpty() then
            return false
        end
        local source = self:sourceLayer(self.selection)
        if rawequal(source, nil) or not (source:isVisible()) then
            return false
        end
        local path = self.sliceImages_pGDInstruction:get(source.gdObject.name_f)
        if rawequal(path, nil) or (#path == 0) then
            return false
        end
        local image = GDWorldImage.load(path)
        local width = source.gdObject.width
        local height = source.gdObject.height
        local columns = math.max(1, java_int(self:n(3)))
        local rows = math.max(1, java_int(self:n((function() if (#self:p(6) == 0) then return 4 else return 6 end end)())))
        local dx = math.max(1, java_round_i((width + 0.0) / (columns + 0.0)))
        local dy = math.max(1, java_round_i((height + 0.0) / (rows + 0.0)))
        local pixels = java_typed_array("I", java_new_array(0, (((image:getWidth() * image:getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        image:getRGB(pixels, 0, image:getWidth(), 0, 0, image:getWidth(), image:getHeight())
        local surface = {GDWorldImage.new(Image.createRGBImage({jt = "I", (0xffffffff - 0x100000000)}, 1, 1, true))}
        local created = false
        for y = 0, height - 1, dy do
            local h = math.min((((height - y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), dy)
            local scan = (((java_idiv(((((y + java_idiv(h, 2)) * image:getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), height) * image:getWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            for x = 0, width - 1, dx do
                do
                local w = math.min((((width - x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), dx)
                local pixel = pixels[scan + java_idiv(((((x + java_idiv(w, 2)) * image:getWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), width) + 1]
                if rawequal(((((pixel) & 0xFFFFFFFF) >> ((24) & 31))), 0) then
                    goto continue_N71234
                end
                local part = factory:create(self.state, (((source.gdObject:X() + x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((source.gdObject:Y() + y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), source.gdObject.gdLayerName)
                part.gdObject:updateSize(w, h)
                part:updateSize()
                part.worldImage = surface
                part.gdObject.basicColor = self.util:createTint(pixel)
                part:setBasicColor(part.gdObject.basicColor)
                part.linkedGDGameLayerList:add(source)
                source.linkedGDGameLayerList:add(part)
                self:pick(picked, part)
                created = true
                end
                ::continue_N71234::
            end
        end
        return created
end
java_overload(GDInstruction, "sliceObjects", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")


function GDInstruction:withNamedObject(name, binding)
        self.namedObjects_pGDInstruction:put(name, binding)
        return self
end
java_overload(GDInstruction, "withNamedObject", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or java_is(java_a2, "GDExtensionObjectList")) end, "ClassOrInterfaceType:String,ClassOrInterfaceType:GDExtensionObjectList")


function GDInstruction:withMaskAnchor(x, y)
        x = x + 0.0
        y = y + 0.0
        self.maskAnchorX_pGDInstruction = x
        self.maskAnchorY_pGDInstruction = y
        return self
end
java_overload(GDInstruction, "withMaskAnchor", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "DOUBLE:,DOUBLE:")


function GDInstruction:withCreateSource(context)
        self.createSource_pGDInstruction = context
        return self
end
java_overload(GDInstruction, "withCreateSource", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")


function GDInstruction:withCollisionActionContext(context, secondOffset)
        self.collisionContext_pGDInstruction = context
        self.collisionActionOffset_pGDInstruction = secondOffset
        return self
end
java_overload(GDInstruction, "withCollisionActionContext", 2, function(java_a1, java_a2) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and type(java_a2) == "number" end, "ArrayType:[ClassOrInterfaceType:GDGameLayer,INT:")


function GDInstruction:withCollisionTargets(node, context)
        self.targetCollision_pGDInstruction = node
        self.collisionContext_pGDInstruction = context
        return self
end
java_overload(GDInstruction, "withCollisionTargets", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) end, "INT:,ArrayType:[ClassOrInterfaceType:GDGameLayer")


function GDInstruction:withChoices(name, bounds)
        self.choiceName_pGDInstruction = name
        self.choiceBounds_pGDInstruction = bounds
        return self
end
java_overload(GDInstruction, "withChoices", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and (java_a2.jt == nil or java_a2.jt == "I") and (java_a2[1] == nil or math.type(java_a2[1]) == "integer"))) end, "ClassOrInterfaceType:String,ArrayType:[INT:")


function GDInstruction:withDrawingStyle()
        self.drawingStyle_pGDInstruction = true
        return self
end
java_overload(GDInstruction, "withDrawingStyle", 0, nil, "")


function GDInstruction:withSelectionBox(binding, color)
        self.selectionBoxes_pGDInstruction = {binding}
        self.boxColor_pGDInstruction = color
        return self
end
java_overload(GDInstruction, "withSelectionBox", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDExtensionObjectList")) and type(java_a2) == "number" end, "ClassOrInterfaceType:GDExtensionObjectList,INT:")


-- throws Exception
function GDInstruction:gridCell()
        local snap = (self.type_pGDInstruction == "TileMapTools::SnapOnTile")
        local remove = (self.type_pGDInstruction == "TileMapTools::RemoveTileAtObject")
        local cursorIndex = (function() if snap or remove then return 1 else return 3 end end)()
        self:collect(self:p(cursorIndex), self.selection)
        local maps = ArrayList.new()
        self:collect(self:p(cursorIndex + 1), maps)
        if maps:isEmpty() or self.selection:isEmpty() then
            return false
        end
        local map = maps:get(0)
        local cursor = self:sourceLayer(self.selection)
        local cell = map.grid:at(map, cursor)
        if snap then
            map.grid:snap(map, cursor, cell)
        elseif remove then
            map.grid:set(map, cell, -(1))
        elseif (self.type_pGDInstruction == "TileMapTools::TileIdAtObject") then
            return not rawequal(self.inverted_pGDInstruction, (cell >= 0 and self:matches(map.grid:id(cell), 1)))
        else
            map.grid:set(map, cell, java_int(self:adjusted(map.grid:id(cell), 1)))
        end
        return true
end
java_overload(GDInstruction, "gridCell", 0, nil, "")


function GDInstruction:withMotionSetting(initial)
        initial = initial + 0.0
        self.initialMotionSetting_pGDInstruction = initial
        return self
end
java_overload(GDInstruction, "withMotionSetting", 1, function(java_a1) return true and type(java_a1) == "number" end, "DOUBLE:")


function GDInstruction:withRoomView()
        self.roomView_pGDInstruction = true
        return self
end
java_overload(GDInstruction, "withRoomView", 0, nil, "")


function GDInstruction:withFloodTiles(tiles)
        self.floodTiles_pGDInstruction = {tiles}
        return self
end
java_overload(GDInstruction, "withFloodTiles", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDExtensionObjectList")) end, "ClassOrInterfaceType:GDExtensionObjectList")


function GDInstruction:withBubbleText(binding, initial)
        local count = (self.bubbleText_pGDInstruction.n or #self.bubbleText_pGDInstruction)
        local labels = java_new_array(nil, (((count + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        local initialValues = java_new_array(nil, (((count + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        table.move(self.bubbleText_pGDInstruction, (0) + 1, (0) + (count), (0) + 1, labels)
        table.move(self.bubbleInitial_pGDInstruction, (0) + 1, (0) + (count), (0) + 1, initialValues)
        labels[count + 1] = binding
        initialValues[count + 1] = initial
        self.bubbleText_pGDInstruction = labels
        self.bubbleInitial_pGDInstruction = initialValues
        return self
end
java_overload(GDInstruction, "withBubbleText", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDExtensionObjectList")) and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:GDExtensionObjectList,ClassOrInterfaceType:String")


function GDInstruction:withBubbleColor(background, tag)
        self.bubble_pGDInstruction = GDChatBubble.new(background, tag)
        return self
end
java_overload(GDInstruction, "withBubbleColor", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String")


-- throws Exception
function GDInstruction:bubbleString(index)
        if index >= (self.bubbleText_pGDInstruction.n or #self.bubbleText_pGDInstruction) then
            return ""
        end
        local label = self.bubbleText_pGDInstruction[index + 1]
        if rawequal(label.instances:size(), 0) then
            local layer = label:create(self.state, 0, 0, self:s(5))
            layer:setText(self.bubbleInitial_pGDInstruction[index + 1])
        end
        local layer = label.instances:get(0)
        if rawequal(index, 0) then
            layer.chatBubble = self.bubble_pGDInstruction
        else
            self.bubble_pGDInstruction:nameLayer(layer)
            layer.gdObject:setX((((-(layer.gdObject.width) - 32) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            layer:updatePosition()
        end
        return layer:Text()
end
java_overload(GDInstruction, "bubbleString", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GDInstruction:withSatellite(binding)
        self.creationBindings_pGDInstruction:add(binding)
        return self
end
java_overload(GDInstruction, "withSatellite", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDExtensionObjectList")) end, "ClassOrInterfaceType:GDExtensionObjectList")


function GDInstruction:withOrbit(quantity, speed, radiusX, radiusY, spin, offset, depth, fillGap)
        quantity = quantity + 0.0
        speed = speed + 0.0
        radiusX = radiusX + 0.0
        radiusY = radiusY + 0.0
        spin = spin + 0.0
        offset = offset + 0.0
        depth = depth + 0.0
        local defaults = GDInstructionState.Orbit.new()
        defaults.quantity = quantity
        defaults.speed = speed
        defaults.radiusX = radiusX
        defaults.radiusY = radiusY
        defaults.spin = spin
        defaults.angle = offset
        defaults.depth = java_int(depth)
        defaults.fillGap = fillGap
        self.orbitDefaults_pGDInstruction = defaults
        return self
end
java_overload(GDInstruction, "withOrbit", 8, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7, java_a8) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" and type(java_a6) == "number" and type(java_a7) == "number" and type(java_a8) == "boolean" end, "DOUBLE:,DOUBLE:,DOUBLE:,DOUBLE:,DOUBLE:,DOUBLE:,DOUBLE:,BOOLEAN:")


-- throws Exception
function GDInstruction:orbit(layer)
        if not (self.state.orbits:containsKey(layer)) then
            self.state.orbits:put(layer, HashMap.new())
        end
        local behaviors = self.state.orbits:get(layer)
        local name = self:p(1)
        if not (behaviors:containsKey(name)) then
            local defaults = self.orbitDefaults_pGDInstruction
            local initial = GDInstructionState.Orbit.new()
            initial.quantity = defaults.quantity
            initial.speed = defaults.speed
            initial.radiusX = defaults.radiusX
            initial.radiusY = defaults.radiusY
            initial.spin = defaults.spin
            initial.angle = defaults.angle
            initial.depth = defaults.depth
            initial.fillGap = defaults.fillGap
            behaviors:put(name, initial)
        end
        local orbit = behaviors:get(name)
        do
            local switch_value = string.sub(self.type_pGDInstruction, (self.type_pGDInstruction:lastIndexOf("::") + 2) + 1)
            if switch_value == "SetRadiusX" then
                orbit.radiusX = self:adjusted(orbit.radiusX, 2)
                
            elseif switch_value == "SetRadiusY" then
                orbit.radiusY = self:adjusted(orbit.radiusY, 2)
                
            elseif switch_value == "SetQuantity" then
                orbit.quantity = self:adjusted(orbit.quantity, 2)
                
            elseif switch_value == "SetOrbitAngularSpeed" then
                orbit.speed = self:adjusted(orbit.speed, 2)
                
            elseif switch_value == "SetSpiningSpeed" then
                orbit.spin = self:adjusted(orbit.spin, 2)
                
            elseif switch_value == "AnimateOrbitingObjects" then
                if not (self.creationBindings_pGDInstruction:isEmpty()) then
                    orbit:animate(self.state, layer, self.creationBindings_pGDInstruction:get(0), self.util:TimeDelta())
                end
                
            else
                error(require("java.lang.IllegalArgumentException").new(self.type_pGDInstruction), 0)
            end
            ::switch_N78095::
        end
end
java_overload(GDInstruction, "orbit", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer")


function GDInstruction:withJoystick(binding)
        self.creationBindings_pGDInstruction:add(binding)
        return self
end
java_overload(GDInstruction, "withJoystick", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDExtensionObjectList")) end, "ClassOrInterfaceType:GDExtensionObjectList")


function GDInstruction:withPoint(x, y)
        self.pointOffsetX = x
        self.pointOffsetY = y
        return self
end
java_overload(GDInstruction, "withPoint", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GDInstruction:withInstanceFilters(outputNode, inputs)
        if outputNode >= 0 then
            self.resultNode_pGDInstruction = outputNode
        end
        if rawequal((self.instanceFilters.n or #self.instanceFilters), 0) then
            self.instanceFilters = inputs
        elseif (inputs.n or #inputs) > 0 then
            local combined = java_typed_array("I", java_new_array(0, ((((self.instanceFilters.n or #self.instanceFilters) + (inputs.n or #inputs)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
            table.move(self.instanceFilters, (0) + 1, (0) + ((self.instanceFilters.n or #self.instanceFilters)), (0) + 1, combined)
            table.move(inputs, (0) + 1, (0) + ((inputs.n or #inputs)), ((self.instanceFilters.n or #self.instanceFilters)) + 1, combined)
            self.instanceFilters = combined
        end
        return self
end
java_overload(GDInstruction, "withInstanceFilters", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and (java_a2.jt == nil or java_a2.jt == "I") and (java_a2[1] == nil or math.type(java_a2[1]) == "integer"))) end, "INT:,ArrayType:[INT:")


function GDInstruction:withPositionFilter(target, horizontal, op, threshold, inverted)
        self:addPositionFilter(target, horizontal, op, threshold, inverted)
        return self
end
java_overload(GDInstruction, "withPositionFilter", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or type(java_a1) == "string") and type(java_a2) == "boolean" and (java_a3 == nil or type(java_a3) == "string") and (java_a4 == nil or type(java_a4) == "string") and type(java_a5) == "boolean" end, "ClassOrInterfaceType:String,BOOLEAN:,ClassOrInterfaceType:String,ClassOrInterfaceType:String,BOOLEAN:")


function GDInstruction:parameterCount()
        return (self.parameters_f_pGDInstruction.n or #self.parameters_f_pGDInstruction)
end
java_overload(GDInstruction, "parameterCount", 0, nil, "")


function GDInstruction:p(index)
        local value = (function() if index < (self.parameters_f_pGDInstruction.n or #self.parameters_f_pGDInstruction) then return self.parameters_f_pGDInstruction[index + 1] else return "" end end)()
        if (#value == 0) and index < (self.behaviorDefaults_pGDInstruction.n or #self.behaviorDefaults_pGDInstruction) then
            return self.behaviorDefaults_pGDInstruction[index + 1]
        end
        return value
end
java_overload(GDInstruction, "p", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


-- throws Exception
function GDInstruction:n(index)
        return self:number(self:p(index))
end
java_overload(GDInstruction, "n", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


-- throws Exception
function GDInstruction:s(index)
        local expression = self:p(index)
        if ((string.sub(expression, 1, #"ObjectVarToJSON(") == "ObjectVarToJSON(") or (string.sub(expression, 1, #"this.gdUtil.ObjectVarToJSON(") == "this.gdUtil.ObjectVarToJSON(")) and (")" == "" or string.sub(expression, -#")") == ")") then
            local comma = ((string.find(expression, ",", 1, true) or 0) - 1)
            if comma > 0 then
                local source = self:structurePath(string.sub(expression, (((string.find(expression, "(", 1, true) or 0) - 1) + 1) + 1, comma))
                local path = self:structurePath(string.sub(expression, ((((comma + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, #expression - 1))
                local layers = ArrayList.new()
                self:collect(source, layers)
                if layers:isEmpty() then
                    return ""
                end
                local anyType = self:sourceLayer(layers).gdObject
                if not (self.variables:has(anyType, path)) then
                    return ""
                end
                local wrapper = JSONArray.new()
                wrapper:put(self:storageJson(self.variables:get(anyType, path)))
                local encoded = require("allbinary_java").to_string(wrapper)
                return string.sub(encoded, (1) + 1, #encoded - 1)
            end
        end
        if ((string.sub(expression, 1, #"GlobalVarToJSON(") == "GlobalVarToJSON(") or (string.sub(expression, 1, #"this.gdUtil.GlobalVarToJSON(") == "this.gdUtil.GlobalVarToJSON(")) and (")" == "" or string.sub(expression, -#")") == ")") then
            local path = self:structurePath(string.sub(expression, (((string.find(expression, "(", 1, true) or 0) - 1) + 1) + 1, #expression - 1))
            return (function() if self.variables:has(self.game, path) then return GDInstructionOperands.stringValue(self:storageJson(self.variables:get(self.game, path))) else return "" end end)()
        end
        return self:text(expression)
end
java_overload(GDInstruction, "s", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


-- throws Exception
function GDInstruction:executeAwaited(continuation)
        self.state:request(self:s(0), self:s(1), self:s(2), self:s(3), self:p(4), self:p(5), continuation)
        return true
end
java_overload(GDInstruction, "executeAwaited", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDNode")


-- throws Exception
function GDInstruction:execute_j0()
        return self:execute(-(1), GDInstruction.NO_PICK)
end


-- throws Exception
function GDInstruction:executeIndex(index)
        return self:execute(index, GDInstruction.NO_PICK)
end
java_overload(GDInstruction, "executeIndex", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


-- throws Exception
function GDInstruction:executePicked(picked)
        return self:execute(-(1), picked)
end
java_overload(GDInstruction, "executePicked", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:executeLinkSource(picked, slot)
        if slot < 0 or slot >= (picked.n or #picked) or rawequal(picked[slot + 1], nil) or picked[slot + 1]:isDestroyed() then
            return false
        end
        return self:execute(-(1), {picked[slot + 1]})
end
java_overload(GDInstruction, "executeLinkSource", 2, function(java_a1, java_a2) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and type(java_a2) == "number" end, "ArrayType:[ClassOrInterfaceType:GDGameLayer,INT:")


-- throws Exception
function GDInstruction:linkCreated(created, source)
        if rawequal(created, nil) or rawequal(source, nil) or created:isDestroyed() or source:isDestroyed() then
            return false
        end
        GDInstruction.link(created, source)
        return true
end
java_overload(GDInstruction, "linkCreated", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and (java_a2 == nil or java_is(java_a2, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer,ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:scaleCreatedText(created)
        self.context = GDInstruction.NO_PICK
        self.selection:clear()
        for java_i_N82630, layer in require("allbinary_java").each(created) do
            if not rawequal(layer, nil) and not (layer:isDestroyed()) then
                self.selection:add(layer)
            end
        end
        do
            self.selected = 0
            while self.selected < self.selection:size() do
            self:change(self.selection:get(self.selected))
            self.selected = (((self.selected + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return not (self.selection:isEmpty())
end
java_overload(GDInstruction, "scaleCreatedText", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:executeExtension(names, objects, ints, longs, floats)
        self.arguments:clear()
        local first = (function() if (names.n or #names) > 0 and names[1]:isEmpty() then return 1 else return 0 end end)()
        if (self.type_pGDInstruction == "BuiltinAsync::ResolveAsyncEventsFunction") then
            if rawequal(first, 1) and not rawequal(objects, nil) and (objects.n or #objects) > 0 and java_instanceof(objects[1], require("java.lang.Runnable")) then
                ;(objects[1]):run()
            end
            return true
        end
        for i = first, (names.n or #names) - 1 do
            if not rawequal(objects, nil) and i < (objects.n or #objects) and not rawequal(objects[i + 1], nil) then
                local argument = objects[i + 1]
                if (self.type_pGDInstruction == "CopyArgumentToVariable2") and require("allbinary_java").get_class(argument):isArray() then
                    local length = Array.getLength(argument)
                    local copy = Array.newInstance(require("allbinary_java").get_class(argument):getComponentType(), length)
                    table.move(argument, (0) + 1, (0) + (length), (0) + 1, copy)
                    self.arguments:put(names[i + 1], copy)
                else
                    self.arguments:put(names[i + 1], argument)
                end
            elseif not rawequal(ints, nil) and i < (ints.n or #ints) then
                self.arguments:put(names[i + 1], ints[i + 1])
            elseif not rawequal(floats, nil) and i < (floats.n or #floats) then
                self.arguments:put(names[i + 1], floats[i + 1])
            elseif not rawequal(longs, nil) and i < (longs.n or #longs) then
                self.arguments:put(names[i + 1], longs[i + 1])
            end
        end
        return self:execute()
end
java_overload(GDInstruction, "executeExtension", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "string"))) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or true))) and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and (java_a3.jt == nil or java_a3.jt == "I") and (java_a3[1] == nil or math.type(java_a3[1]) == "integer"))) and (java_a4 == nil or (type(java_a4) == "table" and getmetatable(java_a4) == nil and (java_a4.jt == nil or java_a4.jt == "J") and (java_a4[1] == nil or math.type(java_a4[1]) == "integer"))) and (java_a5 == nil or (type(java_a5) == "table" and getmetatable(java_a5) == nil and (java_a5.jt == nil or java_a5.jt == "F") and (java_a5[1] == nil or type(java_a5[1]) == "number"))) end, "ArrayType:[ClassOrInterfaceType:String,ArrayType:[ClassOrInterfaceType:Any,ArrayType:[INT:,ArrayType:[LONG:,ArrayType:[FLOAT:")


-- throws Exception
function GDInstruction:storagePicked(client, layers)
        self.context = layers
        local try_ok, try_error, try_value = pcall(function()
            do return "__jreturn", self:storage(client) end
        end)
        do -- finally
            self.context = GDInstruction.NO_PICK
        end
        if not try_ok then error(try_error, 0) end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDInstruction, "storagePicked", 2, function(java_a1, java_a2) return true and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) end, "ClassOrInterfaceType:Any,ArrayType:[ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:storageExists(client)
        return self:storagePicked(client, GDInstruction.NO_PICK)
end
java_overload(GDInstruction, "storageExists", 1, nil, "ClassOrInterfaceType:Any")


function GDInstruction:withSavedVariable(name, global)
        if rawequal(self.saveBindings_pGDInstruction, GDInstruction.NO_SAVE_BINDINGS) then
            self.saveBindings_pGDInstruction = GDSceneSave.Definition.new()
        end
        self.saveBindings_pGDInstruction:variable(name, global)
        return self
end
java_overload(GDInstruction, "withSavedVariable", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and type(java_a2) == "boolean" end, "ClassOrInterfaceType:String,BOOLEAN:")


function GDInstruction:withSavedSprite(name, factory, standard, profiles)
        if rawequal(self.saveBindings_pGDInstruction, GDInstruction.NO_SAVE_BINDINGS) then
            self.saveBindings_pGDInstruction = GDSceneSave.Definition.new()
        end
        self.saveBindings_pGDInstruction:anyType(name, factory, standard, profiles)
        return self
end
java_overload(GDInstruction, "withSavedSprite", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or java_is(java_a2, "GDExtensionObjectList")) and type(java_a3) == "boolean" and (java_a4 == nil or type(java_a4) == "string") end, "ClassOrInterfaceType:String,ClassOrInterfaceType:GDExtensionObjectList,BOOLEAN:,ClassOrInterfaceType:String")


-- throws Exception
function GDInstruction:storage(client)
        if (("SaveState::CreateGameSaveStateInStorage") == self.type_pGDInstruction) or (("SaveState::RestoreGameSaveStateFromStorage") == self.type_pGDInstruction) then
            self.state.saves:run(self.state, self.scene, self.game, self.saveBindings_pGDInstruction, self:s(1), self:s(2), (("SaveState::CreateGameSaveStateInStorage") == self.type_pGDInstruction), client)
            return true
        end
        if (("DeleteFichier") == self.type_pGDInstruction) then
            self.state:deleteStorage(self:s(0), client)
            return true
        end
        local cache = (self.type_pGDInstruction == "LoadFile")
        local record = self.state:load(self:s(0), client, cache)
        if (("GroupExists") == self.type_pGDInstruction) then
            local current = record
            local key = self:s(1)
            while not (current:has(key)) do
                local split = ((string.find(key, "/", 1, true) or 0) - 1)
                if split < 0 then
                    return false
                end
                local group = string.sub(key, (0) + 1, split)
                if not (current:has(group)) or not (java_instanceof(current:get(group), JSONObject)) then
                    return false
                end
                current = current:getJSONObject(group)
                key = string.sub(key, ((((split + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)
            end
            return true
        end
        if (("EcrireFichierExp") == self.type_pGDInstruction) then
            self.state:storeValue(self:s(0), record, self:s(1), self:n(2), client)
            return true
        end
        if (("EcrireFichierTxt") == self.type_pGDInstruction) then
            local text = self:p(2)
            local serialized = nil
            if ((string.sub(text, 1, #"ToJSON(") == "ToJSON(") or (string.sub(text, 1, #"this.gdUtil.ToJSON(") == "this.gdUtil.ToJSON(")) and (")" == "" or string.sub(text, -#")") == ")") then
                local path = self:structurePath(string.sub(text, (((string.find(text, "(", 1, true) or 0) - 1) + 1) + 1, #text - 1))
                serialized = require("allbinary_java").to_string(self:storageJson(self.variables:get(self:owner(path), path)))
            else
                serialized = self:s(2)
            end
            self.state:storeValue(self:s(0), record, self:s(1), serialized, client)
            return true
        end
        return cache or self:readNumber(record, self:s(1))
end
java_overload(GDInstruction, "storage", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AbeClientInformationInterface")) end, "ClassOrInterfaceType:AbeClientInformationInterface")


-- throws Exception
function GDInstruction:storageJson(value)
        if rawequal(value, nil) then
            return 0
        end
        if java_instanceof(value, Map) then
            local fields = JSONObject.new()
            for java_i_N87357, entry in require("allbinary_java").each((value):entrySet()) do
                fields:put(require("allbinary_java").to_string(entry:getKey()), self:storageJson(entry:getValue()))
            end
            return fields
        end
        if require("allbinary_java").get_class(value):isArray() then
            local items = JSONArray.new()
            for index = 0, Array.getLength(value) - 1 do
                items:put(self:storageJson(Array.get(value, index)))
            end
            return items
        end
        if java_instanceof(value, GDStructure) then
            local fields = JSONObject.new()
            for java_i_N87880, field in require("allbinary_java").each(require("allbinary_java").get_class(value):getDeclaredFields()) do
                do
                local key = field:getName()
                if not (Modifier.isPublic(field:getModifiers())) or Modifier.isStatic(field:getModifiers()) or field:isSynthetic() or (("Index" == "" or string.sub(key, -#"Index") == "Index") and self.variables:has(value, string.sub(key, (0) + 1, #key - 5))) then
                    goto continue_N87880
                end
                if not (("JSONObject" == "" or string.sub(key, -#"JSONObject") == "JSONObject")) and not (("JSONArray" == "" or string.sub(key, -#"JSONArray") == "JSONArray")) then
                    fields:put(key, self:storageJson(field:get(value)))
                end
                end
                ::continue_N87880::
            end
            for java_i_N88369, member in require("allbinary_java").each(self.variables:structureKeys(value, java_new_array(nil, 0))) do
                if not (fields:has(member)) then
                    fields:put(member, self:storageJson(self.variables:get(value, member)))
                end
            end
            return fields
        end
        return value
end
java_overload(GDInstruction, "storageJson", 1, nil, "ClassOrInterfaceType:Any")


-- throws Exception
function GDInstruction:readNumber(record, path)
        local current = record
        local key = path
        while not (current:has(key)) do
            local slash = ((string.find(key, "/", 1, true) or 0) - 1)
            if slash < 0 then
                return false
            end
            local segment = string.sub(key, (0) + 1, slash)
            if not (current:has(segment)) or not (java_instanceof(current:get(segment), JSONObject)) then
                return false
            end
            current = current:getJSONObject(segment)
            key = string.sub(key, ((((slash + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)
        end
        if java_instanceof(current:get(key), JSONObject) then
            current = current:getJSONObject(key)
            key = "value"
            if not (current:has(key)) then
                return false
            end
        end
        local value = current:get(key)
        if (("ReadStringFromStorage") == self.type_pGDInstruction) or (("LireFichierTxt") == self.type_pGDInstruction) then
            self.variables:set(self:owner(self:p(3)), self:p(3), value)
            return true
        end
        if not ((type(value) == "number")) and not ((type(value) == "string")) then
            return false
        end
        local number = 0.0
        local try_ok, try_error, try_value = pcall(function()
            number = require("java.lang.Double").parseDouble(value)
        end)
        if not try_ok then
            try_error = require("allbinary_java").throwable(try_error)
            if require("allbinary_java").catches(try_error, "NumberFormatException") then
                try_ok = true
                local invalid = try_error
            return false
            end
        end
        if not try_ok then error(try_error, 0) end
        if (number ~= number) or (math.abs(number) == math.huge) then
            return false
        end
        self.variables:set(self.scene, self:p(3), number)
        return true
end
java_overload(GDInstruction, "readNumber", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "JSONObject")) and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:JSONObject,ClassOrInterfaceType:String")


function GDInstruction.copyValue(source)
        if java_instanceof(source, Map) then
            local result = HashMap.new()
            local values = source
            for java_i_N90169, key in require("allbinary_java").each(values:keySet()) do
                result:put(key, GDInstruction.copyValue(values:get(key)))
            end
            return result
        end
        if java_instanceof(source, ArrayList) then
            local copy = ArrayList.new()
            for java_i_N90413, child in require("allbinary_java").each(source) do
                copy:add(GDInstruction.copyValue(child))
            end
            return copy
        end
        if require("allbinary_java").get_class(source):isArray() then
            local length = Array.getLength(source)
            local component = require("allbinary_java").get_class(source):getComponentType()
            local copy = Array.newInstance(component, length)
            if component:isPrimitive() then
                table.move(source, (0) + 1, (0) + (length), (0) + 1, copy)
            else
                for i = 0, length - 1 do
                    local child = Array.get(source, i)
                    if not rawequal(child, nil) then
                        Array.set(copy, i, GDInstruction.copyValue(child))
                    end
                end
            end
            return copy
        end
        return source
end


-- throws Exception
function GDInstruction:copyToArgument(argument, source)
        local target = self.arguments:get(GDInstructionOperands.unquote(argument))
        if rawequal(target, nil) then
            return false
        end
        local owner = (function() if (self.type_pGDInstruction == "CopyVariableToArgument") then return self.scene else return self:owner(source) end end)()
        if not (self.variables:has(owner, source)) then
            return false
        end
        local copy = GDInstruction.copyValue(self.variables:get(owner, source))
        if (type(target) == "string") then
            local path = target
            self.variables:set(self:owner(path), path, copy)
            return true
        end
        if java_instanceof(target, Map) and java_instanceof(copy, Map) then
            local destination = target
            destination:clear()
            destination:putAll(copy)
            return true
        end
        if java_instanceof(target, ArrayList) and java_instanceof(copy, ArrayList) then
            local destination = target
            destination:clear()
            destination:addAll(copy)
            return true
        end
        if rawequal(require("allbinary_java").get_class(target), require("allbinary_java").get_class(copy)) and require("allbinary_java").get_class(target):isArray() and rawequal(Array.getLength(target), Array.getLength(copy)) then
            table.move(copy, (0) + 1, (0) + (Array.getLength(copy)), (0) + 1, target)
            return true
        end
        return false
end
java_overload(GDInstruction, "copyToArgument", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String")


-- throws Exception
function GDInstruction:adjusted_j1(original)
        original = original + 0.0
        return self:adjusted(original, 2)
end


-- throws Exception
function GDInstruction:adjusted_j2(original, operator)
        original = original + 0.0
        local delta = self:n((((operator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        do
            local switch_value = self:p(operator)
            if switch_value == "+" then
                return original + delta
            elseif switch_value == "-" then
                return original - delta
            elseif switch_value == "*" then
                return original * delta
            elseif switch_value == "/" then
                return (function() if rawequal(delta, 0.0) then return original else return original / delta end end)()
            elseif switch_value == "=" then
                return delta
            else
                error(require("java.lang.IllegalArgumentException").new("Audio operator " .. require("allbinary_java").to_string(self:p(operator))), 0)
            end
            ::switch_N92631::
        end
end
function GDInstruction:adjusted(...)
    local count = select("#", ...)
    if count == 1 then return self:adjusted_j1(...) end
    if count == 2 then return self:adjusted_j2(...) end
    local parent = getmetatable(GDInstruction).__index
    if parent.adjusted then return parent.adjusted(self, ...) end
    error("No method adjusted takes " .. count .. " arguments")
end
GDInstruction.adjusted__jdispatcher = GDInstruction.adjusted


-- throws Exception
function GDInstruction:adjustAudioChannel()
        local index = java_int(self:n(1))
        local channel = ((function() if (("ModPlayingOffsetSoundChannel") == self.type_pGDInstruction) or (("SetSoundChannelPitch") == self.type_pGDInstruction) or (("SetSoundChannelVolume") == self.type_pGDInstruction) then return self.game.soundChannels else return self.game.musicChannels end end)()):get(index)
        if rawequal(channel, nil) then
            return false
        end
        if (("ModPitchMusicChannel") == self.type_pGDInstruction) or (("SetSoundChannelPitch") == self.type_pGDInstruction) then
            GDGlobals.applyPitch(channel.player, self:adjusted(GDGlobals.pitch(channel)))
        elseif (string.sub(self.type_pGDInstruction, 1, #"ModPlayingOffset") == "ModPlayingOffset") then
            local position = self:adjusted(channel.player:getMediaTime() / 1000000.0)
            channel.player:setMediaTime(java_long((java_fmax(0, position) * 1000000.0)))
        else
            local music = channel
            local volume = java_fmax(0, java_fmin(100, self:adjusted(music.volume + music.volumeFraction)))
            local rounded = (((java_round_l(volume)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if not rawequal(rounded, music.volume) then
                music:setVolume(rounded)
            end
            music.volume = rounded
            music.volumeFraction = volume - (rounded + 0.0)
        end
        return true
end
java_overload(GDInstruction, "adjustAudioChannel", 0, nil, "")


-- throws Exception
function GDInstruction:flag(current)
        return (function() if (("Toggle") == self:p(1)) then return not (current) else return (string.lower(tostring(self:p(1))) == "true") end end)()
end
java_overload(GDInstruction, "flag", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


-- throws Exception
function GDInstruction:toggle(owner, path)
        self.variables:set(owner, path, not (require("allbinary_java").equals(true, self.variables:get(owner, path))))
end
java_overload(GDInstruction, "toggle", 2, function(java_a1, java_a2) return true and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:Any,ClassOrInterfaceType:String")


-- throws Exception
function GDInstruction:matches(left, op)
        left = left + 0.0
        return GDInstructionOperands.compare(left, self:p(op), self:n((((op + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
end
java_overload(GDInstruction, "matches", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "DOUBLE:,INT:")


-- throws Exception
function GDInstruction:readStructure(destination, source)
        for java_i_N94613, key in require("allbinary_java").each(source:keysAsArray()) do
            do
            local child = key
            local value = source:get(child)
            if java_instanceof(value, JSONObject) and self.variables:has(destination, child) then
                local nested = self.variables:get(destination, child)
                if not ((type(nested) == "string")) and not ((type(nested) == "number")) and not ((type(nested) == "boolean")) then
                    self:readStructure(nested, value)
                    goto continue_N94613
                end
            end
            self.variables:set(destination, child, self:jsonValue(value))
            end
            ::continue_N94613::
        end
end
java_overload(GDInstruction, "readStructure", 2, function(java_a1, java_a2) return true and (java_a2 == nil or java_is(java_a2, "JSONObject")) end, "ClassOrInterfaceType:Any,ClassOrInterfaceType:JSONObject")


-- throws Exception
function GDInstruction:jsonValue(item)
        if rawequal(item, JSONObject.NULL) then
            return ""
        end
        if java_instanceof(item, JSONObject) then
            local structure = HashMap.new()
            self:readStructure(structure, item)
            return structure
        end
        if java_instanceof(item, JSONArray) then
            local array = item
            local values = java_new_array(nil, array:length())
            for i = 0, array:length() - 1 do
                values[i + 1] = self:jsonValue(array:get(i))
            end
            return values
        end
        return item
end
java_overload(GDInstruction, "jsonValue", 1, nil, "ClassOrInterfaceType:Any")


-- throws Exception
function GDInstruction:followGroup()
        self:collect(self:p(1), self.selection)
        if self.selection:isEmpty() then
            return false
        end
        local layerName = self.selection:get(0).gdObject.gdLayerName
        local left = (require("java.lang.Double").POSITIVE_INFINITY + 0.0)
        local top = (require("java.lang.Double").POSITIVE_INFINITY + 0.0)
        local right = (require("java.lang.Double").NEGATIVE_INFINITY + 0.0)
        local bottom = (require("java.lang.Double").NEGATIVE_INFINITY + 0.0)
        for java_i_N96159, layer in require("allbinary_java").each(self.selection) do
            do
            if layer:isDestroyed() then
                goto continue_N96159
            end
            local anyType = layer.gdObject
            left = java_fmin(left, GDInstructionOperands.property(anyType, "BoundingBoxLeft"))
            top = java_fmin(top, GDInstructionOperands.property(anyType, "BoundingBoxTop"))
            right = java_fmax(right, GDInstructionOperands.property(anyType, "BoundingBoxRight"))
            bottom = java_fmax(bottom, GDInstructionOperands.property(anyType, "BoundingBoxBottom"))
            end
            ::continue_N96159::
        end
        if not (require("java.lang.Double").isFinite(left)) then
            return false
        end
        local width = right - left + 2.0 * self:n(2)
        local height = bottom - top + 2.0 * self:n(3)
        local wrapper = (self.type_pGDInstruction == "FollowObjectsWithCamera::FollowObjectsWithCamera")
        local maximum = self:n((function() if wrapper then return 5 else return 4 end end)())
        local speed = self:n((function() if wrapper then return 8 else return 5 end end)())
        local ratio = (function() if speed > 0.0 then return speed else return 0.05 end end)()
        local screenWidth = self.util:SceneWindowWidth()
        local screenHeight = self.util:SceneWindowHeight()
        local targetZoom = java_fmin((function() if rawequal(maximum, 0.0) then return 1 else return maximum end end)(), java_fmin((screenWidth + 0.0) / java_fmax(1, width), (screenHeight + 0.0) / java_fmax(1, height)))
        self.variables:set(self.scene, "__FollowObjects.CameraWidth", width)
        self.variables:set(self.scene, "__FollowObjects.CameraHeight", height)
        self.variables:set(self.scene, "__FollowObjects.CameraZoom", targetZoom)
        self.state:easeView(layerName, (left + right - (screenWidth + 0.0)) / 2.0, (top + bottom - (screenHeight + 0.0)) / 2.0, targetZoom, ratio)
        return true
end
java_overload(GDInstruction, "followGroup", 0, nil, "")


-- throws Exception
function GDInstruction:copyView()
        local source = self:s(1)
        local destination = self:s(3)
        local left = (function() if self:copySetting(5) then return self.state:cameraLeft(source) else return self.state:cameraLeft(destination) end end)()
        local top = (function() if self:copySetting(6) then return self.state:cameraTop(source) else return self.state:cameraTop(destination) end end)()
        self.state:centerWorldView(destination, left, top)
        if self:copySetting(7) then
            self.state:setCameraZoom(destination, self.state:cameraZoom(source))
        end
        if self:copySetting(8) then
            self.state.cameraAngles:put(destination, self.state.cameraAngles:getOrDefault(source, 0.0))
        end
        return true
end
java_overload(GDInstruction, "copyView", 0, nil, "")


function GDInstruction:copySetting(index)
        local flag = self:p(index)
        return (#flag == 0) or (string.lower(("yes")) == string.lower(flag)) or (string.lower(("true")) == string.lower(flag)) or (string.lower(("oui")) == string.lower(flag))
end
java_overload(GDInstruction, "copySetting", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


-- throws Exception
function GDInstruction:travel(index, picked)
        self:collect(self:p(1), self.selection)
        if self.selection:isEmpty() then
            return false
        end
        do
            self.selected = 0
            while self.selected < self.selection:size() do
            do
            local actor = self.selection:get(self.selected)
            if index >= 0 and not rawequal(index, self.selected) then
                goto continue_N98601
            end
            if (picked.n or #picked) > 0 and not rawequal(actor, self:sourceLayerForTravel(picked)) then
                goto continue_N98601
            end
            if self.state.paths:speed(actor) > 0.0 or self.state.paths:found(actor) then
                goto continue_N98601
            end
            local minimum = java_int(math.abs(self:n(3)))
            local maximum = java_int(math.abs(self:n(4)))
            local distance = self.util:RandomInRange((function() if rawequal(minimum, 0) then return 100 else return minimum end end)(), (function() if rawequal(maximum, 0) then return 200 else return maximum end end)())
            local spread = java_int((180.0 * (1.0 - self:n(6))))
            local direction = math.rad(self:n(5) + (self.util:RandomInRange((((-(spread)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), spread) + 0.0))
            self.state.paths:destination(actor, (((actor:getXP() + (((java_round_l((distance + 0.0) * math.cos(direction))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((actor:getYP() + (((java_round_l((distance + 0.0) * math.sin(direction))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
            ::continue_N98601::
            self.selected = (((self.selected + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return true
end
java_overload(GDInstruction, "travel", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) end, "INT:,ArrayType:[ClassOrInterfaceType:GDGameLayer")


function GDInstruction:sourceLayerForTravel(picked)
        for java_i_N99779, layer in require("allbinary_java").each(picked) do
            if not rawequal(layer, nil) and self.selection:contains(layer) then
                return layer
            end
        end
        return self.selection:get(self.selected)
end
java_overload(GDInstruction, "sourceLayerForTravel", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")


function GDInstruction:withSceneCondition(node, count)
        self.behaviorExpressions_pGDInstruction:put(self.type_pGDInstruction, node)
        self.sceneConditionArguments_pGDInstruction = count
        return self
end
java_overload(GDInstruction, "withSceneCondition", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDNode")) and type(java_a2) == "number" end, "ClassOrInterfaceType:GDNode,INT:")


-- throws Exception
function GDInstruction:evaluateSceneCondition(index, picked)
        local node = self.behaviorExpressions_pGDInstruction:get(self.type_pGDInstruction)
        if rawequal(self.sceneConditionArguments_pGDInstruction, 0) then
            node:processExtensionParams(java_new_array(nil, 1), java_typed_array("I", java_new_array(0, 1)), java_typed_array("J", java_new_array(0, 1)), java_typed_array("F", java_new_array(0.0, 1)))
            return not rawequal(self.inverted_pGDInstruction, require("allbinary_java").equals(true, node:getReturnValue()))
        end
        self:collect(self:p(1), self.selection)
        for i = 0, self.selection:size() - 1 do
            do
            local layer = self.selection:get(i)
            if index >= 0 and not rawequal(index, i) then
                goto continue_N100504
            end
            if (picked.n or #picked) > 0 and not rawequal(self:sourceLayer(self.selection), layer) then
                goto continue_N100504
            end
            node:processExtensionParams({"", layer}, java_typed_array("I", java_new_array(0, 2)), java_typed_array("J", java_new_array(0, 2)), java_typed_array("F", java_new_array(0.0, 2)))
            if require("allbinary_java").equals(true, node:getReturnValue()) then
                return not (self.inverted_pGDInstruction)
            end
            end
            ::continue_N100504::
        end
        return self.inverted_pGDInstruction
end
java_overload(GDInstruction, "evaluateSceneCondition", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) end, "INT:,ArrayType:[ClassOrInterfaceType:GDGameLayer")


function GDInstruction:withSettingsClient(client)
        self.state.dialogs:bind(client)
        return self
end
java_overload(GDInstruction, "withSettingsClient", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AbeClientInformationInterface")) end, "ClassOrInterfaceType:AbeClientInformationInterface")


function GDInstruction:withFloatingLabel(distance, seconds)
        distance = distance + 0.0
        seconds = seconds + 0.0
        self.noticeDistance_pGDInstruction = distance
        self.noticeSeconds_pGDInstruction = seconds
        return self
end
java_overload(GDInstruction, "withFloatingLabel", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "DOUBLE:,DOUBLE:")


function GDInstruction:afterDirectoryCreation(result)
        self.directoryResult_pGDInstruction = result
        return self
end
java_overload(GDInstruction, "afterDirectoryCreation", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")


-- throws Exception
function GDInstruction:transition(start)
        self:collect(self:p(0), self.selection)
        local matched = false
        for java_i_N101581, layer in require("allbinary_java").each(self.selection) do
            do
            if layer:isDestroyed() then
                goto continue_N101581
            end
            if not (start) then
                matched = (function(a, b) return a or b end)(matched, (not rawequal((layer.transition.n or #layer.transition), 0) and layer.transition[1]:ended()))
            elseif rawequal((layer.transition.n or #layer.transition), 0) or layer.transition[1]:ended() then
                local color = self:s(2)
                layer.transition = {GDFlashTransition.new(self.state, (function() if color:isEmpty() then return 0 else return GDRichText.rgb(color) end end)(), self:n(3), self:s(4), self:s(5), (function() if (#self:p(6) == 0) then return 255 else return java_int(self:n(6)) end end)())}
                matched = true
            end
            end
            ::continue_N101581::
        end
        return not rawequal(self.inverted_pGDInstruction, matched)
end
java_overload(GDInstruction, "transition", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


-- throws Exception
function GDInstruction:dialogueBox()
        self:collect(self:p(0), self.selection)
        local operation = string.sub(self.type_pGDInstruction, (self.type_pGDInstruction:lastIndexOf("::") + 2) + 1)
        local frame = self.state:frameIndex()
        local matches = false
        for java_i_N102471, layer in require("allbinary_java").each(self.selection) do
            do
            local box = layer.dialogueBox
            if rawequal(box, GDDialogueBox.EMPTY) then
                goto continue_N102471
            end
            box:input(self.state, layer)
            do
                local switch_value = operation
                if switch_value == "IsOpen" then
                    matches = (function(a, b) return a or b end)(matches, (box:isOpen()))
                    goto continue_N102471
                elseif switch_value == "IsTyping" then
                    matches = (function(a, b) return a or b end)(matches, (box:typing()))
                    goto continue_N102471
                elseif switch_value == "IsWaitingForChoice" then
                    matches = (function(a, b) return a or b end)(matches, (box:waiting()))
                    goto continue_N102471
                elseif switch_value == "WasFinished" then
                    matches = (function(a, b) return a or b end)(matches, (box:finished(frame)))
                    goto continue_N102471
                elseif switch_value == "HasJustAdvanced" then
                    matches = (function(a, b) return a or b end)(matches, (box:advanced(frame)))
                    goto continue_N102471
                elseif switch_value == "WasTypedCharacter" then
                    matches = (function(a, b) return a or b end)(matches, (box:typed(frame)))
                    goto continue_N102471
                elseif switch_value == "WasChoicePicked" then
                    matches = (function(a, b) return a or b end)(matches, (box:chose(frame)))
                    goto continue_N102471
                elseif switch_value == "IsChoicePicked" then
                    matches = (function(a, b) return a or b end)(matches, (box:chose(frame) and (box:picked(frame) == self:s(1))))
                    goto continue_N102471
                elseif switch_value == "Open" then
                    box:open(self.state)
                    
                elseif switch_value == "Close" then
                    box:close(self.state)
                    
                elseif switch_value == "Clear" then
                    box:clear()
                    
                elseif switch_value == "SkipTyping" then
                    box:skip()
                    
                elseif switch_value == "Advance" then
                    box:advance(self.state)
                    
                elseif switch_value == "AddLine" or switch_value == "ShowLine" then
                    box:addLine(self.state, self:s(1), self:s(2), self:s(3), (operation == "ShowLine"))
                    
                elseif switch_value == "AddChoice" then
                    box:addChoice(self:s(1), self:s(2))
                    
                elseif switch_value == "SetTypingSpeed" then
                    box:setSpeed(self:n(1))
                    
                elseif switch_value == "SetShouldPauseGame" then
                    box:setPause(self.state, (string.lower(("yes")) == string.lower(self:p(1))) or (string.lower(tostring(self:p(1))) == "true"))
                    
                elseif switch_value == "SetShouldShowPortrait" then
                    box:setPortrait((string.lower(("yes")) == string.lower(self:p(1))) or (string.lower(tostring(self:p(1))) == "true"))
                    
                else
                    return false
                end
                ::switch_N102614::
            end
            matches = true
            end
            ::continue_N102471::
        end
        return not rawequal(self.inverted_pGDInstruction, matches)
end
java_overload(GDInstruction, "dialogueBox", 0, nil, "")


function GDInstruction:withGamepadTester(controls, width, height, sceneWidth, sceneHeight)
        self.testerControls_pGDInstruction = controls
        self.testerWidth_pGDInstruction = width
        self.testerHeight_pGDInstruction = height
        self.testerSceneWidth_pGDInstruction = sceneWidth
        self.testerSceneHeight_pGDInstruction = sceneHeight
        return self
end
java_overload(GDInstruction, "withGamepadTester", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" end, "ArrayType:[ArrayType:,INT:,INT:,INT:,INT:")


-- throws Exception
function GDInstruction:weaponHud()
        self:collect(self:p(0), self.selection)
        local operation = string.sub(self.type_pGDInstruction, (self.type_pGDInstruction:lastIndexOf("::") + 2) + 1)
        local matched = false
        for java_i_N104769, layer in require("allbinary_java").each(self.selection) do
            do
            local hud = layer.weaponHud
            if rawequal(hud, GDWeaponHud.EMPTY) then
                goto continue_N104769
            end
            do
                local switch_value = operation
                if switch_value == "WasWeaponChanged" then
                    matched = (function(a, b) return a or b end)(matched, (hud:changed(self.state, layer)))
                    goto continue_N104769
                elseif switch_value == "SetSlot" then
                    hud:setSlot(java_int(self:n(1)), self:s(3), java_int(self:n(5)), java_int(self:n(6)), java_int(self:n(7)), (("yes") == self:p(8)) or (string.lower(tostring(self:p(8))) == "true"))
                    
                elseif switch_value == "SelectSlot" then
                    hud:select(java_int(self:n(1)), self.state:frameIndex())
                    
                elseif switch_value == "SetAmmo" then
                    hud:ammo(java_int(self:n(1)), java_int(self:n(2)), java_int(self:n(3)))
                    
                elseif switch_value == "SetReloadTimeLeft" then
                    hud:reload(self:n(1), self:n(2))
                    
                elseif switch_value == "TriggerFireFlash" or switch_value == "TriggerEmptyFlash" then
                    hud:flash(require("java.lang.System").currentTimeMillis(), (operation == "TriggerEmptyFlash"))
                    
                else
                    return false
                end
                ::switch_N104870::
            end
            matched = true
            end
            ::continue_N104769::
        end
        return not rawequal(self.inverted_pGDInstruction, matched)
end
java_overload(GDInstruction, "weaponHud", 0, nil, "")


-- throws Exception
function GDInstruction:upgradePicker()
        self:collect(self:p(0), self.selection)
        local operation = string.sub(self.type_pGDInstruction, (self.type_pGDInstruction:lastIndexOf("::") + 2) + 1)
        local frame = self.state:frameIndex()
        local matches = false
        for java_i_N105938, layer in require("allbinary_java").each(self.selection) do
            do
            local picker = layer.upgradePicker
            if rawequal(picker, GDUpgradePicker.EMPTY) then
                goto continue_N105938
            end
            picker:input(self.state, layer)
            do
                local switch_value = operation
                if switch_value == "IsOpen" then
                    matches = (function(a, b) return a or b end)(matches, (picker:isOpen()))
                    goto continue_N105938
                elseif switch_value == "WasCardPicked" then
                    matches = (function(a, b) return a or b end)(matches, (picker:wasPicked(frame)))
                    goto continue_N105938
                elseif switch_value == "IsCardPicked" then
                    matches = (function(a, b) return a or b end)(matches, (picker:picked(frame, self:s(1))))
                    goto continue_N105938
                elseif switch_value == "WasRerolled" then
                    matches = (function(a, b) return a or b end)(matches, (picker:rerolled(frame)))
                    goto continue_N105938
                elseif switch_value == "Clear" then
                    picker:clear()
                    
                elseif switch_value == "AddCard" then
                    picker:add(self:s(1), self:s(2), self:s(3), self:s(4), self:s(5), self:s(6), self:s(7))
                    
                elseif switch_value == "SetTitle" then
                    picker.title = self:s(1)
                    
                elseif switch_value == "SetSubtitle" then
                    picker.subtitle = self:s(1)
                    
                elseif switch_value == "SetRerollText" then
                    picker.rerollText = self:s(1)
                    
                elseif switch_value == "SetRerollCount" then
                    picker.rerolls = math.max(0, java_int(self:n(1)))
                    
                elseif switch_value == "Open" then
                    picker:open(self.state)
                    
                elseif switch_value == "Close" then
                    picker:close(self.state)
                    
                else
                    return false
                end
                ::switch_N106081::
            end
            matches = true
            end
            ::continue_N105938::
        end
        return not rawequal(self.inverted_pGDInstruction, matches)
end
java_overload(GDInstruction, "upgradePicker", 0, nil, "")


-- throws Exception
function GDInstruction:inventory()
        self:collect(self:p(0), self.selection)
        local op = string.sub(self.type_pGDInstruction, (self.type_pGDInstruction:lastIndexOf("::") + 2) + 1)
        local matched = false
        for java_i_N107259, layer in require("allbinary_java").each(self.selection) do
            do
            local shop = layer.shop
            if rawequal(shop, GDShopDialog.EMPTY) then
                goto continue_N107259
            end
            shop:input(self.state, layer)
            do
                local switch_value = op
                local source
                local values
                local path
                local id
                local item
                if switch_value == "IsOpen" then
                    matched = (function(a, b) return a or b end)(matched, (layer:isVisible()))
                    goto continue_N107259
                elseif switch_value == "IsItemBought" then
                    matched = (function(a, b) return a or b end)(matched, (not ((#shop:bought() == 0))))
                    goto continue_N107259
                elseif switch_value == "WasItemBought" then
                    matched = (function(a, b) return a or b end)(matched, ((shop:bought() == self:s(1))))
                    goto continue_N107259
                elseif switch_value == "IsPurchaseFailed" then
                    matched = (function(a, b) return a or b end)(matched, (not ((#shop:failure() == 0))))
                    goto continue_N107259
                elseif switch_value == "WasClosed" then
                    matched = (function(a, b) return a or b end)(matched, (shop:closed(self.state:frameIndex())))
                    goto continue_N107259
                elseif switch_value == "IsItemLocked" then
                    matched = (function(a, b) return a or b end)(matched, (shop:known(self:s(1)) and shop:item(self:s(1)).locked))
                    goto continue_N107259
                elseif switch_value == "Open" then
                    shop:open(layer, self.state:frameIndex())
                    
                elseif switch_value == "Amount" then
                    matched = (function(a, b) return a or b end)(matched, (self:matches(shop:amount(), 1)))
                    goto continue_N107259
                elseif switch_value == "SetAmount" then
                    shop:amount(java_int(self:adjusted(shop:amount(), 1)))
                    
                elseif switch_value == "SetAmountInstantly" then
                    shop:amount(java_int(self:n(1)))
                    
                elseif switch_value == "SetMoney" then
                    shop:money(self:s(1), java_int(self:n(2)))
                    
                elseif switch_value == "AddItem" then
                    shop:add(self:s(1), self:s(2), self:s(3), java_int(self:n(4)), self:s(5), self:s(6))
                    
                elseif switch_value == "AddItemsFromVariable" then
                    source = self:p(1)
                    values = self.variables:get(self:owner(source), source)
                    do
                        local i = 0
                        while self.variables:has(values, require("java.lang.Integer").toString(i)) do
                        local row = self.variables:get(values, require("java.lang.Integer").toString(i))
                        shop:add(require("allbinary_java").to_string(self.variables:get(row, "Id")), require("allbinary_java").to_string(self.variables:get(row, "Title")), require("allbinary_java").to_string(self.variables:get(row, "Description")), java_int(self:numericVariable(row, "Price")), require("allbinary_java").to_string(self.variables:get(row, "Icon")), require("allbinary_java").to_string(self.variables:get(row, "Category")))
                        i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        end
                    end
                    
                elseif switch_value == "SaveToVariable" or switch_value == "LoadFromVariable" then
                    path = require("allbinary_java").to_string(self:p(1)) .. ".ShopInventory"
                    if (("SaveToVariable") == op) then
                        self.variables:set(self:owner(path), path, shop:save())
                    elseif self.variables:has(self:owner(path), path) then
                        shop:load(require("allbinary_java").to_string(self.variables:get(self:owner(path), path)))
                    end
                    
                else
                    id = self:s(1)
                    if not (shop:known(id)) then
                        goto continue_N107259
                    end
                    item = shop:item(id)
                    do
                        local switch_value = op
                        if switch_value == "SetItemMaxLevel" then
                            item.max = math.max(0, java_int(self:n(2)))
                            
                        elseif switch_value == "SetItemLevel" then
                            item.level = math.max(0, java_int(self:n(2)))
                            
                        elseif switch_value == "SetItemPriceMultiplier" then
                            item.multiplier = java_fmax(0, self:n(2))
                            
                        elseif switch_value == "SetItemCurrency" then
                            item.currency = self:s(2)
                            
                        elseif switch_value == "SetItemCanBeEquipped" then
                            item.equip = (("yes") == self:p(2)) or (string.lower(tostring(self:p(2))) == "true")
                            
                        elseif switch_value == "EquipItem" then
                            shop:equip(item)
                            
                        elseif switch_value == "LockItem" then
                            item.locked = (("yes") == self:p(2)) or (string.lower(tostring(self:p(2))) == "true")
                            item.lockReason = self:s(3)
                            
                        else
                            return false
                        end
                        ::switch_N109554::
                    end
                    
                end
                ::switch_N107402::
            end
            matched = true
            end
            ::continue_N107259::
        end
        return not rawequal(self.inverted_pGDInstruction, matched)
end
java_overload(GDInstruction, "inventory", 0, nil, "")


-- throws Exception
function GDInstruction:dialog()
        if (self.type_pGDInstruction == "SettingsDialog::IsToggleOn") then
            return not rawequal(self.inverted_pGDInstruction, (self.state.dialogs:number(self:s(1)) >= 0.5))
        end
        if (self.type_pGDInstruction == "SettingsDialog::ChoiceValue") then
            return not rawequal(self.inverted_pGDInstruction, GDInstructionOperands.compare(self.state.dialogs:label(self:s(3)):compareTo(self:s(2)), self:p(1), 0))
        end
        self:collect(self:p(0), self.selection)
        local operation = string.sub(self.type_pGDInstruction, (self.type_pGDInstruction:lastIndexOf("::") + 2) + 1)
        local matched = false
        for java_i_N110845, layer in require("allbinary_java").each(self.selection) do
            do
            local dialog = layer.dialog
            if rawequal(dialog, GDSettingsDialog.EMPTY) then
                goto continue_N110845
            end
            dialog:input(self.state, layer)
            do
                local switch_value = operation
                if switch_value == "AddSlider" then
                    dialog:slider(self.state, self:s(1), self:s(2), self:n(3), self:n(4), self:n(5), self:n(6), self:s(7), self:s(8))
                    
                elseif switch_value == "AddChoice" then
                    dialog:choice(self.state, self:s(1), self:s(2), self:s(3), java_int(self:n(4)), self:s(5))
                    
                elseif switch_value == "AddToggle" then
                    dialog:toggle(self.state, self:s(1), self:s(2), (string.lower(("yes")) == string.lower(self:p(3))) or (string.lower(tostring(self:p(3))) == "true"), self:s(4))
                    
                elseif switch_value == "SetDescription" then
                    dialog:describe(self:s(1), self:s(2))
                    
                elseif switch_value == "Open" then
                    dialog:open(self.state, layer)
                    
                elseif switch_value == "IsOpen" then
                    matched = (function(a, b) return a or b end)(matched, (layer:isVisible()))
                    goto continue_N110845
                elseif switch_value == "WasClosed" then
                    matched = (function(a, b) return a or b end)(matched, (dialog:wasClosed(self.state:frameIndex())))
                    goto continue_N110845
                elseif switch_value == "WasAnySettingChanged" then
                    matched = (function(a, b) return a or b end)(matched, (dialog:changed(self.state:frameIndex())))
                    goto continue_N110845
                elseif switch_value == "IsSelectionMoved" then
                    matched = (function(a, b) return a or b end)(matched, (dialog:moved(self.state:frameIndex())))
                    goto continue_N110845
                elseif switch_value == "IsButtonClicked" then
                    matched = (function(a, b) return a or b end)(matched, (dialog:clicked(self:s(1))))
                    goto continue_N110845
                else
                    return false
                end
                ::switch_N110988::
            end
            matched = true
            end
            ::continue_N110845::
        end
        return not rawequal(self.inverted_pGDInstruction, matched)
end
java_overload(GDInstruction, "dialog", 0, nil, "")


function GDInstruction:withAbsorptionSlots(source, target)
        self.absorptionSource_pGDInstruction = source
        self.absorptionTarget_pGDInstruction = target
        return self
end
java_overload(GDInstruction, "withAbsorptionSlots", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


-- throws Exception
function GDInstruction:execute_j2(index, picked)
        self.context = picked
        self.selection:clear()
        self.selected = 0
        if not ((#self.directoryResult_pGDInstruction == 0)) and not ((GDDirectories.OK == self.variables:get(self.scene, self.directoryResult_pGDInstruction))) then
            return false
        end
        if (self.type_pGDInstruction == "Absorbus::PlaceImage") or (self.type_pGDInstruction == "Absorbus::RemoveWithImage") or (self.type_pGDInstruction == "Absorbus::Absorb") or (self.type_pGDInstruction == "Absorbus::AreGoingNearer") then
            return not rawequal(self.inverted_pGDInstruction, GDAbsorbus.execute(self, self.type_pGDInstruction, picked, self.absorptionSource_pGDInstruction, self.absorptionTarget_pGDInstruction))
        end
        if (string.sub(self.type_pGDInstruction, 1, #"JointConnector::") == "JointConnector::") then
            return GDJointConnector.execute(self, self.type_pGDInstruction, picked, index)
        end
        if (self.type_pGDInstruction == "DungeonGenerator::GenerateDungeonRooms") or (self.type_pGDInstruction == "DungeonGenerator::GenerateDungeonCave") then
            return GDDungeonGenerator.generate(self, ("Cave" == "" or string.sub(self.type_pGDInstruction, -#"Cave") == "Cave"), self.namedObjects_pGDInstruction, self.dungeonImages_pGDInstruction)
        end
        if (self.type_pGDInstruction == "DungeonGenerator::IsRoomEntrance") then
            self:collect(self:p(1), self.selection)
            return not rawequal(self.inverted_pGDInstruction, (not (self.selection:isEmpty()) and not rawequal(self:numericVariable(self:sourceLayer(self.selection).gdObject, "__DungeonGenerator.IsRoomEntrance"), 0.0)))
        end
        if (string.sub(self.type_pGDInstruction, 1, #"DialogueTree::") == "DialogueTree::") then
            return not rawequal(self.inverted_pGDInstruction, self.state.dialogue:execute(self, string.sub(self.type_pGDInstruction, (#("DialogueTree::")) + 1), self.state:frameIndex()))
        end
        if (string.sub(self.type_pGDInstruction, 1, #"BoidsMovement::BoidsMovement::") == "BoidsMovement::BoidsMovement::") then
            local operation = string.sub(self.type_pGDInstruction, (self.type_pGDInstruction:lastIndexOf("::") + 2) + 1)
            if (("MoveToObject") == operation) then
                self:collect(self:p(2), self.selection)
                if self.selection:isEmpty() then
                    return false
                end
                local target = self.selection:get(0)
                self:collect(self:p(0), self.selection)
                local weight = self:n(3)
                for java_i_N114910, bird in require("allbinary_java").each(self.selection) do
                    self.state.flock:seek(bird, target, weight)
                end
            elseif (("MoveToPosition") == operation) then
                local x = self:n(2)
                local y = self:n(3)
                local weight = self:n(4)
                self:collect(self:p(0), self.selection)
                for java_i_N114544, bird in require("allbinary_java").each(self.selection) do
                    self.state.flock:seek(bird, x, y, weight)
                end
            elseif (("AvoidObject") == operation) then
                local radius = self:n(3)
                local weight = self:n(4)
                local obstacles = ArrayList.new()
                self:collect(self:p(2), obstacles)
                self:collect(self:p(0), self.selection)
                for java_i_N114106, bird in require("allbinary_java").each(self.selection) do
                    for java_i_N114114, obstacle in require("allbinary_java").each(obstacles) do
                        if not rawequal(bird, obstacle) then
                            self.state.flock:avoid(bird, obstacle.gdObject:CenterX(), obstacle.gdObject:CenterY(), radius, weight)
                        end
                    end
                end
            elseif (string.sub(operation, 1, #"Set") == "Set") then
                self:collect(self:p(0), self.selection)
                local key = string.sub(operation, (3) + 1)
                local value = self:n(2)
                for java_i_N113742, bird in require("allbinary_java").each(self.selection) do
                    self.state.flock:set(bird, key, value)
                end
            end
            return true
        end
        if (self.type_pGDInstruction == "GameOverDialog::GameOverDialog::SetScore") or (self.type_pGDInstruction == "GameOverDialog::GameOverDialog::IsRetryClicked") then
            self:collect(self:p(0), self.selection)
            local accepted = false
            for java_i_N115173, dialogLayer in require("allbinary_java").each(self.selection) do
                do
                local gameOver = dialogLayer.gameOverDialog
                if rawequal(gameOver, GDGameOverDialog.EMPTY) then
                    goto continue_N115173
                end
                if ("::SetScore" == "" or string.sub(self.type_pGDInstruction, -#"::SetScore") == "::SetScore") then
                    gameOver:setScore(java_int(self:n(1)))
                    accepted = true
                else
                    accepted = (function(a, b) return a or b end)(accepted, (gameOver:retryClicked(self.state, dialogLayer)))
                end
                end
                ::continue_N115173::
            end
            return not rawequal(self.inverted_pGDInstruction, accepted)
        end
        if self.state.quests.enabled and ((string.sub(self.type_pGDInstruction, 1, #"InventoryUI::") == "InventoryUI::") or (string.sub(self.type_pGDInstruction, 1, #"Objectives::") == "Objectives::") or (string.sub(self.type_pGDInstruction, 1, #"ObjectiveMarker::") == "ObjectiveMarker::") or (string.sub(self.type_pGDInstruction, 1, #"PauseMenu::PauseDialog::") == "PauseMenu::PauseDialog::") or (self.type_pGDInstruction == "Inventories::SetItemCount") or (self.type_pGDInstruction == "Inventories::SetIsItemEquipped") or (self.type_pGDInstruction == "Inventories::RemoveItem")) then
            return not rawequal(self.inverted_pGDInstruction, self.state.quests:process(self, self.type_pGDInstruction))
        end
        if (string.sub(self.type_pGDInstruction, 1, #"CharacterSelector::CharacterSelector::") == "CharacterSelector::CharacterSelector::") then
            self:collect(self:p(0), self.selection)
            local operation = string.sub(self.type_pGDInstruction, (self.type_pGDInstruction:lastIndexOf("::") + 2) + 1)
            local matched = false
            for java_i_N116040, layer in require("allbinary_java").each(self.selection) do
                if not rawequal(layer.characterSelector, GDCharacterSelector.EMPTY) then
                    matched = (function(a, b) return a or b end)(matched, (layer.characterSelector:process(self, layer, operation)))
                end
            end
            return not rawequal(self.inverted_pGDInstruction, matched)
        end
        if (string.sub(self.type_pGDInstruction, 1, #"WeaponHUD::WeaponHUD::") == "WeaponHUD::WeaponHUD::") then
            return self:weaponHud()
        end
        if (string.sub(self.type_pGDInstruction, 1, #"UpgradePicker::UpgradePicker::") == "UpgradePicker::UpgradePicker::") then
            return self:upgradePicker()
        end
        if (string.sub(self.type_pGDInstruction, 1, #"DialogueBox::DialogueBox::") == "DialogueBox::DialogueBox::") then
            return self:dialogueBox()
        end
        if (self.type_pGDInstruction == "FlashTransitionPainter::FlashTransitionPainter::PaintEffect") then
            return self:transition(true)
        end
        if (self.type_pGDInstruction == "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd") then
            return self:transition(false)
        end
        if (string.sub(self.type_pGDInstruction, 1, #"Shop::ShopDialog::") == "Shop::ShopDialog::") or (string.sub(self.type_pGDInstruction, 1, #"Shop::CurrencyCounter::") == "Shop::CurrencyCounter::") then
            return self:inventory()
        end
        if (self.type_pGDInstruction == "FloatingText::FloatingText::SetText") then
            self:collect(self:p(0), self.selection)
            if self.selection:isEmpty() then
                return false
            end
            local label = self.selection:get(self.selection:size() - 1)
            label.floatingLabel = self:s(2)
            self.state.tweens:start(label, "Notice", false, (label:getYP() + 0.0) - self.noticeDistance_pGDInstruction, "easeOutQuad", self.state:sceneTime(), java_long((1000.0 * self.noticeSeconds_pGDInstruction)), true)
            return true
        end
        if (string.sub(self.type_pGDInstruction, 1, #"SettingsDialog::") == "SettingsDialog::") or (string.sub(self.type_pGDInstruction, 1, #"PauseMenu::PauseDialog::") == "PauseMenu::PauseDialog::") then
            return self:dialog()
        end
        if (string.sub(self.type_pGDInstruction, 1, #"TitleMenu::TitleMenu::") == "TitleMenu::TitleMenu::") then
            local name = self:p(0)
            self:collect(name, self.selection)
            local check = ("::WasAnyButtonClicked" == "" or string.sub(self.type_pGDInstruction, -#"::WasAnyButtonClicked") == "::WasAnyButtonClicked")
            local clicked = false
            for java_i_N117278, layer in require("allbinary_java").each(self.selection) do
                do
                local menu = layer.titleMenu
                if rawequal(menu, GDTitleMenu.EMPTY) then
                    goto continue_N117278
                end
                if check and menu:input(self.state, layer) then
                    self.state.titleClicks:put(name, menu:clicked())
                    clicked = true
                elseif ("::SetButtonEnabled" == "" or string.sub(self.type_pGDInstruction, -#"::SetButtonEnabled") == "::SetButtonEnabled") then
                    menu:enable(self:s(1), (string.lower(("yes")) == string.lower(self:p(2))) or (string.lower(("true")) == string.lower(self:p(2))))
                elseif ("::ShowMenu" == "" or string.sub(self.type_pGDInstruction, -#"::ShowMenu") == "::ShowMenu") or ("::HideMenu" == "" or string.sub(self.type_pGDInstruction, -#"::HideMenu") == "::HideMenu") then
                    menu:show(layer, ("::ShowMenu" == "" or string.sub(self.type_pGDInstruction, -#"::ShowMenu") == "::ShowMenu"))
                end
                end
                ::continue_N117278::
            end
            if check and not (clicked) then
                self.state.titleClicks:remove(name)
            end
            return not (check) or not rawequal(self.inverted_pGDInstruction, clicked)
        end
        if (self.choiceBounds_pGDInstruction.n or #self.choiceBounds_pGDInstruction) > 0 then
            self:collect(self.choiceName_pGDInstruction, self.selection)
            for java_i_N118042, choice in require("allbinary_java").each(self.selection) do
                if self.state:choiceClicked(choice, self.choiceBounds_pGDInstruction) then
                    return not (self.inverted_pGDInstruction)
                end
            end
            return self.inverted_pGDInstruction
        end
        if (("RTSUnitSelection::IsSelected") == self.type_pGDInstruction) or (("RTSUnitSelection::IsPreSelected") == self.type_pGDInstruction) then
            self:collect(self:p(1), self.selection)
            local pending = ("::IsPreSelected" == "" or string.sub(self.type_pGDInstruction, -#"::IsPreSelected") == "::IsPreSelected")
            for java_i_N118352, unit in require("allbinary_java").each(picked) do
                if not rawequal(unit, nil) and self.selection:contains(unit) then
                    return not rawequal(self.inverted_pGDInstruction, self.state.unitSelection:contains(unit, pending))
                end
            end
            for i = 0, self.selection:size() - 1 do
                do
                local candidate = self.selection:get(i)
                if index >= 0 and not rawequal(i, index) then
                    goto continue_N118529
                end
                if not rawequal(self.inverted_pGDInstruction, self.state.unitSelection:contains(candidate, pending)) then
                    return true
                end
                end
                ::continue_N118529::
            end
            return false
        end
        if (self.type_pGDInstruction == "TileMapTools::TileIdAtObject") then
            return self:gridCell()
        end
        if self.sceneConditionArguments_pGDInstruction >= 0 then
            return self:evaluateSceneCondition(index, picked)
        end
        local name = self:p(0)
        do
            local switch_value = self.type_pGDInstruction
            local masks
            local painters
            local beforeFlag
            local sceneFlag
            local flagValue
            local actualFlag
            local owner
            local children
            local key
            local destination
            local globalFlag
            local activeFlag
            local playback
            local music
            local angleLayer
            local previousAngle
            local angleValue
            local channel
            local soundIndex
            local stringField
            local stringOwner
            local currentText
            local serialized
            local parsed
            local destinationPath
            local destinationOwner
            local globalTextPath
            local fieldDot
            local rootField
            local textPath
            local textPrefix
            local numericPath
            local next
            local accumulate
            local stored
            local prior
            local result
            local previous
            local operand
            local horizontal
            local touchScreenFactory
            local matchRequired
            local visibleOnly
            local joystickPressed
            local item
            local itemCount
            local destinationsForDistance
            local distanceLimit
            local sources
            local linked
            local foundLink
            local linkedPartners
            local partners
            local sign
            local scale
            local layerScale
            if switch_value == "ObjectSlicer::SliceObjectIntoPieces" then
                return self:sliceObjects(picked)
            elseif switch_value == "CreateByName" then
                do
                    local requested = self:s(2)
                    if not (self.namedObjects_pGDInstruction:containsKey(requested)) then
                        return false
                    end
                    local created = self.namedObjects_pGDInstruction:get(requested):create(self.state, java_int(self:n(3)), java_int(self:n(4)), self:s(5))
                    self:pick(picked, created)
                    return true
                end
            elseif switch_value == "TileMapTools::SnapOnTile" or switch_value == "TileMapTools::SetTileIdAtObject" or switch_value == "TileMapTools::RemoveTileAtObject" then
                return self:gridCell()
            elseif switch_value == "RTSUnitSelection::RTSUnitSelection" then
                do
                    if rawequal((self.selectionBoxes_pGDInstruction.n or #self.selectionBoxes_pGDInstruction), 0) then
                        return false
                    end
                    local boxes = self.selectionBoxes_pGDInstruction[1]
                    if rawequal(boxes.instances:size(), 0) then
                        boxes:create(self.state, 0, 0, self:s(3))
                    end
                    local painter = boxes.instances:get(0)
                    painter.gdObject.zOrder = java_int(self:n(4))
                    painter:setPosition(painter:getXP(), painter:getYP(), painter.gdObject.zOrder)
                    self.state:updateDepth(painter)
                    self:collect(self:p(1), self.selection)
                    self.state.unitSelection:update(self.state, self.selection, painter, self.util:MouseX(), self.util:MouseY(), self:p(7), self:p(5), self:p(6), self.boxColor_pGDInstruction)
                    return true
                end
            elseif switch_value == "RoomBasedCameraMovement::ActiveRoomChanged" then
                return not rawequal(self.inverted_pGDInstruction, self.state.roomCamera.changed)
            elseif switch_value == "RoomBasedCameraMovement::IsCameraMoving" then
                return not rawequal(self.inverted_pGDInstruction, self.state.roomCamera.moving)
            elseif switch_value == "RoomBasedCameraMovement::IsCameraZooming" then
                return not rawequal(self.inverted_pGDInstruction, self.state.roomCamera.zooming)
            elseif switch_value == "RoomBasedCameraMovement::MoveCameraToActiveRoom" then
                do
                    self:collect(self:p(1), self.selection)
                    local triggers = ArrayList.new()
                    self:collect(self:p(2), triggers)
                    if triggers:isEmpty() then
                        return false
                    end
                    self.state.roomCamera:follow(self.state, self.selection, triggers:get(0).gdObject, self:s(3), self:n(4), self:n(5), self:n(6), self:n(7), self.util:SceneWindowWidth(), self.util:SceneWindowHeight())
                    return true
                end
            elseif switch_value == "Noise::Create" then
                self.state.noiseFrequencies:putIfAbsent(self:s(1), 1.0)
                return true
            elseif switch_value == "Noise::SetSeed" then
                self.state.noise:setSeed(java_int(self:n(1)))
                return true
            elseif switch_value == "Noise::SetFrequency" then
                self.state.noiseFrequencies:put(self:s(2), self:n(1))
                return true
            elseif switch_value == "Noise::SetOctaves" then
                self.state.noiseOctaves:put(self:s(2), math.max(1, java_int(self:n(1))))
                return true
            elseif switch_value == "Noise::SetPersistence" then
                self.state.noisePersistence:put(self:s(2), self:n(1))
                return true
            elseif switch_value == "Noise::SetLacunarity" then
                self.state.noiseLacunarity:put(self:s(2), self:n(1))
                return true
            elseif switch_value == "Checkpoints::SaveCheckpoint" or switch_value == "Checkpoints::CheckpointExist" or switch_value == "Checkpoints::LoadCheckpoint" then
                do
                    self:collect(self:p(1), self.selection)
                    local save = ("::SaveCheckpoint" == "" or string.sub(self.type_pGDInstruction, -#"::SaveCheckpoint") == "::SaveCheckpoint")
                    local exists = ("::CheckpointExist" == "" or string.sub(self.type_pGDInstruction, -#"::CheckpointExist") == "::CheckpointExist")
                    if self.selection:isEmpty() then
                        return exists and self.inverted_pGDInstruction
                    end
                    local key = self:s((function() if save then return 4 else return (function() if exists then return 2 else return 3 end end)() end end)())
                    local horizontal = "__Checkpoints.Position.X" .. require("allbinary_java").to_string(key)
                    local vertical = "__Checkpoints.Position.Y" .. require("allbinary_java").to_string(key)
                    if save then
                        local x = self:n(2)
                        local y = self:n(3)
                        local selectedOwner = false
                        for java_i_N121914, candidate in require("allbinary_java").each(self.context) do
                            if self.selection:contains(candidate) then
                                selectedOwner = true
                                break
                            end
                        end
                        for java_i_N122031, owner in require("allbinary_java").each(self.selection) do
                            do
                            if selectedOwner and not rawequal(owner, self:sourceLayer(self.selection)) then
                                goto continue_N122031
                            end
                            self.variables:set(owner.gdObject, horizontal, x)
                            self.variables:set(owner.gdObject, vertical, y)
                            end
                            ::continue_N122031::
                        end
                        return true
                    end
                    local owner = self:sourceLayer(self.selection).gdObject
                    local present = self.variables:has(owner, horizontal) and self.variables:has(owner, vertical)
                    if exists then
                        return not rawequal(self.inverted_pGDInstruction, present)
                    end
                    if not (present) and ((string.lower(("yes")) == string.lower(self:p(4))) or (string.lower(("true")) == string.lower(self:p(4)))) then
                        return true
                    end
                    local x = (function() if present then return java_int(self:numericVariable(owner, horizontal)) else return 0 end end)()
                    local y = (function() if present then return java_int(self:numericVariable(owner, vertical)) else return 0 end end)()
                    local targets = ArrayList.new()
                    self:collect(self:p(2), targets)
                    for java_i_N122883, target in require("allbinary_java").each(targets) do
                        target:setPosition(x, y, target:getZP())
                        target:updateGDObject(0)
                    end
                    return true
                end
            elseif switch_value == "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject" then
                do
                    local copies = self.namedObjects_pGDInstruction:get(self:p(1))
                    if rawequal(copies, nil) then
                        return false
                    end
                    copies:createGrid(self.state, java_int(self:n(2)), java_int(self:n(3)), self:n(4), self:n(5), self:n(6), self:n(7), self:s(8), self:s(9), java_int(self:n(10)))
                    return true
                end
            elseif switch_value == "RectangularFloodFill::RectangularFloodFill" then
                do
                    if rawequal((self.floodTiles_pGDInstruction.n or #self.floodTiles_pGDInstruction), 0) then
                        return false
                    end
                    self:collect(self:p(1), self.selection)
                    for java_i_N123499, rectangle in require("allbinary_java").each(self.selection) do
                        self.floodTiles_pGDInstruction[1]:fill(self.state, rectangle.gdObject, self:n(3), self:n(4), self:s(5), java_int(self:n(6)))
                    end
                    return true
                end
            elseif switch_value == "ChatBubble::ChatBubble::DrawChatBubble" or switch_value == "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag" then
                self:collect(name, self.selection)
                if self.selection:isEmpty() or rawequal(self.bubble_pGDInstruction, GDChatBubble.NONE) then
                    return false
                end
                self.bubble_pGDInstruction:update(java_int(self:n(2)), java_int(self:n(3)), self:bubbleString(0), self:bubbleString(1))
                return true
            elseif switch_value == "SpriteMasking::Mask" then
                masks = ArrayList.new()
                self:collect(self:p(2), masks)
                if masks:isEmpty() then
                    return false
                end
                self:collect(self:p(1), self.selection)
                for java_i_N124166, masked in require("allbinary_java").each(self.selection) do
                    masked:clipToSprite(masks:get(0), self.maskAnchorX_pGDInstruction, self.maskAnchorY_pGDInstruction)
                end
                return not (self.selection:isEmpty())
            elseif switch_value == "SpriteMasking::MaskWithShapePainter" then
                painters = ArrayList.new()
                self:collect(self:p(2), painters)
                if painters:isEmpty() then
                    return false
                end
                self:collect(self:p(1), self.selection)
                for java_i_N124515, masked in require("allbinary_java").each(self.selection) do
                    masked.fieldMask = painters:get(0).field
                end
                return not (self.selection:isEmpty())
            elseif switch_value == "CurvedMovement::CreatePathFromSvg" then
                self.state.curves:create(self:s(1), self:s(2))
                return true
            elseif switch_value == "CurvedMovement::ScalePath" then
                self.state.curves:scale(self:s(1), self:n(2), self:n(3))
                return true
            elseif switch_value == "SetSceneVariableAsBoolean" then
                beforeFlag = (function() if self.variables:has(self.scene, name) then return self.variables:get(self.scene, name) else return nil end end)()
                sceneFlag = self:flag((function() if (type(beforeFlag) == "number") then return not rawequal(((beforeFlag) + 0.0), 0.0) else return require("allbinary_java").equals(true, beforeFlag) end end)())
                if (type(beforeFlag) == "number") then
                    self.variables:set(self.scene, name, (function() if sceneFlag then return 1 else return 0 end end)())
                else
                    self.variables:set(self.scene, name, sceneFlag)
                end
                return true
            elseif switch_value == "SceneVariableAsBoolean" then
                flagValue = self.variables:get(self.scene, name)
                actualFlag = (function() if (type(flagValue) == "number") then return not rawequal(((flagValue) + 0.0), 0.0) else return require("allbinary_java").equals(true, flagValue) end end)()
                return not rawequal(self.inverted_pGDInstruction, (rawequal(actualFlag, (string.lower(tostring(self:p(1))) == "true"))))
            elseif switch_value == "ToggleSceneVariableAsBoolean" then
                self:toggle(self.scene, name)
                return true
            elseif switch_value == "ToggleGlobalVariableAsBoolean" then
                self:toggle(self.game, name)
                return true
            elseif switch_value == "PushNumber" or switch_value == "SceneVariablePushNumber" then
                self.variables:resize((function() if (self.type_pGDInstruction == "PushNumber") then return self:owner(name) else return self.scene end end)(), name, 0, self:n(1), true)
                return true
            elseif switch_value == "GlobalVariablePushString" or switch_value == "PushString" then
                self.variables:pushString((function() if (self.type_pGDInstruction == "GlobalVariablePushString") then return self.game else return self:owner(name) end end)(), name, self:s(1))
                return true
            elseif switch_value == "ArrayTools::AppendAll" then
                self.variables:appendAll(self.scene, self:p(1), self:p(2))
                return true
            elseif switch_value == "ArrayTools::ObjectShuffle" then
                self:collect(self:p(1), self.selection)
                for java_i_N126193, targetLayer in require("allbinary_java").each(self.selection) do
                    self.variables:reorder(targetLayer.gdObject, self:p(2), true)
                end
                return true
            elseif switch_value == "ArrayTools::Shuffle" or switch_value == "ArrayTools::Sort" then
                self.variables:reorder(self.scene, self:p(1), (self.type_pGDInstruction == "ArrayTools::Shuffle"))
                return true
            elseif switch_value == "VariableClearChildren" or switch_value == "ClearVariableChildren" then
                owner = self:owner(name)
                children = self.variables:get(owner, name)
                if java_instanceof(children, table) then
                    self.variables:set(owner, name, java_new_array(nil, 0, 0))
                elseif not rawequal(children, nil) and require("allbinary_java").get_class(children):isArray() then
                    self.variables:set(owner, name, Array.newInstance(require("allbinary_java").get_class(children):getComponentType(), 0))
                elseif java_instanceof(children, HashMap) then
                    ;(children):clear()
                end
                return true
            elseif switch_value == "SceneVariableRemoveAt" or switch_value == "GlobalVariableRemoveAt" then
                self.variables:removeAt((function() if (self.type_pGDInstruction == "GlobalVariableRemoveAt") then return self.game else return self.scene end end)(), name, java_int(self:n(1)))
                return true
            elseif switch_value == "SceneVariableChildCount" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.variables:count(self.scene, name), 1))
            elseif switch_value == "RemoveVariableAt" then
                self.variables:resize(self:owner(name), name, java_int(self:n(1)), 0, false)
                return true
            elseif switch_value == "VariableRemoveChild" then
                self.variables:removeChild(self:owner(name), name, self:s(1))
                return true
            elseif switch_value == "VariableChildExists2" then
                return not rawequal(self.inverted_pGDInstruction, self.variables:has(self:owner(name), require("allbinary_java").to_string(name) .. "." .. require("allbinary_java").to_string(self:s(1))))
            elseif switch_value == "VariableChildCount" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.variables:count(self:owner(name), name), 1))
            elseif switch_value == "CompareArgumentAsNumber" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self:number(GDInstructionOperands.unquote(name)), 1))
            elseif switch_value == "CopyVariableToArgument" or switch_value == "CopyVariableToArgument2" then
                return self:copyToArgument(name, self:structurePath(self:p(1)))
            elseif switch_value == "CopyArgumentToVariable2" then
                key = GDInstructionOperands.unquote(name)
                if not (self.arguments:containsKey(key)) then
                    return false
                end
                destination = self:structurePath(self:p(1))
                self.variables:set(self:owner(destination), destination, GDInstruction.copyValue(self.arguments:get(key)))
                return true
            elseif switch_value == "SendAsyncRequest" then
                self.state:request(self:s(0), self:s(1), self:s(2), self:s(3), self:p(4), self:p(5), java_new_array(nil, 0))
                return true
            elseif switch_value == "UnloadFile" then
                self.state:unloadStorage(self:s(0))
                return true
            elseif switch_value == "SpatialSound::SetSoundPosition" then
                self.game:positionSound(java_int(self:n(1)), self:n(2), self:n(3), self:n(4))
                return true
            elseif switch_value == "SpatialSound::SetListenerPosition" then
                self.game:moveListener(self:n(0), self:n(1), self:n(2))
                return true
            elseif switch_value == "GlobalVariableAsBoolean" then
                globalFlag = self.variables:get(self.game, name)
                activeFlag = (function() if (type(globalFlag) == "number") then return not rawequal(((globalFlag) + 0.0), 0.0) else return require("allbinary_java").equals(true, globalFlag) end end)()
                return not rawequal(self.inverted_pGDInstruction, (rawequal(activeFlag, (string.lower(tostring(self:p(1))) == "true"))))
            elseif switch_value == "SetGlobalVariableAsBoolean" then
                self.variables:set(self.game, name, (string.lower(tostring(self:p(1))) == "true"))
                return true
            elseif switch_value == "GlobalVolume" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.game:masterVolume(), 1))
            elseif switch_value == "Toolbar::SelectedTool" then
                return not rawequal(self.inverted_pGDInstruction, GDInstructionOperands.compare(((self.state.selectedTool < self:s(2) and -1) or (self.state.selectedTool > self:s(2) and 1) or 0), self:p(1), 0))
            elseif switch_value == "Toolbar::SetTool" then
                self.state.selectedTool = self:s(2)
                self:collect(self:p(1), self.selection)
                for java_i_N129300, button in require("allbinary_java").each(self.selection) do
                    self.state:setSwitch(button, (self.state.selectedTool == self.variables:get(button.gdObject, "BuildingName")))
                end
                return true
            elseif switch_value == "Toolbar::UpdateToolSelection" then
                self:collect(self:p(1), self.selection)
                for java_i_N129529, button in require("allbinary_java").each(self.selection) do
                    if self.state:justSwitched(button, true) then
                        for java_i_N129579, otherButton in require("allbinary_java").each(self.selection) do
                            if not rawequal(otherButton, button) then
                                self.state:setSwitch(otherButton, false)
                            end
                        end
                        break
                    end
                end
                self.state.selectedTool = "None"
                for java_i_N129783, button in require("allbinary_java").each(self.selection) do
                    if self.state:checked(button) then
                        self.state.selectedTool = require("allbinary_java").to_string(self.variables:get(button.gdObject, "BuildingName"))
                        break
                    end
                end
                return true
            elseif switch_value == "SetGlobalVolume" or switch_value == "ModGlobalVolume" then
                self.game:setMasterVolume(self:adjusted(self.game:masterVolume(), 1))
                return true
            elseif switch_value == "SetSoundChannelPitch" or switch_value == "SetSoundChannelVolume" or switch_value == "SetMusicChannelVolume" or switch_value == "ModVolumeMusicCanal" or switch_value == "ModPitchMusicChannel" or switch_value == "ModPlayingOffsetMusicChannel" or switch_value == "ModPlayingOffsetSoundChannel" then
                return self:adjustAudioChannel()
            elseif switch_value == "SoundChannelPlayingOffset" or switch_value == "MusicChannelPlayingOffset" then
                playback = ((function() if (("SoundChannelPlayingOffset") == self.type_pGDInstruction) then return self.game.soundChannels else return self.game.musicChannels end end)()):get(java_int(self:n(1)))
                return not rawequal(self.inverted_pGDInstruction, self:matches((function() if rawequal(playback, nil) then return 0 else return playback.player:getMediaTime() / 1000000.0 end end)(), 2))
            elseif switch_value == "SoundChannelPitch" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(GDGlobals.pitch(self.game.soundChannels:get(java_int(self:n(1)))), 2))
            elseif switch_value == "StopSoundChannel" then
                self.game:stopSoundChannel(java_int(self:n(1)))
                return true
            elseif switch_value == "StopMusicChannel" then
                self.game:stopMusicChannel(java_int(self:n(1)))
                return true
            elseif switch_value == "UnloadAllAudio" then
                self.game:unloadAllAudio(self.channels_pGDInstruction)
                return true
            elseif switch_value == "MusicPlaying" then
                return not rawequal(self.inverted_pGDInstruction, self.game:musicPlaying(java_int(self:n(1))))
            elseif switch_value == "MusicPaused" then
                return not rawequal(self.inverted_pGDInstruction, self.game:musicPaused(java_int(self:n(1))))
            elseif switch_value == "SoundChannelVolume" then
                do
                    local channel = self.game.soundChannels:get(java_int(self:n(1)))
                    return not rawequal(self.inverted_pGDInstruction, self:matches((function() if rawequal(channel, nil) then return 0 else return channel.volume + channel.volumeFraction end end)(), 2))
                end
            elseif switch_value == "MusicChannelVolume" or switch_value == "MusicCanalVolume" then
                music = self.game.musicChannels:get(java_int(self:n(1)))
                return not rawequal(self.inverted_pGDInstruction, self:matches((function() if rawequal(music, nil) then return 0 else return music.volume + music.volumeFraction end end)(), 2))
            elseif switch_value == "FileSystem::MakeDirectory" or switch_value == "FileSystem.MakeDirectory" then
                do
                    local created = GDDirectories.getInstance():makeDirectory(self:s(0))
                    if not ((#self:p(1) == 0)) then
                        self.variables:set(self.scene, self:p(1), (function() if created then return GDDirectories.OK else return GDDirectories.ERROR end end)())
                    end
                    return created
                end
            elseif switch_value == "Screenshot::TakeScreenshot" then
                GDScreenshot.getInstance():save(self:s(1))
                return true
            elseif switch_value == "ShowLayer" or switch_value == "HideLayer" then
                self.state:setLayerVisible(self:s(1), (self.type_pGDInstruction == "ShowLayer"))
                return true
            elseif switch_value == "LayerVisible" then
                return not rawequal(self.inverted_pGDInstruction, self.state:layerVisible(self:s(1)))
            elseif switch_value == "SetWindowTitle" then
                ABToGBUtil.getInstance().abCanvas:setTitle(self:s(1))
                return true
            elseif switch_value == "SetAdaptGameResolutionAtRuntime" then
                self.util:setAdaptResolution((("yes") == self:p(1)) or (("oui") == self:p(1)) or (string.lower(tostring(self:p(1))) == "true"), (function() if (self.parameters_f_pGDInstruction.n or #self.parameters_f_pGDInstruction) >= 4 then return java_int(self:n(2)) else return 0 end end)(), (function() if (self.parameters_f_pGDInstruction.n or #self.parameters_f_pGDInstruction) >= 4 then return java_int(self:n(3)) else return 0 end end)())
                return true
            elseif switch_value == "SetGameResolutionResizeMode" then
                self.util:setResizeMode(self:s(1))
                return true
            elseif switch_value == "HideCursor" or switch_value == "CacheSouris" then
                GDPointer.getInstance():setVisible(false)
                return true
            elseif switch_value == "ShowCursor" or switch_value == "MontreSouris" then
                GDPointer.getInstance():setVisible(true)
                return true
            elseif switch_value == "IsMouseInsideCanvas" then
                return not rawequal(self.inverted_pGDInstruction, self.util:mouseInsideCanvas())
            elseif switch_value == "CameraBorderLeft" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.state:cameraLeft(self:s(1)), 3))
            elseif switch_value == "CameraBorderTop" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.state:cameraTop(self:s(1)), 3))
            elseif switch_value == "CameraBorderRight" then
                return not rawequal(self.inverted_pGDInstruction, self:matches((((self.state:cameraLeft(self:s(1)) + self.util:SceneWindowWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 3))
            elseif switch_value == "CameraBorderBottom" then
                return not rawequal(self.inverted_pGDInstruction, self:matches((((self.state:cameraTop(self:s(1)) + self.util:SceneWindowHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 3))
            elseif switch_value == "CameraAngle" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.state.cameraAngles:getOrDefault(self:s(3), 0.0), 1))
            elseif switch_value == "SetCameraAngle" or switch_value == "RotateCamera" then
                angleLayer = self:s(3)
                previousAngle = (self.state.cameraAngles:getOrDefault(angleLayer, 0.0) + 0.0)
                angleValue = self:n(2)
                do
                    local switch_value = self:p(1)
                    if switch_value == "+" then
                        angleValue = previousAngle + angleValue
                        
                    elseif switch_value == "-" then
                        angleValue = previousAngle - angleValue
                        
                    elseif switch_value == "*" then
                        angleValue = previousAngle * angleValue
                        
                    elseif switch_value == "/" then
                        if rawequal(angleValue, 0.0) then
                            return false
                        end
                        angleValue = previousAngle / angleValue
                        
                    elseif switch_value == "=" or switch_value == "" then
                        
                    else
                        error(require("java.lang.IllegalArgumentException").new("Camera rotation operator " .. require("allbinary_java").to_string(self:p(1))), 0)
                    end
                    ::switch_N133295::
                end
                self.state.cameraAngles:put(angleLayer, angleValue)
                return true
            elseif switch_value == "SetGameResolutionSize" then
                self.util:setResolution(java_int(self:n(1)), java_int(self:n(2)))
                return true
            elseif switch_value == "FollowObjectsWithCamera::FollowObjectsWithCamera" or switch_value == "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera" then
                return self:followGroup()
            elseif switch_value == "CopyCameraSettings::CopyCameraSettings" then
                return self:copyView()
            elseif switch_value == "TravelToRandomPositions::TravelToRandomPositions" then
                return self:travel(index, picked)
            elseif switch_value == "Tween::TweenSceneVariableNumber3" then
                self.state.tweens:startSceneVariable(self.scene, self.variables, self:s(1), self:structurePath(self:p(2)), self:n(3), self:s(4), self.state:sceneTime(), java_round_l(1000.0 * self:n(5)))
                return true
            elseif switch_value == "Tween::TweenCameraPosition" then
                self.state.tweens:startCamera(self.state, self:s(1), self:s(4), self:n(2) - (self.util:SceneWindowWidth() + 0.0) / 2.0, self:n(3) - (self.util:SceneWindowHeight() + 0.0) / 2.0, self:s(6), java_round_l(self:n(5)))
                return true
            elseif switch_value == "ZoomCamera" then
                self.state:setCameraZoom(self:s(2), self:n(1))
                return true
            elseif switch_value == "SetCameraCenterX" then
                return self:moveCamera(true)
            elseif switch_value == "SetCameraCenterY" then
                return self:moveCamera(false)
            elseif switch_value == "ClampCamera" then
                self:clampCamera()
                return true
            elseif switch_value == "DragCameraWithPointer::DragCameraWithPointer" then
                self:dragCamera()
                return true
            elseif switch_value == "PauseMusicChannel" or switch_value == "ResumeMusicChannel" or switch_value == "RePlaySoundCanal" or switch_value == "PauseSoundCanal" or switch_value == "FadeMusicVolume" or switch_value == "FadeSoundVolume" then
                channel = java_int(self:n(1))
                if channel >= 0 then
                    self.state:channel(self.game, channel, self.type_pGDInstruction, java_int(self:n(2)), self:n(3))
                end
                return true
            elseif switch_value == "MouseX" or switch_value == "CursorX" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.util:MouseX() + self.state.cameraX:getOrDefault(self:s(3), 0), 1))
            elseif switch_value == "MouseY" or switch_value == "SourisY" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.util:MouseY() + self.state.cameraY:getOrDefault(self:s(3), 0), 1))
            elseif switch_value == "SoundPaused" then
                return not rawequal(self.inverted_pGDInstruction, self.game:soundPaused(java_int(self:n(1))))
            elseif switch_value == "SoundStopped" then
                return not rawequal(self.inverted_pGDInstruction, self.game:soundStopped(java_int(self:n(1))))
            elseif switch_value == "SoundPlaying" then
                soundIndex = java_int(self:n(1))
                return not rawequal(self.inverted_pGDInstruction, (not (self.game:soundPaused(soundIndex)) and not (self.game:soundStopped(soundIndex))))
            elseif switch_value == "VarScene" then
                if (string.find(name, "[", 1, true) ~= nil) then
                    local reference = self:structurePath(name)
                    local left = (function() if self.variables:has(self.scene, reference) then return ((self.variables:get(self.scene, reference)) + 0.0) else return 0 end end)()
                    return not rawequal(self.inverted_pGDInstruction, self:matches(left, 1))
                end
                return not rawequal(self.inverted_pGDInstruction, self:matches(self:number(name), 1))
            elseif switch_value == "NumberVariable" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self:number(name), 1))
            elseif switch_value == "StringVariable" then
                stringField = (function() if (string.find(name, "].", 1, true) ~= nil) then return self:structurePath(name) else return name end end)()
                stringOwner = self:owner(stringField)
                currentText = (function() if self.variables:has(stringOwner, stringField) then return require("allbinary_java").to_string(self.variables:get(stringOwner, stringField)) else return "" end end)()
                return not rawequal(self.inverted_pGDInstruction, GDInstructionOperands.compare(((currentText < self:s(2) and -1) or (currentText > self:s(2) and 1) or 0), self:p(1), 0))
            elseif switch_value == "SetStringVariable" then
                self.variables:set(self:owner(name), (function() if (string.find(name, "].", 1, true) ~= nil) then return self:structurePath(name) else return name end end)(), self:s(2))
                return true
            elseif switch_value == "JSONToVariableStructure2" or switch_value == "JSONToGlobalVariableStructure" then
                serialized = self:s(0)
                if (#serialized == 0) then
                    return false
                end
                parsed = JSONObject.new(serialized)
                destinationPath = self:p(1)
                destinationOwner = (function() if (self.type_pGDInstruction == "JSONToVariableStructure2") then return self.scene else return self.game end end)()
                if self.variables:has(destinationOwner, destinationPath) then
                    self:readStructure(self.variables:get(destinationOwner, destinationPath), parsed)
                else
                    self.variables:set(destinationOwner, destinationPath, self:jsonValue(parsed))
                end
                return true
            elseif switch_value == "ModVarGlobalTxt" then
                globalTextPath = self:structurePath(name)
                fieldDot = ((string.find(globalTextPath, ".", 1, true) or 0) - 1)
                rootField = (function() if fieldDot > 0 then return string.sub(globalTextPath, (0) + 1, fieldDot) else return globalTextPath end end)()
                if self.game.implicitStructureStrings:containsKey(globalTextPath) or not (self.variables:has(self.game, rootField)) then
                    self.game.implicitStructureStrings:put(globalTextPath, self:s(2))
                    return true
                end
                self.variables:set(self.game, globalTextPath, self:s(2))
                return true
            elseif switch_value == "ModVarGlobal" then
                self.variables:set(self.game, name, self:adjusted(self:numericVariable(self.game, name), 1))
                return true
            elseif switch_value == "ModVarSceneTxt" then
                textPath = self:structurePath(name)
                textPrefix = (function() if (("+") == self:p(1)) and self.variables:has(self.scene, textPath) then return require("allbinary_java").to_string(self.variables:get(self.scene, textPath)) else return "" end end)()
                self.variables:set(self.scene, textPath, require("allbinary_java").to_string(textPrefix) .. require("allbinary_java").to_string(self:s(2)))
                return true
            elseif switch_value == "ModVarScene" then
                numericPath = self:structurePath(name)
                next = self:n(2)
                accumulate = (string.find(self:p(2), "TimeDelta(", 1, true) ~= nil) and ((("+") == self:p(1)) or (("-") == self:p(1)))
                stored = (function() if (("=") == self:p(1)) or not (self.variables:has(self.scene, numericPath)) then return 0 else return ((self.variables:get(self.scene, numericPath)) + 0.0) end end)()
                prior = ((function() if accumulate then return stored + self.state.sceneFractions:getOrDefault(numericPath, 0.0) else return stored end end)() + 0.0)
                result = 0.0
                do
                    local switch_value = self:p(1)
                    if switch_value == "+" then
                        result = prior + next
                        
                    elseif switch_value == "-" then
                        result = prior - next
                        
                    elseif switch_value == "*" then
                        result = prior * next
                        
                    elseif switch_value == "/" then
                        result = prior / next
                        
                    else
                        result = next
                    end
                    ::switch_N138500::
                end
                self.variables:set(self.scene, numericPath, result)
                if (string.find(self:p(2), ".DraggableSliderControl::", 1, true) ~= nil) or ((("=") == self:p(1)) and ((string.find(self:p(2), "/", 1, true) ~= nil) or (string.find(self:p(2), "ExtendedMath::", 1, true) ~= nil)) and not rawequal(result, require("java.lang.Math").rint(result))) then
                    self.state.sliderNumbers:put(numericPath, result)
                else
                    self.state.sliderNumbers:remove(numericPath)
                end
                if accumulate then
                    local written = ((self.variables:get(self.scene, numericPath)) + 0.0)
                    self.state.sceneFractions:put(numericPath, result - written)
                else
                    self.state.sceneFractions:remove(numericPath)
                end
                return true
            elseif switch_value == "SetNumberVariable" then
                if (string.find(name, "].", 1, true) ~= nil) and ((string.find(name, "[", 1, true) or 0) - 1) > 0 then
                    local field = self:structurePath(name)
                    local root = self:owner(field)
                    local priorChildValue = (function() if (("=") == self:p(1)) then return 0 else return self:numericVariable(root, field) end end)()
                    self.variables:set(root, field, self:adjusted(priorChildValue, 1))
                    return true
                end
                if ((string.find(name, ".", 1, true) ~= nil) and not ((string.sub(name, 1, #"this.") == "this.")) and self.variables:has(self:owner(name), string.sub(name, (0) + 1, ((string.find(name, ".", 1, true) or 0) - 1)))) or (((string.find(name, "[", 1, true) or 0) - 1) > 0 and ("]" == "" or string.sub(name, -#"]") == "]") and self.variables:has(self:owner(name), string.sub(name, (0) + 1, ((string.find(name, "[", 1, true) or 0) - 1)))) then
                    local path = self:structurePath(name)
                    local variableOwner = self:owner(path)
                    local oldValue = (function() if (("=") == self:p(1)) then return 0 else return self:numericVariable(variableOwner, path) end end)()
                    self.variables:set(variableOwner, path, self:adjusted(oldValue, 1))
                    return true
                end
                if (("=") == self:p(1)) and self.variables:has(self:owner(name), name) then
                    self.variables:set(self:owner(name), name, self:n(2))
                    return true
                end
                previous = (self.state.eventNumbers:getOrDefault(name, 0.0) + 0.0)
                operand = self:n(2)
                do
                    local switch_value = self:p(1)
                    if switch_value == "+" then
                        self.state.eventNumbers:put(name, previous + operand)
                        
                    elseif switch_value == "-" then
                        self.state.eventNumbers:put(name, previous - operand)
                        
                    elseif switch_value == "*" then
                        self.state.eventNumbers:put(name, previous * operand)
                        
                    elseif switch_value == "/" then
                        self.state.eventNumbers:put(name, previous / operand)
                        
                    else
                        self.state.eventNumbers:put(name, operand)
                    end
                    ::switch_N140686::
                end
                return true
            elseif switch_value == "PinchGesture::IsPinching" then
                return not rawequal(self.inverted_pGDInstruction, self.state:pinching())
            elseif switch_value == "TouchX" or switch_value == "TouchY" then
                horizontal = (self.type_pGDInstruction == "TouchX")
                return not rawequal(self.inverted_pGDInstruction, self:matches((((self.state:touchCoordinate(java_int(self:n(1)), horizontal) + ((function() if horizontal then return self.state:cameraLeft(self:s(4)) else return self.state:cameraTop(self:s(4)) end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 2))
            elseif switch_value == "HasTouchEnded" then
                return not rawequal(self.inverted_pGDInstruction, self.state:ended(java_int(self:n(1))))
            elseif switch_value == "SystemInfo::HasTouchScreen" then
                touchScreenFactory = TouchScreenFactory.getInstance()
                return not rawequal(self.inverted_pGDInstruction, (touchScreenFactory:isTouch() and (not (GDConfig.getInstance():isFingerControls()) or not rawequal(touchScreenFactory:getTouchScreenType(), TouchScreenTypesFactory.getInstance().NOTOUCH))))
            elseif switch_value == "SystemInfo::IsPreview" then
                return self.inverted_pGDInstruction
            elseif switch_value == "AnyKeyReleased" then
                return not rawequal(self.inverted_pGDInstruction, self.state:anyKeyReleased())
            elseif switch_value == "VoiceRecognition::StartListening" then
                self.state.voiceRecognition:listen(self:s(1))
                return true
            elseif switch_value == "VoiceRecognition::OnSuccess" then
                return not rawequal(self.inverted_pGDInstruction, self.state.voiceRecognition:success())
            elseif switch_value == "VoiceRecognition::OnError" then
                return not rawequal(self.inverted_pGDInstruction, self.state.voiceRecognition:failed())
            elseif switch_value == "Gamepads::C_Any_Button_pressed" then
                return not rawequal(self.inverted_pGDInstruction, self.state:buttonHeld(java_int(self:n(1)), ""))
            elseif switch_value == "Gamepads::C_Button_released" then
                return not rawequal(self.inverted_pGDInstruction, self.state:buttonReleased(java_int(self:n(1)), self:s(2)))
            elseif switch_value == "SpriteMultitouchJoystick::StickForce" or switch_value == "SpriteMultitouchJoystick::StickAngle" then
                return not rawequal(self.inverted_pGDInstruction, GDInstructionOperands.compare(self.state:touchStick(java_int(self:n(3)), self:s(4), ("StickAngle" == "" or string.sub(self.type_pGDInstruction, -#"StickAngle") == "StickAngle")), self:p(1), self:n(2)))
            elseif switch_value == "Gamepads::StickForce" then
                return not rawequal(self.inverted_pGDInstruction, GDInstructionOperands.compare(self.state:stick(java_int(self:n(3)), self:s(4), false), self:p(1), self:n(2)))
            elseif switch_value == "Gamepads::IsButtonJustPressed" then
                return not rawequal(self.inverted_pGDInstruction, self.state:gamepadJustPressed(java_int(self:n(1)), self:s(2)))
            elseif switch_value == "Gamepads::C_any_button_released" then
                return not rawequal(self.inverted_pGDInstruction, self.state:anyGamepadButtonReleased(java_int(self:n(1))))
            elseif switch_value == "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide" then
                return not rawequal(self.inverted_pGDInstruction, self.state:touchBeganOnSide((string.lower(("Left")) == string.lower(self:s(2))), self.util:SceneWindowWidth()))
            elseif switch_value == "Player::IsSteppingOnFloor" then
                do
                    local end_ = (self.parameters_f_pGDInstruction.n or #self.parameters_f_pGDInstruction) - 1
                    local animationIndex = require("java.lang.Integer").parseInt(self:p(end_))
                    self:collect(self:p(1), self.selection)
                    for java_i_N143051, player in require("allbinary_java").each(self.selection) do
                        do
                        if not (self.state.platforms:grounded(player)) or not ((self:p(animationIndex) == player.gdObject:getAnimationFromIndex(player.gdObject.animation))) then
                            goto continue_N143051
                        end
                        local frame = player:getIndexedAnimationInterface():getFrame()
                        for i = (((animationIndex + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), end_ - 1 do
                            if rawequal(frame, require("java.lang.Integer").parseInt(self:p(i))) then
                                return not (self.inverted_pGDInstruction)
                            end
                        end
                        end
                        ::continue_N143051::
                    end
                    return self.inverted_pGDInstruction
                end
            elseif switch_value == "MousePointerLock::RequestPointerLock" then
                self.state.relativePointer:request(self.util:MouseX(), self.util:MouseY())
                return true
            elseif switch_value == "MousePointerLock::ExitPointerLock" then
                self.state.relativePointer:exit()
                return true
            elseif switch_value == "MousePointerLock::isPointerActuallyLocked" then
                return self.inverted_pGDInstruction
            elseif switch_value == "MousePointerLock::isPointerLockUnavailable" then
                return not (self.inverted_pGDInstruction)
            elseif switch_value == "MousePointerLock::isPointerLocked" or switch_value == "MousePointerLock::isEmulatingPointerLock" then
                return not rawequal(self.inverted_pGDInstruction, self.state.relativePointer:active())
            elseif switch_value == "MousePointerLock::IsMoving" then
                self.state.relativePointer:hover(self.util:MouseX(), self.util:MouseY())
                return not rawequal(self.inverted_pGDInstruction, (not rawequal(self.state.relativePointer.dx, 0.0) or not rawequal(self.state.relativePointer.dy, 0.0)))
            elseif switch_value == "MousePointerLock::MovementX" or switch_value == "MousePointerLock::MovementY" then
                self.state.relativePointer:hover(self.util:MouseX(), self.util:MouseY())
                return not rawequal(self.inverted_pGDInstruction, self:matches((function() if ("MovementX" == "" or string.sub(self.type_pGDInstruction, -#"MovementX") == "MovementX") then return self.state.relativePointer.dx else return self.state.relativePointer.dy end end)(), 1))
            elseif switch_value == "MousePointerLock::TouchSpeedFactor" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.state.relativePointer.touchSpeed, 1))
            elseif switch_value == "MousePointerLock::SetMovementX" then
                self.state.relativePointer.dx = self:adjusted(self.state.relativePointer.dx, 1)
                return true
            elseif switch_value == "MousePointerLock::SetMovementY" then
                self.state.relativePointer.dy = self:adjusted(self.state.relativePointer.dy, 1)
                return true
            elseif switch_value == "MousePointerLock::SetTouchSpeedFactor" then
                self.state.relativePointer.touchSpeed = self:adjusted(self.state.relativePointer.touchSpeed, 1)
                return true
            elseif switch_value == "CursorMovement::CursorIsMoving" then
                return not rawequal(self.inverted_pGDInstruction, self.state:cursorMoving(self.util:MouseX(), self.util:MouseY()))
            elseif switch_value == "CursorMovement::CursorStayStill" then
                return not rawequal(self.inverted_pGDInstruction, self.state:cursorStill(self.util:MouseX(), self.util:MouseY(), self:n(1)))
            elseif switch_value == "Gamepads::C_Controller_X_is_connected" then
                return not rawequal(self.inverted_pGDInstruction, not ((#self.state:gamepadType(java_int(self:n(1))) == 0)))
            elseif switch_value == "Gamepads::C_Controller_type" then
                do
                    local controllerPlayer = self:n(1)
                    local controllerType = self:s(2)
                    if controllerPlayer < 1.0 or controllerPlayer > 5.0 or not rawequal(controllerPlayer, (java_int(controllerPlayer) + 0.0)) or (#controllerType == 0) then
                        return self.inverted_pGDInstruction
                    end
                    local controllerName = self.state:gamepadType(java_int(controllerPlayer))
                    local length = #controllerType
                    for offset = 0, #controllerName - length do
                        if controllerName:regionMatches(true, offset, controllerType, 0, length) then
                            return not (self.inverted_pGDInstruction)
                        end
                    end
                    return self.inverted_pGDInstruction
                end
            elseif switch_value == "Gamepads::C_Axis_pushed" or switch_value == "SpriteMultitouchJoystick::IsDirectionPushed4Way" then
                return not rawequal(self.inverted_pGDInstruction, self.state:held(self:s(3)))
            elseif switch_value == "Gamepads::C_Button_pressed" then
                if self.state:gamepadCount() > 0 then
                    return not rawequal(self.inverted_pGDInstruction, self.state:buttonHeld(java_int(self:n(1)), self:s(2)))
                end
                return not rawequal(self.inverted_pGDInstruction, self.state:held(self:s(2)))
            elseif switch_value == "SpriteMultitouchJoystick::IsButtonPressed" then
                return not rawequal(self.inverted_pGDInstruction, self.state:held(self:s(2)))
            elseif switch_value == "BackButton::onBackButtonPressed" then
                return not rawequal(self.inverted_pGDInstruction, self.state:justPressed("Escape"))
            elseif switch_value == "KeyFromTextPressed" or switch_value == "KeyPressed" then
                return not rawequal(self.inverted_pGDInstruction, self.state:held(self:s(1)))
            elseif switch_value == "DeviceVibration::StartVibration" then
                self.state.vibration:start(java_int(self:n(0)))
                return true
            elseif switch_value == "DeviceVibration::StartVibrationPattern" then
                self.state.vibration:startPattern(self:s(0))
                return true
            elseif switch_value == "SaveState::SetVariableSaveConfiguration" then
                self.state.saves:configure(self:p(1), (string.lower(("yes")) == string.lower(self:p(2))) or (string.lower(tostring(self:p(2))) == "true"), self:s(3))
                return true
            elseif switch_value == "SaveState::SaveJustSucceeded" or switch_value == "SaveState::SaveJustFailed" or switch_value == "SaveState::LoadJustSucceeded" or switch_value == "SaveState::LoadJustFailed" then
                return not rawequal(self.inverted_pGDInstruction, self.state.saves:completed((string.sub(self.type_pGDInstruction, 1, #"SaveState::Save") == "SaveState::Save"), ("Succeeded" == "" or string.sub(self.type_pGDInstruction, -#"Succeeded") == "Succeeded"), self.state:frameIndex()))
            elseif switch_value == "SaveState::TimeSinceLastSave" or switch_value == "SaveState::TimeSinceLastLoad" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.state.saves:elapsed(("Save" == "" or string.sub(self.type_pGDInstruction, -#"Save") == "Save"), self.state:sceneTime()), 1))
            elseif switch_value == "DeviceSensors::ActivateOrientationListener" then
                self.state:listenForOrientation(true)
                return true
            elseif switch_value == "DeviceSensors::DeactivateOrientationListener" then
                self.state:listenForOrientation(false)
                return true
            elseif switch_value == "DeviceSensors::OrientationSensorActive" then
                return not rawequal(self.inverted_pGDInstruction, self.state:orientationActive())
            elseif switch_value == "DeviceVibration::StopVibration" then
                self.state.vibration:stop()
                return true
            elseif switch_value == "ResetTimer" then
                self.state:resetTimer(self:s(1))
                return true
            elseif switch_value == "NoCollisionPoint" or switch_value == "AnyCollisionPoint" then
                do
                    local requireHit = (self.type_pGDInstruction == "AnyCollisionPoint")
                    local pointX = self:n(1)
                    local pointY = self:n(2)
                    self:collect(name, self.selection)
                    for java_i_N147140, candidate in require("allbinary_java").each(self.selection) do
                        if not (candidate:isDestroyed()) and self.state.platforms:contains(candidate, (((java_round_l(pointX + self.originX_pGDInstruction * math.abs(candidate.gdObject.scaleX))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l(pointY + self.originY_pGDInstruction * math.abs(candidate.gdObject.scaleY))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) then
                            return not rawequal(self.inverted_pGDInstruction, requireHit)
                        end
                    end
                    return rawequal(self.inverted_pGDInstruction, requireHit)
                end
            elseif switch_value == "NoCursorOnVisibleObject" or switch_value == "NoCursorOnObject" or switch_value == "CursorOnAny" then
                matchRequired = (self.type_pGDInstruction == "CursorOnAny")
                visibleOnly = (self.type_pGDInstruction == "NoCursorOnVisibleObject")
                self:collect(name, self.selection)
                for java_i_N147714, candidate in require("allbinary_java").each(self.selection) do
                    do
                    if visibleOnly and not (candidate:isVisible()) then
                        goto continue_N147714
                    end
                    if not (candidate:isDestroyed()) and self.state:overPointer(candidate, self.util:MouseX(), self.util:MouseY()) then
                        return not rawequal(self.inverted_pGDInstruction, matchRequired)
                    end
                    end
                    ::continue_N147714::
                end
                return rawequal(self.inverted_pGDInstruction, matchRequired)
            elseif switch_value == "NoJoystickPressed" or switch_value == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed" then
                self:collect(name, self.selection)
                joystickPressed = false
                for java_i_N148068, joystick in require("allbinary_java").each(self.selection) do
                    if self.state:pressing(joystick) then
                        joystickPressed = true
                        break
                    end
                end
                return not rawequal(self.inverted_pGDInstruction, ((function() if (("NoJoystickPressed") == self.type_pGDInstruction) then return not (joystickPressed) else return joystickPressed end end)()))
            elseif switch_value == "MouseButtonFromTextPressed" or switch_value == "SourisBouton" or switch_value == "MouseButtonPressed" then
                return not rawequal(self.inverted_pGDInstruction, self.state:pointerDown(self:s(1)))
            elseif switch_value == "SwipeGesture::EnableSwipeDetection" then
                self.state.swipe.enabled = (string.lower(tostring(self:p(1))) == "true")
                if not (self.state.swipe.enabled) then
                    self.state.swipe.active = false
                end
                return true
            elseif switch_value == "SwipeGesture::SetLayer" then
                self.state.swipe.layer = self:s(2)
                return true
            elseif switch_value == "SwipeGesture::DrawSwipe" then
                self:collect(self:p(1), self.selection)
                if self.state.swipe.active then
                    for java_i_N148718, painter in require("allbinary_java").each(self.selection) do
                        if java_instanceof(painter.primitiveDrawing, GDPrimitiveDrawing) then
                            local swipe = self.state.swipe
                            ;(painter.primitiveDrawing):draw(false, (((swipe.x - painter:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((swipe.y - painter:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((swipe.lastX - painter:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((swipe.lastY - painter:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), java_int(self:n(2)))
                        end
                    end
                end
                return true
            elseif switch_value == "SwipeGesture::IsSwipeInProgress" then
                return not rawequal(self.inverted_pGDInstruction, self.state.swipe.active)
            elseif switch_value == "SwipeGesture::HasSwipeJustEnded" then
                return not rawequal(self.inverted_pGDInstruction, (rawequal(self.state:frameIndex(), self.state.swipe.endFrame)))
            elseif switch_value == "SwipeGesture::SwipeDirection_4way" then
                return not rawequal(self.inverted_pGDInstruction, self.state.swipe:direction(self:s(1)))
            elseif switch_value == "SwipeGesture::Distance" or switch_value == "SwipeGesture::Duration" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.state.swipe:value(self.type_pGDInstruction, self.state:sceneTime()), 1))
            elseif switch_value == "AnyKeyPressed" then
                return not rawequal(self.inverted_pGDInstruction, self.state:anyKeyPressed())
            elseif switch_value == "NbObjet" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self:countInstances(name, (self.instanceFilters.n or #self.instanceFilters) > 0), 1))
            elseif switch_value == "KeyReleased" then
                return not rawequal(self.inverted_pGDInstruction, self.state:justReleased(self:s(1)))
            elseif switch_value == "MouseButtonReleased" then
                return not rawequal(self.inverted_pGDInstruction, self.state:pointerReleased(self:s(1)))
            elseif switch_value == "Physics2::GravityY" then
                self.state:physics():changeGravityY(self)
                return true
            elseif switch_value == "Physics2::PrismaticJointLimitsEnabled" or switch_value == "Physics2::PrismaticJointMotorEnabled" or switch_value == "Physics2::RevoluteJointLimitsEnabled" or switch_value == "Physics2::RevoluteJointMotorEnabled" or switch_value == "Physics2::WheelJointMotorEnabled" then
                return not rawequal(self.inverted_pGDInstruction, (not rawequal(self.state:physics():jointValue(string.sub(self.type_pGDInstruction, (#("Physics2::")) + 1), java_int(self:n(2))), 0.0)))
            elseif switch_value == "Physics2::DistanceJointDampingRatio" or switch_value == "Physics2::DistanceJointFrequency" or switch_value == "Physics2::DistanceJointLength" or switch_value == "Physics2::EnablePrismaticJointLimits" or switch_value == "Physics2::EnablePrismaticJointMotor" or switch_value == "Physics2::EnableRevoluteJointMotor" or switch_value == "Physics2::EnableWheelJointMotor" or switch_value == "Physics2::FrictionJointMaxForce" or switch_value == "Physics2::FrictionJointMaxTorque" or switch_value == "Physics2::GearJointRatio" or switch_value == "Physics2::MotorJointAngularOffset" or switch_value == "Physics2::MotorJointCorrectionFactor" or switch_value == "Physics2::MotorJointMaxForce" or switch_value == "Physics2::MotorJointMaxTorque" or switch_value == "Physics2::MotorJointOffset" or switch_value == "Physics2::MouseJointDampingRatio" or switch_value == "Physics2::MouseJointFrequency" or switch_value == "Physics2::MouseJointMaxForce" or switch_value == "Physics2::PrismaticJointLimits" or switch_value == "Physics2::PrismaticJointMaxMotorForce" or switch_value == "Physics2::PrismaticJointMotorSpeed" or switch_value == "Physics2::RevoluteJointLimits" or switch_value == "Physics2::RevoluteJointMaxMotorTorque" or switch_value == "Physics2::RopeJointMaxLength" or switch_value == "Physics2::WeldJointDampingRatio" or switch_value == "Physics2::WeldJointFrequency" or switch_value == "Physics2::WheelJointDampingRatio" or switch_value == "Physics2::WheelJointFrequency" or switch_value == "Physics2::RevoluteJointMotorSpeed" or switch_value == "Physics2::EnableRevoluteJointLimits" or switch_value == "Physics2::WheelJointMaxMotorTorque" or switch_value == "Physics2::WheelJointMotorSpeed" then
                self.state:physics():adjustJoint(self.type_pGDInstruction, self)
                return true
            elseif switch_value == "Physics2::Gravity" then
                self.state:physics():gravity(self:n(2), self:n(3))
                return true
            elseif switch_value == "Physics2::TimeScale" then
                self.state:physics():timeScale(self:n(2))
                return true
            elseif switch_value == "Physics2::JointReactionForce" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.state:physics():reactionForce(java_int(self:n(2))), 3))
            elseif switch_value == "Physics2::MouseJointTarget" then
                self.state:physics():target(java_int(self:n(2)), self:n(3), self:n(4))
                return true
            elseif switch_value == "Physics2::Remove joint" then
                self.state:physics():remove(java_int(self:n(2)))
                return true
            elseif switch_value == "HasAnyTouchOrMouseStarted" or switch_value == "HasAnyTouchStarted" then
                return not rawequal(self.inverted_pGDInstruction, self.state.touchStarted)
            elseif switch_value == "KeyFromTextJustPressed" then
                return not rawequal(self.inverted_pGDInstruction, self.state:justPressed(self:s(1)))
            elseif switch_value == "SetBooleanVariable" then
                if (string.find(name, ".", 1, true) ~= nil) then
                    local booleanOwner = self:owner(name)
                    local current = self.variables:has(booleanOwner, name) and require("allbinary_java").equals(true, self.variables:get(booleanOwner, name))
                    self.variables:set(booleanOwner, name, self:flag(current))
                    return true
                end
                self.state.eventNumbers:put(name, (function() if self:flag(not rawequal(self.state.eventNumbers:getOrDefault(name, 0.0), 0)) then return 1.0 else return 0.0 end end)())
                return true
            elseif switch_value == "BooleanVariable" then
                if (string.find(name, ".", 1, true) ~= nil) then
                    local booleanOwner = self:owner(name)
                    local current = self.variables:has(booleanOwner, name) and require("allbinary_java").equals(true, self.variables:get(booleanOwner, name))
                    return not rawequal(self.inverted_pGDInstruction, (rawequal(current, (string.lower(tostring(self:p(1))) == "true"))))
                end
                return not rawequal(self.inverted_pGDInstruction, (rawequal((not rawequal(self.state.eventNumbers:getOrDefault(name, 0.0), 0)), (string.lower(tostring(self:p(1))) == "true"))))
            elseif switch_value == "VarGlobalTxt" then
                do
                    local variable = self:structurePath(name)
                    local value = (function() if self.variables:has(self.game, variable) then return require("allbinary_java").to_string(self.variables:get(self.game, variable)) else return self.game.implicitStructureStrings:getOrDefault(variable, "") end end)()
                    return not rawequal(self.inverted_pGDInstruction, GDInstructionOperands.compare(((value < self:s(2) and -1) or (value > self:s(2) and 1) or 0), self:p(1), 0))
                end
            elseif switch_value == "BuiltinCommonInstructions::CompareStrings" then
                if (".ObjectName()" == "" or string.sub(name, -#".ObjectName()") == ".ObjectName()") and self.state:hasPointerInput() then
                    self:collect(string.sub(name, (0) + 1, #name - #(".ObjectName()")), self.selection)
                    for java_i_N152533, candidate in require("allbinary_java").each(self.selection) do
                        if (self.state:pressing(candidate) or self.state:clicked(candidate)) and GDInstructionOperands.compare(((candidate.gdObject.name_f < self:s(2) and -1) or (candidate.gdObject.name_f > self:s(2) and 1) or 0), self:p(1), 0) then
                            return not (self.inverted_pGDInstruction)
                        end
                    end
                    return self.inverted_pGDInstruction
                end
                return not rawequal(self.inverted_pGDInstruction, GDInstructionOperands.compare(((self:s(0) < self:s(2) and -1) or (self:s(0) > self:s(2) and 1) or 0), self:p(1), 0))
            elseif switch_value == "TimerPaused" then
                return not rawequal(self.inverted_pGDInstruction, self.state:timerPaused(self:s(1)))
            elseif switch_value == "PauseTimer" then
                self.state:pauseTimer(self:s(1), true)
                return true
            elseif switch_value == "UnPauseTimer" then
                self.state:pauseTimer(self:s(1), false)
                return true
            elseif switch_value == "RepeatEveryXSeconds::Repeat" then
                return not rawequal(self.inverted_pGDInstruction, self.state:repeatEvery(self:s(1), self:n(2)))
            elseif switch_value == "Timer" then
                return not rawequal(self.inverted_pGDInstruction, (self.state:timerSeconds(self:s(2)) >= self:n(1)))
            elseif switch_value == "KeyFromTextReleased" then
                return not rawequal(self.inverted_pGDInstruction, self.state:justReleased(self:s(1)))
            elseif switch_value == "CompareTimer" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.state:timerSeconds(self:s(1)), 2))
            elseif switch_value == "Inventories::HasItem" then
                item = self:s(2)
                itemCount = "Inventories." .. require("allbinary_java").to_string(self:s(1)) .. "." .. require("allbinary_java").to_string(item) .. ".Count"
                return not rawequal(self.inverted_pGDInstruction, (not (item:isEmpty()) and self.variables:has(self.scene, itemCount) and ((self.variables:get(self.scene, itemCount)) + 0.0) > 0.0))
            elseif switch_value == "Inventories::AddItem" or switch_value == "Inventories::RemoveItem" then
                return self.behaviorExpressions_pGDInstruction:get(self.type_pGDInstruction):processExtensionParams({"", self:s(1), self:s(2)}, java_typed_array("I", java_new_array(0, 3)), java_typed_array("J", java_new_array(0, 3)), java_typed_array("F", java_new_array(0.0, 3)))
            elseif switch_value == "Sticker::IsStuck" or switch_value == "Sticker::Sticker::IsStuck" then
                do
                    local first = (function() if (self.type_pGDInstruction == "Sticker::IsStuck") then return 1 else return 0 end end)()
                    self:collect(self:p(first), self.selection)
                    local parents = ArrayList.new()
                    self:collect(self:p((((first + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), parents)
                    if self.resultNode_pGDInstruction >= 0 then
                        local matches = self.state:picks(self.resultNode_pGDInstruction)
                        matches:reset()
                        local found = false
                        for java_i_N154437, child in require("allbinary_java").each(self.selection) do
                            matches:consider(child)
                            local attached = false
                            for java_i_N154503, parent in require("allbinary_java").each(parents) do
                                if self.state:attached(child, parent) then
                                    attached = true
                                    break
                                end
                            end
                            if not rawequal(attached, self.inverted_pGDInstruction) then
                                matches:include(child)
                                found = true
                            end
                        end
                        return found
                    end
                    for java_i_N154771, child in require("allbinary_java").each(self.selection) do
                        for java_i_N154779, parent in require("allbinary_java").each(parents) do
                            if self.state:attached(child, parent) then
                                return not (self.inverted_pGDInstruction)
                            end
                        end
                    end
                    return self.inverted_pGDInstruction
                end
            elseif switch_value == "Distance" then
                if self.distanceTargets_pGDInstruction then
                    return self:selectDistanceTargets()
                end
                if self.resultNode_pGDInstruction >= 0 then
                    return self:objects(name, index, picked)
                end
                self:collect(name, self.selection)
                destinationsForDistance = ArrayList.new()
                self:collect(self:p(1), destinationsForDistance)
                distanceLimit = self:n(2)
                for java_i_N155272, from in require("allbinary_java").each(self.selection) do
                    do
                    if from:isDestroyed() then
                        goto continue_N155272
                    end
                    for java_i_N155310, to in require("allbinary_java").each(destinationsForDistance) do
                        do
                        if rawequal(from, to) or to:isDestroyed() then
                            goto continue_N155310
                        end
                        local dx = ((((to.gdObject:CenterX() - from.gdObject:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                        local dy = ((((to.gdObject:CenterY() - from.gdObject:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                        if not rawequal(self.inverted_pGDInstruction, (math.sqrt(dx * dx + dy * dy) < distanceLimit)) then
                            self:pick(picked, from)
                            return true
                        end
                        end
                        ::continue_N155310::
                    end
                    end
                    ::continue_N155272::
                end
                return false
            elseif switch_value == "LinkTools::LinkPathFinding::MoveTo" or switch_value == "LinkTools::LinkPathFinding::ForgetPath" or switch_value == "LinkTools::LinkPathFinding::HasReachedNode" or switch_value == "LinkTools::LinkPathFinding::HasReachedDestination" or switch_value == "LinkTools::LinkPathFinding::IsMoving" then
                return not rawequal(self.inverted_pGDInstruction, GDLinkedGrid.pathAction(self, string.sub(self.type_pGDInstruction, (self.type_pGDInstruction:lastIndexOf("::") + 2) + 1)))
            elseif switch_value == "LinkTools::CanReach" then
                return self:canReach(picked)
            elseif switch_value == "LinkTools::CanReachWithMaxWeight" or switch_value == "LinkTools::CanReachWithMaxLength" then
                return not rawequal(self.inverted_pGDInstruction, GDLinkedGrid.reach(self, self.resultNode_pGDInstruction, (self.type_pGDInstruction == "LinkTools::CanReachWithMaxWeight")))
            elseif switch_value == "Isometry::SnapObjectToIsometricVirtualGrid" then
                return GDLinkedGrid.snap(self)
            elseif switch_value == "LinkTools::LinkIsometricRectangularNeighbors" then
                return GDLinkedGrid.linkIsometric(self)
            elseif switch_value == "MinesweeperFunctions::CalculateGridNeighbors" then
                return self:calculateGridNeighbors()
            elseif switch_value == "LinkTools::LinkHexagonalNeighbors" then
                return self:linkHexagonalNeighbors(picked)
            elseif switch_value == "LinkedObjects::PickObjectsLinkedTo" then
                self:collect(self:p(1), self.selection)
                sources = ArrayList.new()
                self:collect(self:p(2), sources)
                if not (sources:isEmpty()) and (picked.n or #picked) > 0 then
                    local source = self:sourceLayer(sources)
                    sources:clear()
                    sources:add(source)
                end
                linked = self.state:picks(self.resultNode_pGDInstruction)
                linked:reset()
                foundLink = false
                for java_i_N156708, candidate in require("allbinary_java").each(self.selection) do
                    linked:consider(candidate)
                    for java_i_N156747, source in require("allbinary_java").each(sources) do
                        if candidate.linkedGDGameLayerList:contains(source) or source.linkedGDGameLayerList:contains(candidate) then
                            linked:include(candidate)
                            if not (foundLink) then
                                self:pick(picked, candidate)
                            end
                            foundLink = true
                            break
                        end
                    end
                end
                return not rawequal(self.inverted_pGDInstruction, foundLink)
            elseif switch_value == "LinkedObjects::RemoveLinkBetween" then
                self:collect(self:p(1), self.selection)
                linkedPartners = ArrayList.new()
                self:collect(self:p(2), linkedPartners)
                for java_i_N157233, source in require("allbinary_java").each(self.selection) do
                    for java_i_N157241, partner in require("allbinary_java").each(linkedPartners) do
                        source.linkedGDGameLayerList:remove(partner)
                        partner.linkedGDGameLayerList:remove(source)
                    end
                end
                return true
            elseif switch_value == "LinkedObjects::RemoveAllLinksOf" then
                self:collect(self:p(1), self.selection)
                for java_i_N157483, selectedOwner in require("allbinary_java").each(picked) do
                    if not rawequal(selectedOwner, nil) and self.selection:contains(selectedOwner) then
                        self.selection:clear()
                        self.selection:add(selectedOwner)
                        break
                    end
                end
                for java_i_N157654, linkedOwner in require("allbinary_java").each(self.selection) do
                    GDInstruction.unlinkAll(linkedOwner)
                end
                return true
            elseif switch_value == "RectangleMovement::MoveToNearestCorner" or switch_value == "RectangleMovement::MoveAlongBorderOfObject" then
                return self:followRectangleBorder(picked)
            elseif switch_value == "LinkedObjects::LinkObjects" then
                self:collect(self:p(1), self.selection)
                if self.createdOrbitTarget_pGDInstruction and self.selection:size() > 1 then
                    self.selection:subList(0, self.selection:size() - 1):clear()
                end
                partners = ArrayList.new()
                self:collect(self:p(2), partners)
                if (self.instanceFilters.n or #self.instanceFilters) > 0 and rawequal((picked.n or #picked), 1) then
                    GDInstruction.restrictLinkSource(self.selection, picked[1])
                    GDInstruction.restrictLinkSource(partners, picked[1])
                end
                if self.nearestNode >= 0 and self.state.nearestByNode:containsKey(self.nearestNode) then
                    local nearest = self.state.nearestByNode:get(self.nearestNode)
                    if self.selection:contains(nearest) then
                        self.selection:clear()
                        self.selection:add(nearest)
                    end
                    if partners:contains(nearest) then
                        partners:clear()
                        partners:add(nearest)
                    end
                end
                for java_i_N158596, first in require("allbinary_java").each(self.selection) do
                    for java_i_N158604, second in require("allbinary_java").each(partners) do
                        GDInstruction.link(first, second)
                    end
                end
                return true
            elseif switch_value == "CharacterMovement::ChooseAnimationDirection" then
                return self:objects(self:p(1), index, picked)
            elseif switch_value == "PickRandomInstance" or switch_value == "AjoutHasard" then
                return self:objects((function() if (#self:p(1) == 0) then return name else return self:p(1) end end)(), index, picked)
            elseif switch_value == "ObjectStack::Contains" or switch_value == "ObjectStack::ContainsAt" or switch_value == "ObjectStack::HasOnTop" or switch_value == "ObjectStack::ContainsBetween" then
                return self:objects(self:p(3), index, picked)
            elseif switch_value == "SnapToGrid::SnapObjectToVirtualGrid" then
                return self:objects(self:p(1), index, picked)
            elseif switch_value == "AjoutObjConcern" or switch_value == "PickAllInstances" then
                self:collect((function() if (#self:p(1) == 0) then return name else return self:p(1) end end)(), self.selection)
                return not (self.inverted_pGDInstruction)
            elseif switch_value == "Raycaster3D::RaycastFromCameraCenter" then
                return not rawequal(self.inverted_pGDInstruction, self:castViewRay(picked))
            elseif switch_value == "SceneInstancesCount" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self:countInstances(self:p(1), false), 2))
            elseif switch_value == "BuiltinCommonInstructions::CompareNumbers" or switch_value == "Egal" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self:n(0), 1))
            elseif switch_value == "RenderToSprite::RenderObject" then
                do
                    self:collect(self:p(1), self.selection)
                    if self.selection:isEmpty() then
                        return false
                    end
                    local sprites = ArrayList.new()
                    self:collect(self:p(2), sprites)
                    if sprites:isEmpty() then
                        return false
                    end
                    local target = (function() if self.createdOrbitTarget_pGDInstruction then return sprites:get(sprites:size() - 1) else return self:sourceLayer(sprites) end end)()
                    return self.state:renderStroke(self:sourceLayer(self.selection), target)
                end
            elseif switch_value == "AllBinaryProject::Show" then
                do
                    self:collect(self:p(1), self.selection)
                    if self.selection:isEmpty() then
                        return true
                    end
                    local canvas = self:pickedViewLayer()
                    if rawequal(canvas.renderView, GDRenderView.EMPTY) then
                        canvas.renderView = GDRenderView.new()
                    end
                    canvas.renderView:showProject(self:s(2), java_int(self:n(3)), java_int(self:n(4)))
                    return true
                end
            elseif switch_value == "RenderToSprite::RenderScene" then
                do
                    self:collect(self:p(1), self.selection)
                    if self.selection:isEmpty() then
                        return true
                    end
                    local target = self:pickedViewLayer()
                    if rawequal(target.renderView, GDRenderView.EMPTY) then
                        target.renderView = GDRenderView.new()
                    end
                    target.renderView:capture(self.state.layerManager, self.state:cameraLeft(""), self.state:cameraTop(""), self.util:SceneWindowWidth(), self.util:SceneWindowHeight(), self:p(2))
                    return true
                end
            elseif switch_value == "FixCamera" then
                do
                    self:collect(self:p(1), self.selection)
                    if self.selection:isEmpty() then
                        return true
                    end
                    local focus = self:pickedViewLayer().gdObject
                    local camera = self:s(6)
                    local width = self.util:SceneWindowWidth()
                    local height = self.util:SceneWindowHeight()
                    local left = math.max(java_int(self:n(2)), math.min((((java_int(self:n(4)) - width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((focus:X() + java_idiv(((((focus.width - width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
                    local top = math.max(java_int(self:n(3)), math.min((((java_int(self:n(5)) - height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((focus:Y() + java_idiv(((((focus.height - height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
                    self.state:centerWorldView(camera, left, top)
                    return true
                end
            elseif switch_value == "CentreCamera" or switch_value == "CenterCameraOnObject" then
                self:collect(self:p(1), self.selection)
                if not (self.selection:isEmpty()) then
                    local focus = self.selection:get(0).gdObject
                    local camera = self:s(3)
                    local left = (((focus:X() + java_idiv(focus.width, 2) - java_idiv(self.util:SceneWindowWidth(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local top = (((focus:Y() + java_idiv(focus.height, 2) - java_idiv(self.util:SceneWindowHeight(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    if self.roomView_pGDInstruction then
                        self.state:centerWorldView(camera, left, top)
                        return true
                    end
                    local physicsTarget = self.state:hasPhysics() and self.state:physics():hasAnchor(self.selection:get(0), "Center")
                    if physicsTarget and ((string.lower(("yes")) == string.lower(self:p(2))) or (string.lower(("true")) == string.lower(self:p(2)))) then
                        self.state:physics():followCamera(camera, self.selection:get(0))
                    end
                    if self.state:usesGroupCamera(camera) or self.state.platforms:hasBodies() or self.state.topDown:usesGrid(self.selection:get(0)) or self.state:hasPhysics() then
                        self.state:centerWorldView(camera, left, top)
                    else
                        self:setCameraOrigin(camera, (self.state:cameraLeft(camera) + 0.0) + left, (((self.state:cameraTop(camera) + top) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    end
                end
                return true
            elseif switch_value == "SceneJustResumed" then
                return not rawequal(self.inverted_pGDInstruction, self.state.resumed)
            elseif switch_value == "WithThreeJS::Rotate3DCameraLikeHead" then
                sign = (function() if (("-") == self:p(1)) then return -(1) else return 1 end end)()
                if (("=") == self:p(1)) then
                    self.state.cameraPitch = 0.0
                    self.state.cameraYaw = 0.0
                end
                if not ((#self:p(2) == 0)) then
                    self.state.cameraPitch = self.state.cameraPitch + ((sign + 0.0) * self:n(2))
                end
                if not ((#self:p(3) == 0)) then
                    self.state.cameraYaw = self.state.cameraYaw + ((sign + 0.0) * self:n(3))
                end
                return true
            elseif switch_value == "ChangeTimeScale" then
                scale = self:n(1)
                if scale >= 0.0 and require("java.lang.Double").isFinite(scale) then
                    self.state.timeScale = scale
                end
                return true
            elseif switch_value == "ChangeLayerTimeScale" then
                layerScale = self:n(2)
                if layerScale >= 0.0 and require("java.lang.Double").isFinite(layerScale) then
                    self.state.layerTimeScale:put(self:s(1), layerScale)
                end
                return true
            elseif switch_value == "TimeScale" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.state.timeScale, 1))
            elseif switch_value == "CameraCenterX" then
                return not rawequal(self.inverted_pGDInstruction, self:matches((self.state:cameraLeft(self:s(3)) + 0.0) + (self.util:SceneWindowWidth() + 0.0) / 2.0, 1))
            elseif switch_value == "CameraCenterY" then
                return not rawequal(self.inverted_pGDInstruction, self:matches((self.state:cameraTop(self:s(3)) + 0.0) + (self.util:SceneWindowHeight() + 0.0) / 2.0, 1))
            elseif switch_value == "LayerTimeScale" then
                return not rawequal(self.inverted_pGDInstruction, self:matches(self.state.layerTimeScale:getOrDefault(self:s(1), 1.0), 2))
            else
                return self:objects(name, index, picked)
            end
            ::switch_N118996::
        end
end
function GDInstruction:execute(...)
    local count = select("#", ...)
    if count == 0 then return self:execute_j0(...) end
    if count == 2 then return self:execute_j2(...) end
    local parent = getmetatable(GDInstruction).__index
    if parent.execute then return parent.execute(self, ...) end
    error("No method execute takes " .. count .. " arguments")
end
GDInstruction.execute__jdispatcher = GDInstruction.execute


function GDInstruction:withNumberFilter(name, operator, value, inverted)
        self.numberFilters_pGDInstruction:add({name, operator, value, tostring(inverted)})
        return self
end
java_overload(GDInstruction, "withNumberFilter", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") and (java_a3 == nil or type(java_a3) == "string") and type(java_a4) == "boolean" end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:String,BOOLEAN:")


-- throws Exception
function GDInstruction:matchesNumbers(anyType)
        for java_i_N164262, filter in require("allbinary_java").each(self.numberFilters_pGDInstruction) do
            local value = self:numericVariable(anyType, filter[1])
            if rawequal((string.lower(tostring(filter[4])) == "true"), GDInstructionOperands.compare(value, filter[2], self:number(filter[3]))) then
                return false
            end
        end
        return true
end
java_overload(GDInstruction, "matchesNumbers", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) end, "ClassOrInterfaceType:GDObject")


function GDInstruction:withStringFilter(name, operator, text, inverted)
        self.stringFilters_pGDInstruction:add({name, operator, text, tostring(inverted)})
        return self
end
java_overload(GDInstruction, "withStringFilter", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") and (java_a3 == nil or type(java_a3) == "string") and type(java_a4) == "boolean" end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:String,BOOLEAN:")


function GDInstruction:withCaptionFilter(operator, text, inverted)
        self.captionFilters_pGDInstruction:add({operator, text, tostring(inverted)})
        return self
end
java_overload(GDInstruction, "withCaptionFilter", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") and type(java_a3) == "boolean" end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String,BOOLEAN:")


-- throws Exception
function GDInstruction:matchesCaptions(layer)
        for java_i_N165155, filter in require("allbinary_java").each(self.captionFilters_pGDInstruction) do
            local comparison = ((layer:Text() < self:text(filter[2]) and -1) or (layer:Text() > self:text(filter[2]) and 1) or 0)
            if rawequal((string.lower(tostring(filter[3])) == "true"), GDInstructionOperands.compare(comparison, filter[1], 0)) then
                return false
            end
        end
        return true
end
java_overload(GDInstruction, "matchesCaptions", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:matchesStrings(anyType)
        for java_i_N165477, filter in require("allbinary_java").each(self.stringFilters_pGDInstruction) do
            local stored = (function() if self.variables:has(anyType, filter[1]) then return require("allbinary_java").to_string(self.variables:get(anyType, filter[1])) else return "" end end)()
            if rawequal((string.lower(tostring(filter[4])) == "true"), GDInstructionOperands.compare(stored:compareTo(self:text(filter[3])), filter[2], 0)) then
                return false
            end
        end
        return true
end
java_overload(GDInstruction, "matchesStrings", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) end, "ClassOrInterfaceType:GDObject")


function GDInstruction:withAccumulatedForce()
        self.accumulatedForce_pGDInstruction = true
        return self
end
java_overload(GDInstruction, "withAccumulatedForce", 0, nil, "")


function GDInstruction:withBehaviorAction(node, ...)
        local defaults = (function(...) local java_n, java_a = select("#", ...), ... if java_n == 1 and type(java_a) == "table" and getmetatable(java_a) == nil then return java_a end return table.pack(...) end)(...)
        self.behaviorAction_pGDInstruction = true
        self.behaviorExpressions_pGDInstruction:put(self.type_pGDInstruction, node)
        self.behaviorDefaults_pGDInstruction = defaults
        return self
end


function GDInstruction:withHealthDefaults(initial, maximum)
        self.healthDefaults_pGDInstruction = {{"Health", "Number", initial}, {"CurrentHealth", "Number", initial}, {"MaxHealth", "Number", maximum}}
        return self
end
java_overload(GDInstruction, "withHealthDefaults", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:String,ClassOrInterfaceType:String")


function GDInstruction:withSwipe(seconds, distance)
        seconds = seconds + 0.0
        distance = distance + 0.0
        self.swipeSeconds_pGDInstruction = seconds
        self.swipeDistance_pGDInstruction = distance
        return self
end
java_overload(GDInstruction, "withSwipe", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "DOUBLE:,DOUBLE:")


function GDInstruction:withBehaviorExpression(function_, node)
        self.behaviorExpressions_pGDInstruction:put(function_, node)
        return self
end
java_overload(GDInstruction, "withBehaviorExpression", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and (java_a2 == nil or java_is(java_a2, "GDNode")) end, "ClassOrInterfaceType:String,ClassOrInterfaceType:GDNode")


-- throws Exception
function GDInstruction:behaviorValue(layer, function_, argument)
        local name = function_:replace("::this.gdUtil.", "::")
        if ("::JoystickAngle" == "" or string.sub(name, -#"::JoystickAngle") == "::JoystickAngle") then
            return self.state:joystick(layer, true)
        end
        if ("::JoystickForce" == "" or string.sub(name, -#"::JoystickForce") == "::JoystickForce") then
            return self.state:joystick(layer, false)
        end
        if (".ObjectStack::Height" == "" or string.sub(name, -#".ObjectStack::Height") == ".ObjectStack::Height") then
            return (self.state:stack(layer):size() + 0.0)
        end
        if (".ObjectStack::HeightOf" == "" or string.sub(name, -#".ObjectStack::HeightOf") == ".ObjectStack::HeightOf") then
            local elements = ArrayList.new()
            self:collect(argument:trim(), elements)
            if elements:isEmpty() then
                return (-(1) + 0.0)
            end
            local stack = self.state:stack(layer)
            if self.selected < self.selection:size() and elements:contains(self.selection:get(self.selected)) then
                return (stack:indexOf(self.selection:get(self.selected)) + 0.0)
            end
            return (stack:indexOf(self:sourceLayer(elements)) + 0.0)
        end
        if (".ObjectSpawner::SpawnerCapacity" == "" or string.sub(name, -#".ObjectSpawner::SpawnerCapacity") == ".ObjectSpawner::SpawnerCapacity") then
            return (self.state:spawner(layer).capacity + 0.0)
        end
        if (".ObjectSpawner::SpawnPeriod" == "" or string.sub(name, -#".ObjectSpawner::SpawnPeriod") == ".ObjectSpawner::SpawnPeriod") then
            return self.state:spawner(layer).period
        end
        if ("::AimingAngle" == "" or string.sub(name, -#"::AimingAngle") == "::AimingAngle") or (string.find(name, ".PlayingCard::", 1, true) ~= nil) then
            return java_super(GDInstructionOperands, "behaviorValue", 3)(self, layer, function_, argument)
        end
        local expression = self.behaviorExpressions_pGDInstruction:get(name)
        if rawequal(expression, nil) then
            return java_super(GDInstructionOperands, "behaviorValue", 3)(self, layer, function_, argument)
        end
        local behavior = string.sub(name, (((string.find(name, ".", 1, true) or 0) - 1) + 1) + 1, ((string.find(name, "::", 1, true) or 0) - 1))
        local arguments = (function() if argument:isEmpty() then return {"", layer, behavior} else return {"", layer, behavior, self:number(argument)} end end)()
        expression:processExtensionParams(arguments, java_typed_array("I", java_new_array(0, (arguments.n or #arguments))), java_typed_array("J", java_new_array(0, (arguments.n or #arguments))), java_typed_array("F", java_new_array(0.0, (arguments.n or #arguments))))
        return ((expression:getReturnValue()) + 0.0)
end
java_overload(GDInstruction, "behaviorValue", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and (java_a2 == nil or type(java_a2) == "string") and (java_a3 == nil or type(java_a3) == "string") end, "ClassOrInterfaceType:GDGameLayer,ClassOrInterfaceType:String,ClassOrInterfaceType:String")


function GDInstruction:withButtonFilter(type, inverted)
        self.buttonFilter_pGDInstruction = type
        self.buttonInverted_pGDInstruction = inverted
        return self
end
java_overload(GDInstruction, "withButtonFilter", 2, function(java_a1, java_a2) return true and (java_a1 == nil or type(java_a1) == "string") and type(java_a2) == "boolean" end, "ClassOrInterfaceType:String,BOOLEAN:")


-- throws Exception
function GDInstruction:buttonMatches(layer, type)
        if not (self.state:layerVisible(layer.gdObject.gdLayerName)) then
            return false
        end
        if ("::IsClicked" == "" or string.sub(type, -#"::IsClicked") == "::IsClicked") then
            return self.state:clicked(layer)
        end
        if ("::IsPressed" == "" or string.sub(type, -#"::IsPressed") == "::IsPressed") then
            return self.state:pressing(layer)
        end
        if ("::IsPressedOutside" == "" or string.sub(type, -#"::IsPressedOutside") == "::IsPressedOutside") then
            return self.state:pressedOutside(layer)
        end
        local over = self.state:hovered(layer, self.util:MouseX(), self.util:MouseY())
        if ("::IsHovered" == "" or string.sub(type, -#"::IsHovered") == "::IsHovered") then
            return over and not (self.state:pressing(layer))
        end
        return not (over) and not (self.state:pressing(layer)) and not (self.state:pressedOutside(layer))
end
java_overload(GDInstruction, "buttonMatches", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:GDGameLayer,ClassOrInterfaceType:String")


function GDInstruction:withPointerSelection(name)
        self.pointerSelection = name
        return self
end
java_overload(GDInstruction, "withPointerSelection", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")


function GDInstruction:withCollisionOrigin(x, y)
        x = x + 0.0
        y = y + 0.0
        self.originX_pGDInstruction = x
        self.originY_pGDInstruction = y
        return self
end
java_overload(GDInstruction, "withCollisionOrigin", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "DOUBLE:,DOUBLE:")


function GDInstruction:withPointerSource()
        self.pointerSource = true
        return self
end
java_overload(GDInstruction, "withPointerSource", 0, nil, "")


function GDInstruction:withPointerFilter()
        self.pointerFilter_pGDInstruction = true
        return self
end
java_overload(GDInstruction, "withPointerFilter", 0, nil, "")


function GDInstruction:withCreatedMarchingField(width, height)
        self.fieldCellWidth_pGDInstruction = width
        self.fieldCellHeight_pGDInstruction = height
        return self:withNewestInstance()
end
java_overload(GDInstruction, "withCreatedMarchingField", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function GDInstruction:withNewestStackMember()
        self.newestStackMember_pGDInstruction = true
        return self
end
java_overload(GDInstruction, "withNewestStackMember", 0, nil, "")


function GDInstruction:withCreatedOrbitTarget()
        return self:withNewestInstance()
end
java_overload(GDInstruction, "withCreatedOrbitTarget", 0, nil, "")


function GDInstruction:withNewestInstance()
        self.createdOrbitTarget_pGDInstruction = true
        return self
end
java_overload(GDInstruction, "withNewestInstance", 0, nil, "")


function GDInstruction:withPlatformCollisionSelection()
        self.platformCollisionSelection_pGDInstruction = true
        return self
end
java_overload(GDInstruction, "withPlatformCollisionSelection", 0, nil, "")


function GDInstruction:withIteratedCollisionTarget()
        self.iteratedCollisionTarget_pGDInstruction = true
        return self
end
java_overload(GDInstruction, "withIteratedCollisionTarget", 0, nil, "")


function GDInstruction:withCollisionSlot(slot)
        self.collisionSlot_pGDInstruction = slot
        return self
end
java_overload(GDInstruction, "withCollisionSlot", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GDInstruction.tileOverlap(map, left, top, right, bottom)
        left = left + 0.0
        top = top + 0.0
        right = right + 0.0
        bottom = bottom + 0.0
        local surfaces = map.tileSurfaces
        for i = 0, (surfaces.n or #surfaces) - 1, 4 do
            if right > ((((map:getXP() + surfaces[i + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) and bottom > ((((map:getYP() + surfaces[i + 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) and left < ((((map:getXP() + surfaces[i + 2 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) and top < ((((map:getYP() + surfaces[i + 3 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) then
                return true
            end
        end
        return false
end


-- throws Exception
function GDInstruction.intersectsTiles(map, other)
        local surfaces = other.tileSurfaces
        if rawequal(surfaces, GDGameLayer.NO_TILE_SURFACES) then
            return GDInstruction.tileOverlap(map, GDInstructionOperands.property(other.gdObject, "BoundingBoxLeft"), GDInstructionOperands.property(other.gdObject, "BoundingBoxTop"), GDInstructionOperands.property(other.gdObject, "BoundingBoxRight"), GDInstructionOperands.property(other.gdObject, "BoundingBoxBottom"))
        end
        for i = 0, (surfaces.n or #surfaces) - 1, 4 do
            if GDInstruction.tileOverlap(map, (((other:getXP() + surfaces[i + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((other:getYP() + surfaces[i + 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((other:getXP() + surfaces[i + 2 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((other:getYP() + surfaces[i + 3 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) then
                return true
            end
        end
        return false
end


function GDInstruction.orbitContact(surface, moving, contact)
        local angle = math.rad(surface:Angle())
        local cos = math.cos(angle)
        local sin = math.sin(angle)
        local dx = ((((moving:CenterX() - surface:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
        local dy = ((((moving:CenterY() - surface:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
        local c = math.abs(cos)
        local s = math.abs(sin)
        if 2.0 * math.abs(dx) > (moving.width + 0.0) + c * (surface.width + 0.0) + s * (surface.height + 0.0) or 2.0 * math.abs(dy) > (moving.height + 0.0) + s * (surface.width + 0.0) + c * (surface.height + 0.0) then
            return false
        end
        local u = dx * cos + dy * sin
        local v = dy * cos - dx * sin
        local along = ((surface.width + 0.0) + c * (moving.width + 0.0) + s * (moving.height + 0.0)) * 0.5 - math.abs(u)
        local across = ((surface.height + 0.0) + s * (moving.width + 0.0) + c * (moving.height + 0.0)) * 0.5 - math.abs(v)
        if along < 0.0 or across < 0.0 then
            return false
        end
        if rawequal((contact.n or #contact), 3) then
            local sign = require("java.lang.Math").copySign(1.0, (function() if along < across then return u else return v end end)())
            contact[1] = sign * ((function() if along < across then return cos else return -(sin) end end)())
            contact[2] = sign * ((function() if along < across then return sin else return cos end end)())
            contact[3] = java_fmin(along, across) + 1.0
        end
        return true
end


function GDInstruction.fieldContact(field, body, displacement)
        local left = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxLeft")
        local right = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxRight")
        local top = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxTop")
        local bottom = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxBottom")
        local west = 0.0
        local east = 0.0
        local north = 0.0
        local south = 0.0
        local bounds = field:hitboxes()
        for i = 0, (bounds.n or #bounds) - 1, 4 do
            do
            local x = bounds[i + 1]
            local y = bounds[i + 1 + 1]
            local endX = (((x + bounds[i + 2 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local endY = (((y + bounds[i + 3 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if right <= (x + 0.0) or left >= (endX + 0.0) or top >= (endY + 0.0) or bottom <= (y + 0.0) then
                goto continue_N174180
            end
            if rawequal((displacement.n or #displacement), 0) then
                return true
            end
            west = java_fmax(west, right - (x + 0.0))
            east = java_fmax(east, (endX + 0.0) - left)
            north = java_fmax(north, bottom - (y + 0.0))
            south = java_fmax(south, (endY + 0.0) - top)
            end
            ::continue_N174180::
        end
        if rawequal(west, 0.0) then
            return false
        end
        local dx = (function() if west < east then return -(math.ceil(west)) else return math.ceil(east) end end)()
        local dy = (function() if north < south then return -(math.ceil(north)) else return math.ceil(south) end end)()
        displacement[1] = (function() if math.abs(dx) < math.abs(dy) then return dx else return 0 end end)()
        displacement[2] = (function() if math.abs(dx) < math.abs(dy) then return 0 else return dy end end)()
        return true
end


-- throws Exception
function GDInstruction.intersects(first, second)
        if rawequal(first, second) or first:isDestroyed() or second:isDestroyed() then
            return false
        end
        if not rawequal(first.field, GDMarchingField.EMPTY) then
            return GDInstruction.fieldContact(first.field, second, GDInstruction.NO_CONTACT)
        end
        if not rawequal(second.field, GDMarchingField.EMPTY) then
            return GDInstruction.fieldContact(second.field, first, GDInstruction.NO_CONTACT)
        end
        if first:hasPathBox() and second:hasPathBox() then
            return first:pathContact(second)
        end
        local a = first.gdObject
        local b = second.gdObject
        if b.orbitSurface and rawequal(a:Angle(), 0) then
            return GDInstruction.orbitContact(b, a, GDInstruction.NO_CONTACT)
        end
        if a.orbitSurface and rawequal(b:Angle(), 0) then
            return GDInstruction.orbitContact(a, b, GDInstruction.NO_CONTACT)
        end
        if rawequal(a:Angle(), 0) and rawequal(b:Angle(), 0) and a.width > 0 and a.height > 0 and b.width > 0 and b.height > 0 then
            if (a:collisionParts().n or #a:collisionParts()) > 0 and rawequal((b:collisionParts().n or #b:collisionParts()), 0) then
                return a:intersectsCenteredParts(b)
            end
            if (b:collisionParts().n or #b:collisionParts()) > 0 and rawequal((a:collisionParts().n or #a:collisionParts()), 0) then
                return b:intersectsCenteredParts(a)
            end
        end
        if a.width > 0 and b.width > 0 and a.height > 0 and b.height > 0 and (GDInstructionOperands.property(a, "BoundingBoxRight") < GDInstructionOperands.property(b, "BoundingBoxLeft") or GDInstructionOperands.property(b, "BoundingBoxRight") < GDInstructionOperands.property(a, "BoundingBoxLeft") or GDInstructionOperands.property(a, "BoundingBoxBottom") < GDInstructionOperands.property(b, "BoundingBoxTop") or GDInstructionOperands.property(b, "BoundingBoxBottom") < GDInstructionOperands.property(a, "BoundingBoxTop")) then
            return false
        end
        if not rawequal(first.tileSurfaces, GDGameLayer.NO_TILE_SURFACES) then
            return GDInstruction.intersectsTiles(first, second)
        end
        if not rawequal(second.tileSurfaces, GDGameLayer.NO_TILE_SURFACES) then
            return GDInstruction.intersectsTiles(second, first)
        end
        if rawequal(b.width, 0) and rawequal(b.height, 0) and a.width > 0 and a.height > 0 then
            return second:getCollidableInferface():isCollision(second, first)
        end
        return first:getCollidableInferface():isCollision(first, second)
end


function GDInstruction.restrictLinkSource(layers, source)
        if layers:contains(source) then
            layers:clear()
            layers:add(source)
        end
end


-- throws Exception
function GDInstruction:followRectangleBorder(picked)
        self:collect(self:p(1), self.selection)
        if rawequal((picked.n or #picked), 1) then
            GDInstruction.restrictLinkSource(self.selection, picked[1])
        end
        local centers = ArrayList.new()
        self:collect(self:p(3), centers)
        local chooseCorner = (self.type_pGDInstruction == "RectangleMovement::MoveToNearestCorner")
        for java_i_N178164, moving in require("allbinary_java").each(self.selection) do
            do
            if moving:isDestroyed() or rawequal(moving.rectanglePath, GDRectanglePath.EMPTY) then
                goto continue_N178164
            end
            local selectedCenter = -(1)
            local distance = (require("java.lang.Double").POSITIVE_INFINITY + 0.0)
            for i = 0, centers:size() - 1 do
                do
                local center = centers:get(i)
                if rawequal(moving, center) or center:isDestroyed() then
                    goto continue_N178315
                end
                if moving.linkedGDGameLayerList:contains(center) then
                    selectedCenter = i
                    break
                end
                local nextDistance = GDInstructionOperands.distanceToClosestEdge(center, moving)
                if nextDistance < distance then
                    distance = nextDistance
                    selectedCenter = i
                end
                end
                ::continue_N178315::
            end
            if selectedCenter < 0 then
                goto continue_N178164
            end
            local center = centers:get(selectedCenter)
            if not (moving.linkedGDGameLayerList:contains(center)) then
                GDInstruction.link(moving, center)
                self.variables:set(moving.gdObject, "__RectangleMovement.Linked", true)
                self.variables:set(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", distance)
            end
            local path = moving.rectanglePath
            path:set("SetLeft", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft"))
            path:set("SetRight", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight"))
            path:set("SetTop", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop"))
            path:set("SetBottom", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom"))
            if chooseCorner then
                path:nearestCorner(GDInstructionOperands.movingCenter(moving, true), GDInstructionOperands.movingCenter(moving, false))
            end
            end
            ::continue_N178164::
        end
        return true
end
java_overload(GDInstruction, "followRectangleBorder", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")


function GDInstruction:withUnlinkOnDelete()
        self.unlinkOnDelete_pGDInstruction = true
        return self
end
java_overload(GDInstruction, "withUnlinkOnDelete", 0, nil, "")


-- throws Exception
function GDInstruction.unlinkAll(owner)
        local links = owner.linkedGDGameLayerList
        for n = links:size() - 1, 0, -1 do
            local partner = links:get(n)
            partner.linkedGDGameLayerList:remove(owner)
        end
        links:clear()
end


-- throws Exception
function GDInstruction.link(first, second)
        if rawequal(first, second) or first:isDestroyed() or second:isDestroyed() then
            return
        end
        if not (first.linkedGDGameLayerList:contains(second)) then
            first.linkedGDGameLayerList:add(second)
        end
        if not (second.linkedGDGameLayerList:contains(first)) then
            second.linkedGDGameLayerList:add(first)
        end
end


function GDInstruction.bombCoordinate(position)
        return ((((((java_round_l((position + 0.0) / (GDInstruction.BOMB_CELL + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) * GDInstruction.BOMB_CELL) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


-- throws Exception
function GDInstruction:canPutBomb(player)
        local settings = "__behavior." .. require("allbinary_java").to_string(self:p(1)) .. "."
        local capacity = java_int(self:numericVariable(player.gdObject, require("allbinary_java").to_string(settings) .. "BombCapacity"))
        local id = java_int(self:numericVariable(player.gdObject, require("allbinary_java").to_string(settings) .. "Id"))
        local x = GDInstruction.bombCoordinate(player.gdObject:X())
        local y = GDInstruction.bombCoordinate(player.gdObject:Y())
        self:collectScene(self:p(2), self.state.bombCandidates)
        local owned = 0
        for java_i_N181027, bomb in require("allbinary_java").each(self.state.bombCandidates) do
            do
            if bomb:isDestroyed() then
                goto continue_N181027
            end
            if rawequal(bomb.gdObject:X(), x) and rawequal(bomb.gdObject:Y(), y) then
                return false
            end
            if rawequal(self:numericVariable(bomb.gdObject, "__behavior." .. require("allbinary_java").to_string(self:p(3)) .. ".PlayerId"), (id + 0.0)) then
                owned = (((owned + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            end
            ::continue_N181027::
        end
        return owned < capacity
end
java_overload(GDInstruction, "canPutBomb", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:putBomb(player)
        local factory = self.namedObjects_pGDInstruction:get(self:p(2))
        if rawequal(factory, nil) or not (self:canPutBomb(player)) then
            return
        end
        local settings = "__behavior." .. require("allbinary_java").to_string(self:p(1)) .. "."
        local id = java_int(self:numericVariable(player.gdObject, require("allbinary_java").to_string(settings) .. "Id"))
        local range = java_int(self:numericVariable(player.gdObject, require("allbinary_java").to_string(settings) .. "BombRange"))
        local x = GDInstruction.bombCoordinate(player.gdObject:X())
        local y = GDInstruction.bombCoordinate(player.gdObject:Y())
        local bomb = factory:create(self.state, x, y, "")
        local behavior = "__behavior." .. require("allbinary_java").to_string(self:p(3)) .. "."
        self.variables:set(bomb.gdObject, require("allbinary_java").to_string(behavior) .. "PlayerId", id)
        self.variables:set(bomb.gdObject, require("allbinary_java").to_string(self:p(3)) .. "::PlayerId", id)
        self.variables:set(bomb.gdObject, require("allbinary_java").to_string(behavior) .. "ExplosionRange", range)
        self.variables:set(bomb.gdObject, "IsOverlaping." .. require("allbinary_java").to_string(id), true)
        self.state:resetObjectTimer(bomb, "Detonator")
        bomb.gdObject.zOrder = (((bomb.gdObject.placementDepthBase + y + GDInstruction.BOMB_DEPTH) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        bomb:moveDXYZ(0, 0, (((bomb.gdObject.zOrder - bomb:getZP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        self.state:updateDepth(bomb)
end
java_overload(GDInstruction, "putBomb", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:bombContact(player, allow)
        local key = "IsOverlaping." .. require("allbinary_java").to_string(java_int(self:numericVariable(player.gdObject, "__behavior." .. require("allbinary_java").to_string(self:p(1)) .. ".Id")))
        self:collectScene(self:p(2), self.state.bombCandidates)
        for java_i_N182835, bomb in require("allbinary_java").each(self.state.bombCandidates) do
            do
            if bomb:isDestroyed() then
                goto continue_N182835
            end
            local touching = GDInstruction.intersects(player, bomb)
            if allow then
                if touching then
                    self.variables:set(bomb.gdObject, key, true)
                end
                goto continue_N182835
            end
            if require("allbinary_java").equals(true, self.variables:get(bomb.gdObject, key)) then
                local distance = require("java.lang.Math").hypot((((player.gdObject:CenterX() - bomb.gdObject:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((player.gdObject:CenterY() - bomb.gdObject:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                if distance <= (GDInstruction.BOMB_CLEARANCE + 0.0) then
                    goto continue_N182835
                end
                self.variables:set(bomb.gdObject, key, false)
            end
            if touching then
                self.state.topDown:separate(player, bomb)
            end
            end
            ::continue_N182835::
        end
end
java_overload(GDInstruction, "bombContact", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "boolean" end, "ClassOrInterfaceType:GDGameLayer,BOOLEAN:")


-- throws Exception
function GDInstruction:calculateGridNeighbors()
        self:collect(self:p(1), self.selection)
        local neighbors = ArrayList.new()
        self:collect(self:p(2), neighbors)
        for java_i_N183723, cell in require("allbinary_java").each(self.selection) do
            do
            if cell:isDestroyed() then
                goto continue_N183723
            end
            local tile = cell.gdObject
            local centerX = tile:CenterX()
            local centerY = tile:CenterY()
            local count = 0
            for row = -(1), 1 do
                for column = -(1), 1 do
                    local x = (((centerX + column * tile.width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local y = (((centerY + row * tile.width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    for java_i_N184090, neighbor in require("allbinary_java").each(neighbors) do
                        do
                        if rawequal(neighbor, cell) or neighbor:isDestroyed() then
                            goto continue_N184090
                        end
                        if self:linkPoint(neighbor, (x + 0.0) + self.originX_pGDInstruction * math.abs(neighbor.gdObject.scaleX), (y + 0.0) + self.originY_pGDInstruction * math.abs(neighbor.gdObject.scaleY)) then
                            count = (((count + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                            break
                        end
                        end
                        ::continue_N184090::
                    end
                end
            end
            self.variables:set(tile, GDInstructionOperands.GRID_NEIGHBORS, count)
            end
            ::continue_N183723::
        end
        return true
end
java_overload(GDInstruction, "calculateGridNeighbors", 0, nil, "")


-- throws Exception
function GDInstruction:linkHexagonalNeighbors(picked)
        self:collect(self:p(1), self.selection)
        if rawequal((picked.n or #picked), 1) then
            GDInstruction.restrictLinkSource(self.selection, picked[1])
        end
        local neighbors = ArrayList.new()
        self:collect(self:p(2), neighbors)
        local width = self:n(3)
        local row = self:n(4) * 0.75
        for java_i_N185018, source in require("allbinary_java").each(self.selection) do
            do
            if source:isDestroyed() then
                goto continue_N185018
            end
            for java_i_N185056, neighbor in require("allbinary_java").each(neighbors) do
                do
                if rawequal(neighbor, source) or neighbor:isDestroyed() then
                    goto continue_N185056
                end
                local x = (source.gdObject:X() + 0.0) + self.originX_pGDInstruction * math.abs(neighbor.gdObject.scaleX)
                local y = (source.gdObject:Y() + 0.0) + self.originY_pGDInstruction * math.abs(neighbor.gdObject.scaleY)
                if self:linkPoint(neighbor, x + width, y) or self:linkPoint(neighbor, x - width, y) or self:linkPoint(neighbor, x + width / 2.0, y + row) or self:linkPoint(neighbor, x - width / 2.0, y + row) or self:linkPoint(neighbor, x + width / 2.0, y - row) or self:linkPoint(neighbor, x - width / 2.0, y - row) then
                    GDInstruction.link(source, neighbor)
                end
                end
                ::continue_N185056::
            end
            end
            ::continue_N185018::
        end
        return true
end
java_overload(GDInstruction, "linkHexagonalNeighbors", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")


function GDInstruction:linkPoint(neighbor, x, y)
        x = x + 0.0
        y = y + 0.0
        return self.state.platforms:contains(neighbor, (((java_round_l(x)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l(y)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
end
java_overload(GDInstruction, "linkPoint", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:GDGameLayer,DOUBLE:,DOUBLE:")


-- throws Exception
function GDInstruction:canReach(picked)
        local result = self.state:picks(self.resultNode_pGDInstruction)
        result:reset()
        self:collectScene(self:p(1), self.selection)
        for java_i_N186326, candidate in require("allbinary_java").each(self.selection) do
            result:consider(candidate)
        end
        self:collect(self:p(1), self.selection)
        local remaining = IdentityHashMap.new()
        for java_i_N186523, candidate in require("allbinary_java").each(self.selection) do
            if not (candidate:isDestroyed()) then
                remaining:put(candidate, true)
            end
        end
        local queue = ArrayList.new()
        self:collect(self:p(2), queue)
        local head = 0
        local distance = 0
        local found = false
        while head < queue:size() do
            local end_ = queue:size()
            while head < end_ do
                do
                local source = queue:get((function() local java_v = head head = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)())
                if source:isDestroyed() then
                    goto continue_N186892
                end
                if rawequal(distance, 0) then
                    self.variables:set(source.gdObject, "__linkTools.weightSum", 0)
                end
                local links = source.linkedGDGameLayerList
                do
                    local i = 0
                    while i < links:size() do
                    do
                    local adjacent = links:get(i)
                    if rawequal(remaining:remove(adjacent), nil) then
                        goto continue_N187124
                    end
                    result:include(adjacent)
                    self.variables:set(adjacent.gdObject, "__linkTools.weightSum", (((distance + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    queue:add(adjacent)
                    if not (found) then
                        self:pick(picked, adjacent)
                    end
                    found = true
                    end
                    ::continue_N187124::
                    i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    end
                end
                end
                ::continue_N186892::
            end
            distance = (((distance + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        return not rawequal(self.inverted_pGDInstruction, found)
end
java_overload(GDInstruction, "canReach", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")


function GDInstruction:withCollisionPair(output, moving)
        self.resultNode_pGDInstruction = output
        self.pairSelection_pGDInstruction = true
        self.movingPair_pGDInstruction = moving
        return self
end
java_overload(GDInstruction, "withCollisionPair", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "boolean" end, "INT:,BOOLEAN:")


-- throws Exception
function GDInstruction:selectPhysicsPairs()
        local matches = self.state:picks(self.resultNode_pGDInstruction)
        matches:reset()
        local targets = ArrayList.new()
        self:collect(self:p(2), targets)
        local started = (self.type_pGDInstruction == "Physics2::CollisionStarted")
        for java_i_N188112, layer in require("allbinary_java").each(self.selection) do
            matches:consider(layer)
        end
        if not (self.inverted_pGDInstruction) then
            for java_i_N188219, target in require("allbinary_java").each(targets) do
                matches:consider(target)
            end
        end
        local found = false
        for java_i_N188329, layer in require("allbinary_java").each(self.selection) do
            do
            if layer:isDestroyed() then
                goto continue_N188329
            end
            local hit = false
            for java_i_N188394, target in require("allbinary_java").each(targets) do
                if not rawequal(layer, target) and not (target:isDestroyed()) and self.state:physics():touching(layer, target, started) then
                    hit = true
                    if not (self.inverted_pGDInstruction) then
                        matches:include(target)
                    end
                end
            end
            if not rawequal(hit, self.inverted_pGDInstruction) then
                matches:include(layer)
                found = true
            end
            end
            ::continue_N188329::
        end
        return found
end
java_overload(GDInstruction, "selectPhysicsPairs", 0, nil, "")


-- throws Exception
function GDInstruction:selectPair()
        local matches = self.state:picks(self.resultNode_pGDInstruction)
        matches:reset()
        local targets = ArrayList.new()
        self:collect(self:p(1), targets)
        for java_i_N189009, layer in require("allbinary_java").each(self.selection) do
            matches:consider(layer)
        end
        for java_i_N189092, layer in require("allbinary_java").each(targets) do
            matches:consider(layer)
        end
        local found = false
        for java_i_N189199, source in require("allbinary_java").each(self.selection) do
            do
            if source:isDestroyed() then
                goto continue_N189199
            end
            local blocked = false
            for java_i_N189264, target in require("allbinary_java").each(targets) do
                do
                if rawequal(source, target) or target:isDestroyed() then
                    goto continue_N189264
                end
                local a = source.gdObject
                local b = target.gdObject
                local x = (a:X() + 0.0) - a.boxOriginX * math.abs(a.scaleX)
                local y = (a:Y() + 0.0) - a.boxOriginY * math.abs(a.scaleY)
                local u = (b:X() + 0.0) - b.boxOriginX * math.abs(b.scaleX)
                local v = (b:Y() + 0.0) - b.boxOriginY * math.abs(b.scaleY)
                if x + (a.width + 0.0) <= u or x >= u + (b.width + 0.0) or y + (a.height + 0.0) <= v or y >= v + (b.height + 0.0) then
                    goto continue_N189264
                end
                if self.inverted_pGDInstruction then
                    blocked = true
                    break
                end
                if self.movingPair_pGDInstruction then
                    if rawequal(self.pairFrame_pGDInstruction, self.state:frameIndex()) and rawequal(self.previousPairX_pGDInstruction, a:X()) and rawequal(self.previousPairY_pGDInstruction, a:Y()) then
                        error(require("java.lang.IllegalStateException").new("Collision loop did not move " .. require("allbinary_java").to_string(a.name_f)), 0)
                    end
                    self.pairFrame_pGDInstruction = self.state:frameIndex()
                    self.previousPairX_pGDInstruction = a:X()
                    self.previousPairY_pGDInstruction = a:Y()
                end
                matches:include(source)
                matches:include(target)
                return true
                end
                ::continue_N189264::
            end
            if self.inverted_pGDInstruction and not (blocked) then
                matches:include(source)
                found = true
            end
            end
            ::continue_N189199::
        end
        return found
end
java_overload(GDInstruction, "selectPair", 0, nil, "")


function GDInstruction:saveActionPair(source, target)
        self.collisionContext_pGDInstruction[1] = source
        self.collisionContext_pGDInstruction[2] = target
        self:pick(self.collisionContext_pGDInstruction, source)
        local targetIndex = (((self.collisionActionOffset_pGDInstruction + self.collisionSlot_pGDInstruction) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if self.collisionSlot_pGDInstruction >= 0 and targetIndex < (self.collisionContext_pGDInstruction.n or #self.collisionContext_pGDInstruction) then
            self.collisionContext_pGDInstruction[targetIndex + 1] = target
        end
end
java_overload(GDInstruction, "saveActionPair", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and (java_a2 == nil or java_is(java_a2, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer,ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:filteredContact(source, target)
        local a = source.gdObject
        local b = target.gdObject
        if (self.parameters_f_pGDInstruction.n or #self.parameters_f_pGDInstruction) > 4 and rawequal(a:Angle(), 0) and rawequal(b:Angle(), 0) then
            local tolerance = (function() if (("yes") == self:p(4)) then return 1 else return 0 end end)()
            return (((a:X() + a.width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= (((b:X() + tolerance) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and (((b:X() + b.width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= (((a:X() + tolerance) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and (((a:Y() + a.height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= (((b:Y() + tolerance) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and (((b:Y() + b.height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= (((a:Y() + tolerance) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        return GDInstruction.intersects(source, target)
end
java_overload(GDInstruction, "filteredContact", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and (java_a2 == nil or java_is(java_a2, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer,ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:collisionSelection(picked)
        local targets = ArrayList.new()
        self:collect(self:p(1), targets)
        local filter = (self.type_pGDInstruction == "CollisionNP")
        local selection = self.state:picks(self.resultNode_pGDInstruction)
        if filter then
            selection:reset()
        end
        local matched = false
        for java_i_N192038, source in require("allbinary_java").each(self.selection) do
            do
            if source:isDestroyed() then
                goto continue_N192038
            end
            local overlap = false
            for java_i_N192103, target in require("allbinary_java").each(targets) do
                do
                if rawequal(source, target) or target:isDestroyed() then
                    goto continue_N192103
                end
                overlap = (function() if filter then return self:filteredContact(source, target) else return GDInstruction.intersects(source, target) end end)()
                if overlap then
                    if filter and not (matched) and not (self.inverted_pGDInstruction) and self.collisionActionOffset_pGDInstruction >= 0 then
                        self:saveActionPair(source, target)
                    end
                    break
                end
                end
                ::continue_N192103::
            end
            if filter then
                selection:consider(source)
                if not rawequal(self.inverted_pGDInstruction, overlap) then
                    if not (matched) then
                        self:pick(picked, source)
                        self:pick(self.createSource_pGDInstruction, source)
                    end
                    selection:include(source)
                    matched = true
                end
            elseif not rawequal(overlap, (self.type_pGDInstruction == "AllCollide")) then
                return self.inverted_pGDInstruction
            end
            end
            ::continue_N192038::
        end
        return (function() if filter then return matched else return not (self.inverted_pGDInstruction) end end)()
end
java_overload(GDInstruction, "collisionSelection", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:colliding(picked)
        local candidates = ArrayList.new()
        self:collect(self:p(1), candidates)
        if self.iteratedCollisionTarget_pGDInstruction and self.collisionSlot_pGDInstruction >= 0 and self.collisionSlot_pGDInstruction < (picked.n or #picked) then
            local iteration = picked[self.collisionSlot_pGDInstruction + 1]
            if not (candidates:contains(iteration)) then
                return self.inverted_pGDInstruction
            end
            candidates:clear()
            candidates:add(iteration)
        end
        if self.targetCollision_pGDInstruction >= 0 then
            local hits = self.state:picks(self.targetCollision_pGDInstruction)
            hits:reset()
            local found = false
            for java_i_N193390, second in require("allbinary_java").each(candidates) do
                do
                hits:consider(second)
                if second:isDestroyed() then
                    goto continue_N193390
                end
                local contact = false
                for java_i_N193486, first in require("allbinary_java").each(self.selection) do
                    if not rawequal(first, second) and not (first:isDestroyed()) and self:filteredContact(first, second) then
                        contact = true
                        if self.collisionActionOffset_pGDInstruction >= 0 then
                            self:saveActionPair(first, second)
                        else
                            self:pick(self.collisionContext_pGDInstruction, first)
                        end
                        if self.collisionSlot_pGDInstruction >= 0 and self.collisionSlot_pGDInstruction < (self.collisionContext_pGDInstruction.n or #self.collisionContext_pGDInstruction) then
                            self.collisionContext_pGDInstruction[self.collisionSlot_pGDInstruction + 1] = second
                        end
                        break
                    end
                end
                if not rawequal(contact, self.inverted_pGDInstruction) then
                    hits:include(second)
                    found = true
                end
                end
                ::continue_N193390::
            end
            return found
        end
        for java_i_N194021, first in require("allbinary_java").each(self.selection) do
            do
            if first:isDestroyed() then
                goto continue_N194021
            end
            for java_i_N194059, second in require("allbinary_java").each(candidates) do
                do
                if rawequal(first, second) or second:isDestroyed() then
                    goto continue_N194059
                end
                if GDInstruction.intersects(first, second) then
                    if self.inverted_pGDInstruction then
                        return false
                    end
                    if self.collisionActionOffset_pGDInstruction >= 0 then
                        self:saveActionPair(first, second)
                    end
                    self:pick(picked, first)
                    if self.collisionSlot_pGDInstruction >= 0 and self.collisionSlot_pGDInstruction < (picked.n or #picked) then
                        picked[self.collisionSlot_pGDInstruction + 1] = second
                    end
                    return true
                end
                end
                ::continue_N194059::
            end
            end
            ::continue_N194021::
        end
        return self.inverted_pGDInstruction
end
java_overload(GDInstruction, "colliding", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:dragCamera()
        if self.state:startedTouches() > 0 and not (self.state:hasPointer(self.cameraPointer_pGDInstruction)) then
            self.cameraPointer_pGDInstruction = self.state:startedId(0)
            self.previousPointerX_pGDInstruction = self.state:touchCoordinate(self.cameraPointer_pGDInstruction, true)
            self.previousPointerY_pGDInstruction = self.state:touchCoordinate(self.cameraPointer_pGDInstruction, false)
        end
        if not (self.state:hasPointer(self.cameraPointer_pGDInstruction)) then
            self.cameraPointer_pGDInstruction = -(1)
            return
        end
        local name = self:s(2)
        local direction = self:s(3)
        local x = self.state:touchCoordinate(self.cameraPointer_pGDInstruction, true)
        local y = self.state:touchCoordinate(self.cameraPointer_pGDInstruction, false)
        local dx = (function() if require("allbinary_java").equals(direction, "vertical") then return 0 else return (((self.previousPointerX_pGDInstruction - x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
        local dy = (function() if require("allbinary_java").equals(direction, "horizontal") then return 0 else return (((self.previousPointerY_pGDInstruction - y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
        self.previousPointerX_pGDInstruction = x
        self.previousPointerY_pGDInstruction = y
        if self.roomView_pGDInstruction then
            local zoom = self.state:cameraZoom(name)
            self.state:centerWorldView(name, (((self.state:cameraLeft(name) + (((java_round_l((dx + 0.0) / zoom)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.state:cameraTop(name) + (((java_round_l((dy + 0.0) / zoom)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            return
        end
        self:setCameraOrigin(name, (((self.state:cameraLeft(name) + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.state:cameraTop(name) + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
end
java_overload(GDInstruction, "dragCamera", 0, nil, "")


function GDInstruction:withDistanceTargets(output)
        self.distanceTargets_pGDInstruction = true
        self.resultNode_pGDInstruction = output
        return self
end
java_overload(GDInstruction, "withDistanceTargets", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


-- throws Exception
function GDInstruction:selectDistanceTargets()
        local result = self.state:picks(self.resultNode_pGDInstruction)
        result:reset()
        self:collect(self:p(1), self.selection)
        local nearest = self.state.nearestByNode:get(self.nearestNode)
        local matched = false
        do
            self.selected = 0
            while self.selected < self.selection:size() do
            do
            local target = self.selection:get(self.selected)
            result:consider(target)
            if rawequal(nearest, nil) or rawequal(nearest, target) or nearest:isDestroyed() or target:isDestroyed() then
                goto continue_N196264
            end
            local dx = ((((target.gdObject:CenterX() - nearest.gdObject:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
            local dy = ((((target.gdObject:CenterY() - nearest.gdObject:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
            if not rawequal(self.inverted_pGDInstruction, (require("java.lang.Math").hypot(dx, dy) < self:n(2))) then
                result:include(target)
                matched = true
            end
            end
            ::continue_N196264::
            self.selected = (((self.selected + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return matched
end
java_overload(GDInstruction, "selectDistanceTargets", 0, nil, "")


function GDInstruction:withNearestNode(node)
        self.nearestNode = node
        return self
end
java_overload(GDInstruction, "withNearestNode", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GDInstruction:withObjectSlot(slot)
        self.objectSlot_pGDInstruction = slot
        return self
end
java_overload(GDInstruction, "withObjectSlot", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function GDInstruction:pick(picked, layer)
        if self.objectSlot_pGDInstruction >= 0 and self.objectSlot_pGDInstruction < (picked.n or #picked) then
            picked[self.objectSlot_pGDInstruction + 1] = layer
        end
end
java_overload(GDInstruction, "pick", 2, function(java_a1, java_a2) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) and (java_a2 == nil or java_is(java_a2, "GDGameLayer")) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer,ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:objects(name, index, picked)
        local sceneIndex = index >= 0 and (name == self.pointerSelection) and not ((#name == 0))
        if java_instanceof(self.arguments:get(name), GDGameLayer) then
            self.selection:add(self.arguments:get(name))
        elseif sceneIndex then
            self:collectScene(name, self.selection)
        else
            self:collect(name, self.selection)
        end
        if ((self.type_pGDInstruction == "VarObjet") and (string.find(self:p(3), ".Variable(", 1, true) ~= nil) and not ((string.sub(self:p(3), 1, #require("allbinary_java").to_string(name) .. ".") == require("allbinary_java").to_string(name) .. "."))) or self.platformCollisionSelection_pGDInstruction or (self.type_pGDInstruction == "Raycast") or (self.type_pGDInstruction == "RaycastToPosition") or (self.type_pGDInstruction == "CollisionPoint") or (self.type_pGDInstruction == "PickRandomInstance") or (self.type_pGDInstruction == "AjoutHasard") or (string.sub(self.type_pGDInstruction, 1, #"ObjectStack::Contains") == "ObjectStack::Contains") or (self.type_pGDInstruction == "ObjectStack::HasOnTop") then
        elseif self.objectSlot_pGDInstruction >= 0 and self.objectSlot_pGDInstruction < (picked.n or #picked) then
            local layer = picked[self.objectSlot_pGDInstruction + 1]
            if not rawequal(layer, nil) and (self.instanceFilters.n or #self.instanceFilters) > 0 and (name == layer.gdObject.name_f) and not (self.selection:contains(layer)) then
                return false
            end
            if not rawequal(layer, nil) and ((name == layer.gdObject.name_f) or self.selection:contains(layer)) then
                self.selection:clear()
                self.selection:add(layer)
            end
        else
            for java_i_N198027, layer in require("allbinary_java").each(picked) do
                if not rawequal(layer, nil) and (self.instanceFilters.n or #self.instanceFilters) > 0 and (name == layer.gdObject.name_f) and not (self.selection:contains(layer)) then
                    return false
                end
                if not rawequal(layer, nil) and ((name == layer.gdObject.name_f) or self.selection:contains(layer)) then
                    self.selection:clear()
                    self.selection:add(layer)
                    break
                end
            end
        end
        if self.createdOrbitTarget_pGDInstruction and index < 0 and self.selection:size() > 1 then
            self.selection:subList(0, self.selection:size() - 1):clear()
        end
        if index >= 0 then
            if index >= self.selection:size() then
                self.selection:clear()
            else
                local layer = self.selection:get(index)
                self.selection:clear()
                if not (sceneIndex) or self.state:overPointer(layer, self.util:MouseX(), self.util:MouseY()) then
                    self.selection:add(layer)
                    if sceneIndex then
                        for java_i_N199251, node in require("allbinary_java").each(self.instanceFilters) do
                            self.state:picks(node):restrict(self.selection)
                        end
                    end
                end
            end
        end
        if self.behaviorAction_pGDInstruction then
            local action = self.behaviorExpressions_pGDInstruction:get(self.type_pGDInstruction)
            for i = 0, self.selection:size() - 1 do
                self.selected = i
                action:applyTo(self, self.selection:get(i), self.healthDefaults_pGDInstruction)
            end
            return true
        end
        if self.pairSelection_pGDInstruction then
            return self:selectPair()
        end
        if self.resultNode_pGDInstruction >= 0 and ((self.type_pGDInstruction == "Physics2::Collision") or (self.type_pGDInstruction == "Physics2::CollisionStarted")) then
            return self:selectPhysicsPairs()
        end
        if (self.type_pGDInstruction == "NoneCollide") or (self.type_pGDInstruction == "AllCollide") or ((self.type_pGDInstruction == "CollisionNP") and self.resultNode_pGDInstruction >= 0) then
            return self:collisionSelection(picked)
        end
        if (self.type_pGDInstruction == "CollisionNP") then
            return self:colliding(picked)
        end
        if (self.type_pGDInstruction == "RaycastToPosition") or (self.type_pGDInstruction == "Raycast") then
            if self.resultNode_pGDInstruction >= 0 then
                self.state:picks(self.resultNode_pGDInstruction):reset()
            end
            return self:raycast(picked)
        end
        if self.resultNode_pGDInstruction >= 0 or (self.type_pGDInstruction == "PickRandomInstance") or (self.type_pGDInstruction == "AjoutHasard") or (self.type_pGDInstruction == "EstTourne") then
            local matches = self.state:picks(self.resultNode_pGDInstruction)
            matches:reset()
            if (self.type_pGDInstruction == "PickRandomInstance") or (self.type_pGDInstruction == "AjoutHasard") then
                local chosen = matches:choose(self.selection, self.state.instanceRandom)
                if chosen and not (self.inverted_pGDInstruction) then
                    matches:restrict(self.selection)
                    self:pick(picked, self.selection:get(0))
                end
                return not rawequal(self.inverted_pGDInstruction, chosen)
            end
            if (self.type_pGDInstruction == "EstTourne") then
                local targets = ArrayList.new()
                self:collect(self:p(1), targets)
                return matches:facing(self.selection, targets, self:n(2), self.inverted_pGDInstruction)
            end
            local found = false
            do
                self.selected = 0
                while self.selected < self.selection:size() do
                local layer = self.selection:get(self.selected)
                matches:consider(layer)
                if not (layer:isDestroyed()) and not rawequal(self.inverted_pGDInstruction, self:test(layer)) then
                    matches:include(layer)
                    if not (found) then
                        if (("CollisionPoint") == self.type_pGDInstruction) then
                            self:pick(picked, layer)
                        end
                        self:pick(self.createSource_pGDInstruction, layer)
                    end
                    found = true
                end
                self.selected = (((self.selected + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            end
            return found
        end
        if (self.type_pGDInstruction == "PickNearest") then
            self.state.nearestByNode:remove(self.nearestNode)
            if self.selection:isEmpty() then
                return false
            end
            local x = self:n(1)
            local y = self:n(2)
            local nearest = self.selection:get(0)
            local best = require("java.lang.Math").hypot((nearest.gdObject:CenterX() + 0.0) - x, (nearest.gdObject:CenterY() + 0.0) - y)
            for java_i_N201811, candidate in require("allbinary_java").each(self.selection) do
                local distance = require("java.lang.Math").hypot((candidate.gdObject:CenterX() + 0.0) - x, (candidate.gdObject:CenterY() + 0.0) - y)
                if (function() if self.inverted_pGDInstruction then return distance > best else return distance < best end end)() then
                    nearest = candidate
                    best = distance
                end
            end
            self:pick(picked, nearest)
            if self.nearestNode >= 0 then
                self.state.nearestByNode:put(self.nearestNode, nearest)
            end
            return true
        end
        if self.nearestNode >= 0 and self.selection:contains(self.state.nearestByNode:get(self.nearestNode)) then
            self.selection:clear()
            self.selection:add(self.state.nearestByNode:get(self.nearestNode))
        end
        if (self.type_pGDInstruction == "PickedInstancesCount") then
            return not rawequal(self.inverted_pGDInstruction, self:matches(self:pickedCount(name, self.selection), 1))
        end
        local action = ((string.sub(self.type_pGDInstruction, 1, #"LevelSelector::LevelSelector::") == "LevelSelector::LevelSelector::") and not (("::IsAnyLevelChosen" == "" or string.sub(self.type_pGDInstruction, -#"::IsAnyLevelChosen") == "::IsAnyLevelChosen"))) or not rawequal(self.orbitDefaults_pGDInstruction, GDInstruction.NO_ORBIT) or (self.type_pGDInstruction == "ObjectStack::ObjectStack::AddOnTop") or (self.type_pGDInstruction == "ObjectStack::ObjectStack::Remove") or (self.type_pGDInstruction == "ObjectStack::ObjectStack::Clear") or (string.sub(self.type_pGDInstruction, 1, #"Recolorizer::") == "Recolorizer::") or (self.type_pGDInstruction == "PlayingCard::PlayingCard::SetCardId") or (self.type_pGDInstruction == "GamepadTester::GamepadTester::SetPlayerId") or (self.type_pGDInstruction == "CancellableDraggable::CancellableDraggable::CancelLastDragging") or (self.type_pGDInstruction == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") or (self.type_pGDInstruction == "Sticker::Sticker::Unstick") or (self.type_pGDInstruction == "ObjectStack::ObjectStack::MoveInto") or (self.type_pGDInstruction == "ObjectStack::ObjectStack::Shuffle") or (self.type_pGDInstruction == "ThreeDFlip::ThreeDFlip::Flip") or (self.type_pGDInstruction == "Territory::Territory::Initialize") or (self.type_pGDInstruction == "PathPainter::PathPainter::Abort") or (self.type_pGDInstruction == "PathPainter::PathPainter::Reset") or (self.type_pGDInstruction == "PathPainter::PathPainter::DrawPathOnField") or (self.type_pGDInstruction == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") or ((string.sub(self.type_pGDInstruction, 1, #"Turret::Turret::") == "Turret::Turret::") and not ((self.type_pGDInstruction == "Turret::Turret::IsMoving"))) or (self.type_pGDInstruction == "ThreeDFlip::ThreeDFlip::FlipToSecond") or ((string.sub(self.type_pGDInstruction, 1, #"Flash::Flash") == "Flash::Flash") and not (("::IsFlashing" == "" or string.sub(self.type_pGDInstruction, -#"::IsFlashing") == "::IsFlashing"))) or (self.type_pGDInstruction == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") or (string.sub(self.type_pGDInstruction, 1, #"VideoAction::") == "VideoAction::") or (self.type_pGDInstruction == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") or (self.type_pGDInstruction == "ObjectSpawner::ObjectSpawner::SpawnObject") or ((string.sub(self.type_pGDInstruction, 1, #"MarchingSquares::MarchingSquaresBehavior::") == "MarchingSquares::MarchingSquaresBehavior::") and not (("::ContainsPoint" == "" or string.sub(self.type_pGDInstruction, -#"::ContainsPoint") == "::ContainsPoint")) and not (("::CheckFieldValue" == "" or string.sub(self.type_pGDInstruction, -#"::CheckFieldValue") == "::CheckFieldValue")) and not (("::CheckFillOutside" == "" or string.sub(self.type_pGDInstruction, -#"::CheckFillOutside") == "::CheckFillOutside"))) or (string.sub(self.type_pGDInstruction, 1, #"PrimitiveDrawing::") == "PrimitiveDrawing::") or ((string.sub(self.type_pGDInstruction, 1, #"Physics2::Add") == "Physics2::Add") and (string.find(self.type_pGDInstruction, "Joint", 1, true) ~= nil)) or (self.type_pGDInstruction == "Physics2::SetFixedRotation") or (self.type_pGDInstruction == "Physics2::SetDynamic") or (self.type_pGDInstruction == "Physics2::ApplyImpulse") or (self.type_pGDInstruction == "Physics2::ApplyForceTowardPosition") or (self.type_pGDInstruction == "Physics2::SetStatic") or (self.type_pGDInstruction == "Physics2::LinearVelocityX") or (self.type_pGDInstruction == "Physics2::LinearVelocityY") or (self.type_pGDInstruction == "Physics2::LinearVelocityAngle") or (self.type_pGDInstruction == "Physics2::LinearDamping") or (self.type_pGDInstruction == "Physics2::ApplyForce") or (self.type_pGDInstruction == "Physics2::ApplyImpulseTowardPosition") or (self.type_pGDInstruction == "Physics2::ApplyPolarImpulse") or (self.type_pGDInstruction == "Physics2::ApplyPolarForce") or (self.type_pGDInstruction == "Physics2::ApplyTorque") or (self.type_pGDInstruction == "ModVarObjet") or (self.type_pGDInstruction == "OpacityCapability::OpacityBehavior::SetValue") or (self.type_pGDInstruction == "Player::PlayerBehavior::PutBomb") or (self.type_pGDInstruction == "Player::PlayerBehavior::AllowToWalkOnBomb") or (self.type_pGDInstruction == "Player::PlayerBehavior::SeparateFromBomb") or (self.type_pGDInstruction == "PauseObjectTimer") or (self.type_pGDInstruction == "UnPauseObjectTimer") or (self.type_pGDInstruction == "RemoveObjectTimer") or (self.type_pGDInstruction == "Delete") or (self.type_pGDInstruction == "ResetObjectTimer") or (self.type_pGDInstruction == "SetNumberObjectVariable") or (self.type_pGDInstruction == "Tween::TweenBehavior::AddObjectPositionTween2") or (self.type_pGDInstruction == "Tween::TweenBehavior::AddObjectOpacityTween2") or (self.type_pGDInstruction == "Tween::AddObjectOpacityTween") or (self.type_pGDInstruction == "Tween::AddObjectScaleTween") or (self.type_pGDInstruction == "Tween::AddObjectAngleTween") or (self.type_pGDInstruction == "Tween::AddObjectPositionTween") or (self.type_pGDInstruction == "Tween::AddObjectPositionXTween") or (self.type_pGDInstruction == "Tween::AddObjectPositionYTween") or (self.type_pGDInstruction == "Tween::TweenBehavior::AddObjectPositionXTween2") or (self.type_pGDInstruction == "Tween::TweenBehavior::AddObjectPositionYTween2") or (self.type_pGDInstruction == "Tween::TweenBehavior::AddObjectScaleTween2") or (self.type_pGDInstruction == "SetCenter") or (self.type_pGDInstruction == "SetCenterX") or (self.type_pGDInstruction == "SetCenterY") or (self.type_pGDInstruction == "FlippableCapability::FlippableBehavior::FlipY") or (self.type_pGDInstruction == "FlippableCapability::FlippableBehavior::FlipX") or (self.type_pGDInstruction == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") or (self.type_pGDInstruction == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") or (self.type_pGDInstruction == "ActivateBehavior") or (string.sub(self.type_pGDInstruction, 1, #"TopDownMovementBehavior::Simulate") == "TopDownMovementBehavior::Simulate") or (self.type_pGDInstruction == "AdvancedJump::HorizontalDash::SimulateDashKey") or (self.type_pGDInstruction == "AdvancedJump::DiveDash::SimulateDiveKey") or (string.sub(self.type_pGDInstruction, 1, #"HedgehogPlatformer::HedgehogCharacter::Simulate") == "HedgehogPlatformer::HedgehogCharacter::Simulate") or (self.type_pGDInstruction == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") or (self.type_pGDInstruction == "PlatformBehavior::SimulateLeftKey") or (self.type_pGDInstruction == "PlatformBehavior::SimulateRightKey") or (self.type_pGDInstruction == "PlatformBehavior::SimulateJumpKey") or (self.type_pGDInstruction == "PlatformBehavior::SimulateUpKey") or (self.type_pGDInstruction == "PlatformBehavior::SimulateDownKey") or (self.type_pGDInstruction == "PlatformBehavior::SimulateLadderKey") or (self.type_pGDInstruction == "TextContainerCapability::TextContainerBehavior::SetValue") or (self.type_pGDInstruction == "TextInput::TextInputObject::SetText") or (self.type_pGDInstruction == "TextInput::TextInputObject::Focus") or (self.type_pGDInstruction == "TextObject::String") or (self.type_pGDInstruction == "EnableEffect") or (self.type_pGDInstruction == "SetEffectStringParameter") or (self.type_pGDInstruction == "SetEffectDoubleParameter") or (self.type_pGDInstruction == "SnapToGrid::SnapObjectToVirtualGrid") or (self.type_pGDInstruction == "SetStringObjectVariable") or (self.type_pGDInstruction == "SetBooleanObjectVariable") or (self.type_pGDInstruction == "SetObjectVariableAsBoolean") or (self.type_pGDInstruction == "Sticker::Sticker::Stick") or (self.type_pGDInstruction == "ToggleObjectVariableAsBoolean") or (self.type_pGDInstruction == "PushStringToObjectVariable") or (self.type_pGDInstruction == "PushNumberToObjectVariable") or (self.type_pGDInstruction == "ObjectVariableRemoveAt") or (self.type_pGDInstruction == "PlatformBehavior::SetCanJump") or (self.type_pGDInstruction == "PlatformBehavior::JumpSpeed") or (self.type_pGDInstruction == "PlatformBehavior::SimulateControl") or (self.type_pGDInstruction == "PlatformBehavior::JumpSustainTime") or (self.type_pGDInstruction == "PlatformBehavior::Gravity") or (self.type_pGDInstruction == "PlatformBehavior::MaxFallingSpeed") or (self.type_pGDInstruction == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") or (self.type_pGDInstruction == "PlatformerTrajectory::PlatformerEvaluator::DrawJump") or (self.type_pGDInstruction == "SetX") or (self.type_pGDInstruction == "SetY") or (self.type_pGDInstruction == "Show") or (self.type_pGDInstruction == "Hide") or (self.type_pGDInstruction == "BehaviorRemapper::RemapForPlatformer::SetCustom") or (self.type_pGDInstruction == "PauseAnimation") or (self.type_pGDInstruction == "PlayAnimation") or (self.type_pGDInstruction == "AnimatableCapability::AnimatableBehavior::PauseAnimation") or (self.type_pGDInstruction == "AnimatableCapability::AnimatableBehavior::PlayAnimation") or (self.type_pGDInstruction == "BBText::SetWrappingWidth") or (self.type_pGDInstruction == "BBText::SetColor") or (self.type_pGDInstruction == "TextObject::Text::SetFontSize") or (self.type_pGDInstruction == "TextObject::Scale") or (self.type_pGDInstruction == "TextObject::WrappingWidth") or (self.type_pGDInstruction == "ResourceBar::ResourceBar::SetValue") or (self.type_pGDInstruction == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") or (self.type_pGDInstruction == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") or (self.type_pGDInstruction == "Tween::StopTween") or (self.type_pGDInstruction == "Tween::TweenBehavior::AddObjectVariableTween3") or (self.type_pGDInstruction == "Tween::TweenBehavior::AddObjectOpacityTween3") or ((string.sub(self.type_pGDInstruction, 1, #"AbilityBar::AbilityBar::") == "AbilityBar::AbilityBar::") and not (("::WasTriggered" == "" or string.sub(self.type_pGDInstruction, -#"::WasTriggered") == "::WasTriggered"))) or (self.type_pGDInstruction == "ScoreCounter::ScoreCounter::SetScore") or (self.type_pGDInstruction == "PanelSpriteButton::PanelSpriteButton::SetLabelText") or (self.type_pGDInstruction == "PanelSpriteButton::PanelSpriteButton::SetOpacity") or (self.type_pGDInstruction == "PanelSpriteButton::PanelSpriteButton::Activate") or (self.type_pGDInstruction == "TopDownMovementBehavior::MaxSpeed") or (self.type_pGDInstruction == "TopDownMovementBehavior::Deceleration") or (string.sub(self.type_pGDInstruction, 1, #"TileMap::Set") == "TileMap::Set") or (self.type_pGDInstruction == "TopDownMovementBehavior::IgnoreDefaultControls") or (self.type_pGDInstruction == "ChangeLayer") or (self.type_pGDInstruction == "ChangeScaleWidth") or (self.type_pGDInstruction == "ChangeScaleHeight") or (self.type_pGDInstruction == "SetXY") or (self.type_pGDInstruction == "MettreXY") or (self.type_pGDInstruction == "MettreX") or (self.type_pGDInstruction == "MettreY") or (self.type_pGDInstruction == "Health::Health::Hit") or (self.type_pGDInstruction == "Health::Health::SetHealth") or (self.type_pGDInstruction == "MagneticEffect::MagneticEffect::Attraction") or (self.type_pGDInstruction == "MagneticEffect::MagneticEffect::StopAttraction") or ((string.sub(self.type_pGDInstruction, 1, #"RectangleMovement::RectangleMovement::") == "RectangleMovement::RectangleMovement::") and not ((string.find(self.type_pGDInstruction, "::Is", 1, true) ~= nil))) or (self.type_pGDInstruction == "CurvedMovement::SpeedPathMovement::SetPath") or (self.type_pGDInstruction == "CurvedMovement::SpeedPathMovement::SetPositionOnPath") or (self.type_pGDInstruction == "CurvedMovement::SpeedPathMovement::AccelarateAt") or (self.type_pGDInstruction == "AddForceVers") or (self.type_pGDInstruction == "AddForceTowardObject") or (self.type_pGDInstruction == "PutAroundPosition") or (self.type_pGDInstruction == "PutAroundObject") or (self.type_pGDInstruction == "AddForceAL") or (self.type_pGDInstruction == "AddForceXY") or (self.type_pGDInstruction == "ChangeScale") or (self.type_pGDInstruction == "ChangePlan") or (self.type_pGDInstruction == "SetZOrder") or (self.type_pGDInstruction == "AnimatableCapability::AnimatableBehavior::SetSpeedScale") or (self.type_pGDInstruction == "SpineObject::SpineObject::SetAnimation") or (self.type_pGDInstruction == "ChangeAnimationSpeedScale") or (self.type_pGDInstruction == "PlatformBehavior::MaxSpeed") or (self.type_pGDInstruction == "FlipX") or (self.type_pGDInstruction == "AnimatableCapability::AnimatableBehavior::SetName") or (string.sub(self.type_pGDInstruction, 1, #"Bounce::Bounce::BounceOff") == "Bounce::Bounce::BounceOff") or (self.type_pGDInstruction == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") or (self.type_pGDInstruction == "DraggablePhysics::DraggablePhysics::SetMaxForce") or (self.type_pGDInstruction == "DraggablePhysics::DraggablePhysics::SetMouseButton") or (self.type_pGDInstruction == "DraggablePhysics::DraggablePhysics::SetFrequency") or (self.type_pGDInstruction == "DraggablePhysics::DraggablePhysics::SetDamping") or (self.type_pGDInstruction == "DraggablePhysics::DraggablePhysics::ReleaseDrag") or (self.type_pGDInstruction == "PanelSpriteSlider::PanelSpriteSlider::SetValue") or (self.type_pGDInstruction == "PanelSpriteSlider::PanelSpriteSlider::Activate") or (self.type_pGDInstruction == "ScalableCapability::ScalableBehavior::SetX") or (self.type_pGDInstruction == "ScalableCapability::ScalableBehavior::SetY") or (self.type_pGDInstruction == "ResizableCapability::ResizableBehavior::SetWidth") or (self.type_pGDInstruction == "ResizableCapability::ResizableBehavior::SetHeight") or (self.type_pGDInstruction == "FaceForward::FaceForward::SetRotationSpeed") or (self.type_pGDInstruction == "Checkbox::Checkbox::SetChecked") or (self.type_pGDInstruction == "DraggableSliderControl::DraggableSliderControl::SetValue") or (self.type_pGDInstruction == "DraggableSliderControl::DraggableSliderControl::SetValueMax") or (self.type_pGDInstruction == "BitmapText::SetTint") or (self.type_pGDInstruction == "BitmapText::BitmapTextObject::SetText") or (self.type_pGDInstruction == "BitmapText::BitmapTextObject::SetOpacity") or (self.type_pGDInstruction == "ScalableCapability::ScalableBehavior::SetValue") or (self.type_pGDInstruction == "ChangeColor") or (self.type_pGDInstruction == "Opacity") or (self.type_pGDInstruction == "Rotate") or (self.type_pGDInstruction == "RotateTowardPosition") or (self.type_pGDInstruction == "TourneVersPos") or (self.type_pGDInstruction == "TourneVers") or (self.type_pGDInstruction == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") or (self.type_pGDInstruction == "RotateTowardAngle") or (self.type_pGDInstruction == "TiledUnitsBar::TiledUnitsBar::SetValue") or (self.type_pGDInstruction == "TiledSpriteObject::Width") or (self.type_pGDInstruction == "TiledSpriteObject::SetOpacity") or (self.type_pGDInstruction == "TiledSpriteObject::XOffset") or (self.type_pGDInstruction == "TiledSpriteObject::YOffset") or (self.type_pGDInstruction == "SeparateFromObjects") or (self.type_pGDInstruction == "AddForceTowardPosition") or (self.type_pGDInstruction == "PathfindingBehavior::MaxSpeed") or (self.type_pGDInstruction == "PathfindingBehavior::SetDestination") or (self.type_pGDInstruction == "NavMeshPathfinding::MoveTo") or (self.type_pGDInstruction == "CharacterMovement::ChooseAnimationDirection") or (self.type_pGDInstruction == "DrawPathfinding::DrawPathfinding::DrawPathfinding") or (self.type_pGDInstruction == "SetAngle") or (self.type_pGDInstruction == "ChangeDirection") or (self.type_pGDInstruction == "Arreter") or (self.type_pGDInstruction == "ClearForces") or (self.type_pGDInstruction == "ChangeSprite") or (self.type_pGDInstruction == "ChangeAnimation") or (self.type_pGDInstruction == "SetAnimationName") or (self.type_pGDInstruction == "AnimatableCapability::AnimatableBehavior::SetIndex")
        local end_ = self.selection:size()
        do
            self.selected = 0
            while self.selected < end_ do
            do
            local layer = self.selection:get(self.selected)
            if action then
                if not ((#self.buttonFilter_pGDInstruction == 0)) and rawequal(self.buttonInverted_pGDInstruction, self:buttonMatches(layer, self.buttonFilter_pGDInstruction)) then
                    goto continue_N209653
                end
                if self:matchesNumbers(layer.gdObject) and self:matchesStrings(layer.gdObject) and self:matchesCaptions(layer) then
                    self:change(layer)
                end
            elseif self.pointerFilter_pGDInstruction and not (self.state:overPointer(layer, self.util:MouseX(), self.util:MouseY())) then
                goto continue_N209653
            elseif not rawequal(self.inverted_pGDInstruction, self:test(layer)) then
                self:pick(picked, layer)
                return true
            end
            end
            ::continue_N209653::
            self.selected = (((self.selected + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return action
end
java_overload(GDInstruction, "objects", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or type(java_a1) == "string") and type(java_a2) == "number" and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == "table"))) end, "ClassOrInterfaceType:String,INT:,ArrayType:[ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:test(layer)
        if (("GamepadTester::GamepadTester::PlayerId") == self.type_pGDInstruction) then
            return (layer.gamepadTester.n or #layer.gamepadTester) > 0 and self:matches(layer.gamepadTester[1].player, 1)
        end
        if (("ResizableCapability::ResizableBehavior::Width") == self.type_pGDInstruction) then
            return self:matches((function() if rawequal(layer.strokeSurface, GDStrokeSurface.EMPTY) then return layer.gdObject.width else return layer.strokeSurface:width() end end)(), 2)
        end
        if (("ResizableCapability::ResizableBehavior::Height") == self.type_pGDInstruction) then
            return self:matches((function() if rawequal(layer.strokeSurface, GDStrokeSurface.EMPTY) then return layer.gdObject.height else return layer.strokeSurface:height() end end)(), 2)
        end
        if (string.sub(self.type_pGDInstruction, 1, #"PathPainter::PathPainter::") == "PathPainter::PathPainter::") then
            if not (self.state.fieldPaths:containsKey(layer)) then
                return false
            end
            local path = self.state.fieldPaths:get(layer)
            local x = self:number("CursorX()")
            local y = self:number("CursorY()")
            if path:step(self.state:frameIndex(), self.state:pointerDown("Left"), x, y) then
                path:display(layer, x, y)
            end
            if ("::HasIntersectionWithBall" == "" or string.sub(self.type_pGDInstruction, -#"::HasIntersectionWithBall") == "::HasIntersectionWithBall") then
                local fields = ArrayList.new()
                self:collect(self:p(2), fields)
                for java_i_N211320, field in require("allbinary_java").each(fields) do
                    if not (field:isDestroyed()) and path:intersects(field.field, x, y) then
                        return true
                    end
                end
                return false
            end
            return path:condition(self.type_pGDInstruction)
        end
        local anyType = layer.gdObject
        if (string.sub(self.type_pGDInstruction, 1, #"PlayingCard::PlayingCard::Check") == "PlayingCard::PlayingCard::Check") then
            return self:checkCard(layer, self.type_pGDInstruction, self:p(1), self:p(2))
        end
        if (("ObjectStack::ObjectStack::CheckHeight") == self.type_pGDInstruction) then
            return rawequal((self.state:stack(layer):size() + 0.0), self:n(2))
        end
        if (("MarchingSquares::MarchingSquaresBehavior::ContainsPoint") == self.type_pGDInstruction) then
            return layer.field:contains(self:n(2), self:n(3))
        end
        if (("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue") == self.type_pGDInstruction) then
            return layer.field:valueAt(self:n(2), self:n(3)) > self:n(4)
        end
        if (("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside") == self.type_pGDInstruction) then
            return rawequal(layer.field:fillOutside(), self:copySetting(2))
        end
        if (("ToggleSwitch::ToggleSwitch::IsChecked") == self.type_pGDInstruction) then
            return layer:control():checked()
        end
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled") == self.type_pGDInstruction) then
            return self.state:justSwitched(layer, self.state:checked(layer))
        end
        if (("PanelSpriteButton::PanelSpriteButton::IsActivated") == self.type_pGDInstruction) then
            return self.state:enabled(layer, "ButtonFSM")
        end
        if ((string.sub(self.type_pGDInstruction, 1, #"ButtonStates::ButtonFSM::") == "ButtonStates::ButtonFSM::") or (string.sub(self.type_pGDInstruction, 1, #"PanelSpriteButton::PanelSpriteButton::") == "PanelSpriteButton::PanelSpriteButton::")) and (("::IsIdle" == "" or string.sub(self.type_pGDInstruction, -#"::IsIdle") == "::IsIdle") or ("::IsClicked" == "" or string.sub(self.type_pGDInstruction, -#"::IsClicked") == "::IsClicked") or ("::IsPressed" == "" or string.sub(self.type_pGDInstruction, -#"::IsPressed") == "::IsPressed") or ("::IsPressedOutside" == "" or string.sub(self.type_pGDInstruction, -#"::IsPressedOutside") == "::IsPressedOutside") or ("::IsHovered" == "" or string.sub(self.type_pGDInstruction, -#"::IsHovered") == "::IsHovered")) then
            local buttonBehavior = (function() if (string.sub(self.type_pGDInstruction, 1, #"PanelSpriteButton::") == "PanelSpriteButton::") then return "ButtonFSM" else return self:p(1) end end)()
            return self.state:enabled(layer, buttonBehavior) and self:buttonMatches(layer, self.type_pGDInstruction)
        end
        if (self.type_pGDInstruction == "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned") then
            return self.state:spawner(layer).spawned
        end
        if (("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked") == self.type_pGDInstruction) then
            return self.state:checked(layer)
        end
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked") == self.type_pGDInstruction) then
            return self.state:justSwitched(layer, true)
        end
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked") == self.type_pGDInstruction) then
            return self.state:justSwitched(layer, false)
        end
        if (("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered") == self.type_pGDInstruction) then
            return layer:isVisible() and self.state:hovered(layer, self.util:MouseX(), self.util:MouseY())
        end
        if (("DraggablePhysics::DraggablePhysics::IsBeingDragged") == self.type_pGDInstruction) then
            return self.state:physics():dragging(layer)
        end
        if (("MultitouchJoystick::MultitouchJoystick::IsPressed") == self.type_pGDInstruction) or (("MultitouchJoystick::MultitouchButton::IsPressed") == self.type_pGDInstruction) then
            return self.state:pressing(layer)
        end
        if (("MultitouchJoystick::MultitouchButton::IsReleased") == self.type_pGDInstruction) then
            return self.state:clicked(layer)
        end
        if (("ObjectStack::ObjectStack::Height") == self.type_pGDInstruction) then
            return self:matches(self.state:stack(layer):size(), 2)
        end
        if (("ObjectStack::ObjectStack::IsEmpty") == self.type_pGDInstruction) then
            return self.state:stack(layer):isEmpty()
        end
        if (("ObjectStack::Contains") == self.type_pGDInstruction) or (("ObjectStack::ContainsAt") == self.type_pGDInstruction) or (("ObjectStack::HasOnTop") == self.type_pGDInstruction) or (("ObjectStack::ContainsBetween") == self.type_pGDInstruction) then
            local owners = ArrayList.new()
            self:collect(self:p(1), owners)
            for java_i_N213820, candidate in require("allbinary_java").each(self.context) do
                if not rawequal(candidate, nil) and owners:contains(candidate) then
                    owners:clear()
                    owners:add(candidate)
                    break
                end
            end
            local interval = (self.type_pGDInstruction == "ObjectStack::ContainsBetween")
            local at = (self.type_pGDInstruction == "ObjectStack::ContainsAt")
            local low = (function() if interval or at then return java_int(self:n(4)) else return 0 end end)()
            local high = (function() if interval then return java_int(self:n(5)) else return (function() if at then return low else return require("java.lang.Integer").MAX_VALUE end end)() end end)()
            for java_i_N214290, owner in require("allbinary_java").each(owners) do
                do
                local stack = self.state:stack(owner)
                local position = stack:indexOf(layer)
                if position < 0 then
                    goto continue_N214290
                end
                if (self.type_pGDInstruction == "ObjectStack::HasOnTop") then
                    if rawequal(position, stack:size() - 1) then
                        return true
                    end
                elseif position >= low and position <= high then
                    return true
                end
                end
                ::continue_N214290::
            end
            return false
        end
        if (("ThreeDFlip::ThreeDFlip::IsFlipped") == self.type_pGDInstruction) then
            return self.state:flipped(layer)
        end
        if (("AdvancedJump::AdvancedJump::CanCoyoteJump") == self.type_pGDInstruction) then
            return self.state.platforms:canCoyoteJump(layer)
        end
        if (("AbilityBar::AbilityBar::WasTriggered") == self.type_pGDInstruction) then
            return layer.abilities:triggered(self:s(1))
        end
        if (("ScoreCounter::ScoreCounter::Score") == self.type_pGDInstruction) then
            return self:matches(layer:score(), 1)
        end
        if (self.type_pGDInstruction == "Swipe::Swipe::IsDone") then
            local gesture = self.state.objectSwipe
            gesture.enabled = true
            return rawequal(gesture.endFrame, self.state:frameIndex()) and (gesture.end_ - gesture.start + 0.0) <= self.swipeSeconds_pGDInstruction * 1000.0 and gesture:measure("Length") >= self.swipeDistance_pGDInstruction
        end
        if (("DraggableSliderControl::DraggableSliderControl::IsBeingDragged") == self.type_pGDInstruction) and self.state:hasViewControl(layer) then
            return self.state:draggingControl(layer)
        end
        if (string.sub(self.type_pGDInstruction, 1, #"RectangleMovement::RectangleMovement::Is") == "RectangleMovement::RectangleMovement::Is") then
            return layer.rectanglePath:matches(string.sub(self.type_pGDInstruction, (self.type_pGDInstruction:lastIndexOf(":") + 1) + 1))
        end
        if (string.sub(self.type_pGDInstruction, 1, #"Flash::Flash") == "Flash::Flash") and ("::IsFlashing" == "" or string.sub(self.type_pGDInstruction, -#"::IsFlashing") == "::IsFlashing") then
            local kind = string.sub(self.type_pGDInstruction, (7) + 1, self.type_pGDInstruction:lastIndexOf("::"))
            return self.state:flash(layer, self:p(1), kind, 0.1):running()
        end
        if (self.type_pGDInstruction == "CurvedMovement::SpeedPathMovement::Speed") then
            return self:matches(self.state.curves:speed(layer), 2)
        end
        if (self.type_pGDInstruction == "Player::PlayerBehavior::CanPutBomb") then
            return self:canPutBomb(layer)
        end
        if self.behaviorExpressions_pGDInstruction:containsKey(self.type_pGDInstruction) then
            local node = self.behaviorExpressions_pGDInstruction:get(self.type_pGDInstruction)
            local args = java_new_array(nil, ((((self.parameters_f_pGDInstruction.n or #self.parameters_f_pGDInstruction) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            args[2] = layer
            args[3] = self:p(1)
            local others = ArrayList.new()
            for p = 2, (self.parameters_f_pGDInstruction.n or #self.parameters_f_pGDInstruction) - 1 do
                self:collect(self:p(p), others)
                args[p + 1 + 1] = (function() if others:isEmpty() then return self:s(p) else return others:get(0) end end)()
            end
            node:processExtensionParams(args, java_typed_array("I", java_new_array(0, (args.n or #args))), java_typed_array("J", java_new_array(0, (args.n or #args))), java_typed_array("F", java_new_array(0.0, (args.n or #args))))
            local result = node:getReturnValue()
            if (type(result) == "string") and (self.parameters_f_pGDInstruction.n or #self.parameters_f_pGDInstruction) >= 4 then
                return GDInstructionOperands.compare((((result) < self:s(3) and -1) or ((result) > self:s(3) and 1) or 0), self:p(2), 0)
            end
            if (type(result) == "number") and (self.parameters_f_pGDInstruction.n or #self.parameters_f_pGDInstruction) >= 4 and ((("=") == self:p(2)) or (("!=") == self:p(2)) or (string.sub(self:p(2), 1, #"<") == "<") or (string.sub(self:p(2), 1, #">") == ">")) then
                return self:matches(((result) + 0.0), 2)
            end
            return require("allbinary_java").equals(true, result)
        end
        do
            local switch_value = self.type_pGDInstruction
            local stick
            local stickX
            local stickY
            local pushed
            local distanceTargets
            local limit
            local booleanPath
            local objectNumber
            local value
            local effect
            local colliders
            local vx
            local vy
            local angle
            if switch_value == "Tween::Exists" or switch_value == "Tween::HasFinished" then
                return self.state.tweens:finished(layer, self:s(2))
            elseif switch_value == "Tween::IsPlaying" then
                return self.state.tweens:playing(layer, self:s(2))
            elseif switch_value == "CompareObjectTimer" then
                return self:matches(self.state:objectSeconds(layer, self:s(1)), 2)
            elseif switch_value == "AnimatableCapability::AnimatableBehavior::Index" then
                return self:matches(anyType.animation, 2)
            elseif switch_value == "OpacityCapability::OpacityBehavior::Value" then
                return self:matches(anyType.opacity, 2)
            elseif switch_value == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way" or switch_value == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way" then
                if not (java_instanceof(anyType, SoftJoystickInterface)) or not (self.state:pointerDown()) then
                    return false
                end
                stick = anyType
                if not (self.state:hasPointer(stick:getId())) then
                    return false
                end
                stickX = stick:StickForceX()
                stickY = stick:StickForceY()
                if java_fmax(math.abs(stickX), math.abs(stickY)) < 0.1 then
                    return false
                end
                if ("8Way" == "" or string.sub(self.type_pGDInstruction, -#"8Way") == "8Way") then
                    local vertical = (function() if math.abs(stickY) > 0.4142 * math.abs(stickX) then return ((function() if stickY < 0.0 then return "Down" else return "Up" end end)()) else return "" end end)()
                    local horizontal = (function() if math.abs(stickX) > 0.4142 * math.abs(stickY) then return ((function() if stickX < 0.0 then return "Left" else return "Right" end end)()) else return "" end end)()
                    return (require("allbinary_java").to_string(vertical) .. require("allbinary_java").to_string(horizontal)):equalsIgnoreCase(self:s(1))
                end
                pushed = (function() if math.abs(stickX) > math.abs(stickY) then return ((function() if stickX < 0.0 then return "Left" else return "Right" end end)()) else return ((function() if stickY < 0.0 then return "Down" else return "Up" end end)()) end end)()
                return (string.lower(pushed) == string.lower(self:s(1)))
            elseif switch_value == "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround" then
                return self.state.topDown:movingAround(layer, self:n(2), self:n(3))
            elseif switch_value == "TopDownMovementBehavior::IsMoving" then
                return self.state.topDown:moving(layer) or not rawequal(layer:getVelocityProperties():getVelocityXBasicDecimalP():getUnscaled(), 0) or not rawequal(layer:getVelocityProperties():getVelocityYBasicDecimalP():getUnscaled(), 0)
            elseif switch_value == "Distance" then
                distanceTargets = ArrayList.new()
                self:collect(self:p(1), distanceTargets)
                limit = self:n(2)
                for java_i_N218888, otherLayer in require("allbinary_java").each(distanceTargets) do
                    if not rawequal(layer, otherLayer) and not (otherLayer:isDestroyed()) and require("java.lang.Math").hypot((((otherLayer.gdObject:CenterX() - anyType:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((otherLayer.gdObject:CenterY() - anyType:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) < limit then
                        return true
                    end
                end
                return false
            elseif switch_value == "ZOrder" or switch_value == "Plan" then
                return self:matches((((anyType.zOrder - anyType.placementDepthBase) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 1)
            elseif switch_value == "TileMap::TilemapJsonFile" then
                return (layer.tiledScene.file == self:p(1))
            elseif switch_value == "TileMap::DisplayMode" then
                return (layer.tiledScene.mode == self:s(1))
            elseif switch_value == "TileMap::LayerIndex" then
                return self:matches(layer.tiledScene.index, 1)
            elseif switch_value == "Sprite" then
                return self:matches(layer:getIndexedAnimationInterface():getFrame(), 1)
            elseif switch_value == "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround" then
                return self.state.paths:movingAround(layer, self:n(2), self:n(3))
            elseif switch_value == "PathfindingBehavior::Speed" then
                return self:matches(self.state.paths:speed(layer), 2)
            elseif switch_value == "BehaviorActivated" then
                return self.state:enabled(layer, self:p(1))
            elseif switch_value == "CharacterMovement::IsMoving" then
                return self.state.topDown:moving(layer) or self.state:enabled(layer, self:p(2)) and self.state.navigation:distanceSquared(layer) > 9
            elseif switch_value == "NavMeshPathfinding::DestinationReached" then
                return self.state.navigation:reached(layer)
            elseif switch_value == "NavMeshPathfinding::PathFound" then
                return self.state.navigation:found(layer)
            elseif switch_value == "Physics2::IsSleeping" then
                return self.state:physics():sleeping(layer)
            elseif switch_value == "Physics2::JointFirstObject" then
                return self.state:physics():firstJointBody(layer, java_int(self:n(2)))
            elseif switch_value == "PathfindingBehavior::PathFound" then
                return self.state.paths:found(layer)
            elseif switch_value == "ScalableCapability::ScalableBehavior::X" then
                return self:matches(anyType.scaleX, 2)
            elseif switch_value == "ScalableCapability::ScalableBehavior::Y" then
                return self:matches(anyType.scaleY, 2)
            elseif switch_value == "ResizableCapability::ResizableBehavior::Width" then
                return self:matches(anyType.width, 2)
            elseif switch_value == "ResizableCapability::ResizableBehavior::Height" then
                return self:matches(anyType.height, 2)
            elseif switch_value == "ScaleWidth" then
                return self:matches(anyType.scaleX, 1)
            elseif switch_value == "BBText::IsWrappingWidth" then
                return self:matches(layer:textStyle().wrap, 1)
            elseif switch_value == "Video::ToggleRequested" then
                do
                    if not (self.state:overPointer(layer, self.util:MouseX(), self.util:MouseY())) then
                        return anyType.video:toggleRequested(false)
                    end
                    if self.state:held("Space") then
                        return anyType.video:toggleRequested(true)
                    end
                    if not (self.state:pointerReleased("Left")) then
                        return anyType.video:toggleRequested(false)
                    end
                    local videoControls = ArrayList.new()
                    self:collect(self:p(1), videoControls)
                    for java_i_N220937, button in require("allbinary_java").each(videoControls) do
                        if self.state:clicked(button) then
                            return anyType.video:toggleRequested(true)
                        end
                    end
                    self:collect(self:p(2), videoControls)
                    for java_i_N221106, control in require("allbinary_java").each(videoControls) do
                        if self.state:clicked(control) then
                            return anyType.video:toggleRequested(false)
                        end
                    end
                    return anyType.video:toggleRequested(self.state:clicked(layer))
                end
            elseif switch_value == "Video::WasPlaying" then
                return anyType.video:wasPlaying()
            elseif switch_value == "Video::WasPaused" then
                return not (anyType.video:wasPlaying())
            elseif switch_value == "Video::Play" then
                return anyType.video:playing()
            elseif switch_value == "Video::Pause" then
                return not (anyType.video:playing())
            elseif switch_value == "Video::Mute" then
                return anyType.video:muted()
            elseif switch_value == "Video::Loop" then
                return anyType.video:looping()
            elseif switch_value == "Video::Volume" then
                return self:matches(anyType.video:volume(), 1)
            elseif switch_value == "Video::CurrentTime" then
                return self:matches(anyType.video:time(), 1)
            elseif switch_value == "Opacity" or switch_value == "CompareOpacity" or switch_value == "TextObject::Opacity" then
                return self:matches(anyType.opacity, 1)
            elseif switch_value == "PosX" then
                return self:matches(anyType:X(), 1)
            elseif switch_value == "PosY" then
                return self:matches(anyType:Y(), 1)
            elseif switch_value == "ObjectVariableChildCount" then
                return self:matches(self.variables:count(anyType, self:structurePath(self:p(1))), 2)
            elseif switch_value == "BooleanObjectVariable" then
                booleanPath = (function() if (string.find(self:p(1), "[", 1, true) ~= nil) then return self:structurePath(self:p(1)) else return self:p(1) end end)()
                return rawequal((self.variables:has(anyType, booleanPath) and require("allbinary_java").equals(true, self.variables:get(anyType, booleanPath))), (string.lower(tostring(self:p(2))) == "true"))
            elseif switch_value == "ObjectVariableAsBoolean" then
                return rawequal(require("allbinary_java").equals(true, self.variables:get(anyType, self:p(1))), (string.lower(tostring(self:p(2))) == "true"))
            elseif switch_value == "TextInput::TextInputObject::IsInputSubmitted" then
                return self:isSubmitted(layer)
            elseif switch_value == "TextInput::TextInputObject::Focused" then
                return layer:getDimensionalBehavior():getAnimationBehavior():hasFocus()
            elseif switch_value == "CompareObjectText" or switch_value == "TextInput::TextInputObject::Text" then
                return GDInstructionOperands.compare(((layer:Text() < self:s(2) and -1) or (layer:Text() > self:s(2) and 1) or 0), self:p(1), 0)
            elseif switch_value == "TextContainerCapability::TextContainerBehavior::Value" then
                return GDInstructionOperands.compare(((layer:Text() < self:s(3) and -1) or (layer:Text() > self:s(3) and 1) or 0), self:p(2), 0)
            elseif switch_value == "VarObjet" then
                if (string.find(self:p(3), ".Variable(", 1, true) ~= nil) or (type(self.variables:get(anyType, self:p(1))) == "string") then
                    return self:matches(self:numericVariable(anyType, self:p(1)), 2)
                end
                objectNumber = self.variables:get(anyType, self:p(1))
                return self:matches((function() if (type(objectNumber) == "number") then return ((objectNumber) + 0.0) else return 0 end end)(), 2)
            elseif switch_value == "NumberObjectVariable" then
                objectNumber = self.variables:get(anyType, self:p(1))
                return self:matches((function() if (type(objectNumber) == "number") then return ((objectNumber) + 0.0) else return 0 end end)(), 2)
            elseif switch_value == "StringObjectVariable" then
                value = (function() if self.variables:has(anyType, self:p(1)) then return require("allbinary_java").to_string(self.variables:get(anyType, self:p(1))) else return "" end end)()
                return GDInstructionOperands.compare(((value < self:s(3) and -1) or (value > self:s(3) and 1) or 0), self:p(2), 0)
            elseif switch_value == "IsEffectEnabled" then
                effect = self:s(1)
                return anyType:hasEffect(effect) and not ((("false") == self.state:effects(layer):get(effect)))
            elseif switch_value == "Checkbox::Checkbox::IsChecked" then
                return layer:control():checked()
            elseif switch_value == "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged" then
                return self.state:enabled(layer, "PanelSpriteSlider") and self.state:pressing(layer)
            elseif switch_value == "LevelSelector::LevelSelector::IsAnyLevelChosen" then
                return layer.selector.chosen > 0
            elseif switch_value == "TopDownMovementBehavior::XVelocity" then
                return self:matches(self.state.topDown:velocity(layer, true), 2)
            elseif switch_value == "TopDownMovementBehavior::YVelocity" then
                return self:matches(self.state.topDown:velocity(layer, false), 2)
            elseif switch_value == "Visible" then
                return layer:isVisible()
            elseif switch_value == "Invisible" then
                return not (layer:isVisible())
            elseif switch_value == "Arret" then
                return rawequal(layer:getVelocityProperties():getVelocityXBasicDecimalP():getUnscaled(), 0) and rawequal(layer:getVelocityProperties():getVelocityYBasicDecimalP():getUnscaled(), 0) and rawequal(layer:getVelocityProperties():getVelocityZBasicDecimalP():getUnscaled(), 0)
            elseif switch_value == "Animation" then
                return self:matches(anyType.animation, 1)
            elseif switch_value == "PlatformBehavior::CanJump" then
                return self.state.platforms:canJump(layer)
            elseif switch_value == "PlatformBehavior::IsJumping" then
                return self.state.platforms:jumping(layer)
            elseif switch_value == "Turret::Turret::IsMoving" then
                return layer.gdObject:turret(self:p(1)):moving()
            elseif switch_value == "PlatformBehavior::IsMoving" then
                return self.state.platforms:moving(layer)
            elseif switch_value == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" then
                return self.state.platforms:movingEvenALittle(layer)
            elseif switch_value == "PlatformBehavior::IsFalling" then
                return self.state.platforms:falling(layer)
            elseif switch_value == "PlatformBehavior::IsOnLadder" then
                return self.state.platforms:onLadder(layer)
            elseif switch_value == "PlatformBehavior::IsOnFloor" then
                return self.state.platforms:grounded(layer)
            elseif switch_value == "PanelSpriteButton::PanelSpriteButton::IsClicked" or switch_value == "ButtonStates::ButtonFSM::IsClicked" then
                return self.state:clicked(layer)
            elseif switch_value == "ObjectTimerPaused" then
                return self.state:objectTimerPaused(layer, self:s(1))
            elseif switch_value == "ObjectTimer" then
                return self.state:objectTimerReached(layer, self:s(1), self:n(2))
            elseif switch_value == "ButtonStates::ButtonFSM::IsHovered" then
                return self.state:hovered(layer, self.util:MouseX(), self.util:MouseY())
            elseif switch_value == "PanelSpriteButton::PanelSpriteButton::IsPressed" or switch_value == "ButtonStates::ButtonFSM::IsPressed" then
                return self.state:pressing(layer)
            elseif switch_value == "FlippableCapability::FlippableBehavior::FlippedX" then
                return anyType.scaleX < 0.0
            elseif switch_value == "FlippableCapability::FlippableBehavior::FlippedY" then
                return anyType.scaleY < 0.0
            elseif switch_value == "HasNoForces" then
                return rawequal(self.state.eventForces:speed(layer), 0.0) and rawequal(layer:isMovingX(), 0) and rawequal(layer:isMovingY(), 0)
            elseif switch_value == "DraggableBehavior::Dragged" then
                return self.state:dragging(layer, self:p(1))
            elseif switch_value == "CancellableDraggable::CancellableDraggable::DraggingIsCancelled" then
                return self.state:dragCancelled(layer)
            elseif switch_value == "DraggableBehavior::Dropped" then
                return self.state:dropped(layer)
            elseif switch_value == "Physics2::IsStatic" then
                return self.state:physics():stationary(layer)
            elseif switch_value == "Physics2::LinearVelocityLength" then
                return self:matches(require("java.lang.Math").hypot(self.state:physics():velocity(layer, true), self.state:physics():velocity(layer, false)), 2)
            elseif switch_value == "Physics2::CollisionStarted" or switch_value == "Physics2::Collision" then
                colliders = ArrayList.new()
                self:collect(self:p(2), colliders)
                return self.state:physics():touching(layer, colliders, (("Physics2::CollisionStarted") == self.type_pGDInstruction))
            elseif switch_value == "CollisionPoint" then
                return self.state.platforms:contains(layer, (((java_round_l(self:n(1) + self.originX_pGDInstruction * math.abs(anyType.scaleX))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l(self:n(2) + self.originY_pGDInstruction * math.abs(anyType.scaleY))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            elseif switch_value == "SpineObject::SpineObject::Animation" then
                return GDInstructionOperands.compare(anyType.animationMixingDuration, self:p(1), self:n(2))
            elseif switch_value == "AnimatableCapability::AnimatableBehavior::Name" then
                return GDInstructionOperands.compare(((anyType:getAnimationFromIndex(anyType.animation) < self:s(3) and -1) or (anyType:getAnimationFromIndex(anyType.animation) > self:s(3) and 1) or 0), self:p(2), 0)
            elseif switch_value == "AnimationName" then
                return (self:s(1) == anyType:getAnimationFromIndex(anyType.animation))
            elseif switch_value == "SourisSurObjet" or switch_value == "IsCursorOnObject" then
                return self.state:hovered(layer, self.util:MouseX(), self.util:MouseY())
            elseif switch_value == "AnimatableCapability::AnimatableBehavior::HasAnimationEnded" then
                return layer:singleFrameEnded() or layer:hasAnimationEnded()
            elseif switch_value == "AnimationEnded" or switch_value == "AnimationEnded2" then
                return layer:hasAnimationEnded()
            elseif switch_value == "AngleOfDisplacement" or switch_value == "IsTotalForceAngleAround" then
                vx = (layer:getVelocityProperties():getVelocityXBasicDecimalP():getUnscaled() + 0.0)
                vy = (layer:getVelocityProperties():getVelocityYBasicDecimalP():getUnscaled() + 0.0)
                angle = (function() if self.state.eventForces:speed(layer) > 0.0 then return self.state.eventForces:angle(layer) else return math.deg(math.atan(vy, vx)) end end)()
                if (("AngleOfDisplacement") == self.type_pGDInstruction) then
                    return math.abs(self:n(1) - ((function() if angle < 0.0 then return angle + 360.0 else return angle end end)())) < self:n(2) / 2.0
                end
                return GDInstruction.around(angle, self:n(1), self:n(2))
            else
                return self:matches(GDInstructionOperands.property(anyType, self.type_pGDInstruction), 1)
            end
            ::switch_N217100::
        end
end
java_overload(GDInstruction, "test", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer")


function GDInstruction.around(angle, target, tolerance)
        angle = angle + 0.0
        target = target + 0.0
        tolerance = tolerance + 0.0
        return math.abs(require("java.lang.Math").IEEEremainder(angle - target, 360)) <= tolerance
end


-- throws Exception
function GDInstruction:centerPosition(position, size, op)
        local center = (position + 0.0) + (size + 0.0) * 0.5
        local value = self:n((((op + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        do
            local switch_value = self:p(op)
            if switch_value == "+" then
                return (((position + java_int(value)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            elseif switch_value == "-" then
                return (((position - java_int(value)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            elseif switch_value == "*" then
                return java_int((center * value - (size + 0.0) * 0.5))
            elseif switch_value == "/" then
                return (function() if rawequal(value, 0.0) then return position else return java_int((center / value - (size + 0.0) * 0.5)) end end)()
            else
                return java_int((value - (size + 0.0) * 0.5))
            end
            ::switch_N227552::
        end
end
java_overload(GDInstruction, "centerPosition", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" end, "INT:,INT:,INT:")


-- throws Exception
function GDInstruction:reflect(factory)
        self:collect(self:p(5), self.selection)
        if self.selection:isEmpty() then
            return false
        end
        local surface = self.selection:get(0):getYP()
        self:collect(self:p(2), self.selection)
        do
            self.selected = 0
            while self.selected < self.selection:size() do
            do
            local source = self.selection:get(self.selected)
            if source:isDestroyed() then
                goto continue_N228209
            end
            if not (self.state.reflections:containsKey(source)) then
                self.state.reflections:put(source, HashMap.new())
            end
            local copies = self.state.reflections:get(source)
            local target = self:p(1)
            local x = source:getXP()
            local y = (((2 * surface - source:getYP() - source.gdObject.height + java_int(self:n(3))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if not (copies:containsKey(target)) or copies:get(target):isDestroyed() then
                copies:put(target, factory:create(self.state, x, y, self:s(7)))
            end
            local mirror = copies:get(target)
            if (("yes") == self:p(8)) or (("true") == self:p(8)) then
                mirror:setDestroyed(true)
                copies:remove(target)
                goto continue_N228209
            end
            mirror:setVisible(source:isVisible() and (y + 0.0) >= (source:getYP() + 0.0) + self:n(9))
            mirror:reflect(source, x, y, java_int(self:n(4)))
            end
            ::continue_N228209::
            self.selected = (((self.selected + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return true
end
java_overload(GDInstruction, "reflect", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDExtensionObjectList")) end, "ClassOrInterfaceType:GDExtensionObjectList")


-- throws Exception
function GDInstruction:bounce(layer)
        local obstacles = ArrayList.new()
        self:collect(self:p(2), obstacles)
        for java_i_N229547, obstacle in require("allbinary_java").each(obstacles) do
            do
            if rawequal(obstacle, layer) or obstacle:isDestroyed() then
                goto continue_N229547
            end
            if not rawequal(obstacle.field, GDMarchingField.EMPTY) then
                local shift = java_typed_array("D", java_new_array(0.0, 2))
                if not (GDInstruction.fieldContact(obstacle.field, layer, shift)) then
                    goto continue_N229547
                end
                local horizontal = not rawequal(shift[1], 0.0)
                local sign = (function() if ((function() if horizontal then return shift[1] else return shift[2] end end)()) < 0.0 then return -(1) else return 1 end end)()
                if horizontal then
                    local value = layer:getVelocityProperties():getVelocityXBasicDecimalP():getUnscaled()
                    layer:getVelocityProperties():getVelocityXBasicDecimalP():setint((((sign * (((math.abs(value)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                else
                    local value = layer:getVelocityProperties():getVelocityYBasicDecimalP():getUnscaled()
                    layer:getVelocityProperties():getVelocityYBasicDecimalP():setint((((sign * (((math.abs(value)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                end
                self.state.eventForces:reflect(layer, horizontal, sign)
                layer:setPosition((((layer:getXP() + java_int(shift[1])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((layer:getYP() + java_int(shift[2])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer:getZP())
                layer.gdObject.forceAngle = layer:linearVelocityAngle()
                layer:updateGDObject(0)
                break
            end
            if obstacle.gdObject.orbitSurface and rawequal(layer.gdObject:Angle(), 0) and self.state.eventForces:speed(layer) > 0.0 and (self.type_pGDInstruction == "Bounce::Bounce::BounceOff") then
                local contact = java_typed_array("D", java_new_array(0.0, 3))
                if not (GDInstruction.orbitContact(obstacle.gdObject, layer.gdObject, contact)) then
                    goto continue_N229547
                end
                self.state.eventForces:reflectNormal(layer, contact[1], contact[2])
                layer:setPosition((((layer:getXP() + (((java_round_l(contact[1] * contact[3])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((layer:getYP() + (((java_round_l(contact[2] * contact[3])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer:getZP())
                layer:updateGDObject(0)
                break
            end
            local dx = (((math.min(layer:getX2(), obstacle:getX2()) - math.max(layer:getXP(), obstacle:getXP())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local dy = (((math.min(layer:getY2(), obstacle:getY2()) - math.max(layer:getYP(), obstacle:getYP())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if dx < 0 or dy < 0 then
                goto continue_N229547
            end
            local horizontal = ("Horizontally" == "" or string.sub(self.type_pGDInstruction, -#"Horizontally") == "Horizontally") or (not (("Vertically" == "" or string.sub(self.type_pGDInstruction, -#"Vertically") == "Vertically")) and dx < dy)
            local x = layer:getXP()
            local y = layer:getYP()
            if horizontal then
                local sign = (function() if (((x + layer:getX2()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < (((obstacle:getXP() + obstacle:getX2()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then return -(1) else return 1 end end)()
                local value = layer:getVelocityProperties():getVelocityXBasicDecimalP():getUnscaled()
                layer:getVelocityProperties():getVelocityXBasicDecimalP():setint((((sign * (((math.abs(value)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                self.state.eventForces:reflect(layer, true, sign)
                layer:setPosition((((x + sign * (dx + 1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), y, layer:getZP())
            else
                local sign = (function() if (((y + layer:getY2()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < (((obstacle:getYP() + obstacle:getY2()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then return -(1) else return 1 end end)()
                local value = layer:getVelocityProperties():getVelocityYBasicDecimalP():getUnscaled()
                layer:getVelocityProperties():getVelocityYBasicDecimalP():setint((((sign * (((math.abs(value)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                self.state.eventForces:reflect(layer, false, sign)
                layer:setPosition(x, (((y + sign * (dy + 1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer:getZP())
            end
            layer.gdObject.forceAngle = layer:linearVelocityAngle()
            layer:updateGDObject(0)
            break
            end
            ::continue_N229547::
        end
end
java_overload(GDInstruction, "bounce", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer")


-- throws Exception
function GDInstruction:speedValue(current, operator)
        current = current + 0.0
        local operand = self:n((((operator + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        do
            local switch_value = self:p(operator)
            if switch_value == "+" then
                return current + operand
            elseif switch_value == "-" then
                return current - operand
            elseif switch_value == "*" then
                return current * operand
            elseif switch_value == "/" then
                return (function() if rawequal(operand, 0.0) then return current else return current / operand end end)()
            else
                return operand
            end
            ::switch_N232774::
        end
end
java_overload(GDInstruction, "speedValue", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "DOUBLE:,INT:")


-- throws Exception
function GDInstruction:spawn(index, picked, target)
        self.spawnTarget_pGDInstruction[1] = target
        return self:execute(index, picked)
end
java_overload(GDInstruction, "spawn", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) and (java_a3 == nil or java_is(java_a3, "GDExtensionObjectList")) end, "INT:,ArrayType:[ClassOrInterfaceType:GDGameLayer,ClassOrInterfaceType:GDExtensionObjectList")


function GDInstruction.moveStackRange(destination, height, source, lower, upper)
        local first = math.max(0, lower)
        local last = math.min(upper, source:size() - 1)
        if first > last then
            return
        end
        local position = (function() if height < 0 then return math.max(0, (((destination:size() + height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) else return math.min(height, destination:size()) end end)()
        local moved = ArrayList.new(source:subList(first, (((last + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        source:subList(first, (((last + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)):clear()
        destination:addAll(math.min(position, destination:size()), moved)
end


-- throws Exception
function GDInstruction:change(layer)
        if not rawequal(layer.strokeSurface, GDStrokeSurface.EMPTY) and (string.sub(self.type_pGDInstruction, 1, #"PrimitiveDrawing::") == "PrimitiveDrawing::") then
            local surface = layer.strokeSurface
            do
                local switch_value = self.type_pGDInstruction
                local centerX
                local centerY
                if switch_value == "PrimitiveDrawing::Drawer::ClearShapes" then
                    surface:clear()
                    return
                elseif switch_value == "PrimitiveDrawing::OutlineColor" or switch_value == "PrimitiveDrawing::FillColor" then
                    surface:setColor(GDRichText.rgb(self:s(1)))
                    return
                elseif switch_value == "PrimitiveDrawing::LineV2" then
                    do
                        local x = self:n(3)
                        local y = self:n(4)
                        local start = rawequal(surface:width(), 0) and self.state:pressNumber() > 0
                        local priorX = (function() if start then return x else return self:n(1) end end)()
                        local priorY = (function() if start then return y else return self:n(2) end end)()
                        surface:stroke(priorX - (layer:getXP() + 0.0), priorY - (layer:getYP() + 0.0), x - (layer:getXP() + 0.0), y - (layer:getYP() + 0.0), self:n(5))
                        return
                    end
                elseif switch_value == "PrimitiveDrawing::Circle" then
                    centerX = self:n(1) - (layer:getXP() + 0.0)
                    centerY = self:n(2) - (layer:getYP() + 0.0)
                    surface:stroke(centerX, centerY, centerX, centerY, 2.0 * self:n(3))
                    return
                else
                    
                end
                ::switch_N234179::
            end
        end
        if self.fieldCellWidth_pGDInstruction > 0 and rawequal(layer.field, GDMarchingField.EMPTY) then
            layer:initField(self.util:SceneWindowWidth(), self.util:SceneWindowHeight(), self.fieldCellWidth_pGDInstruction, self.fieldCellHeight_pGDInstruction)
            layer.field:setInterpolated(true)
            layer.field:setFill(255, 255, 255, 255)
        end
        if (string.sub(self.type_pGDInstruction, 1, #"Flash::Flash") == "Flash::Flash") then
            local kind = string.sub(self.type_pGDInstruction, (7) + 1, self.type_pGDInstruction:lastIndexOf("::"))
            local flash = self.state:flash(layer, self:p(1), kind, 0.1)
            if ("::Stop" == "" or string.sub(self.type_pGDInstruction, -#"::Stop") == "::Stop") then
                flash:stop(layer, self.state)
            elseif ("::SetHalfPeriodTime" == "" or string.sub(self.type_pGDInstruction, -#"::SetHalfPeriodTime") == "::SetHalfPeriodTime") then
                flash:period(self:adjusted(flash:period(), 2))
            elseif ("::Flash" == "" or string.sub(self.type_pGDInstruction, -#"::Flash") == "::Flash") then
                local opacity = (kind == "FlashOpacity")
                flash:start(layer, self.state, self:n((function() if opacity then return 3 else return 2 end end)()), (function() if (kind == "FlashColor") then return self.util:createTint(GDInstruction.tintColor(self:s(3))) else return layer.gdObject.basicColor end end)(), (function() if opacity then return self:n(4) else return 0 end end)(), (function() if (kind == "FlashEffect") then return self:s(3) else return "" end end)())
            end
            return
        end
        do
            local switch_value = self.type_pGDInstruction
            local priorId
            local playerId
            local additions
            local stack
            local removals
            local owner
            local legacyFlip
            local flip
            local diskX
            local diskY
            local absolute
            local shiftX
            local shiftY
            local jointId
            local output
            local handle
            local joint
            local physics
            local velocityX
            local v
            local radians
            local velocity
            local forceAngleRadians
            local magnitude
            local enabled
            local speedSetting
            local motionSetting
            local x
            local y
            local duration
            local animationOperand
            local oldAnimation
            local change
            local nextAnimation
            local nameIndex
            local nextX
            local nextY
            local horizontal
            local current
            local operand
            local result
            local field
            local number
            local priorNumber
            local updated
            local scaleValue
            local starPath
            local stars
            local operandZ
            local hitArgs
            local healthArgs
            local magnets
            local magnet
            local magneticX
            local magneticY
            local separation
            local destinations
            local target
            local heading
            local forceX
            local forceY
            local walking
            local navigating
            local fromAngle
            local angleDistance
            local turnLimit
            local barriers
            local aimX
            local aimY
            local dx
            local dy
            local setting
            local inputValue
            local tint
            local changeWidth
            local dimension
            local operatorIndex
            local value
            local opacity
            local scale
            local delta
            local previous
            local prefix
            local bases
            local effect
            local effects
            if switch_value == "PlayingCard::PlayingCard::SetCardId" then
                self:setCardId(layer, self:p(1), self:n(2))
                
            elseif switch_value == "GamepadTester::GamepadTester::SetPlayerId" then
                priorId = (function() if rawequal((layer.gamepadTester.n or #layer.gamepadTester), 0) then return 1 else return layer.gamepadTester[1].player end end)()
                playerId = java_int(self:adjusted(priorId, 1))
                layer.gamepadTester = {GDGamepadTester.new(self.state, playerId, self.testerControls_pGDInstruction, self.testerWidth_pGDInstruction, self.testerHeight_pGDInstruction, self.testerSceneWidth_pGDInstruction, self.testerSceneHeight_pGDInstruction)}
                layer:setTextGeometry(self.testerWidth_pGDInstruction, self.testerHeight_pGDInstruction)
                
            elseif switch_value == "Player::PlayerBehavior::PutBomb" then
                self:putBomb(layer)
                
            elseif switch_value == "Player::PlayerBehavior::AllowToWalkOnBomb" then
                self:bombContact(layer, true)
                
            elseif switch_value == "Player::PlayerBehavior::SeparateFromBomb" then
                self:bombContact(layer, false)
                
            elseif switch_value == "ObjectStack::ObjectStack::MoveInto" then
                do
                    local sources = ArrayList.new()
                    self:collect(self:p(3), sources)
                    local height = java_int(self:n(2))
                    local lower = java_int(self:n(5))
                    local upper = java_int(self:n(6))
                    for java_i_N236979, source in require("allbinary_java").each(sources) do
                        GDInstruction.moveStackRange(self.state:stack(layer), height, self.state:stack(source), lower, upper)
                    end
                    goto switch_N236079
                end
            elseif switch_value == "ObjectStack::ObjectStack::AddOnTop" then
                additions = ArrayList.new()
                self:collect(self:p(2), additions)
                if self.newestStackMember_pGDInstruction and additions:size() > 1 then
                    additions:subList(0, additions:size() - 1):clear()
                end
                stack = self.state:stack(layer)
                for java_i_N237446, addition in require("allbinary_java").each(additions) do
                    if not (stack:contains(addition)) then
                        stack:add(addition)
                    end
                end
                
            elseif switch_value == "ObjectStack::ObjectStack::Remove" then
                removals = ArrayList.new()
                self:collect(self:p(2), removals)
                self.state:stack(layer):removeAll(removals)
                
            elseif switch_value == "ObjectStack::ObjectStack::Clear" then
                self.state:stack(layer):clear()
                
            elseif switch_value == "ObjectStack::ObjectStack::Shuffle" then
                do
                    local cards = self.state:stack(layer)
                    for i = cards:size() - 1, 0 + 1, -1 do
                        local otherIndex = java_int((math.random() * ((i + 1) + 0.0)))
                        local card = cards:get(i)
                        cards:set(i, cards:get(otherIndex))
                        cards:set(otherIndex, card)
                    end
                    goto switch_N236079
                end
            elseif switch_value == "ThreeDFlip::ThreeDFlip::Flip" then
                layer.gdObject.scaleX = -(layer.gdObject.scaleX)
                
            elseif switch_value == "ThreeDFlip::ThreeDFlip::FlipToSecond" then
                self.state:flip(layer, (("yes") == self:p(2)) or (("true") == self:p(2)))
                
            elseif switch_value == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity" then
                owner = self.state:spawner(layer)
                owner.capacity = java_int(self:adjusted(owner.capacity, 2))
                
            elseif switch_value == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod" then
                do local java_o = self.state:spawner(layer) java_o.period = java_fmax(0, self:n(2)) end
                
            elseif switch_value == "ObjectSpawner::ObjectSpawner::SpawnObject" then
                self.state:spawner(layer):spawn(self.state, layer, self.spawnTarget_pGDInstruction[1])
                
            elseif switch_value == "FlipX" then
                legacyFlip = (("yes") == self:p(1)) or (("oui") == self:p(1)) or (string.lower(tostring(self:p(1))) == "true")
                layer.gdObject.scaleX = math.abs(layer.gdObject.scaleX) * (((function() if legacyFlip then return -(1) else return 1 end end)()) + 0.0)
                
            elseif switch_value == "FlippableCapability::FlippableBehavior::FlipX" or switch_value == "FlippableCapability::FlippableBehavior::FlipY" then
                flip = (("yes") == self:p(2)) or (("oui") == self:p(2)) or (string.lower(tostring(self:p(2))) == "true")
                if ("FlipY" == "" or string.sub(self.type_pGDInstruction, -#"FlipY") == "FlipY") then
                    layer.gdObject.scaleY = math.abs(layer.gdObject.scaleY) * (((function() if flip then return -(1) else return 1 end end)()) + 0.0)
                else
                    layer.gdObject.scaleX = math.abs(layer.gdObject.scaleX) * (((function() if flip then return -(1) else return 1 end end)()) + 0.0)
                end
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::ClearField" then
                layer.field:clear()
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::SetCellWidth" then
                layer.field:setCellSize(self:n(2), layer.field:cellHeight())
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::SetCellHeight" then
                layer.field:setCellSize(layer.field:cellWidth(), self:n(2))
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::SetFillOutside" then
                layer.field:setFillOutside(self:copySetting(2))
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::SetThreshold" then
                layer.field:setThreshold(self:n(2))
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::MergeField" then
                do
                    local fields = ArrayList.new()
                    self:collect(self:p(2), fields)
                    local operation = self:s(4)
                    for java_i_N240060, field in require("allbinary_java").each(fields) do
                        if not (field:isDestroyed()) then
                            layer.field:merge(field.field, operation)
                        end
                    end
                    goto switch_N236079
                end
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::TransformField" then
                layer.field:transform(self:n(2), self:n(3))
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::FloodFrom" or switch_value == "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom" then
                layer.field:flood(self:n(2), self:n(3), self:n(4), self:n(5), (function() if (#self:p(6) == 0) then return 0 else return self:n(6) end end)(), ("::UpsidedownFloodFrom" == "" or string.sub(self.type_pGDInstruction, -#"::UpsidedownFloodFrom") == "::UpsidedownFloodFrom"))
                
            elseif switch_value == "Territory::Territory::Initialize" then
                layer.field:initializeTerritory(19)
                
            elseif switch_value == "PathPainter::PathPainter::DrawPathOnField" then
                do
                    if not (self.state.fieldPaths:containsKey(layer)) then
                        goto switch_N236079
                    end
                    local fields = ArrayList.new()
                    self:collect(self:p(2), fields)
                    for java_i_N240735, field in require("allbinary_java").each(fields) do
                        if not (field:isDestroyed()) then
                            self.state.fieldPaths:get(layer):deposit(field.field)
                        end
                    end
                    goto switch_N236079
                end
            elseif switch_value == "PathPainter::PathPainter::Abort" or switch_value == "PathPainter::PathPainter::Reset" then
                do
                    if not (self.state.fieldPaths:containsKey(layer)) then
                        goto switch_N236079
                    end
                    local path = self.state.fieldPaths:get(layer)
                    local cursorX = self:number("CursorX()")
                    local cursorY = self:number("CursorY()")
                    path:reset(("::Reset" == "" or string.sub(self.type_pGDInstruction, -#"::Reset") == "::Reset") and self.state:pointerDown("Left"), cursorX, cursorY)
                    path:display(layer, cursorX, cursorY)
                    goto switch_N236079
                end
            elseif switch_value == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked" then
                self.state:setSwitch(layer, not (self.state:checked(layer)))
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::ClampField" then
                layer.field:clamp(self:n(2), self:n(3))
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::SetGridValue" then
                layer.field:setGridValue(java_int(self:n(2)), java_int(self:n(3)), self:n(4))
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::AddHill" then
                layer.field:hill(self:n(2), self:n(3), self:n(4), self:n(5), self:n(6), self:n(7), self:s(8))
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::AddLine" then
                layer.field:stroke(self:n(2), self:n(3), self:n(4), self:n(5), self:n(6), self:n(7), false)
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::AddDisk" or switch_value == "MarchingSquares::MarchingSquaresBehavior::MaskDisk" then
                diskX = self:n(2)
                diskY = self:n(3)
                layer.field:stroke(diskX, diskY, diskX, diskY, self:n(4), self:n(5), ("MaskDisk" == "" or string.sub(self.type_pGDInstruction, -#"MaskDisk") == "MaskDisk"), ("AddDisk" == "" or string.sub(self.type_pGDInstruction, -#"AddDisk") == "AddDisk") and (("Addition") == self:s(6)))
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::DrawField" then
                layer.field:draw()
                
            elseif switch_value == "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes" then
                layer.field:updateHitboxes()
                
            elseif switch_value == "SnapToGrid::SnapObjectToVirtualGrid" then
                do
                    local cellWidth = self:n(2)
                    local cellHeight = self:n(3)
                    if cellWidth <= 0.0 or cellHeight <= 0.0 then
                        goto switch_N236079
                    end
                    local offsetX = self:n(4)
                    local offsetY = self:n(5)
                    local x = (((java_round_l(cellWidth * math.floor(((layer.gdObject:X() + 0.0) - offsetX) / cellWidth + 0.5) + offsetX)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local y = (((java_round_l(cellHeight * math.floor(((layer.gdObject:Y() + 0.0) - offsetY) / cellHeight + 0.5) + offsetY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    layer:setPosition(x, y, layer:getZP())
                    layer:updateGDObject(0)
                    goto switch_N236079
                end
            elseif switch_value == "PrimitiveDrawing::OutlineOpacity" then
                if java_instanceof(layer.primitiveDrawing, GDPrimitiveDrawing) then
                    local outline = layer.primitiveDrawing
                    outline.outlineOpacity = math.max(0, math.min(255, java_int(self:adjusted(outline.outlineOpacity, 1))))
                end
                
            elseif switch_value == "PrimitiveDrawing::OutlineSize" then
                if self.drawingStyle_pGDInstruction and java_instanceof(layer.primitiveDrawing, GDPrimitiveDrawing) then
                    local outlines = layer.primitiveDrawing
                    outlines.outlineSize = math.max(0, java_int(self:adjusted(outlines.outlineSize, 1)))
                    goto switch_N236079
                end
                do local java_o = layer:control() java_o.thickness = math.max(0, (((java_round_l(self:adjusted(layer:control().thickness, 1))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) end
                
            elseif switch_value == "PrimitiveDrawing::Rectangle" then
                if self.drawingStyle_pGDInstruction and java_instanceof(layer.primitiveDrawing, GDPrimitiveDrawing) then
                    local rectangles = layer.primitiveDrawing
                    local ox = (function() if rectangles.absolute then return layer:getXP() else return 0 end end)()
                    local oy = (function() if rectangles.absolute then return layer:getYP() else return 0 end end)()
                    rectangles:rectangle((((java_int(self:n(1)) - ox) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_int(self:n(2)) - oy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_int(self:n(3)) - ox) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_int(self:n(4)) - oy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    goto switch_N236079
                end
                self.state:addViewControl(layer)
                absolute = java_instanceof(layer.primitiveDrawing, GDPrimitiveDrawing) and (layer.primitiveDrawing).absolute
                shiftX = (function() if absolute then return layer:getXP() else return 0 end end)()
                shiftY = (function() if absolute then return layer:getYP() else return 0 end end)()
                layer:control():rectangle((((java_int(self:n(1)) - shiftX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_int(self:n(2)) - shiftY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_int(self:n(3)) - shiftX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_int(self:n(4)) - shiftY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer:control().outline)
                
            elseif switch_value == "PrimitiveDrawing::FillOpacity" then
                if not rawequal(layer.field, GDMarchingField.EMPTY) then
                    layer.field:setFillOpacity(java_int(self:adjusted(layer.field:fillOpacity(), 1)))
                end
                if java_instanceof(layer.primitiveDrawing, GDPrimitiveDrawing) then
                    local painter = layer.primitiveDrawing
                    painter.fillOpacity = math.max(0, math.min(255, java_int(self:adjusted(painter.fillOpacity, 1))))
                end
                
            elseif switch_value == "PrimitiveDrawing::OutlineColor" or switch_value == "PrimitiveDrawing::FillColor" or switch_value == "PrimitiveDrawing::LineV2" or switch_value == "PrimitiveDrawing::Line" or switch_value == "PrimitiveDrawing::Circle" then
                if not rawequal(layer.field, GDMarchingField.EMPTY) and (self.type_pGDInstruction == "PrimitiveDrawing::FillColor") then
                    layer.field:setFillColor(GDRichText.rgb(self:s(1)))
                    goto switch_N236079
                end
                if java_instanceof(layer.primitiveDrawing, GDPrimitiveDrawing) then
                    local drawing = layer.primitiveDrawing
                    if ("Color" == "" or string.sub(self.type_pGDInstruction, -#"Color") == "Color") then
                        local rgb = self:s(1)
                        drawing:color(("FillColor" == "" or string.sub(self.type_pGDInstruction, -#"FillColor") == "FillColor"), (function() if ((";;") == rgb) then return 0 else return GDRichText.rgb(rgb) end end)())
                    else
                        local originX = (function() if drawing.absolute then return layer:getXP() else return 0 end end)()
                        local originY = (function() if drawing.absolute then return layer:getYP() else return 0 end end)()
                        local circle = ("Circle" == "" or string.sub(self.type_pGDInstruction, -#"Circle") == "Circle")
                        drawing:draw(circle, ((((((java_round_l(self:n(1))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - originX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), ((((((java_round_l(self:n(2))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - originY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (function() if circle then return 0 else return ((((((java_round_l(self:n(3))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - originX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)(), (function() if circle then return 0 else return ((((((java_round_l(self:n(4))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - originY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)(), (((java_round_l(self:n((function() if circle then return 3 else return 5 end end)()))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    end
                end
                
            elseif switch_value == "Physics2::AddDistanceJoint" or switch_value == "Physics2::AddRevoluteJointBetweenTwoBodies" or switch_value == "Physics2::AddPrismaticJoint" or switch_value == "Physics2::AddPulleyJoint" or switch_value == "Physics2::AddGearJoint" or switch_value == "Physics2::AddWheelJoint" or switch_value == "Physics2::AddWeldJoint" or switch_value == "Physics2::AddRopeJoint" or switch_value == "Physics2::AddFrictionJoint" or switch_value == "Physics2::AddMotorJoint" then
                jointId = 0
                if (("Physics2::AddGearJoint") == self.type_pGDInstruction) then
                    jointId = self.state:physics():gear(self)
                else
                    local partners = ArrayList.new()
                    self:collect(self:p((function() if (("Physics2::AddMotorJoint") == self.type_pGDInstruction) then return 2 else return 4 end end)()), partners)
                    if partners:isEmpty() then
                        goto switch_N236079
                    end
                    jointId = self.state:physics():connect(self.type_pGDInstruction, layer, self:sourceLayer(partners), self)
                end
                output = self:p((self.parameters_f_pGDInstruction.n or #self.parameters_f_pGDInstruction) - 1)
                if jointId > 0 and not (output:isEmpty()) then
                    self.variables:set(self.scene, output, jointId)
                end
                
            elseif switch_value == "Physics2::AddMouseJoint" then
                handle = self.state:physics():mouse(layer, self:n(2), self:n(3), (function() if (#self:p(4) == 0) then return 500 else return self:n(4) end end)(), (function() if (#self:p(5) == 0) then return 10 else return self:n(5) end end)(), (function() if (#self:p(6) == 0) then return 1 else return self:n(6) end end)())
                if not ((#self:p(7) == 0)) then
                    self.variables:set(self.scene, self:p(7), handle)
                end
                
            elseif switch_value == "Physics2::AddRevoluteJoint" then
                if not (self.state:physics():ready()) then
                    self.state:afterSeconds(0, (function()
                        local java_outer_self = self
                    local o = require("java.lang.Runnable").new and require("java.lang.Runnable").new() or setmetatable({}, {__index = require("java.lang.Runnable")})
                        

                        function o:run()
                            local try_ok, try_error, try_value = pcall(function()
                                java_outer_self:execute()
                            end)
                            if not try_ok then
                                try_error = require("allbinary_java").throwable(try_error)
                                if require("allbinary_java").catches(try_error, "Exception") then
                                    try_ok = true
                                    local error = try_error
                                error(require("java.lang.IllegalStateException").new(error), 0)
                                end
                            end
                            if not try_ok then error(try_error, 0) end
                        end
                        java_overload(o, "run", 0, nil, "")
                        return o
                    end)())
                    goto switch_N236079
                end
                joint = self.state:physics():pivot(layer, self:n(2), self:n(3), (("yes") == self:p(4)), self:n(5), self:n(6), self:n(7), (("yes") == self:p(8)), self:n(9), self:n(10))
                if not ((#self:p(11) == 0)) then
                    self.variables:set(self.scene, self:p(11), joint)
                end
                
            elseif switch_value == "Physics2::SetFixedRotation" then
                self.state:physics():fixedRotation(layer, (("yes") == self:p(2)) or (string.lower(tostring(self:p(2))) == "true"))
                
            elseif switch_value == "Physics2::SetDynamic" then
                self.state:physics():dynamic(layer)
                
            elseif switch_value == "Physics2::SetStatic" then
                self.state:physics():stationaryMode(layer)
                
            elseif switch_value == "Physics2::LinearVelocityX" or switch_value == "Physics2::LinearVelocityY" then
                physics = self.state:physics()
                velocityX = ("X" == "" or string.sub(self.type_pGDInstruction, -#"X") == "X")
                v = self:speedValue(physics:velocity(layer, velocityX), 2)
                physics:velocity(layer, (function() if velocityX then return v else return physics:velocity(layer, true) end end)(), (function() if velocityX then return physics:velocity(layer, false) else return v end end)())
                
            elseif switch_value == "Physics2::LinearVelocityAngle" then
                radians = math.rad(self:n(2))
                velocity = self:n(3)
                self.state:physics():velocity(layer, velocity * math.cos(radians), velocity * math.sin(radians))
                
            elseif switch_value == "Physics2::LinearDamping" then
                self.state:physics():damping(layer, self:speedValue(self.state:physics():damping(layer), 2))
                
            elseif switch_value == "Physics2::ApplyForce" then
                self.state:physics():forceAt(layer, self:n(2), self:n(3), self:n(4), self:n(5))
                
            elseif switch_value == "Physics2::ApplyPolarImpulse" or switch_value == "Physics2::ApplyPolarForce" then
                forceAngleRadians = math.rad(self:n(2))
                magnitude = self:n(3)
                if (self.type_pGDInstruction == "Physics2::ApplyPolarImpulse") then
                    self.state:physics():impulseAt(layer, math.cos(forceAngleRadians) * magnitude, math.sin(forceAngleRadians) * magnitude, self:n(4), self:n(5))
                else
                    self.state:physics():forceAt(layer, math.cos(forceAngleRadians) * magnitude, math.sin(forceAngleRadians) * magnitude, self:n(4), self:n(5))
                end
                
            elseif switch_value == "Physics2::ApplyTorque" then
                self.state:physics():torque(layer, self:n(2))
                
            elseif switch_value == "Physics2::ApplyImpulse" then
                self.state:physics():impulseAt(layer, self:n(2), self:n(3), self:n(4), self:n(5))
                
            elseif switch_value == "Physics2::ApplyImpulseTowardPosition" then
                self.state:physics():impulseToward(layer, self:n(2), self:n(3), self:n(4), self:n(5), self:n(6))
                
            elseif switch_value == "Physics2::ApplyForceTowardPosition" then
                self.state:physics():force(layer, self:n(2), self:n(3), self:n(4), self:n(5), self:n(6))
                
            elseif switch_value == "ActivateBehavior" then
                enabled = (("yes") == self:p(2)) or (("oui") == self:p(2)) or (string.lower(tostring(self:p(2))) == "true")
                if (("PlatformerObject") == self:p(1)) then
                    self.state.platforms:active(layer, enabled)
                else
                    self.state:enableBehavior(layer, self:p(1), enabled)
                end
                
            elseif switch_value == "PanelSpriteButton::PanelSpriteButton::Activate" then
                self.state:enableBehavior(layer, "ButtonFSM", (("yes") == self:p(1)) or (("oui") == self:p(1)) or (string.lower(tostring(self:p(1))) == "true"))
                
            elseif switch_value == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl" then
                self.state:enableBehavior(layer, "Joystick", (("yes") == self:p(1)) or (string.lower(tostring(self:p(1))) == "true"))
                
            elseif switch_value == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress" then
                if java_instanceof(layer.gdObject, SoftJoystickInterface) and self.state:startedTouches() > 0 then
                    local id = self.state:startedId(0)
                    ;(layer.gdObject):setId(id)
                    layer:setPosition((((self.state:touchCoordinate(id, true) - java_idiv(layer.gdObject.width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.state:touchCoordinate(id, false) - java_idiv(layer.gdObject.height, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer:getZP())
                    layer:updateGDObject(0)
                    self.state:enableBehavior(layer, "Joystick", true)
                end
                
            elseif switch_value == "TileMap::SetAnimationSpeedScale" then
                layer.tiledScene.speed = self:adjusted(layer.tiledScene.speed, 1)
                
            elseif switch_value == "TileMap::SetDisplayMode" then
                layer.tiledScene.mode = self:s(1)
                
            elseif switch_value == "TileMap::SetLayerIndex" then
                layer.tiledScene.index = java_int(self:adjusted(layer.tiledScene.index, 1))
                
            elseif switch_value == "TileMap::SetTilemapJsonFile" then
                layer.tiledScene.file = self:p(1)
                
            elseif switch_value == "TopDownMovementBehavior::IgnoreDefaultControls" then
                self.state.topDown:ignoreDefaultControls(layer, (("yes") == self:p(2)) or (string.lower(("true")) == string.lower(self:p(2))))
                
            elseif switch_value == "TopDownMovementBehavior::MaxSpeed" or switch_value == "TopDownMovementBehavior::Deceleration" then
                speedSetting = ("::MaxSpeed" == "" or string.sub(self.type_pGDInstruction, -#"::MaxSpeed") == "::MaxSpeed")
                motionSetting = self.state.topDown:setting(layer, speedSetting, self.initialMotionSetting_pGDInstruction)
                self.state.topDown:configure(layer, speedSetting, self:adjusted(motionSetting, 2))
                
            elseif switch_value == "TopDownMovementBehavior::SimulateLeftKey" then
                self.state.topDown:control(layer, "Left")
                
            elseif switch_value == "TopDownMovementBehavior::SimulateRightKey" then
                self.state.topDown:control(layer, "Right")
                
            elseif switch_value == "TopDownMovementBehavior::SimulateUpKey" then
                self.state.topDown:control(layer, "Up")
                
            elseif switch_value == "TopDownMovementBehavior::SimulateDownKey" then
                self.state.topDown:control(layer, "Down")
                
            elseif switch_value == "TopDownMovementBehavior::SimulateControl" then
                self.state.topDown:control(layer, self:s(2))
                
            elseif switch_value == "AdvancedJump::HorizontalDash::SimulateDashKey" then
                if self.state:enabled(layer, self:p(1)) then
                    self.state.platforms:dash(layer)
                end
                
            elseif switch_value == "AdvancedJump::DiveDash::SimulateDiveKey" then
                if self.state:enabled(layer, self:p(1)) then
                    self.state.platforms:dive(layer)
                end
                
            elseif switch_value == "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey" then
                self.state.hedgehog:control(layer, "Left")
                
            elseif switch_value == "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey" then
                self.state.hedgehog:control(layer, "Right")
                
            elseif switch_value == "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey" or switch_value == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey" then
                self.state.hedgehog:control(layer, "Jump")
                
            elseif switch_value == "PlatformBehavior::SimulateLeftKey" then
                self.state.platforms:control(layer, "Left")
                
            elseif switch_value == "PlatformBehavior::SimulateRightKey" then
                self.state.platforms:control(layer, "Right")
                
            elseif switch_value == "PlatformBehavior::SimulateUpKey" then
                self.state.platforms:control(layer, "Up")
                
            elseif switch_value == "PlatformBehavior::SimulateDownKey" then
                self.state.platforms:control(layer, "Down")
                
            elseif switch_value == "PlatformBehavior::SimulateLadderKey" then
                self.state.platforms:control(layer, "Ladder")
                
            elseif switch_value == "PlatformBehavior::SimulateJumpKey" then
                self.state.platforms:control(layer, "Jump")
                
            elseif switch_value == "Tween::StopTween" then
                self.state.tweens:stop(layer, self:s(2), (("yes") == self:p(3)) or (string.lower(tostring(self:p(3))) == "true"))
                
            elseif switch_value == "Tween::TweenBehavior::AddObjectVariableTween3" then
                self.state.tweens:startVariable(layer, self:s(2), self:structurePath(self:p(3)), self.variables, self:n(4), self:s(5), self.state:sceneTime(), java_long((1000.0 * self:n(6))), (("yes") == self:p(7)) or (string.lower(tostring(self:p(7))) == "true"))
                
            elseif switch_value == "Tween::TweenBehavior::AddObjectOpacityTween3" then
                self.state.tweens:startOpacity(layer, self:s(3), self:n(4), self:s(5), self.state:sceneTime(), java_long((1000.0 * self:n(6))), (("yes") == self:p(7)) or (string.lower(tostring(self:p(7))) == "true"))
                
            elseif switch_value == "Tween::TweenBehavior::AddObjectOpacityTween2" or switch_value == "Tween::AddObjectOpacityTween" then
                self.state.tweens:startOpacity(layer, self:s(2), self:n(3), self:s(4), self.state:sceneTime(), java_long((self:n(5) * (((function() if ("Tween2" == "" or string.sub(self.type_pGDInstruction, -#"Tween2") == "Tween2") then return 1000 else return 1 end end)()) + 0.0))), (("yes") == self:p(6)) or (("oui") == self:p(6)) or (string.lower(tostring(self:p(6))) == "true"))
                
            elseif switch_value == "Tween::TweenBehavior::AddObjectScaleTween2" or switch_value == "Tween::AddObjectScaleTween" then
                self.state.tweens:startScale(layer, self:s(2), self:n(3), self:n(4), self:s(5), self.state:sceneTime(), java_round_l(self:n(6) * (((function() if ("Tween2" == "" or string.sub(self.type_pGDInstruction, -#"Tween2") == "Tween2") then return 1000 else return 1 end end)()) + 0.0)), (("yes") == self:p(7)) or (("oui") == self:p(7)) or (string.lower(tostring(self:p(7))) == "true"))
                
            elseif switch_value == "Tween::AddObjectAngleTween" then
                self.state.tweens:startAngle(layer, self:s(2), self:n(3), self:s(4), self.state:sceneTime(), java_long(self:n(5)), (("yes") == self:p(6)) or (("oui") == self:p(6)))
                
            elseif switch_value == "Tween::TweenBehavior::AddObjectPositionTween2" or switch_value == "Tween::AddObjectPositionTween" then
                self.state.tweens:startPosition(layer, self:s(2), self:n(3), self:n(4), self:s(5), self.state:sceneTime(), java_long((self:n(6) * (((function() if ("Tween2" == "" or string.sub(self.type_pGDInstruction, -#"Tween2") == "Tween2") then return 1000 else return 1 end end)()) + 0.0))), (("yes") == self:p(7)) or (("oui") == self:p(7)))
                
            elseif switch_value == "Tween::TweenBehavior::AddObjectPositionXTween2" or switch_value == "Tween::TweenBehavior::AddObjectPositionYTween2" then
                self.state.tweens:start(layer, self:s(2), ("XTween2" == "" or string.sub(self.type_pGDInstruction, -#"XTween2") == "XTween2"), self:n(3), self:s(4), self.state:sceneTime(), java_long((self:n(5) * 1000.0)), (("yes") == self:p(6)) or (("oui") == self:p(6)) or (string.lower(tostring(self:p(6))) == "true"))
                
            elseif switch_value == "Tween::AddObjectPositionXTween" or switch_value == "Tween::AddObjectPositionYTween" then
                self.state.tweens:start(layer, self:s(2), ("XTween" == "" or string.sub(self.type_pGDInstruction, -#"XTween") == "XTween"), self:n(3), self:s(4), self.state:sceneTime(), java_long(self:n(5)), (("yes") == self:p(6)) or (("oui") == self:p(6)))
                
            elseif switch_value == "SetCenter" or switch_value == "SetCenterX" or switch_value == "SetCenterY" then
                x = (function() if (self.type_pGDInstruction == "SetCenterY") then return layer:getXP() else return self:centerPosition(layer:getXP(), layer.gdObject.width, 1) end end)()
                y = (function() if (self.type_pGDInstruction == "SetCenterX") then return layer:getYP() else return self:centerPosition(layer:getYP(), layer.gdObject.height, (function() if (self.type_pGDInstruction == "SetCenter") then return 3 else return 1 end end)()) end end)()
                layer:setPosition(x, y, layer:getZP())
                layer:updateGDObject(0)
                
            elseif switch_value == "PlatformBehavior::MaxSpeed" then
                self.state.platforms:setMaximumSpeed(layer, self:speedValue(self.state.platforms:maximumSpeed(layer), 2))
                
            elseif switch_value == "SpineObject::SpineObject::SetAnimation" then
                duration = self:adjusted(layer.gdObject.animationMixingDuration, 1)
                if require("java.lang.Float").isFinite(duration) then
                    layer.gdObject.animationMixingDuration = java_fmax(0.0, duration)
                end
                
            elseif switch_value == "ChangeAnimationSpeedScale" or switch_value == "AnimatableCapability::AnimatableBehavior::SetSpeedScale" then
                layer.gdObject.timeScale = self:speedValue(layer.gdObject.timeScale, (function() if (("ChangeAnimationSpeedScale") == self.type_pGDInstruction) then return 1 else return 2 end end)())
                
            elseif switch_value == "Show" or switch_value == "Hide" then
                layer:setVisible((self.type_pGDInstruction == "Show"))
                
            elseif switch_value == "PauseAnimation" or switch_value == "AnimatableCapability::AnimatableBehavior::PauseAnimation" then
                layer:pauseAnimation()
                
            elseif switch_value == "PlayAnimation" or switch_value == "AnimatableCapability::AnimatableBehavior::PlayAnimation" then
                layer.animationPaused = false
                
            elseif switch_value == "ChangeSprite" then
                layer:changeFrame(java_int(self:n(2)))
                
            elseif switch_value == "ChangeAnimation" or switch_value == "AnimatableCapability::AnimatableBehavior::SetIndex" then
                animationOperand = (function() if (("ChangeAnimation") == self.type_pGDInstruction) then return 2 else return 3 end end)()
                if (("=") == self:p(animationOperand - 1)) and (string.sub(self:p(animationOperand), 1, #"\"") == "\"") then
                    if layer.gdObject:setAnimation(layer.gdObject:getAnimation(self:s(animationOperand))) then
                        layer:resetAnimation()
                    end
                    goto switch_N236079
                end
                oldAnimation = layer.gdObject.animation
                change = java_int(self:n(animationOperand))
                nextAnimation = 0
                do
                    local switch_value = self:p(animationOperand - 1)
                    if switch_value == "+" then
                        nextAnimation = (((oldAnimation + change) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        
                    elseif switch_value == "-" then
                        nextAnimation = (((oldAnimation - change) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        
                    elseif switch_value == "*" then
                        nextAnimation = (((oldAnimation * change) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        
                    elseif switch_value == "/" then
                        if rawequal(change, 0) then
                            return
                        end
                        nextAnimation = java_idiv(oldAnimation, change)
                        
                    else
                        nextAnimation = change
                    end
                    ::switch_N256931::
                end
                if layer.gdObject:setAnimationByIndex(nextAnimation) then
                    layer:resetAnimation()
                end
                
            elseif switch_value == "AnimatableCapability::AnimatableBehavior::SetName" or switch_value == "SetAnimationName" then
                nameIndex = (function() if (self.type_pGDInstruction == "SetAnimationName") then return 1 else return 3 end end)()
                if layer.gdObject:setAnimation(layer.gdObject:getAnimation(self:s(nameIndex))) then
                    layer:resetAnimation()
                end
                
            elseif switch_value == "TextContainerCapability::TextContainerBehavior::SetValue" then
                layer:setText(self:s(3))
                
            elseif switch_value == "TextInput::TextInputObject::Focus" then
                GDTextInputFocus.getInstance():focus(layer)
                
            elseif switch_value == "TextInput::TextInputObject::SetText" or switch_value == "TextObject::String" then
                layer:setText((function() if (("+") == self:p(1)) then return require("allbinary_java").to_string(layer:Text()) .. require("allbinary_java").to_string(self:s(2)) else return self:s(2) end end)())
                
            elseif switch_value == "PlatformBehavior::JumpSpeed" then
                self.state.platforms:jumpSpeed(layer, self:adjusted(self.state.platforms:jumpSpeed(layer), 2))
                
            elseif switch_value == "PlatformBehavior::Gravity" then
                self.state.platforms:gravity(layer, self:adjusted(self.state.platforms:gravity(layer), 2))
                
            elseif switch_value == "PlatformBehavior::MaxFallingSpeed" then
                self.state.platforms:maxFall(layer, self:adjusted(self.state.platforms:maxFall(layer), 2))
                
            elseif switch_value == "PlatformBehavior::JumpSustainTime" then
                self.state.platforms:sustain(layer, self:adjusted(self.state.platforms:sustain(layer), 2))
                
            elseif switch_value == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight" then
                self.state.platforms:jumpHeight(layer, self:n(2))
                
            elseif switch_value == "PlatformerTrajectory::PlatformerEvaluator::DrawJump" then
                do
                    local jumpPainters = ArrayList.new()
                    self:collect(self:p(2), jumpPainters)
                    for java_i_N258476, jumpPainter in require("allbinary_java").each(jumpPainters) do
                        if java_instanceof(jumpPainter.primitiveDrawing, GDPrimitiveDrawing) then
                            self.state.platforms:drawJump(layer, jumpPainter.primitiveDrawing)
                        end
                    end
                    goto switch_N236079
                end
            elseif switch_value == "PrimitiveDrawing::Drawer::ClearShapes" then
                if java_instanceof(layer.primitiveDrawing, GDPrimitiveDrawing) then
                    ;(layer.primitiveDrawing):clearShapes()
                end
                
            elseif switch_value == "PlatformBehavior::SetCanJump" then
                self.state.platforms:allowJump(layer)
                
            elseif switch_value == "PlatformBehavior::SimulateControl" then
                self.state.platforms:control(layer, self:s(2))
                
            elseif switch_value == "ChangeLayer" then
                do
                    local destination = self:s(1)
                    local anyType = layer.gdObject
                    if require("allbinary_java").equals(destination, anyType.gdLayerName) then
                        goto switch_N236079
                    end
                    local offset = self.state:layerDepthOffset(destination)
                    anyType.gdLayerName = destination
                    if offset > 200 or anyType.placementDepthBase > 200 then
                        local logical = (((anyType.zOrder - anyType.placementDepthBase) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        anyType.placementDepthBase = offset
                        anyType.zOrder = (((logical + offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        if not rawequal(layer:getZP(), anyType.zOrder) then
                            layer:setPosition(layer:getXP(), layer:getYP(), anyType.zOrder)
                            self.state:updateDepth(layer)
                        end
                    end
                    goto switch_N236079
                end
            elseif switch_value == "SetXY" or switch_value == "MettreXY" then
                if (("+") == self:p(1)) and (("+") == self:p(3)) then
                    self.state.eventForces:moveBy(layer, self:n(2), self:n(4), self.util.globalsGameTickTimeDelayHelper.timeDelta)
                    goto switch_N236079
                end
                nextX = java_int((self:n(2) * (((function() if (("*") == self:p(1)) then return layer.gdObject:X() else return 1 end end)()) + 0.0)))
                nextY = java_int((self:n(4) * (((function() if (("*") == self:p(3)) then return layer.gdObject:Y() else return 1 end end)()) + 0.0)))
                layer.gdObject:setX(nextX)
                layer.gdObject:setY(nextY)
                layer:updatePosition()
                
            elseif switch_value == "SetX" or switch_value == "SetY" or switch_value == "MettreX" or switch_value == "MettreY" then
                horizontal = (self.type_pGDInstruction == "MettreX") or (self.type_pGDInstruction == "SetX")
                current = (function() if horizontal then return layer.gdObject:X() else return layer.gdObject:Y() end end)()
                operand = self:n(2)
                result = 0
                do
                    local switch_value = self:p(1)
                    if switch_value == "=" or switch_value == "" then
                        result = java_int(operand)
                        
                    elseif switch_value == "+" then
                        result = java_int(((current + 0.0) + operand))
                        
                    elseif switch_value == "-" then
                        result = java_int(((current + 0.0) - operand))
                        
                    elseif switch_value == "*" then
                        result = java_int(((current + 0.0) * operand))
                        
                    elseif switch_value == "/" then
                        if rawequal(operand, 0.0) then
                            return
                        end
                        result = java_int(((current + 0.0) / operand))
                        
                    else
                        error(require("java.lang.IllegalArgumentException").new(self:p(1)), 0)
                    end
                    ::switch_N260410::
                end
                if horizontal then
                    layer.gdObject:setX(result)
                else
                    layer.gdObject:setY(result)
                end
                layer:updatePosition()
                
            elseif switch_value == "VideoAction::Play" then
                layer.gdObject.video:play()
                
            elseif switch_value == "VideoAction::Pause" then
                layer.gdObject.video:pause()
                
            elseif switch_value == "VideoAction::Mute" then
                layer.gdObject.video:mute((string.lower(("yes")) == string.lower(self:p(1))) or (string.lower(("true")) == string.lower(self:p(1))))
                
            elseif switch_value == "VideoAction::Loop" then
                layer.gdObject.video:loop((string.lower(("yes")) == string.lower(self:p(1))) or (string.lower(("true")) == string.lower(self:p(1))))
                
            elseif switch_value == "VideoAction::SetVolume" then
                layer.gdObject.video:volume(self:adjusted(layer.gdObject.video:volume(), 1))
                
            elseif switch_value == "VideoAction::SetTime" then
                layer.gdObject.video:seek(self:adjusted(layer.gdObject.video:time(), 1))
                
            elseif switch_value == "ModVarObjet" or switch_value == "SetNumberObjectVariable" then
                field = (function() if (string.find(self:p(1), "[", 1, true) ~= nil) then return self:structurePath(self:p(1)) else return self:p(1) end end)()
                number = self:n(3)
                priorNumber = (function() if (("=") == self:p(2)) or not (self.variables:has(layer.gdObject, field)) then return 0 else return ((self.variables:get(layer.gdObject, field)) + 0.0) end end)()
                updated = 0.0
                do
                    local switch_value = self:p(2)
                    if switch_value == "+" then
                        updated = priorNumber + number
                        
                    elseif switch_value == "-" then
                        updated = priorNumber - number
                        
                    elseif switch_value == "*" then
                        updated = priorNumber * number
                        
                    elseif switch_value == "/" then
                        if rawequal(number, 0.0) then
                            return
                        end
                        updated = priorNumber / number
                        
                    else
                        updated = number
                    end
                    ::switch_N261989::
                end
                self.variables:set(layer.gdObject, field, updated)
                
            elseif switch_value == "Bounce::Bounce::BounceOff" or switch_value == "Bounce::Bounce::BounceOffHorizontally" or switch_value == "Bounce::Bounce::BounceOffVertically" then
                self:bounce(layer)
                
            elseif switch_value == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue" then
                layer:control():setMaximum(self:adjusted(layer:control():maximum(), 1))
                
            elseif switch_value == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue" then
                if layer.viewControl:isMeter() then
                    layer:control():setValue(self:adjusted(layer:control():value(), 1))
                    goto switch_N236079
                end
                layer:setBarValue(self:adjusted(layer:barValue(), 1))
                
            elseif switch_value == "ResourceBar::ResourceBar::SetValue" then
                layer:setBarValue(self:adjusted(layer:barValue(), 1))
                
            elseif switch_value == "AbilityBar::AbilityBar::AddAbility" then
                layer.abilities:add(self:s(1), self:s(2), self:s(3), self:s(4), self:n(5), java_int(self:n(6)))
                
            elseif switch_value == "AbilityBar::AbilityBar::SetLocked" then
                layer.abilities:lock(self:s(1), (("yes") == self:p(2)) or (("oui") == self:p(2)) or (string.lower(tostring(self:p(2))) == "true"))
                
            elseif switch_value == "AbilityBar::AbilityBar::SetHighlighted" then
                layer.abilities:highlight(self:s(1), (("yes") == self:p(2)) or (("oui") == self:p(2)) or (string.lower(tostring(self:p(2))) == "true"))
                
            elseif switch_value == "AbilityBar::AbilityBar::ResetAllCooldowns" then
                layer.abilities:reset()
                
            elseif switch_value == "ScoreCounter::ScoreCounter::SetScore" then
                layer:setScore(self:adjusted(layer:score(), 1))
                
            elseif switch_value == "PanelSpriteButton::PanelSpriteButton::SetLabelText" then
                if layer.gdObject:setAnimation(layer.gdObject:getAnimation(self:s(1))) then
                    layer:resetAnimation()
                end
                
            elseif switch_value == "TextObject::Text::SetFontSize" then
                do local java_o = layer:textStyle() java_o.fontPixels = self:adjusted(layer:textStyle().fontPixels, 1) end
                layer:textStyle():refreshDimensions()
                
            elseif switch_value == "TextObject::Scale" then
                do local java_o = layer:textStyle() java_o.fontScale = math.abs(self:adjusted(layer:textStyle().fontScale, 1)) end
                layer:textStyle():refreshDimensions()
                
            elseif switch_value == "TextObject::WrappingWidth" then
                do local java_o = layer:textStyle() java_o.naturalWrap = self:adjusted(layer:textStyle().naturalWrap, 1) end
                layer:textStyle():refreshDimensions()
                
            elseif switch_value == "BBText::SetWrappingWidth" then
                do local java_o = layer:textStyle() java_o.wrap = math.max(0, java_int(self:adjusted(layer:textStyle().wrap, 1))) end
                
            elseif switch_value == "BBText::SetColor" then
                do local java_o = layer:textStyle() java_o.color = GDRichText.rgb(self:s(1)) end
                
            elseif switch_value == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX" or switch_value == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY" or switch_value == "OrbitingObjects::OrbitingObjectEmitter::SetQuantity" or switch_value == "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed" or switch_value == "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed" or switch_value == "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects" then
                self:orbit(layer)
                
            elseif switch_value == "ScalableCapability::ScalableBehavior::SetY" or switch_value == "ChangeScaleHeight" then
                layer.gdObject.scaleY = java_fmax(0, self:adjusted(layer.gdObject.scaleY, (function() if (self.type_pGDInstruction == "ChangeScaleHeight") then return 1 else return 2 end end)()))
                layer:setScalable()
                layer:updateGDObject(0)
                layer:updateSize()
                
            elseif switch_value == "ScalableCapability::ScalableBehavior::SetX" or switch_value == "ChangeScaleWidth" then
                layer:setScaleWidth(java_fmax(0, self:adjusted(layer.gdObject.scaleX, (function() if (self.type_pGDInstruction == "ChangeScaleWidth") then return 1 else return 2 end end)())))
                
            elseif switch_value == "ChangeScale" then
                scaleValue = self:n(2)
                layer.gdObject.scaleX = scaleValue
                layer.gdObject.scaleY = scaleValue
                layer:updateSize()
                
            elseif switch_value == "LevelSelector::LevelSelector::SetUnlockedLevelCount" then
                layer.selector.unlocked = java_int(self:adjusted(layer.selector.unlocked, 1))
                
            elseif switch_value == "LevelSelector::LevelSelector::SetStarsFromArray" then
                starPath = self:structurePath(self:p(1))
                stars = self.variables:get(self:owner(starPath), starPath)
                if java_instanceof(stars, table) then
                    layer.selector:setStars(stars)
                end
                
            elseif switch_value == "LevelSelector::LevelSelector::GoToPageOfLevel" then
                layer.selector:goToLevel(java_int(self:n(1)))
                
            elseif switch_value == "SetZOrder" or switch_value == "ChangePlan" then
                operandZ = self:n(2)
                layer.gdObject.zOrder = java_int(((function() if (("+") == self:p(1)) then return (layer.gdObject.zOrder + 0.0) + operandZ else return (function() if (("-") == self:p(1)) then return (layer.gdObject.zOrder + 0.0) - operandZ else return operandZ end end)() end end)()))
                if (("=") == self:p(1)) then
                    layer.gdObject.zOrder = (((layer.gdObject.zOrder + (layer.gdObject.placementDepthBase)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
                if not rawequal(layer:getZP(), layer.gdObject.zOrder) then
                    layer:moveDXYZ(0, 0, (((layer.gdObject.zOrder - layer:getZP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    self.state:updateDepth(layer)
                end
                
            elseif switch_value == "Health::Health::Hit" then
                hitArgs = {self.healthDefaults_pGDInstruction, layer, self:p(1), self:n(2), self:p(3), self:p(4)}
                self.behaviorExpressions_pGDInstruction:get(self.type_pGDInstruction):processExtensionParams(hitArgs, java_typed_array("I", java_new_array(0, 6)), java_typed_array("J", java_new_array(0, 6)), java_typed_array("F", java_new_array(0.0, 6)))
                
            elseif switch_value == "Health::Health::SetHealth" then
                healthArgs = {"", layer, self:p(1), self:n(2)}
                self.behaviorExpressions_pGDInstruction:get(self.type_pGDInstruction):processExtensionParams(healthArgs, java_typed_array("I", java_new_array(0, 4)), java_typed_array("J", java_new_array(0, 4)), java_typed_array("F", java_new_array(0.0, 4)))
                
            elseif switch_value == "Turret::Turret::MoveClockwise" then
                layer.gdObject:turret(self:p(1)):moveClockwise()
                
            elseif switch_value == "Turret::Turret::MoveCounterClockwise" then
                layer.gdObject:turret(self:p(1)):moveCounterClockwise()
                
            elseif switch_value == "Turret::Turret::MoveToward" then
                layer.gdObject:turret(self:p(1)):moveToward(layer.gdObject, self:n(2), self:n(3), self:n(4))
                
            elseif switch_value == "Turret::Turret::SetAimingAngleToward" then
                layer.gdObject:turret(self:p(1)):aimToward(layer, self:n(2), self:n(3))
                
            elseif switch_value == "Turret::Turret::SetAimingAngle" then
                layer.gdObject:turret(self:p(1)):aim(layer, self:n(2))
                
            elseif switch_value == "PutAroundObject" then
                do
                    local centers = ArrayList.new()
                    self:collect(self:p(1), centers)
                    if centers:isEmpty() then
                        goto switch_N236079
                    end
                    local pivot = self:sourceLayer(centers).gdObject
                    local radius = self:n(2)
                    local bearing = math.rad(self:n(3))
                    layer:setPosition(((((((java_round_l((pivot:CenterX() + 0.0) + radius * math.cos(bearing))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - java_idiv(layer.gdObject.width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), ((((((java_round_l((pivot:CenterY() + 0.0) + radius * math.sin(bearing))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - java_idiv(layer.gdObject.height, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer:getZP())
                    layer:updateGDObject(0)
                    goto switch_N236079
                end
            elseif switch_value == "PutAroundPosition" then
                do
                    local radius = self:n(3)
                    local bearing = math.rad(self:n(4))
                    layer:setPosition(((((((java_round_l(self:n(1) + radius * math.cos(bearing))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - java_idiv(layer.gdObject.width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), ((((((java_round_l(self:n(2) + radius * math.sin(bearing))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - java_idiv(layer.gdObject.height, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer:getZP())
                    layer:updateGDObject(0)
                    goto switch_N236079
                end
            elseif switch_value == "MagneticEffect::MagneticEffect::StopAttraction" then
                self.state.attracted:remove(layer)
                
            elseif switch_value == "MagneticEffect::MagneticEffect::Attraction" then
                magnets = ArrayList.new()
                self:collect(self:p(2), magnets)
                if magnets:isEmpty() then
                    goto switch_N236079
                end
                magnet = self:sourceLayer(magnets)
                magneticX = ((((magnet.gdObject:CenterX() - layer.gdObject:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                magneticY = ((((magnet.gdObject:CenterY() - layer.gdObject:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                separation = require("java.lang.Math").hypot(magneticX, magneticY)
                if separation < self:n(3) then
                    self.state.attracted:put(layer, true)
                end
                if self.state.attracted:containsKey(layer) then
                    if rawequal(separation, 0.0) or GDInstruction.intersects(layer, magnet) then
                        self.state.eventForces:stop(layer)
                    else
                        local speed = self:n(4)
                        if require("java.lang.Double").isFinite(speed) then
                            self.state.eventForces:impulse(layer, math.deg(math.atan(magneticY, magneticX)), speed, self.util.globalsGameTickTimeDelayHelper.timeDelta)
                        end
                    end
                    if not ((("yes") == self:p(5))) and not ((string.lower(tostring(self:p(5))) == "true")) and separation >= self:n(3) then
                        self.state.attracted:remove(layer)
                    end
                end
                
            elseif switch_value == "RectangleMovement::RectangleMovement::ToogleClockwise" then
                layer.rectanglePath:toggle()
                
            elseif switch_value == "RectangleMovement::RectangleMovement::TeleportToCorner" then
                layer.rectanglePath:corner(self:s(2))
                
            elseif switch_value == "RectangleMovement::RectangleMovement::SetLeft" or switch_value == "RectangleMovement::RectangleMovement::SetRight" or switch_value == "RectangleMovement::RectangleMovement::SetTop" or switch_value == "RectangleMovement::RectangleMovement::SetBottom" or switch_value == "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration" or switch_value == "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration" then
                layer.rectanglePath:set(string.sub(self.type_pGDInstruction, (self.type_pGDInstruction:lastIndexOf(":") + 1) + 1), self:n(2))
                
            elseif switch_value == "CurvedMovement::SpeedPathMovement::SetPath" then
                self.state.curves:assign(layer, self:s(2), (("yes") == self:p(4)) or (("true") == self:p(4)))
                
            elseif switch_value == "CurvedMovement::SpeedPathMovement::SetPositionOnPath" then
                self.state.curves:position(layer, self:n(3))
                
            elseif switch_value == "CurvedMovement::SpeedPathMovement::AccelarateAt" then
                self.state.curves:accelerate(layer, self:n(2), self:n(3))
                
            elseif switch_value == "TourneVers" or switch_value == "AddForceTowardObject" or switch_value == "AddForceVers" then
                destinations = ArrayList.new()
                self:collect(self:p(1), destinations)
                if destinations:isEmpty() then
                    goto switch_N236079
                end
                target = destinations:get(0).gdObject
                heading = math.deg(math.atan((((target:CenterY() - layer.gdObject:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((target:CenterX() - layer.gdObject:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
                if (("TourneVers") == self.type_pGDInstruction) then
                    if not rawequal(target:CenterX(), layer.gdObject:CenterX()) or not rawequal(target:CenterY(), layer.gdObject:CenterY()) then
                        layer.gdObject:setAngle((((java_round_l(heading)) + 0x8000 & 0xFFFF) - 0x8000), layer)
                    end
                    goto switch_N236079
                end
                if rawequal(self:n(3), 0.0) then
                    self.state.eventForces:impulse(layer, heading, self:n(2), self.util.globalsGameTickTimeDelayHelper.timeDelta)
                elseif (self.type_pGDInstruction == "AddForceTowardObject") and (("1") == self:p(3)) then
                    self.state.eventForces:add(layer, heading, self:n(2))
                else
                    layer:AddForceUsingPolarCoordinates(heading, self:n(2), self:n(3))
                end
                
            elseif switch_value == "AddForceAL" then
                if (self.accumulatedForce_pGDInstruction or self.createdOrbitTarget_pGDInstruction or (string.find(self:p(2), ".Value(", 1, true) ~= nil)) and not rawequal(self:n(3), 0.0) then
                    self.state.eventForces:add(layer, self:n(1), self:n(2))
                elseif rawequal(self:n(3), 0.0) and not ((string.find(self:p(1), "LinearVelocityAngle(", 1, true) ~= nil)) then
                    self.state.eventForces:impulse(layer, self:n(1), self:n(2), self.util.globalsGameTickTimeDelayHelper.timeDelta)
                else
                    layer:AddForceUsingPolarCoordinates((function() if (string.find(self:p(1), "LinearVelocityAngle(", 1, true) ~= nil) then return layer:linearVelocityAngle() else return self:n(1) end end)(), self:n(2), self:n(3))
                end
                
            elseif switch_value == "AddForceXY" then
                forceX = self:n(1)
                forceY = self:n(2)
                if (("1") == self:p(3)) then
                    self.state.eventForces:setVelocity(layer, forceX, forceY)
                else
                    self.state.eventForces:impulseXY(layer, forceX, forceY, self.util.globalsGameTickTimeDelayHelper.timeDelta, self.state:frameIndex())
                end
                
            elseif switch_value == "Delete" then
                if self.unlinkOnDelete_pGDInstruction then
                    GDInstruction.unlinkAll(layer)
                end
                self.state:forgetStroke(layer)
                self.state.flock:remove(layer)
                layer:setDestroyed(true)
                
            elseif switch_value == "PauseObjectTimer" or switch_value == "UnPauseObjectTimer" then
                self.state:pauseObjectTimer(layer, self:s(1), (("PauseObjectTimer") == self.type_pGDInstruction))
                
            elseif switch_value == "RemoveObjectTimer" then
                self.state:removeObjectTimer(layer, self:s(1))
                
            elseif switch_value == "ResetObjectTimer" then
                self.state:resetObjectTimer(layer, self:s(1))
                
            elseif switch_value == "DrawPathfinding::DrawPathfinding::DrawPathfinding" then
                layer.pathOverlay = self.state.paths
                
            elseif switch_value == "PathfindingBehavior::MaxSpeed" then
                self.state.paths:setSpeedLimit(layer, self:adjusted(self.state.paths:limit(layer), 2))
                
            elseif switch_value == "CharacterMovement::ChooseAnimationDirection" then
                walking = self.state.topDown:moving(layer)
                navigating = self.state:enabled(layer, self:p(2)) and self.state.navigation:distanceSquared(layer) > 9
                self.state:enableBehavior(layer, self:p(4), walking)
                self.state:enableBehavior(layer, self:p(5), navigating)
                if not (walking) and not (navigating) and layer.gdObject:setAnimation(layer.gdObject:getAnimation("Idle")) then
                    layer:resetAnimation()
                end
                
            elseif switch_value == "NavMeshPathfinding::MoveTo" then
                if self.state:enabled(layer, self:p(1)) then
                    self.state.navigation:destination(layer, (((java_round_l(self:n(2))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l(self:n(3))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                end
                
            elseif switch_value == "PathfindingBehavior::SetDestination" then
                self.state.paths:destination(layer, java_int(self:n(3)), java_int(self:n(4)))
                
            elseif switch_value == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick" then
                if not (self.creationBindings_pGDInstruction:isEmpty()) then
                    self.state:activateJoystick(layer, self.creationBindings_pGDInstruction:get(0))
                end
                
            elseif switch_value == "RotateTowardAngle" then
                fromAngle = (layer.gdObject:Angle() + 0.0)
                angleDistance = require("java.lang.Math").IEEEremainder(self:n(1) - fromAngle, 360)
                turnLimit = (function() if rawequal(self:n(2), 0.0) then return 180 else return math.abs(self:n(2)) * self.util:TimeDelta() end end)()
                layer.gdObject:setAngle((((java_round_l(fromAngle + java_fmax(-(turnLimit), java_fmin(turnLimit, angleDistance)))) + 0x8000 & 0xFFFF) - 0x8000), layer)
                
            elseif switch_value == "TiledUnitsBar::TiledUnitsBar::SetValue" then
                layer:setUnits(self:n(2))
                
            elseif switch_value == "TiledSpriteObject::XOffset" then
                layer.textureOffsetX = self:adjusted(layer.textureOffsetX, 1)
                
            elseif switch_value == "TiledSpriteObject::YOffset" then
                layer.textureOffsetY = self:adjusted(layer.textureOffsetY, 1)
                
            elseif switch_value == "SeparateFromObjects" then
                barriers = ArrayList.new()
                self:collect(self:p(1), barriers)
                for java_i_N273875, barrier in require("allbinary_java").each(barriers) do
                    if not rawequal(barrier, layer) and not (barrier:isDestroyed()) then
                        if self.state.navigation:containsObstacle(barrier) then
                            self.state.topDown:useNavigationCollision(layer)
                        else
                            self.state.topDown:separate(layer, barrier)
                        end
                    end
                end
                
            elseif switch_value == "AddForceTowardPosition" then
                aimX = self:n(1) - (layer.gdObject:CenterX() + 0.0)
                aimY = self:n(2) - (layer.gdObject:CenterY() + 0.0)
                if not rawequal(aimX, 0.0) or not rawequal(aimY, 0.0) then
                    local targetHeading = math.deg(math.atan(aimY, aimX))
                    if (("1") == self:p(4)) then
                        self.state.eventForces:add(layer, targetHeading, self:n(3))
                    else
                        self.state.eventForces:impulse(layer, targetHeading, self:n(3), self.util.globalsGameTickTimeDelayHelper.timeDelta)
                    end
                end
                
            elseif switch_value == "TourneVersPos" or switch_value == "RotateTowardPosition" then
                dx = self:n(1) - (layer.gdObject:X() + 0.0) - (layer.gdObject.width + 0.0) * 0.5
                dy = self:n(2) - (layer.gdObject:Y() + 0.0) - (layer.gdObject.height + 0.0) * 0.5
                if not rawequal(dx, 0.0) or not rawequal(dy, 0.0) then
                    local destination = math.deg(math.atan(dy, dx))
                    local speed = math.abs(self:n(3))
                    local limit = (function() if rawequal(speed, 0.0) then return 180 else return speed * self.util:TimeDelta() end end)()
                    local rotation = require("java.lang.Math").IEEEremainder(destination - layer.gdObject:Angle(), 360)
                    local angle = (layer.gdObject:Angle() + 0.0) + java_fmax(-(limit), java_fmin(limit, rotation))
                    layer.gdObject:setAngle((((java_round_l(angle)) + 0x8000 & 0xFFFF) - 0x8000), layer)
                end
                
            elseif switch_value == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked" then
                setting = (function() if (self.parameters_f_pGDInstruction.n or #self.parameters_f_pGDInstruction) > 2 and not ((#self:p(2) == 0)) then return self:p(2) else return self:p(1) end end)()
                self.state:setSwitch(layer, (string.lower(("yes")) == string.lower(setting)) or (string.lower(tostring(setting)) == "true"))
                
            elseif switch_value == "DraggablePhysics::DraggablePhysics::SetMouseButton" then
                self.state:physics():dragButton(layer, self:s(3))
                
            elseif switch_value == "DraggablePhysics::DraggablePhysics::ReleaseDrag" then
                self.state:physics():release(layer)
                
            elseif switch_value == "DraggablePhysics::DraggablePhysics::SetMaxForce" or switch_value == "DraggablePhysics::DraggablePhysics::SetFrequency" or switch_value == "DraggablePhysics::DraggablePhysics::SetDamping" then
                self.state:physics():dragSetting(layer, string.sub(self.type_pGDInstruction, (self.type_pGDInstruction:lastIndexOf("::") + 2) + 1), self:n(3))
                
            elseif switch_value == "FaceForward::FaceForward::SetRotationSpeed" then
                self.variables:set(layer.gdObject, "__behavior." .. require("allbinary_java").to_string(self:p(1)) .. ".RotationSpeed", self:n(2))
                
            elseif switch_value == "PanelSpriteSlider::PanelSpriteSlider::SetValue" then
                self.state.panelControls:set(layer, self:n(2))
                
            elseif switch_value == "PanelSpriteSlider::PanelSpriteSlider::Activate" then
                self.state:enableBehavior(layer, "PanelSpriteSlider", (("yes") == self:p(1)) or (("oui") == self:p(1)) or (string.lower(tostring(self:p(1))) == "true"))
                
            elseif switch_value == "Checkbox::Checkbox::SetChecked" then
                layer:control():setChecked(self:copySetting(2))
                
            elseif switch_value == "DraggableSliderControl::DraggableSliderControl::SetValue" then
                inputValue = (java_fmin(self:n(2), self.state.sliderMaximum:getOrDefault(layer, require("java.lang.Double").MAX_VALUE)) + 0.0)
                self.state.sliderValues:put(layer, inputValue)
                if self.state:hasViewControl(layer) then
                    layer:control():setValue(inputValue)
                end
                
            elseif switch_value == "DraggableSliderControl::DraggableSliderControl::SetValueMax" then
                do
                    local maximum = self:n(2)
                    self.state.sliderMaximum:put(layer, maximum)
                    self.state.sliderValues:put(layer, java_fmin(maximum, self.state.sliderValues:getOrDefault(layer, 0.0)))
                    if self.state:hasViewControl(layer) then
                        layer:control():setMaximum(maximum)
                    end
                    goto switch_N236079
                end
            elseif switch_value == "BitmapText::SetTint" then
                layer.bitmapText:setTint(GDInstruction.tintColor(self:s(1)))
                
            elseif switch_value == "BitmapText::BitmapTextObject::SetText" then
                layer.bitmapText:setText(require("allbinary_java").to_string(((function() if (("+") == self:p(1)) then return layer.bitmapText:text() else return "" end end)())) .. require("allbinary_java").to_string(self:s(2)))
                
            elseif switch_value == "BehaviorRemapper::RemapForPlatformer::SetCustom" then
                self.state.platforms:mapControls(layer, self:p(2), self:p(3), self:p(4), self:p(5), self:p(6))
                
            elseif switch_value == "Recolorizer::SpriteRecolorizer::Recolorize" or switch_value == "Recolorizer::PanelSpriteRecolorizer::Recolorize" or switch_value == "Recolorizer::TiledSpriteRecolorizer::Recolorize" then
                self:recolor(layer)
                
            elseif switch_value == "Recolorizer::SpriteRecolorizer::ResetColor" or switch_value == "Recolorizer::PanelSpriteRecolorizer::ResetColor" or switch_value == "Recolorizer::TiledSpriteRecolorizer::ResetColor" then
                layer.recolorizer = GDRecolorizer.EMPTY
                
            elseif switch_value == "ChangeColor" then
                tint = (function() if (string.find(self:p(1), "RandomColor::", 1, true) ~= nil) then return ((0xff000000 - 0x100000000) | self.util:Random(0xffffff)) else return GDInstruction.tintColor(self:s(1)) end end)()
                layer.gdObject.basicColor = self.util:createTint(tint)
                layer:setBasicColor(layer.gdObject.basicColor)
                
            elseif switch_value == "ResizableCapability::ResizableBehavior::SetWidth" or switch_value == "ResizableCapability::ResizableBehavior::SetHeight" then
                changeWidth = ("::SetWidth" == "" or string.sub(self.type_pGDInstruction, -#"::SetWidth") == "::SetWidth")
                dimension = math.max(0, (((java_round_l(self:adjusted((function() if changeWidth then return layer.gdObject.width else return layer.gdObject.height end end)(), 2))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                layer.gdObject:updateSize((function() if changeWidth then return dimension else return layer.gdObject.width end end)(), (function() if changeWidth then return layer.gdObject.height else return dimension end end)())
                layer:updateSize()
                
            elseif switch_value == "TiledSpriteObject::Width" then
                layer.gdObject:updateSize(math.max(0, (((java_round_l(self:adjusted(layer.gdObject.width, 1))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), layer.gdObject.height)
                layer:updateSize()
                
            elseif switch_value == "OpacityCapability::OpacityBehavior::SetValue" or switch_value == "TiledSpriteObject::SetOpacity" or switch_value == "PanelSpriteButton::PanelSpriteButton::SetOpacity" or switch_value == "BitmapText::BitmapTextObject::SetOpacity" or switch_value == "Opacity" then
                operatorIndex = (function() if (self.type_pGDInstruction == "OpacityCapability::OpacityBehavior::SetValue") then return 2 else return 1 end end)()
                value = self:n(operatorIndex + 1)
                opacity = 0.0
                do
                    local switch_value = self:p(operatorIndex)
                    if switch_value == "+" then
                        opacity = layer.gdObject.opacity + value
                        
                    elseif switch_value == "-" then
                        opacity = layer.gdObject.opacity - value
                        
                    elseif switch_value == "*" then
                        opacity = layer.gdObject.opacity * value
                        
                    elseif switch_value == "/" then
                        opacity = (function() if rawequal(value, 0.0) then return layer.gdObject.opacity else return layer.gdObject.opacity / value end end)()
                        
                    else
                        opacity = value
                    end
                    ::switch_N278666::
                end
                layer.gdObject.opacity = (math.max(0, math.min(255, opacity)) + 0.0)
                layer:updateGDObject(self.util.globalsGameTickTimeDelayHelper.timeDelta)
                
            elseif switch_value == "ScalableCapability::ScalableBehavior::SetValue" then
                scale = self:adjusted(layer.gdObject.scaleX, 2)
                layer.gdObject.scaleX = scale
                layer.gdObject.scaleY = scale
                layer:setScalable()
                layer:updateGDObject(self.util.globalsGameTickTimeDelayHelper.timeDelta)
                
            elseif switch_value == "Rotate" then
                self.state.eventForces:rotate(layer, self:n(1) * self.util:TimeDelta())
                
            elseif switch_value == "ChangeDirection" or switch_value == "SetAngle" then
                delta = self:n(2)
                previous = layer.gdObject:Angle()
                layer.gdObject:setAngle(((java_int(((function() if (("+") == self:p(1)) then return (previous + 0.0) + delta else return (function() if (("-") == self:p(1)) then return (previous + 0.0) - delta else return delta end end)() end end)())) + 0x8000 & 0xFFFF) - 0x8000), layer)
                
            elseif switch_value == "Arreter" or switch_value == "ClearForces" then
                self.state.eventForces:stop(layer)
                
            elseif switch_value == "SetStringObjectVariable" then
                prefix = (function() if (("+") == self:p(2)) and self.variables:has(layer.gdObject, self:p(1)) then return require("allbinary_java").to_string(self.variables:get(layer.gdObject, self:p(1))) else return "" end end)()
                self.variables:set(layer.gdObject, self:p(1), require("allbinary_java").to_string(prefix) .. require("allbinary_java").to_string(self:s(3)))
                
            elseif switch_value == "CancellableDraggable::CancellableDraggable::CancelLastDragging" or switch_value == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS" then
                if rawequal(self.selection:size(), 1) or self.state:dropped(layer) then
                    local milliseconds = self:n(2) * (((function() if ("DraggingS" == "" or string.sub(self.type_pGDInstruction, -#"DraggingS") == "DraggingS") then return 1000 else return 1 end end)()) + 0.0)
                    self.state:cancelDrag(layer, java_round_l(milliseconds), self:s(3))
                end
                
            elseif switch_value == "Sticker::Sticker::Unstick" then
                self.state:unstick(layer)
                
            elseif switch_value == "Sticker::Sticker::Stick" then
                bases = ArrayList.new()
                self:collect(self:p(2), bases)
                if not (bases:isEmpty()) then
                    local base = self:sourceLayer(bases)
                    if (self.instanceFilters.n or #self.instanceFilters) > 0 and bases:size() > 1 then
                        for java_i_N280857, candidate in require("allbinary_java").each(bases) do
                            if GDInstruction.intersects(layer, candidate) then
                                base = candidate
                                break
                            end
                        end
                    end
                    self.state:stick(layer, base)
                end
                
            elseif switch_value == "SetObjectVariableAsBoolean" or switch_value == "SetBooleanObjectVariable" then
                if (string.lower(("Toggle")) == string.lower(self:p(2))) then
                    self:toggle(layer.gdObject, self:p(1))
                else
                    self.variables:set(layer.gdObject, self:p(1), (string.lower(tostring(self:p(2))) == "true") or (("yes") == self:p(2)))
                end
                
            elseif switch_value == "ToggleObjectVariableAsBoolean" then
                self:toggle(layer.gdObject, self:p(1))
                
            elseif switch_value == "PushStringToObjectVariable" then
                self.variables:pushString(layer.gdObject, self:p(1), self:s(2))
                
            elseif switch_value == "ObjectVariableRemoveAt" then
                self.variables:resize(layer.gdObject, self:p(1), java_int(self:n(2)), 0, false)
                
            elseif switch_value == "PushNumberToObjectVariable" then
                self.variables:resize(layer.gdObject, self:p(1), 0, self:n(2), true)
                
            else
                effect = self:s(1)
                if not (layer.gdObject:hasEffect(effect)) then
                    return
                end
                effects = self.state:effects(layer)
                if (self.type_pGDInstruction == "EnableEffect") then
                    effects:put(effect, tostring((("yes") == self:p(2)) or (("oui") == self:p(2))))
                else
                    effects:put(require("allbinary_java").to_string(effect) .. "/" .. require("allbinary_java").to_string(self:s(2)), (function() if (self.type_pGDInstruction == "SetEffectDoubleParameter") then return require("java.lang.Double").toString(self:n(3)) else return self:s(3) end end)())
                end
                self:applyEffectColor(layer, effect, effects)
            end
            ::switch_N236079::
        end
end
java_overload(GDInstruction, "change", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) end, "ClassOrInterfaceType:GDGameLayer")


function GDInstruction.tintColor(color)
        if rawequal(color:length(), 7) and color:startsWith("#") then
            return (0xff000000 - 0x100000000) | require("java.lang.Integer").parseInt(color:substring(1), 16)
        end
        local first = color:indexOf(";")
        local last = color:lastIndexOf(";")
        if first < 1 or last <= first then
            error(require("java.lang.NumberFormatException").new(color), 0)
        end
        return BasicColorUtil.getInstance():getARGB(255, require("java.lang.Integer").parseInt(string.match(color:substring(0, first), "^%s*(.-)%s*$")), require("java.lang.Integer").parseInt(string.match(color:substring((((first + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), last), "^%s*(.-)%s*$")), require("java.lang.Integer").parseInt(string.match(color:substring((((last + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), "^%s*(.-)%s*$")))
end


function GDInstruction:applyEffectColor(layer, effect, effects)
        local color = effects:getOrDefault(require("allbinary_java").to_string(effect) .. "/color", "")
        if (("false") == effects:get(effect)) then
            if (effect == effects:get("/activeColor")) and self.state.originalColors:containsKey(layer) then
                layer.gdObject.basicColor = self.state.originalColors:remove(layer)
                layer:setBasicColor(layer.gdObject.basicColor)
                effects:remove("/activeColor")
            end
            return
        end
        if color:isEmpty() then
            return
        end
        local argb = 0
        local try_ok, try_error, try_value = pcall(function()
            argb = GDInstruction.tintColor(color)
        end)
        if not try_ok then
            try_error = require("allbinary_java").throwable(try_error)
            if require("allbinary_java").catches(try_error, "NumberFormatException") then
                try_ok = true
                local invalidColor = try_error
            return
            end
        end
        if not try_ok then error(try_error, 0) end
        if not (self.state.originalColors:containsKey(layer)) then
            self.state.originalColors:put(layer, layer.gdObject.basicColor)
        end
        effects:put("/activeColor", effect)
        layer.gdObject.basicColor = SmallBasicColorCacheFactory.getInstance():getAndOrCreate(argb)
        layer:setBasicColor(layer.gdObject.basicColor)
end
java_overload(GDInstruction, "applyEffectColor", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and (java_a2 == nil or type(java_a2) == "string") and (java_a3 == nil or java_is(java_a3, "HashMap")) end, "ClassOrInterfaceType:GDGameLayer,ClassOrInterfaceType:String,ClassOrInterfaceType:HashMap")


function GDInstruction.clamp(offset, min, max, size)
        if (((max - min) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < size then
            return (((min + java_idiv(((((max - min - size) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        return math.max(min, math.min(offset, (((max - size) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
end


function GDInstruction:expressionProperty(anyType, name)
        if (("ClampCamera") == self.type_pGDInstruction) or (("SetCameraCenterX") == self.type_pGDInstruction) or (("SetCameraCenterY") == self.type_pGDInstruction) then
            if (("X") == name) then
                return ((((anyType:X() + self.state:cameraLeft(anyType.gdLayerName) - self.state:projectedOrigin(anyType.gdLayerName, true)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
            end
            if (("Y") == name) then
                return ((((anyType:Y() + self.state:cameraTop(anyType.gdLayerName) - self.state:projectedOrigin(anyType.gdLayerName, false)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
            end
        end
        return java_super(GDInstructionOperands, "expressionProperty", 2)(self, anyType, name)
end
java_overload(GDInstruction, "expressionProperty", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and (java_a2 == nil or type(java_a2) == "string") end, "ClassOrInterfaceType:GDObject,ClassOrInterfaceType:String")


function GDInstruction:pickedViewLayer()
        for java_i_N284620, layer in require("allbinary_java").each(self.context) do
            if not rawequal(layer, nil) and self.selection:contains(layer) then
                return layer
            end
        end
        return self.selection:get(0)
end
java_overload(GDInstruction, "pickedViewLayer", 0, nil, "")


-- throws Exception
function GDInstruction:clampCamera()
        local name = self:s(5)
        local width = self.util:SceneWindowWidth()
        local height = self.util:SceneWindowHeight()
        local zoom = self.state:cameraZoom(name)
        local visibleWidth = math.max(1, (((java_round_l((width + 0.0) / zoom)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        local visibleHeight = math.max(1, (((java_round_l((height + 0.0) / zoom)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        local dx = java_idiv(((((width - visibleWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)
        local dy = java_idiv(((((height - visibleHeight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)
        local left = (((java_int(self:n(1)) - dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local top = (((java_int(self:n(2)) - dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local right = (((java_int(self:n(3)) - dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local bottom = (((java_int(self:n(4)) - dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        self.state:limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight)
        self:setCameraOrigin(name, GDInstruction.clamp(self.state:cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(self.state:cameraTop(name), top, bottom, visibleHeight))
end
java_overload(GDInstruction, "clampCamera", 0, nil, "")


-- throws Exception
function GDInstruction:moveCamera(horizontal)
        local name = self:s(3)
        local left = self.state:cameraLeft(name)
        local top = self.state:cameraTop(name)
        local halfSize = java_idiv(((function() if horizontal then return self.util:SceneWindowWidth() else return self.util:SceneWindowHeight() end end)()), 2)
        local center = (((((function() if horizontal then return left else return top end end)()) + halfSize) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local operand = self:n(2)
        local next = 0
        do
            local switch_value = self:p(1)
            if switch_value == "+" then
                next = java_int(((center + 0.0) + operand))
                
            elseif switch_value == "-" then
                next = java_int(((center + 0.0) - operand))
                
            elseif switch_value == "*" then
                next = java_int(((center + 0.0) * operand))
                
            elseif switch_value == "/" then
                if rawequal(operand, 0.0) then
                    return false
                end
                next = java_int(((center + 0.0) / operand))
                
            elseif switch_value == "=" or switch_value == "" then
                next = java_int(operand)
                
            else
                error(require("java.lang.IllegalArgumentException").new("Camera operator " .. require("allbinary_java").to_string(self:p(1))), 0)
            end
            ::switch_N286334::
        end
        if self.roomView_pGDInstruction then
            self.state:centerWorldView(name, (function() if horizontal then return (((next - halfSize) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return left end end)(), (function() if horizontal then return top else return (((next - halfSize) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)())
        else
            self:setCameraOrigin(name, (function() if horizontal then return (((next - halfSize) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return left end end)(), (function() if horizontal then return top else return (((next - halfSize) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)())
        end
        return true
end
java_overload(GDInstruction, "moveCamera", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


-- throws Exception
function GDInstruction:setCameraOrigin(name, nextX, nextY)
        if self.state:hasPhysics() or self.state.platforms:hasBodies() then
            self.state:centerWorldView(name, nextX, nextY)
            return
        end
        local deltaX = (((self.state:cameraLeft(name) - nextX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local deltaY = (((self.state:cameraTop(name) - nextY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if rawequal(deltaX, 0) and rawequal(deltaY, 0) then
            return
        end
        local manager = self.state.layerManager
        if not rawequal(manager, nil) then
            for i = 0, manager:getSize() - 1 do
                if java_instanceof(manager:getLayerAt(i), GDGameLayer) then
                    local layer = manager:getLayerAt(i)
                    if (name == layer.gdObject.gdLayerName) then
                        layer:setPosition((((layer:getXP() + deltaX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((layer:getYP() + deltaY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer:getZP())
                        layer:updateGDObject(self.util.globalsGameTickTimeDelayHelper.timeDelta)
                    end
                end
            end
        end
        self.state.cameraX:put(name, nextX)
        self.state.cameraY:put(name, nextY)
end
java_overload(GDInstruction, "setCameraOrigin", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or type(java_a1) == "string") and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:String,INT:,INT:")


function GDInstruction.hit(x, y, dx, dy, left, top, right, bottom, far)
        x = x + 0.0
        y = y + 0.0
        dx = dx + 0.0
        dy = dy + 0.0
        left = left + 0.0
        top = top + 0.0
        right = right + 0.0
        bottom = bottom + 0.0
        local enter = 0.0
        local exit = 1.0
        if rawequal(dx, 0.0) then
            if x < left or x > right then
                return (require("java.lang.Double").NaN + 0.0)
            end
        else
            enter = java_fmax(enter, (((function() if dx > 0.0 then return left else return right end end)()) - x) / dx)
            exit = java_fmin(exit, (((function() if dx > 0.0 then return right else return left end end)()) - x) / dx)
        end
        if rawequal(dy, 0.0) then
            if y < top or y > bottom then
                return (require("java.lang.Double").NaN + 0.0)
            end
        else
            enter = java_fmax(enter, (((function() if dy > 0.0 then return top else return bottom end end)()) - y) / dy)
            exit = java_fmin(exit, (((function() if dy > 0.0 then return bottom else return top end end)()) - y) / dy)
        end
        return ((function() if enter > exit then return require("java.lang.Double").NaN else return (function() if far then return exit else return enter end end)() end end)() + 0.0)
end


function GDInstruction.boxHit(state, distance, left, top, right, bottom, z, depth)
        distance = distance + 0.0
        left = left + 0.0
        top = top + 0.0
        right = right + 0.0
        bottom = bottom + 0.0
        z = z + 0.0
        depth = depth + 0.0
        local dx = state.rayDX * distance
        local dy = state.rayDY * distance
        local entry = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, false)
        local exit = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, true)
        local dz = state.rayDZ * distance
        if rawequal(dz, 0.0) then
            if state.rayZ < z or state.rayZ > z + depth then
                return (require("java.lang.Double").NaN + 0.0)
            end
        else
            entry = java_fmax(entry, (((function() if dz > 0.0 then return z else return z + depth end end)()) - state.rayZ) / dz)
            exit = java_fmin(exit, (((function() if dz > 0.0 then return z + depth else return z end end)()) - state.rayZ) / dz)
        end
        return ((function() if entry <= exit then return entry * distance else return require("java.lang.Double").NaN end end)() + 0.0)
end


-- throws Exception
function GDInstruction:castViewRay(picked)
        if not (self.state.hasViewRay) then
            error(require("java.lang.IllegalStateException").new("Camera view ray unavailable"), 0)
        end
        local range = self:n(2)
        if not (range > 0.0) then
            return false
        end
        self:collect(self:p(1), self.selection)
        local best = -(1)
        local nearest = (require("java.lang.Double").POSITIVE_INFINITY + 0.0)
        for index = 0, self.selection:size() - 1 do
            do
            local layer = self.selection:get(index)
            if layer:isDestroyed() then
                goto continue_N290520
            end
            local anyType = layer.gdObject
            if not (self.variables:has(anyType, "ProjectionDepth")) then
                goto continue_N290520
            end
            local z = ((self.variables:get(anyType, "ProjectionZ")) + 0.0)
            local depth = ((self.variables:get(anyType, "ProjectionDepth")) + 0.0)
            local hit = GDInstruction.boxHit(self.state, range, anyType:X(), anyType:Y(), anyType:X2(), anyType:Y2(), z, depth)
            if hit < nearest then
                nearest = hit
                best = index
            end
            end
            ::continue_N290520::
        end
        if best < 0 then
            return false
        end
        self.state.intersectionX = self.state.rayX + nearest * self.state.rayDX
        self.state.intersectionY = self.state.rayY + nearest * self.state.rayDY
        self:pick(picked, self.selection:get(best))
        return true
end
java_overload(GDInstruction, "castViewRay", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")


function GDInstruction:withRayMask(name, animation, polygons)
        local masks = java_new_array(nil, ((((self.rayMasks_pGDInstruction.n or #self.rayMasks_pGDInstruction) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        table.move(self.rayMasks_pGDInstruction, (0) + 1, (0) + ((self.rayMasks_pGDInstruction.n or #self.rayMasks_pGDInstruction)), (0) + 1, masks)
        masks[(self.rayMasks_pGDInstruction.n or #self.rayMasks_pGDInstruction) + 1] = RayMask.new(name, animation, polygons)
        self.rayMasks_pGDInstruction = masks
        return self
end
java_overload(GDInstruction, "withRayMask", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or type(java_a1) == "string") and type(java_a2) == "number" and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and java_a3.jt == nil and (java_a3[1] == nil or type(java_a3[1]) == "table"))) end, "ClassOrInterfaceType:String,INT:,ArrayType:[ArrayType:")


function GDInstruction.hitPolygon(points, x, y, dx, dy, far)
        x = x + 0.0
        y = y + 0.0
        dx = dx + 0.0
        dy = dy + 0.0
        local best = (require("java.lang.Double").NaN + 0.0)
        for i = 0, (points.n or #points) - 1, 2 do
            do
            local next = java_irem(((((i + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), (points.n or #points))
            local edgeX = points[next + 1] - points[i + 1]
            local edgeY = points[next + 1 + 1] - points[i + 1 + 1]
            local cross = dx * edgeY - dy * edgeX
            if math.abs(cross) < 1e-10 then
                goto continue_N292372
            end
            local px = points[i + 1] - x
            local py = points[i + 1 + 1] - y
            local t = (px * edgeY - py * edgeX) / cross
            local u = (px * dy - py * dx) / cross
            if u < 0.0 or u > 1.0 or t < 0.0 or t > 1.0 then
                goto continue_N292372
            end
            if (best ~= best) or ((function() if far then return t > best else return t < best end end)()) then
                best = t
            end
            end
            ::continue_N292372::
        end
        return best
end


function GDInstruction:spriteHit(anyType, x, y, dx, dy, far)
        x = x + 0.0
        y = y + 0.0
        dx = dx + 0.0
        dy = dy + 0.0
        for java_i_N293541, mask in require("allbinary_java").each(self.rayMasks_pGDInstruction) do
            do
            if not ((mask.name_f == anyType.name_f)) or not rawequal(mask.animation, anyType.animation) then
                goto continue_N293541
            end
            if rawequal(anyType.scaleX, 0.0) or rawequal(anyType.scaleY, 0.0) then
                return (require("java.lang.Double").NaN + 0.0)
            end
            local originX = ((function() if anyType.scaleX < 0.0 then return anyType:X2() else return anyType:X() end end)() + 0.0)
            local originY = ((function() if anyType.scaleY < 0.0 then return anyType:Y2() else return anyType:Y() end end)() + 0.0)
            local best = (require("java.lang.Double").NaN + 0.0)
            for java_i_N293960, polygon in require("allbinary_java").each(mask.polygons) do
                local t = GDInstruction.hitPolygon(polygon, (x - originX) / anyType.scaleX, (y - originY) / anyType.scaleY, dx / anyType.scaleX, dy / anyType.scaleY, far)
                if (best ~= best) or ((function() if far then return t > best else return t < best end end)()) then
                    best = t
                end
            end
            return best
            end
            ::continue_N293541::
        end
        return GDInstruction.hit(x, y, dx, dy, anyType:X(), anyType:Y(), anyType:X2(), anyType:Y2(), far)
end
java_overload(GDInstruction, "spriteHit", 6, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" and type(java_a6) == "boolean" end, "ClassOrInterfaceType:GDObject,DOUBLE:,DOUBLE:,DOUBLE:,DOUBLE:,BOOLEAN:")


-- throws Exception
function GDInstruction:raycast(picked)
        local x = self:n(1)
        local y = self:n(2)
        local polar = (self.type_pGDInstruction == "Raycast")
        local first = self:n(3)
        local second = self:n(4)
        local dx = (function() if polar then return math.cos(math.rad(first)) * second else return first - x end end)()
        local dy = (function() if polar then return math.sin(math.rad(first)) * second else return second - y end end)()
        local far = self.inverted_pGDInstruction
        local best = ((function() if far then return -(1) else return 2 end end)() + 0.0)
        local found = -(1)
        for i = 0, self.selection:size() - 1 do
            local anyType = self.selection:get(i).gdObject
            local radians = math.rad((function() if polar then return anyType:Angle() else return 0 end end)())
            local cos = math.cos(radians)
            local sin = math.sin(radians)
            local ox = x + self.originX_pGDInstruction * math.abs(anyType.scaleX) - (anyType:CenterX() + 0.0)
            local oy = y + self.originY_pGDInstruction * math.abs(anyType.scaleY) - (anyType:CenterY() + 0.0)
            local fraction = self:spriteHit(anyType, (anyType:CenterX() + 0.0) + ox * cos + oy * sin, (anyType:CenterY() + 0.0) + oy * cos - ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far)
            if (function() if far then return fraction >= best else return fraction <= best end end)() then
                best = fraction
                found = i
            end
        end
        if found < 0 then
            return false
        end
        self.variables:set(self.scene, self:p(5), x + best * dx)
        self.variables:set(self.scene, self:p(6), y + best * dy)
        if self.resultNode_pGDInstruction >= 0 then
            local hits = self.state:picks(self.resultNode_pGDInstruction)
            for java_i_N296612, target in require("allbinary_java").each(self.selection) do
                hits:consider(target)
            end
            hits:include(self.selection:get(found))
        end
        self:pick(picked, self.selection:get(found))
        return true
end
java_overload(GDInstruction, "raycast", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:GDGameLayer")

GDInstruction.NO_PICK = java_new_array(nil, 0)
GDInstruction.NO_ORBIT = GDInstructionState.Orbit.new()
GDInstruction.NO_RECOLOR_IMAGES = java_new_array(nil, 0, 0)
GDInstruction.NO_RECOLOR_NAMES = java_new_array(nil, 0, 0)
GDInstruction.NO_SAVE_BINDINGS = GDSceneSave.Definition.new()
GDInstruction.NO_TESTER_CONTROLS = java_new_array(nil, 0, 0)
GDInstruction.NO_DEFAULTS = java_new_array(nil, 0)
GDInstruction.NO_HEALTH_DEFAULTS = java_new_array(nil, 0, 0)
GDInstruction.NO_CONTACT = java_typed_array("D", java_new_array(0.0, 0))
GDInstruction.BOMB_CELL = 48
GDInstruction.BOMB_CLEARANCE = 59
GDInstruction.BOMB_DEPTH = 10
GDInstruction.NO_MASKS = java_new_array(nil, 0)

return GDInstruction

