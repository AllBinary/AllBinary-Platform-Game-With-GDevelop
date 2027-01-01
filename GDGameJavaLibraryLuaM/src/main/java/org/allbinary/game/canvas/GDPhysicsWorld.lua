-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPhysicsWorld = {}
package.loaded["org.allbinary.game.canvas.GDPhysicsWorld"] = GDPhysicsWorld

local Config = {}
local Entry = {}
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
local HashMap = java_lazy("java.util.HashMap")
local IdentityHashMap = java_lazy("java.util.IdentityHashMap")
local Iterator = java_lazy("java.util.Iterator")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local CircleShape = java_lazy("org.jbox2d.collision.shapes.CircleShape")
local PolygonShape = java_lazy("org.jbox2d.collision.shapes.PolygonShape")
local Vec2 = java_lazy("org.jbox2d.common.Vec2")
local Body = java_lazy("org.jbox2d.dynamics.Body")
local BodyDef = java_lazy("org.jbox2d.dynamics.BodyDef")
local BodyType = java_lazy("org.jbox2d.dynamics.BodyType")
local FixtureDef = java_lazy("org.jbox2d.dynamics.FixtureDef")
local World = java_lazy("org.jbox2d.dynamics.World")
local FrictionJointDef = java_lazy("org.jbox2d.dynamics.joints.FrictionJointDef")
local GearJointDef = java_lazy("org.jbox2d.dynamics.joints.GearJointDef")
local Joint = java_lazy("org.jbox2d.dynamics.joints.Joint")
local PrismaticJoint = java_lazy("org.jbox2d.dynamics.joints.PrismaticJoint")
local RevoluteJoint = java_lazy("org.jbox2d.dynamics.joints.RevoluteJoint")
local WheelJoint = java_lazy("org.jbox2d.dynamics.joints.WheelJoint")
local MouseJoint = java_lazy("org.jbox2d.dynamics.joints.MouseJoint")
local MouseJointDef = java_lazy("org.jbox2d.dynamics.joints.MouseJointDef")
local RevoluteJointDef = java_lazy("org.jbox2d.dynamics.joints.RevoluteJointDef")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDPhysicsContacts = java_lazy("org.allbinary.game.canvas.GDPhysicsContacts")
local GDPhysicsJointSettings = java_lazy("org.allbinary.game.canvas.GDPhysicsJointSettings")
local GDPhysicsJoints = java_lazy("org.allbinary.game.canvas.GDPhysicsJoints")
local GDPhysicsPool = java_lazy("org.allbinary.game.canvas.GDPhysicsPool")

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

-- One Box2D world per active scene. Only layouts with Physics2 request this class. 
-- class table GDPhysicsWorld is declared before the requires
GDPhysicsWorld.__index = GDPhysicsWorld
GDPhysicsWorld.className = "GDPhysicsWorld"
GDPhysicsWorld.javaClassName = "org.allbinary.game.canvas.GDPhysicsWorld"
-- class table Config is declared before the requires
    Config.__index = Config
    Config.className = "Config"
    Config.javaClassName = "org.allbinary.game.canvas.GDPhysicsWorld$Config"
    GDPhysicsWorld.Config = Config

    function Config:_init_fields()
        self.activationName = ""
        self.body_f = BodyDef.new()
        self.fixture = FixtureDef.new()
        self.anchors = HashMap.new()
        if self.circle == nil then self.circle = false end
        if self.width == nil then self.width = 0.0 end
        if self.height == nil then self.height = 0.0 end
        if self.offsetX == nil then self.offsetX = 0.0 end
        if self.offsetY == nil then self.offsetY = 0.0 end
        if self.draggable == nil then self.draggable = false end
        self.button = "Left"
        if self.force_f == nil then self.force_f = 0.0 end
        if self.frequency == nil then self.frequency = 0.0 end
        if self.damping_f == nil then self.damping_f = 0.0 end
    end

    function Config._jinit(self)
        Config._init_fields(self)
        return self
    end

    function Config.new()
        return Config._jinit(setmetatable({}, Config))
    end

-- class table Entry is declared before the requires
    Entry.__index = Entry
    Entry.className = "Entry"
    Entry.javaClassName = "org.allbinary.game.canvas.GDPhysicsWorld$Entry"
    GDPhysicsWorld.Entry = Entry

    function Entry:_init_fields()
        if self.body_f == nil then self.body_f = nil end
        if self.config == nil then self.config = nil end
        if self.x == nil then self.x = 0 end
        if self.y == nil then self.y = 0 end
        if self.angle == nil then self.angle = 0 end
        if self.seen == nil then self.seen = 0 end
        if self.dragId == nil then self.dragId = 0 end
        self.dragPointer = GDInstructionState.NO_PHYSICS_POINTER
        if self.trackingContacts == nil then self.trackingContacts = false end
        self.contacts = GDPhysicsContacts.new()
    end
    

    function Entry._jinit(self, body, config, anyType)
        Entry._init_fields(self)
            self.body_f = body
            self.config = config
            self.x = anyType:X()
            self.y = anyType:Y()
            self.angle = anyType:Angle()
        return self
    end

    function Entry.new(...)
        local self = setmetatable({}, Entry)
        Entry._jinit(self, ...)
        return self
    end

