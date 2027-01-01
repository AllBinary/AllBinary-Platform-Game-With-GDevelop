--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDLightMap = {}
JR.loaded["org.allbinary.game.layer.GDLightMap"] = GDLightMap

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local Arrays = java_lazy("java.util.Arrays")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDCameraProjection = java_lazy("org.allbinary.game.layer.GDCameraProjection")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local Light, Obstacle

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

-- Additive colored lights with a polar depth buffer for polygon shadows. 
-- class table GDLightMap is declared before the requires
GDLightMap.__index = GDLightMap
GDLightMap.className = "GDLightMap"
GDLightMap.javaClassName = "org.allbinary.game.layer.GDLightMap"
Light = {}
    Light.__index = Light
    Light.className = "Light"
    Light.javaClassName = "org.allbinary.game.layer.GDLightMap$Light"
    GDLightMap.Light = Light

    function Light:_init_fields()
        if self.layer == nil then self.layer = nil end
        if self.textured == nil then self.textured = false end
        if self.radius == nil then self.radius = 0 end
        if self.tint == nil then self.tint = nil end
        if self.ray == nil then self.ray = nil end
        self.reach = java_typed_array("D", java_new_array(0.0, GDLightMap.RAYS))
        self.dx = java_typed_array("D", java_new_array(0.0, GDLightMap.RAYS))
        self.dy = java_typed_array("D", java_new_array(0.0, GDLightMap.RAYS))
    end
    

    function Light._jinit(self, layer, radius, red, green, blue, texture)
        Light._init_fields(self)
            self.layer = layer
            self.textured = not ((#texture == 0))
            self.radius = radius
            local side = (((radius * 2) + 2147483648) % 4294967296 - 2147483648)
            self.tint = java_typed_array("I", java_new_array(0, luau_imul(side, side)))
            self.ray = java_typed_array("S", java_new_array(0, luau_imul(side, side)))
            local width = 1
            local height = 1
            local source = {jt = "I", -(1)}
            if not ((#texture == 0)) then
                local image = GDWorldImage.load(texture)
                width = image:getWidth()
                height = image:getHeight()
                source = java_typed_array("I", java_new_array(0, luau_imul(width, height)))
                image:getRGB(source, 0, width, 0, 0, width, height)
            end
            for i = 0, GDLightMap.RAYS - 1 do
                self.dx[i + 1] = math.cos((i + 0.0) * GDLightMap.ANGLE)
                self.dy[i + 1] = math.sin((i + 0.0) * GDLightMap.ANGLE)
            end
            for y = 0, side - 1 do
                for x = 0, side - 1 do
                    local index = (((luau_imul(y, side) + x) + 2147483648) % 4294967296 - 2147483648)
                    local distance = require("java.lang.Math").hypot((((x - radius) + 2147483648) % 4294967296 - 2147483648), (((y - radius) + 2147483648) % 4294967296 - 2147483648))
                    if distance >= (radius + 0.0) then
                        continue
                    end
                    local angle = math.atan((((y - radius) + 2147483648) % 4294967296 - 2147483648), (((x - radius) + 2147483648) % 4294967296 - 2147483648))
                    self.ray[index + 1] = (JR.band((JR.band(JR.toint(math.floor(angle / GDLightMap.ANGLE + 0.5)), (GDLightMap.RAYS - 1))) + 0x8000, 0xFFFF) - 0x8000)
                    local pixel = source[luau_imul((luau_idiv(luau_imul(y, height), side)), width) + luau_idiv(luau_imul(x, width), side) + 1]
                    local strength = (1.0 - distance / (radius + 0.0)) * ((JR.rshift(pixel, 24)) + 0.0) * ((JR.band(pixel, 255)) + 0.0) / 65025.0
                    self.tint[index + 1] = JR.bor(JR.bor((JR.lshift(JR.d2i(((red + 0.0) * strength)), 16)), (JR.lshift(JR.d2i(((green + 0.0) * strength)), 8))), JR.d2i(((blue + 0.0) * strength)))
                end
            end
        return self
    end

    function Light.new(...)
        local self = setmetatable({}, Light)
        Light._jinit(self, ...)
        return self
    end
    

    function Light:shadow(points)
            local x = self.layer:getXP()
            local y = self.layer:getYP()
            for i = 0, (points.n or #points) - 1, 2 do
                local j = luau_irem(((((i + 2) + 2147483648) % 4294967296 - 2147483648)), (points.n or #points))
                local ax = points[i + 1] - (x + 0.0)
                local ay = points[i + 1 + 1] - (y + 0.0)
                local ex = points[j + 1] - points[i + 1]
                local ey = points[j + 1 + 1] - points[i + 1 + 1]
                local cross = ax * ey - ay * ex
                for rayIndex = 0, GDLightMap.RAYS - 1 do
                    local determinant = self.dx[rayIndex + 1] * ey - self.dy[rayIndex + 1] * ex
                    if math.abs(determinant) < 0.000001 then
                        continue
                    end
                    local distance = cross / determinant
                    if distance < 0.0 or distance * distance >= self.reach[rayIndex + 1] then
                        continue
                    end
                    local position = (ax * self.dy[rayIndex + 1] - ay * self.dx[rayIndex + 1]) / determinant
                    if position >= 0.0 and position <= 1.0 then
                        self.reach[rayIndex + 1] = distance * distance
                    end
                end
            end
    end

Obstacle = {}
    Obstacle.__index = Obstacle
    Obstacle.className = "Obstacle"
    Obstacle.javaClassName = "org.allbinary.game.layer.GDLightMap$Obstacle"
    GDLightMap.Obstacle = Obstacle

    function Obstacle:_init_fields()
        if self.layer == nil then self.layer = nil end
        if self.vertices == nil then self.vertices = nil end
        if self.world == nil then self.world = nil end
        if self.width_pGDLightMap == nil then self.width_pGDLightMap = 0.0 end
        if self.height_pGDLightMap == nil then self.height_pGDLightMap = 0.0 end
    end
    

    function Obstacle._jinit(self, layer, width, height, vertices)
        Obstacle._init_fields(self)
            self.layer = layer
            self.width_pGDLightMap = width
            self.height_pGDLightMap = height
            self.vertices = vertices
            self.world = java_typed_array("D", java_new_array(0.0, (vertices.n or #vertices)))
        return self
    end

    function Obstacle.new(...)
        local self = setmetatable({}, Obstacle)
        Obstacle._jinit(self, ...)
        return self
    end
    

    function Obstacle:update()
            local angle = math.rad(self.layer.gdObject:Angle())
            local cos = math.cos(angle)
            local sin = math.sin(angle)
            local w = self.layer.gdObject.width
            local h = self.layer.gdObject.height
            for i = 0, (self.vertices.n or #self.vertices) - 1, 2 do
                local x = (self.vertices[i + 1] / self.width_pGDLightMap - 0.5) * w
                local y = (self.vertices[i + 1 + 1] / self.height_pGDLightMap - 0.5) * h
                self.world[i + 1] = (self.layer:getXP() + 0.0) + (w + 0.0) * 0.5 + cos * x - sin * y
                self.world[i + 1 + 1] = (self.layer:getYP() + 0.0) + (h + 0.0) * 0.5 + sin * x + cos * y
            end
    end


function GDLightMap:_init_fields()
    self.lights_pGDLightMap = ArrayList.new()
    self.obstacles_pGDLightMap = ArrayList.new()
    self.pixels_pGDLightMap = java_typed_array("I", java_new_array(0, 0))
    self.colors_pGDLightMap = java_typed_array("I", java_new_array(0, 0))
    if self.width_pGDLightMap == nil then self.width_pGDLightMap = 0 end
    if self.height_pGDLightMap == nil then self.height_pGDLightMap = 0 end
    if self.ambient_pGDLightMap == nil then self.ambient_pGDLightMap = 0 end
    if self.ready_pGDLightMap == nil then self.ready_pGDLightMap = false end
end

function GDLightMap._jinit(self)
    GDLightMap._init_fields(self)
    return self
end

function GDLightMap.new()
    return GDLightMap._jinit(setmetatable({}, GDLightMap))
end


function GDLightMap:reset()
        self.ready_pGDLightMap = false
        self.lights_pGDLightMap:clear()
        self.obstacles_pGDLightMap:clear()
        self.width_pGDLightMap = 0
end


function GDLightMap:initialized()
        return self.width_pGDLightMap > 0
end


function GDLightMap:begin(width, height, red, green, blue)
        self.width_pGDLightMap = width
        self.height_pGDLightMap = height
        self.ambient_pGDLightMap = JR.bor(JR.bor((JR.lshift(red, 16)), (JR.lshift(green, 8))), blue)
        self.pixels_pGDLightMap = java_typed_array("I", java_new_array(0, luau_imul(width, height)))
        self.colors_pGDLightMap = java_typed_array("I", java_new_array(0, luau_imul(width, height)))
end


-- throws Exception
function GDLightMap:addLight(layers, radius, red, green, blue, texture)
        do
            local i = 0
            while i < layers:size() do
            local layer = layers:get(i)
            if self.lights_pGDLightMap:isEmpty() then
                layer.lightMap = self
            end
            self.lights_pGDLightMap:add(Light.new(layer, radius, red, green, blue, texture))
            i = i + (1)
            end
        end
end


function GDLightMap:addObstacle(layers, width, height, points)
        do
            local i = 0
            while i < layers:size() do
            self.obstacles_pGDLightMap:add(Obstacle.new(layers:get(i), width, height, points))
            i = i + (1)
            end
        end
end


function GDLightMap:finish()
        self.ready_pGDLightMap = true
end


function GDLightMap:paint(graphics)
        if not (self.ready_pGDLightMap) or self.width_pGDLightMap == 0 or not (GDCameraProjection.getInstance():readFrame(graphics, self.pixels_pGDLightMap, self.width_pGDLightMap, self.height_pGDLightMap)) then
            return
        end
        Arrays.fill(self.colors_pGDLightMap, self.ambient_pGDLightMap)
        for java_i_N67748, obstacle in JR.each(self.obstacles_pGDLightMap) do
            obstacle:update()
        end
        for java_i_N67820, light in JR.each(self.lights_pGDLightMap) do
            if not (light.layer:isVisible()) or not (light.layer.sceneLayerVisible) then
                continue
            end
            local radius = light.radius
            Arrays.fill(light.reach, luau_imul(radius, radius))
            for java_i_N68011, obstacle in JR.each(self.obstacles_pGDLightMap) do
                if obstacle.layer:isVisible() and obstacle.layer.sceneLayerVisible then
                    light:shadow(obstacle.world)
                end
            end
            local cx = light.layer:getXP()
            local cy = light.layer:getYP()
            local angle = (function() if light.textured then return light.layer.gdObject:Angle() else return 0 end end)()
            local cos = math.cos(math.rad(angle))
            local sin = math.sin(math.rad(angle))
            local right = math.min((((cx + radius) + 2147483648) % 4294967296 - 2147483648), self.width_pGDLightMap)
            local bottom = math.min((((cy + radius) + 2147483648) % 4294967296 - 2147483648), self.height_pGDLightMap)
            local left = math.max(0, (((cx - radius) + 2147483648) % 4294967296 - 2147483648))
            for y = math.max(0, (((cy - radius) + 2147483648) % 4294967296 - 2147483648)), bottom - 1 do
                local dy = (((y - cy) + 2147483648) % 4294967296 - 2147483648)
                local index = (((JR.add(y * self.width_pGDLightMap, left)) + 2147483648) % 4294967296 - 2147483648)
                local sample = (((luau_imul((dy + radius), radius) * 2 + left - cx + radius) + 2147483648) % 4294967296 - 2147483648)
                do
                    local x = left
                    while x < right do
                    local dx = (((x - cx) + 2147483648) % 4294967296 - 2147483648)
                    local rgb = 0
                    if angle == 0 then
                        rgb = light.tint[sample + 1]
                    else
                        local u = (((radius + JR.toint(math.floor((dx + 0.0) * cos + (dy + 0.0) * sin + 0.5))) + 2147483648) % 4294967296 - 2147483648)
                        local v = (((radius + JR.toint(math.floor((dy + 0.0) * cos - (dx + 0.0) * sin + 0.5))) + 2147483648) % 4294967296 - 2147483648)
                        if u < 0 or v < 0 or u >= (((radius * 2) + 2147483648) % 4294967296 - 2147483648) or v >= (((radius * 2) + 2147483648) % 4294967296 - 2147483648) then
                            x = x + (1); index = (((index + (1)) + 2147483648) % 4294967296 - 2147483648); sample = (((sample + (1)) + 2147483648) % 4294967296 - 2147483648); continue
                        end
                        rgb = light.tint[luau_imul(v, radius) * 2 + u + 1]
                    end
                    if rgb == 0 or ((((luau_imul(dx, dx) + luau_imul(dy, dy)) + 2147483648) % 4294967296 - 2147483648) + 0.0) > light.reach[light.ray[sample + 1] + 1] then
                        x = x + (1); index = (((index + (1)) + 2147483648) % 4294967296 - 2147483648); sample = (((sample + (1)) + 2147483648) % 4294967296 - 2147483648); continue
                    end
                    local old = self.colors_pGDLightMap[index + 1]
                    self.colors_pGDLightMap[index + 1] = JR.bor(JR.bor((JR.lshift(math.min(255, (JR.arshift(old, 16)) + (JR.arshift(rgb, 16))), 16)), (JR.lshift(math.min(255, (JR.band((JR.arshift(old, 8)), 255)) + (JR.band((JR.arshift(rgb, 8)), 255))), 8))), math.min(255, (JR.band(old, 255)) + (JR.band(rgb, 255))))
                    x = x + (1)
                    index = (((index + (1)) + 2147483648) % 4294967296 - 2147483648)
                    sample = (((sample + (1)) + 2147483648) % 4294967296 - 2147483648)
                    end
                end
            end
        end
        for index = 0, (self.pixels_pGDLightMap.n or #self.pixels_pGDLightMap) - 1 do
            local pixel = self.pixels_pGDLightMap[index + 1]
            local color = self.colors_pGDLightMap[index + 1]
            self.pixels_pGDLightMap[index + 1] = JR.bor(JR.bor(JR.bor((0xff000000 - 0x100000000), (JR.lshift((luau_idiv((JR.band(JR.arshift(pixel, 16), 255)) * (JR.arshift(color, 16)), 255)), 16))), (JR.lshift((luau_idiv((JR.band(JR.arshift(pixel, 8), 255)) * (JR.band(JR.arshift(color, 8), 255)), 255)), 8))), luau_idiv((JR.band(pixel, 255)) * (JR.band(color, 255)), 255))
        end
        graphics:drawRGB(self.pixels_pGDLightMap, 0, self.width_pGDLightMap, 0, 0, self.width_pGDLightMap, self.height_pGDLightMap, false)
end

GDLightMap.NONE = GDLightMap.new()
GDLightMap.RAYS = 1024
GDLightMap.ANGLE = luau_ldiv(2 * require("java.lang.Math").PI, GDLightMap.RAYS)

return GDLightMap

