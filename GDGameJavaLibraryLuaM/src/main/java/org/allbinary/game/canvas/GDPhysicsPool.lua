-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPhysicsPool = {}
package.loaded["org.allbinary.game.canvas.GDPhysicsPool"] = GDPhysicsPool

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
local AABB = java_lazy("org.jbox2d.collision.AABB")
local Collision = java_lazy("org.jbox2d.collision.Collision")
local Distance = java_lazy("org.jbox2d.collision.Distance")
local TimeOfImpact = java_lazy("org.jbox2d.collision.TimeOfImpact")
local Mat22 = java_lazy("org.jbox2d.common.Mat22")
local Mat33 = java_lazy("org.jbox2d.common.Mat33")
local Rot = java_lazy("org.jbox2d.common.Rot")
local Vec2 = java_lazy("org.jbox2d.common.Vec2")
local Vec3 = java_lazy("org.jbox2d.common.Vec3")
local World = java_lazy("org.jbox2d.dynamics.World")
local Contact = java_lazy("org.jbox2d.dynamics.contacts.Contact")
local IDynamicStack = java_lazy("org.jbox2d.pooling.IDynamicStack")
local IWorldPool = java_lazy("org.jbox2d.pooling.IWorldPool")
local DefaultWorldPool = java_lazy("org.jbox2d.pooling.normal.DefaultWorldPool")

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

-- Keep solver scratch objects scoped to one Box2D step. 
-- class table GDPhysicsPool is declared before the requires
GDPhysicsPool.__index = GDPhysicsPool
GDPhysicsPool.className = "GDPhysicsPool"
GDPhysicsPool.javaClassName = "org.allbinary.game.canvas.GDPhysicsPool"
GDPhysicsPool.java_implements = " IWorldPool "
GDPhysicsPool.java_interfaces = function() return {IWorldPool} end

function GDPhysicsPool:_init_fields()
    self.pool_pGDPhysicsPool = DefaultWorldPool.new(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE)
    self.rotationStack_pGDPhysicsPool = ArrayList.new()
    self.vectorStack_pGDPhysicsPool = ArrayList.new()
    if self.rotations_pGDPhysicsPool == nil then self.rotations_pGDPhysicsPool = 0 end
    if self.vectors_pGDPhysicsPool == nil then self.vectors_pGDPhysicsPool = 0 end
end

function GDPhysicsPool._jinit(self)
    GDPhysicsPool._init_fields(self)
    return self
end

function GDPhysicsPool.new()
    return GDPhysicsPool._jinit(setmetatable({}, GDPhysicsPool))
end


