--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDParticleEmitter = {}
JR.loaded["org.allbinary.game.layer.GDParticleEmitter"] = GDParticleEmitter

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local Arrays = java_lazy("java.util.Arrays")
local Random = java_lazy("java.util.Random")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local Particle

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

local luau_idiv, luau_ldiv, luau_irem, luau_imul = JR.idiv, JR.ldiv, JR.irem, JR.imul

-- Software particles in scene coordinates. Active particles occupy the start of the array. 
-- class table GDParticleEmitter is declared before the requires
GDParticleEmitter.__index = GDParticleEmitter
GDParticleEmitter.className = "GDParticleEmitter"
GDParticleEmitter.javaClassName = "org.allbinary.game.layer.GDParticleEmitter"
Particle = {}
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
            self.texture_pGDParticleEmitter = java_typed_array("I", java_new_array(0, luau_imul(self.textureWidth_pGDParticleEmitter, self.textureHeight_pGDParticleEmitter)))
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
        self.disk_pGDParticleEmitter = disk
        self.minSpin_pGDParticleEmitter = math.rad(minSpin)
        self.spinRange_pGDParticleEmitter = math.rad(maxSpin - minSpin)
end


function GDParticleEmitter:size()
        return self.count_pGDParticleEmitter
end


function GDParticleEmitter:emit()
        if self.particles_pGDParticleEmitter[self.count_pGDParticleEmitter + 1] == nil then
            self.particles_pGDParticleEmitter[self.count_pGDParticleEmitter + 1] = Particle.new()
        end
        local particle = self.particles_pGDParticleEmitter[(function() local java_v = self.count_pGDParticleEmitter self.count_pGDParticleEmitter = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() + 1]
        local direction = math.rad(self.angle_pGDParticleEmitter + self.arc_pGDParticleEmitter * self.random_pGDParticleEmitter:nextDouble())
        local speed = self.force_pGDParticleEmitter + self.forceRange_pGDParticleEmitter * self.random_pGDParticleEmitter:nextDouble()
        local distance = self.radius_pGDParticleEmitter * math.sqrt(self.random_pGDParticleEmitter:nextDouble())
        local bearing = self.random_pGDParticleEmitter:nextDouble() * 2.0 * require("java.lang.Math").PI
        particle.x = distance * math.cos(bearing)
        particle.y = distance * math.sin(bearing)
        particle.vx = speed * math.cos(direction)
        particle.vy = speed * math.sin(direction)
        particle.age = 0.0
        particle.spin = self.minSpin_pGDParticleEmitter + self.spinRange_pGDParticleEmitter * self.random_pGDParticleEmitter:nextDouble()
        particle.bearing = direction
        particle.life = math.max(0.001, self.lifetime_pGDParticleEmitter + self.lifeRange_pGDParticleEmitter * self.random_pGDParticleEmitter:nextDouble())
        if self.remaining_pGDParticleEmitter > 0 then
            self.remaining_pGDParticleEmitter = (((self.remaining_pGDParticleEmitter - (1)) + 2147483648) % 4294967296 - 2147483648)
        end
end


function GDParticleEmitter:step(elapsed)
        local seconds = (elapsed + 0.0) * 0.001
        for i = (((self.count_pGDParticleEmitter - 1) + 2147483648) % 4294967296 - 2147483648), 0, -1 do
            local particle = self.particles_pGDParticleEmitter[i + 1]
            particle.age = particle.age + (seconds)
            if particle.age >= particle.life then
                do local java_a, java_i = self.particles_pGDParticleEmitter, i java_a[java_i + 1] = self.particles_pGDParticleEmitter[(function() local java_v = (((self.count_pGDParticleEmitter - (1)) + 2147483648) % 4294967296 - 2147483648) self.count_pGDParticleEmitter = java_v return java_v end)() + 1] end
                self.particles_pGDParticleEmitter[self.count_pGDParticleEmitter + 1] = particle
                continue
            end
            particle.x = particle.x + ((particle.vx + self.gravityX_pGDParticleEmitter * seconds * 0.5) * seconds)
            particle.y = particle.y + ((particle.vy + self.gravityY_pGDParticleEmitter * seconds * 0.5) * seconds)
            particle.vx = particle.vx + (self.gravityX_pGDParticleEmitter * seconds)
            particle.vy = particle.vy + (self.gravityY_pGDParticleEmitter * seconds)
        end
        self.credit_pGDParticleEmitter = JR.add(self.credit_pGDParticleEmitter, ((function() if self.flow_pGDParticleEmitter < 0.0 then return (self.particles_pGDParticleEmitter.n or #self.particles_pGDParticleEmitter) else return self.flow_pGDParticleEmitter * seconds end end)()))
        local requested = JR.d2i(self.credit_pGDParticleEmitter)
        self.credit_pGDParticleEmitter = self.credit_pGDParticleEmitter - (requested)
        do
            local i = 0
            while i < requested and self.remaining_pGDParticleEmitter ~= 0 and self.count_pGDParticleEmitter < (self.particles_pGDParticleEmitter.n or #self.particles_pGDParticleEmitter) do
            self:emit()
            i = (((i + (1)) + 2147483648) % 4294967296 - 2147483648)
            end
        end
        return self.autoDestroy_pGDParticleEmitter and self.remaining_pGDParticleEmitter == 0 and self.count_pGDParticleEmitter == 0
end


function GDParticleEmitter:channel(index, t)
        return math.max(0, math.min(255, JR.d2i(((self.start_pGDParticleEmitter[index + 1] + 0.0) + (((((self.end__pGDParticleEmitter[index + 1] - self.start_pGDParticleEmitter[index + 1]) + 2147483648) % 4294967296 - 2147483648)) + 0.0) * t))))
end


function GDParticleEmitter:blend(index, alpha, red, green, blue)
        if alpha == 0 then
            return
        end
        local previous = self.pixels_pGDParticleEmitter[index + 1]
        local weight = (function() if self.additive_pGDParticleEmitter then return 255 else return (((255 - alpha) + 2147483648) % 4294967296 - 2147483648) end end)()
        local a = math.min(255, (((alpha + luau_idiv(luau_imul((JR.rshift(previous, 24)), weight), 255)) + 2147483648) % 4294967296 - 2147483648))
        local r = math.min(255, luau_idiv(((((luau_imul(red, alpha) + luau_imul((JR.band((JR.rshift(previous, 16)), 255)), weight)) + 2147483648) % 4294967296 - 2147483648)), 255))
        local g = math.min(255, luau_idiv(((((luau_imul(green, alpha) + luau_imul((JR.band((JR.rshift(previous, 8)), 255)), weight)) + 2147483648) % 4294967296 - 2147483648)), 255))
        local b = math.min(255, luau_idiv(((((luau_imul(blue, alpha) + luau_imul((JR.band(previous, 255)), weight)) + 2147483648) % 4294967296 - 2147483648)), 255))
        self.pixels_pGDParticleEmitter[index + 1] = JR.bor(JR.bor(JR.bor((JR.lshift(a, 24)), (JR.lshift(r, 16))), (JR.lshift(g, 8))), b)
end


function GDParticleEmitter:paint(graphics, x, y)
        if self.count_pGDParticleEmitter == 0 then
            return
        end
        local left = require("java.lang.Integer").MAX_VALUE
        local top = require("java.lang.Integer").MAX_VALUE
        local right = require("java.lang.Integer").MIN_VALUE
        local bottom = require("java.lang.Integer").MIN_VALUE
        local pad = (((2 + JR.d2i(math.ceil((self.width_pGDParticleEmitter + self.height_pGDParticleEmitter) * math.max(self.initialSize_pGDParticleEmitter, self.initialSize_pGDParticleEmitter + self.sizeChange_pGDParticleEmitter)))) + 2147483648) % 4294967296 - 2147483648)
        do
            local i = 0
            while i < self.count_pGDParticleEmitter do
            local p = self.particles_pGDParticleEmitter[i + 1]
            left = math.min(left, (((JR.d2i(p.x) - pad) + 2147483648) % 4294967296 - 2147483648))
            right = math.max(right, (((JR.d2i(p.x) + pad) + 2147483648) % 4294967296 - 2147483648))
            top = math.min(top, (((JR.d2i(p.y) - pad) + 2147483648) % 4294967296 - 2147483648))
            bottom = math.max(bottom, (((JR.d2i(p.y) + pad) + 2147483648) % 4294967296 - 2147483648))
            i = i + (1)
            end
        end
        left = math.max(left, (((graphics:getClipX() - x) + 2147483648) % 4294967296 - 2147483648))
        top = math.max(top, (((graphics:getClipY() - y) + 2147483648) % 4294967296 - 2147483648))
        right = math.min(right, (((graphics:getClipX() + graphics:getClipWidth() - x) + 2147483648) % 4294967296 - 2147483648))
        bottom = math.min(bottom, (((graphics:getClipY() + graphics:getClipHeight() - y) + 2147483648) % 4294967296 - 2147483648))
        local stride = (((right - left) + 2147483648) % 4294967296 - 2147483648)
        local rows = (((bottom - top) + 2147483648) % 4294967296 - 2147483648)
        if stride <= 0 or rows <= 0 then
            return
        end
        local length = luau_imul(stride, rows)
        if (self.pixels_pGDParticleEmitter.n or #self.pixels_pGDParticleEmitter) < length then
            self.pixels_pGDParticleEmitter = java_typed_array("I", java_new_array(0, (((length + luau_idiv(length, 4)) + 2147483648) % 4294967296 - 2147483648)))
        end
        Arrays.fill(self.pixels_pGDParticleEmitter, 0, length, 0)
        do
            local i = 0
            while i < self.count_pGDParticleEmitter do
            local p = self.particles_pGDParticleEmitter[i + 1]
            local t = p.age / p.life
            local alpha = self:channel(3, t)
            local red = self:channel(0, t)
            local green = self:channel(1, t)
            local blue = self:channel(2, t)
            local scale = self.initialSize_pGDParticleEmitter + t * self.sizeChange_pGDParticleEmitter
            local w = math.max(1, JR.toint(math.floor(self.width_pGDParticleEmitter * scale + 0.5)))
            local h = math.max(1, JR.toint(math.floor(self.height_pGDParticleEmitter * scale + 0.5)))
            local cx = (((JR.toint(math.floor(p.x + 0.5)) - left) + 2147483648) % 4294967296 - 2147483648)
            local cy = (((JR.toint(math.floor(p.y + 0.5)) - top) + 2147483648) % 4294967296 - 2147483648)
            if self.disk_pGDParticleEmitter then
                do
                    local dy = math.max((((-(w)) + 2147483648) % 4294967296 - 2147483648), (((-(cy)) + 2147483648) % 4294967296 - 2147483648))
                    while dy <= math.min(w, (((rows - 1 - cy) + 2147483648) % 4294967296 - 2147483648)) do
                    local extent = JR.d2i(math.sqrt((w + 0.0) * (w + 0.0) - (dy + 0.0) * (dy + 0.0)))
                    do
                        local dx = math.max((((-(extent)) + 2147483648) % 4294967296 - 2147483648), (((-(cx)) + 2147483648) % 4294967296 - 2147483648))
                        while dx <= math.min(extent, (((stride - 1 - cx) + 2147483648) % 4294967296 - 2147483648)) do
                        self:blend((((luau_imul((cy + dy), stride) + cx + dx) + 2147483648) % 4294967296 - 2147483648), alpha, red, green, blue)
                        dx = dx + (1)
                        end
                    end
                    dy = dy + (1)
                    end
                end
            elseif self.line_pGDParticleEmitter then
                local direction = (function() if p.spin == 0.0 and (p.vx ~= 0.0 or p.vy ~= 0.0) then return math.atan(p.vy, p.vx) else return p.bearing + p.age * p.spin end end)()
                local cos = math.cos(direction)
                local sin = math.sin(direction)
                for j = luau_idiv((((-(w)) + 2147483648) % 4294967296 - 2147483648), 2), (((w - luau_idiv(w, 2)) + 2147483648) % 4294967296 - 2147483648) - 1 do
                    for k = luau_idiv((((-(h)) + 2147483648) % 4294967296 - 2147483648), 2), (((h - luau_idiv(h, 2)) + 2147483648) % 4294967296 - 2147483648) - 1 do
                        local px = (((cx + JR.toint(math.floor(cos * (j + 0.0) - sin * (k + 0.0) + 0.5))) + 2147483648) % 4294967296 - 2147483648)
                        local py = (((cy + JR.toint(math.floor(sin * (j + 0.0) + cos * (k + 0.0) + 0.5))) + 2147483648) % 4294967296 - 2147483648)
                        if px >= 0 and py >= 0 and px < stride and py < rows then
                            self:blend((((luau_imul(py, stride) + px) + 2147483648) % 4294967296 - 2147483648), alpha, red, green, blue)
                        end
                    end
                end
            elseif p.spin ~= 0.0 then
                local cos = math.cos(p.age * p.spin)
                local sin = math.sin(p.age * p.spin)
                local radius = JR.d2i(math.ceil(require("java.lang.Math").hypot(w, h) / 2.0))
                do
                    local py = math.max(0, (((cy - radius) + 2147483648) % 4294967296 - 2147483648))
                    while py < math.min(rows, (((cy + radius) + 2147483648) % 4294967296 - 2147483648)) do
                    do
                        local px = math.max(0, (((cx - radius) + 2147483648) % 4294967296 - 2147483648))
                        while px < math.min(stride, (((cx + radius) + 2147483648) % 4294967296 - 2147483648)) do
                        local dx = ((((px - cx) + 2147483648) % 4294967296 - 2147483648) + 0.0) + 0.5
                        local dy = ((((py - cy) + 2147483648) % 4294967296 - 2147483648) + 0.0) + 0.5
                        local sx = JR.d2i(math.floor((0.5 + (dx * cos + dy * sin) / (w + 0.0)) * (self.textureWidth_pGDParticleEmitter + 0.0)))
                        local sy = JR.d2i(math.floor((0.5 + (dy * cos - dx * sin) / (h + 0.0)) * (self.textureHeight_pGDParticleEmitter + 0.0)))
                        if sx < 0 or sy < 0 or sx >= self.textureWidth_pGDParticleEmitter or sy >= self.textureHeight_pGDParticleEmitter then
                            px = px + (1); continue
                        end
                        local sample = self.texture_pGDParticleEmitter[luau_imul(sy, self.textureWidth_pGDParticleEmitter) + sx + 1]
                        self:blend((((luau_imul(py, stride) + px) + 2147483648) % 4294967296 - 2147483648), luau_idiv(luau_imul(alpha, (JR.rshift(sample, 24))), 255), luau_idiv(luau_imul(red, (JR.band((JR.rshift(sample, 16)), 255))), 255), luau_idiv(luau_imul(green, (JR.band((JR.rshift(sample, 8)), 255))), 255), luau_idiv(luau_imul(blue, (JR.band(sample, 255))), 255))
                        px = px + (1)
                        end
                    end
                    py = py + (1)
                    end
                end
            else
                local ox = (((cx - luau_idiv(w, 2)) + 2147483648) % 4294967296 - 2147483648)
                local oy = (((cy - luau_idiv(h, 2)) + 2147483648) % 4294967296 - 2147483648)
                do
                    local py = math.max(0, oy)
                    while py < math.min(rows, (((oy + h) + 2147483648) % 4294967296 - 2147483648)) do
                    local sy = luau_idiv(luau_imul((py - oy), self.textureHeight_pGDParticleEmitter), h)
                    do
                        local px = math.max(0, ox)
                        while px < math.min(stride, (((ox + w) + 2147483648) % 4294967296 - 2147483648)) do
                        local sample = self.texture_pGDParticleEmitter[luau_imul(sy, self.textureWidth_pGDParticleEmitter) + luau_idiv(luau_imul((px - ox), self.textureWidth_pGDParticleEmitter), w) + 1]
                        self:blend((((luau_imul(py, stride) + px) + 2147483648) % 4294967296 - 2147483648), luau_idiv(luau_imul(alpha, (JR.rshift(sample, 24))), 255), luau_idiv(luau_imul(red, (JR.band((JR.rshift(sample, 16)), 255))), 255), luau_idiv(luau_imul(green, (JR.band((JR.rshift(sample, 8)), 255))), 255), luau_idiv(luau_imul(blue, (JR.band(sample, 255))), 255))
                        px = px + (1)
                        end
                    end
                    py = py + (1)
                    end
                end
            end
            i = i + (1)
            end
        end
        for i = 0, length - 1 do
            local pixel = self.pixels_pGDParticleEmitter[i + 1]
            local alpha = JR.rshift(pixel, 24)
            if alpha > 0 and alpha < 255 then
                self.pixels_pGDParticleEmitter[i + 1] = JR.bor(JR.bor(JR.bor((JR.lshift(alpha, 24)), (JR.lshift((luau_idiv((JR.band((JR.rshift(pixel, 16)), 255)) * 255, alpha)), 16))), (JR.lshift((luau_idiv((JR.band((JR.rshift(pixel, 8)), 255)) * 255, alpha)), 8))), (luau_idiv((JR.band(pixel, 255)) * 255, alpha)))
            end
        end
        graphics:drawRGB(self.pixels_pGDParticleEmitter, 0, stride, (((x + left) + 2147483648) % 4294967296 - 2147483648), (((y + top) + 2147483648) % 4294967296 - 2147483648), stride, rows, true)
end

return GDParticleEmitter

