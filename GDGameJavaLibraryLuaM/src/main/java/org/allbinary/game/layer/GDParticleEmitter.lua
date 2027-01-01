-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDParticleEmitter = {}
package.loaded["org.allbinary.game.layer.GDParticleEmitter"] = GDParticleEmitter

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

local Arrays = java_lazy("java.util.Arrays")
local Random = java_lazy("java.util.Random")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")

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

-- Software particles in scene coordinates. Active particles occupy the start of the array. 
-- class table GDParticleEmitter is declared before the requires
GDParticleEmitter.__index = GDParticleEmitter
GDParticleEmitter.className = "GDParticleEmitter"
GDParticleEmitter.javaClassName = "org.allbinary.game.layer.GDParticleEmitter"
local Particle = {}
    Particle.__index = Particle
    Particle.className = "Particle"
    Particle.javaClassName = "org.allbinary.game.layer.GDParticleEmitter$Particle"
    GDParticleEmitter.Particle = Particle

    function Particle:_init_fields()
        if self.x == nil then self.x = 0.0 end
        if self.y == nil then self.y = 0.0 end
        if self.vx == nil then self.vx = 0.0 end
        if self.vy == nil then self.vy = 0.0 end
        if self.age == nil then self.age = 0.0 end
        if self.life == nil then self.life = 0.0 end
        if self.spin == nil then self.spin = 0.0 end
        if self.bearing == nil then self.bearing = 0.0 end
    end

    function Particle._jinit(self)
        Particle._init_fields(self)
        return self
    end

    function Particle.new()
        return Particle._jinit(setmetatable({}, Particle))
    end


function GDParticleEmitter:_init_fields()
    if self.particles_pGDParticleEmitter == nil then self.particles_pGDParticleEmitter = nil end
    self.random_pGDParticleEmitter = Random.new()
    if self.count_pGDParticleEmitter == nil then self.count_pGDParticleEmitter = 0 end
    if self.remaining_pGDParticleEmitter == nil then self.remaining_pGDParticleEmitter = 0 end
    if self.credit_pGDParticleEmitter == nil then self.credit_pGDParticleEmitter = 0.0 end
    if self.flow_pGDParticleEmitter == nil then self.flow_pGDParticleEmitter = 0.0 end
    if self.autoDestroy_pGDParticleEmitter == nil then self.autoDestroy_pGDParticleEmitter = false end
    if self.radius_pGDParticleEmitter == nil then self.radius_pGDParticleEmitter = 0.0 end
    if self.angle_pGDParticleEmitter == nil then self.angle_pGDParticleEmitter = 0.0 end
    if self.arc_pGDParticleEmitter == nil then self.arc_pGDParticleEmitter = 0.0 end
    if self.force_pGDParticleEmitter == nil then self.force_pGDParticleEmitter = 0.0 end
    if self.forceRange_pGDParticleEmitter == nil then self.forceRange_pGDParticleEmitter = 0.0 end
    if self.lifetime_pGDParticleEmitter == nil then self.lifetime_pGDParticleEmitter = 0.0 end
    if self.lifeRange_pGDParticleEmitter == nil then self.lifeRange_pGDParticleEmitter = 0.0 end
    if self.gravityX_pGDParticleEmitter == nil then self.gravityX_pGDParticleEmitter = 0.0 end
    if self.gravityY_pGDParticleEmitter == nil then self.gravityY_pGDParticleEmitter = 0.0 end
    if self.start_pGDParticleEmitter == nil then self.start_pGDParticleEmitter = nil end
    if self.end__pGDParticleEmitter == nil then self.end__pGDParticleEmitter = nil end
    if self.additive_pGDParticleEmitter == nil then self.additive_pGDParticleEmitter = false end
    if self.line_pGDParticleEmitter == nil then self.line_pGDParticleEmitter = false end
    if self.width_pGDParticleEmitter == nil then self.width_pGDParticleEmitter = 0.0 end
    if self.height_pGDParticleEmitter == nil then self.height_pGDParticleEmitter = 0.0 end
    if self.initialSize_pGDParticleEmitter == nil then self.initialSize_pGDParticleEmitter = 0.0 end
    if self.sizeChange_pGDParticleEmitter == nil then self.sizeChange_pGDParticleEmitter = 0.0 end
    self.texture_pGDParticleEmitter = {jt = "I", -(1)}
    self.textureWidth_pGDParticleEmitter = 1
    self.textureHeight_pGDParticleEmitter = 1
    self.pixels_pGDParticleEmitter = java_typed_array("I", java_new_array(0, 0))
    if self.disk_pGDParticleEmitter == nil then self.disk_pGDParticleEmitter = false end
    if self.minSpin_pGDParticleEmitter == nil then self.minSpin_pGDParticleEmitter = 0.0 end
    if self.spinRange_pGDParticleEmitter == nil then self.spinRange_pGDParticleEmitter = 0.0 end