-- collision filtering, while a bounded impulse follows the requested relative pose.
    local Drive = {}
    Drive.__index = Drive
    Drive.className = "Drive"
    Drive.javaClassName = "org.allbinary.game.canvas.GDPhysicsWorld$Drive"
    GDPhysicsWorld.Drive = Drive

    function Drive:_init_fields()
        if self.offset == nil then self.offset = nil end
        if self.angle == nil then self.angle = 0.0 end
        if self.force_f == nil then self.force_f = 0.0 end
        if self.torque_f == nil then self.torque_f = 0.0 end
        if self.correction == nil then self.correction = 0.0 end
    end
    

    function Drive._jinit(self, data, scale)
        Drive._init_fields(self)
            scale = scale + 0.0
            self.offset = Vec2.of(data:n(3) / scale, data:n(4) / scale)
            self.angle = math.rad(data:n(5))
            self.force_f = java_fmax(0, data:n(6))
            self.torque_f = java_fmax(0, data:n(7))
            self.correction = (function() if rawequal(#data:p(8), 0) then return 0.3 else return java_fmax(0, java_fmin(1, data:n(8))) end end)()
        return self
    end

    function Drive.new(...)
        local self = setmetatable({}, Drive)
        Drive._jinit(self, ...)
        return self
    end
    

    function Drive:step(joint, dt)
            dt = dt + 0.0
            local a = joint:getBodyA()
            local b = joint:getBodyB()
            local target = a:getWorldPoint(self.offset)
            local error = target:sub(b:getPosition())
            local desired = error:mulLocal(self.correction / dt):addLocal(a:getLinearVelocityFromWorldPoint(target)):subLocal(b:getLinearVelocity())
            local speed = desired:normalize()
            local arm = Vec2.cross(target:sub(a:getWorldCenter()), desired)
            local inverse = a.m_invMass + b.m_invMass + arm * arm * a.m_invI
            if inverse > 0.0 and speed > 0.0 then
                local impulse = desired:mulLocal(java_fmin(self.force_f * dt, speed / inverse))
                b:applyLinearImpulse(impulse, b:getWorldCenter())
                a:applyLinearImpulse(impulse:negate(), target)
            end
            local angularInverse = a.m_invI + b.m_invI
            if angularInverse > 0.0 then
                local delta = (a:getAngle() + self.angle - b:getAngle() + 0.0)
                local required = (delta * self.correction / dt + a:getAngularVelocity() - b:getAngularVelocity()) / angularInverse
                local impulse = java_fmax(-(self.torque_f) * dt, java_fmin(self.torque_f * dt, required))
                b:applyAngularImpulse(impulse)
                a:applyAngularImpulse(-(impulse))
            end
    end


function GDPhysicsWorld:_init_fields()
    self.pool_pGDPhysicsWorld = GDPhysicsPool.new()
    self.world_pGDPhysicsWorld = World.withPool(Vec2.of(0, 9.8), self.pool_pGDPhysicsWorld)
    self.fixed_pGDPhysicsWorld = self.world_pGDPhysicsWorld:createBody(BodyDef.new())
    self.bodies_pGDPhysicsWorld = IdentityHashMap.new()
    self.contactQueries_pGDPhysicsWorld = ArrayList.new()
    self.joints_pGDPhysicsWorld = HashMap.new()
    self.cameraTargets_pGDPhysicsWorld = HashMap.new()
    self.templates_pGDPhysicsWorld = HashMap.new()
    if self.sequence_pGDPhysicsWorld == nil then self.sequence_pGDPhysicsWorld = 0 end
    self.scale_pGDPhysicsWorld = 100.0
    self.rate_pGDPhysicsWorld = 1.0
    if self.frame_pGDPhysicsWorld == nil then self.frame_pGDPhysicsWorld = 0 end
    self.drives_pGDPhysicsWorld = IdentityHashMap.new()
    self.inverseStep_pGDPhysicsWorld = 60.0
end

function GDPhysicsWorld._jinit(self)
    GDPhysicsWorld._init_fields(self)
    return self
end

function GDPhysicsWorld.new()
    return GDPhysicsWorld._jinit(setmetatable({}, GDPhysicsWorld))
end


function GDPhysicsWorld:followCamera(name, layer)
        self.cameraTargets_pGDPhysicsWorld:put(name, layer)
end


function GDPhysicsWorld:timeScale_j0()
        return self.rate_pGDPhysicsWorld
end


function GDPhysicsWorld:timeScale_j1(rate)
        rate = rate + 0.0
        if rate >= 0.0 then
            self.rate_pGDPhysicsWorld = rate
        end
end
function GDPhysicsWorld:timeScale(...)
    local count = select("#", ...)
    if count == 0 then return self:timeScale_j0(...) end
    if count == 1 then return self:timeScale_j1(...) end
    error("No method timeScale takes " .. count .. " arguments")
end
GDPhysicsWorld.timeScale__jdispatcher = GDPhysicsWorld.timeScale


function GDPhysicsWorld:gravity(x, y)
        x = x + 0.0
        y = y + 0.0
        self.world_pGDPhysicsWorld:setGravity(Vec2.of(x, y))
        for java_i_N67280, entry in require("allbinary_java").each(self.bodies_pGDPhysicsWorld:values()) do
            entry.body_f:setAwake(true)
        end
end


function GDPhysicsWorld:ready()
        return self.frame_pGDPhysicsWorld > 0
end


function GDPhysicsWorld:restorePlacement(layer)
        if not (self.bodies_pGDPhysicsWorld:containsKey(layer)) then
            return
        end
        local entry = self.bodies_pGDPhysicsWorld:get(layer)
        local anyType = layer.gdObject
        entry.x = anyType:X()
        entry.y = anyType:Y()
        entry.angle = anyType:Angle()
        entry.body_f:setTransform(self:center(anyType), math.rad(entry.angle))
        entry.body_f:setLinearVelocity(Vec2.new())
        entry.body_f:setAngularVelocity(0)
        entry.body_f:setAwake(true)
end


function GDPhysicsWorld:begin(scale, gravityX, gravityY)
        scale = scale + 0.0
        gravityX = gravityX + 0.0
        gravityY = gravityY + 0.0
        self.cameraTargets_pGDPhysicsWorld:clear()
        if rawequal(self.frame_pGDPhysicsWorld, 0) then
            self.scale_pGDPhysicsWorld = (function() if scale > 0.0 then return scale else return 100 end end)()
            self.world_pGDPhysicsWorld:setGravity(Vec2.of(gravityX, gravityY))
            self.world_pGDPhysicsWorld:setAutoClearForces(false)
        end
        self.frame_pGDPhysicsWorld = (((self.frame_pGDPhysicsWorld + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


-- throws Exception
function GDPhysicsWorld:bind(layers, name, bodyType, shape, width, height, offsetX, offsetY, density, friction, restitution, gravityScale, linearDamping, angularDamping, fixedRotation, bullet, canSleep, category, mask, draggable, button, force, frequency, damping)
        width = width + 0.0
        height = height + 0.0
        offsetX = offsetX + 0.0
        offsetY = offsetY + 0.0
        density = density + 0.0
        friction = friction + 0.0
        restitution = restitution + 0.0
        gravityScale = gravityScale + 0.0
        linearDamping = linearDamping + 0.0
        angularDamping = angularDamping + 0.0
        force = force + 0.0
        frequency = frequency + 0.0
        damping = damping + 0.0
        if not (self.templates_pGDPhysicsWorld:containsKey(name)) then
            local config = Config.new()
            config.body_f.type = (function() if (("Static") == bodyType) then return BodyType.STATIC else return (function() if (("Kinematic") == bodyType) then return BodyType.KINEMATIC else return BodyType.DYNAMIC end end)() end end)()
            config.body_f.bullet = bullet
            config.body_f.fixedRotation = fixedRotation
            config.body_f.allowSleep = canSleep
            config.body_f.gravityScale = gravityScale
            config.body_f.linearDamping = linearDamping
            config.body_f.angularDamping = angularDamping
            config.fixture.filter.categoryBits = category
            config.fixture.filter.maskBits = mask
            config.fixture.density = java_fmax(0, density)
            config.fixture.friction = java_fmax(0, friction)
            config.fixture.restitution = java_fmax(0, restitution)
            config.circle = (("Circle") == shape)
            config.width = width
            config.height = height
            config.offsetX = offsetX
            config.offsetY = offsetY
            config.draggable = draggable
            config.button = button
            config.force_f = force
            config.frequency = frequency
            config.damping_f = damping
            self.templates_pGDPhysicsWorld:put(name, config)
        end
        for i = 0, layers:size() - 1 do
            do
            local layer = layers:get(i)
            if layer:isDestroyed() then
                goto continue_N70525
            end
            local entry = self:attach(layer, name)
            local anyType = layer.gdObject
            entry.seen = self.frame_pGDPhysicsWorld
            if not rawequal(entry.x, anyType:X()) or not rawequal(entry.y, anyType:Y()) or not rawequal(entry.angle, anyType:Angle()) then
                entry.body_f:setTransform(self:center(anyType), math.rad(anyType:Angle()))
                entry.body_f:setAwake(true)
            end
            end
            ::continue_N70525::
        end
end


function GDPhysicsWorld:configureActivation(anyType, behavior)
        do local java_o = self.templates_pGDPhysicsWorld:get(anyType) java_o.activationName = behavior end
end


function GDPhysicsWorld:anchor(anyType, point, x, y)
        x = x + 0.0
        y = y + 0.0
        if rawequal(self.frame_pGDPhysicsWorld, 1) then
            self.templates_pGDPhysicsWorld:get(anyType).anchors:put(point, Vec2.of(x, y))
        end
end


function GDPhysicsWorld:hasAnchor(layer, name)
        return self.bodies_pGDPhysicsWorld:containsKey(layer) and (self.bodies_pGDPhysicsWorld:get(layer).config.anchors:containsKey(name) or (string.lower(("Centre")) == string.lower(name)) or (string.lower(("Center")) == string.lower(name)))
end


function GDPhysicsWorld:anchorValue(layer, name, horizontal)
        local entry = self.bodies_pGDPhysicsWorld:get(layer)
        local anyType = layer.gdObject
        if not (entry.config.anchors:containsKey(name)) then
            return ((function() if horizontal then return anyType:CenterX() else return anyType:CenterY() end end)() + 0.0)
        end
        local point = entry.config.anchors:get(name)
        local local_ = self:point(point.x * math.abs(anyType.scaleX) - (anyType.width + 0.0) * 0.5, point.y * math.abs(anyType.scaleY) - (anyType.height + 0.0) * 0.5)
        local worldPoint = entry.body_f:getWorldPoint(local_)
        return self.scale_pGDPhysicsWorld * ((function() if horizontal then return worldPoint.x else return worldPoint.y end end)())
end


function GDPhysicsWorld:point(x, y)
        x = x + 0.0
        y = y + 0.0
        return Vec2.of((x / self.scale_pGDPhysicsWorld), (y / self.scale_pGDPhysicsWorld))
end


function GDPhysicsWorld:center(anyType)
        return self:point((anyType:X() + 0.0) + (anyType.width + 0.0) * 0.5, (anyType:Y() + 0.0) + (anyType.height + 0.0) * 0.5)
end


function GDPhysicsWorld:attach(layer, name)
        if self.bodies_pGDPhysicsWorld:containsKey(layer) then
            return self.bodies_pGDPhysicsWorld:get(layer)
        end
        local config = self.templates_pGDPhysicsWorld:get(name)
        if rawequal(config, nil) then
            error(require("java.lang.IllegalStateException").new("Missing Physics2 definition " .. require("allbinary_java").to_string(name)), 0)
        end
        local anyType = layer.gdObject
        config.body_f.position:set(self:center(anyType))
        config.body_f.angle = math.rad(anyType:Angle())
        local body = self.world_pGDPhysicsWorld:createBody(config.body_f)
        if config.circle then
            local circle = CircleShape.new()
            circle.m_p:set(self:point(config.offsetX, config.offsetY))
            local radius = (function() if config.width > 0.0 then return config.width else return (((((anyType.width + anyType.height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * 0.25 end end)()
            circle.m_radius = (java_fmax(0.1, radius) / self.scale_pGDPhysicsWorld)
            config.fixture.shape = circle
        else
            local rectangle = PolygonShape.new()
            local w = (function() if config.width > 0.0 then return config.width else return anyType.width end end)()
            local h = (function() if config.height > 0.0 then return config.height else return anyType.height end end)()
            rectangle:setAsOrientedBox((java_fmax(0.1, w) * 0.5 / self.scale_pGDPhysicsWorld), (java_fmax(0.1, h) * 0.5 / self.scale_pGDPhysicsWorld), self:point(config.offsetX, config.offsetY), 0)
            config.fixture.shape = rectangle
        end
        body:createFixture(config.fixture)
        local entry = Entry.new(body, config, anyType)
        entry.seen = self.frame_pGDPhysicsWorld
        self.bodies_pGDPhysicsWorld:put(layer, entry)
        return entry
end


-- throws Exception
function GDPhysicsWorld:connect(type, first, second, data)
        if rawequal(first, second) then
            return 0
        end
        local a = self:body(first)
        local b = self:body(second)
        if (type == "Physics2::AddMotorJoint") then
            local link = FrictionJointDef.new()
            link.bodyA = a
            link.bodyB = b
            link.collideConnected = GDPhysicsJoints.enabled(data:p(9))
            local drive = Drive.new(data, self.scale_pGDPhysicsWorld)
            local handle = self.world_pGDPhysicsWorld:createJoint(link)
            self.drives_pGDPhysicsWorld:put(handle, drive)
            return self:add(handle)
        end
        return self:add(self.world_pGDPhysicsWorld:createJoint(GDPhysicsJoints.create(type, a, b, data, self.scale_pGDPhysicsWorld)))
end


-- throws Exception
function GDPhysicsWorld:gear(data)
        local first = self.joints_pGDPhysicsWorld:get(java_int(data:n(2)))
        local second = self.joints_pGDPhysicsWorld:get(java_int(data:n(3)))
        if rawequal(first, second) or not (java_instanceof(first, RevoluteJoint) or java_instanceof(first, PrismaticJoint)) or not (java_instanceof(second, RevoluteJoint) or java_instanceof(second, PrismaticJoint)) then
            return 0
        end
        local gear = GearJointDef.new()
        gear.joint1 = first
        gear.joint2 = second
        gear.bodyA = first:getBodyB()
        gear.bodyB = second:getBodyB()
        gear.ratio = (function() if rawequal(#data:p(4), 0) then return 1 else return data:n(4) end end)()
        gear.collideConnected = GDPhysicsJoints.enabled(data:p(5))
        return self:add(self.world_pGDPhysicsWorld:createJoint(gear))
end


function GDPhysicsWorld:sleeping(layer)
        return self.bodies_pGDPhysicsWorld:containsKey(layer) and not (self:body(layer):isAwake())
end


function GDPhysicsWorld:firstJointBody(layer, id)
        return self.joints_pGDPhysicsWorld:containsKey(id) and self.bodies_pGDPhysicsWorld:containsKey(layer) and rawequal(self.joints_pGDPhysicsWorld:get(id):getBodyA(), self:body(layer))
end


-- throws Exception
function GDPhysicsWorld:changeGravityY(data)
        self:gravity(self.world_pGDPhysicsWorld:getGravity().x, data:speedValue(self.world_pGDPhysicsWorld:getGravity().y, 2))
end


function GDPhysicsWorld:jointValue(property, id)
        local joint = self.joints_pGDPhysicsWorld:get(id)
        if self.drives_pGDPhysicsWorld:containsKey(joint) then
            local drive = self.drives_pGDPhysicsWorld:get(joint)
            if (("MotorJointOffsetX") == property) then
                return drive.offset.x * self.scale_pGDPhysicsWorld
            end
            if (("MotorJointOffsetY") == property) then
                return drive.offset.y * self.scale_pGDPhysicsWorld
            end
            if (("MotorJointAngularOffset") == property) then
                return math.deg(drive.angle)
            end
            if (("MotorJointMaxForce") == property) then
                return drive.force_f
            end
            if (("MotorJointMaxTorque") == property) then
                return drive.torque_f
            end
            if (("MotorJointCorrectionFactor") == property) then
                return drive.correction
            end
            return 0.0
        end
        return GDPhysicsJointSettings.read(self.joints_pGDPhysicsWorld, joint, property, self.scale_pGDPhysicsWorld, self.inverseStep_pGDPhysicsWorld)
end


-- throws Exception
function GDPhysicsWorld:adjustJoint(type, data)
        local id = java_int(data:n(2))
        if not (self.joints_pGDPhysicsWorld:containsKey(id)) then
            return
        end
        local joint = self.joints_pGDPhysicsWorld:get(id)
        local property = string.sub(type, (#("Physics2::")) + 1)
        joint:getBodyA():setAwake(true)
        joint:getBodyB():setAwake(true)
        if (string.sub(property, 1, #"Enable") == "Enable") then
            local enabled = GDPhysicsJoints.enabled(data:p(3))
            if java_instanceof(joint, RevoluteJoint) then
                if (property == "EnableRevoluteJointLimits") then
                    ;(joint):enableLimit(enabled)
                elseif (property == "EnableRevoluteJointMotor") then
                    ;(joint):enableMotor(enabled)
                end
            elseif java_instanceof(joint, PrismaticJoint) then
                if (property == "EnablePrismaticJointLimits") then
                    ;(joint):enableLimit(enabled)
                elseif (property == "EnablePrismaticJointMotor") then
                    ;(joint):enableMotor(enabled)
                end
            elseif java_instanceof(joint, WheelJoint) and (property == "EnableWheelJointMotor") then
                ;(joint):enableMotor(enabled)
            end
        elseif (property == "RevoluteJointLimits") and java_instanceof(joint, RevoluteJoint) then
            local lower = math.rad(data:n(3))
            local upper = math.rad(data:n(4))
            if lower <= upper then
                ;(joint):setLimits(lower, upper)
            end
        elseif (property == "PrismaticJointLimits") and java_instanceof(joint, PrismaticJoint) then
            local lower = data:n(3) / self.scale_pGDPhysicsWorld
            local upper = data:n(4) / self.scale_pGDPhysicsWorld
            if lower <= upper then
                ;(joint):setLimits(lower, upper)
            end
        elseif self.drives_pGDPhysicsWorld:containsKey(joint) then
            local drive = self.drives_pGDPhysicsWorld:get(joint)
            if (property == "MotorJointOffset") then
                drive.offset:setXY(data:n(3) / self.scale_pGDPhysicsWorld, data:n(4) / self.scale_pGDPhysicsWorld)
            else
                local value = data:speedValue(self:jointValue(property, id), 3)
                if (property == "MotorJointMaxForce") and value >= 0.0 then
                    drive.force_f = value
                elseif (property == "MotorJointMaxTorque") and value >= 0.0 then
                    drive.torque_f = value
                elseif (property == "MotorJointCorrectionFactor") and value >= 0.0 and value <= 1.0 then
                    drive.correction = value
                elseif (property == "MotorJointAngularOffset") then
                    drive.angle = math.rad(value)
                end
            end
        else
            GDPhysicsJointSettings.update(joint, property, data:speedValue(self:jointValue(property, id), 3), self.scale_pGDPhysicsWorld)
        end
end


function GDPhysicsWorld:add(joint)
        local id = (function() local java_v = (((self.sequence_pGDPhysicsWorld + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) self.sequence_pGDPhysicsWorld = java_v return java_v end)()
        self.joints_pGDPhysicsWorld:put(id, joint)
        joint:getBodyB():setAwake(true)
        return id
end


function GDPhysicsWorld:mouse(layer, x, y, force, frequency, damping)
        x = x + 0.0
        y = y + 0.0
        force = force + 0.0
        frequency = frequency + 0.0
        damping = damping + 0.0
        local joint = MouseJointDef.new()
        joint.bodyA = self.fixed_pGDPhysicsWorld
        joint.bodyB = self:attach(layer, layer.gdObject.name_f).body_f
        joint.target:set(self:point(x, y))
        joint.maxForce = java_fmax(0, force)
        joint.frequencyHz = (function() if frequency > 0.0 then return frequency else return 1 end end)()
        joint.dampingRatio = java_fmax(0, damping)
        return self:add(self.world_pGDPhysicsWorld:createJoint(joint))
end


function GDPhysicsWorld:target(id, x, y)
        x = x + 0.0
        y = y + 0.0
        if java_instanceof(self.joints_pGDPhysicsWorld:get(id), MouseJoint) then
            ;(self.joints_pGDPhysicsWorld:get(id)):setTarget(self:point(x, y))
        end
end


function GDPhysicsWorld:remove(id)
        if self.joints_pGDPhysicsWorld:containsKey(id) then
            local joint = self.joints_pGDPhysicsWorld:remove(id)
            self.drives_pGDPhysicsWorld:remove(joint)
            self.world_pGDPhysicsWorld:destroyJoint(joint)
        end
end


function GDPhysicsWorld:pivot(layer, x, y, limit, reference, lower, upper, motor, speed, torque)
        x = x + 0.0
        y = y + 0.0
        reference = reference + 0.0
        lower = lower + 0.0
        upper = upper + 0.0
        speed = speed + 0.0
        torque = torque + 0.0
        local joint = RevoluteJointDef.new()
        joint:initialize(self.fixed_pGDPhysicsWorld, self:attach(layer, layer.gdObject.name_f).body_f, self:point(x, y))
        joint.referenceAngle = math.rad(reference)
        joint.enableLimit = limit
        joint.lowerAngle = math.rad(lower)
        joint.upperAngle = math.rad(upper)
        joint.enableMotor = motor
        joint.motorSpeed = math.rad(speed)
        joint.maxMotorTorque = torque
        return self:add(self.world_pGDPhysicsWorld:createJoint(joint))
end


function GDPhysicsWorld:reactionForce(id)
        if not (self.joints_pGDPhysicsWorld:containsKey(id)) then
            return 0.0
        end
        local force = Vec2.new()
        self.joints_pGDPhysicsWorld:get(id):getReactionForce(60, force)
        return (force:length() + 0.0)
end


function GDPhysicsWorld:body(layer)
        return self:attach(layer, layer.gdObject.name_f).body_f
end


function GDPhysicsWorld:stationary(layer)
        return rawequal(self:body(layer):getType(), BodyType.STATIC)
end


function GDPhysicsWorld:stationaryMode(layer)
        self:body(layer):setType(BodyType.STATIC)
end


function GDPhysicsWorld:fixedRotation(layer, fixed)
        local body = self:body(layer)
        if not rawequal(body:isFixedRotation(), fixed) then
            if fixed then
                body:setAngularVelocity(0)
            end
            body:setFixedRotation(fixed)
            body:setAwake(true)
        end
end


function GDPhysicsWorld:resizeCircle(layer, diameter)
        local entry = self.bodies_pGDPhysicsWorld:get(layer)
        if rawequal(entry, nil) or not (entry.config.circle) then
            return
        end
        local circle = CircleShape.new()
        circle.m_p:set(self:point(entry.config.offsetX, entry.config.offsetY))
        circle.m_radius = (java_fmax(0.1, (diameter + 0.0) * 0.5) / self.scale_pGDPhysicsWorld)
        entry.config.fixture.shape = circle
        entry.body_f:destroyFixture(entry.body_f:getFixtureList())
        entry.body_f:createFixture(entry.config.fixture)
        entry.body_f:setTransform(self:center(layer.gdObject), entry.body_f:getAngle())
end


function GDPhysicsWorld:velocity_j2(layer, velocityX)
        local v = self:body(layer):getLinearVelocity()
        return ((function() if velocityX then return v.x else return v.y end end)()) * self.scale_pGDPhysicsWorld
end


function GDPhysicsWorld:velocity_j3(layer, x, y)
        x = x + 0.0
        y = y + 0.0
        local body = self:body(layer)
        body:setLinearVelocity(self:point(x, y))
        body:setAwake(true)
end
function GDPhysicsWorld:velocity(...)
    local count = select("#", ...)
    if count == 2 then return self:velocity_j2(...) end
    if count == 3 then return self:velocity_j3(...) end
    error("No method velocity takes " .. count .. " arguments")
end
GDPhysicsWorld.velocity__jdispatcher = GDPhysicsWorld.velocity


function GDPhysicsWorld:damping_j1(layer)
        return self:body(layer):getLinearDamping()
end


function GDPhysicsWorld:damping_j2(layer, value)
        value = value + 0.0
        self:body(layer):setLinearDamping(java_fmax(0, value))
end
function GDPhysicsWorld:damping(...)
    local count = select("#", ...)
    if count == 1 then return self:damping_j1(...) end
    if count == 2 then return self:damping_j2(...) end
    error("No method damping takes " .. count .. " arguments")
end
GDPhysicsWorld.damping__jdispatcher = GDPhysicsWorld.damping


function GDPhysicsWorld:torque(layer, value)
        value = value + 0.0
        self:body(layer):applyTorque(value)
end


function GDPhysicsWorld:dragging(layer)
        return self.bodies_pGDPhysicsWorld:containsKey(layer) and self.bodies_pGDPhysicsWorld:get(layer).dragId > 0
end


function GDPhysicsWorld:release(layer)
        if self:dragging(layer) then
            local entry = self.bodies_pGDPhysicsWorld:get(layer)
            self:remove(entry.dragId)
            entry.dragId = 0
        end
end


function GDPhysicsWorld:dragButton(layer, name)
        if self.bodies_pGDPhysicsWorld:containsKey(layer) then
            do local java_o = self.bodies_pGDPhysicsWorld:get(layer).config java_o.button = name end
        end
end


function GDPhysicsWorld:dragSetting(layer, property, value)
        value = value + 0.0
        if not (self.bodies_pGDPhysicsWorld:containsKey(layer)) then
            return
        end
        local config = self.bodies_pGDPhysicsWorld:get(layer).config
        if (("SetMaxForce") == property) then
            config.force_f = value
        end
        if (("SetFrequency") == property) then
            config.frequency = value
        end
        if (("SetDamping") == property) then
            config.damping_f = value
        end
end


function GDPhysicsWorld:mass(layer)
        if not (self.bodies_pGDPhysicsWorld:containsKey(layer)) and not (self.templates_pGDPhysicsWorld:containsKey(layer.gdObject.name_f)) then
            return 0.0
        end
        local body = self:body(layer)
        body:setAwake(true)
        return body:getMass()
end


function GDPhysicsWorld:massCenter(layer, horizontal)
        if not (self.bodies_pGDPhysicsWorld:containsKey(layer)) and not (self.templates_pGDPhysicsWorld:containsKey(layer.gdObject.name_f)) then
            return ((function() if horizontal then return layer.gdObject:CenterX() else return layer.gdObject:CenterY() end end)() + 0.0)
        end
        local center = self:body(layer):getWorldCenter()
        return ((function() if horizontal then return center.x else return center.y end end)()) * self.scale_pGDPhysicsWorld
end


function GDPhysicsWorld:impulseToward(layer, magnitude, x, y, px, py)
        magnitude = magnitude + 0.0
        x = x + 0.0
        y = y + 0.0
        px = px + 0.0
        py = py + 0.0
        local position = self:body(layer):getPosition()
        local angle = math.atan(y / self.scale_pGDPhysicsWorld - position.y, x / self.scale_pGDPhysicsWorld - position.x)
        self:impulseAt(layer, magnitude * math.cos(angle), magnitude * math.sin(angle), px, py)
end


function GDPhysicsWorld:impulseAt(layer, x, y, px, py)
        x = x + 0.0
        y = y + 0.0
        px = px + 0.0
        py = py + 0.0
        self:body(layer):applyLinearImpulse(Vec2.of(x, y), self:point(px, py))
end


function GDPhysicsWorld:forceAt(layer, x, y, px, py)
        x = x + 0.0
        y = y + 0.0
        px = px + 0.0
        py = py + 0.0
        self:body(layer):applyForce(Vec2.of(x, y), self:point(px, py))
end


function GDPhysicsWorld:dynamic(layer)
        self:attach(layer, layer.gdObject.name_f).body_f:setType(BodyType.DYNAMIC)
end


function GDPhysicsWorld:force(layer, strength, x, y, px, py)
        strength = strength + 0.0
        x = x + 0.0
        y = y + 0.0
        px = px + 0.0
        py = py + 0.0
        local body = self:attach(layer, layer.gdObject.name_f).body_f
        local direction = self:point(x, y):sub(body:getPosition())
        if direction:normalize() > 0.0 then
            body:applyForce(direction:mulLocal(strength), self:point(px, py))
        end
end


function GDPhysicsWorld:touching_j3_1(layer, others, started)
        for java_i_N89815, other in require("allbinary_java").each(others) do
            if self:touching(layer, other, started) then
                return true
            end
        end
        return false
end


function GDPhysicsWorld:touching_j3_2(layer, other, started)
        if not (self.bodies_pGDPhysicsWorld:containsKey(layer)) then
            return false
        end
        local entry = self.bodies_pGDPhysicsWorld:get(layer)
        if not (entry.trackingContacts) then
            entry.trackingContacts = true
            entry.contacts:sample(entry.body_f)
        end
        return self.bodies_pGDPhysicsWorld:containsKey(other) and entry.contacts:touching(self.bodies_pGDPhysicsWorld:get(other).body_f, started)
end
function GDPhysicsWorld:touching(...)
    local count = select("#", ...)
    if count == 3 then return self:touching_j3(...) end
    error("No method touching takes " .. count .. " arguments")
end
GDPhysicsWorld.touching__jdispatcher = GDPhysicsWorld.touching
function GDPhysicsWorld:touching_j3(...)
    local java_a1, java_a2, java_a3 = ...
    if true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and (java_a2 == nil or java_is(java_a2, "ArrayList")) and type(java_a3) == "boolean" then return GDPhysicsWorld.touching_j3_1(self, ...) end
    return GDPhysicsWorld.touching_j3_2(self, ...)
end


-- throws Exception
function GDPhysicsWorld:step(state, elapsed)
        self.contactQueries_pGDPhysicsWorld:clear()
        local it = self.bodies_pGDPhysicsWorld:keySet():iterator()
        while it:hasNext() do
            do
            local layer = it:next()
            local entry = self.bodies_pGDPhysicsWorld:get(layer)
            if rawequal(entry.seen, self.frame_pGDPhysicsWorld) and not (layer:isDestroyed()) then
                local anyType = layer.gdObject
                local moved = (not rawequal(entry.x, anyType:X()) or not rawequal(entry.y, anyType:Y())) and state.eventForces:speed(layer) > 0.0
                if moved or not rawequal(entry.angle, anyType:Angle()) then
                    local position = (function() if moved then return self:center(anyType) else return entry.body_f:getPosition() end end)()
                    entry.body_f:setTransform(position, math.rad(anyType:Angle()))
                    entry.body_f:setAwake(true)
                end
            end
            if not rawequal(entry.seen, self.frame_pGDPhysicsWorld) or layer:isDestroyed() then
                local joints = self.joints_pGDPhysicsWorld:values():iterator()
                while joints:hasNext() do
                    local joint = joints:next()
                    if rawequal(joint:getBodyB(), entry.body_f) or rawequal(joint:getBodyA(), entry.body_f) then
                        self.drives_pGDPhysicsWorld:remove(joint)
                        joints:remove()
                    end
                end
                self.world_pGDPhysicsWorld:destroyBody(entry.body_f)
                it:remove()
                goto continue_N90553
            end
            local config = entry.config
            if #config.activationName > 0 then
                local active = state:enabled(layer, config.activationName)
                if not rawequal(entry.body_f:isActive(), active) then
                    if active then
                        entry.body_f:setTransform(self:center(layer.gdObject), math.rad(layer.gdObject:Angle()))
                        entry.body_f:setAwake(true)
                    end
                    entry.body_f:setActive(active)
                end
                if not (active) then
                    if entry.dragId > 0 then
                        self:remove(entry.dragId)
                        entry.dragId = 0
                    end
                    entry.contacts:begin(entry.body_f)
                    goto continue_N90553
                end
            end
            if entry.trackingContacts then
                self.contactQueries_pGDPhysicsWorld:add(entry)
            end
            if not (config.draggable) then
                goto continue_N90553
            end
            if rawequal(entry.dragId, 0) and state.touchStarted and state:pointerDown(config.button) then
                entry.dragPointer = state:physicsPress(layer)
                if not rawequal(entry.dragPointer, GDInstructionState.NO_PHYSICS_POINTER) then
                    entry.dragId = self:mouse(layer, state:physicsPointer(layer, entry.dragPointer, true, true), state:physicsPointer(layer, entry.dragPointer, true, false), config.force_f, config.frequency, config.damping_f)
                end
            end
            if entry.dragId > 0 then
                if state:pointerDown(config.button) and state:physicsHeld(entry.dragPointer) then
                    self:target(entry.dragId, state:physicsPointer(layer, entry.dragPointer, false, true), state:physicsPointer(layer, entry.dragPointer, false, false))
                else
                    self:remove(entry.dragId)
                    entry.dragId = 0
                end
            end
            end
            ::continue_N90553::
        end
        if elapsed <= 0 then
            return
        end
        if rawequal(self.rate_pGDPhysicsWorld, 0.0) then
            self.world_pGDPhysicsWorld:clearForces()
            return
        end
        local seconds = ((math.min(100, elapsed) + 0.0) * self.rate_pGDPhysicsWorld / 1000.0)
        for java_i_N93268, entry in require("allbinary_java").each(self.contactQueries_pGDPhysicsWorld) do
            entry.contacts:begin(entry.body_f)
        end
        local steps = math.min(60, math.max(1, java_int(math.ceil(seconds * 60.0))))
        for frameIndex = 0, steps - 1 do
            if not (self.drives_pGDPhysicsWorld:isEmpty()) then
                for java_i_N93527, joint in require("allbinary_java").each(self.drives_pGDPhysicsWorld:keySet()) do
                    self.drives_pGDPhysicsWorld:get(joint):step(joint, seconds / (steps + 0.0))
                end
            end
            if seconds > 0.0 then
                self.inverseStep_pGDPhysicsWorld = (steps + 0.0) / seconds
            end
            self.pool_pGDPhysicsWorld:step(self.world_pGDPhysicsWorld, seconds / (steps + 0.0), 8, 4)
            for java_i_N93799, entry in require("allbinary_java").each(self.contactQueries_pGDPhysicsWorld) do
                entry.contacts:sample(entry.body_f)
            end
        end
        self.world_pGDPhysicsWorld:clearForces()
        for java_i_N93987, layer in require("allbinary_java").each(self.bodies_pGDPhysicsWorld:keySet()) do
            do
            local entry = self.bodies_pGDPhysicsWorld:get(layer)
            if not (entry.body_f:isActive()) or rawequal(entry.body_f:getType(), BodyType.STATIC) then
                goto continue_N93987
            end
            local anyType = layer.gdObject
            local position = entry.body_f:getPosition()
            entry.x = java_round_i(position.x * self.scale_pGDPhysicsWorld - (anyType.width + 0.0) * 0.5)
            entry.y = java_round_i(position.y * self.scale_pGDPhysicsWorld - (anyType.height + 0.0) * 0.5)
            entry.angle = (((java_round_l(java_fmod(math.deg(entry.body_f:getAngle()), 360.0))) + 0x8000 & 0xFFFF) - 0x8000)
            layer:setPosition(entry.x, entry.y, layer:getZP())
            if not rawequal(entry.angle, anyType:Angle()) then
                anyType:setAngle(entry.angle, layer)
            end
            layer:updateGDObject(elapsed)
            entry.angle = anyType:Angle()
            end
            ::continue_N93987::
        end
        for java_i_N94866, camera in require("allbinary_java").each(self.cameraTargets_pGDPhysicsWorld:keySet()) do
            local target = self.cameraTargets_pGDPhysicsWorld:get(camera)
            if self.bodies_pGDPhysicsWorld:containsKey(target) and not (target:isDestroyed()) then
                local focus = target.gdObject
                local util = GDUtil.getInstance()
                state:centerWorldView(camera, (((focus:X() + java_idiv(focus.width, 2) - java_idiv(util:SceneWindowWidth(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((focus:Y() + java_idiv(focus.height, 2) - java_idiv(util:SceneWindowHeight(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
        end
        self.cameraTargets_pGDPhysicsWorld:clear()
end

return GDPhysicsWorld

