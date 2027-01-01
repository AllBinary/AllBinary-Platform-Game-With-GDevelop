--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDSkeletalSprite = {}
JR.loaded["org.allbinary.game.layer.GDSkeletalSprite"] = GDSkeletalSprite

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local IllegalStateException = JR.java_lazy("java.lang.IllegalStateException")
local HashMap = java_lazy("java.util.HashMap")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local Factory, Texture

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

-- A single optional animation binding per live layer. 
-- class table GDSkeletalSprite is declared before the requires
GDSkeletalSprite.__index = GDSkeletalSprite
GDSkeletalSprite.className = "GDSkeletalSprite"
GDSkeletalSprite.javaClassName = "org.allbinary.game.layer.GDSkeletalSprite"
Factory = {}
    Factory.__index = Factory
    Factory.className = "Factory"
    Factory.javaClassName = "org.allbinary.game.layer.GDSkeletalSprite$Factory"
    GDSkeletalSprite.Factory = Factory

    function Factory._jinit(self)
        return self
    end

    function Factory.new()
        return Factory._jinit(setmetatable({}, Factory))
    end
    

    -- throws Exception
    function Factory:create(width, height)
            return GDSkeletalSprite.EMPTY
    end

Texture = {}
    Texture.__index = Texture
    Texture.className = "Texture"
    Texture.javaClassName = "org.allbinary.game.layer.GDSkeletalSprite$Texture"
    GDSkeletalSprite.Texture = Texture

    function Texture:_init_fields()
        if self.width == nil then self.width = 0 end
        if self.height == nil then self.height = 0 end
        if self.pixels == nil then self.pixels = nil end
    end
    

    function Texture._jinit(self, asset)
        Texture._init_fields(self)
            local source = GDWorldImage.load(asset)
            self.width = source:getWidth()
            self.height = source:getHeight()
            self.pixels = java_typed_array("I", java_new_array(0, luau_imul(self.width, self.height)))
            source:getRGB(self.pixels, 0, self.width, 0, 0, self.width, self.height)
        return self
    end

    function Texture.new(...)
        local self = setmetatable({}, Texture)
        Texture._jinit(self, ...)
        return self
    end


function GDSkeletalSprite:_init_fields()
    if self.fractionalMillis_pGDSkeletalSprite == nil then self.fractionalMillis_pGDSkeletalSprite = 0.0 end
    if self.horizontalAnchor == nil then self.horizontalAnchor = 0.0 end
    if self.verticalAnchor == nil then self.verticalAnchor = 0.0 end
end

function GDSkeletalSprite._jinit(self)
    GDSkeletalSprite._init_fields(self)
    return self
end

function GDSkeletalSprite.new()
    return GDSkeletalSprite._jinit(setmetatable({}, GDSkeletalSprite))
end


function GDSkeletalSprite:offsetX(width)
        return math.floor((width + 0.0) * self.horizontalAnchor + 0.5)
end


function GDSkeletalSprite:offsetY(height)
        return math.floor((height + 0.0) * self.verticalAnchor + 0.5)
end


function GDSkeletalSprite:scaledMillis(elapsed, speed)
        if elapsed <= 0 or speed == 0.0 then
            return 0
        end
        local scaled = JR.add(self.fractionalMillis_pGDSkeletalSprite, elapsed * math.abs(speed))
        local whole = JR.d2l(scaled)
        self.fractionalMillis_pGDSkeletalSprite = scaled - (whole + 0.0)
        return whole
end


function GDSkeletalSprite.register(key, factory)
        GDSkeletalSprite.FACTORIES:put(key, factory)
end


-- throws Exception
function GDSkeletalSprite.update(layer, key, millis)
        if rawequal(layer.skeleton, GDSkeletalSprite.EMPTY) then
            local factory = GDSkeletalSprite.FACTORIES:get(key)
            if factory == nil then
                error(require("java.lang.IllegalStateException").new("Missing skeletal sprite factory " .. JR.to_string(key)), 0)
            end
            local width = layer.gdObject.width
            local height = layer.gdObject.height
            if width <= 0 or height <= 0 then
                return
            end
            layer.skeleton = factory:create(width, height)
        end
        local clip = layer.gdObject:getAnimationFromIndex(layer.gdObject.animation)
        layer.skeleton:setMixDuration(layer.gdObject.animationMixingDuration)
        local pixels = layer.skeleton:advance(clip, (function() if layer.animationPaused then return 0 else return layer.skeleton:scaledMillis(millis, layer.gdObject.timeScale) end end)())
        if (pixels.n or #pixels) ~= 0 then
            if (layer.worldImage.n or #layer.worldImage) == 0 then
                local first = Image.createRGBImage(pixels, layer.gdObject.width, layer.gdObject.height, true)
                layer.worldImage = {GDWorldImage.new(first)}
            end
            layer.worldImage[1]:setFrame(pixels)
        end
end


function GDSkeletalSprite:setMixDuration(seconds)
end


-- throws Exception
function GDSkeletalSprite:advance(clip, millis)
        return java_typed_array("I", java_new_array(0, 0))
end

GDSkeletalSprite.EMPTY = GDSkeletalSprite.new()
GDSkeletalSprite.FACTORIES = HashMap.new()

return GDSkeletalSprite

