--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDBitmapText = {}
JR.loaded["org.allbinary.game.layer.GDBitmapText"] = GDBitmapText

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local Character = JR.java_lazy("java.lang.Character")
local Math = JR.java_lazy("java.lang.Math")
local StringBuilder = JR.java_lazy("java.lang.StringBuilder")
local Exception = JR.java_lazy("java.lang.Exception")
local HashMap = java_lazy("java.util.HashMap")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDRichText = java_lazy("org.allbinary.game.layer.GDRichText")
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

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth > 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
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

-- Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
-- class table GDBitmapText is declared before the requires
GDBitmapText.__index = GDBitmapText
GDBitmapText.className = "GDBitmapText"
GDBitmapText.javaClassName = "org.allbinary.game.layer.GDBitmapText"

function GDBitmapText:_init_fields()
    self.glyphs_pGDBitmapText = HashMap.new()
    if self.lineHeight_pGDBitmapText == nil then self.lineHeight_pGDBitmapText = 0 end
    if self.wrap_pGDBitmapText == nil then self.wrap_pGDBitmapText = 0 end
    if self.atlasWidth_pGDBitmapText == nil then self.atlasWidth_pGDBitmapText = 0 end
    if self.scale_pGDBitmapText == nil then self.scale_pGDBitmapText = 0.0 end
    self.atlas_pGDBitmapText = java_typed_array("I", java_new_array(0, 0))
    self.pixels_pGDBitmapText = java_typed_array("I", java_new_array(0, 0))
    self.mask_pGDBitmapText = java_typed_array("I", java_new_array(0, 0))
    if self.width_f_pGDBitmapText == nil then self.width_f_pGDBitmapText = 0 end
    if self.height_f_pGDBitmapText == nil then self.height_f_pGDBitmapText = 0 end
    if self.tint_f_pGDBitmapText == nil then self.tint_f_pGDBitmapText = 0 end
    self.text_f_pGDBitmapText = ""
    self.recolor_pGDBitmapText = true
    self.outlined_pGDBitmapText = ""
    if self.buttonThickness_pGDBitmapText == nil then self.buttonThickness_pGDBitmapText = 0 end
    if self.buttonColor_pGDBitmapText == nil then self.buttonColor_pGDBitmapText = 0 end
    self.buttonPixels_pGDBitmapText = java_typed_array("I", java_new_array(0, 0))
end

function GDBitmapText._jinit(self, ...)
    local count = select("#", ...)
    if count == 0 then return GDBitmapText._new0(self, ...)
    elseif count == 6 then return GDBitmapText._new6(self, ...)
    end
    error("No constructor of GDBitmapText takes " .. count .. " arguments")
end

function GDBitmapText.new(...)
    local self = setmetatable({}, GDBitmapText)
    GDBitmapText._jinit(self, ...)
    return self
end


