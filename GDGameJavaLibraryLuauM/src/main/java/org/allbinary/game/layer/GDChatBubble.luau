--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDChatBubble = {}
JR.loaded["org.allbinary.game.layer.GDChatBubble"] = GDChatBubble

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDRichText = java_lazy("org.allbinary.game.layer.GDRichText")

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

-- Screen-space speech bubble with a multiline label and optional name tag. 
-- class table GDChatBubble is declared before the requires
GDChatBubble.__index = GDChatBubble
GDChatBubble.className = "GDChatBubble"
GDChatBubble.javaClassName = "org.allbinary.game.layer.GDChatBubble"

function GDChatBubble:_init_fields()
    if self.background_pGDChatBubble == nil then self.background_pGDChatBubble = 0 end
    if self.tag_pGDChatBubble == nil then self.tag_pGDChatBubble = 0 end
    self.message_pGDChatBubble = ""
    self.title_pGDChatBubble = ""
    self.lines_pGDChatBubble = java_new_array(nil, 0)
    if self.x_pGDChatBubble == nil then self.x_pGDChatBubble = 0 end
    if self.y_pGDChatBubble == nil then self.y_pGDChatBubble = 0 end
    if self.width_pGDChatBubble == nil then self.width_pGDChatBubble = 0 end
    if self.height_pGDChatBubble == nil then self.height_pGDChatBubble = 0 end
    self.style_pGDChatBubble = GDRichText.new()
    self.nameStyle_pGDChatBubble = GDRichText.new()
    self.nameLayers_pGDChatBubble = java_new_array(nil, 0)
    self.pixels_pGDChatBubble = java_typed_array("I", java_new_array(0, 0))
    self.heading_pGDChatBubble = java_typed_array("I", java_new_array(0, 0))
end


