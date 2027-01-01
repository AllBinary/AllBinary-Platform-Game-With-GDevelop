--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDRenderView = {}
JR.loaded["org.allbinary.game.layer.GDRenderView"] = GDRenderView

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Exception = JR.java_lazy("java.lang.Exception")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDProjectEditor = java_lazy("org.allbinary.game.canvas.GDProjectEditor")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDCameraProjection = java_lazy("org.allbinary.game.layer.GDCameraProjection")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")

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

-- Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
-- class table GDRenderView is declared before the requires
GDRenderView.__index = GDRenderView
GDRenderView.className = "GDRenderView"
GDRenderView.javaClassName = "org.allbinary.game.layer.GDRenderView"

function GDRenderView:_init_fields()
    self.layers_pGDRenderView = AllBinaryGameLayerManager.getNullInstance()
    if self.left == nil then self.left = 0 end
    if self.top == nil then self.top = 0 end
    if self.width_pGDRenderView == nil then self.width_pGDRenderView = 0 end
    if self.height_pGDRenderView == nil then self.height_pGDRenderView = 0 end
    self.excluded_pGDRenderView = ""
    self.projectPart_pGDRenderView = ""
end

function GDRenderView._jinit(self)
    GDRenderView._init_fields(self)
    return self
end

function GDRenderView.new()
    return GDRenderView._jinit(setmetatable({}, GDRenderView))
end


function GDRenderView:showProject(part, width, height)
        self.width_pGDRenderView = width
        self.height_pGDRenderView = height
        self.projectPart_pGDRenderView = part
end


function GDRenderView:capture(layers, left, top, width, height, excluded)
        self.layers_pGDRenderView = layers
        self.left = left
        self.top = top
        self.width_pGDRenderView = width
        self.height_pGDRenderView = height
        self.excluded_pGDRenderView = excluded
end


-- throws Exception
function GDRenderView:paint(graphics, x, y, width, height)
        if #self.projectPart_pGDRenderView > 0 then
            local color = graphics:getColor()
            GDProjectEditor.getInstance():paintPart(graphics, self.projectPart_pGDRenderView, x, y, self.width_pGDRenderView, self.height_pGDRenderView)
            graphics:setColor(color)
            return true
        end
        if self.width_pGDRenderView <= 0 or self.height_pGDRenderView <= 0 or width <= 0 or height <= 0 then
            return false
        end
        local clipX = graphics:getClipX()
        local clipY = graphics:getClipY()
        local clipW = graphics:getClipWidth()
        local clipH = graphics:getClipHeight()
        if x >= (((clipX + clipW) + 2147483648) % 4294967296 - 2147483648) or y >= (((clipY + clipH) + 2147483648) % 4294967296 - 2147483648) or (((x + width) + 2147483648) % 4294967296 - 2147483648) <= clipX or (((y + height) + 2147483648) % 4294967296 - 2147483648) <= clipY then
            return true
        end
        local projection = GDCameraProjection.getInstance()
        local saved = projection:clipViewport(graphics, x, y, width, height)
        local mapped = false
        local try_ok, try_error, try_value = pcall(function()
            mapped = projection:viewport(graphics, x, y, (width + 0.0) / (self.width_pGDRenderView + 0.0), (height + 0.0) / (self.height_pGDRenderView + 0.0))
            if not (mapped) then
                do return "__jreturn", false end
            end
            for i = (((self.layers_pGDRenderView:getSize() - 1) + 2147483648) % 4294967296 - 2147483648), 0, -1 do
                if not (java_instanceof(self.layers_pGDRenderView:getLayerAt(i), GDGameLayer)) then
                    continue
                end
                local item = self.layers_pGDRenderView:getLayerAt(i)
                if not (item:isVisible()) or item:isDestroyed() or not rawequal(item.renderView, GDRenderView.EMPTY) or (self.excluded_pGDRenderView == item.gdObject.name_f) then
                    continue
                end
                item:paintView(graphics, self.left, self.top, true)
            end
        end)
        do -- finally
            if mapped then
                projection:transform(graphics, 1.0)
            end
            projection:restoreViewport(graphics, saved, clipX, clipY, clipW, clipH)
        end
        if not try_ok then error(try_error, 0) end
        if try_ok and try_error == "__jreturn" then return try_value end
        return true
end

GDRenderView.EMPTY = GDRenderView.new()

return GDRenderView