end


function GDParticleEmitter._jinit(self, capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end_, additive, line, width, height, initialSize, finalSize, resource)
    GDParticleEmitter._init_fields(self)
        flow = flow + 0.0
        radius = radius + 0.0
        fromAngle = fromAngle + 0.0
        toAngle = toAngle + 0.0
        minForce = minForce + 0.0
        maxForce = maxForce + 0.0
        minLife = minLife + 0.0
        maxLife = maxLife + 0.0
        gravityX = gravityX + 0.0
        gravityY = gravityY + 0.0
        width = width + 0.0
        height = height + 0.0
        initialSize = initialSize + 0.0
        finalSize = finalSize + 0.0
        self.particles_pGDParticleEmitter = java_new_array(nil, math.max(1, capacity))
        self.flow_pGDParticleEmitter = flow
        self.autoDestroy_pGDParticleEmitter = autoDestroy
        self.radius_pGDParticleEmitter = radius
        self.angle_pGDParticleEmitter = fromAngle
        self.arc_pGDParticleEmitter = toAngle - fromAngle
        self.force_pGDParticleEmitter = minForce
        self.forceRange_pGDParticleEmitter = maxForce - minForce
        self.lifetime_pGDParticleEmitter = minLife
        self.lifeRange_pGDParticleEmitter = maxLife - minLife
        self.gravityX_pGDParticleEmitter = gravityX
        self.gravityY_pGDParticleEmitter = gravityY
        self.start_pGDParticleEmitter = start
        self.end__pGDParticleEmitter = end_
        self.additive_pGDParticleEmitter = additive
        self.line_pGDParticleEmitter = line
        self.width_pGDParticleEmitter = width
        self.height_pGDParticleEmitter = height
        self.initialSize_pGDParticleEmitter = initialSize * 0.01
        self.sizeChange_pGDParticleEmitter = (finalSize - initialSize) * 0.01
        if not (line) and not ((#resource == 0)) then
            local image = GDWorldImage.load(resource)
            self.textureWidth_pGDParticleEmitter = image:getWidth()
            self.textureHeight_pGDParticleEmitter = image:getHeight()
            self.texture_pGDParticleEmitter = java_typed_array("I", java_new_array(0, (((self.textureWidth_pGDParticleEmitter * self.textureHeight_pGDParticleEmitter) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
            image:getRGB(self.texture_pGDParticleEmitter, 0, self.textureWidth_pGDParticleEmitter, 0, 0, self.textureWidth_pGDParticleEmitter, self.textureHeight_pGDParticleEmitter)
        end
        self.remaining_pGDParticleEmitter = tank
    return self
end

function GDParticleEmitter.new(...)
    local self = setmetatable({}, GDParticleEmitter)
    GDParticleEmitter._jinit(self, ...)
    return self
end


function GDParticleEmitter:configureRendering(disk, minSpin, maxSpin)
        minSpin = minSpin + 0.0
        maxSpin = maxSpin + 0.0
        self.disk_pGDParticleEmitter = disk
        self.minSpin_pGDParticleEmitter = math.rad(minSpin)
        self.spinRange_pGDParticleEmitter = math.rad(maxSpin - minSpin)
end


function GDParticleEmitter:size()
        return self.count_pGDParticleEmitter
end


function GDParticleEmitter:emit()
        if rawequal(self.particles_pGDParticleEmitter[self.count_pGDParticleEmitter + 1], nil) then
            self.particles_pGDParticleEmitter[self.count_pGDParticleEmitter + 1] = Particle.new()
        end
        local particle = self.particles_pGDParticleEmitter[(function() local java_v = self.count_pGDParticleEmitter self.count_pGDParticleEmitter = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() + 1]
        local direction = math.rad(self.angle_pGDParticleEmitter + self.arc_pGDParticleEmitter * self.random_pGDParticleEmitter:nextDouble())
        local speed = self.force_pGDParticleEmitter + self.forceRange_pGDParticleEmitter * self.random_pGDParticleEmitter:nextDouble()
        local distance = self.radius_pGDParticleEmitter * math.sqrt(self.random_pGDParticleEmitter:nextDouble())
        local bearing = (self.random_pGDParticleEmitter:nextDouble() * 2.0 * require("java.lang.Math").PI + 0.0)
        particle.x = distance * math.cos(bearing)
        particle.y = distance * math.sin(bearing)
        particle.vx = speed * math.cos(direction)
        particle.vy = speed * math.sin(direction)
        particle.age = 0.0
        particle.spin = self.minSpin_pGDParticleEmitter + self.spinRange_pGDParticleEmitter * self.random_pGDParticleEmitter:nextDouble()
        particle.bearing = direction
        particle.life = java_fmax(0.001, self.lifetime_pGDParticleEmitter + self.lifeRange_pGDParticleEmitter * self.random_pGDParticleEmitter:nextDouble())
        if self.remaining_pGDParticleEmitter > 0 then
            self.remaining_pGDParticleEmitter = (((self.remaining_pGDParticleEmitter - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
end


function GDParticleEmitter:step(elapsed)
        local seconds = (elapsed + 0.0) * 0.001
        for i = (((self.count_pGDParticleEmitter - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, -1 do
            do
            local particle = self.particles_pGDParticleEmitter[i + 1]
            particle.age = particle.age + (seconds)
            if particle.age >= particle.life then
                do local java_a, java_i = self.particles_pGDParticleEmitter, i java_a[java_i + 1] = self.particles_pGDParticleEmitter[(function() local java_v = (((self.count_pGDParticleEmitter - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) self.count_pGDParticleEmitter = java_v return java_v end)() + 1] end
                self.particles_pGDParticleEmitter[self.count_pGDParticleEmitter + 1] = particle
                goto continue_N69755
            end
            particle.x = particle.x + ((particle.vx + self.gravityX_pGDParticleEmitter * seconds * 0.5) * seconds)
            particle.y = particle.y + ((particle.vy + self.gravityY_pGDParticleEmitter * seconds * 0.5) * seconds)
            particle.vx = particle.vx + (self.gravityX_pGDParticleEmitter * seconds)
            particle.vy = particle.vy + (self.gravityY_pGDParticleEmitter * seconds)
            end
            ::continue_N69755::
        end
        self.credit_pGDParticleEmitter = self.credit_pGDParticleEmitter + ((function() if self.flow_pGDParticleEmitter < 0.0 then return (self.particles_pGDParticleEmitter.n or #self.particles_pGDParticleEmitter) else return self.flow_pGDParticleEmitter * seconds end end)())
        local requested = java_int(self.credit_pGDParticleEmitter)
        self.credit_pGDParticleEmitter = self.credit_pGDParticleEmitter - (requested)
        do
            local i = 0
            while i < requested and not rawequal(self.remaining_pGDParticleEmitter, 0) and self.count_pGDParticleEmitter < (self.particles_pGDParticleEmitter.n or #self.particles_pGDParticleEmitter) do
            self:emit()
            i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return self.autoDestroy_pGDParticleEmitter and rawequal(self.remaining_pGDParticleEmitter, 0) and rawequal(self.count_pGDParticleEmitter, 0)
end


function GDParticleEmitter:channel(index, t)
        t = t + 0.0
        return math.max(0, math.min(255, java_int(((self.start_pGDParticleEmitter[index + 1] + 0.0) + (((((self.end__pGDParticleEmitter[index + 1] - self.start_pGDParticleEmitter[index + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * t))))
end


function GDParticleEmitter:blend(index, alpha, red, green, blue)
        if rawequal(alpha, 0) then
            return
        end
        local previous = self.pixels_pGDParticleEmitter[index + 1]
        local weight = (function() if self.additive_pGDParticleEmitter then return 255 else return (((255 - alpha) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
        local a = math.min(255, (((alpha + java_idiv((((((((previous) & 0xFFFFFFFF) >> ((24) & 31))) * weight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 255)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        local r = math.min(255, java_idiv(((((red * alpha + (((((previous) & 0xFFFFFFFF) >> ((16) & 31))) & 255) * weight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 255))
        local g = math.min(255, java_idiv(((((green * alpha + (((((previous) & 0xFFFFFFFF) >> ((8) & 31))) & 255) * weight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 255))
        local b = math.min(255, java_idiv(((((blue * alpha + (previous & 255) * weight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 255))
        self.pixels_pGDParticleEmitter[index + 1] = ((((((a) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((r) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((g) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | b
end


function GDParticleEmitter:paint(graphics, x, y)
        if rawequal(self.count_pGDParticleEmitter, 0) then
            return
        end
        local left = require("java.lang.Integer").MAX_VALUE
        local top = require("java.lang.Integer").MAX_VALUE
        local right = require("java.lang.Integer").MIN_VALUE
        local bottom = require("java.lang.Integer").MIN_VALUE
        local pad = (((2 + java_int(math.ceil((self.width_pGDParticleEmitter + self.height_pGDParticleEmitter) * java_fmax(self.initialSize_pGDParticleEmitter, self.initialSize_pGDParticleEmitter + self.sizeChange_pGDParticleEmitter)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        for i = 0, self.count_pGDParticleEmitter - 1 do
            local p = self.particles_pGDParticleEmitter[i + 1]
            left = math.min(left, (((java_int(p.x) - pad) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            right = math.max(right, (((java_int(p.x) + pad) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            top = math.min(top, (((java_int(p.y) - pad) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            bottom = math.max(bottom, (((java_int(p.y) + pad) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end
        left = math.max(left, (((graphics:getClipX() - x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        top = math.max(top, (((graphics:getClipY() - y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        right = math.min(right, (((graphics:getClipX() + graphics:getClipWidth() - x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        bottom = math.min(bottom, (((graphics:getClipY() + graphics:getClipHeight() - y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        local stride = (((right - left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local rows = (((bottom - top) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if stride <= 0 or rows <= 0 then
            return
        end
        local length = (((stride * rows) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if (self.pixels_pGDParticleEmitter.n or #self.pixels_pGDParticleEmitter) < length then
            self.pixels_pGDParticleEmitter = java_typed_array("I", java_new_array(0, (((length + java_idiv(length, 4)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        end
        Arrays.fill(self.pixels_pGDParticleEmitter, 0, length, 0)
        for i = 0, self.count_pGDParticleEmitter - 1 do
            local p = self.particles_pGDParticleEmitter[i + 1]
            local t = p.age / p.life
            local alpha = self:channel(3, t)
            local red = self:channel(0, t)
            local green = self:channel(1, t)
            local blue = self:channel(2, t)
            local scale = self.initialSize_pGDParticleEmitter + t * self.sizeChange_pGDParticleEmitter
            local w = math.max(1, (((java_round_l(self.width_pGDParticleEmitter * scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local h = math.max(1, (((java_round_l(self.height_pGDParticleEmitter * scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local cx = ((((((java_round_l(p.x)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local cy = ((((((java_round_l(p.y)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - top) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if self.disk_pGDParticleEmitter then
                for dy = math.max((((-(w)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((-(cy)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), math.min(w, (((rows - 1 - cy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) do
                    local extent = java_int(math.sqrt((w + 0.0) * (w + 0.0) - dy * dy))
                    for dx = math.max((((-(extent)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((-(cx)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), math.min(extent, (((stride - 1 - cx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) do
                        self:blend(((cy + 0.0) + dy) * (stride + 0.0) + (cx + 0.0) + dx, alpha, red, green, blue)
                    end
                end
            elseif self.line_pGDParticleEmitter then
                local direction = (function() if rawequal(p.spin, 0.0) and (not rawequal(p.vx, 0.0) or not rawequal(p.vy, 0.0)) then return math.atan(p.vy, p.vx) else return p.bearing + p.age * p.spin end end)()
                local cos = math.cos(direction)
                local sin = math.sin(direction)
                for j = java_idiv((((-(w)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 2), (((w - java_idiv(w, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - 1 do
                    for k = java_idiv((((-(h)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 2), (((h - java_idiv(h, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - 1 do
                        local px = (((cx + (((java_round_l(cos * (j + 0.0) - sin * (k + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        local py = (((cy + (((java_round_l(sin * (j + 0.0) + cos * (k + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        if px >= 0 and py >= 0 and px < stride and py < rows then
                            self:blend((((py * stride + px) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), alpha, red, green, blue)
                        end
                    end
                end
            elseif not rawequal(p.spin, 0.0) then
                local cos = math.cos(p.age * p.spin)
                local sin = math.sin(p.age * p.spin)
                local radius = java_int(math.ceil(require("java.lang.Math").hypot(w, h) / 2.0))
                for py = math.max(0, (((cy - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), math.min(rows, (((cy + radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) - 1 do
                    for px = math.max(0, (((cx - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), math.min(stride, (((cx + radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) - 1 do
                        do
                        local dx = ((((px - cx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) + 0.5
                        local dy = ((((py - cy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) + 0.5
                        local sx = java_int(math.floor((0.5 + (dx * cos + dy * sin) / (w + 0.0)) * (self.textureWidth_pGDParticleEmitter + 0.0)))
                        local sy = java_int(math.floor((0.5 + (dy * cos - dx * sin) / (h + 0.0)) * (self.textureHeight_pGDParticleEmitter + 0.0)))
                        if sx < 0 or sy < 0 or sx >= self.textureWidth_pGDParticleEmitter or sy >= self.textureHeight_pGDParticleEmitter then
                            goto continue_N75470
                        end
                        local sample = self.texture_pGDParticleEmitter[sy * self.textureWidth_pGDParticleEmitter + sx + 1]
                        self:blend((((py * stride + px) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), java_idiv((((alpha * ((((sample) & 0xFFFFFFFF) >> ((24) & 31)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 255), java_idiv((((red * (((((sample) & 0xFFFFFFFF) >> ((16) & 31))) & 255)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 255), java_idiv((((green * (((((sample) & 0xFFFFFFFF) >> ((8) & 31))) & 255)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 255), java_idiv((((blue * (sample & 255)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 255))
                        end
                        ::continue_N75470::
                    end
                end
            else
                local ox = (((cx - java_idiv(w, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local oy = (((cy - java_idiv(h, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                for py = math.max(0, oy), math.min(rows, (((oy + h) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) - 1 do
                    local sy = java_idiv(((((py - oy) * self.textureHeight_pGDParticleEmitter) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), h)
                    for px = math.max(0, ox), math.min(stride, (((ox + w) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) - 1 do
                        local sample = self.texture_pGDParticleEmitter[sy * self.textureWidth_pGDParticleEmitter + java_idiv(((((px - ox) * self.textureWidth_pGDParticleEmitter) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), w) + 1]
                        self:blend((((py * stride + px) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), java_idiv((((alpha * ((((sample) & 0xFFFFFFFF) >> ((24) & 31)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 255), java_idiv((((red * (((((sample) & 0xFFFFFFFF) >> ((16) & 31))) & 255)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 255), java_idiv((((green * (((((sample) & 0xFFFFFFFF) >> ((8) & 31))) & 255)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 255), java_idiv((((blue * (sample & 255)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 255))
                    end
                end
            end
        end
        for i = 0, length - 1 do
            local pixel = self.pixels_pGDParticleEmitter[i + 1]
            local alpha = (((pixel) & 0xFFFFFFFF) >> ((24) & 31))
            if alpha > 0 and alpha < 255 then
                self.pixels_pGDParticleEmitter[i + 1] = ((((((alpha) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | (((((((java_idiv((((((pixel) & 0xFFFFFFFF) >> ((16) & 31))) & 255) * 255, alpha))) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | (((((((java_idiv((((((pixel) & 0xFFFFFFFF) >> ((8) & 31))) & 255) * 255, alpha))) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | (java_idiv((pixel & 255) * 255, alpha))
            end
        end
        graphics:drawRGB(self.pixels_pGDParticleEmitter, 0, stride, (((x + left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + top) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), stride, rows, true)
end

return GDParticleEmitter

