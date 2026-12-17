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
-- package org.allbinary.game.layout

local GDObject = {}
package.loaded["org.allbinary.game.layout.GDObject"] = GDObject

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDBehavior = java_lazy("org.allbinary.game.layer.behavior.GDBehavior")
local GDBehaviorUtil = java_lazy("org.allbinary.game.layer.behavior.GDBehaviorUtil")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local GraphicsStrings = java_lazy("org.allbinary.graphics.GraphicsStrings")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local NoDecimalTrigTable = java_lazy("org.allbinary.math.NoDecimalTrigTable")
local PositionStrings = java_lazy("org.allbinary.math.PositionStrings")
local CommonLabels = java_lazy("org.allbinary.string.CommonLabels")
local BaseOffsetBehavior = java_lazy("org.allbinary.game.layout.BaseOffsetBehavior")
local GDInitialVariables = java_lazy("org.allbinary.game.layout.GDInitialVariables")
local GDObjectStrings = java_lazy("org.allbinary.game.layout.GDObjectStrings")
local OffsetBehavior = java_lazy("org.allbinary.game.layout.OffsetBehavior")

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

-- class table GDObject is declared before the requires
GDObject.__index = GDObject
GDObject.className = "GDObject"
GDObject.javaClassName = "org.allbinary.game.layout.GDObject"

function GDObject:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.noDecimalTrigTable_pGDObject = NoDecimalTrigTable.getInstance()
    self.initialVariables = GDInitialVariables.getInstance()
    if self.name_f == nil then self.name_f = nil end
    if self.type == nil then self.type = nil end
    self.behaviorArray = java_new_array(nil, GDBehaviorUtil.getInstance().MAX)
    self.isBehaviorEnabledArray = java_new_array(false, 10)
    self.hasBehaviorArray = java_new_array(false, 10)
    if self.offsetBehavior_pGDObject == nil then self.offsetBehavior_pGDObject = nil end
    if self.xP == nil then self.xP = 0 end
    if self.yP == nil then self.yP = 0 end
    if self.zOrder == nil then self.zOrder = 0 end
    if self.rotationP == nil then self.rotationP = 0.0 end
    if self.rotationZP == nil then self.rotationZP = 0.0 end
    if self.angleP == nil then self.angleP = 0 end
    if self.movement_angle == nil then self.movement_angle = 0 end
    self.scaleX = 1.0
    self.scaleY = 1.0
    self.initScaleX = 1.0
    self.initScaleY = 1.0
    self.customScale = 1.0
    if self.animation == nil then self.animation = 0 end
    self.timeScale = 1.0
    self.opacity = 255.0
    self.basicColor = BasicColorFactory.getInstance().NULL_COLOR
    if self.widthAtInitialScale == nil then self.widthAtInitialScale = 0 end
    if self.heightAtInitialScale == nil then self.heightAtInitialScale = 0 end
    if self.width == nil then self.width = 0 end
    if self.height == nil then self.height = 0 end
    if self.halfWidth_pGDObject == nil then self.halfWidth_pGDObject = 0 end
    if self.halfHeight_pGDObject == nil then self.halfHeight_pGDObject = 0 end
    if self.updateSinceSetAngle == nil then self.updateSinceSetAngle = false end
    self.forceAngle = 0
    self.offsetX_pGDObject = GDConfig.getInstance():getInverseScale()
    self.offsetY_pGDObject = 1.00
end


function GDObject._jinit(self, width, height, name, type)
    GDObject._init_fields(self)
        self.name_f = name
        self.type = type
        self:updateSize(width, height)
        local features = Features.getInstance()
        local openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if features:isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features:isFeature(openGLFeatureFactory.OPENGL_3D) then
            self.offsetBehavior_pGDObject = BaseOffsetBehavior.getInstance()
        else
            self.offsetBehavior_pGDObject = OffsetBehavior.getInstance()
        end
    return self
end

function GDObject.new(...)
    local self = setmetatable({}, GDObject)
    GDObject._jinit(self, ...)
    return self
end


function GDObject:set(unknown, x, y, zOrder)
        self.xP = x
        self.yP = y
        self.zOrder = zOrder
end


function GDObject:updateScale(scaleX, scaleY)
        self.initScaleX = scaleX
        self.initScaleY = scaleY
        self:updateSize(java_int(((self.width + 0.0) * scaleX)), java_int(((self.height + 0.0) * scaleY)))
end


function GDObject:updateSize(width, height)
        self.width = width
        self.height = height
        self.halfWidth_pGDObject = java_idiv(width, 2)
        self.halfHeight_pGDObject = java_idiv(height, 2)
end


