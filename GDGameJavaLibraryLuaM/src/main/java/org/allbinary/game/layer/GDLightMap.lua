-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDLightMap = {}
package.loaded["org.allbinary.game.layer.GDLightMap"] = GDLightMap

local Light = {}
local Obstacle = {}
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
local Arrays = java_lazy("java.util.Arrays")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDCameraProjection = java_lazy("org.allbinary.game.layer.GDCameraProjection")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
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

-- Additive colored lights with a polar depth buffer for polygon shadows. 
-- class table GDLightMap is declared before the requires
GDLightMap.__index = GDLightMap
GDLightMap.className = "GDLightMap"
GDLightMap.javaClassName = "org.allbinary.game.layer.GDLightMap"
-- class table Light is declared before the requires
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
            local side = (((radius * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self.tint = java_typed_array("I", java_new_array(0, (((side * side) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
            self.ray = java_typed_array("S", java_new_array(0, (((side * side) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
            local width = 1
            local height = 1
            local source = {jt = "I", -(1)}
            if not ((#texture == 0)) then
                local image = GDWorldImage.load(texture)
                width = image:getWidth()
                height = image:getHeight()
                source = java_typed_array("I", java_new_array(0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
                image:getRGB(source, 0, width, 0, 0, width, height)
            end
            for i = 0, GDLightMap.RAYS - 1 do
                self.dx[i + 1] = math.cos((i + 0.0) * GDLightMap.ANGLE)
                self.dy[i + 1] = math.sin((i + 0.0) * GDLightMap.ANGLE)
            end
            for y = 0, side - 1 do
                for x = 0, side - 1 do
                    do
                    local index = (((y * side + x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local distance = require("java.lang.Math").hypot((((x - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    if distance >= (radius + 0.0) then
                        goto continue_N72172
                    end
                    local angle = math.atan((((y - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((x - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    self.ray[index + 1] = (((((((java_round_l(angle / GDLightMap.ANGLE)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) & (GDLightMap.RAYS - 1))) + 0x8000 & 0xFFFF) - 0x8000)
                    local pixel = source[(java_idiv((((y * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), side)) * width + java_idiv((((x * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), side) + 1]
                    local strength = (1.0 - distance / (radius + 0.0)) * (((((pixel) & 0xFFFFFFFF) >> ((24) & 31))) + 0.0) * ((pixel & 255) + 0.0) / 65025.0
                    self.tint[index + 1] = ((((((java_int(((red + 0.0) * strength))) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((java_int(((green + 0.0) * strength))) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | java_int(((blue + 0.0) * strength))
                    end
                    ::continue_N72172::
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
                local j = java_irem(((((i + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), (points.n or #points))
                local ax = points[i + 1] - (x + 0.0)
                local ay = points[i + 1 + 1] - (y + 0.0)
                local ex = points[j + 1] - points[i + 1]
                local ey = points[j + 1 + 1] - points[i + 1 + 1]
                local cross = ax * ey - ay * ex
                for rayIndex = 0, GDLightMap.RAYS - 1 do
                    do
                    local determinant = self.dx[rayIndex + 1] * ey - self.dy[rayIndex + 1] * ex
                    if math.abs(determinant) < 0.000001 then
                        goto continue_N73866
                    end
                    local distance = cross / determinant
                    if distance < 0.0 or distance * distance >= self.reach[rayIndex + 1] then
                        goto continue_N73866
                    end
                    local position = (ax * self.dy[rayIndex + 1] - ay * self.dx[rayIndex + 1]) / determinant
                    if position >= 0.0 and position <= 1.0 then
                        self.reach[rayIndex + 1] = distance * distance
                    end
                    end
                    ::continue_N73866::
                end
            end
    end

-- class table Obstacle is declared before the requires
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
            width = width + 0.0
            height = height + 0.0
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
                local x = ((self.vertices[i + 1] / self.width_pGDLightMap - 0.5) * w + 0.0)
                local y = ((self.vertices[i + 1 + 1] / self.height_pGDLightMap - 0.5) * h + 0.0)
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
        self.ambient_pGDLightMap = ((((((red) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((green) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | blue
        self.pixels_pGDLightMap = java_typed_array("I", java_new_array(0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        self.colors_pGDLightMap = java_typed_array("I", java_new_array(0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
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
            i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
end


function GDLightMap:addObstacle(layers, width, height, points)
        width = width + 0.0
        height = height + 0.0
        do
            local i = 0
            while i < layers:size() do
            self.obstacles_pGDLightMap:add(Obstacle.new(layers:get(i), width, height, points))
            i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
end


function GDLightMap:finish()
        self.ready_pGDLightMap = true
end


function GDLightMap:paint(graphics)
        if not (self.ready_pGDLightMap) or rawequal(self.width_pGDLightMap, 0) or not (GDCameraProjection.getInstance():readFrame(graphics, self.pixels_pGDLightMap, self.width_pGDLightMap, self.height_pGDLightMap)) then
            return
        end
        Arrays.fill(self.colors_pGDLightMap, self.ambient_pGDLightMap)
        for java_i_N67748, obstacle in require("allbinary_java").each(self.obstacles_pGDLightMap) do
            obstacle:update()
        end
        for java_i_N67820, light in require("allbinary_java").each(self.lights_pGDLightMap) do
            do
            if not (light.layer:isVisible()) or not (light.layer.sceneLayerVisible) then
                goto continue_N67820
            end
            local radius = light.radius
            Arrays.fill(light.reach, (((radius * radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            for java_i_N68011, obstacle in require("allbinary_java").each(self.obstacles_pGDLightMap) do
                if obstacle.layer:isVisible() and obstacle.layer.sceneLayerVisible then
                    light:shadow(obstacle.world)
                end
            end
            local cx = light.layer:getXP()
            local cy = light.layer:getYP()
            local angle = (function() if light.textured then return light.layer.gdObject:Angle() else return 0 end end)()
            local cos = math.cos(math.rad(angle))
            local sin = math.sin(math.rad(angle))
            local right = math.min((((cx + radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.width_pGDLightMap)
            local bottom = math.min((((cy + radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.height_pGDLightMap)
            local left = math.max(0, (((cx - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            for y = math.max(0, (((cy - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), bottom - 1 do
                local dy = (((y - cy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local index = (((y * self.width_pGDLightMap + left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local sample = ((((dy + radius) * radius * 2 + left - cx + radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                do
                    local x = left
                    while x < right do
                    do
                    local dx = (((x - cx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local rgb = 0
                    if rawequal(angle, 0) then
                        rgb = light.tint[sample + 1]
                    else
                        local u = (((radius + (((java_round_l((dx + 0.0) * cos + (dy + 0.0) * sin)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        local v = (((radius + (((java_round_l((dy + 0.0) * cos - (dx + 0.0) * sin)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        if u < 0 or v < 0 or u >= (((radius * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) or v >= (((radius * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                            goto continue_N68980
                        end
                        rgb = light.tint[v * radius * 2 + u + 1]
                    end
                    if rawequal(rgb, 0) or ((((dx * dx + dy * dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) > light.reach[light.ray[sample + 1] + 1] then
                        goto continue_N68980
                    end
                    local old = self.colors_pGDLightMap[index + 1]
                    self.colors_pGDLightMap[index + 1] = ((((((math.min(255, (((old) // (1 << ((16) & 31)))) + (((rgb) // (1 << ((16) & 31)))))) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((math.min(255, ((((old) // (1 << ((8) & 31)))) & 255) + ((((rgb) // (1 << ((8) & 31)))) & 255))) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | math.min(255, (old & 255) + (rgb & 255))
                    end
                    ::continue_N68980::
                    x = (((x + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    sample = (((sample + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    end
                end
            end
            end
            ::continue_N67820::
        end
        for index = 0, (self.pixels_pGDLightMap.n or #self.pixels_pGDLightMap) - 1 do
            local pixel = self.pixels_pGDLightMap[index + 1]
            local color = self.colors_pGDLightMap[index + 1]
            self.pixels_pGDLightMap[index + 1] = (0xff000000 - 0x100000000) | (((((((java_idiv((((pixel) // (1 << ((16) & 31))) & 255) * (((color) // (1 << ((16) & 31)))), 255))) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | (((((((java_idiv((((pixel) // (1 << ((8) & 31))) & 255) * (((color) // (1 << ((8) & 31))) & 255), 255))) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | java_idiv((pixel & 255) * (color & 255), 255)
        end
        graphics:drawRGB(self.pixels_pGDLightMap, 0, self.width_pGDLightMap, 0, 0, self.width_pGDLightMap, self.height_pGDLightMap, false)
end

GDLightMap.NONE = GDLightMap.new()
GDLightMap.RAYS = 1024
GDLightMap.ANGLE = (java_div(2 * require("java.lang.Math").PI, GDLightMap.RAYS) + 0.0)

return GDLightMap

