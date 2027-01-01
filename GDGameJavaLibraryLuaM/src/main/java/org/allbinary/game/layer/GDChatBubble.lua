-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDChatBubble = {}
package.loaded["org.allbinary.game.layer.GDChatBubble"] = GDChatBubble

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
        self.tag_pGDChatBubble = (function() if tag:isEmpty() then return self.background_pGDChatBubble else return GDRichText.rgb(tag) end end)()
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
        if rawequal((self.nameLayers_pGDChatBubble.n or #self.nameLayers_pGDChatBubble), 0) or not rawequal(self.nameLayers_pGDChatBubble[1], layer) then
            self.nameLayers_pGDChatBubble = {layer}
        end
end


function GDChatBubble:paint(graphics, layer)
        self.style_pGDChatBubble.size_f = (function() if (self.lines_pGDChatBubble.n or #self.lines_pGDChatBubble) > 4 then return 16 else return 20 end end)()
        self.style_pGDChatBubble.color = 0
        local w = math.max(100, (((layer.gdObject.width + 48) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        local h = math.max(60, (((layer.gdObject.height + 36) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        local px = (((self.x_pGDChatBubble - 32) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local py = (((self.y_pGDChatBubble - 24 - h) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if not rawequal(w, self.width_pGDChatBubble) or not rawequal(h, self.height_pGDChatBubble) then
            self.width_pGDChatBubble = w
            self.height_pGDChatBubble = h
            self.pixels_pGDChatBubble = java_typed_array("I", java_new_array(0, (((w * (h + 24)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
            for row = 0, (((h + 24) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - 1 do
                local radius = math.max(0, (((10 - math.min(row, (((h - 1 - row) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                local inset = (function() if row < h then return (((10 - java_int(math.sqrt((((100 - radius * radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return 0 end end)()
                local start = (function() if row < h then return inset else return 32 end end)()
                local end_ = (function() if row < h then return (((w - inset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return (((32 + h + 24 - row) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                for col = start, end_ - 1 do
                    self.pixels_pGDChatBubble[row * w + col + 1] = (0xff000000 - 0x100000000) | self.background_pGDChatBubble
                end
            end
        end
        graphics:drawRGB(self.pixels_pGDChatBubble, 0, w, px, py, w, (((h + 24) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), true)
        if not ((#self.title_pGDChatBubble == 0)) then
            local labelWidth = (((15 + #self.title_pGDChatBubble * 10) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if not rawequal((self.heading_pGDChatBubble.n or #self.heading_pGDChatBubble), (((labelWidth * 24) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) then
                self.heading_pGDChatBubble = java_typed_array("I", java_new_array(0, (((labelWidth * 24) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
                for i = 0, (self.heading_pGDChatBubble.n or #self.heading_pGDChatBubble) - 1 do
                    self.heading_pGDChatBubble[i + 1] = (0xff000000 - 0x100000000) | self.tag_pGDChatBubble
                end
            end
            graphics:drawRGB(self.heading_pGDChatBubble, 0, labelWidth, (((px - 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((py - 15) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), labelWidth, 24, true)
            if not rawequal((self.nameLayers_pGDChatBubble.n or #self.nameLayers_pGDChatBubble), 0) then
                self.nameStyle_pGDChatBubble.size_f = 15
                self.nameStyle_pGDChatBubble.color = 0xffffff
                self.nameStyle_pGDChatBubble:paint(graphics, self.nameLayers_pGDChatBubble[1], (((px + 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((py - 12) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
        end
        if not (self.style_pGDChatBubble:paint(graphics, layer, (((px + 24) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((py + 18) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) then
            self:fallback(graphics)
        end
end


function GDChatBubble:fallback(graphics)
        local font = graphics:getFont()
        local row = font:getHeight()
        local longest = font:stringWidth(self.title_pGDChatBubble)
        for java_i_N69238, line in require("allbinary_java").each(self.lines_pGDChatBubble) do
            longest = math.max(longest, font:stringWidth(line))
        end
        local left = (((self.x_pGDChatBubble - 32) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local top = (((self.y_pGDChatBubble - 24 - self.height_pGDChatBubble) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local previous = graphics:getColor()
        graphics:setColor(self.background_pGDChatBubble)
        graphics:fillRoundRect(left, top, (((longest + 48) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((row * (self.lines_pGDChatBubble.n or #self.lines_pGDChatBubble) + 36) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 20, 20)
        for index = 0, 25 - 1 do
            graphics:drawLine(self.x_pGDChatBubble, (((self.y_pGDChatBubble - index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.x_pGDChatBubble + index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.y_pGDChatBubble - index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end
        graphics:setColor(0)
        for index = 0, (self.lines_pGDChatBubble.n or #self.lines_pGDChatBubble) - 1 do
            graphics:drawString(self.lines_pGDChatBubble[index + 1], (((left + 24) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + 18 + index * row) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), Graphics.LEFT | Graphics.TOP)
        end
        if not ((#self.title_pGDChatBubble == 0)) then
            graphics:setColor(self.tag_pGDChatBubble)
            graphics:fillRoundRect((((left - 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top - java_idiv(row, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((font:stringWidth(self.title_pGDChatBubble) + 16) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((row + 6) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 10, 10)
            graphics:setColor(0xffffff)
            graphics:drawString(self.title_pGDChatBubble, (((left + 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top - java_idiv(row, 2) + 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), Graphics.LEFT | Graphics.TOP)
        end
        graphics:setColor(previous)
end

GDChatBubble.NONE = GDChatBubble.new("255;255;255", "")

return GDChatBubble