function GDChatBubble._jinit(self, background, tag)
    GDChatBubble._init_fields(self)
        self.background_pGDChatBubble = GDRichText.rgb(background)
        self.tag_pGDChatBubble = (function() if (#tag == 0) then return self.background_pGDChatBubble else return GDRichText.rgb(tag) end end)()
    return self
end

function GDChatBubble.new(...)
    local self = setmetatable({}, GDChatBubble)
    GDChatBubble._jinit(self, ...)
    return self
end


function GDChatBubble:update(x, y, message, title)
        self.x_pGDChatBubble = x
        self.y_pGDChatBubble = y
        self.title_pGDChatBubble = title
        if not ((self.message_pGDChatBubble == message)) then
            self.message_pGDChatBubble = message
            self.lines_pGDChatBubble = message:split("\n", -(1))
        end
end


function GDChatBubble:nameLayer(layer)
        if (self.nameLayers_pGDChatBubble.n or #self.nameLayers_pGDChatBubble) == 0 or not rawequal(self.nameLayers_pGDChatBubble[1], layer) then
            self.nameLayers_pGDChatBubble = {layer}
        end
end


function GDChatBubble:paint(graphics, layer)
        self.style_pGDChatBubble.size_f = (function() if (self.lines_pGDChatBubble.n or #self.lines_pGDChatBubble) > 4 then return 16 else return 20 end end)()
        self.style_pGDChatBubble.color = 0
        local w = math.max(100, (((layer.gdObject.width + 48) + 2147483648) % 4294967296 - 2147483648))
        local h = math.max(60, (((layer.gdObject.height + 36) + 2147483648) % 4294967296 - 2147483648))
        local px = (((self.x_pGDChatBubble - 32) + 2147483648) % 4294967296 - 2147483648)
        local py = (((self.y_pGDChatBubble - 24 - h) + 2147483648) % 4294967296 - 2147483648)
        if w ~= self.width_pGDChatBubble or h ~= self.height_pGDChatBubble then
            self.width_pGDChatBubble = w
            self.height_pGDChatBubble = h
            self.pixels_pGDChatBubble = java_typed_array("I", java_new_array(0, luau_imul(w, (h + 24))))
            for row = 0, (((h + 24) + 2147483648) % 4294967296 - 2147483648) - 1 do
                local radius = math.max(0, 10 - math.min(row, (((h - 1 - row) + 2147483648) % 4294967296 - 2147483648)))
                local inset = (function() if row < h then return (((10 - JR.d2i(math.sqrt((((100 - luau_imul(radius, radius)) + 2147483648) % 4294967296 - 2147483648)))) + 2147483648) % 4294967296 - 2147483648) else return 0 end end)()
                local start = (function() if row < h then return inset else return 32 end end)()
                local end_ = (function() if row < h then return (((w - inset) + 2147483648) % 4294967296 - 2147483648) else return (((32 + h + 24 - row) + 2147483648) % 4294967296 - 2147483648) end end)()
                for col = start, end_ - 1 do
                    self.pixels_pGDChatBubble[luau_imul(row, w) + col + 1] = JR.bor((0xff000000 - 0x100000000), self.background_pGDChatBubble)
                end
            end
        end
        graphics:drawRGB(self.pixels_pGDChatBubble, 0, w, px, py, w, (((h + 24) + 2147483648) % 4294967296 - 2147483648), true)
        if not ((#self.title_pGDChatBubble == 0)) then
            local labelWidth = (((15 + #self.title_pGDChatBubble * 10) + 2147483648) % 4294967296 - 2147483648)
            if (self.heading_pGDChatBubble.n or #self.heading_pGDChatBubble) ~= (((labelWidth * 24) + 2147483648) % 4294967296 - 2147483648) then
                self.heading_pGDChatBubble = java_typed_array("I", java_new_array(0, (((labelWidth * 24) + 2147483648) % 4294967296 - 2147483648)))
                for i = 0, (self.heading_pGDChatBubble.n or #self.heading_pGDChatBubble) - 1 do
                    self.heading_pGDChatBubble[i + 1] = JR.bor((0xff000000 - 0x100000000), self.tag_pGDChatBubble)
                end
            end
            graphics:drawRGB(self.heading_pGDChatBubble, 0, labelWidth, (((px - 3) + 2147483648) % 4294967296 - 2147483648), (((py - 15) + 2147483648) % 4294967296 - 2147483648), labelWidth, 24, true)
            if (self.nameLayers_pGDChatBubble.n or #self.nameLayers_pGDChatBubble) ~= 0 then
                self.nameStyle_pGDChatBubble.size_f = 15
                self.nameStyle_pGDChatBubble.color = 0xffffff
                self.nameStyle_pGDChatBubble:paint(graphics, self.nameLayers_pGDChatBubble[1], (((px + 4) + 2147483648) % 4294967296 - 2147483648), (((py - 12) + 2147483648) % 4294967296 - 2147483648))
            end
        end
        if not (self.style_pGDChatBubble:paint(graphics, layer, (((px + 24) + 2147483648) % 4294967296 - 2147483648), (((py + 18) + 2147483648) % 4294967296 - 2147483648))) then
            self:fallback(graphics)
        end
end


function GDChatBubble:fallback(graphics)
        local font = graphics:getFont()
        local row = font:getHeight()
        local longest = font:stringWidth(self.title_pGDChatBubble)
        for java_i_N69238, line in JR.each(self.lines_pGDChatBubble) do
            longest = math.max(longest, font:stringWidth(line))
        end
        local left = (((self.x_pGDChatBubble - 32) + 2147483648) % 4294967296 - 2147483648)
        local top = (((self.y_pGDChatBubble - 24 - self.height_pGDChatBubble) + 2147483648) % 4294967296 - 2147483648)
        local previous = graphics:getColor()
        graphics:setColor(self.background_pGDChatBubble)
        graphics:fillRoundRect(left, top, (((longest + 48) + 2147483648) % 4294967296 - 2147483648), (((luau_imul(row, (self.lines_pGDChatBubble.n or #self.lines_pGDChatBubble)) + 36) + 2147483648) % 4294967296 - 2147483648), 20, 20)
        for index = 0, 25 - 1 do
            graphics:drawLine(self.x_pGDChatBubble, (((self.y_pGDChatBubble - index) + 2147483648) % 4294967296 - 2147483648), (((self.x_pGDChatBubble + index) + 2147483648) % 4294967296 - 2147483648), (((self.y_pGDChatBubble - index) + 2147483648) % 4294967296 - 2147483648))
        end
        graphics:setColor(0)
        for index = 0, (self.lines_pGDChatBubble.n or #self.lines_pGDChatBubble) - 1 do
            graphics:drawString(self.lines_pGDChatBubble[index + 1], (((left + 24) + 2147483648) % 4294967296 - 2147483648), (((top + 18 + luau_imul(index, row)) + 2147483648) % 4294967296 - 2147483648), JR.bor(Graphics.LEFT, Graphics.TOP))
        end
        if not ((#self.title_pGDChatBubble == 0)) then
            graphics:setColor(self.tag_pGDChatBubble)
            graphics:fillRoundRect((((left - 3) + 2147483648) % 4294967296 - 2147483648), (((top - luau_idiv(row, 2)) + 2147483648) % 4294967296 - 2147483648), (((font:stringWidth(self.title_pGDChatBubble) + 16) + 2147483648) % 4294967296 - 2147483648), (((row + 6) + 2147483648) % 4294967296 - 2147483648), 10, 10)
            graphics:setColor(0xffffff)
            graphics:drawString(self.title_pGDChatBubble, (((left + 4) + 2147483648) % 4294967296 - 2147483648), (((top - luau_idiv(row, 2) + 3) + 2147483648) % 4294967296 - 2147483648), JR.bor(Graphics.LEFT, Graphics.TOP))
        end
        graphics:setColor(previous)
end

GDChatBubble.NONE = GDChatBubble.new("255;255;255", "")

return GDChatBubble