function GDObject:ForceAngle()
        return self.forceAngle
end


function GDObject:getAnimationFromIndex(index)
        return StringUtil.getInstance().EMPTY_STRING
end


function GDObject:getAnimation(animationName)
        error(require("java.lang.RuntimeException").new(), 0)
end


function GDObject:setAnimation(animationName)
        return false
end


function GDObject:Width(graphicsCanBeNull)
        return self.width
end


function GDObject:Height(graphicsCanBeNull)
        return self.height
end


function GDObject:setX_j1_1(x)
        self:setX(java_int(x))
end


function GDObject:setX_j1_2(x)
        self.xP = x
end
function GDObject:setX(...)
    local count = select("#", ...)
    if count == 1 then return self:setX_j1(...) end
    error("No method setX takes " .. count .. " arguments")
end
GDObject.setX__jdispatcher = GDObject.setX
function GDObject:setX_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDObject.setX_j1_2(self, ...) end
    return GDObject.setX_j1_1(self, ...)
end


function GDObject:setY_j1_1(y)
        self:setY(java_int(y))
end


function GDObject:setY_j1_2(y)
        self.yP = y
end
function GDObject:setY(...)
    local count = select("#", ...)
    if count == 1 then return self:setY_j1(...) end
    error("No method setY takes " .. count .. " arguments")
end
GDObject.setY__jdispatcher = GDObject.setY
function GDObject:setY_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDObject.setY_j1_2(self, ...) end
    return GDObject.setY_j1_1(self, ...)
end


function GDObject:X()
        return self.xP
end


function GDObject:Y()
        return self.yP
end


function GDObject:X2()
        return self.xP + self.width
end


function GDObject:Y2()
        return self.yP + self.height
end


function GDObject:PointX(point)
        local adjustedAngle = self.angleP
        while adjustedAngle > 359 do
            adjustedAngle = adjustedAngle - (360)
        end
        while adjustedAngle < 0 do
            adjustedAngle = adjustedAngle + (360)
        end
        local x = java_idiv(java_int((self.noDecimalTrigTable_pGDObject:cos(adjustedAngle) * (point:getX() - self.halfWidth_pGDObject - (java_idiv(self.halfWidth_pGDObject, 2))))), self.noDecimalTrigTable_pGDObject.SCALE)
        return java_int(((self.xP + 0.0) + ((x + 0.0) * self.offsetX_pGDObject) + self.offsetBehavior_pGDObject:PointX(self.halfWidth_pGDObject)))
end


function GDObject:PointY(point)
        local adjustedAngle = self.angleP
        while adjustedAngle > 359 do
            adjustedAngle = adjustedAngle - (360)
        end
        while adjustedAngle < 0 do
            adjustedAngle = adjustedAngle + (360)
        end
        if point:getX() > self.halfWidth_pGDObject then
            local y = java_idiv(java_int((self.noDecimalTrigTable_pGDObject:sin(adjustedAngle) * (point:getY() - (java_idiv(self.halfHeight_pGDObject, 2))))), self.noDecimalTrigTable_pGDObject.SCALE)
            return java_int(((self.yP + 0.0) + ((y + 0.0) * self.offsetY_pGDObject) + self.offsetBehavior_pGDObject:PointY(self.halfHeight_pGDObject)))
        else
            local y = java_idiv(java_int((self.noDecimalTrigTable_pGDObject:sin(adjustedAngle) * -(point:getY() - (java_idiv(self.halfHeight_pGDObject, 2))))), self.noDecimalTrigTable_pGDObject.SCALE)
            return java_int(((self.yP + 0.0) + ((y + 0.0) * self.offsetY_pGDObject) + self.offsetBehavior_pGDObject:PointY(self.halfHeight_pGDObject)))
        end
end


function GDObject:setAngle_j1(angle)
        self.angleP = angle
end


function GDObject:setAngle_j2(angle, gameLayer)
        self.updateSinceSetAngle = false
        local adjustedAngle = angle
        while adjustedAngle > 359 do
            adjustedAngle = ((java_int(adjustedAngle - 360) + 0x8000 & 0xFFFF) - 0x8000)
        end
        while adjustedAngle < 0 do
            adjustedAngle = ((java_int(adjustedAngle + 360) + 0x8000 & 0xFFFF) - 0x8000)
        end
        self.angleP = adjustedAngle
        gameLayer:setRotation(adjustedAngle)
end
function GDObject:setAngle(...)
    local count = select("#", ...)
    if count == 1 then return self:setAngle_j1(...) end
    if count == 2 then return self:setAngle_j2(...) end
    error("No method setAngle takes " .. count .. " arguments")
