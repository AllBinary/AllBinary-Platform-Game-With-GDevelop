--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDCameraProjection = {}
JR.loaded["org.allbinary.game.layer.GDCameraProjection"] = GDCameraProjection

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Exception = JR.java_lazy("java.lang.Exception")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local IndexedAnimation = java_lazy("org.allbinary.animation.IndexedAnimation")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")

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
        return 1.0
end


function GDCameraProjection:endOpacity(graphics, previous)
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
        return false
end


function GDCameraProjection:supportsSliderRotation()
        return false
end


function GDCameraProjection:rotateSlider(graphics, zoom, angle, centerX, centerY)
end


function GDCameraProjection:supportsWidthScale()
        return false
end


function GDCameraProjection:scaleWidth(graphics, widthScale, originX)
        return graphics
end


function GDCameraProjection:reflect(graphics, zoom, y, height)
        self:transform(graphics, zoom)
end


function GDCameraProjection:transform(graphics, zoom)
end

GDCameraProjection.instance_f = GDCameraProjection.new()

return GDCameraProjection

