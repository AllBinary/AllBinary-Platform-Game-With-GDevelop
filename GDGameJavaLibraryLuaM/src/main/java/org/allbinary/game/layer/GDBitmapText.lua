-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDBitmapText = {}
package.loaded["org.allbinary.game.layer.GDBitmapText"] = GDBitmapText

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
        if rawequal(self.buttonThickness_pGDBitmapText, thickness) and rawequal(self.buttonColor_pGDBitmapText, edge) then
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
        scale = scale + 0.0
        local image = GDWorldImage.load(asset)
        self.atlasWidth_pGDBitmapText = image:getWidth()
        self.atlas_pGDBitmapText = java_typed_array("I", java_new_array(0, (((self.atlasWidth_pGDBitmapText * image:getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        image:getRGB(self.atlas_pGDBitmapText, 0, self.atlasWidth_pGDBitmapText, 0, 0, self.atlasWidth_pGDBitmapText, image:getHeight())
        self.scale_pGDBitmapText = scale
        self.wrap_pGDBitmapText = wrap
        self.tint_f_pGDBitmapText = tint
        local fields = metrics:split(",")
        self.lineHeight_pGDBitmapText = require("java.lang.Integer").parseInt(fields[1])
        do
            local i = 1
            while (((i + 7) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < (fields.n or #fields) do
            local glyph = java_typed_array("I", java_new_array(0, 7))
            for k = 0, 7 - 1 do
                glyph[k + 1] = require("java.lang.Integer").parseInt(fields[i + k + 1 + 1])
            end
            self.glyphs_pGDBitmapText:put(require("java.lang.Integer").parseInt(fields[i + 1]), glyph)
            i = (((i + (8)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        local value = require("java.lang.StringBuilder").new()
        if not ((#initial == 0)) then
            for java_i_N67600, code in require("allbinary_java").each(initial:split(",")) do
                value:append(require("allbinary_java").to_char(require("java.lang.Integer").parseInt(code)))
            end
        end
        self:setText(require("allbinary_java").to_string(value))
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
        if not rawequal(self, GDBitmapText.EMPTY) and not rawequal(self.tint_f_pGDBitmapText, color) then
            self.tint_f_pGDBitmapText = color
            self.recolor_pGDBitmapText = true
        end
end


function GDBitmapText:wordWidth(start)
        local length = 0
        do
            local i = start
            while i < #self.text_f_pGDBitmapText and not ((string.match(string.sub(self.text_f_pGDBitmapText, (i) + 1, (i) + 1), "^%s$") ~= nil)) do
            local glyph = self.glyphs_pGDBitmapText:get(java_int(string.sub(self.text_f_pGDBitmapText, (i) + 1, (i) + 1)))
            if not rawequal(glyph, nil) then
                length = (((length + (glyph[7])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return length
end


function GDBitmapText:colorGlyphs(symbols, rgb)
        self.outlined_pGDBitmapText = (function() if rawequal((rgb & 0xffffff), 0xffffff) then return symbols else return "" end end)()
        for i = 0, #symbols - 1 do
            do
            local glyph = self.glyphs_pGDBitmapText:get(java_int(string.sub(symbols, (i) + 1, (i) + 1)))
            if rawequal(glyph, nil) then
                goto continue_N68720
            end
            for y = 0, glyph[4] - 1 do
                local start = ((((glyph[2] + y) * self.atlasWidth_pGDBitmapText + glyph[1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                for x = 0, glyph[3] - 1 do
                    self.atlas_pGDBitmapText[start + x + 1] = (self.atlas_pGDBitmapText[start + x + 1] & (0xff000000 - 0x100000000)) | (rgb & 0xffffff)
                end
            end
            end
            ::continue_N68720::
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
            for i = 0, value:length() - 1 do
                do
                local letter = value:charAt(i)
                if rawequal(letter, "\n") then
                    x = 0
                    y = (((y + (self.lineHeight_pGDBitmapText)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    goto continue_N69574
                end
                local glyph = self.glyphs_pGDBitmapText:get(require("allbinary_java").char_code(letter))
                if rawequal(glyph, nil) then
                    goto continue_N69574
                end
                if self.wrap_pGDBitmapText > 0 and x > 0 and i > 0 and (string.match(value:charAt(i - 1), "^%s$") ~= nil) and (((((x + self:wordWidth(i)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * self.scale_pGDBitmapText > (self.wrap_pGDBitmapText + 0.0) then
                    x = 0
                    y = (((y + (self.lineHeight_pGDBitmapText)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
                if rawequal(pass, 1) then
                    if ((string.find(self.outlined_pGDBitmapText, letter, 1, true) or 0) - 1) >= 0 then
                        self:outline(glyph, (((x + glyph[5]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + glyph[6]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    end
                    self:drawGlyph(glyph, (((x + glyph[5]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + glyph[6]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                end
                maxWidth = math.max(maxWidth, (((x + glyph[5] + glyph[3]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                x = (((x + (glyph[7])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
                ::continue_N69574::
            end
            if rawequal(pass, 0) then
                self.width_f_pGDBitmapText = math.max(1, java_int(math.ceil((maxWidth + 0.0) * self.scale_pGDBitmapText)))
                self.height_f_pGDBitmapText = math.max(1, java_int(math.ceil((((((y + self.lineHeight_pGDBitmapText) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * self.scale_pGDBitmapText)))
                self.mask_pGDBitmapText = java_typed_array("I", java_new_array(0, (((self.width_f_pGDBitmapText * self.height_f_pGDBitmapText) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
                self.pixels_pGDBitmapText = java_typed_array("I", java_new_array(0, (self.mask_pGDBitmapText.n or #self.mask_pGDBitmapText)))
            end
        end
        self.recolor_pGDBitmapText = true
end


function GDBitmapText:drawGlyph(glyph, dx, dy)
        local left = (((java_round_l((dx + 0.0) * self.scale_pGDBitmapText)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local top = (((java_round_l((dy + 0.0) * self.scale_pGDBitmapText)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        do
            local y = 0
            while (y + 0.0) < (glyph[4] + 0.0) * self.scale_pGDBitmapText and (((top + y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < self.height_f_pGDBitmapText do
            do
            if (((top + y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < 0 then
                goto continue_N71181
            end
            do
                local x = 0
                while (x + 0.0) < (glyph[3] + 0.0) * self.scale_pGDBitmapText and (((left + x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < self.width_f_pGDBitmapText do
                do
                if (((left + x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < 0 then
                    goto continue_N71233
                end
                local pixel = self.atlas_pGDBitmapText[(glyph[2] + java_int(((y + 0.0) / self.scale_pGDBitmapText))) * self.atlasWidth_pGDBitmapText + glyph[1] + java_int(((x + 0.0) / self.scale_pGDBitmapText)) + 1]
                if not rawequal(((((pixel) & 0xFFFFFFFF) >> ((24) & 31))), 0) then
                    self.mask_pGDBitmapText[(top + y) * self.width_f_pGDBitmapText + left + x + 1] = pixel
                end
                end
                ::continue_N71233::
                x = (((x + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            end
            end
            ::continue_N71181::
            y = (((y + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
end


function GDBitmapText:outline(glyph, dx, dy)
        local left = java_int(((dx + 0.0) * self.scale_pGDBitmapText))
        local top = java_int(((dy + 0.0) * self.scale_pGDBitmapText))
        for y = 0, (glyph[4] + 0.0) * self.scale_pGDBitmapText - 1 do
            for x = 0, (glyph[3] + 0.0) * self.scale_pGDBitmapText - 1 do
                do
                local pixel = self.atlas_pGDBitmapText[(glyph[2] + java_int(((y + 0.0) / self.scale_pGDBitmapText))) * self.atlasWidth_pGDBitmapText + glyph[1] + java_int(((x + 0.0) / self.scale_pGDBitmapText)) + 1]
                if ((((pixel) & 0xFFFFFFFF) >> ((24) & 31))) < 128 then
                    goto continue_N72106
                end
                for row = math.max(0, (((top + y - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), math.min((((self.height_f_pGDBitmapText - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + y + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) do
                    for col = math.max(0, (((left + x - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), math.min((((self.width_f_pGDBitmapText - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((left + x + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) do
                        local index = (((row * self.width_f_pGDBitmapText + col) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        if rawequal(self.mask_pGDBitmapText[index + 1], 0) then
                            self.mask_pGDBitmapText[index + 1] = (0xff202020 - 0x100000000)
                        end
                    end
                end
                end
                ::continue_N72106::
            end
        end
end


function GDBitmapText:paint(graphics, x, y)
        if rawequal((self.pixels_pGDBitmapText.n or #self.pixels_pGDBitmapText), 0) then
            return
        end
        if self.recolor_pGDBitmapText then
            if self.buttonThickness_pGDBitmapText > 0 and not rawequal((self.buttonPixels_pGDBitmapText.n or #self.buttonPixels_pGDBitmapText), (self.mask_pGDBitmapText.n or #self.mask_pGDBitmapText)) then
                self.buttonPixels_pGDBitmapText = java_typed_array("I", java_new_array(0, (self.mask_pGDBitmapText.n or #self.mask_pGDBitmapText)))
            end
            for i = 0, (self.mask_pGDBitmapText.n or #self.mask_pGDBitmapText) - 1 do
                local pixel = self.mask_pGDBitmapText[i + 1]
                if self.buttonThickness_pGDBitmapText > 0 then
                    self.buttonPixels_pGDBitmapText[i + 1] = (pixel & (0xff000000 - 0x100000000)) | (self.buttonColor_pGDBitmapText & 0xffffff)
                end
                local red = java_idiv((((((pixel) & 0xFFFFFFFF) >> ((16) & 31))) & 255) * (((((self.tint_f_pGDBitmapText) & 0xFFFFFFFF) >> ((16) & 31))) & 255), 255)
                local green = java_idiv((((((pixel) & 0xFFFFFFFF) >> ((8) & 31))) & 255) * (((((self.tint_f_pGDBitmapText) & 0xFFFFFFFF) >> ((8) & 31))) & 255), 255)
                local blue = java_idiv((pixel & 255) * (self.tint_f_pGDBitmapText & 255), 255)
                self.pixels_pGDBitmapText[i + 1] = (pixel & (0xff000000 - 0x100000000)) | ((((((red) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((green) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | blue
            end
            self.recolor_pGDBitmapText = false
        end
        if self.buttonThickness_pGDBitmapText > 0 then
            for step = 0, 16 - 1 do
                local dx = (((java_round_l((self.buttonThickness_pGDBitmapText + 0.0) * math.cos(java_div(step * require("java.lang.Math").PI, 8)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local dy = (((java_round_l((self.buttonThickness_pGDBitmapText + 0.0) * math.sin(java_div(step * require("java.lang.Math").PI, 8)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                graphics:drawRGB(self.buttonPixels_pGDBitmapText, 0, self.width_f_pGDBitmapText, (((x + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.width_f_pGDBitmapText, self.height_f_pGDBitmapText, true)
            end
        end
        graphics:drawRGB(self.pixels_pGDBitmapText, 0, self.width_f_pGDBitmapText, x, y, self.width_f_pGDBitmapText, self.height_f_pGDBitmapText, true)
end

GDBitmapText.EMPTY = GDBitmapText.new()

return GDBitmapText