function GDBitmapText:buttonOutline(thickness, color)
        if rawequal(self, GDBitmapText.EMPTY) then
            return
        end
        local edge = (function() if thickness > 0 and not ((#color == 0)) then return GDRichText.rgb(color) else return 0 end end)()
        if self.buttonThickness_pGDBitmapText == thickness and self.buttonColor_pGDBitmapText == edge then
            return
        end
        self.buttonThickness_pGDBitmapText = thickness
        self.buttonColor_pGDBitmapText = edge
        self.recolor_pGDBitmapText = true
end


function GDBitmapText._new0(self)
    GDBitmapText._init_fields(self)
    return self
end


function GDBitmapText._new6(self, asset, metrics, scale, wrap, tint, initial)
    GDBitmapText._init_fields(self)
        local image = GDWorldImage.load(asset)
        self.atlasWidth_pGDBitmapText = image:getWidth()
        self.atlas_pGDBitmapText = java_typed_array("I", java_new_array(0, luau_imul(self.atlasWidth_pGDBitmapText, image:getHeight())))
        image:getRGB(self.atlas_pGDBitmapText, 0, self.atlasWidth_pGDBitmapText, 0, 0, self.atlasWidth_pGDBitmapText, image:getHeight())
        self.scale_pGDBitmapText = scale
        self.wrap_pGDBitmapText = wrap
        self.tint_f_pGDBitmapText = tint
        local fields = metrics:split(",")
        self.lineHeight_pGDBitmapText = JR.parse_int(JR.parse_args(fields[1]))
        do
            local i = 1
            while (((i + 7) + 2147483648) % 4294967296 - 2147483648) < (fields.n or #fields) do
            local glyph = java_typed_array("I", java_new_array(0, 7))
            for k = 0, 7 - 1 do
                glyph[k + 1] = JR.parse_int(JR.parse_args(fields[i + k + 1 + 1]))
            end
            self.glyphs_pGDBitmapText:put(JR.parse_int(JR.parse_args(fields[i + 1])), glyph)
            i = (((i + (8)) + 2147483648) % 4294967296 - 2147483648)
            end
        end
        local value = require("java.lang.StringBuilder").new()
        if not ((#initial == 0)) then
            for java_i_N67600, code in JR.each(initial:split(",")) do
                value:append(require("allbinary_java").to_char(JR.parse_int(JR.parse_args(code))))
            end
        end
        self:setText(tostring(value))
    return self
end


function GDBitmapText:text()
        return self.text_f_pGDBitmapText
end


function GDBitmapText:tint()
        return self.tint_f_pGDBitmapText
end


function GDBitmapText:width()
        return self.width_f_pGDBitmapText
end


function GDBitmapText:height()
        return self.height_f_pGDBitmapText
end


function GDBitmapText:setTint(color)
        if not rawequal(self, GDBitmapText.EMPTY) and self.tint_f_pGDBitmapText ~= color then
            self.tint_f_pGDBitmapText = color
            self.recolor_pGDBitmapText = true
        end
end


function GDBitmapText:wordWidth(start)
        local length = 0
        do
            local i = start
            while i < #self.text_f_pGDBitmapText and not ((string.match(string.sub(self.text_f_pGDBitmapText, (i) + 1, (i) + 1), "^%s$") ~= nil)) do
            local glyph = self.glyphs_pGDBitmapText:get(require("allbinary_java").char_code(string.sub(self.text_f_pGDBitmapText, (i) + 1, (i) + 1)))
            if glyph ~= nil then
                length = (((length + (glyph[7])) + 2147483648) % 4294967296 - 2147483648)
            end
            i = (((i + (1)) + 2147483648) % 4294967296 - 2147483648)
            end
        end
        return length
end


function GDBitmapText:colorGlyphs(symbols, rgb)
        self.outlined_pGDBitmapText = (function() if (JR.band(rgb, 0xffffff)) == 0xffffff then return symbols else return "" end end)()
        do
            local i = 0
            while i < #symbols do
            local glyph = self.glyphs_pGDBitmapText:get(require("allbinary_java").char_code(string.sub(symbols, (i) + 1, (i) + 1)))
            if glyph == nil then
                i = i + (1); continue
            end
            do
                local y = 0
                while y < glyph[4] do
                local start = (((luau_imul((glyph[2] + y), self.atlasWidth_pGDBitmapText) + glyph[1]) + 2147483648) % 4294967296 - 2147483648)
                do
                    local x = 0
                    while x < glyph[3] do
                    self.atlas_pGDBitmapText[start + x + 1] = JR.bor((JR.band(self.atlas_pGDBitmapText[start + x + 1], (0xff000000 - 0x100000000))), (JR.band(rgb, 0xffffff)))
                    x = x + (1)
                    end
                end
                y = y + (1)
                end
            end
            i = i + (1)
            end
        end
end


function GDBitmapText:setText(value)
        if rawequal(self, GDBitmapText.EMPTY) or (self.text_f_pGDBitmapText == value) then
            return
        end
        self.text_f_pGDBitmapText = value
        local maxWidth = 0
        for pass = 0, 2 - 1 do
            local x = 0
            local y = 0
            do
                local i = 0
                while i < #value do
                local letter = string.sub(value, (i) + 1, (i) + 1)
                if letter == "\n" then
                    x = 0
                    y = (((y + (self.lineHeight_pGDBitmapText)) + 2147483648) % 4294967296 - 2147483648)
                    i = i + (1); continue
                end
                local glyph = self.glyphs_pGDBitmapText:get(require("allbinary_java").char_code(letter))
                if glyph == nil then
                    i = i + (1); continue
                end
                if self.wrap_pGDBitmapText > 0 and x > 0 and i > 0 and (string.match(string.sub(value, (i - 1) + 1, (i - 1) + 1), "^%s$") ~= nil) and (((((x + self:wordWidth(i)) + 2147483648) % 4294967296 - 2147483648)) + 0.0) * self.scale_pGDBitmapText > (self.wrap_pGDBitmapText + 0.0) then
                    x = 0
                    y = (((y + (self.lineHeight_pGDBitmapText)) + 2147483648) % 4294967296 - 2147483648)
                end
                if pass == 1 then
                    if ((string.find(self.outlined_pGDBitmapText, letter, 1, true) or 0) - 1) >= 0 then
                        self:outline(glyph, (((x + glyph[5]) + 2147483648) % 4294967296 - 2147483648), (((y + glyph[6]) + 2147483648) % 4294967296 - 2147483648))
                    end
                    self:drawGlyph(glyph, (((x + glyph[5]) + 2147483648) % 4294967296 - 2147483648), (((y + glyph[6]) + 2147483648) % 4294967296 - 2147483648))
                end
                maxWidth = math.max(maxWidth, (((x + glyph[5] + glyph[3]) + 2147483648) % 4294967296 - 2147483648))
                x = (((x + (glyph[7])) + 2147483648) % 4294967296 - 2147483648)
                i = i + (1)
                end
            end
            if pass == 0 then
                self.width_f_pGDBitmapText = math.max(1, JR.d2i(math.ceil((maxWidth + 0.0) * self.scale_pGDBitmapText)))
                self.height_f_pGDBitmapText = math.max(1, JR.d2i(math.ceil((((((y + self.lineHeight_pGDBitmapText) + 2147483648) % 4294967296 - 2147483648)) + 0.0) * self.scale_pGDBitmapText)))
                self.mask_pGDBitmapText = java_typed_array("I", java_new_array(0, luau_imul(self.width_f_pGDBitmapText, self.height_f_pGDBitmapText)))
                self.pixels_pGDBitmapText = java_typed_array("I", java_new_array(0, (self.mask_pGDBitmapText.n or #self.mask_pGDBitmapText)))
            end
        end
        self.recolor_pGDBitmapText = true
end


function GDBitmapText:drawGlyph(glyph, dx, dy)
        local left = JR.toint(math.floor((dx + 0.0) * self.scale_pGDBitmapText + 0.5))
        local top = JR.toint(math.floor((dy + 0.0) * self.scale_pGDBitmapText + 0.5))
        do
            local y = 0
            while (y + 0.0) < (glyph[4] + 0.0) * self.scale_pGDBitmapText and (((top + y) + 2147483648) % 4294967296 - 2147483648) < self.height_f_pGDBitmapText do
            if (((top + y) + 2147483648) % 4294967296 - 2147483648) < 0 then
                y = (((y + (1)) + 2147483648) % 4294967296 - 2147483648); continue
            end
            do
                local x = 0
                while (x + 0.0) < (glyph[3] + 0.0) * self.scale_pGDBitmapText and (((left + x) + 2147483648) % 4294967296 - 2147483648) < self.width_f_pGDBitmapText do
                if (((left + x) + 2147483648) % 4294967296 - 2147483648) < 0 then
                    x = (((x + (1)) + 2147483648) % 4294967296 - 2147483648); continue
                end
                local pixel = self.atlas_pGDBitmapText[luau_imul((glyph[2] + JR.d2i(((y + 0.0) / self.scale_pGDBitmapText))), self.atlasWidth_pGDBitmapText) + glyph[1] + JR.d2i(((x + 0.0) / self.scale_pGDBitmapText)) + 1]
                if (JR.rshift(pixel, 24)) ~= 0 then
                    self.mask_pGDBitmapText[luau_imul((top + y), self.width_f_pGDBitmapText) + left + x + 1] = pixel
                end
                x = (((x + (1)) + 2147483648) % 4294967296 - 2147483648)
                end
            end
            y = (((y + (1)) + 2147483648) % 4294967296 - 2147483648)
            end
        end
end


function GDBitmapText:outline(glyph, dx, dy)
        local left = JR.d2i(((dx + 0.0) * self.scale_pGDBitmapText))
        local top = JR.d2i(((dy + 0.0) * self.scale_pGDBitmapText))
        do
            local y = 0
            while (y + 0.0) < (glyph[4] + 0.0) * self.scale_pGDBitmapText do
            do
                local x = 0
                while (x + 0.0) < (glyph[3] + 0.0) * self.scale_pGDBitmapText do
                local pixel = self.atlas_pGDBitmapText[luau_imul((glyph[2] + JR.d2i(((y + 0.0) / self.scale_pGDBitmapText))), self.atlasWidth_pGDBitmapText) + glyph[1] + JR.d2i(((x + 0.0) / self.scale_pGDBitmapText)) + 1]
                if (JR.rshift(pixel, 24)) < 128 then
                    x = x + (1); continue
                end
                do
                    local row = math.max(0, (((top + y - 1) + 2147483648) % 4294967296 - 2147483648))
                    while row <= math.min((((self.height_f_pGDBitmapText - 1) + 2147483648) % 4294967296 - 2147483648), (((top + y + 1) + 2147483648) % 4294967296 - 2147483648)) do
                    do
                        local col = math.max(0, (((left + x - 1) + 2147483648) % 4294967296 - 2147483648))
                        while col <= math.min((((self.width_f_pGDBitmapText - 1) + 2147483648) % 4294967296 - 2147483648), (((left + x + 1) + 2147483648) % 4294967296 - 2147483648)) do
                        local index = (((luau_imul(row, self.width_f_pGDBitmapText) + col) + 2147483648) % 4294967296 - 2147483648)
                        if self.mask_pGDBitmapText[index + 1] == 0 then
                            self.mask_pGDBitmapText[index + 1] = (0xff202020 - 0x100000000)
                        end
                        col = col + (1)
                        end
                    end
                    row = row + (1)
                    end
                end
                x = x + (1)
                end
            end
            y = y + (1)
            end
        end
end


function GDBitmapText:paint(graphics, x, y)
        if (self.pixels_pGDBitmapText.n or #self.pixels_pGDBitmapText) == 0 then
            return
        end
        if self.recolor_pGDBitmapText then
            if self.buttonThickness_pGDBitmapText > 0 and (self.buttonPixels_pGDBitmapText.n or #self.buttonPixels_pGDBitmapText) ~= (self.mask_pGDBitmapText.n or #self.mask_pGDBitmapText) then
                self.buttonPixels_pGDBitmapText = java_typed_array("I", java_new_array(0, (self.mask_pGDBitmapText.n or #self.mask_pGDBitmapText)))
            end
            for i = 0, (self.mask_pGDBitmapText.n or #self.mask_pGDBitmapText) - 1 do
                local pixel = self.mask_pGDBitmapText[i + 1]
                if self.buttonThickness_pGDBitmapText > 0 then
                    self.buttonPixels_pGDBitmapText[i + 1] = JR.bor((JR.band(pixel, (0xff000000 - 0x100000000))), (JR.band(self.buttonColor_pGDBitmapText, 0xffffff)))
                end
                local red = luau_idiv((JR.band((JR.rshift(pixel, 16)), 255)) * (JR.band((JR.rshift(self.tint_f_pGDBitmapText, 16)), 255)), 255)
                local green = luau_idiv((JR.band((JR.rshift(pixel, 8)), 255)) * (JR.band((JR.rshift(self.tint_f_pGDBitmapText, 8)), 255)), 255)
                local blue = luau_idiv((JR.band(pixel, 255)) * (JR.band(self.tint_f_pGDBitmapText, 255)), 255)
                self.pixels_pGDBitmapText[i + 1] = JR.bor(JR.bor(JR.bor((JR.band(pixel, (0xff000000 - 0x100000000))), (JR.lshift(red, 16))), (JR.lshift(green, 8))), blue)
            end
            self.recolor_pGDBitmapText = false
        end
        if self.buttonThickness_pGDBitmapText > 0 then
            for step = 0, 16 - 1 do
                local dx = JR.toint(math.floor((self.buttonThickness_pGDBitmapText + 0.0) * math.cos(luau_ldiv(step * require("java.lang.Math").PI, 8)) + 0.5))
                local dy = JR.toint(math.floor((self.buttonThickness_pGDBitmapText + 0.0) * math.sin(luau_ldiv(step * require("java.lang.Math").PI, 8)) + 0.5))
                graphics:drawRGB(self.buttonPixels_pGDBitmapText, 0, self.width_f_pGDBitmapText, (((x + dx) + 2147483648) % 4294967296 - 2147483648), (((y + dy) + 2147483648) % 4294967296 - 2147483648), self.width_f_pGDBitmapText, self.height_f_pGDBitmapText, true)
            end
        end
        graphics:drawRGB(self.pixels_pGDBitmapText, 0, self.width_f_pGDBitmapText, x, y, self.width_f_pGDBitmapText, self.height_f_pGDBitmapText, true)
end

GDBitmapText.EMPTY = GDBitmapText.new()

return GDBitmapText

