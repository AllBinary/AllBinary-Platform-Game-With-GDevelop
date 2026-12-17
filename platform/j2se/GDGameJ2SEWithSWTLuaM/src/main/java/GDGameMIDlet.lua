-- Generated Code Do Not Modify

local GDGameMIDlet = {}
package.loaded["GDGameMIDlet"] = GDGameMIDlet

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

local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local ResourceUtil = java_lazy("org.allbinary.data.resource.ResourceUtil")
local GDGameSoftwareInfo = java_lazy("org.allbinary.game.canvas.GDGameSoftwareInfo")
local GameConfigurationCentral = java_lazy("org.allbinary.game.configuration.GameConfigurationCentral")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local GameFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.GameFeatureFactory")
local GraphicsFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.GraphicsFeatureFactory")
local InputFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.InputFeatureFactory")
local SensorFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.SensorFeatureFactory")
local AllMotionRecognizer = java_lazy("org.allbinary.input.motion.AllMotionRecognizer")
local BasicMotionGesturesHandler = java_lazy("org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler")
local GDGameMotionGestureListener = java_lazy("org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener")
local MotionGestureReceiveInterfaceFactory = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local EarlySoundsFactory = java_lazy("org.allbinary.media.audio.EarlySoundsFactory")
local Sounds = java_lazy("org.allbinary.media.audio.Sounds")
local DefaultGameInitializationListener = java_lazy("org.allbinary.game.init.DefaultGameInitializationListener")
local GameMotionGestureListener = java_lazy("org.allbinary.input.motion.gesture.observer.GameMotionGestureListener")
local GDGameClientInformationInterfaceFactory = java_lazy("org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory")
local GDGameSoundsFactory = java_lazy("org.allbinary.media.audio.GDGameSoundsFactory")
local MidletJOGLInterface = java_lazy("org.microemu.app.MidletJOGLInterface")
local GDGameBaseMIDlet = require("org.allbinary.game.GDGameMIDlet")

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

-- class table GDGameMIDlet is declared before the requires
GDGameMIDlet.__index = GDGameMIDlet
GDGameMIDlet.className = "GDGameMIDlet"
GDGameMIDlet.javaClassName = "GDGameMIDlet"
setmetatable(GDGameMIDlet, {__index = GDGameBaseMIDlet})
GDGameMIDlet.java_implements = " MidletJOGLInterface "
GDGameMIDlet.java_interfaces = function() return {MidletJOGLInterface} end

function GDGameMIDlet:_init_fields()
    self.DEVICE_ID = 0
    self.motionRecognizer = AllMotionRecognizer.new()
    self.dragged = false
end


function GDGameMIDlet._jinit(self)
    java_super_init(GDGameBaseMIDlet, self, GDGameClientInformationInterfaceFactory.getFactoryInstance())
    GDGameMIDlet._init_fields(self)
        -- super(...) made self above
        GDGameSoftwareInfo.setTempClientInformation(GDGameClientInformationInterfaceFactory.getFactoryInstance():getInstance())
        local motionGesturesHandler = self.motionRecognizer:getMotionGestureRecognizer():getMotionGesturesHandler()
        motionGesturesHandler:addListenerInterface(GameMotionGestureListener.new(MotionGestureReceiveInterfaceFactory.getInstance()))
        motionGesturesHandler:addListenerInterface(GDGameMotionGestureListener.new())
        DefaultGameInitializationListener.new()
    return self
end

function GDGameMIDlet.new(...)
    local self = setmetatable({}, GDGameMIDlet)
    GDGameMIDlet._jinit(self, ...)
    return self
end


