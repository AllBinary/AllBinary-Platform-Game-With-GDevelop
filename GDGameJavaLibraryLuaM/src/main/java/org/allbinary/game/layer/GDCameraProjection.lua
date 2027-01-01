-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDCameraProjection = {}
package.loaded["org.allbinary.game.layer.GDCameraProjection"] = GDCameraProjection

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
local IndexedAnimation = java_lazy("org.allbinary.animation.IndexedAnimation")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")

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

-- class table GDCameraProjection is declared before the requires
GDCameraProjection.__index = GDCameraProjection
GDCameraProjection.className = "GDCameraProjection"
GDCameraProjection.javaClassName = "org.allbinary.game.layer.GDCameraProjection"

function GDCameraProjection._jinit(self)
    return self
end

function GDCameraProjection.new()
    return GDCameraProjection._jinit(setmetatable({}, GDCameraProjection))
end


function GDCameraProjection.getInstance()
        return GDCameraProjection.instance_f
end


function GDCameraProjection.install(projection)
        GDCameraProjection.instance_f = projection
end


function GDCameraProjection:prepareSprite(animation)
end


function GDCameraProjection:beginOpacity(graphics, fraction)
        fraction = fraction + 0.0
        return 1.0
end


function GDCameraProjection:endOpacity(graphics, previous)
        previous = previous + 0.0
end


-- throws Exception
function GDCameraProjection:textBackdrop(layer, resource)
end


function GDCameraProjection:labelButtons(buttons)
end


function GDCameraProjection:beginLighting(graphics)
        return graphics
end


function GDCameraProjection:finishLighting(screen, scene)
end


function GDCameraProjection:publishFrame(scene)
end


function GDCameraProjection:readFrame(graphics, pixels, width, height)
        return false
end


function GDCameraProjection:clipViewport(graphics, x, y, width, height)
        graphics:clipRect(x, y, width, height)
        return 0
end


function GDCameraProjection:restoreViewport(graphics, saved, x, y, width, height)
        graphics:setClip(x, y, width, height)
end


function GDCameraProjection:viewport(graphics, x, y, scaleX, scaleY)
        scaleX = scaleX + 0.0
        scaleY = scaleY + 0.0
        return false
end


function GDCameraProjection:supportsSliderRotation()
        return false
end


function GDCameraProjection:rotateSlider(graphics, zoom, angle, centerX, centerY)
        zoom = zoom + 0.0
end


function GDCameraProjection:supportsWidthScale()
        return false
end


function GDCameraProjection:scaleWidth(graphics, widthScale, originX)
        widthScale = widthScale + 0.0
        return graphics
end


function GDCameraProjection:reflect(graphics, zoom, y, height)
        zoom = zoom + 0.0
        self:transform(graphics, zoom)
end


function GDCameraProjection:transform(graphics, zoom)
        zoom = zoom + 0.0
end

GDCameraProjection.instance_f = GDCameraProjection.new()

return GDCameraProjection

