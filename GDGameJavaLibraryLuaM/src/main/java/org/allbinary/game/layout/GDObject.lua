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
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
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
local GDTurret = java_lazy("org.allbinary.game.layout.GDTurret")
local GDVideoTimeline = java_lazy("org.allbinary.game.layout.GDVideoTimeline")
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
    if self.placementDepthBase == nil then self.placementDepthBase = 0 end
    self.gdLayerName = ""
    self.sharedFrame = GDObject.NO_SHARED_FRAME
    if self.rotationP == nil then self.rotationP = 0.0 end
    if self.rotationZP == nil then self.rotationZP = 0.0 end
    if self.angleP == nil then self.angleP = 0 end
    if self.movement_angle == nil then self.movement_angle = 0 end
    self.scaleX = 1.0
    self.scaleY = 1.0
    self.initScaleX = 1.0
    self.initScaleY = 1.0
    self.customScale = 1.0
    if self.maskAnchorX == nil then self.maskAnchorX = 0.0 end
    if self.maskAnchorY == nil then self.maskAnchorY = 0.0 end
    if self.animation == nil then self.animation = 0 end
    self.video = GDVideoTimeline.EMPTY
    self.turrets_pGDObject = GDObject.NO_TURRETS
    self.timeScale = 1.0
    if self.animationMixingDuration == nil then self.animationMixingDuration = 0.0 end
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
    if self.remainderX_pGDObject == nil then self.remainderX_pGDObject = 0.0 end
    if self.remainderY_pGDObject == nil then self.remainderY_pGDObject = 0.0 end
    self.centeredParts = GDObject.NO_PARTS
    self.animationParts = GDObject.NO_ANIMATION_PARTS
    if self.orbitSurface == nil then self.orbitSurface = false end
    if self.boxOriginX == nil then self.boxOriginX = 0.0 end
    if self.boxOriginY == nil then self.boxOriginY = 0.0 end
    if self.centerAtOrigin_pGDObject == nil then self.centerAtOrigin_pGDObject = false end
    self.offsetX_pGDObject = (GDConfig.getInstance():getInverseScale() + 0.0)
    self.offsetY_pGDObject = 1.00
end


