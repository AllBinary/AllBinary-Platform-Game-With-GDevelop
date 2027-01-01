-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDEventForces = {}
package.loaded["org.allbinary.game.canvas.GDEventForces"] = GDEventForces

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

local WeakHashMap = java_lazy("java.util.WeakHashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")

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

-- Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
-- class table GDEventForces is declared before the requires
GDEventForces.__index = GDEventForces
GDEventForces.className = "GDEventForces"
GDEventForces.javaClassName = "org.allbinary.game.canvas.GDEventForces"
local Motion = {}
    Motion.__index = Motion
    Motion.className = "Motion"
    Motion.javaClassName = "org.allbinary.game.canvas.GDEventForces$Motion"
    GDEventForces.Motion = Motion

    function Motion:_init_fields()
        if self.vx == nil then self.vx = 0.0 end
        if self.vy == nil then self.vy = 0.0 end
        if self.xFraction == nil then self.xFraction = 0.0 end
        if self.yFraction == nil then self.yFraction = 0.0 end
        if self.angleFraction == nil then self.angleFraction = 0.0 end
        self.impulseFrame = -(1)
        if self.frameX == nil then self.frameX = 0.0 end
        if self.frameY == nil then self.frameY = 0.0 end
    end

    function Motion._jinit(self)
        Motion._init_fields(self)
        return self
    end

    function Motion.new()
        return Motion._jinit(setmetatable({}, Motion))
    end


function GDEventForces:_init_fields()
    self.motions_pGDEventForces = WeakHashMap.new()
end

function GDEventForces._jinit(self)
    GDEventForces._init_fields(self)
    return self
end

function GDEventForces.new()
    return GDEventForces._jinit(setmetatable({}, GDEventForces))
end


function GDEventForces:setVelocity(layer, x, y)
        x = x + 0.0
        y = y + 0.0
        local motion = Motion.new()
        motion.vx = x
        motion.vy = y
        self.motions_pGDEventForces:put(layer.gdObject, motion)
end


function GDEventForces:add(layer, degrees, speed)
        degrees = degrees + 0.0
        speed = speed + 0.0
        if not (self.motions_pGDEventForces:containsKey(layer.gdObject)) then
            self.motions_pGDEventForces:put(layer.gdObject, Motion.new())
        end
        local motion = self.motions_pGDEventForces:get(layer.gdObject)
        motion.vx = motion.vx + (math.cos(math.rad(degrees)) * speed)
        motion.vy = motion.vy + (math.sin(math.rad(degrees)) * speed)
end


function GDEventForces:speed(layer)
        if not (self.motions_pGDEventForces:containsKey(layer.gdObject)) then
            return 0.0
        end
        local motion = self.motions_pGDEventForces:get(layer.gdObject)
        return require("java.lang.Math").hypot(motion.vx, motion.vy)
end


function GDEventForces:angle(layer)
        if not (self.motions_pGDEventForces:containsKey(layer.gdObject)) then
            return (layer.gdObject:ForceAngle() + 0.0)
        end
        local motion = self.motions_pGDEventForces:get(layer.gdObject)
        return java_fmod((360.0 + math.deg(math.atan(motion.vy, motion.vx))), 360.0)
end


function GDEventForces:reflectNormal(layer, nx, ny)
        nx = nx + 0.0
        ny = ny + 0.0
        if not (self.motions_pGDEventForces:containsKey(layer.gdObject)) then
            return
        end
        local motion = self.motions_pGDEventForces:get(layer.gdObject)
        local dot = motion.vx * nx + motion.vy * ny
        if dot >= 0.0 then
            return
        end
        motion.vx = motion.vx - (2.0 * dot * nx)
        motion.vy = motion.vy - (2.0 * dot * ny)
        motion.xFraction = 0.0
        motion.yFraction = 0.0
end


function GDEventForces:reflect(layer, horizontal, sign)
        if not (self.motions_pGDEventForces:containsKey(layer.gdObject)) then
            return
        end
        local motion = self.motions_pGDEventForces:get(layer.gdObject)
        if horizontal then
            motion.vx = (sign + 0.0) * math.abs(motion.vx)
            motion.xFraction = 0.0
        else
            motion.vy = (sign + 0.0) * math.abs(motion.vy)
            motion.yFraction = 0.0
        end
end


function GDEventForces:stop(layer)
        self.motions_pGDEventForces:remove(layer.gdObject)
        layer:StopForce()
end


