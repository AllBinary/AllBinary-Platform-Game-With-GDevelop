-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDShadowClones = {}
package.loaded["org.allbinary.game.canvas.GDShadowClones"] = GDShadowClones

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

local ArrayList = java_lazy("java.util.ArrayList")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDExtensionObjectList = java_lazy("org.allbinary.game.canvas.GDExtensionObjectList")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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

-- Per-emitter history in update frames, independent of render frequency. 
-- class table GDShadowClones is declared before the requires
GDShadowClones.__index = GDShadowClones
GDShadowClones.className = "GDShadowClones"
GDShadowClones.javaClassName = "org.allbinary.game.canvas.GDShadowClones"
local Pose = {}
    Pose.__index = Pose
    Pose.className = "Pose"
    Pose.javaClassName = "org.allbinary.game.canvas.GDShadowClones$Pose"
    GDShadowClones.Pose = Pose

    function Pose:_init_fields()
        if self.x_pPose == nil then self.x_pPose = 0 end
        if self.y_pPose == nil then self.y_pPose = 0 end
        if self.angle_pPose == nil then self.angle_pPose = 0 end
        if self.scaleX_pPose == nil then self.scaleX_pPose = 0.0 end
        if self.scaleY_pPose == nil then self.scaleY_pPose = 0.0 end
        if self.animation_pPose == nil then self.animation_pPose = 0 end
        if self.frame_pPose == nil then self.frame_pPose = 0 end
    end

    function Pose._jinit(self)
        Pose._init_fields(self)
        return self
    end

    function Pose.new()
        return Pose._jinit(setmetatable({}, Pose))
    end
    

    function Pose:read(owner)
            local anyType = owner.gdObject
            self.x_pPose = anyType:X()
            self.y_pPose = anyType:Y()
            self.angle_pPose = anyType:Angle()
            self.scaleX_pPose = anyType.scaleX
            self.scaleY_pPose = anyType.scaleY
            self.animation_pPose = anyType.animation
            self.frame_pPose = owner:getIndexedAnimationInterface():getFrame()
    end


function GDShadowClones:_init_fields()
    if self.owner_pGDShadowClones == nil then self.owner_pGDShadowClones = nil end
    self.clones_pGDShadowClones = ArrayList.new()
    self.history_pGDShadowClones = ArrayList.new()
    if self.head_pGDShadowClones == nil then self.head_pGDShadowClones = 0 end
end


function GDShadowClones._jinit(self, owner)
    GDShadowClones._init_fields(self)
        self.owner_pGDShadowClones = owner
    return self
end

function GDShadowClones.new(...)
    local self = setmetatable({}, GDShadowClones)
    GDShadowClones._jinit(self, ...)
    return self
end


-- throws Exception
function GDShadowClones:trim(count)
        while self.clones_pGDShadowClones:size() > count do
            local clone = self.clones_pGDShadowClones:remove(self.clones_pGDShadowClones:size() - 1)
            self.owner_pGDShadowClones.linkedGDGameLayerList:remove(clone)
            clone.linkedGDGameLayerList:remove(self.owner_pGDShadowClones)
            if not (clone:isDestroyed()) then
                clone:setDestroyed(true)
            end
        end
end


-- throws Exception
function GDShadowClones:expired()
        if not (self.owner_pGDShadowClones:isDestroyed()) then
            return false
        end
        self:trim(0)
        return true
end


function GDShadowClones.scale(value, end_, ratio, copyScale, copyFlip)
        value = value + 0.0
        end_ = end_ + 0.0
        ratio = ratio + 0.0
        local magnitude = (function() if not rawequal(end_, 1.0) then return math.abs(value) * (1.0 - ratio) + end_ * ratio else return (function() if copyScale then return math.abs(value) else return 1 end end)() end end)()
        return ((function() if copyFlip and value < 0.0 then return -(magnitude) else return magnitude end end)())
end


-- throws Exception
function GDShadowClones:animate(state, factory, count, gap, start, end_, targetScale, scaleX, scaleY, angle, animation, frame, horizontal, vertical)
        start = start + 0.0
        end_ = end_ + 0.0
        targetScale = targetScale + 0.0
        if count < 0 or gap < 0 or count * math.max(gap, 1) >= require("java.lang.Integer").MAX_VALUE then
            error(require("java.lang.IllegalArgumentException").new("Invalid shadow history size"), 0)
        end
        local source = self.owner_pGDShadowClones.gdObject
        local size = (((count * gap + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if not rawequal(self.history_pGDShadowClones:size(), size) then
            self.history_pGDShadowClones:clear()
            self.head_pGDShadowClones = 0
            for i = 0, size - 1 do
                local initial = Pose.new()
                initial:read(self.owner_pGDShadowClones)
                self.history_pGDShadowClones:add(initial)
            end
        end
        self.history_pGDShadowClones:get(self.head_pGDShadowClones):read(self.owner_pGDShadowClones)
        self:trim(count)
        local lastOpacity = java_fmax(end_, (start - end_) / (((((count + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0))
        local lastScale = java_fmax(targetScale, 1.0 / (((((count + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0))
        for i = 0, count - 1 do
            local pose = self.history_pGDShadowClones:get(java_irem(((((self.head_pGDShadowClones + size - (i + 1) * gap) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), size))
            if rawequal(self.clones_pGDShadowClones:size(), i) or self.clones_pGDShadowClones:get(i):isDestroyed() then
                local next = factory:create(state, pose.x_pPose, pose.y_pPose, source.gdLayerName)
                if rawequal(self.clones_pGDShadowClones:size(), i) then
                    self.clones_pGDShadowClones:add(next)
                else
                    self.owner_pGDShadowClones.linkedGDGameLayerList:remove(self.clones_pGDShadowClones:set(i, next))
                end
                self.owner_pGDShadowClones.linkedGDGameLayerList:add(next)
                next.linkedGDGameLayerList:add(self.owner_pGDShadowClones)
                next.gdObject.zOrder = (((source.zOrder - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                next:moveDXYZ(0, 0, (((next.gdObject.zOrder - next:getZP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                state:updateDepth(next)
            end
            local clone = self.clones_pGDShadowClones:get(i)
            local anyType = clone.gdObject
            local ratio = ((i + 0.0) + 1.0) / (count + 0.0)
            clone:setPosition(pose.x_pPose, pose.y_pPose, anyType.zOrder)
            anyType.opacity = (source.opacity * (start * (1.0 - ratio) + lastOpacity * ratio))
            anyType.scaleX = GDShadowClones.scale(pose.scaleX_pPose, lastScale, ratio, scaleX, horizontal)
            anyType.scaleY = GDShadowClones.scale(pose.scaleY_pPose, lastScale, ratio, scaleY, vertical)
            if angle then
                anyType:setAngle(pose.angle_pPose, clone)
            end
            if animation and anyType:setAnimationByIndex(pose.animation_pPose) then
                clone:resetAnimation()
            end
            if frame then
                clone:pauseAnimation()
                clone:changeFrame(pose.frame_pPose)
            end
            clone:updateGDObject(0)
        end
        self.head_pGDShadowClones = java_irem(((((self.head_pGDShadowClones + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), size)
end

return GDShadowClones

