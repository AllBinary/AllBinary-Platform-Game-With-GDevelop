-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDInstructionState = {}
package.loaded["org.allbinary.game.canvas.GDInstructionState"] = GDInstructionState

local Swipe = {}
local DeferredCall = {}
local LinkedPress = {}
local Fade = {}
local Response = {}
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

local ByteArrayOutputStream = java_lazy("java.io.ByteArrayOutputStream")
local InputStream = java_lazy("java.io.InputStream")
-- local OutputStream = require("java.io.OutputStream")
-- local HttpURLConnection = require("java.net.HttpURLConnection")
-- local URL = require("java.net.URL")
local ArrayList = java_lazy("java.util.ArrayList")
local ArrayDeque = java_lazy("java.util.ArrayDeque")
local HashMap = java_lazy("java.util.HashMap")
local Iterator = java_lazy("java.util.Iterator")
local HashSet = java_lazy("java.util.HashSet")
local Random = java_lazy("java.util.Random")
local WeakHashMap = java_lazy("java.util.WeakHashMap")
local ConcurrentLinkedQueue = java_lazy("java.util.concurrent.ConcurrentLinkedQueue")
local Canvas = java_lazy("javax.microedition.lcdui.Canvas")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDStrokeSurface = java_lazy("org.allbinary.game.layer.GDStrokeSurface")
local GDLightMap = java_lazy("org.allbinary.game.layer.GDLightMap")
local GDRichText = java_lazy("org.allbinary.game.layer.GDRichText")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local GDViewControl = java_lazy("org.allbinary.game.layer.GDViewControl")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local GDButtonEffect = java_lazy("org.allbinary.game.layer.GDButtonEffect")
local GDBitmapText = java_lazy("org.allbinary.game.layer.GDBitmapText")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local GDPointer = java_lazy("org.allbinary.game.layout.GDPointer")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local RectangleCollisionUtil = java_lazy("org.allbinary.math.RectangleCollisionUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local JSONObject = java_lazy("org.json.me.JSONObject")
local JSONTokener = java_lazy("org.json.me.JSONTokener")
local ABToGBUtil = java_lazy("org.allbinary.game.canvas.ABToGBUtil")
local GDCurvePath = java_lazy("org.allbinary.game.canvas.GDCurvePath")
local GDDeviceVibration = java_lazy("org.allbinary.game.canvas.GDDeviceVibration")
local GDDialogueTree = java_lazy("org.allbinary.game.canvas.GDDialogueTree")
local GDEventForces = java_lazy("org.allbinary.game.canvas.GDEventForces")
local GDExtensionObjectList = java_lazy("org.allbinary.game.canvas.GDExtensionObjectList")
local GDFieldPath = java_lazy("org.allbinary.game.canvas.GDFieldPath")
local GDFlash = java_lazy("org.allbinary.game.canvas.GDFlash")
local GDFlock = java_lazy("org.allbinary.game.canvas.GDFlock")
local GDGlobals = java_lazy("org.allbinary.game.canvas.GDGlobals")
local GDHedgehogMotion = java_lazy("org.allbinary.game.canvas.GDHedgehogMotion")
local GDInstanceSelection = java_lazy("org.allbinary.game.canvas.GDInstanceSelection")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")
local GDInstructionOperands = java_lazy("org.allbinary.game.canvas.GDInstructionOperands")
local GDInstructionVariables = java_lazy("org.allbinary.game.canvas.GDInstructionVariables")
local GDJointConnector = java_lazy("org.allbinary.game.canvas.GDJointConnector")
local GDLinkedGrid = java_lazy("org.allbinary.game.canvas.GDLinkedGrid")
local GDNoise2D = java_lazy("org.allbinary.game.canvas.GDNoise2D")
local GDObjectSpawner = java_lazy("org.allbinary.game.canvas.GDObjectSpawner")
local GDPanelControls = java_lazy("org.allbinary.game.canvas.GDPanelControls")
local GDPathMotion = java_lazy("org.allbinary.game.canvas.GDPathMotion")
local GDPhysicsWorld = java_lazy("org.allbinary.game.canvas.GDPhysicsWorld")
local GDPlatformMotion = java_lazy("org.allbinary.game.canvas.GDPlatformMotion")
local GDPositionTweens = java_lazy("org.allbinary.game.canvas.GDPositionTweens")
local GDQuestUI = java_lazy("org.allbinary.game.canvas.GDQuestUI")
local GDRelativePointer = java_lazy("org.allbinary.game.canvas.GDRelativePointer")
local GDRoomCamera = java_lazy("org.allbinary.game.canvas.GDRoomCamera")
local GDRtsSelection = java_lazy("org.allbinary.game.canvas.GDRtsSelection")
local GDSceneGlobals = java_lazy("org.allbinary.game.canvas.GDSceneGlobals")
local GDSceneSave = java_lazy("org.allbinary.game.canvas.GDSceneSave")
local GDSettingsDialog = java_lazy("org.allbinary.game.canvas.GDSettingsDialog")
local GDShadowClones = java_lazy("org.allbinary.game.canvas.GDShadowClones")
local GDTextInputFocus = java_lazy("org.allbinary.game.canvas.GDTextInputFocus")
local GDTopDownMotion = java_lazy("org.allbinary.game.canvas.GDTopDownMotion")
local GDVoiceRecognition = java_lazy("org.allbinary.game.canvas.GDVoiceRecognition")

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

-- Mutable state shared by the instruction nodes of one scene. 
-- class table GDInstructionState is declared before the requires
GDInstructionState.__index = GDInstructionState
GDInstructionState.className = "GDInstructionState"
GDInstructionState.javaClassName = "org.allbinary.game.canvas.GDInstructionState"
-- The SwipeGesture extension tracks a single left button or touch in scene time.
    -- class table Swipe is declared before the requires
    Swipe.__index = Swipe
    Swipe.className = "Swipe"
    Swipe.javaClassName = "org.allbinary.game.canvas.GDInstructionState$Swipe"
    GDInstructionState.Swipe = Swipe

    function Swipe:_init_fields()
        if self.enabled_f == nil then self.enabled_f = false end
        if self.active == nil then self.active = false end
        if self.pointer == nil then self.pointer = 0 end
        if self.start == nil then self.start = 0 end
        if self.end_ == nil then self.end_ = 0 end
        self.endFrame = -(1)
        if self.x == nil then self.x = 0 end
        if self.y == nil then self.y = 0 end
        if self.lastX == nil then self.lastX = 0 end
        if self.lastY == nil then self.lastY = 0 end
        self.layer = ""
    end

    function Swipe._jinit(self)
        Swipe._init_fields(self)
        return self
    end

    function Swipe.new()
        return Swipe._jinit(setmetatable({}, Swipe))
    end
    

    function Swipe:begin(pointer, point, now)
            if not (self.enabled_f) or self.active then
                return
            end
            self.active = true
            self.pointer = pointer
            self.start = now
            self.x = point:getX()
            self.y = point:getY()
            self.lastX = self.x
            self.lastY = self.y
    end
    

    function Swipe:move(pointer, point, ended, now, frame)
            if not (self.active) or not rawequal(pointer, self.pointer) then
                return
            end
            self.lastX = point:getX()
            self.lastY = point:getY()
            if ended then
                self.active = false
                self.end_ = now
                self.endFrame = frame
            end
    end
    

    function Swipe:measure(expression)
            local dx = (((self.lastX - self.x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local dy = (((self.lastY - self.y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local length = math.ceil(require("java.lang.Math").hypot(dx, dy))
            do
                local switch_value = string.sub(expression, (expression:lastIndexOf(":") + 1) + 1):replace("this.gdUtil.", ""):replace("()", "")
                if switch_value == "StartPointX" then
                    return (self.x + 0.0)
                elseif switch_value == "StartPointY" then
                    return (self.y + 0.0)
                elseif switch_value == "EndPointX" then
                    return (self.lastX + 0.0)
                elseif switch_value == "EndPointY" then
                    return (self.lastY + 0.0)
                elseif switch_value == "DirectionX" then
                    return (dx + 0.0)
                elseif switch_value == "DirectionY" then
                    return (dy + 0.0)
                elseif switch_value == "DirectionNormX" then
                    return (function() if rawequal(length, 0.0) then return 0 else return (dx + 0.0) / length end end)()
                elseif switch_value == "DirectionNormY" then
                    return (function() if rawequal(length, 0.0) then return 0 else return (dy + 0.0) / length end end)()
                elseif switch_value == "Length" then
                    return length
                elseif switch_value == "Angle" then
                    return math.deg(math.atan(dy, dx))
                else
                    error(require("java.lang.IllegalArgumentException").new(expression), 0)
                end
                ::switch_N70951::
            end
    end
    

    function Swipe:average(diagonal)
            local index = require("java.lang.Math").floorMod(java_int(math.floor(self:measure("Angle") / (((function() if diagonal then return 45 else return 90 end end)()) + 0.0) + 0.5)), (function() if diagonal then return 8 else return 4 end end)())
            return (function() if diagonal then return ({"RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"})[index + 1] else return ({"RIGHT", "DOWN", "LEFT", "UP"})[index + 1] end end)()
    end
    

    function Swipe:value(function_, now)
            local dx = (((self.lastX - self.x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local dy = (((self.lastY - self.y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            do
                local switch_value = string.sub(function_, (function_:lastIndexOf(":") + 1) + 1):replace("this.gdUtil.", "")
                if switch_value == "StartX" then
                    return (self.x + 0.0)
                elseif switch_value == "StartY" then
                    return (self.y + 0.0)
                elseif switch_value == "EndX" then
                    return ((function() if self.active then return 0 else return self.lastX end end)() + 0.0)
                elseif switch_value == "EndY" then
                    return ((function() if self.active then return 0 else return self.lastY end end)() + 0.0)
                elseif switch_value == "DistanceX" then
                    return ((((math.abs(dx)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                elseif switch_value == "DistanceY" then
                    return ((((math.abs(dy)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
                elseif switch_value == "Distance" then
                    return math.sqrt((dx + 0.0) * (dx + 0.0) + (dy + 0.0) * (dy + 0.0))
                elseif switch_value == "Angle" then
                    return math.deg(math.atan(dy, dx))
                elseif switch_value == "Duration" then
                    return ((((function() if self.active then return now else return self.end_ end end)()) - self.start) * 0.001 + 0.0)
                else
                    error(require("java.lang.IllegalArgumentException").new(function_), 0)
                end
                ::switch_N71993::
            end
    end
    

    function Swipe:direction(expected)
            local dx = (((self.lastX - self.x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local dy = (((self.lastY - self.y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            return (expected == (function() if (((math.abs(dx)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) > (((math.abs(dy)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then return ((function() if dx < 0 then return "Left" else return "Right" end end)()) else return ((function() if dy < 0 then return "Up" else return "Down" end end)()) end end)())
    end

local Orbit = {}
    Orbit.__index = Orbit
    Orbit.className = "Orbit"
    Orbit.javaClassName = "org.allbinary.game.canvas.GDInstructionState$Orbit"
    GDInstructionState.Orbit = Orbit

    function Orbit:_init_fields()
        if self.quantity == nil then self.quantity = 0.0 end
        if self.speed == nil then self.speed = 0.0 end
        if self.radiusX == nil then self.radiusX = 0.0 end
        if self.radiusY == nil then self.radiusY = 0.0 end
        if self.spin == nil then self.spin = 0.0 end
        if self.angle == nil then self.angle = 0.0 end
        if self.depth == nil then self.depth = 0 end
        if self.fillGap == nil then self.fillGap = false end
        self.offsets = WeakHashMap.new()
    end

    function Orbit._jinit(self)
        Orbit._init_fields(self)
        return self
    end

    function Orbit.new()
        return Orbit._jinit(setmetatable({}, Orbit))
    end
    

    -- throws Exception
    function Orbit:animate(state, center, factory, seconds)
            seconds = seconds + 0.0
            local children = ArrayList.new()
            do
                local index = 0
                while index < factory.instances:size() do
                local child = factory.instances:get(index)
                if not (child:isDestroyed()) and center.linkedGDGameLayerList:contains(child) then
                    children:add(child)
                end
                index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            end
            local count = math.max(0, java_int(self.quantity))
            local changed = not rawequal(count, children:size())
            while children:size() > count do
                local removed = children:remove(children:size() - 1)
                center.linkedGDGameLayerList:remove(removed)
                removed.linkedGDGameLayerList:remove(center)
                self.offsets:remove(removed)
                removed:setDestroyed(true)
            end
            while children:size() < count do
                local child = factory:create(state, center:getXP(), center:getYP(), center.gdObject.gdLayerName)
                center.linkedGDGameLayerList:add(child)
                child.linkedGDGameLayerList:add(center)
                children:add(child)
            end
            self.angle = java_fmod((self.angle + self.speed * seconds), 360.0)
            for index = 0, count - 1 do
                local child = children:get(index)
                if not (self.offsets:containsKey(child)) or (changed and self.fillGap) then
                    self.offsets:put(child, 360.0 * ((index + 1) + 0.0) / (count + 0.0))
                end
                local radians = math.rad(self.angle + self.offsets:get(child))
                local x = (((center:getXP() + (((java_round_l((((((center.gdObject.width - child.gdObject.width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * 0.5 + self.radiusX * math.cos(radians))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local y = (((center:getYP() + (((java_round_l((((((center.gdObject.height - child.gdObject.height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * 0.5 + self.radiusY * math.sin(radians))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local z = (((center:getZP() + self.depth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local reorder = not rawequal(child:getZP(), z)
                child:setPosition(x, y, z)
                child.gdObject.zOrder = z
                child:updateGDObject(0)
                if reorder then
                    state:updateDepth(child)
                end
                if not rawequal(self.spin, 0.0) then
                    state.eventForces:rotate(child, self.spin * seconds)
                end
            end
    end

local Drag = {}
    Drag.__index = Drag
    Drag.className = "Drag"
    Drag.javaClassName = "org.allbinary.game.canvas.GDInstructionState$Drag"
    GDInstructionState.Drag = Drag

    function Drag:_init_fields()
        if self.layer == nil then self.layer = nil end
        if self.behavior == nil then self.behavior = nil end
        if self.offsetX == nil then self.offsetX = 0 end
        if self.offsetY == nil then self.offsetY = 0 end
    end
    

    function Drag._jinit(self, layer, behavior, x, y)
        Drag._init_fields(self)
            self.layer = layer
            self.behavior = behavior
            self.offsetX = (((x - layer:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self.offsetY = (((y - layer:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return self
    end

    function Drag.new(...)
        local self = setmetatable({}, Drag)
        Drag._jinit(self, ...)
        return self
    end

local DragOrigin = {}
    DragOrigin.__index = DragOrigin
    DragOrigin.className = "DragOrigin"
    DragOrigin.javaClassName = "org.allbinary.game.canvas.GDInstructionState$DragOrigin"
    GDInstructionState.DragOrigin = DragOrigin

    function DragOrigin:_init_fields()
        if self.anyType == nil then self.anyType = nil end
        if self.behavior == nil then self.behavior = nil end
        if self.x == nil then self.x = 0 end
        if self.y == nil then self.y = 0 end
    end
    

    function DragOrigin._jinit(self, layer, behavior)
        DragOrigin._init_fields(self)
            self.anyType = layer.gdObject
            self.behavior = behavior
            self.x = layer:getXP()
            self.y = layer:getYP()
        return self
    end

    function DragOrigin.new(...)
        local self = setmetatable({}, DragOrigin)
        DragOrigin._jinit(self, ...)
        return self
    end

local OrientationSource = {}
    OrientationSource.__index = OrientationSource
    OrientationSource.className = "OrientationSource"
    OrientationSource.javaClassName = "org.allbinary.game.canvas.GDInstructionState$OrientationSource"
    GDInstructionState.OrientationSource = OrientationSource

    function OrientationSource._jinit(self)
        return self
    end

    function OrientationSource.new()
        return OrientationSource._jinit(setmetatable({}, OrientationSource))
    end
    

    function OrientationSource:update(state, listening)
    end

local ObjectTimer = {}
    ObjectTimer.__index = ObjectTimer
    ObjectTimer.className = "ObjectTimer"
    ObjectTimer.javaClassName = "org.allbinary.game.canvas.GDInstructionState$ObjectTimer"
    GDInstructionState.ObjectTimer = ObjectTimer

    function ObjectTimer:_init_fields()
        if self.start == nil then self.start = 0 end
        self.pausedAt = -(1)
    end
    

    function ObjectTimer._jinit(self, now)
        ObjectTimer._init_fields(self)
            self.start = now
        return self
    end

    function ObjectTimer.new(...)
        local self = setmetatable({}, ObjectTimer)
        ObjectTimer._jinit(self, ...)
        return self
    end
    

    function ObjectTimer:elapsed(now)
            return ((function() if self.pausedAt < 0 then return now else return self.pausedAt end end)()) - self.start
    end

-- class table DeferredCall is declared before the requires
    DeferredCall.__index = DeferredCall
    DeferredCall.className = "DeferredCall"
    DeferredCall.javaClassName = "org.allbinary.game.canvas.GDInstructionState$DeferredCall"
    GDInstructionState.DeferredCall = DeferredCall

    function DeferredCall:_init_fields()
        if self.due == nil then self.due = 0 end
        if self.action == nil then self.action = nil end
    end
    

    function DeferredCall._jinit(self, due, action)
        DeferredCall._init_fields(self)
            self.due = due
            self.action = action
        return self
    end

    function DeferredCall.new(...)
        local self = setmetatable({}, DeferredCall)
        DeferredCall._jinit(self, ...)
        return self
    end

-- class table LinkedPress is declared before the requires
    LinkedPress.__index = LinkedPress
    LinkedPress.className = "LinkedPress"
    LinkedPress.javaClassName = "org.allbinary.game.canvas.GDInstructionState$LinkedPress"
    GDInstructionState.LinkedPress = LinkedPress

    function LinkedPress:_init_fields()
        if self.slots_pLinkedPress == nil then self.slots_pLinkedPress = nil end
        if self.sourceSlot_pLinkedPress == nil then self.sourceSlot_pLinkedPress = 0 end
        if self.targetSlot_pLinkedPress == nil then self.targetSlot_pLinkedPress = 0 end
        if self.previousSource_pLinkedPress == nil then self.previousSource_pLinkedPress = nil end
        if self.previousTarget_pLinkedPress == nil then self.previousTarget_pLinkedPress = nil end
        if self.previousPicks_pLinkedPress == nil then self.previousPicks_pLinkedPress = nil end
    end
    

    function LinkedPress._jinit(self, slots, sourceSlot, targetSlot, picks)
        LinkedPress._init_fields(self)
            self.slots_pLinkedPress = slots
            self.sourceSlot_pLinkedPress = sourceSlot
            self.targetSlot_pLinkedPress = targetSlot
            self.previousSource_pLinkedPress = slots[sourceSlot + 1]
            self.previousTarget_pLinkedPress = slots[targetSlot + 1]
            self.previousPicks_pLinkedPress = HashMap.new(picks)
        return self
    end

    function LinkedPress.new(...)
        local self = setmetatable({}, LinkedPress)
        LinkedPress._jinit(self, ...)
        return self
    end

local Attachment = {}
    Attachment.__index = Attachment
    Attachment.className = "Attachment"
    Attachment.javaClassName = "org.allbinary.game.canvas.GDInstructionState$Attachment"
    GDInstructionState.Attachment = Attachment

    function Attachment:_init_fields()
        if self.base == nil then self.base = nil end
        if self.dx == nil then self.dx = 0 end
        if self.dy == nil then self.dy = 0 end
        if self.start == nil then self.start = 0 end
        if self.offset == nil then self.offset = 0 end
        if self.baseX == nil then self.baseX = 0.0 end
        if self.baseY == nil then self.baseY = 0.0 end
        if self.lastX == nil then self.lastX = 0.0 end
        if self.lastY == nil then self.lastY = 0.0 end
    end
    

    function Attachment._jinit(self, child, base)
        Attachment._init_fields(self)
            self.base = base
            self.start = base.gdObject:Angle()
            self.baseX = java_fmax(0.0001, math.abs(base.gdObject.scaleX))
            self.baseY = java_fmax(0.0001, math.abs(base.gdObject.scaleY))
            self.lastX = self.baseX
            self.lastY = self.baseY
            self.offset = (((child.gdObject:Angle() - self.start) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self.dx = (((child.gdObject:CenterX() - base.gdObject:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self.dy = (((child.gdObject:CenterY() - base.gdObject:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return self
    end

    function Attachment.new(...)
        local self = setmetatable({}, Attachment)
        Attachment._jinit(self, ...)
        return self
    end
    

    -- throws Exception
    function Attachment:apply(child)
            local angle = self.base.gdObject:Angle()
            local radians = math.rad(angle - self.start)
            local cos = math.cos(radians)
            local sin = math.sin(radians)
            local sx = (java_fmax(0.0001, math.abs(self.base.gdObject.scaleX)) + 0.0)
            local sy = (java_fmax(0.0001, math.abs(self.base.gdObject.scaleY)) + 0.0)
            local dx = (self.dx + 0.0) * sx / self.baseX
            local dy = (self.dy + 0.0) * sy / self.baseY
            if not rawequal(sx, self.lastX) or not rawequal(sy, self.lastY) then
                child.gdObject.scaleX = child.gdObject.scaleX * (sx / self.lastX)
                child.gdObject.scaleY = child.gdObject.scaleY * (sy / self.lastY)
                child:updateSize()
                self.lastX = sx
                self.lastY = sy
            end
            child:setPosition(self.base.gdObject:CenterX() + (((java_round_l(dx * cos - dy * sin)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - java_idiv(child.gdObject.width, 2), self.base.gdObject:CenterY() + (((java_round_l(dx * sin + dy * cos)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - java_idiv(child.gdObject.height, 2), child:getZP())
            child.gdObject:setAngle(((((angle + self.offset)) + 0x8000 & 0xFFFF) - 0x8000), child)
            child:updateGDObject(0)
    end

-- class table Fade is declared before the requires
    Fade.__index = Fade
    Fade.className = "Fade"
    Fade.javaClassName = "org.allbinary.game.canvas.GDInstructionState$Fade"
    GDInstructionState.Fade = Fade

    function Fade:_init_fields()
        if self.channels_pFade == nil then self.channels_pFade = nil end
        if self.index_pFade == nil then self.index_pFade = 0 end
        if self.channel_f_pFade == nil then self.channel_f_pFade = nil end
        if self.initial_pFade == nil then self.initial_pFade = 0 end
        if self.target_pFade == nil then self.target_pFade = 0 end
        self.start_pFade = require("java.lang.System").currentTimeMillis()
        if self.duration_pFade == nil then self.duration_pFade = 0 end
    end
    

    function Fade._jinit(self, channels, index, target, duration)
        Fade._init_fields(self)
            self.channels_pFade = channels
            self.index_pFade = index
            self.channel_f_pFade = channels:get(index)
            self.initial_pFade = self.channel_f_pFade.volume
            self.target_pFade = math.max(0, math.min(100, target))
            self.duration_pFade = duration
        return self
    end

    function Fade.new(...)
        local self = setmetatable({}, Fade)
        Fade._jinit(self, ...)
        return self
    end
    

    function Fade:step(now)
            if not rawequal(self.channels_pFade:get(self.index_pFade), self.channel_f_pFade) then
                return true
            end
            local ratio = ((function() if self.duration_pFade <= 0 then return 1 else return math.min(1, math.max(0, now - self.start_pFade) / (self.duration_pFade + 0.0)) end end)() + 0.0)
            local volume = (((java_round_l((self.initial_pFade + 0.0) + (((((self.target_pFade - self.initial_pFade) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * ratio)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self.channel_f_pFade:setVolume(volume)
            self.channel_f_pFade.volumeFraction = 0
            return ratio >= 1.0
    end

-- class table Response is declared before the requires
    Response.__index = Response
    Response.className = "Response"
    Response.javaClassName = "org.allbinary.game.canvas.GDInstructionState$Response"
    GDInstructionState.Response = Response

    function Response:_init_fields()
        if self.generation_pGDInstructionState == nil then self.generation_pGDInstructionState = 0 end
        if self.destination == nil then self.destination = nil end
        if self.body == nil then self.body = nil end
        if self.continuation == nil then self.continuation = nil end
    end
    

    function Response._jinit(self, generation, destination, body, continuation)
        Response._init_fields(self)
            self.continuation = continuation
            self.generation_pGDInstructionState = generation
            self.destination = destination
            self.body = body
        return self
    end

    function Response.new(...)
        local self = setmetatable({}, Response)
        Response._jinit(self, ...)
        return self
    end


function GDInstructionState:_init_fields()
    self.dialogue = GDDialogueTree.new()
    self.layerManager = AllBinaryGameLayerManager.getNullInstance()
    self.variables = GDInstructionVariables.new()
    self.quests = GDQuestUI.new()
    self.layerTimeScale = HashMap.new()
    self.cameraZooms_pGDInstructionState = HashMap.new()
    self.dungeonLayers = HashSet.new()
    self.cameraAngles = HashMap.new()
    self.cameraX = HashMap.new()
    self.cameraY = HashMap.new()
    self.originalColors = WeakHashMap.new()
    self.effects_f = WeakHashMap.new()
    self.storage_pGDInstructionState = HashMap.new()
    self.down_pGDInstructionState = HashSet.new()
    self.pressed_pGDInstructionState = HashSet.new()
    self.released_pGDInstructionState = HashSet.new()
    self.releasedControllers_pGDInstructionState = HashSet.new()
    self.voiceRecognition = GDVoiceRecognition.new()
    self.controllerPresses_pGDInstructionState = HashMap.new()
    self.controllerReleases_pGDInstructionState = HashMap.new()
    self.heldButtons_pGDInstructionState = HashMap.new()
    self.controllerDown_pGDInstructionState = HashMap.new()
    if self.sceneStarted == nil then self.sceneStarted = false end
    self.fades_pGDInstructionState = ArrayList.new()
    self.responses_pGDInstructionState = ConcurrentLinkedQueue.new()
    self.heldEvents_pGDInstructionState = HashSet.new()
    if self.opened_pGDInstructionState == nil then self.opened_pGDInstructionState = false end
    if self.resumed == nil then self.resumed = false end
    if self.touchStarted == nil then self.touchStarted = false end
    self.attracted = WeakHashMap.new()
    self.curves = GDCurvePath.new()
    self.swipe = Swipe.new()
    self.objectSwipe = Swipe.new()
    self.touchStarts_pGDInstructionState = ArrayList.new()
    self.touchEnds_pGDInstructionState = HashSet.new()
    self.layerListMap = HashMap.new()
    self.touchPoints_pGDInstructionState = HashMap.new()
    self.structureStrings = HashMap.new()
    self.clickedObject = ""
    self.pressedPoints_pGDInstructionState = HashMap.new()
    self.clickStarts_pGDInstructionState = ArrayList.new()
    self.clickEnds_pGDInstructionState = ArrayList.new()
    self.layersVisible_pGDInstructionState = HashMap.new()
    self.disabledBehaviors_pGDInstructionState = WeakHashMap.new()
    self.bombCandidates = ArrayList.new()
    self.stacks_pGDInstructionState = WeakHashMap.new()
    self.flipNames_pGDInstructionState = WeakHashMap.new()
    self.spritePoints_pGDInstructionState = HashMap.new()
    self.reflections = WeakHashMap.new()
    self.pressedButton_pGDInstructionState = 1
    if self.pressNumber_f_pGDInstructionState == nil then self.pressNumber_f_pGDInstructionState = 0 end
    if self.randomIndex_f_pGDInstructionState == nil then self.randomIndex_f_pGDInstructionState = 0 end
    self.selectorStart_pGDInstructionState = -(1)
    self.switches_pGDInstructionState = WeakHashMap.new()
    self.previousSwitches_pGDInstructionState = WeakHashMap.new()
    self.selectedTool = "None"
    self.shadows = HashMap.new()
    self.panelControls = GDPanelControls.new()
    self.eventForces = GDEventForces.new()
    self.joystickPads_pGDInstructionState = HashMap.new()
    self.stickAngles_pGDInstructionState = HashMap.new()
    self.touchSticks_pGDInstructionState = HashMap.new()
    self.idlePoint_pGDInstructionState = GPoint.new(0, 0, 0)
    self.dialogs = GDSettingsDialog.Values.new()
    self.titleClicks = HashMap.new()
    self.orbits = WeakHashMap.new()
    self.sceneFractions = HashMap.new()
    self.eventNumbers = HashMap.new()
    if self.groupCamera_pGDInstructionState == nil then self.groupCamera_pGDInstructionState = false end
    self.drags_pGDInstructionState = HashMap.new()
    self.dropped_f_pGDInstructionState = HashSet.new()
    self.dragOrigins_pGDInstructionState = WeakHashMap.new()
    self.dragReturns_pGDInstructionState = HashMap.new()
    self.cancelledDrags_pGDInstructionState = HashSet.new()
    self.spawners_pGDInstructionState = WeakHashMap.new()
    self.linkMotion = WeakHashMap.new()
    self.sliderValues = WeakHashMap.new()
    self.sliderMaximum = WeakHashMap.new()
    self.viewControls_pGDInstructionState = ArrayList.new()
    self.controlPointers_pGDInstructionState = HashMap.new()
    if self.sampledX_pGDInstructionState == nil then self.sampledX_pGDInstructionState = 0 end
    if self.sampledY_pGDInstructionState == nil then self.sampledY_pGDInstructionState = 0 end
    if self.sampledColor_pGDInstructionState == nil then self.sampledColor_pGDInstructionState = 0 end
    if self.sampled_pGDInstructionState == nil then self.sampled_pGDInstructionState = false end
    self.strokeLayers_pGDInstructionState = ArrayList.new()
    if self.strokeBackground_pGDInstructionState == nil then self.strokeBackground_pGDInstructionState = 0 end
    if self.displayImageUnavailable_pGDInstructionState == nil then self.displayImageUnavailable_pGDInstructionState = false end
    self.noise = GDNoise2D.new()
    self.fieldPaths = WeakHashMap.new()
    self.noiseFrequencies = HashMap.new()
    self.noiseOctaves = HashMap.new()
    self.noisePersistence = HashMap.new()
    self.noiseLacunarity = HashMap.new()
    if self.rayX == nil then self.rayX = 0.0 end
    if self.rayY == nil then self.rayY = 0.0 end
    if self.rayZ == nil then self.rayZ = 0.0 end
    if self.rayDX == nil then self.rayDX = 0.0 end
    if self.rayDY == nil then self.rayDY = 0.0 end
    if self.rayDZ == nil then self.rayDZ = 0.0 end
    if self.intersectionX == nil then self.intersectionX = 0.0 end
    if self.intersectionY == nil then self.intersectionY = 0.0 end
    if self.hasViewRay == nil then self.hasViewRay = false end
    if self.cameraPitch == nil then self.cameraPitch = 0.0 end
    if self.cameraYaw == nil then self.cameraYaw = 0.0 end
    self.relativePointer = GDRelativePointer.new()
    self.timeScale = 1.0
    if self.dialogueDelta == nil then self.dialogueDelta = 0.0 end
    if self.orientationListening_pGDInstructionState == nil then self.orientationListening_pGDInstructionState = false end
    if self.orientationAvailable_pGDInstructionState == nil then self.orientationAvailable_pGDInstructionState = false end
    if self.orientationFromDevice_pGDInstructionState == nil then self.orientationFromDevice_pGDInstructionState = false end
    if self.alpha_pGDInstructionState == nil then self.alpha_pGDInstructionState = 0.0 end
    if self.beta_pGDInstructionState == nil then self.beta_pGDInstructionState = 0.0 end
    if self.gamma_pGDInstructionState == nil then self.gamma_pGDInstructionState = 0.0 end
    self.saves = GDSceneSave.new()
    self.flock = GDFlock.new()
    self.vibration = GDDeviceVibration.new()
    if self.sceneMillis_pGDInstructionState == nil then self.sceneMillis_pGDInstructionState = 0 end
    self.objectTimers_pGDInstructionState = WeakHashMap.new()
    self.tweens = GDPositionTweens.new()
    self.cursorSampleFrame_pGDInstructionState = -(1)
    if self.lastCursorMotion_pGDInstructionState == nil then self.lastCursorMotion_pGDInstructionState = 0 end
    if self.cursorX_pGDInstructionState == nil then self.cursorX_pGDInstructionState = 0 end
    if self.cursorY_pGDInstructionState == nil then self.cursorY_pGDInstructionState = 0 end
    if self.movedCursor_pGDInstructionState == nil then self.movedCursor_pGDInstructionState = false end
    self.deferred_pGDInstructionState = ArrayList.new()
    self.timerStarts_pGDInstructionState = HashMap.new()
    self.pausedTimers_pGDInstructionState = HashMap.new()
    if self.sceneRemainder_pGDInstructionState == nil then self.sceneRemainder_pGDInstructionState = 0.0 end
    self.layerRemainders_pGDInstructionState = HashMap.new()
    self.layerDeltas_pGDInstructionState = HashMap.new()
    self.frameTimes_pGDInstructionState = ArrayDeque.new()
    if self.framesPerSecond_pGDInstructionState == nil then self.framesPerSecond_pGDInstructionState = 0.0 end
    if self.frameIndex_f_pGDInstructionState == nil then self.frameIndex_f_pGDInstructionState = 0 end
    if self.generation_pGDInstructionState == nil then self.generation_pGDInstructionState = 0 end
    self.lights = GDLightMap.new()
    self.topDown = GDTopDownMotion.new()
    self.roomCamera = GDRoomCamera.new()
    self.unitSelection = GDRtsSelection.new()
    self.sliderNumbers = HashMap.new()
    self.paths = GDPathMotion.new()
    self.navigation = GDPathMotion.new()
    self.flashes_pGDInstructionState = WeakHashMap.new()
    self.platforms = GDPlatformMotion.new()
    self.hedgehog = GDHedgehogMotion.new()
    self.worlds_pGDInstructionState = ArrayList.new(1)
    self.jointConnectors_pGDInstructionState = WeakHashMap.new()
    if self.externalX_pGDInstructionState == nil then self.externalX_pGDInstructionState = 0 end
    if self.externalY_pGDInstructionState == nil then self.externalY_pGDInstructionState = 0 end
    self.worldImages_pGDInstructionState = HashMap.new()
    self.followedViews_pGDInstructionState = HashMap.new()
    self.followLimits_pGDInstructionState = HashMap.new()
    if self.lastPressedCode_pGDInstructionState == nil then self.lastPressedCode_pGDInstructionState = 0 end
    if self.keySeen_pGDInstructionState == nil then self.keySeen_pGDInstructionState = false end
    if self.polledLetters_pGDInstructionState == nil then self.polledLetters_pGDInstructionState = 0 end
    self.controllerNames_pGDInstructionState = HashMap.new()
    self.controllerButtons_pGDInstructionState = HashMap.new()
    self.lastButtonIds_pGDInstructionState = HashMap.new()
    self.stickPositions_pGDInstructionState = HashMap.new()
    if self.pollsSpace_pGDInstructionState == nil then self.pollsSpace_pGDInstructionState = false end
    if self.pollsControl_pGDInstructionState == nil then self.pollsControl_pGDInstructionState = false end
    self.releasedGroups = HashMap.new()
    self.linkedPresses_pGDInstructionState = ArrayDeque.new()
    self.nearestByNode = HashMap.new()
    self.instanceRandom = Random.new()
    self.instancePicks_pGDInstructionState = HashMap.new()
    self.oscillations_pGDInstructionState = WeakHashMap.new()
    self.attachments_pGDInstructionState = WeakHashMap.new()
    self.depthOffsets_pGDInstructionState = HashMap.new()
    self.creationDepths_pGDInstructionState = HashMap.new()
    if self.initialDepthPending_pGDInstructionState == nil then self.initialDepthPending_pGDInstructionState = false end
    if self.initialDepthChecked_pGDInstructionState == nil then self.initialDepthChecked_pGDInstructionState = false end
end

function GDInstructionState._jinit(self)
    GDInstructionState._init_fields(self)
    return self
end

function GDInstructionState.new()
    return GDInstructionState._jinit(setmetatable({}, GDInstructionState))
end


function GDInstructionState:cameraZoom(layer)
        return (self.cameraZooms_pGDInstructionState:getOrDefault(layer, 1.0) + 0.0)
end


function GDInstructionState:setCameraZoom(layer, zoom)
        zoom = zoom + 0.0
        if zoom > 0.0 and require("java.lang.Double").isFinite(zoom) then
            self.cameraZooms_pGDInstructionState:put(layer, zoom)
            if self.dungeonLayers:contains(layer) then
                self:projectView(layer, self:cameraLeft(layer), self:cameraTop(layer))
            end
        end
end


function GDInstructionState:copyCameraAngle(source, destination)
        self.cameraAngles:put(destination, self.cameraAngles:getOrDefault(source, 0.0))
end


function GDInstructionState:cameraLeft(layer)
        return self.cameraX:getOrDefault(layer, 0)
end


function GDInstructionState:cameraTop(layer)
        return self.cameraY:getOrDefault(layer, 0)
end


function GDInstructionState:installVoiceRecognition(service)
        self.voiceRecognition = service
end


function GDInstructionState:firstMatch(event, active)
        if active then
            return self.heldEvents_pGDInstructionState:add(event)
        end
        self.heldEvents_pGDInstructionState:remove(event)
        return false
end


function GDInstructionState:booleanArgument(values, numbers, index)
        if not rawequal(values, nil) and index < (values.n or #values) and not rawequal(values[index + 1], nil) then
            local value = require("allbinary_java").to_string(values[index + 1])
            return (string.lower(tostring(value)) == "true") or (("1") == value) or (string.lower(("yes")) == string.lower(value))
        end
        return not rawequal(numbers, nil) and index < (numbers.n or #numbers) and not rawequal(numbers[index + 1], 0)
end


function GDInstructionState:swipePoint(expression)
        return java_int(self.objectSwipe:measure(expression))
end


function GDInstructionState:layerVisible(name)
        return self.layersVisible_pGDInstructionState:getOrDefault(name, true)
end


function GDInstructionState:setLayerVisible(name, visible)
        self.layersVisible_pGDInstructionState:put(name, visible)
end


function GDInstructionState:initiallyHidden(name)
        self.layersVisible_pGDInstructionState:putIfAbsent(name, false)
end


function GDInstructionState:inside_j2(layer, point)
        return self:inside(layer, self:groupCoordinate(layer, point:getX(), true), self:groupCoordinate(layer, point:getY(), false))
end


function GDInstructionState:inside_j3(layer, x, y)
        if not (self:layerVisible(layer.gdObject.gdLayerName)) then
            return false
        end
        if layer:hasPathOrigin() then
            return layer:pathContains(x, y)
        end
        return RectangleCollisionUtil.getInstance():isInside(layer:getXP(), layer:hitTop(), layer:getX2(), layer:hitBottom(), layer:sliderCoordinate(x, y, true), layer:sliderCoordinate(x, y, false))
end
function GDInstructionState:inside(...)
    local count = select("#", ...)
    if count == 2 then return self:inside_j2(...) end
    if count == 3 then return self:inside_j3(...) end
    error("No method inside takes " .. count .. " arguments")
end
GDInstructionState.inside__jdispatcher = GDInstructionState.inside


function GDInstructionState:enableBehavior(layer, behavior, enabled)
        if enabled then
            if self.disabledBehaviors_pGDInstructionState:containsKey(layer) then
                self.disabledBehaviors_pGDInstructionState:get(layer):remove(behavior)
            end
        else
            if not (self.disabledBehaviors_pGDInstructionState:containsKey(layer)) then
                self.disabledBehaviors_pGDInstructionState:put(layer, HashSet.new())
            end
            self.disabledBehaviors_pGDInstructionState:get(layer):add(behavior)
        end
end


-- throws Exception
function GDInstructionState:initializeBombPlayer(layer, behavior, id, capacity, range, bombKey)
        id = id + 0.0
        capacity = capacity + 0.0
        range = range + 0.0
        local prefix = "__behavior." .. require("allbinary_java").to_string(behavior) .. "."
        self.variables:set(layer.gdObject, require("allbinary_java").to_string(prefix) .. "Id", id)
        self.variables:set(layer.gdObject, require("allbinary_java").to_string(prefix) .. "InitialBombCapacity", capacity)
        self.variables:set(layer.gdObject, require("allbinary_java").to_string(prefix) .. "InitialBombRange", range)
        self.variables:set(layer.gdObject, require("allbinary_java").to_string(prefix) .. "BombCapacity", capacity)
        self.variables:set(layer.gdObject, require("allbinary_java").to_string(prefix) .. "BombRange", range)
        self.variables:set(layer.gdObject, require("allbinary_java").to_string(prefix) .. "IsDead", false)
        if not ((#bombKey == 0)) then
            self.variables:set(layer.gdObject, "Keys.Bomb", bombKey)
        end
end


function GDInstructionState:enabled(layer, behavior)
        return not (self.disabledBehaviors_pGDInstructionState:containsKey(layer)) or not (self.disabledBehaviors_pGDInstructionState:get(layer):contains(behavior))
end


-- throws Exception
function GDInstructionState:stack(owner)
        if not (self.stacks_pGDInstructionState:containsKey(owner)) then
            self.stacks_pGDInstructionState:put(owner, ArrayList.new())
        end
        local stack = self.stacks_pGDInstructionState:get(owner)
        for i = stack:size() - 1, 0, -1 do
            if stack:get(i):isDestroyed() then
                stack:remove(i)
            end
        end
        return stack
end


function GDInstructionState:configureFlip(layer, front, back)
        if not (self.flipNames_pGDInstructionState:containsKey(layer)) then
            self.flipNames_pGDInstructionState:put(layer, {front, back})
        end
end


function GDInstructionState:flipped(layer)
        return self.flipNames_pGDInstructionState:containsKey(layer) and require("allbinary_java").equals(self.flipNames_pGDInstructionState:get(layer)[2], layer.gdObject:getAnimationFromIndex(layer.gdObject.animation))
end


-- throws Exception
function GDInstructionState:flip(layer, back)
        if self.flipNames_pGDInstructionState:containsKey(layer) then
            local name = self.flipNames_pGDInstructionState:get(layer)[(function() if back then return 1 else return 0 end end)() + 1]
            if layer.gdObject:setAnimation(layer.gdObject:getAnimation(name)) then
                layer:resetAnimation()
            end
        end
end


function GDInstructionState:needsSpritePoints()
        return self.spritePoints_pGDInstructionState:isEmpty()
end


function GDInstructionState:registerPoint_j5(name, animation, point, x, y)
        self:registerPoint(name, animation, point, x, y, 0, 0)
end


function GDInstructionState:registerPoint_j7(name, animation, point, x, y, originX, originY)
        self.spritePoints_pGDInstructionState:put(require("allbinary_java").to_string(name) .. "/" .. require("allbinary_java").to_string(animation) .. "/" .. require("allbinary_java").to_string(point), {jt = "I", x, y, originX, originY})
end
function GDInstructionState:registerPoint(...)
    local count = select("#", ...)
    if count == 5 then return self:registerPoint_j5(...) end
    if count == 7 then return self:registerPoint_j7(...) end
    error("No method registerPoint takes " .. count .. " arguments")
end
GDInstructionState.registerPoint__jdispatcher = GDInstructionState.registerPoint


function GDInstructionState:hasOffsetOrigin(anyType, point)
        local xy = self.spritePoints_pGDInstructionState:get(require("allbinary_java").to_string(anyType.name_f) .. "/" .. require("allbinary_java").to_string(anyType.animation) .. "/" .. require("allbinary_java").to_string(point))
        return not rawequal(xy, nil) and (not rawequal(xy[3], 0) or not rawequal(xy[4], 0))
end


function GDInstructionState:spriteWorldPoint(anyType, point, horizontal)
        local xy = self.spritePoints_pGDInstructionState:get(require("allbinary_java").to_string(anyType.name_f) .. "/" .. require("allbinary_java").to_string(anyType.animation) .. "/" .. require("allbinary_java").to_string(point))
        local base = (function() if horizontal then return anyType:X() else return anyType:Y() end end)()
        if rawequal(xy, nil) then
            return base
        end
        local x = (((((xy[1] - xy[3]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * anyType.scaleX
        local y = (((((xy[2] - xy[4]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * anyType.scaleY
        local angle = math.rad(anyType:Angle())
        local offset = (function() if horizontal then return x * math.cos(angle) - y * math.sin(angle) else return x * math.sin(angle) + y * math.cos(angle) end end)()
        return (((base + (((java_round_l(offset)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDInstructionState:pointOffset(layer, point, axis, fallback)
        if self.spritePoints_pGDInstructionState:isEmpty() then
            return fallback
        end
        local key = require("allbinary_java").to_string(layer.gdObject.name_f) .. "/" .. require("allbinary_java").to_string(layer.gdObject.animation) .. "/" .. require("allbinary_java").to_string(point)
        return (function() if self.spritePoints_pGDInstructionState:containsKey(key) then return self.spritePoints_pGDInstructionState:get(key)[axis + 1] else return fallback end end)()
end


function GDInstructionState:pointerDown_j1(name)
        local code = (function() if (string.lower(("Right")) == string.lower(name)) then return 3 else return (function() if (string.lower(("Middle")) == string.lower(name)) then return 2 else return 1 end end)() end end)()
        return self:pointerDown() and rawequal(self.pressedButton_pGDInstructionState, code)
end


function GDInstructionState:pressNumber()
        return self.pressNumber_f_pGDInstructionState
end


function GDInstructionState:touchBeganOnSide(left, width)
        for java_i_N79637, id in require("allbinary_java").each(self.touchStarts_pGDInstructionState) do
            if self.pressedPoints_pGDInstructionState:containsKey(id) and rawequal((self.pressedPoints_pGDInstructionState:get(id):getX() < java_idiv(width, 2)), left) then
                return true
            end
        end
        return false
end


function GDInstructionState:pointerDown_j0()
        return not (self.pressedPoints_pGDInstructionState:isEmpty())
end
function GDInstructionState:pointerDown(...)
    local count = select("#", ...)
    if count == 1 then return self:pointerDown_j1(...) end
    if count == 0 then return self:pointerDown_j0(...) end
    error("No method pointerDown takes " .. count .. " arguments")
end
GDInstructionState.pointerDown__jdispatcher = GDInstructionState.pointerDown


function GDInstructionState:randomIndex()
        return self.randomIndex_f_pGDInstructionState
end


-- throws Exception
function GDInstructionState:chooseRandom(layers, visibility)
        local count = 0
        self.randomIndex_f_pGDInstructionState = 0
        for index = 0, layers:size() - 1 do
            do
            local layer = layers:get(index)
            if layer:isDestroyed() or (not rawequal(visibility, 0) and not rawequal((visibility > 0), layer:isVisible())) then
                goto continue_N80055
            end
            count = (((count + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if math.random() * (count + 0.0) < 1.0 then
                self.randomIndex_f_pGDInstructionState = index
            end
            end
            ::continue_N80055::
        end
        return count > 0
end


function GDInstructionState:pressedCenter(objects, horizontal, fallback)
        for index = 0, objects:size() - 1 do
            local layer = objects:get(index)
            if self:pressing(layer) then
                return (function() if horizontal then return layer.gdObject:CenterX() else return layer.gdObject:CenterY() end end)()
            end
        end
        return fallback
end


function GDInstructionState:startingSelectors()
        return self.selectorStart_pGDInstructionState >= 0 and rawequal(self.selectorStart_pGDInstructionState, self.frameIndex_f_pGDInstructionState)
end


function GDInstructionState:updateSelector(layer)
        if self.selectorStart_pGDInstructionState < 0 then
            self.selectorStart_pGDInstructionState = self.frameIndex_f_pGDInstructionState
        end
        layer.selector.chosen = 0
        for index = 0, self.clickEnds_pGDInstructionState:size() - 1 do
            local point = self.clickEnds_pGDInstructionState:get(index)
            if self:inside(layer, self.clickStarts_pGDInstructionState:get(index)) and self:inside(layer, point) then
                layer.selector:click((((point:getX() - layer:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((point:getY() - layer:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
        end
end


function GDInstructionState:pressingAny(objects)
        for i = 0, objects:size() - 1 do
            if self:pressing(objects:get(i)) then
                return true
            end
        end
        return false
end


function GDInstructionState:hasPointerInput()
        return not (self.pressedPoints_pGDInstructionState:isEmpty()) or not (self.clickEnds_pGDInstructionState:isEmpty())
end


-- throws Exception
function GDInstructionState:updateSwitch(layer, initial)
        local value = self.switches_pGDInstructionState:getOrDefault(layer, initial)
        self.previousSwitches_pGDInstructionState:put(layer, value)
        if not (self.switches_pGDInstructionState:containsKey(layer)) then
            self:setSwitch(layer, value)
        end
        if self:clicked(layer) then
            self:setSwitch(layer, not (value))
        end
end


-- throws Exception
function GDInstructionState:setSwitch(layer, checked)
        self.switches_pGDInstructionState:put(layer, checked)
        if layer.gdObject:setAnimation(layer.gdObject:getAnimationFromIndex((function() if checked then return 1 else return 0 end end)())) then
            layer:resetAnimation()
        end
end


function GDInstructionState:checked(layer)
        return self.switches_pGDInstructionState:getOrDefault(layer, false)
end


function GDInstructionState:justSwitched(layer, value)
        return rawequal(self:checked(layer), value) and not rawequal(self.previousSwitches_pGDInstructionState:getOrDefault(layer, false), value)
end


function GDInstructionState:registerTouchStick(player, identifier, layers)
        self.touchSticks_pGDInstructionState:put(require("allbinary_java").to_string(player) .. ":" .. require("allbinary_java").to_string(identifier), layers)
end


function GDInstructionState:touchStick(player, identifier, angle)
        local layers = self.touchSticks_pGDInstructionState:get(require("allbinary_java").to_string(player) .. ":" .. require("allbinary_java").to_string(identifier))
        if rawequal(layers, nil) or rawequal(layers:size(), 0) then
            return 0.0
        end
        for index = 0, layers:size() - 1 do
            local layer = layers:get(index)
            if not rawequal(self:stickPosition(layer), self.idlePoint_pGDInstructionState) then
                return self:joystick(layer, angle)
            end
        end
        return (function() if angle then return self:joystick(layers:get(0), true) else return 0 end end)()
end


function GDInstructionState:stickPosition(layer)
        for java_i_N83818, id in require("allbinary_java").each(self.pressedPoints_pGDInstructionState:keySet()) do
            if self:inside(layer, self.pressedPoints_pGDInstructionState:get(id)) and self.touchPoints_pGDInstructionState:containsKey(id) then
                return self.touchPoints_pGDInstructionState:get(id)
            end
        end
        return self.idlePoint_pGDInstructionState
end


function GDInstructionState:joystick(layer, angle)
        local point = self:stickPosition(layer)
        if rawequal(point, self.idlePoint_pGDInstructionState) then
            return ((function() if angle then return self.stickAngles_pGDInstructionState:getOrDefault(layer, 0.0) else return 0 end end)() + 0.0)
        end
        local x = ((((point:getX() - layer.gdObject:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
        local y = ((((point:getY() - layer.gdObject:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
        local radius = java_fmax(1, (math.min(layer.gdObject.width, layer.gdObject.height) + 0.0) * 0.5)
        if not rawequal(x, 0.0) or not rawequal(y, 0.0) then
            self.stickAngles_pGDInstructionState:put(layer, math.deg(math.atan(y, x)))
        end
        return ((function() if angle then return self.stickAngles_pGDInstructionState:getOrDefault(layer, 0.0) else return java_fmin(1, require("java.lang.Math").hypot(x, y) / radius) end end)() + 0.0)
end


-- throws Exception
function GDInstructionState:activateJoystick(layer, pad)
        if not (self.joystickPads_pGDInstructionState:containsKey(layer)) then
            self.joystickPads_pGDInstructionState:put(layer, pad:create(self, layer:getXP(), layer:getYP(), layer.gdObject.gdLayerName))
        end
        local handle = self.joystickPads_pGDInstructionState:get(layer)
        local radians = math.rad(self:joystick(layer, true))
        local distance = self:joystick(layer, false) * (math.min(layer.gdObject.width, layer.gdObject.height) + 0.0) * 0.5
        local x = (((layer.gdObject:CenterX() - java_idiv(handle.gdObject.width, 2) + (((java_round_l(distance * math.cos(radians))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local y = (((layer.gdObject:CenterY() - java_idiv(handle.gdObject.height, 2) + (((java_round_l(distance * math.sin(radians))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        handle:setPosition(x, y, (((layer:getZP() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        handle:updateGDObject(0)
end


function GDInstructionState:pressingX(layer)
        for java_i_N85825, id in require("allbinary_java").each(self.pressedPoints_pGDInstructionState:keySet()) do
            if self:inside(layer, self.pressedPoints_pGDInstructionState:get(id)) and self.touchPoints_pGDInstructionState:containsKey(id) then
                local point = self.touchPoints_pGDInstructionState:get(id)
                return layer:sliderCoordinate(point:getX(), point:getY(), true)
            end
        end
        return layer:getXP()
end


function GDInstructionState:pressedOutside(layer)
        for java_i_N86172, id in require("allbinary_java").each(self.pressedPoints_pGDInstructionState:keySet()) do
            if self:inside(layer, self.pressedPoints_pGDInstructionState:get(id)) and self.touchPoints_pGDInstructionState:containsKey(id) and not (self:inside(layer, self.touchPoints_pGDInstructionState:get(id))) then
                return true
            end
        end
        return false
end


function GDInstructionState:pressing(layer)
        for java_i_N86454, id in require("allbinary_java").each(self.pressedPoints_pGDInstructionState:keySet()) do
            if self:inside(layer, self.pressedPoints_pGDInstructionState:get(id)) and self:inside(layer, self.touchPoints_pGDInstructionState:get(id)) then
                return true
            end
        end
        return false
end


function GDInstructionState:overPointer(layer, x, y)
        for java_i_N86703, point in require("allbinary_java").each(self.clickEnds_pGDInstructionState) do
            if self:inside(layer, point) then
                return true
            end
        end
        if not (self.clickEnds_pGDInstructionState:isEmpty()) then
            return false
        end
        return self:hovered(layer, x, y)
end


function GDInstructionState:hovered(layer, x, y)
        if not (self:layerVisible(layer.gdObject.gdLayerName)) then
            return false
        end
        for java_i_N87044, point in require("allbinary_java").each(self.touchPoints_pGDInstructionState:values()) do
            if self:inside(layer, point) then
                return true
            end
        end
        if layer:hasPathOrigin() then
            return layer:pathContains(x, y)
        end
        return RectangleCollisionUtil.getInstance():isInside(layer:getXP(), layer:hitTop(), layer:getX2(), layer:hitBottom(), x, y)
end


-- throws Exception
function GDInstructionState:clickedIndex(layers)
        for i = 0, layers:size() - 1 do
            local layer = layers:get(i)
            if not (layer:isDestroyed()) and self:clicked(layer) then
                return i
            end
        end
        return -(1)
end


function GDInstructionState:updateInputFocus(layer)
        if not (self.clickEnds_pGDInstructionState:isEmpty()) then
            local last = self.clickEnds_pGDInstructionState:size() - 1
            local focused = layer:isVisible() and layer.sceneLayerVisible and self:inside(layer, self.clickStarts_pGDInstructionState:get(last)) and self:inside(layer, self.clickEnds_pGDInstructionState:get(last))
            GDTextInputFocus.getInstance():click(layer, focused)
            if focused then
                GDTextInputFocus.getInstance():press(layer, self.clickEnds_pGDInstructionState:get(last):getX() - layer:getXP())
            end
        end
end


function GDInstructionState.insideChoice(layer, point, bounds, start)
        local x = ((((point:getX() - layer:getXP()) * bounds[1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local y = ((((point:getY() - layer:getYP()) * bounds[2]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local width = layer.gdObject.width
        local height = layer.gdObject.height
        return x >= (((bounds[start + 1] * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and x < ((((bounds[start + 1] + bounds[start + 2 + 1]) * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and y >= (((bounds[start + 1 + 1] * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and y < ((((bounds[start + 1 + 1] + bounds[start + 3 + 1]) * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDInstructionState:dialogCoordinate(layer, horizontal)
        if self.clickEnds_pGDInstructionState:isEmpty() then
            return -(1)
        end
        local index = self.clickEnds_pGDInstructionState:size() - 1
        local start = self.clickStarts_pGDInstructionState:get(index)
        if start:getX() < layer:getXP() or start:getX() >= layer:getX2() or start:getY() < layer:getYP() or start:getY() >= layer:getY2() then
            return -(1)
        end
        local end_ = self.clickEnds_pGDInstructionState:get(index)
        return (function() if horizontal then return (((end_:getX() - layer:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return (((end_:getY() - layer:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
end


function GDInstructionState:titleHit(layer, bounds)
        if not (self:layerVisible(layer.gdObject.gdLayerName)) then
            return -(1)
        end
        for i = 0, self.clickEnds_pGDInstructionState:size() - 1 do
            do
                local start = 2
                while (((start + 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < (bounds.n or #bounds) do
                if GDInstructionState.insideChoice(layer, self.clickStarts_pGDInstructionState:get(i), bounds, start) and GDInstructionState.insideChoice(layer, self.clickEnds_pGDInstructionState:get(i), bounds, start) then
                    return java_idiv(((((start - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 4)
                end
                start = (((start + (4)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            end
        end
        return -(1)
end


function GDInstructionState:choiceClicked(layer, bounds)
        if not (self:layerVisible(layer.gdObject.gdLayerName)) then
            return false
        end
        for i = 0, self.clickEnds_pGDInstructionState:size() - 1 do
            do
                local start = 2
                while (((start + 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < (bounds.n or #bounds) do
                if GDInstructionState.insideChoice(layer, self.clickStarts_pGDInstructionState:get(i), bounds, start) and GDInstructionState.insideChoice(layer, self.clickEnds_pGDInstructionState:get(i), bounds, start) then
                    return true
                end
                start = (((start + (4)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            end
        end
        return false
end


function GDInstructionState:hasDialogueClick()
        return not (self.clickEnds_pGDInstructionState:isEmpty())
end


function GDInstructionState:clicked(layer)
        for i = 0, self.clickEnds_pGDInstructionState:size() - 1 do
            if self:inside(layer, self.clickStarts_pGDInstructionState:get(i)) and self:inside(layer, self.clickEnds_pGDInstructionState:get(i)) then
                self.clickedObject = layer.gdObject.name_f
                return true
            end
        end
        return false
end


function GDInstructionState:groupCoordinate(layer, pixel, horizontal)
        local name = layer.gdObject.gdLayerName
        if not (self.groupCamera_pGDInstructionState) or not (self.followedViews_pGDInstructionState:containsKey(name)) then
            return pixel
        end
        local util = GDUtil.getInstance()
        local center = java_idiv(((function() if horizontal then return util:SceneWindowWidth() else return util:SceneWindowHeight() end end)()), 2)
        return (((self:projectedOrigin(name, horizontal) + center + (((java_round_l((((((pixel - center) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) / self:cameraZoom(name))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


-- throws Exception
function GDInstructionState:overNamedObjects(scene, game, name, point)
        local members = ArrayList.new()
        self.variables:collect(scene, name, members)
        if members:isEmpty() then
            self.variables:collect(game, name, members)
        end
        for java_i_N94461, item in require("allbinary_java").each(members) do
            do
            if item:isDestroyed() or not (item:isVisible()) or not (self:layerVisible(item.gdObject.gdLayerName)) then
                goto continue_N94461
            end
            local x = self:groupCoordinate(item, point:getX(), true)
            local y = self:groupCoordinate(item, point:getY(), false)
            if not rawequal(item.viewControl, GDViewControl.EMPTY) then
                if item.viewControl:contains((((x - item:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y - item:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) then
                    return true
                end
            elseif x >= item:getXP() and x < item:getX2() and y >= item:getYP() and y < item:getY2() then
                return true
            end
            end
            ::continue_N94461::
        end
        return false
end


function GDInstructionState:usesGroupCamera(layer)
        return self.groupCamera_pGDInstructionState and self.followedViews_pGDInstructionState:containsKey(layer)
end


function GDInstructionState:dragCancelled(layer)
        return self.cancelledDrags_pGDInstructionState:contains(layer)
end


-- throws Exception
function GDInstructionState:cancelDrag(layer, duration, easing)
        local origin = self.dragOrigins_pGDInstructionState:get(layer)
        if rawequal(origin, nil) or not rawequal(origin.anyType, layer.gdObject) or layer:isDestroyed() or self:dragging(layer, origin.behavior) or self.dragReturns_pGDInstructionState:containsKey(layer) then
            return
        end
        self.tweens:startPosition(layer, GDInstructionState.RETURN_TWEEN, origin.x, origin.y, easing, self:sceneTime(), math.max(0, duration), false)
        self:enableBehavior(layer, origin.behavior, false)
        self.dragReturns_pGDInstructionState:put(layer, origin)
        self.dragOrigins_pGDInstructionState:remove(layer)
end


-- throws Exception
function GDInstructionState:finishDragReturns()
        if self.dragReturns_pGDInstructionState:isEmpty() then
            return
        end
        local layers = self.dragReturns_pGDInstructionState:keySet():iterator()
        while layers:hasNext() do
            local layer = layers:next()
            local origin = self.dragReturns_pGDInstructionState:get(layer)
            if layer:isDestroyed() or not rawequal(layer.gdObject, origin.anyType) then
                layers:remove()
            elseif self.tweens:finished(layer, GDInstructionState.RETURN_TWEEN) then
                self:enableBehavior(layer, origin.behavior, true)
                self.cancelledDrags_pGDInstructionState:add(layer)
                layers:remove()
            end
        end
end


function GDInstructionState:dragging(layer, behavior)
        for java_i_N97628, drag in require("allbinary_java").each(self.drags_pGDInstructionState:values()) do
            if rawequal(drag.layer, layer) and (behavior == drag.behavior) then
                return true
            end
        end
        return false
end


function GDInstructionState:dropped(layer)
        return self.dropped_f_pGDInstructionState:contains(layer)
end


-- throws Exception
function GDInstructionState:beginDrag(id, candidates, behavior, originX, originY)
        originX = originX + 0.0
        originY = originY + 0.0
        if not (self.pressedPoints_pGDInstructionState:containsKey(id)) then
            return
        end
        local point = self.pressedPoints_pGDInstructionState:get(id)
        local selected = self:pickAt(candidates, (((point:getX() + (((java_round_l(originX)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((point:getY() + (((java_round_l(originY)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        if selected < 0 then
            return
        end
        local layer = candidates:get(selected)
        if not (self:enabled(layer, behavior)) or not (layer:isVisible()) then
            return
        end
        if self.drags_pGDInstructionState:containsKey(id) and self.drags_pGDInstructionState:get(id).layer:getZP() > layer:getZP() then
            return
        end
        for java_i_N98506, active in require("allbinary_java").each(self.drags_pGDInstructionState:values()) do
            if rawequal(active.layer, layer) then
                return
            end
        end
        self.dragOrigins_pGDInstructionState:put(layer, DragOrigin.new(layer, behavior))
        self.drags_pGDInstructionState:put(id, Drag.new(layer, behavior, self:groupCoordinate(layer, point:getX(), true), self:groupCoordinate(layer, point:getY(), false)))
end


-- throws Exception
function GDInstructionState:startTouch(id, point)
        self.relativePointer:pressed(id, point)
        self.drags_pGDInstructionState:remove(id)
        self.pressedButton_pGDInstructionState = GDPointer.getInstance():latestButton()
        if rawequal(self.pressedButton_pGDInstructionState, 1) then
            self:controlInput(id, point, true, false)
        end
        self.pressNumber_f_pGDInstructionState = self.pressNumber_f_pGDInstructionState + (1)
        self.touchStarted = true
        if rawequal(self.pressedButton_pGDInstructionState, 1) then
            self.swipe:begin(id, point, self.sceneMillis_pGDInstructionState)
            self.objectSwipe:begin(id, point, self.sceneMillis_pGDInstructionState)
        end
        self.touchStarts_pGDInstructionState:add(id)
        self.pressedPoints_pGDInstructionState:put(id, point)
        self.touchPoints_pGDInstructionState:put(id, point)
end


-- throws Exception
function GDInstructionState:moveTouch(id, point, ended)
        self:controlInput(id, point, false, ended)
        self.swipe:move(id, point, ended, self.sceneMillis_pGDInstructionState, self.frameIndex_f_pGDInstructionState)
        self.objectSwipe:move(id, point, ended, self.sceneMillis_pGDInstructionState, self.frameIndex_f_pGDInstructionState)
        if self.drags_pGDInstructionState:containsKey(id) then
            local drag = self.drags_pGDInstructionState:get(id)
            if not (drag.layer:isDestroyed()) and self:enabled(drag.layer, drag.behavior) then
                local previous = self.touchPoints_pGDInstructionState:getOrDefault(id, point)
                if not (ended) or not rawequal(previous:getX(), point:getX()) or not rawequal(previous:getY(), point:getY()) then
                    drag.layer:setPosition((((self:groupCoordinate(drag.layer, point:getX(), true) - drag.offsetX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self:groupCoordinate(drag.layer, point:getY(), false) - drag.offsetY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), drag.layer:getZP())
                    drag.layer:updateGDObject(0)
                end
                if ended then
                    self.dropped_f_pGDInstructionState:add(drag.layer)
                end
            else
                self.drags_pGDInstructionState:remove(id)
            end
            if ended then
                self.drags_pGDInstructionState:remove(id)
            end
        end
        self.relativePointer:moved(id, point, ended)
        if ended then
            self.touchEnds_pGDInstructionState:add(id)
            if self.pressedPoints_pGDInstructionState:containsKey(id) then
                self.clickStarts_pGDInstructionState:add(self.pressedPoints_pGDInstructionState:remove(id))
                self.clickEnds_pGDInstructionState:add(point)
            end
            self.touchPoints_pGDInstructionState:remove(id)
        elseif self.touchPoints_pGDInstructionState:containsKey(id) then
            self.touchPoints_pGDInstructionState:put(id, point)
        end
end


-- throws Exception
function GDInstructionState:updateButton(layer, type, asset, idle, focused, pressed, easeIn, easeOut, fadeIn, fadeOut, thickness, outline, x, y)
        if not (layer.sceneLayerVisible) or layer:isDestroyed() then
            return
        end
        if not rawequal(layer.bitmapText, GDBitmapText.EMPTY) and layer.bitmapText:width() > 0 and layer.bitmapText:height() > 0 and (not rawequal(layer.gdObject.width, layer.bitmapText:width()) or not rawequal(layer.gdObject.height, layer.bitmapText:height()) or not rawequal(layer:getWidth(), layer.bitmapText:width()) or not rawequal(layer:getHeight(), layer.bitmapText:height())) then
            layer:setTextGeometry(layer.bitmapText:width(), layer.bitmapText:height())
        end
        local down = self:pressing(layer)
        local over = not (self:pressedOutside(layer)) and self:hovered(layer, x, y)
        local active = down or over
        if not rawequal(layer.bitmapText, GDBitmapText.EMPTY) then
            local effect = (function() if down then return pressed else return (function() if over then return focused else return idle end end)() end end)()
            if ("ButtonObjectEffects" == "" or string.sub(type, -#"ButtonObjectEffects") == "ButtonObjectEffects") then
                layer.bitmapText:buttonOutline((function() if (#effect == 0) then return 0 else return thickness end end)(), outline)
            elseif ("ButtonColorTintTween" == "" or string.sub(type, -#"ButtonColorTintTween") == "ButtonColorTintTween") and not ((#effect == 0)) then
                layer.bitmapText:setTint(GDRichText.rgb(effect))
            end
            return
        end
        if rawequal(layer.buttonEffect, GDButtonEffect.EMPTY) then
            layer.buttonEffect = GDButtonEffect.new(type, asset, thickness, outline)
        end
        layer.buttonEffect:update(layer, (function() if down then return "Pressed" else return (function() if over then return "Focused" else return "Idle" end end)() end end)(), (function() if down then return pressed else return (function() if over then return focused else return idle end end)() end end)(), self:sceneTime(), (function() if active then return easeIn else return easeOut end end)(), (function() if active then return fadeIn else return fadeOut end end)())
end


function GDInstructionState:spawner(layer)
        if not (self.spawners_pGDInstructionState:containsKey(layer)) then
            self.spawners_pGDInstructionState:put(layer, GDObjectSpawner.new())
        end
        return self.spawners_pGDInstructionState:get(layer)
end


-- throws Exception
function GDInstructionState:stepLinkedPaths(layers, behavior, elapsed, acceleration, maximum, rotate, rotationSpeed, offset)
        acceleration = acceleration + 0.0
        maximum = maximum + 0.0
        rotationSpeed = rotationSpeed + 0.0
        offset = offset + 0.0
        do
            local i = 0
            while i < layers:size() do
            local actor = layers:get(i)
            if actor:isDestroyed() then
                self.linkMotion:remove(actor)
            elseif self.linkMotion:containsKey(actor) and self:enabled(actor, behavior) then
                self.linkMotion:get(actor):step(actor, self:layerDelta(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset)
            end
            i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
end


-- throws Exception
function GDInstructionState:stepTurrets(layers, name, elapsed)
        for i = 0, layers:size() - 1 do
            local layer = layers:get(i)
            if not (layer:isDestroyed()) and self:enabled(layer, name) then
                layer.gdObject:turret(name):step(layer, self:layerDelta(layer.gdObject.gdLayerName, elapsed))
            end
        end
end


-- throws Exception
function GDInstructionState:updateAbilities(layer)
        layer.abilities:begin(self:sceneTime())
        if layer:isDestroyed() or not (layer.sceneLayerVisible) or not (layer:isVisible()) then
            return
        end
        if layer.abilities:keys() then
            for index = 0, layer.abilities:count() - 1 do
                local key = layer.abilities:key(index)
                if not ((#key == 0)) then
                    layer.abilities:input(index, self:held(key), self:justPressed(key))
                end
            end
        end
        for index = 0, self.clickStarts_pGDInstructionState:size() - 1 do
            local down = self.clickStarts_pGDInstructionState:get(index)
            local up = self.clickEnds_pGDInstructionState:get(index)
            layer.abilities:click((((down:getX() - layer:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((down:getY() - layer:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((up:getX() - layer:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((up:getY() - layer:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end
end


-- throws Exception
function GDInstructionState:updateScroll(layer)
        if not (layer.sceneLayerVisible) or layer:isDestroyed() then
            layer.scrollView:end_()
            return
        end
        local x = layer:getXP()
        local y = layer:getYP()
        for java_i_N105111, id in require("allbinary_java").each(self.pressedPoints_pGDInstructionState:keySet()) do
            local start = self.pressedPoints_pGDInstructionState:get(id)
            if self.touchPoints_pGDInstructionState:containsKey(id) then
                layer.scrollView:drag(id, (((start:getX() - x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((start:getY() - y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.touchPoints_pGDInstructionState:get(id):getY() - y, false)
            end
        end
        for i = 0, self.clickStarts_pGDInstructionState:size() - 1 do
            local start = self.clickStarts_pGDInstructionState:get(i)
            layer.scrollView:drag(0, (((start:getX() - x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((start:getY() - y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.clickEnds_pGDInstructionState:get(i):getY() - y, true)
        end
        if self.pressedPoints_pGDInstructionState:isEmpty() then
            layer.scrollView:end_()
        end
end


function GDInstructionState:pinching()
        return rawequal(self.touchPoints_pGDInstructionState:size(), 2)
end


function GDInstructionState:pinchCenter(horizontal, layer)
        if not (self:pinching()) then
            return 0.0
        end
        local sum = 0.0
        for java_i_N105962, point in require("allbinary_java").each(self.touchPoints_pGDInstructionState:values()) do
            sum = sum + ((function() if horizontal then return point:getX() else return point:getY() end end)())
        end
        return sum / 2.0 + (((function() if horizontal then return self:cameraLeft(layer) else return self:cameraTop(layer) end end)()) + 0.0)
end


function GDInstructionState:startedTouches()
        return self.touchStarts_pGDInstructionState:size()
end


function GDInstructionState:hasPointer(id)
        return self.touchPoints_pGDInstructionState:containsKey(id)
end


function GDInstructionState:startedId(index)
        if index < 0 or index >= self.touchStarts_pGDInstructionState:size() then
            return -(1)
        end
        return self.touchStarts_pGDInstructionState:get(index)
end


function GDInstructionState:hasTouchEnded()
        return not (self.touchEnds_pGDInstructionState:isEmpty())
end


function GDInstructionState:ended(id)
        return self.touchEnds_pGDInstructionState:contains(id)
end


function GDInstructionState:touchCoordinate(id, horizontal)
        if not (self.touchPoints_pGDInstructionState:containsKey(id)) then
            return 0
        end
        local point = self.touchPoints_pGDInstructionState:get(id)
        return (function() if horizontal then return point:getX() else return point:getY() end end)()
end


function GDInstructionState:draggingControl(layer)
        return self.controlPointers_pGDInstructionState:containsValue(layer)
end


function GDInstructionState:hasViewControl(layer)
        return self.viewControls_pGDInstructionState:contains(layer)
end


function GDInstructionState:addViewControl(layer)
        if not (self.viewControls_pGDInstructionState:contains(layer)) then
            self.viewControls_pGDInstructionState:add(layer)
        end
end


-- throws Exception
function GDInstructionState:controlInput(id, point, press, ended)
        if press then
            self.controlPointers_pGDInstructionState:remove(id)
            for java_i_N107494, control in require("allbinary_java").each(self.viewControls_pGDInstructionState) do
                if control:isVisible() and not (control:isDestroyed()) and self:layerVisible(control.gdObject.gdLayerName) and control.viewControl:contains((((point:getX() - control:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((point:getY() - control:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) then
                    self.controlPointers_pGDInstructionState:put(id, control)
                    break
                end
            end
        end
        if self.controlPointers_pGDInstructionState:containsKey(id) then
            local control = self.controlPointers_pGDInstructionState:get(id)
            control.viewControl:input((((point:getX() - control:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), press)
            self.sliderValues:put(control, control.viewControl:value())
            if ended then
                self.controlPointers_pGDInstructionState:remove(id)
            end
        end
end


function GDInstructionState:addStrokeSurface(layer, width, height, background, color)
        if width <= 0 or height <= 0 then
            return
        end
        layer.strokeSurface = GDStrokeSurface.new(width, height)
        layer.strokeSurface:setColor(color)
        self.strokeBackground_pGDInstructionState = (0xff000000 - 0x100000000) | background
        if not (self.strokeLayers_pGDInstructionState:contains(layer)) then
            self.strokeLayers_pGDInstructionState:add(layer)
        end
end


-- throws Exception
function GDInstructionState:renderStroke(source, target)
        if rawequal(source.strokeSurface:width(), 0) or rawequal(source, target) then
            return false
        end
        local copy = source.strokeSurface:snapshot()
        target.strokeSurface = copy
        target.gdObject:setX((((source:getXP() + source.strokeSurface:left()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        target.gdObject:setY((((source:getYP() + source.strokeSurface:top()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        target.gdObject:updateSize(copy:width(), copy:height())
        target:updateSize()
        target:updatePosition()
        self.strokeLayers_pGDInstructionState:remove(target)
        self.strokeLayers_pGDInstructionState:add(target)
        return true
end


function GDInstructionState:forgetStroke(layer)
        if not rawequal(layer.strokeSurface, GDStrokeSurface.EMPTY) then
            self.strokeLayers_pGDInstructionState:remove(layer)
        end
end


-- throws Exception
function GDInstructionState:strokePixel(x, y)
        local color = self.strokeBackground_pGDInstructionState
        local depth = require("java.lang.Integer").MIN_VALUE
        for i = self.strokeLayers_pGDInstructionState:size() - 1, 0, -1 do
            do
            local layer = self.strokeLayers_pGDInstructionState:get(i)
            if layer:isDestroyed() or rawequal(layer.strokeSurface, GDStrokeSurface.EMPTY) then
                self.strokeLayers_pGDInstructionState:remove(i)
                goto continue_N109578
            end
            if not (layer:isVisible()) or not (self:layerVisible(layer.gdObject.gdLayerName)) or layer:getZP() <= depth then
                goto continue_N109578
            end
            local sample = layer.strokeSurface:pixel((((x - layer:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y - layer:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            if not rawequal(((((sample) & 0xFFFFFFFF) >> ((24) & 31))), 0) then
                color = sample
                depth = layer:getZP()
            end
            end
            ::continue_N109578::
        end
        return color
end


-- throws Exception
function GDInstructionState:channel_j3(function_, x, y)
        if not (self.strokeLayers_pGDInstructionState:isEmpty()) then
            local component = (function() if ("Alpha" == "" or string.sub(function_, -#"Alpha") == "Alpha") then return 24 else return (function() if ("Red" == "" or string.sub(function_, -#"Red") == "Red") then return 16 else return (function() if ("Green" == "" or string.sub(function_, -#"Green") == "Green") then return 8 else return 0 end end)() end end)() end end)()
            return (((((self:strokePixel(x, y)) & 0xFFFFFFFF) >> ((component) & 31) ~ 0x80000000) - 0x80000000)) & 255
        end
        if self.displayImageUnavailable_pGDInstructionState then
            return 0
        end
        if not (self.sampled_pGDInstructionState) or not rawequal(self.sampledX_pGDInstructionState, x) or not rawequal(self.sampledY_pGDInstructionState, y) then
            local frame = nil
            local try_ok, try_error, try_value = pcall(function()
                local device = require("java.lang.ClassLoader").forName("org.microemu.device.DeviceFactory"):getMethod("getDevice"):invoke(nil)
                local display = require("allbinary_java").get_class(device):getMethod("getDeviceDisplay"):invoke(device)
                frame = require("allbinary_java").get_class(display):getMethod("getDisplayImage"):invoke(display)
            end)
            if not try_ok then
                try_error = require("allbinary_java").throwable(try_error)
                if require("allbinary_java").catches(try_error, "ClassNotFoundException") then
                    try_ok = true
                    local unavailable = try_error
                self.displayImageUnavailable_pGDInstructionState = true
                return 0
                elseif require("allbinary_java").catches(try_error, "NoSuchMethodException") then
                    try_ok = true
                    local unavailable = try_error
                self.displayImageUnavailable_pGDInstructionState = true
                return 0
                end
            end
            if not try_ok then error(try_error, 0) end
            local image = require("allbinary_java").get_class(frame):getField("image"):get(frame)
            local data = require("allbinary_java").get_class(image):getMethod("getImageData"):invoke(image)
            local type = require("allbinary_java").get_class(data)
            if x < 0 or y < 0 or x >= type:getField("width"):getInt(data) or y >= type:getField("height"):getInt(data) then
                return 0
            end
            local pixel = type:getMethod("getPixel", require("java.lang.Integer").TYPE, require("java.lang.Integer").TYPE):invoke(data, x, y)
            local palette = type:getField("palette"):get(data)
            local rgb = require("allbinary_java").get_class(palette):getMethod("getRGB", require("java.lang.Integer").TYPE):invoke(palette, pixel)
            local alpha = type:getMethod("getAlpha", require("java.lang.Integer").TYPE, require("java.lang.Integer").TYPE):invoke(data, x, y)
            self.sampledColor_pGDInstructionState = ((((((alpha) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | (require("allbinary_java").get_class(rgb):getField("red"):getInt(rgb) << 16) | (require("allbinary_java").get_class(rgb):getField("green"):getInt(rgb) << 8) | require("allbinary_java").get_class(rgb):getField("blue"):getInt(rgb)
            self.sampledX_pGDInstructionState = x
            self.sampledY_pGDInstructionState = y
            self.sampled_pGDInstructionState = true
        end
        local shift = (function() if ("Alpha" == "" or string.sub(function_, -#"Alpha") == "Alpha") then return 24 else return (function() if ("Red" == "" or string.sub(function_, -#"Red") == "Red") then return 16 else return (function() if ("Green" == "" or string.sub(function_, -#"Green") == "Green") then return 8 else return 0 end end)() end end)() end end)()
        return (((((self.sampledColor_pGDInstructionState) & 0xFFFFFFFF) >> ((shift) & 31) ~ 0x80000000) - 0x80000000)) & 255
end


function GDInstructionState:addFieldPath(layer, width, height, minimumLength)
        width = width + 0.0
        height = height + 0.0
        minimumLength = minimumLength + 0.0
        self.fieldPaths:put(layer, GDFieldPath.new(width, height, minimumLength))
end


function GDInstructionState:noise2d(generator, x, y)
        x = x + 0.0
        y = y + 0.0
        local frequency = (self.noiseFrequencies:getOrDefault(generator, 1.0) + 0.0)
        local persistence = (self.noisePersistence:getOrDefault(generator, 0.5) + 0.0)
        local lacunarity = (self.noiseLacunarity:getOrDefault(generator, 2.0) + 0.0)
        local octaves = self.noiseOctaves:getOrDefault(generator, 1)
        local amplitude = 1.0
        local weights = 0.0
        local total = 0.0
        for i = 0, octaves - 1 do
            total = total + (amplitude * self.noise:value(x * frequency, y * frequency))
            weights = weights + (math.abs(amplitude))
            amplitude = amplitude * (persistence)
            frequency = frequency * (lacunarity)
        end
        return (function() if rawequal(weights, 0.0) then return 0 else return total / weights end end)()
end


function GDInstructionState:setViewRay(x, y, z, dx, dy, dz)
        x = x + 0.0
        y = y + 0.0
        z = z + 0.0
        dx = dx + 0.0
        dy = dy + 0.0
        dz = dz + 0.0
        local length = math.sqrt(dx * dx + dy * dy + dz * dz)
        if not (length > 0.0) or not (require("java.lang.Double").isFinite(length)) then
            error(require("java.lang.IllegalArgumentException").new("Invalid view direction"), 0)
        end
        self.rayX = x
        self.rayY = y
        self.rayZ = z
        self.rayDX = dx / length
        self.rayDY = dy / length
        self.rayDZ = dz / length
        self.hasViewRay = true
end


function GDInstructionState:listenForOrientation(enabled)
        self.orientationListening_pGDInstructionState = enabled
        if not (enabled) then
            self.orientationAvailable_pGDInstructionState = false
            self.orientationFromDevice_pGDInstructionState = false
            self.alpha_pGDInstructionState = 0.0
            self.beta_pGDInstructionState = 0.0
            self.gamma_pGDInstructionState = 0.0
        end
end


function GDInstructionState:orientationActive()
        return self.orientationListening_pGDInstructionState and self.orientationAvailable_pGDInstructionState
end


function GDInstructionState:orientationSample(heading, pitch, roll)
        heading = heading + 0.0
        pitch = pitch + 0.0
        roll = roll + 0.0
        if not (self.orientationListening_pGDInstructionState) or not (require("java.lang.Double").isFinite(heading)) or not (require("java.lang.Double").isFinite(pitch)) or not (require("java.lang.Double").isFinite(roll)) then
            return
        end
        self.orientationFromDevice_pGDInstructionState = true
        self.alpha_pGDInstructionState = java_fmod(((java_fmod(heading, 360.0)) + 360.0), 360.0)
        self.beta_pGDInstructionState = pitch
        self.gamma_pGDInstructionState = roll
        self.orientationAvailable_pGDInstructionState = true
end


function GDInstructionState:keyboardOrientation(elapsed)
        if not (self.orientationListening_pGDInstructionState) or self.orientationFromDevice_pGDInstructionState then
            return
        end
        local spin = ((function() if self:held("E") then return 1 else return 0 end end)()) - ((function() if self:held("Q") then return 1 else return 0 end end)())
        local roll = ((function() if self:held("Right") then return 1 else return 0 end end)()) - ((function() if self:held("Left") then return 1 else return 0 end end)())
        local pitch = ((function() if self:held("Down") then return 1 else return 0 end end)()) - ((function() if self:held("Up") then return 1 else return 0 end end)())
        if not rawequal(spin, 0) or not rawequal(roll, 0) or not rawequal(pitch, 0) then
            self.orientationAvailable_pGDInstructionState = true
        end
        self.alpha_pGDInstructionState = java_fmod((self.alpha_pGDInstructionState + 360.0 + (spin * math.min(100, elapsed) + 0.0) * 0.12), 360.0)
        self.beta_pGDInstructionState = (20 * pitch + 0.0)
        self.gamma_pGDInstructionState = (20 * roll + 0.0)
end


function GDInstructionState:orientationAlpha()
        return self.alpha_pGDInstructionState
end


function GDInstructionState:orientationBeta()
        return self.beta_pGDInstructionState
end


function GDInstructionState:orientationGamma()
        return self.gamma_pGDInstructionState
end


function GDInstructionState:objectTimer(layer, name)
        if not (self.objectTimers_pGDInstructionState:containsKey(layer.gdObject)) then
            self.objectTimers_pGDInstructionState:put(layer.gdObject, HashMap.new())
        end
        local clocks = self.objectTimers_pGDInstructionState:get(layer.gdObject)
        if not (clocks:containsKey(name)) then
            clocks:put(name, ObjectTimer.new(self.sceneMillis_pGDInstructionState))
        end
        return clocks:get(name)
end


function GDInstructionState:resetObjectTimer(layer, name)
        local clock = self:objectTimer(layer, name)
        clock.start = self.sceneMillis_pGDInstructionState
        if clock.pausedAt >= 0 then
            clock.pausedAt = clock.start
        end
end


function GDInstructionState:pauseObjectTimer(layer, name, paused)
        local clock = self:objectTimer(layer, name)
        if paused and clock.pausedAt < 0 then
            clock.pausedAt = self.sceneMillis_pGDInstructionState
        elseif not (paused) and clock.pausedAt >= 0 then
            clock.start = clock.start + (self.sceneMillis_pGDInstructionState - clock.pausedAt)
            clock.pausedAt = -(1)
        end
end


function GDInstructionState:hasObjectTimer(layer, name)
        return self.objectTimers_pGDInstructionState:containsKey(layer.gdObject) and self.objectTimers_pGDInstructionState:get(layer.gdObject):containsKey(name)
end


function GDInstructionState:objectTimerPaused(layer, name)
        return self:hasObjectTimer(layer, name) and self.objectTimers_pGDInstructionState:get(layer.gdObject):get(name).pausedAt >= 0
end


function GDInstructionState:objectTimerReached(layer, name, seconds)
        seconds = seconds + 0.0
        if not (self:hasObjectTimer(layer, name)) then
            self:resetObjectTimer(layer, name)
            return false
        end
        return self:objectSeconds(layer, name) >= seconds
end


function GDInstructionState:readObjectTimer(layer, name)
        return (function() if self:hasObjectTimer(layer, name) then return self:objectSeconds(layer, name) else return 0 end end)()
end


function GDInstructionState:removeObjectTimer(layer, name)
        if self.objectTimers_pGDInstructionState:containsKey(layer.gdObject) then
            self.objectTimers_pGDInstructionState:get(layer.gdObject):remove(name)
        end
end


function GDInstructionState:objectSeconds(layer, name)
        return (self:objectTimer(layer, name):elapsed(self.sceneMillis_pGDInstructionState) + 0.0) * 0.001
end


function GDInstructionState:sceneTime()
        return self.sceneMillis_pGDInstructionState
end


function GDInstructionState:cursorMoving(x, y)
        if not rawequal(self.cursorSampleFrame_pGDInstructionState, self.frameIndex_f_pGDInstructionState) then
            self.cursorSampleFrame_pGDInstructionState = self.frameIndex_f_pGDInstructionState
            self.movedCursor_pGDInstructionState = not rawequal(self.cursorX_pGDInstructionState, x) or not rawequal(self.cursorY_pGDInstructionState, y)
            self.cursorX_pGDInstructionState = x
            self.cursorY_pGDInstructionState = y
            if self.movedCursor_pGDInstructionState then
                self.lastCursorMotion_pGDInstructionState = self.sceneMillis_pGDInstructionState
            end
        end
        return self.movedCursor_pGDInstructionState
end


function GDInstructionState:cursorStill(x, y, seconds)
        seconds = seconds + 0.0
        return not (self:cursorMoving(x, y)) and (self.sceneMillis_pGDInstructionState - self.lastCursorMotion_pGDInstructionState + 0.0) >= seconds * 1000.0
end


function GDInstructionState:afterSeconds_j2_1(seconds, action)
        seconds = seconds + 0.0
        self.deferred_pGDInstructionState:add(DeferredCall.new(self.sceneMillis_pGDInstructionState + math.max(0, java_round_l(seconds * 1000.0)), action))
end


function GDInstructionState:afterSeconds_j2_2(seconds, action)
        seconds = seconds + 0.0
        self:afterSeconds(seconds, (function()
            local o = require("java.lang.Runnable").new and require("java.lang.Runnable").new() or setmetatable({}, {__index = require("java.lang.Runnable")})
            

            function o:run()
                local try_ok, try_error, try_value = pcall(function()
                    action:process()
                end)
                if not try_ok then
                    try_error = require("allbinary_java").throwable(try_error)
                    if require("allbinary_java").catches(try_error, "Exception") then
                        try_ok = true
                        local failure = try_error
                    error(require("java.lang.IllegalStateException").new(failure), 0)
                    end
                end
                if not try_ok then error(try_error, 0) end
            end
            java_overload(o, "run", 0, nil, "")
            return o
        end)())
end
function GDInstructionState:afterSeconds(...)
    local count = select("#", ...)
    if count == 2 then return self:afterSeconds_j2(...) end
    error("No method afterSeconds takes " .. count .. " arguments")
end
GDInstructionState.afterSeconds__jdispatcher = GDInstructionState.afterSeconds
function GDInstructionState:afterSeconds_j2(...)
    local java_a1, java_a2 = ...
    if true and type(java_a1) == "number" and (java_a2 == nil or java_is(java_a2, "Runnable")) then return GDInstructionState.afterSeconds_j2_1(self, ...) end
    return GDInstructionState.afterSeconds_j2_2(self, ...)
end


function GDInstructionState:resumeDueCalls()
        local ready = nil
        do -- synchronized
            if (self) == nil then error(require("java.lang.NullPointerException").new(), 0) end
            if self.deferred_pGDInstructionState:isEmpty() then
                return
            end
            ready = ArrayList.new()
            do
                local i = 0
                while i < self.deferred_pGDInstructionState:size() do
                if self.deferred_pGDInstructionState:get(i).due <= self.sceneMillis_pGDInstructionState then
                    ready:add(self.deferred_pGDInstructionState:remove(i))
                else
                    i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
                end
            end
        end
        for java_i_N120806, call in require("allbinary_java").each(ready) do
            call.action:run()
        end
end


function GDInstructionState:removeTimer(timer)
        self.timerStarts_pGDInstructionState:remove(timer)
        self.pausedTimers_pGDInstructionState:remove(timer)
end


function GDInstructionState:timerPaused(timer)
        return self.pausedTimers_pGDInstructionState:containsKey(timer)
end


function GDInstructionState:pauseTimer(timer, paused)
        if paused then
            self.pausedTimers_pGDInstructionState:putIfAbsent(timer, self.sceneMillis_pGDInstructionState)
        elseif self.pausedTimers_pGDInstructionState:containsKey(timer) then
            local duration = self.sceneMillis_pGDInstructionState - self.pausedTimers_pGDInstructionState:remove(timer)
            self.timerStarts_pGDInstructionState:put(timer, self.timerStarts_pGDInstructionState:getOrDefault(timer, 0) + duration)
        end
end


function GDInstructionState:resetTimer(timer)
        self.pausedTimers_pGDInstructionState:remove(timer)
        self.timerStarts_pGDInstructionState:put(timer, self.sceneMillis_pGDInstructionState)
end


function GDInstructionState:repeatEvery(timer, interval)
        interval = interval + 0.0
        self.timerStarts_pGDInstructionState:putIfAbsent(timer, self.sceneMillis_pGDInstructionState)
        if self:timerSeconds(timer) < interval then
            return false
        end
        self:resetTimer(timer)
        return true
end


function GDInstructionState:timerSeconds(timer)
        return ((self.pausedTimers_pGDInstructionState:getOrDefault(timer, self.sceneMillis_pGDInstructionState) - self.timerStarts_pGDInstructionState:getOrDefault(timer, 0)) * 0.001 + 0.0)
end


function GDInstructionState:recordFrame(now)
        if not (self.frameTimes_pGDInstructionState:isEmpty()) and now < self.frameTimes_pGDInstructionState:getLast() then
            self.frameTimes_pGDInstructionState:clear()
        end
        local duration = (function() if self.frameTimes_pGDInstructionState:isEmpty() then return 0 else return now - self.frameTimes_pGDInstructionState:getFirst() end end)()
        if duration > 0 then
            self.framesPerSecond_pGDInstructionState = (self.frameTimes_pGDInstructionState:size() + 0.0) * 1000.0 / (duration + 0.0)
        end
        while not (self.frameTimes_pGDInstructionState:isEmpty()) and self.frameTimes_pGDInstructionState:getFirst() < now - 1000 do
            self.frameTimes_pGDInstructionState:removeFirst()
        end
        self.frameTimes_pGDInstructionState:addLast(now)
end


function GDInstructionState:frameRate()
        return self.framesPerSecond_pGDInstructionState
end


-- throws Exception
function GDInstructionState:showFrameRate(labels, prefix, decimals)
        local factor = ((10) ^ (math.max(0, decimals)))
        local rounded = (java_round_l(self.framesPerSecond_pGDInstructionState * factor) + 0.0) / factor
        local value = (function() if decimals <= 0 then return require("java.lang.Long").toString(java_long(rounded)) else return require("java.lang.Double").toString(rounded) end end)()
        if decimals > 0 and ((string.find(value, ".", 1, true) or 0) - 1) >= 0 then
            while #value - ((string.find(value, ".", 1, true) or 0) - 1) - 1 < decimals do
                value = require("allbinary_java").to_string(value) .. require("allbinary_java").to_string(("0"))
            end
        end
        local text = require("allbinary_java").to_string(prefix) .. require("allbinary_java").to_string(value)
        for i = 0, labels:size() - 1 do
            local label = labels:get(i)
            if not ((text == label:Text())) then
                label:setText(text)
            end
        end
end


function GDInstructionState:frameIndex()
        return self.frameIndex_f_pGDInstructionState
end


function GDInstructionState:beginFrame_j1(elapsed)
        return self:beginFrame(elapsed, 0)
end


function GDInstructionState:beginFrame_j2(elapsed, minimumFPS)
        self.frameIndex_f_pGDInstructionState = self.frameIndex_f_pGDInstructionState + (1)
        self.dialogueDelta = (math.max(0, math.min(elapsed, 100)) + 0.0) / 1000.0
        for java_i_N123868, control in require("allbinary_java").each(self.viewControls_pGDInstructionState) do
            control.viewControl:beginFrame()
        end
        self.sampled_pGDInstructionState = false
        self.layerDeltas_pGDInstructionState:clear()
        local bounded = (function() if minimumFPS > 0 then return java_fmin(elapsed, 1000.0 / (minimumFPS + 0.0)) else return elapsed end end)()
        local scaled = bounded * self.timeScale + self.sceneRemainder_pGDInstructionState
        local delta = java_long(scaled)
        self.sceneRemainder_pGDInstructionState = scaled - (delta + 0.0)
        self.sceneMillis_pGDInstructionState = self.sceneMillis_pGDInstructionState + (delta)
        self.vibration:advance(elapsed)
        GDInstructionState.orientationSource:update(self, self.orientationListening_pGDInstructionState)
        self:keyboardOrientation(elapsed)
        return delta
end
function GDInstructionState:beginFrame(...)
    local count = select("#", ...)
    if count == 1 then return self:beginFrame_j1(...) end
    if count == 2 then return self:beginFrame_j2(...) end
    error("No method beginFrame takes " .. count .. " arguments")
end
GDInstructionState.beginFrame__jdispatcher = GDInstructionState.beginFrame


function GDInstructionState:layerDelta(layer, elapsed)
        if not (self.layerTimeScale:containsKey(layer)) then
            return elapsed
        end
        if not (self.layerDeltas_pGDInstructionState:containsKey(layer)) then
            local scaled = (elapsed * self.layerTimeScale:get(layer) + self.layerRemainders_pGDInstructionState:getOrDefault(layer, 0.0) + 0.0)
            local delta = java_long(scaled)
            self.layerRemainders_pGDInstructionState:put(layer, scaled - (delta + 0.0))
            self.layerDeltas_pGDInstructionState:put(layer, delta)
        end
        return self.layerDeltas_pGDInstructionState:get(layer)
end


function GDInstructionState:open()
        GDPointer.getInstance():watchButtons()
        self.sceneStarted = not (self.opened_pGDInstructionState)
        self.resumed = self.opened_pGDInstructionState
        self.opened_pGDInstructionState = true
end


function GDInstructionState:flash(layer, behavior, kind, period)
        period = period + 0.0
        if not (self.flashes_pGDInstructionState:containsKey(layer)) then
            self.flashes_pGDInstructionState:put(layer, HashMap.new())
        end
        local group = self.flashes_pGDInstructionState:get(layer)
        if not (group:containsKey(behavior)) then
            group:put(behavior, GDFlash.new(kind, period))
        end
        return group:get(behavior)
end


-- throws Exception
function GDInstructionState:updateFlash(layer, behavior, kind, period, delta)
        period = period + 0.0
        self:flash(layer, behavior, kind, period):step(layer, self, delta)
end


-- throws Exception
function GDInstructionState:childKeys(scene, path)
        return self.variables:childKeys(scene, path)
end


-- throws Exception
function GDInstructionState:bindNestedChild(scene, path, key, keyVariable, valueVariable)
        return self:bindChild(scene, self.variables:get(scene, path), key, keyVariable, valueVariable)
end


-- throws Exception
function GDInstructionState:structureKeys(structure, declared)
        return self.variables:structureKeys(structure, declared)
end


-- throws Exception
function GDInstructionState:childCount(scene, name)
        return self.variables:count(scene, name)
end


-- throws Exception
function GDInstructionState:bindArrayChild(scene, name, index, keyVariable, valueVariable)
        local children = self.variables:get(scene, name)
        local key = require("java.lang.Integer").toString(index)
        if not (self.variables:has(children, key)) then
            return false
        end
        if not ((#keyVariable == 0)) then
            self.variables:set(scene, keyVariable, index)
        end
        if not ((#valueVariable == 0)) then
            self.variables:set(scene, valueVariable, self.variables:get(children, key))
        end
        return true
end


-- throws Exception
function GDInstructionState:bindChild(scene, structure, key, keyVariable, valueVariable)
        if not (self.variables:has(structure, key)) then
            return false
        end
        self.variables:set(scene, keyVariable, key)
        self.variables:set(scene, valueVariable, self.variables:get(structure, key))
        return true
end


function GDInstructionState:hasPhysics()
        return not (self.worlds_pGDInstructionState:isEmpty())
end


function GDInstructionState:jointConnector(marker)
        if not (self.jointConnectors_pGDInstructionState:containsKey(marker)) then
            self.jointConnectors_pGDInstructionState:put(marker, GDJointConnector.new())
        end
        return self.jointConnectors_pGDInstructionState:get(marker)
end


-- throws Exception
function GDInstructionState:placeExternalLayout(scene, game, layout, x, y)
        local priorX = self.externalX_pGDInstructionState
        local priorY = self.externalY_pGDInstructionState
        local try_ok, try_error, try_value = pcall(function()
            self.externalX_pGDInstructionState = (((java_round_l(self:readDecimal(scene, game, x))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self.externalY_pGDInstructionState = (((java_round_l(self:readDecimal(scene, game, y))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            layout:process()
        end)
        do -- finally
            self.externalX_pGDInstructionState = priorX
            self.externalY_pGDInstructionState = priorY
        end
        if not try_ok then error(try_error, 0) end
end


function GDInstructionState:offsetExternalObject(anyType)
        anyType:setX((((anyType:X() + self.externalX_pGDInstructionState) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        anyType:setY((((anyType:Y() + self.externalY_pGDInstructionState) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
end


function GDInstructionState:physics()
        if self.worlds_pGDInstructionState:isEmpty() then
            self.worlds_pGDInstructionState:add(GDPhysicsWorld.new())
        end
        return self.worlds_pGDInstructionState:get(0)
end


function GDInstructionState:physicsCoordinate(layer, point, horizontal)
        local pixel = (function() if horizontal then return point:getX() else return point:getY() end end)()
        local origin = (function() if horizontal then return layer.viewOriginX else return layer.viewOriginY end end)()
        if rawequal(layer.viewZoom, 1.0) then
            return ((((origin + pixel) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
        end
        local util = GDUtil.getInstance()
        local center = (((function() if horizontal then return util:SceneWindowWidth() else return util:SceneWindowHeight() end end)()) + 0.0) * 0.5
        return (origin + 0.0) + center + ((pixel + 0.0) - center) / layer.viewZoom
end


function GDInstructionState:physicsPress(layer)
        for java_i_N129633, id in require("allbinary_java").each(self.touchStarts_pGDInstructionState) do
            do
            if not (self.touchPoints_pGDInstructionState:containsKey(id)) then
                goto continue_N129633
            end
            local start = self.pressedPoints_pGDInstructionState:get(id)
            local x = (((java_round_l(self:physicsCoordinate(layer, start, true))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local y = (((java_round_l(self:physicsCoordinate(layer, start, false))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if self:inside(layer, x, y) then
                return id
            end
            end
            ::continue_N129633::
        end
        return GDInstructionState.NO_PHYSICS_POINTER
end


function GDInstructionState:physicsHeld(id)
        return self.touchPoints_pGDInstructionState:containsKey(id)
end


function GDInstructionState:physicsPointer(layer, id, start, horizontal)
        return self:physicsCoordinate(layer, (function() if start then return self.pressedPoints_pGDInstructionState:get(id) else return self.touchPoints_pGDInstructionState:get(id) end end)(), horizontal)
end


function GDInstructionState:pointerReleased(button)
        local code = (function() if (string.lower(("Right")) == string.lower(button)) then return 3 else return (function() if (string.lower(("Middle")) == string.lower(button)) then return 2 else return 1 end end)() end end)()
        return self:hasTouchEnded() and rawequal(self.pressedButton_pGDInstructionState, code)
end


function GDInstructionState.followAxis(current, desired, rate, elapsed)
        current = current + 0.0
        desired = desired + 0.0
        rate = rate + 0.0
        local speed = java_fmax(0, java_fmin(1, rate))
        return desired + (current - desired) * ((1.0 - speed) ^ ((elapsed + 0.0) * 0.001))
end


-- throws Exception
function GDInstructionState:worldImage(resource)
        if not (self.worldImages_pGDInstructionState:containsKey(resource)) then
            self.worldImages_pGDInstructionState:put(resource, {GDWorldImage.new(resource)})
        end
        return self.worldImages_pGDInstructionState:get(resource)
end


-- throws Exception
function GDInstructionState:spriteEffect(layer, resource, name, type, size, color)
        size = size + 0.0
        local base = self:worldImage(resource)
        if not ((string.lower(tostring(self:effects(layer):getOrDefault(name, "false"))) == "true")) then
            layer.worldImage = base
            return
        end
        local key = require("allbinary_java").to_string(resource) .. "/" .. require("allbinary_java").to_string(type) .. "/" .. require("allbinary_java").double_to_string(size) .. "/" .. require("allbinary_java").to_string(color)
        if not (self.worldImages_pGDInstructionState:containsKey(key)) then
            self.worldImages_pGDInstructionState:put(key, {base[1]:filter(type, (((java_round_l(size)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), GDInstruction.tintColor(color))})
        end
        layer.worldImage = self.worldImages_pGDInstructionState:get(key)
end


function GDInstructionState:limitFollow(layer, left, top, right, bottom, width, height)
        if not (self.followLimits_pGDInstructionState:containsKey(layer)) then
            self.followLimits_pGDInstructionState:put(layer, java_typed_array("I", java_new_array(0, 7)))
        end
        local limits = self.followLimits_pGDInstructionState:get(layer)
        limits[1] = left
        limits[2] = top
        limits[3] = right
        limits[4] = bottom
        limits[5] = width
        limits[6] = height
        limits[7] = (((self.frameIndex_f_pGDInstructionState) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDInstructionState:projectedOrigin(layer, horizontal)
        if not (self.followedViews_pGDInstructionState:containsKey(layer)) then
            return 0
        end
        return (function() if horizontal then return self:cameraLeft(layer) else return self:cameraTop(layer) end end)()
end


-- throws Exception
function GDInstructionState:follow(layers, halfWidth, halfHeight, elapsed, horizontal, vertical, offsetX, offsetY, left, right, up, down)
        offsetX = offsetX + 0.0
        offsetY = offsetY + 0.0
        left = left + 0.0
        right = right + 0.0
        up = up + 0.0
        down = down + 0.0
        if rawequal(layers:size(), 0) then
            return
        end
        local target = layers:get(0)
        local name = target.gdObject.gdLayerName
        local x = (function() if horizontal then return (target.gdObject:CenterX() + 0.0) + offsetX - (halfWidth + 0.0) else return 0 end end)()
        local y = (function() if vertical then return (target.gdObject:CenterY() + 0.0) + offsetY - (halfHeight + 0.0) else return 0 end end)()
        if not (self.followedViews_pGDInstructionState:containsKey(name)) then
            self.followedViews_pGDInstructionState:put(name, {jt = "D", x, y})
        end
        local view = self.followedViews_pGDInstructionState:get(name)
        view[1] = GDInstructionState.followAxis(view[1], x, (function() if view[1] > x then return left else return right end end)(), elapsed)
        view[2] = GDInstructionState.followAxis(view[2], y, (function() if view[2] > y then return up else return down end end)(), elapsed)
        if self.followLimits_pGDInstructionState:containsKey(name) and rawequal(self.followLimits_pGDInstructionState:get(name)[7], (((self.frameIndex_f_pGDInstructionState) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) then
            local limits = self.followLimits_pGDInstructionState:get(name)
            view[1] = (GDInstruction.clamp((((java_round_l(view[1])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), limits[1], limits[3], limits[5]) + 0.0)
            view[2] = (GDInstruction.clamp((((java_round_l(view[2])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), limits[2], limits[4], limits[6]) + 0.0)
        end
        self:projectView(name, (((java_round_l(view[1])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l(view[2])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
end


function GDInstructionState:easeView(name, left, top, targetZoom, ratio)
        left = left + 0.0
        top = top + 0.0
        targetZoom = targetZoom + 0.0
        ratio = ratio + 0.0
        self.groupCamera_pGDInstructionState = true
        if not (self.followedViews_pGDInstructionState:containsKey(name)) then
            self.followedViews_pGDInstructionState:put(name, {jt = "D", (self:cameraLeft(name) + 0.0), (self:cameraTop(name) + 0.0)})
        end
        local view = self.followedViews_pGDInstructionState:get(name)
        view[1] = view[1] + ((left - view[1]) * ratio)
        view[2] = view[2] + ((top - view[2]) * ratio)
        self:projectView(name, (((java_round_l(view[1])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l(view[2])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        local zoom = self:cameraZoom(name)
        self:setCameraZoom(name, zoom + (targetZoom - zoom) * ratio)
end


function GDInstructionState:centerWorldView(name, x, y)
        if not (self.followedViews_pGDInstructionState:containsKey(name)) then
            self.followedViews_pGDInstructionState:put(name, java_typed_array("D", java_new_array(0.0, 2)))
        end
        local view = self.followedViews_pGDInstructionState:get(name)
        view[1] = (x + 0.0)
        view[2] = (y + 0.0)
        self:projectView(name, x, y)
end


function GDInstructionState:projectView(name, originX, originY)
        self.cameraX:put(name, originX)
        self.cameraY:put(name, originY)
        for index = 0, self.layerManager:getSize() - 1 do
            if java_instanceof(self.layerManager:getLayerAt(index), GDGameLayer) then
                local item = self.layerManager:getLayerAt(index)
                if (name == item.gdObject.gdLayerName) then
                    item.viewOriginX = originX
                    item.viewOriginY = originY
                    if self.dungeonLayers:contains(name) then
                        item.viewZoom = self:cameraZoom(name)
                    end
                end
            end
        end
end


function GDInstructionState:reset()
        self.frameIndex_f_pGDInstructionState = self.frameIndex_f_pGDInstructionState + (1)
        self.touchSticks_pGDInstructionState:clear()
        self.initialDepthChecked_pGDInstructionState = false
        self.initialDepthPending_pGDInstructionState = false
        self.selectorStart_pGDInstructionState = -(1)
        self.quests:reset()
        self.orbits:clear()
        self.sceneFractions:clear()
        self.attachments_pGDInstructionState:clear()
        self.oscillations_pGDInstructionState:clear()
        self.objectSwipe.enabled_f = false
        self.objectSwipe.active = false
        self.objectSwipe.endFrame = -(1)
        self.attracted:clear()
        self.swipe.enabled_f = false
        self.swipe.active = false
        self.swipe.endFrame = -(1)
        self.swipe.start = 0
        self.swipe.end_ = 0
        do local java_o = self.swipe java_o.x = (function() local java_v = 0 self.swipe.lastX = java_v return java_v end)() end
        do local java_o = self.swipe java_o.y = (function() local java_v = 0 self.swipe.lastY = java_v return java_v end)() end
        self.swipe.layer = ""
        self.groupCamera_pGDInstructionState = false
        self.followedViews_pGDInstructionState:clear()
        self.followLimits_pGDInstructionState:clear()
        self.worldImages_pGDInstructionState:clear()
        self.noise:setSeed(0)
        self.noiseFrequencies:clear()
        self.noiseOctaves:clear()
        self.fieldPaths:clear()
        self.strokeLayers_pGDInstructionState:clear()
        self.noisePersistence:clear()
        self.noiseLacunarity:clear()
        self.cameraPitch = 0.0
        self.cameraYaw = 0.0
        self.hasViewRay = false
        self.switches_pGDInstructionState:clear()
        self.previousSwitches_pGDInstructionState:clear()
        self.selectedTool = "None"
        self.shadows:clear()
        self.panelControls:reset()
        self.joystickPads_pGDInstructionState:clear()
        self.stickAngles_pGDInstructionState:clear()
        self.eventForces:reset()
        self.sliderValues:clear()
        self.sliderMaximum:clear()
        self.controlPointers_pGDInstructionState:clear()
        self.viewControls_pGDInstructionState:clear()
        self.sampled_pGDInstructionState = false
        self.disabledBehaviors_pGDInstructionState:clear()
        self.lights:reset()
        self.topDown:reset()
        self.roomCamera:reset()
        self.unitSelection:reset()
        self.sliderNumbers:clear()
        self.paths:clear()
        self.navigation:clear()
        self.spritePoints_pGDInstructionState:clear()
        self.reflections:clear()
        self.releasedGroups:clear()
        self.stacks_pGDInstructionState:clear()
        self.dialogs:clear()
        self.bombCandidates:clear()
        self.flipNames_pGDInstructionState:clear()
        self.flashes_pGDInstructionState:clear()
        self.platforms:reset()
        self.hedgehog:reset()
        self.worlds_pGDInstructionState:clear()
        self.generation_pGDInstructionState = (((self.generation_pGDInstructionState + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        self.opened_pGDInstructionState = false
        self.resumed = false
        self.touchStarted = false
        self.touchStarts_pGDInstructionState:clear()
        self.touchEnds_pGDInstructionState:clear()
        self.dropped_f_pGDInstructionState:clear()
        self.eventNumbers:clear()
        self.clickStarts_pGDInstructionState:clear()
        self.clickEnds_pGDInstructionState:clear()
        self.clickedObject = ""
        self.timeScale = 1.0
        self.drags_pGDInstructionState:clear()
        self.dragOrigins_pGDInstructionState:clear()
        self.dragReturns_pGDInstructionState:clear()
        self.cancelledDrags_pGDInstructionState:clear()
        self.touchPoints_pGDInstructionState:clear()
        self.relativePointer:reset()
        self.down_pGDInstructionState:clear()
        self.heldEvents_pGDInstructionState:clear()
        self.pressed_pGDInstructionState:clear()
        self.released_pGDInstructionState:clear()
        self.releasedControllers_pGDInstructionState:clear()
        self.controllerPresses_pGDInstructionState:clear()
        self.controllerReleases_pGDInstructionState:clear()
        self.heldButtons_pGDInstructionState:clear()
        self.controllerDown_pGDInstructionState:clear()
        self.sceneStarted = false
        for java_i_N138523, layer in require("allbinary_java").each(self.originalColors:keySet()) do
            layer.gdObject.basicColor = self.originalColors:get(layer)
            layer:setBasicColor(layer.gdObject.basicColor)
        end
        self.originalColors:clear()
        self.effects_f:clear()
        self.cameraZooms_pGDInstructionState:clear()
        self.dungeonLayers:clear()
        self.layersVisible_pGDInstructionState:clear()
        self.spawners_pGDInstructionState:clear()
        self.linkMotion:clear()
        self.cameraAngles:clear()
        self.cameraX:clear()
        self.cameraY:clear()
        self.tweens:clear()
        self.layerTimeScale:clear()
        self.layerDeltas_pGDInstructionState:clear()
        self.layerRemainders_pGDInstructionState:clear()
        self.sceneRemainder_pGDInstructionState = 0.0
        self:listenForOrientation(false)
        self.saves:clear()
        self.flock:clear()
        self.titleClicks:clear()
        self.vibration:stop()
        self.sceneMillis_pGDInstructionState = 0
        self.jointConnectors_pGDInstructionState:clear()
        self.cursorSampleFrame_pGDInstructionState = -(1)
        self.lastCursorMotion_pGDInstructionState = 0
        self.cursorX_pGDInstructionState = 0
        self.cursorY_pGDInstructionState = 0
        self.frameTimes_pGDInstructionState:clear()
        self.framesPerSecond_pGDInstructionState = 0.0
        do -- synchronized
            if (self) == nil then error(require("java.lang.NullPointerException").new(), 0) end
            self.deferred_pGDInstructionState:clear()
        end
        self.timerStarts_pGDInstructionState:clear()
        self.pausedTimers_pGDInstructionState:clear()
        self.pressedPoints_pGDInstructionState:clear()
        self.objectTimers_pGDInstructionState:clear()
        self.storage_pGDInstructionState:clear()
        self.fades_pGDInstructionState:clear()
        self.responses_pGDInstructionState:clear()
        self.variables:reset()
end


function GDInstructionState:polledLetterMask()
        return self.polledLetters_pGDInstructionState
end


function GDInstructionState:lastPressedKey()
        self.polledLetters_pGDInstructionState = (((((((((1) << ((26) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if not (self.keySeen_pGDInstructionState) then
            return ""
        end
        if rawequal(self.lastPressedCode_pGDInstructionState, Canvas.UP) then
            return "Up"
        end
        if rawequal(self.lastPressedCode_pGDInstructionState, Canvas.DOWN) then
            return "Down"
        end
        if rawequal(self.lastPressedCode_pGDInstructionState, Canvas.LEFT) then
            return "Left"
        end
        if rawequal(self.lastPressedCode_pGDInstructionState, Canvas.RIGHT) then
            return "Right"
        end
        if rawequal(self.lastPressedCode_pGDInstructionState, 32) then
            return "Space"
        end
        if not rawequal(ABToGBUtil.getInstance().abCanvas, nil) then
            local try_ok, try_error, try_value = pcall(function()
                do return "__jreturn", ABToGBUtil.getInstance().abCanvas:getKeyName(self.lastPressedCode_pGDInstructionState) end
            end)
            if not try_ok then
                try_error = require("allbinary_java").throwable(try_error)
                if require("allbinary_java").catches(try_error, "Exception") then
                    try_ok = true
                    local unmapped = try_error
                end
            end
            if not try_ok then error(try_error, 0) end
            if try_ok and try_error == "__jreturn" then return try_value end
        end
        return require("allbinary_java").to_string(require("allbinary_java").to_char(self.lastPressedCode_pGDInstructionState))
end


function GDInstructionState:gamepadButtonState(player, controller, layout, button, id, held)
        if held then
            self:gamepadButton(player, controller, layout, button, id)
        elseif self.controllerDown_pGDInstructionState:containsKey(player) and self.controllerDown_pGDInstructionState:get(player):remove(id) then
            self.releasedControllers_pGDInstructionState:add(player)
            self.heldButtons_pGDInstructionState:get(player):remove(button)
            if not (self.controllerReleases_pGDInstructionState:containsKey(player)) then
                self.controllerReleases_pGDInstructionState:put(player, HashSet.new())
            end
            self.controllerReleases_pGDInstructionState:get(player):add(button)
        end
end


function GDInstructionState:gamepadCount()
        return self.controllerNames_pGDInstructionState:size()
end


function GDInstructionState:buttonHeld(player, button)
        return self.heldButtons_pGDInstructionState:containsKey(player) and ((function() if (#button == 0) then return not (self.heldButtons_pGDInstructionState:get(player):isEmpty()) else return self.heldButtons_pGDInstructionState:get(player):contains(button) end end)())
end


function GDInstructionState:buttonReleased(player, button)
        return self.controllerReleases_pGDInstructionState:containsKey(player) and self.controllerReleases_pGDInstructionState:get(player):contains(button)
end


function GDInstructionState:stick_j3(player, name, angle)
        local x = self:axisValue(player, name, "Horizontal")
        local y = self:axisValue(player, name, "Vertical")
        return (function() if angle then return math.deg(math.atan(y, x)) else return java_fmin(1, math.sqrt(x * x + y * y)) end end)()
end


function GDInstructionState:anyGamepadButtonReleased(player)
        return self.releasedControllers_pGDInstructionState:contains(player)
end


function GDInstructionState:gamepadJustPressed(player, button)
        return self.controllerPresses_pGDInstructionState:containsKey(player) and self.controllerPresses_pGDInstructionState:get(player):contains(button)
end


function GDInstructionState:gamepadButton_j5(player, controller, layout, button, id)
        self:gamepadButton(player, controller, layout, button)
        self.lastButtonIds_pGDInstructionState:put(player, id)
        if not (self.controllerDown_pGDInstructionState:containsKey(player)) then
            self.controllerDown_pGDInstructionState:put(player, HashSet.new())
        end
        if self.controllerDown_pGDInstructionState:get(player):add(id) then
            if not (self.heldButtons_pGDInstructionState:containsKey(player)) then
                self.heldButtons_pGDInstructionState:put(player, HashSet.new())
            end
            self.heldButtons_pGDInstructionState:get(player):add(button)
            if not (self.controllerPresses_pGDInstructionState:containsKey(player)) then
                self.controllerPresses_pGDInstructionState:put(player, HashSet.new())
            end
            self.controllerPresses_pGDInstructionState:get(player):add(button)
        end
end


function GDInstructionState:lastButtonId(player)
        return self.lastButtonIds_pGDInstructionState:getOrDefault(player, -(1))
end


function GDInstructionState:gamepadStick(player, controller, right, x, y)
        x = x + 0.0
        y = y + 0.0
        self.controllerNames_pGDInstructionState:put(player, controller)
        if not (self.stickPositions_pGDInstructionState:containsKey(player)) then
            self.stickPositions_pGDInstructionState:put(player, java_typed_array("F", java_new_array(0.0, 4)))
        end
        local axes = self.stickPositions_pGDInstructionState:get(player)
        local index = (function() if right then return 2 else return 0 end end)()
        axes[index + 1] = java_fmax(-(1), java_fmin(1, x))
        axes[index + 1 + 1] = java_fmax(-(1), java_fmin(1, y))
end


function GDInstructionState:axisValue(player, stick, direction)
        if not (self.stickPositions_pGDInstructionState:containsKey(player)) then
            return 0.0
        end
        local axes = self.stickPositions_pGDInstructionState:get(player)
        local index = (function() if (string.lower(("right")) == string.lower(stick)) then return 2 else return 0 end end)()
        if (string.lower(("horizontal")) == string.lower(direction)) then
            return axes[index + 1]
        end
        if (string.lower(("vertical")) == string.lower(direction)) then
            return axes[index + 1 + 1]
        end
        if (string.lower(("left")) == string.lower(direction)) then
            return java_fmax(0, -(axes[index + 1]))
        end
        if (string.lower(("right")) == string.lower(direction)) then
            return java_fmax(0, axes[index + 1])
        end
        if (string.lower(("up")) == string.lower(direction)) then
            return java_fmax(0, -(axes[index + 1 + 1]))
        end
        if (string.lower(("down")) == string.lower(direction)) then
            return java_fmax(0, axes[index + 1 + 1])
        end
        return 0.0
end


function GDInstructionState:gamepadButton_j4(player, controller, layout, button)
        self.controllerNames_pGDInstructionState:put(player, controller)
        if not (self.controllerButtons_pGDInstructionState:containsKey(player)) then
            self.controllerButtons_pGDInstructionState:put(player, HashMap.new())
        end
        self.controllerButtons_pGDInstructionState:get(player):put(layout, button)
end
function GDInstructionState:gamepadButton(...)
    local count = select("#", ...)
    if count == 5 then return self:gamepadButton_j5(...) end
    if count == 4 then return self:gamepadButton_j4(...) end
    error("No method gamepadButton takes " .. count .. " arguments")
end
GDInstructionState.gamepadButton__jdispatcher = GDInstructionState.gamepadButton


function GDInstructionState:disconnectGamepad(player)
        self.lastButtonIds_pGDInstructionState:remove(player)
        self.controllerDown_pGDInstructionState:remove(player)
        self.controllerPresses_pGDInstructionState:remove(player)
        self.controllerReleases_pGDInstructionState:remove(player)
        self.heldButtons_pGDInstructionState:remove(player)
        self.releasedControllers_pGDInstructionState:remove(player)
        self.stickPositions_pGDInstructionState:remove(player)
        self.controllerNames_pGDInstructionState:remove(player)
        self.controllerButtons_pGDInstructionState:remove(player)
end


function GDInstructionState:gamepadType(player)
        return self.controllerNames_pGDInstructionState:getOrDefault(player, "")
end


function GDInstructionState:lastGamepadButton(player, layout)
        if not (self.controllerButtons_pGDInstructionState:containsKey(player)) then
            return ""
        end
        return self.controllerButtons_pGDInstructionState:get(player):getOrDefault(layout, "")
end


function GDInstructionState:updateTextEntries(entries)
        for index = 0, entries:size() - 1 do
            do
            local entry = entries:get(index)
            if not (entry.textEntryActive) then
                entry.textEntryActive = true
                entry.textEntryValue = ""
                goto continue_N145148
            end
            for java_i_N145322, code in require("allbinary_java").each(self.pressed_pGDInstructionState) do
                if rawequal(code, 8) and not ((#entry.textEntryValue == 0)) then
                    entry.textEntryValue = string.sub(entry.textEntryValue, (0) + 1, #entry.textEntryValue - 1)
                elseif code >= 32 and code <= 126 then
                    entry.textEntryValue = require("allbinary_java").to_string(entry.textEntryValue) .. require("allbinary_java").to_string((require("allbinary_java").to_char(code)))
                end
            end
            end
            ::continue_N145148::
        end
end


function GDInstructionState:key(code, held)
        if held then
            if self.down_pGDInstructionState:add(code) then
                self.pressed_pGDInstructionState:add(code)
                self.lastPressedCode_pGDInstructionState = code
                self.keySeen_pGDInstructionState = true
            end
        else
            if self.down_pGDInstructionState:remove(code) then
                self.released_pGDInstructionState:add(code)
            end
        end
end


function GDInstructionState:justPressed(name)
        return self:hasKey(self.pressed_pGDInstructionState, name)
end


function GDInstructionState:held(name)
        return self:hasKey(self.down_pGDInstructionState, name)
end


function GDInstructionState:anyKeyPressed()
        return not (self.down_pGDInstructionState:isEmpty())
end


function GDInstructionState:anyKeyReleased()
        return not (self.released_pGDInstructionState:isEmpty())
end


function GDInstructionState:justReleased(name)
        return self:hasKey(self.released_pGDInstructionState, name)
end


function GDInstructionState:pollsPhysicalKey(code)
        return (rawequal(code, 32) and self.pollsSpace_pGDInstructionState) or (rawequal(code, 17) and self.pollsControl_pGDInstructionState)
end


function GDInstructionState:hasKey(keys, name)
        if rawequal(#name, 1) then
            local letter = string.upper(string.sub(name, (0) + 1, (0) + 1))
            if letter >= "A" and letter <= "Z" then
                self.polledLetters_pGDInstructionState = self.polledLetters_pGDInstructionState | ((((((1) << (((require("allbinary_java").char_code(letter) - require("allbinary_java").char_code("A"))) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000))
            end
        end
        if (string.lower(("Add")) == string.lower(name)) then
            return keys:contains(107) or keys:contains(43)
        end
        if (string.lower(("Subtract")) == string.lower(name)) then
            return keys:contains(109) or keys:contains(45)
        end
        if (string.lower(("LShift")) == string.lower(name)) or (string.lower(("RShift")) == string.lower(name)) then
            return keys:contains(16)
        end
        if (string.lower(("LControl")) == string.lower(name)) then
            self.pollsControl_pGDInstructionState = true
            return keys:contains(17)
        end
        if (string.lower(("Back")) == string.lower(name)) or (string.lower(("Backspace")) == string.lower(name)) then
            return keys:contains(8)
        end
        if rawequal(#name, 4) and (string.sub(name, 1, #"Num") == "Num") and (string.match(string.sub(name, (3) + 1, (3) + 1), "^%d$") ~= nil) then
            return keys:contains(java_int(string.sub(name, (3) + 1, (3) + 1)))
        end
        if rawequal(#name, 7) and (string.sub(name, 1, #"Numpad") == "Numpad") and (string.match(string.sub(name, (6) + 1, (6) + 1), "^%d$") ~= nil) then
            return keys:contains(java_int(string.sub(name, (6) + 1, (6) + 1)))
        end
        if (string.lower(("Escape")) == string.lower(name)) then
            return keys:contains(27)
        end
        if (string.lower(("Delete")) == string.lower(name)) then
            return keys:contains(127)
        end
        if (string.lower(("Space")) == string.lower(name)) then
            self.pollsSpace_pGDInstructionState = true
            return keys:contains(32)
        end
        if (string.lower(("Up")) == string.lower(name)) then
            return keys:contains(Canvas.UP)
        end
        if (string.lower(("Down")) == string.lower(name)) then
            return keys:contains(Canvas.DOWN)
        end
        if (string.lower(("Left")) == string.lower(name)) then
            return keys:contains(Canvas.LEFT)
        end
        if (string.lower(("Right")) == string.lower(name)) then
            return keys:contains(Canvas.RIGHT)
        end
        if (string.lower(("Return")) == string.lower(name)) or (string.lower(("NumpadReturn")) == string.lower(name)) or (string.lower(("Fire")) == string.lower(name)) then
            return keys:contains(Canvas.KEY_NUM0)
        end
        for java_i_N148169, code in require("allbinary_java").each(keys) do
            do
            if rawequal(#name, 1) and rawequal(string.lower(require("allbinary_java").to_char(require("allbinary_java").number_value(code, "intValue"))), string.lower(string.sub(name, (0) + 1, (0) + 1))) then
                return true
            end
            if rawequal(#name, 1) and code >= 32 and code <= 126 then
                goto continue_N148169
            end
            local try_ok, try_error, try_value = pcall(function()
                if not rawequal(ABToGBUtil.getInstance().abCanvas, nil) and (string.lower(name) == string.lower(ABToGBUtil.getInstance().abCanvas:getKeyName(code))) then
                    do return "__jreturn", true end
                end
            end)
            if not try_ok then
                try_error = require("allbinary_java").throwable(try_error)
                if require("allbinary_java").catches(try_error, "Exception") then
                    try_ok = true
                    local unmapped = try_error
                end
            end
            if not try_ok then error(try_error, 0) end
            if try_ok and try_error == "__jreturn" then return try_value end
            end
            ::continue_N148169::
        end
        return false
end


-- throws Exception
function GDInstructionState:beginLinkedPress(scene, sourceName, targetName, pointerId, slots, sourceSlot, targetSlot)
        if not (self.pressedPoints_pGDInstructionState:containsKey(pointerId)) or not (self.touchPoints_pGDInstructionState:containsKey(pointerId)) then
            return false
        end
        local sources = ArrayList.new()
        self.variables:collect(scene, sourceName, sources)
        local targets = ArrayList.new()
        self.variables:collect(scene, targetName, targets)
        for index = sources:size() - 1, 0, -1 do
            do
            local source = sources:get(index)
            if source:isDestroyed() or not (source:isVisible()) or not (source.sceneLayerVisible) or not (self:inside(source, self.pressedPoints_pGDInstructionState:get(pointerId))) or not (self:inside(source, self.touchPoints_pGDInstructionState:get(pointerId))) then
                goto continue_N149738
            end
            for java_i_N150013, target in require("allbinary_java").each(targets) do
                do
                if target:isDestroyed() or not (source.linkedGDGameLayerList:contains(target) or target.linkedGDGameLayerList:contains(source)) then
                    goto continue_N150013
                end
                self.linkedPresses_pGDInstructionState:push(LinkedPress.new(slots, sourceSlot, targetSlot, self.releasedGroups))
                self.releasedGroups:put(sourceName, source)
                self.releasedGroups:put(targetName, target)
                slots[sourceSlot + 1] = source
                slots[targetSlot + 1] = target
                return true
                end
                ::continue_N150013::
            end
            return false
            end
            ::continue_N149738::
        end
        return false
end


function GDInstructionState:endLinkedPress()
        local saved = self.linkedPresses_pGDInstructionState:pop()
        saved.slots_pLinkedPress[saved.sourceSlot_pLinkedPress + 1] = saved.previousSource_pLinkedPress
        saved.slots_pLinkedPress[saved.targetSlot_pLinkedPress + 1] = saved.previousTarget_pLinkedPress
        self.releasedGroups:clear()
        self.releasedGroups:putAll(saved.previousPicks_pLinkedPress)
end


-- throws Exception
function GDInstructionState:pickPressedGroup(scene, game, group, button)
        if not (self:pointerDown(button)) then
            return false
        end
        for java_i_N151034, start in require("allbinary_java").each(self.pressedPoints_pGDInstructionState:values()) do
            if self:pickGroupAt(scene, game, group, start:getX(), start:getY()) then
                return true
            end
        end
        return false
end


-- throws Exception
function GDInstructionState:pickGroupAt(scene, game, group, x, y)
        local objects = ArrayList.new()
        self.variables:collect(scene, group, objects)
        if objects:isEmpty() then
            self.variables:collect(game, group, objects)
        end
        local rectangles = RectangleCollisionUtil.getInstance()
        for index = objects:size() - 1, 0, -1 do
            local anyType = objects:get(index)
            if not (anyType:isDestroyed()) and self:layerVisible(anyType.gdObject.gdLayerName) and rectangles:isInside(anyType:getXP(), anyType:getYP(), anyType:getX2(), anyType:getY2(), self:groupCoordinate(anyType, x, true), self:groupCoordinate(anyType, y, false)) and (not (self.releasedGroups:containsKey(group)) or self.releasedGroups:get(group):getZP() < anyType:getZP()) then
                self.releasedGroups:put(group, anyType)
            end
        end
        return self.releasedGroups:containsKey(group)
end


function GDInstructionState:groupPick(group)
        return self.releasedGroups:get(group)
end


function GDInstructionState:endGroupPick(group)
        self.releasedGroups:remove(group)
end


-- throws Exception
function GDInstructionState:deleteGroupPick(group)
        if not (self.releasedGroups:containsKey(group)) then
            return false
        end
        local picked = self.releasedGroups:get(group)
        if not (picked:isDestroyed()) then
            picked:setDestroyed(true)
        end
        return true
end


-- throws Exception
function GDInstructionState:pickAt(layers, x, y)
        local rectangles = RectangleCollisionUtil.getInstance()
        local selected = -(1)
        local top = require("java.lang.Integer").MIN_VALUE
        for i = layers:size() - 1, 0, -1 do
            local layer = layers:get(i)
            if self:layerVisible(layer.gdObject.gdLayerName) and (selected < 0 or layer:getZP() > top) and not (layer:isDestroyed()) and rectangles:isInside(layer:getXP(), layer:hitTop(), layer:getX2(), layer:hitBottom(), self:groupCoordinate(layer, x, true), self:groupCoordinate(layer, y, false)) then
                selected = i
                top = layer:getZP()
            end
        end
        return selected
end


-- throws Exception
function GDInstructionState:selectedLayers(scene, name, node)
        local layers = ArrayList.new()
        self.variables:collect(scene, name, layers)
        self:picks(node):restrict(layers)
        return layers:toArray(java_new_array(nil, 0))
end


function GDInstructionState:picks(node)
        if not (self.instancePicks_pGDInstructionState:containsKey(node)) then
            self.instancePicks_pGDInstructionState:put(node, GDInstanceSelection.new())
        end
        return self.instancePicks_pGDInstructionState:get(node)
end


function GDInstructionState:isPicked(node, layer)
        return self:picks(node):includes(layer)
end


-- throws Exception
function GDInstructionState:pickedLayer(scene, name, node)
        local candidates = ArrayList.new()
        self.variables:collect(scene, name, candidates)
        for java_i_N154346, layer in require("allbinary_java").each(candidates) do
            if self:isPicked(node, layer) then
                return layer
            end
        end
        error(require("java.lang.IllegalStateException").new("No selected instance of " .. require("allbinary_java").to_string(name)), 0)
end


function GDInstructionState:finishFrame()
        self.cancelledDrags_pGDInstructionState:clear()
        self.relativePointer:finishFrame()
        self.nearestByNode:clear()
        for java_i_N154665, selection in require("allbinary_java").each(self.instancePicks_pGDInstructionState:values()) do
            selection:reset()
        end
        self.touchStarted = false
        self.touchStarts_pGDInstructionState:clear()
        self.touchEnds_pGDInstructionState:clear()
        self.dropped_f_pGDInstructionState:clear()
        self.eventNumbers:clear()
        self.clickStarts_pGDInstructionState:clear()
        self.clickEnds_pGDInstructionState:clear()
        self.clickedObject = ""
        self.resumed = false
        self.pressed_pGDInstructionState:clear()
        self.released_pGDInstructionState:clear()
        self.releasedControllers_pGDInstructionState:clear()
        self.controllerPresses_pGDInstructionState:clear()
        self.controllerReleases_pGDInstructionState:clear()
        self.sceneStarted = false
end


function GDInstructionState:setLoopIndex(key, index)
        self.eventNumbers:put(key, (index + 0.0))
end


function GDInstructionState:eventNumber(key)
        return require("allbinary_java").number_value(self.eventNumbers:getOrDefault(key, 0.0), "intValue")
end


function GDInstructionState:structureNumber(array, index, key)
        local path = require("allbinary_java").to_string(array) .. "[" .. require("allbinary_java").to_string(self:eventNumber(index)) .. "]." .. require("allbinary_java").to_string(key)
        return java_int(require("java.lang.Double").parseDouble(self.structureStrings:getOrDefault(path, "0")))
end


-- throws Exception
function GDInstructionState:readText(scene, game, expression)
        return GDInstructionOperands.new(scene, game):text(expression)
end


-- throws Exception
function GDInstructionState:readColor(scene, game, expression)
        return (0xff000000 - 0x100000000) | GDRichText.rgb(self:readText(scene, game, expression))
end


-- throws Exception
function GDInstructionState:readNumber(scene, game, expression)
        return java_int(self:readDecimal(scene, game, expression))
end


-- throws Exception
function GDInstructionState:readDecimal(scene, game, expression)
        return GDInstructionOperands.new(scene, game):number(expression)
end


-- throws Exception
function GDInstructionState:repeatExtensionCount(scene, game, expression, argument)
        local operands = GDInstructionOperands.new(scene, game)
        local args = (function() if (#argument == 0) then return java_new_array(nil, 1) else return {"", operands:number(argument)} end end)()
        expression:processExtensionParams(args, java_typed_array("I", java_new_array(0, (args.n or #args))), java_typed_array("J", java_new_array(0, (args.n or #args))), java_typed_array("F", java_new_array(0.0, (args.n or #args))))
        return require("allbinary_java").number_value((expression:getReturnValue()), "intValue")
end


-- throws Exception
function GDInstructionState:repeatCount(scene, game, expression)
        return java_int(GDInstructionOperands.new(scene, game):number(expression))
end


-- throws Exception
function GDInstructionState:sineMotion(layers, behavior, x, y, horizontal, vertical, speedX, speedY, phaseX, phaseY, elapsed)
        x = x + 0.0
        y = y + 0.0
        horizontal = horizontal + 0.0
        vertical = vertical + 0.0
        speedX = speedX + 0.0
        speedY = speedY + 0.0
        phaseX = phaseX + 0.0
        phaseY = phaseY + 0.0
        for i = 0, layers:size() - 1 do
            do
            local layer = layers:get(i)
            if layer:isDestroyed() or not (self:enabled(layer, behavior)) then
                goto continue_N157035
            end
            if not (self.oscillations_pGDInstructionState:containsKey(layer)) then
                local initial = rawequal(x, 0.0) and rawequal(y, 0.0)
                self.oscillations_pGDInstructionState:put(layer, {jt = "D", (function() if initial then return layer.gdObject:X() else return x end end)(), (function() if initial then return layer.gdObject:Y() else return y end end)(), phaseX, phaseY})
            end
            local location = self.oscillations_pGDInstructionState:get(layer)
            local left = (function() if rawequal(horizontal, 0.0) then return layer.gdObject:X() else return (((java_round_l(location[1] + math.cos(math.rad(location[3])) * horizontal)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
            local top = (function() if rawequal(vertical, 0.0) then return layer.gdObject:Y() else return (((java_round_l(location[2] + math.sin(math.rad(location[4])) * vertical)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
            layer:setPosition(left, top, layer:getZP())
            layer:updateGDObject(0)
            location[3] = java_fmod((location[3] + speedX * (elapsed + 0.0) * 0.001), 360.0)
            location[4] = java_fmod((location[4] + speedY * (elapsed + 0.0) * 0.001), 360.0)
            end
            ::continue_N157035::
        end
end


-- throws Exception
function GDInstructionState:attached(child, base)
        return self.attachments_pGDInstructionState:containsKey(child) and rawequal(self.attachments_pGDInstructionState:get(child).base, base) and not (base:isDestroyed())
end


function GDInstructionState:stick_j2(child, base)
        if not rawequal(child, base) then
            self.attachments_pGDInstructionState:put(child, Attachment.new(child, base))
        end
end
function GDInstructionState:stick(...)
    local count = select("#", ...)
    if count == 3 then return self:stick_j3(...) end
    if count == 2 then return self:stick_j2(...) end
    error("No method stick takes " .. count .. " arguments")
end
GDInstructionState.stick__jdispatcher = GDInstructionState.stick


function GDInstructionState:unstick(child)
        self.attachments_pGDInstructionState:remove(child)
end


-- throws Exception
function GDInstructionState:updateAttachments()
        if not (self.attachments_pGDInstructionState:isEmpty()) then
            for java_i_N161197, child in require("allbinary_java").each(self.attachments_pGDInstructionState:keySet()) do
                local attachment = self.attachments_pGDInstructionState:get(child)
                if not (child:isDestroyed()) and not (attachment.base:isDestroyed()) then
                    attachment:apply(child)
                end
            end
        end
end


function GDInstructionState:registerPlacementDepth(anyType, logicalDepth, zeroDefault)
        local layer = anyType.gdLayerName
        local offset = (((anyType.zOrder - logicalDepth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        anyType.placementDepthBase = offset
        self.depthOffsets_pGDInstructionState:put(layer, offset)
        local next = (function() if zeroDefault then return offset else return (function() if rawequal(anyType.zOrder, require("java.lang.Integer").MAX_VALUE) then return require("java.lang.Integer").MAX_VALUE else return (((anyType.zOrder + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)() end end)()
        if not (self.creationDepths_pGDInstructionState:containsKey(layer)) or next > self.creationDepths_pGDInstructionState:get(layer) then
            self.creationDepths_pGDInstructionState:put(layer, next)
        end
end


function GDInstructionState:layerDepthOffset(layer)
        return self.depthOffsets_pGDInstructionState:getOrDefault(layer, (function() if (#layer == 0) then return 200 else return 0 end end)())
end


function GDInstructionState:creationDepth(layer)
        return self.creationDepths_pGDInstructionState:getOrDefault(layer, self:layerDepthOffset(layer))
end


-- throws Exception
function GDInstructionState:sortByY(layer)
        local depth = (((layer.gdObject.placementDepthBase + layer:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if not rawequal(depth, layer:getZP()) then
            layer.gdObject.zOrder = depth
            layer:setPosition(layer:getXP(), layer:getYP(), depth)
            self:updateDepth(layer)
        end
end


-- throws Exception
function GDInstructionState:updateDepth(layer)
        if not (self.initialDepthChecked_pGDInstructionState) then
            self.initialDepthPending_pGDInstructionState = true
        end
        self.layerManager:update(layer)
end


-- throws Exception
function GDInstructionState:initializeDepthOrder()
        local count = self.layerManager:getSize()
        if rawequal(count, 0) then
            return
        end
        local previous = require("java.lang.Integer").MAX_VALUE
        for i = 0, count - 1 do
            if java_instanceof(self.layerManager:getLayerAt(i), AllBinaryLayer) then
                local item = self.layerManager:getLayerAt(i)
                if item:getZP() > previous then
                    self.layerManager:update(item)
                else
                    previous = item:getZP()
                end
            end
        end
        self.initialDepthChecked_pGDInstructionState = true
        self.initialDepthPending_pGDInstructionState = false
end


-- throws Exception
function GDInstructionState:update(scene)
        if not (self.shadows:isEmpty()) then
            local trails = self.shadows:values():iterator()
            while trails:hasNext() do
                if trails:next():expired() then
                    trails:remove()
                end
            end
        end
        if self.initialDepthPending_pGDInstructionState then
            self:initializeDepthOrder()
        end
        self:resumeDueCalls()
        self.tweens:update(self.sceneMillis_pGDInstructionState)
        self:finishDragReturns()
        local now = require("java.lang.System").currentTimeMillis()
        for i = self.fades_pGDInstructionState:size() - 1, 0, -1 do
            if self.fades_pGDInstructionState:get(i):step(now) then
                self.fades_pGDInstructionState:remove(i)
            end
        end
        local response = nil
        while not rawequal(((function() local java_v = self.responses_pGDInstructionState:poll() response = java_v return java_v end)()), nil) do
            if rawequal(response.generation, self.generation_pGDInstructionState) then
                self.variables:set(scene, response.destination, response.body)
                for java_i_N164049, action in require("allbinary_java").each(response.continuation) do
                    action:process()
                end
            end
        end
end


-- throws Exception
function GDInstructionState:channel_j5(game, index, action, volume, seconds)
        seconds = seconds + 0.0
        if (("FadeMusicVolume") == action) or (("FadeSoundVolume") == action) then
            local channels = (function() if (("FadeSoundVolume") == action) then return game.soundChannels else return game.musicChannels end end)()
            if not (channels:containsKey(index)) then
                return
            end
            for j = self.fades_pGDInstructionState:size() - 1, 0, -1 do
                local current = self.fades_pGDInstructionState:get(j)
                if rawequal(current.channels, channels) and rawequal(current.index, index) then
                    self.fades_pGDInstructionState:remove(j)
                end
            end
            local fade = Fade.new(channels, index, volume, java_long((seconds * 1000.0)))
            if not (fade:step(require("java.lang.System").currentTimeMillis())) then
                self.fades_pGDInstructionState:add(fade)
            end
            return
        end
        local music = (("PauseMusicChannel") == action) or (("ResumeMusicChannel") == action)
        local sound = ((function() if music then return game.musicChannels else return game.soundChannels end end)()):get(index)
        if rawequal(sound, nil) then
            return
        end
        if (("PauseSoundCanal") == action) or (("PauseMusicChannel") == action) then
            if not (sound.paused) then
                sound.player:stop()
                sound.paused = true
            end
        elseif sound.paused then
            local pausedAt = sound.player:getMediaTime()
            if pausedAt > 0 then
                sound.player:setMediaTime(pausedAt)
                sound.player:getPlayerP():start()
            else
                sound.player:start()
            end
            sound.paused = false
        end
end
function GDInstructionState:channel(...)
    local count = select("#", ...)
    if count == 3 then return self:channel_j3(...) end
    if count == 5 then return self:channel_j5(...) end
    error("No method channel takes " .. count .. " arguments")
end
GDInstructionState.channel__jdispatcher = GDInstructionState.channel


function GDInstructionState:effects(layer)
        if not (self.effects_f:containsKey(layer)) then
            self.effects_f:put(layer, HashMap.new())
        end
        return self.effects_f:get(layer)
end


-- throws Exception
function GDInstructionState:deleteStorage(name, client)
        local storageFile = JSONPersistance.new(name)
        storageFile:loadAll(client)
        storageFile:deleteAll(client)
        self:unloadStorage(name)
end


function GDInstructionState:unloadStorage(name)
        self.storage_pGDInstructionState:remove(name)
end


-- throws Exception
function GDInstructionState:storeValue(name, record, path, value, client)
        local parent = record
        local begin = 0
        local slash = ((string.find(path, "/", 1, true) or 0) - 1)
        while slash >= 0 do
            local key = string.sub(path, (begin) + 1, slash)
            if not (parent:has(key)) then
                parent:put(key, JSONObject.new())
            end
            parent = parent:getJSONObject(key)
            begin = (((slash + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            slash = ((string.find(path, "/", (begin) + 1, true) or 0) - 1)
        end
        local key = string.sub(path, (begin) + 1)
        if parent:has(key) and not (java_instanceof(parent:get(key), JSONObject)) then
            parent:put(key, value)
        else
            if not (parent:has(key)) then
                parent:put(key, JSONObject.new())
            end
            parent:getJSONObject(key):put("value", value)
        end
        JSONPersistance.new(name):save(client, require("allbinary_java").to_string(record))
        self:refreshStorage(name, record)
end


function GDInstructionState:refreshStorage(name, record)
        if self.storage_pGDInstructionState:containsKey(name) then
            self.storage_pGDInstructionState:put(name, record)
        end
end


-- throws Exception
function GDInstructionState:load(name, client, cache)
        if not (cache) and self.storage_pGDInstructionState:containsKey(name) then
            return self.storage_pGDInstructionState:get(name)
        end
        local persistence = JSONPersistance.new(name)
        persistence:loadAll(client)
        local json = persistence:getJSONAsString()
        local result = (function() if (#json == 0) then return JSONObject.new() else return JSONTokener.new(json):nextValue() end end)()
        if cache then
            self.storage_pGDInstructionState:put(name, result)
        end
        return result
end


function GDInstructionState:request(url, body, method, contentType, result, error, continuation)
        local token = self.generation_pGDInstructionState
        local worker = require("java.lang.Thread").new((function()
            local java_outer_self = self
        local o = require("java.lang.Runnable").new and require("java.lang.Runnable").new() or setmetatable({}, {__index = require("java.lang.Runnable")})
            

            function o:run()
                local try_ok, try_error, try_value = pcall(function()
                    local connection = URL.new(url):openConnection()
                    local try_ok, try_error, try_value = pcall(function()
                        connection:setConnectTimeout(10000)
                        connection:setReadTimeout(15000)
                        connection:setRequestMethod((function() if rawequal(#method, 0) then return "GET" else return method end end)())
                        connection:setRequestProperty("Content-Type", (function() if rawequal(#contentType, 0) then return "application/x-www-form-urlencoded" else return contentType end end)())
                        if not rawequal(#body, 0) and not ((string.lower(("GET")) == string.lower(connection:getRequestMethod()))) then
                            connection:setDoOutput(true)
                            local output = connection:getOutputStream()
                            local try_ok, try_error, try_value = pcall(function()
                                output:write({string.byte(body, 1, -1)})
                            end)
                            do -- finally
                                output:close()
                            end
                            if not try_ok then error(try_error, 0) end
                        end
                        local input = connection:getInputStream()
                        local try_ok, try_error, try_value = pcall(function()
                            local data = require("java.io.ByteArrayOutputStream").new()
                            local buffer = java_typed_array("B", java_new_array(0, 4096))
                            local length = 0
                            while not rawequal(((function() local java_v = input:read(buffer) length = java_v return java_v end)()), -(1)) do
                                data:write(buffer, 0, length)
                            end
                            java_outer_self.responses_pGDInstructionState:add(Response.new(token, result, data:toString("UTF-8"), continuation))
                        end)
                        do -- finally
                            input:close()
                        end
                        if not try_ok then error(try_error, 0) end
                    end)
                    do -- finally
                        connection:disconnect()
                    end
                    if not try_ok then error(try_error, 0) end
                end)
                if not try_ok then
                    try_error = require("allbinary_java").throwable(try_error)
                    if require("allbinary_java").catches(try_error, "Exception") then
                        try_ok = true
                        local problem = try_error
                    java_outer_self.responses_pGDInstructionState:add(Response.new(token, error, require("allbinary_java").to_string(problem), continuation))
                    end
                end
                if not try_ok then error(try_error, 0) end
            end
            java_overload(o, "run", 0, nil, "")
            return o
        end)(), "GD request")
        worker:setDaemon(true)
        worker:start()
end

GDInstructionState.RETURN_TWEEN = "__CancellableDraggable"
GDInstructionState.orientationSource = OrientationSource.new()
GDInstructionState.NO_PHYSICS_POINTER = require("java.lang.Integer").MIN_VALUE

return GDInstructionState