function GDObject:configureTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
        minimum = minimum + 0.0
        maximum = maximum + 0.0
        speedMax = speedMax + 0.0
        acceleration = acceleration + 0.0
        deceleration = deceleration + 0.0
        local configured = java_new_array(nil, ((((self.turrets_pGDObject.n or #self.turrets_pGDObject) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        table.move(self.turrets_pGDObject, (0) + 1, (0) + ((self.turrets_pGDObject.n or #self.turrets_pGDObject)), (0) + 1, configured)
        configured[(self.turrets_pGDObject.n or #self.turrets_pGDObject) + 1] = GDTurret.new(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
        self.turrets_pGDObject = configured
end


function GDObject:turret(name)
        for java_i_N67806, turret in require("allbinary_java").each(self.turrets_pGDObject) do
            if (turret.name_f == name) then
                return turret
            end
        end
        error(require("java.lang.IllegalArgumentException").new("Unknown turret " .. require("allbinary_java").to_string(name)), 0)
end


function GDObject:configureClip(frames, strip, rate, loop, volume)
        rate = rate + 0.0
        volume = volume + 0.0
        self.video = GDVideoTimeline.new(frames, strip, rate, loop, volume)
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


function GDObject:set_j4_1(unknown, x, y, zOrder)
        x = x + 0.0
        y = y + 0.0
        self:set(unknown, java_int(x), java_int(y), zOrder)
end


function GDObject:set_j4_2(unknown, x, y, zOrder)
        self.xP = x
        self.yP = y
        self.remainderX_pGDObject = 0.0
        self.remainderY_pGDObject = 0.0
        self.zOrder = zOrder
        self.placementDepthBase = 0
end
function GDObject:set(...)
    local count = select("#", ...)
    if count == 4 then return self:set_j4(...) end
    error("No method set takes " .. count .. " arguments")
end
GDObject.set__jdispatcher = GDObject.set
function GDObject:set_j4(...)
    local java_a1, java_a2, java_a3, java_a4 = ...
    if true and (java_a1 == nil or type(java_a1) == "string") and math.type(java_a2) == "integer" and math.type(java_a3) == "integer" and math.type(java_a4) == "integer" then return GDObject.set_j4_2(self, ...) end
    return GDObject.set_j4_1(self, ...)
end


function GDObject:updateScale(scaleX, scaleY)
        scaleX = scaleX + 0.0
        scaleY = scaleY + 0.0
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


function GDObject:hasEffect(name)
        return false
end


function GDObject:usesMultipleDirections()
        return false
end


function GDObject:Direction()
        return self:directionOrAngle()
end


function GDObject:Animation()
        return self.animation
end


function GDObject:directionOrAngle()
        local angle = self:Angle()
        if self:usesMultipleDirections() then
            local normalized = java_fmod(((java_fmod(angle, 360)) + 360), 360)
            return java_fmod((java_idiv((normalized + 22), 45)), 8)
        end
        return angle
end


function GDObject:ForceAngle()
        return self.forceAngle
end


function GDObject:animationFrameCount()
        return 0
end


function GDObject:setAnimationByIndex(index)
        return self:setAnimation(self:getAnimationFromIndex(index))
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


function GDObject:addX(change)
        change = change + 0.0
        self.remainderX_pGDObject = self.remainderX_pGDObject + (change)
        local delta = (((java_round_l(self.remainderX_pGDObject)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        self.remainderX_pGDObject = self.remainderX_pGDObject - (delta)
        self.xP = (((self.xP + (delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDObject:setX_j1_1(x)
        x = x + 0.0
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


function GDObject:addY(change)
        change = change + 0.0
        self.remainderY_pGDObject = self.remainderY_pGDObject + (change)
        local delta = (((java_round_l(self.remainderY_pGDObject)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        self.remainderY_pGDObject = self.remainderY_pGDObject - (delta)
        self.yP = (((self.yP + (delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDObject:setY_j1_1(y)
        y = y + 0.0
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


function GDObject:AngleToObject(other)
        return self:AngleToPosition(other:CenterX(), other:CenterY())
end


function GDObject:AngleToPosition(x, y)
        return (((java_round_l(math.deg(math.atan((((y - self:CenterY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((x - self:CenterX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDObject:BoundingBoxLeft()
        return self:X()
end


function GDObject:BoundingBoxBottom()
        return self:Y2()
end


function GDObject:BoundingBoxTop()
        return self:Y()
end


function GDObject:XFromAngleAndDistance(degrees, distance)
        degrees = degrees + 0.0
        distance = distance + 0.0
        return (self:CenterX() + 0.0) + distance * math.cos(math.rad(degrees))
end


function GDObject:YFromAngleAndDistance(degrees, distance)
        degrees = degrees + 0.0
        distance = distance + 0.0
        return (self:CenterY() + 0.0) + distance * math.sin(math.rad(degrees))
end


function GDObject:BoundingBoxCenterX()
        return self:CenterX()
end


function GDObject:BoundingBoxCenterY()
        return self:CenterY()
end


function GDObject:BoundingBoxRight()
        return self:X2()
end


function GDObject:ScaleX()
        return self.scaleX
end


function GDObject:ScaleY()
        return self.scaleY
end


function GDObject:collisionParts()
        return (function() if self.animation >= 0 and self.animation < (self.animationParts.n or #self.animationParts) then return self.animationParts[self.animation + 1] else return self.centeredParts end end)()
end


function GDObject:intersectsCenteredParts(box)
        if rawequal(self.scaleX, 0.0) or rawequal(self.scaleY, 0.0) then
            return false
        end
        local cx = ((box:X() + 0.0) + (box.width + 0.0) * 0.5 - box.boxOriginX * math.abs(box.scaleX) - (self:X() + 0.0)) / self.scaleX
        local cy = ((box:Y() + 0.0) + (box.height + 0.0) * 0.5 - box.boxOriginY * math.abs(box.scaleY) - (self:Y() + 0.0)) / self.scaleY
        local halfWidth = math.abs((box.width + 0.0) * 0.5 / self.scaleX)
        local halfHeight = math.abs((box.height + 0.0) * 0.5 / self.scaleY)
        for java_i_N73648, vertices in require("allbinary_java").each(self:collisionParts()) do
            local separated = false
            for edge = -(4), (vertices.n or #vertices) - 1, 2 do
                do
                local next = (function() if rawequal((((edge + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (vertices.n or #vertices)) then return 0 else return (((edge + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                local nx = (function() if edge < 0 then return ((function() if rawequal(edge, -(4)) then return 1 else return 0 end end)()) else return vertices[next + 1 + 1] - vertices[edge + 1 + 1] end end)()
                local ny = (function() if edge < 0 then return ((function() if rawequal(edge, -(2)) then return 1 else return 0 end end)()) else return vertices[edge + 1] - vertices[next + 1] end end)()
                if rawequal(nx, 0.0) and rawequal(ny, 0.0) then
                    goto continue_N73683
                end
                local radius = halfWidth * math.abs(nx) + halfHeight * math.abs(ny)
                local min = (require("java.lang.Double").POSITIVE_INFINITY + 0.0)
                local max = (require("java.lang.Double").NEGATIVE_INFINITY + 0.0)
                for point = 0, (vertices.n or #vertices) - 1, 2 do
                    local distance = (vertices[point + 1] - cx) * nx + (vertices[point + 1 + 1] - cy) * ny
                    min = java_fmin(min, distance)
                    max = java_fmax(max, distance)
                end
                if min > radius or max < -(radius) then
                    separated = true
                    break
                end
                end
                ::continue_N73683::
            end
            if not (separated) then
                return true
            end
        end
        return false
end


function GDObject:rotateAboutOrigin(originX, originY)
        originX = originX + 0.0
        originY = originY + 0.0
        self.centerAtOrigin_pGDObject = true
        local radians = math.rad(self:Angle())
        local cosine = math.cos(radians)
        local sine = math.sin(radians)
        local x = (self.width + 0.0) * 0.5 - originX
        local y = (self.height + 0.0) * 0.5 - originY
        self.boxOriginX = (self.width + 0.0) * 0.5 - (x * cosine - y * sine)
        self.boxOriginY = (self.height + 0.0) * 0.5 - (x * sine + y * cosine)
end


function GDObject:CenterX()
        return (function() if self.centerAtOrigin_pGDObject then return self:X() else return (((self:X() + java_idiv(self.width, 2) - java_int(((self.width + 0.0) * self.maskAnchorX))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
end


function GDObject:CenterY()
        return (function() if self.centerAtOrigin_pGDObject then return self:Y() else return (((self:Y() + java_idiv(self.height, 2) - java_int(((self.height + 0.0) * self.maskAnchorY))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
end


function GDObject:X2()
        return (((self.xP + self.width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDObject:Y2()
        return (((self.yP + self.height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDObject:PointX(point)
        local adjustedAngle = self.angleP
        while adjustedAngle > 359 do
            adjustedAngle = (((adjustedAngle - (360)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        while adjustedAngle < 0 do
            adjustedAngle = (((adjustedAngle + (360)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        local x = java_idiv(((((self.noDecimalTrigTable_pGDObject:cos(adjustedAngle) * ((((point:getX() - self.halfWidth_pGDObject - (java_idiv(self.halfWidth_pGDObject, 2))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.noDecimalTrigTable_pGDObject.SCALE)
        return java_int(((self.xP + 0.0) + ((x + 0.0) * self.offsetX_pGDObject) + (self.offsetBehavior_pGDObject:PointX(self.halfWidth_pGDObject) + 0.0)))
end


function GDObject:PointY(point)
        local adjustedAngle = self.angleP
        while adjustedAngle > 359 do
            adjustedAngle = (((adjustedAngle - (360)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        while adjustedAngle < 0 do
            adjustedAngle = (((adjustedAngle + (360)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        if point:getX() > self.halfWidth_pGDObject then
            local y = java_idiv(((((self.noDecimalTrigTable_pGDObject:sin(adjustedAngle) * ((((point:getY() - (java_idiv(self.halfHeight_pGDObject, 2))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.noDecimalTrigTable_pGDObject.SCALE)
            return java_int(((self.yP + 0.0) + ((y + 0.0) * self.offsetY_pGDObject) + (self.offsetBehavior_pGDObject:PointY(self.halfHeight_pGDObject) + 0.0)))
        else
            local y = java_idiv(((((self.noDecimalTrigTable_pGDObject:sin(adjustedAngle) * (((-(point:getY() - (java_idiv(self.halfHeight_pGDObject, 2)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.noDecimalTrigTable_pGDObject.SCALE)
            return java_int(((self.yP + 0.0) + ((y + 0.0) * self.offsetY_pGDObject) + (self.offsetBehavior_pGDObject:PointY(self.halfHeight_pGDObject) + 0.0)))
        end
end


function GDObject:setAngle_j1(angle)
        self.angleP = angle
end


function GDObject:setAngle_j2(angle, gameLayer)
        self.updateSinceSetAngle = false
        local adjustedAngle = angle
        while adjustedAngle > 359 do
            adjustedAngle = (((adjustedAngle - (360)) + 0x8000 & 0xFFFF) - 0x8000)
        end
        while adjustedAngle < 0 do
            adjustedAngle = (((adjustedAngle + (360)) + 0x8000 & 0xFFFF) - 0x8000)
        end
        local change = ((((adjustedAngle - self.angleP)) + 0x8000 & 0xFFFF) - 0x8000)
        self.angleP = adjustedAngle
        gameLayer:setRotation(change)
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
        value = value + 0.0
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
        return require("allbinary_java").to_string(stringBuilder:append(gdObjectStrings.GDOBJECT):append(CommonSeps.getInstance().COLON):append(self.name_f):append(commonSeps.SPACE):append(positionStrings.X_LABEL):appendint(self.xP):append(positionStrings.Y_LABEL):appendint(self.yP):append(commonLabels.WIDTH_LABEL):appendint(self.width):append(commonLabels.HEIGHT_LABEL):appendint(self.height))
end


function GDObject:toString()
        local commonSeps = CommonSeps.getInstance()
        local graphicsStrings = GraphicsStrings.getInstance()
        local positionStrings = PositionStrings.getInstance()
        local commonLabels = CommonLabels.getInstance()
        local gdObjectStrings = GDObjectStrings.getInstance()
        local stringBuilder = StringMaker.new()
        return require("allbinary_java").to_string(stringBuilder:append(gdObjectStrings.GDOBJECT):append(CommonSeps.getInstance().COLON):append(self.name_f):appendint(require("allbinary_java").hash_code(self)):append(commonSeps.SPACE):append(positionStrings.X_LABEL):appendint(self.xP):append(positionStrings.Y_LABEL):appendint(self.yP):append(commonSeps.SPACE):append(positionStrings.Z_LABEL):appendint(self.zOrder):append(commonSeps.SPACE):append(commonLabels.WIDTH_LABEL):appendint(self.width):append(commonSeps.SPACE):append(commonLabels.HEIGHT_LABEL):appendint(self.height):append(commonSeps.SPACE):append(commonLabels.WIDTH_LABEL):appendint(self.halfWidth_pGDObject):append(commonSeps.SPACE):append(commonLabels.HEIGHT_LABEL):appendint(self.halfHeight_pGDObject):append(commonSeps.SPACE):append(graphicsStrings.ANIMATION):appendint(self.animation):append(commonSeps.SPACE):append(graphicsStrings.ANGLE):append(commonSeps.COLON):appendint(self.angleP):append(commonSeps.SPACE):append(graphicsStrings.MOVEMENT_ANGLE):append(commonSeps.COLON):appendint(self.movement_angle):append(commonSeps.SPACE):append(graphicsStrings.ROTATION):append(commonSeps.COLON):appendfloat(self.rotationP):append(commonSeps.SPACE):append(graphicsStrings.OPACITY):append(commonSeps.COLON):appendfloat(self.opacity))
end
GDObject.__tostring = function(self) return self:toString() end

GDObject.NO_SHARED_FRAME = java_new_array(nil, 0)
GDObject.NO_TURRETS = java_new_array(nil, 0)
GDObject.NO_PARTS = java_new_array(nil, 0)
GDObject.NO_ANIMATION_PARTS = java_new_array(nil, 0)

return GDObject