-- throws Exception
function GDEventForces:impulse(layer, degrees, speed, elapsed)
        degrees = degrees + 0.0
        speed = speed + 0.0
        if elapsed <= 0 or layer:isDestroyed() then
            return
        end
        if not (self.motions_pGDEventForces:containsKey(layer.gdObject)) then
            self.motions_pGDEventForces:put(layer.gdObject, Motion.new())
        end
        local motion = self.motions_pGDEventForces:get(layer.gdObject)
        local distance = speed * (elapsed + 0.0) / 1000.0
        self:advance(layer, motion, math.cos(math.rad(degrees)) * distance, math.sin(math.rad(degrees)) * distance, elapsed)
end


function GDEventForces:component(layer, horizontal, frame)
        local motion = self.motions_pGDEventForces:get(layer.gdObject)
        if rawequal(motion, nil) then
            return 0.0
        end
        local base = (function() if horizontal then return motion.vx else return motion.vy end end)()
        if not rawequal(motion.impulseFrame, frame) then
            return base
        end
        return base + ((function() if horizontal then return motion.frameX else return motion.frameY end end)())
end


function GDEventForces:impulseXY_j4(layer, vx, vy, elapsed)
        vx = vx + 0.0
        vy = vy + 0.0
        self:moveBy(layer, vx * (elapsed + 0.0) / 1000.0, vy * (elapsed + 0.0) / 1000.0, elapsed)
end


function GDEventForces:impulseXY_j5(layer, vx, vy, elapsed, frame)
        vx = vx + 0.0
        vy = vy + 0.0
        self:impulseXY(layer, vx, vy, elapsed)
        local motion = self.motions_pGDEventForces:get(layer.gdObject)
        if not rawequal(motion.impulseFrame, frame) then
            motion.frameX = 0.0
            motion.frameY = 0.0
            motion.impulseFrame = frame
        end
        motion.frameX = motion.frameX + (vx)
        motion.frameY = motion.frameY + (vy)
end
function GDEventForces:impulseXY(...)
    local count = select("#", ...)
    if count == 4 then return self:impulseXY_j4(...) end
    if count == 5 then return self:impulseXY_j5(...) end
    error("No method impulseXY takes " .. count .. " arguments")
end
GDEventForces.impulseXY__jdispatcher = GDEventForces.impulseXY


function GDEventForces:moveBy(layer, dx, dy, elapsed)
        dx = dx + 0.0
        dy = dy + 0.0
        if not (self.motions_pGDEventForces:containsKey(layer.gdObject)) then
            self.motions_pGDEventForces:put(layer.gdObject, Motion.new())
        end
        self:advance(layer, self.motions_pGDEventForces:get(layer.gdObject), dx, dy, elapsed)
end


-- throws Exception
function GDEventForces:rotate(layer, degrees)
        degrees = degrees + 0.0
        if not (self.motions_pGDEventForces:containsKey(layer.gdObject)) then
            self.motions_pGDEventForces:put(layer.gdObject, Motion.new())
        end
        local motion = self.motions_pGDEventForces:get(layer.gdObject)
        motion.angleFraction = motion.angleFraction + (degrees)
        local turn = (((java_round_l(motion.angleFraction)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        motion.angleFraction = motion.angleFraction - (turn)
        if not rawequal(turn, 0) then
            layer.gdObject:setAngle(((((layer.gdObject:Angle() + turn)) + 0x8000 & 0xFFFF) - 0x8000), layer)
        end
end


function GDEventForces:advance(layer, motion, x, y, elapsed)
        x = x + 0.0
        y = y + 0.0
        motion.xFraction = motion.xFraction + (x)
        motion.yFraction = motion.yFraction + (y)
        local dx = (((java_round_l(motion.xFraction)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local dy = (((java_round_l(motion.yFraction)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        motion.xFraction = motion.xFraction - (dx)
        motion.yFraction = motion.yFraction - (dy)
        layer:setPosition((((layer:getXP() + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((layer:getYP() + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), layer:getZP())
        layer:updateGDObject(elapsed)
end


-- throws Exception
function GDEventForces:step(layers, elapsed)
        if elapsed <= 0 then
            return
        end
        for i = 0, layers:size() - 1 do
            do
            local layer = layers:get(i)
            if not (self.motions_pGDEventForces:containsKey(layer.gdObject)) or layer:isDestroyed() then
                goto continue_N71199
            end
            local motion = self.motions_pGDEventForces:get(layer.gdObject)
            self:advance(layer, motion, motion.vx * (elapsed + 0.0) / 1000.0, motion.vy * (elapsed + 0.0) / 1000.0, elapsed)
            end
            ::continue_N71199::
        end
end


function GDEventForces:reset()
        self.motions_pGDEventForces:clear()
end

return GDEventForces