function GDGameMIDlet:init()
        local try_ok, try_error, try_value = pcall(function()
            local logUtil = LogUtil.getInstance()
            logUtil:putF(self.commonStrings.START, self, self.commonStrings.INIT)
            ResourceUtil.getInstance():setClassLoader(require("java.lang.ClassLoader").getSystemClassLoader())
            local features = Features.getInstance()
            local gameFeatureFactory = GameFeatureFactory.getInstance()
            local inputFeatureFactory = InputFeatureFactory.getInstance()
            local graphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
            local sensorFeatureFactory = SensorFeatureFactory.getInstance()
            features:removeDefault(sensorFeatureFactory.ORIENTATION_SENSORS)
            features:addDefault(sensorFeatureFactory.NO_ORIENTATION)
            features:addDefault(graphicsFeatureFactory.IMAGE_GRAPHICS)
            features:addDefault(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
            features:addDefault(gameFeatureFactory.HEALTH_BARS)
            features:addDefault(gameFeatureFactory.DAMAGE_FLOATERS)
            features:addDefault(gameFeatureFactory.DROPPED_ITEMS)
            features:addDefault(gameFeatureFactory.SOUND)
            features:addDefault(inputFeatureFactory.MULTI_KEY_PRESS)
            features:addDefault(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
            local gameConfigurationCentral = GameConfigurationCentral.getInstance()
            local smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
            gameConfigurationCentral.VIBRATION:setDefaultValue(smallIntegerSingletonFactory:getAt(0))
            gameConfigurationCentral.VIBRATION:setDefault()
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL:setDefaultValue(smallIntegerSingletonFactory:getAt(4))
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL:setDefault()
            gameConfigurationCentral.SPEED:setDefaultValue(smallIntegerSingletonFactory:getAt(9))
            gameConfigurationCentral.SPEED:setDefault()
            gameConfigurationCentral.PLAYER_INPUT_WAIT:setDefaultValue(smallIntegerSingletonFactory:getAt(0))
            gameConfigurationCentral.PLAYER_INPUT_WAIT:setDefault()
            gameConfigurationCentral.SCALE:setDefaultValue(smallIntegerSingletonFactory:getAt(3))
            gameConfigurationCentral.SCALE:setDefault()
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
end
java_overload(GDGameMIDlet, "init", 0, nil, "")


function GDGameMIDlet:stopAll()
        local try_ok, try_error, try_value = pcall(function()
            Sounds.new(EarlySoundsFactory.getInstance()):stopAll()
            Sounds.new(GDGameSoundsFactory.getInstance()):stopAll()
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "stopAll", e)
        end
end
java_overload(GDGameMIDlet, "stopAll", 0, nil, "")


function GDGameMIDlet:mouseClicked(x, y, button)
end
java_overload(GDGameMIDlet, "mouseClicked", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" end, "INT:,INT:,INT:")


function GDGameMIDlet:mousePressed(x, y, button)
        local try_ok, try_error, try_value = pcall(function()
            self.motionRecognizer:processStartMotionEvent(x, y, self.DEVICE_ID, button)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "mousePressed", e)
        end
end
java_overload(GDGameMIDlet, "mousePressed", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" end, "INT:,INT:,INT:")


function GDGameMIDlet:mouseReleased(x, y, button)
        local try_ok, try_error, try_value = pcall(function()
            self.dragged = false
            self.motionRecognizer:processEndMotionEvent(x, y, self.DEVICE_ID, button)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "mouseReleased", e)
        end
end
java_overload(GDGameMIDlet, "mouseReleased", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" end, "INT:,INT:,INT:")


function GDGameMIDlet:mouseMoved(x, y, button)
        local try_ok, try_error, try_value = pcall(function()
            if self.dragged then
                self.motionRecognizer:processDraggedMotionEvent(x, y, self.DEVICE_ID, button)
            else
                self.motionRecognizer:processMovedMotionEvent(x, y, self.DEVICE_ID, button)
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "mouseMoved", e)
        end
end
java_overload(GDGameMIDlet, "mouseMoved", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" end, "INT:,INT:,INT:")


function GDGameMIDlet:mouseDragged(x, y, button)
        local try_ok, try_error, try_value = pcall(function()
            self.dragged = true
            self.motionRecognizer:processDraggedMotionEvent(x, y, self.DEVICE_ID, button)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "mouseDragged", e)
        end
end
java_overload(GDGameMIDlet, "mouseDragged", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" end, "INT:,INT:,INT:")


function GDGameMIDlet:mouseWheelMoved(x, y, button)
        local try_ok, try_error, try_value = pcall(function()
            self.motionRecognizer:processScrolledMotionEvent(x, y, self.DEVICE_ID, button)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "mouseWheelMoved", e)
        end
end
java_overload(GDGameMIDlet, "mouseWheelMoved", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" end, "INT:,INT:,INT:")



-- Java instance initializer: call this from the constructor
function GDGameMIDlet:_instance_init()
end


-- Java instance initializer: call this from the constructor
function GDGameMIDlet:_instance_init()
end

return GDGameMIDlet

