-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDFlock = {}
package.loaded["org.allbinary.game.canvas.GDFlock"] = GDFlock

local Bird = {}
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

local IdentityHashMap = java_lazy("java.util.IdentityHashMap")
local WeakHashMap = java_lazy("java.util.WeakHashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")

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

-- Integrates one flock per object collection. All steering uses the same pre-step positions. 
-- class table GDFlock is declared before the requires
GDFlock.__index = GDFlock
GDFlock.className = "GDFlock"
GDFlock.javaClassName = "org.allbinary.game.canvas.GDFlock"
-- class table Bird is declared before the requires
    Bird.__index = Bird
    Bird.className = "Bird"
    Bird.javaClassName = "org.allbinary.game.canvas.GDFlock$Bird"
    GDFlock.Bird = Bird

    function Bird:_init_fields()
        if self.x == nil then self.x = 0.0 end
        if self.y == nil then self.y = 0.0 end
        if self.vx == nil then self.vx = 0.0 end
        if self.vy == nil then self.vy = 0.0 end
        if self.ax == nil then self.ax = 0.0 end
        if self.ay == nil then self.ay = 0.0 end
        if self.requestX == nil then self.requestX = 0.0 end
        if self.requestY == nil then self.requestY = 0.0 end
        self.speed = 360.0
        self.acceleration = 360.0
        self.cohesion = 1.0
        self.separation = 10.0
        self.alignment = 1.0
        self.cohesionRadius = 64.0
        self.separationRadius = 32.0
        self.alignmentRadius = 48.0
        self.rotate = true
        if self.configured == nil then self.configured = false end
        if self.changed == nil then self.changed = 0 end
    end

    function Bird._jinit(self)
        Bird._init_fields(self)
        return self
    end

    function Bird.new()
        return Bird._jinit(setmetatable({}, Bird))
    end
    

    function Bird:point(dx, dy, weight)
            dx = dx + 0.0
            dy = dy + 0.0
            weight = weight + 0.0
            local length = require("java.lang.Math").hypot(dx, dy)
            if length > 0.0 then
                self.requestX = self.requestX + (weight * dx / length)
                self.requestY = self.requestY + (weight * dy / length)
            end
    end
    

    function Bird:steer(neighbors, size)
            local separateX = 0.0
            local separateY = 0.0
            local alignX = 0.0
            local alignY = 0.0
            local gatherX = 0.0
            local gatherY = 0.0
            local close = self.separationRadius * self.separationRadius
            local parallel = self.alignmentRadius * self.alignmentRadius
            local gather = self.cohesionRadius * self.cohesionRadius
            for i = 0, size - 1 do
                do
                local other = neighbors[i + 1]
                if rawequal(other, self) then
                    goto continue_N66930
                end
                local dx = other.x - self.x
                local dy = other.y - self.y
                local distance = dx * dx + dy * dy
                if distance < close and distance > 0.0 then
                    separateX = separateX - (dx / distance)
                    separateY = separateY - (dy / distance)
                end
                if distance < parallel then
                    alignX = alignX + (other.vx)
                    alignY = alignY + (other.vy)
                end
                if distance < gather then
                    gatherX = gatherX + (dx)
                    gatherY = gatherY + (dy)
                end
                end
                ::continue_N66930::
            end
            self:point(separateX, separateY, self.separation)
            self:point(alignX, alignY, self.alignment)
            self:point(gatherX, gatherY, self.cohesion)
            local desired = require("java.lang.Math").hypot(self.requestX, self.requestY)
            local factor = (function() if desired > 0.0 then return self.speed / desired else return 0 end end)()
            self.ax = self.requestX * factor - self.vx
            self.ay = self.requestY * factor - self.vy
            local length = require("java.lang.Math").hypot(self.ax, self.ay)
            if length > self.acceleration then
                self.ax = self.ax * (self.acceleration / length)
                self.ay = self.ay * (self.acceleration / length)
            end
            self.requestX = 0.0
            self.requestY = 0.0
    end
    

    -- throws Exception
    function Bird:move(layer, seconds)
            seconds = seconds + 0.0
            local oldX = self.vx
            local oldY = self.vy
            self.vx = self.vx + (self.ax * seconds)
            self.vy = self.vy + (self.ay * seconds)
            local length = require("java.lang.Math").hypot(self.vx, self.vy)
            if length > self.speed then
                self.vx = self.vx * (self.speed / length)
                self.vy = self.vy * (self.speed / length)
            end
            self.x = self.x + ((oldX + self.vx) * seconds * 0.5)
            self.y = self.y + ((oldY + self.vy) * seconds * 0.5)
            local anyType = layer.gdObject
            anyType:setX((((java_round_l(self.x)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            anyType:setY((((java_round_l(self.y)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            if self.rotate and length > 0.0 then
                local heading = ((java_int(require("java.lang.Math").floorMod((((java_round_l(math.deg(math.atan(self.vy, self.vx)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 360)) + 0x8000 & 0xFFFF) - 0x8000)
                if (layer.worldImage.n or #layer.worldImage) > 0 then
                    anyType:setAngle(heading)
                else
                    anyType:setAngle(heading, layer)
                end
            end
            layer:updatePosition()
    end


function GDFlock:_init_fields()
    self.flock_pGDFlock = WeakHashMap.new()
    self.stepped_pGDFlock = IdentityHashMap.new()
    self.birds_pGDFlock = java_new_array(nil, 0)
end

function GDFlock._jinit(self)
    GDFlock._init_fields(self)
    return self
end

function GDFlock.new()
    return GDFlock._jinit(setmetatable({}, GDFlock))
end


function GDFlock:bird(layer)
        if not (self.flock_pGDFlock:containsKey(layer)) then
            local bird = Bird.new()
            bird.x = (layer:getXP() + 0.0)
            bird.y = (layer:getYP() + 0.0)
            self.flock_pGDFlock:put(layer, bird)
        end
        return self.flock_pGDFlock:get(layer)
end


function GDFlock:set(layer, key, value)
        value = value + 0.0
        local bird = self:bird(layer)
        bird.changed = bird.changed | (GDFlock.settingMask(key))
        GDFlock.apply(bird, key, value)
end


function GDFlock.settingMask(key)
        do
            local switch_value = key
            if switch_value == "MaxSpeed" then
                return 1
            elseif switch_value == "MaxAcceleration" then
                return 2
            elseif switch_value == "AlignmentWeight" then
                return 4
            elseif switch_value == "SeparationWeight" then
                return 8
            elseif switch_value == "CohesionWeight" then
                return 16
            elseif switch_value == "AlignmentRadius" then
                return 32
            elseif switch_value == "SeparationRadius" then
                return 64
            elseif switch_value == "CohesionRadius" then
                return 128
            else
                return 0
            end
            ::switch_N69973::
        end
end


function GDFlock:needsConfiguration(layer)
        return not (self:bird(layer).configured)
end


function GDFlock:initial(layer, key, value)
        value = value + 0.0
        local bird = self:bird(layer)
        if rawequal((bird.changed & GDFlock.settingMask(key)), 0) then
            GDFlock.apply(bird, key, value)
        end
end


function GDFlock.apply(bird, key, value)
        value = value + 0.0
        do
            local switch_value = key
            if switch_value == "MaxSpeed" then
                bird.speed = java_fmax(0, value)
                
            elseif switch_value == "MaxAcceleration" then
                bird.acceleration = java_fmax(0, value)
                
            elseif switch_value == "AlignmentWeight" then
                bird.alignment = value
                
            elseif switch_value == "SeparationWeight" then
                bird.separation = value
                
            elseif switch_value == "CohesionWeight" then
                bird.cohesion = value
                
            elseif switch_value == "AlignmentRadius" then
                bird.alignmentRadius = java_fmax(0, value)
                
            elseif switch_value == "SeparationRadius" then
                bird.separationRadius = java_fmax(0, value)
                
            elseif switch_value == "CohesionRadius" then
                bird.cohesionRadius = java_fmax(0, value)
                
            end
            ::switch_N70617::
        end
end


function GDFlock:seek_j3(layer, target, weight)
        weight = weight + 0.0
        self:seek(layer, target.gdObject:CenterX(), target.gdObject:CenterY(), weight)
end


function GDFlock:seek_j4(layer, x, y, weight)
        x = x + 0.0
        y = y + 0.0
        weight = weight + 0.0
        self:bird(layer):point(x - (layer.gdObject:CenterX() + 0.0), y - (layer.gdObject:CenterY() + 0.0), weight)
end
function GDFlock:seek(...)
    local count = select("#", ...)
    if count == 3 then return self:seek_j3(...) end
    if count == 4 then return self:seek_j4(...) end
    error("No method seek takes " .. count .. " arguments")
end
GDFlock.seek__jdispatcher = GDFlock.seek


function GDFlock:avoid(layer, x, y, radius, weight)
        x = x + 0.0
        y = y + 0.0
        radius = radius + 0.0
        weight = weight + 0.0
        local bird = self:bird(layer)
        local speed = require("java.lang.Math").hypot(bird.vx, bird.vy)
        if rawequal(speed, 0.0) or radius <= 0.0 then
            return
        end
        local dx = x - (layer.gdObject:CenterX() + 0.0)
        local dy = y - (layer.gdObject:CenterY() + 0.0)
        local distance = (bird.vy * dx - bird.vx * dy) / speed
        if distance > 0.0 and distance < radius then
            bird:point(-(dy), dx, weight)
        elseif distance < 0.0 and distance > -(radius) then
            bird:point(dy, -(dx), weight)
        end
end


-- throws Exception
function GDFlock:step(layers, frame, elapsed, rotate)
        if self.stepped_pGDFlock:containsKey(layers) and rawequal(self.stepped_pGDFlock:get(layers), frame) then
            return
        end
        self.stepped_pGDFlock:put(layers, frame)
        local size = layers:size()
        if (self.birds_pGDFlock.n or #self.birds_pGDFlock) < size then
            self.birds_pGDFlock = java_new_array(nil, size)
        end
        for i = 0, size - 1 do
            local layer = layers:get(i)
            local bird = self:bird(layer)
            if not rawequal(layer:getXP(), java_round_l(bird.x)) then
                bird.x = (layer:getXP() + 0.0)
            end
            if not rawequal(layer:getYP(), java_round_l(bird.y)) then
                bird.y = (layer:getYP() + 0.0)
            end
            bird.rotate = rotate
            bird.configured = true
            self.birds_pGDFlock[i + 1] = bird
        end
        for i = 0, size - 1 do
            self.birds_pGDFlock[i + 1]:steer(self.birds_pGDFlock, size)
        end
        local seconds = (math.max(0, elapsed) + 0.0) * 0.001
        for i = 0, size - 1 do
            self.birds_pGDFlock[i + 1]:move(layers:get(i), seconds)
        end
end


function GDFlock:remove(layer)
        self.flock_pGDFlock:remove(layer)
end


function GDFlock:clear()
        self.flock_pGDFlock:clear()
        self.stepped_pGDFlock:clear()
        self.birds_pGDFlock = java_new_array(nil, 0)
end

return GDFlock