end
GDObject.setAngle__jdispatcher = GDObject.setAngle


function GDObject:Angle_j1(gameLayer)
        return self.angleP
end


function GDObject:Angle_j0()
        return self.angleP
end
function GDObject:Angle(...)
    local count = select("#", ...)
    if count == 1 then return self:Angle_j1(...) end
    if count == 0 then return self:Angle_j0(...) end
    error("No method Angle takes " .. count .. " arguments")
end
GDObject.Angle__jdispatcher = GDObject.Angle


function GDObject:Variable_j1_1(value)
        return value
end


function GDObject:Variable_j1_2(value)
        return value
end
function GDObject:Variable(...)
    local count = select("#", ...)
    if count == 1 then return self:Variable_j1(...) end
    error("No method Variable takes " .. count .. " arguments")
end
GDObject.Variable__jdispatcher = GDObject.Variable
function GDObject:Variable_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDObject.Variable_j1_1(self, ...) end
    return GDObject.Variable_j1_2(self, ...)
end


function GDObject:VariableChildCount_j1_1(array)
        return (array.n or #array)
end


function GDObject:VariableChildCount_j1_2(array)
        return (array.n or #array)
end
function GDObject:VariableChildCount(...)
    local count = select("#", ...)
    if count == 1 then return self:VariableChildCount_j1(...) end
    error("No method VariableChildCount takes " .. count .. " arguments")
end
GDObject.VariableChildCount__jdispatcher = GDObject.VariableChildCount
function GDObject:VariableChildCount_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == "I") and (java_a1[1] == nil or math.type(java_a1[1]) == "integer"))) then return GDObject.VariableChildCount_j1_1(self, ...) end
    return GDObject.VariableChildCount_j1_2(self, ...)
end


function GDObject:ObjectName()
        return self.name_f
end


function GDObject:reset()
end


function GDObject:getBehavior(index)
        return self.behaviorArray[index + 1]
end


function GDObject:toShortString()
        local commonSeps = CommonSeps.getInstance()
        local gdObjectStrings = GDObjectStrings.getInstance()
        local positionStrings = PositionStrings.getInstance()
        local commonLabels = CommonLabels.getInstance()
        local stringBuilder = StringMaker.new()
        return tostring(stringBuilder:append(gdObjectStrings.GDOBJECT):append(CommonSeps.getInstance().COLON):append(self.name_f):append(commonSeps.SPACE):append(positionStrings.X_LABEL):appendint(self.xP):append(positionStrings.Y_LABEL):appendint(self.yP):append(commonLabels.WIDTH_LABEL):appendint(self.width):append(commonLabels.HEIGHT_LABEL):appendint(self.height))
end


function GDObject:toString()
        local commonSeps = CommonSeps.getInstance()
        local graphicsStrings = GraphicsStrings.getInstance()
        local positionStrings = PositionStrings.getInstance()
        local commonLabels = CommonLabels.getInstance()
        local gdObjectStrings = GDObjectStrings.getInstance()
        local stringBuilder = StringMaker.new()
        return tostring(stringBuilder:append(gdObjectStrings.GDOBJECT):append(CommonSeps.getInstance().COLON):append(self.name_f):appendint(require("allbinary_java").hash_code(self)):append(commonSeps.SPACE):append(positionStrings.X_LABEL):appendint(self.xP):append(positionStrings.Y_LABEL):appendint(self.yP):append(commonSeps.SPACE):append(positionStrings.Z_LABEL):appendint(self.zOrder):append(commonSeps.SPACE):append(commonLabels.WIDTH_LABEL):appendint(self.width):append(commonSeps.SPACE):append(commonLabels.HEIGHT_LABEL):appendint(self.height):append(commonSeps.SPACE):append(commonLabels.WIDTH_LABEL):appendint(self.halfWidth_pGDObject):append(commonSeps.SPACE):append(commonLabels.HEIGHT_LABEL):appendint(self.halfHeight_pGDObject):append(commonSeps.SPACE):append(graphicsStrings.ANIMATION):appendint(self.animation):append(commonSeps.SPACE):append(graphicsStrings.ANGLE):append(commonSeps.COLON):appendint(self.angleP):append(commonSeps.SPACE):append(graphicsStrings.MOVEMENT_ANGLE):append(commonSeps.COLON):appendint(self.movement_angle):append(commonSeps.SPACE):append(graphicsStrings.ROTATION):append(commonSeps.COLON):appendfloat(self.rotationP):append(commonSeps.SPACE):append(graphicsStrings.OPACITY):append(commonSeps.COLON):appendfloat(self.opacity))
end
GDObject.__tostring = function(self) return self:toString() end

return GDObject