function GDPhysicsPool:step(world, seconds, velocityIterations, positionIterations)
        seconds = seconds + 0.0
        local startRotations = self.rotations_pGDPhysicsPool
        local startVectors = self.vectors_pGDPhysicsPool
        world:step(seconds, velocityIterations, positionIterations)
        if self.rotations_pGDPhysicsPool > startRotations then
            self:pushRot((((self.rotations_pGDPhysicsPool - startRotations) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end
        if self.vectors_pGDPhysicsPool > startVectors then
            self:pushVec2((((self.vectors_pGDPhysicsPool - startVectors) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end
end


function GDPhysicsPool:popRot()
        if rawequal(self.rotations_pGDPhysicsPool, self.rotationStack_pGDPhysicsPool:size()) then
            self.rotationStack_pGDPhysicsPool:add(Rot.new())
        end
        return self.rotationStack_pGDPhysicsPool:get((function() local java_v = self.rotations_pGDPhysicsPool self.rotations_pGDPhysicsPool = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)())
end


function GDPhysicsPool:pushRot(count)
        if count < 0 or count > self.rotations_pGDPhysicsPool then
            error(require("java.lang.IllegalArgumentException").new("Rotation pool underflow"), 0)
        end
        self.rotations_pGDPhysicsPool = (((self.rotations_pGDPhysicsPool - (count)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDPhysicsPool:popVec2()
        if rawequal(self.vectors_pGDPhysicsPool, self.vectorStack_pGDPhysicsPool:size()) then
            self.vectorStack_pGDPhysicsPool:add(Vec2.new())
        end
        return self.vectorStack_pGDPhysicsPool:get((function() local java_v = self.vectors_pGDPhysicsPool self.vectors_pGDPhysicsPool = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)())
end


function GDPhysicsPool:popVec2Array(count)
        local values = java_new_array(nil, count)
        for index = 0, count - 1 do
            values[index + 1] = self:popVec2()
        end
        return values
end


function GDPhysicsPool:pushVec2(count)
        if count < 0 or count > self.vectors_pGDPhysicsPool then
            error(require("java.lang.IllegalArgumentException").new("Vector pool underflow"), 0)
        end
        self.vectors_pGDPhysicsPool = (((self.vectors_pGDPhysicsPool - (count)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDPhysicsPool:getPolyContactStack()
        return self.pool_pGDPhysicsPool:getPolyContactStack()
end


function GDPhysicsPool:getCircleContactStack()
        return self.pool_pGDPhysicsPool:getCircleContactStack()
end


function GDPhysicsPool:getPolyCircleContactStack()
        return self.pool_pGDPhysicsPool:getPolyCircleContactStack()
end


function GDPhysicsPool:getEdgeCircleContactStack()
        return self.pool_pGDPhysicsPool:getEdgeCircleContactStack()
end


function GDPhysicsPool:getEdgePolyContactStack()
        return self.pool_pGDPhysicsPool:getEdgePolyContactStack()
end


function GDPhysicsPool:getChainCircleContactStack()
        return self.pool_pGDPhysicsPool:getChainCircleContactStack()
end


function GDPhysicsPool:getChainPolyContactStack()
        return self.pool_pGDPhysicsPool:getChainPolyContactStack()
end


function GDPhysicsPool:popVec3()
        return self.pool_pGDPhysicsPool:popVec3()
end


function GDPhysicsPool:popVec3Array(count)
        return self.pool_pGDPhysicsPool:popVec3Array(count)
end


function GDPhysicsPool:pushVec3(count)
        self.pool_pGDPhysicsPool:pushVec3(count)
end


function GDPhysicsPool:popMat22()
        return self.pool_pGDPhysicsPool:popMat22()
end


function GDPhysicsPool:popMat22Array(count)
        return self.pool_pGDPhysicsPool:popMat22Array(count)
end


function GDPhysicsPool:pushMat22(count)
        self.pool_pGDPhysicsPool:pushMat22(count)
end


function GDPhysicsPool:popMat33()
        return self.pool_pGDPhysicsPool:popMat33()
end


function GDPhysicsPool:pushMat33(count)
        self.pool_pGDPhysicsPool:pushMat33(count)
end


function GDPhysicsPool:popAABB()
        return self.pool_pGDPhysicsPool:popAABB()
end


function GDPhysicsPool:popAABBArray(count)
        return self.pool_pGDPhysicsPool:popAABBArray(count)
end


function GDPhysicsPool:pushAABB(count)
        self.pool_pGDPhysicsPool:pushAABB(count)
end


function GDPhysicsPool:getCollision()
        return self.pool_pGDPhysicsPool:getCollision()
end


function GDPhysicsPool:getTimeOfImpact()
        return self.pool_pGDPhysicsPool:getTimeOfImpact()
end


function GDPhysicsPool:getDistance()
        return self.pool_pGDPhysicsPool:getDistance()
end


function GDPhysicsPool:getFloatArray(count)
        return self.pool_pGDPhysicsPool:getFloatArray(count)
end


function GDPhysicsPool:getIntArray(count)
        return self.pool_pGDPhysicsPool:getIntArray(count)
end


function GDPhysicsPool:getVec2Array(count)
        return self.pool_pGDPhysicsPool:getVec2Array(count)
end

return GDPhysicsPool

