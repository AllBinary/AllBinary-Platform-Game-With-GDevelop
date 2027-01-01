--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDWorldImage = {}
JR.loaded["org.allbinary.game.layer.GDWorldImage"] = GDWorldImage

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local System = JR.java_lazy("java.lang.System")
local Exception = JR.java_lazy("java.lang.Exception")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local Source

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

-- Unscaled single-frame scene images, projected around the sprite center. 
-- class table GDWorldImage is declared before the requires
GDWorldImage.__index = GDWorldImage
GDWorldImage.className = "GDWorldImage"
GDWorldImage.javaClassName = "org.allbinary.game.layer.GDWorldImage"
Source = {}
    Source.__index = Source
    Source.className = "Source"
    Source.javaClassName = "org.allbinary.game.layer.GDWorldImage$Source"
    GDWorldImage.Source = Source

    function Source._jinit(self)
        return self
    end

    function Source.new()
        return Source._jinit(setmetatable({}, Source))
    end
    

    -- throws Exception
    function Source:load(resource)
            return Image.createImage("/" .. JR.to_string(resource))
    end


function GDWorldImage:_init_fields()
    if self.source_pGDWorldImage == nil then self.source_pGDWorldImage = nil end
    if self.width_pGDWorldImage == nil then self.width_pGDWorldImage = 0 end
    if self.height_pGDWorldImage == nil then self.height_pGDWorldImage = 0 end
    self.original_pGDWorldImage = java_typed_array("I", java_new_array(0, 0))
    if self.suppliedFrame_pGDWorldImage == nil then self.suppliedFrame_pGDWorldImage = false end
    self.rotated_pGDWorldImage = java_typed_array("I", java_new_array(0, 0))
    if self.lastWidth_pGDWorldImage == nil then self.lastWidth_pGDWorldImage = 0 end
    if self.lastHeight_pGDWorldImage == nil then self.lastHeight_pGDWorldImage = 0 end
    self.lastAngle_pGDWorldImage = -(1)
    self.panelPixels_pGDWorldImage = java_typed_array("I", java_new_array(0, 0))
    if self.panelWidth_pGDWorldImage == nil then self.panelWidth_pGDWorldImage = 0 end
    if self.panelHeight_pGDWorldImage == nil then self.panelHeight_pGDWorldImage = 0 end
    self.panelBorders_pGDWorldImage = java_typed_array("I", java_new_array(0, 0))
    if self.tiledPanel_pGDWorldImage == nil then self.tiledPanel_pGDWorldImage = false end
    self.lastAlpha_pGDWorldImage = 255
    self.translucent_pGDWorldImage = java_new_array(nil, 0)
    self.repeated_pGDWorldImage = java_new_array(nil, 0)
    self.lastTint_pGDWorldImage = (0xffffffff - 0x100000000)
end

function GDWorldImage._jinit(self, ...)
    local count = select("#", ...)
    if count == 1 then return GDWorldImage._new1(self, ...)
    end
    error("No constructor of GDWorldImage takes " .. count .. " arguments")
end

function GDWorldImage.new(...)
    local self = setmetatable({}, GDWorldImage)
    GDWorldImage._jinit(self, ...)
    return self
end

function GDWorldImage._new1(self, ...)
    local java_a1 = ...
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDWorldImage._new1_1(self, ...) end
    return GDWorldImage._new1_2(self, ...)
end


function GDWorldImage:setFrame(pixels)
        if (pixels.n or #pixels) ~= luau_imul(self.width_pGDWorldImage, self.height_pGDWorldImage) then
            error(require("java.lang.IllegalArgumentException").new("Incorrect frame dimensions"), 0)
        end
        if (self.original_pGDWorldImage.n or #self.original_pGDWorldImage) ~= (pixels.n or #pixels) then
            self.original_pGDWorldImage = java_typed_array("I", java_new_array(0, (pixels.n or #pixels)))
        end
        table.move(pixels, (0) + 1, (0) + ((pixels.n or #pixels)), (0) + 1, self.original_pGDWorldImage)
        self.suppliedFrame_pGDWorldImage = true
        self.lastAngle_pGDWorldImage = -(1)
end


function GDWorldImage.install(loader)
        GDWorldImage.loader = loader
end


-- throws Exception
function GDWorldImage.load(resource)
        return GDWorldImage.loader:load(resource)
end


function GDWorldImage._new1_1(self, resource)
    GDWorldImage._init_fields(self)
        self.source_pGDWorldImage = GDWorldImage.load(resource)
        self.width_pGDWorldImage = self.source_pGDWorldImage:getWidth()
        self.height_pGDWorldImage = self.source_pGDWorldImage:getHeight()
    return self
end


function GDWorldImage:getSource()
        return self.source_pGDWorldImage
end


function GDWorldImage._new1_2(self, image)
    GDWorldImage._init_fields(self)
        self.source_pGDWorldImage = image
        self.width_pGDWorldImage = image:getWidth()
        self.height_pGDWorldImage = image:getHeight()
    return self
end


function GDWorldImage:filter(type, amount, color)
        local pixels = java_typed_array("I", java_new_array(0, luau_imul(self.width_pGDWorldImage, self.height_pGDWorldImage)))
        local result = java_typed_array("I", java_new_array(0, (pixels.n or #pixels)))
        self.source_pGDWorldImage:getRGB(pixels, 0, self.width_pGDWorldImage, 0, 0, self.width_pGDWorldImage, self.height_pGDWorldImage)
        local size = math.max(1, math.min(amount, math.max(self.width_pGDWorldImage, self.height_pGDWorldImage)))
        local pixelate = (type == "Pixelate")
        for y = 0, self.height_pGDWorldImage - 1 do
            for x = 0, self.width_pGDWorldImage - 1 do
                local index = (((luau_imul(y, self.width_pGDWorldImage) + x) + 2147483648) % 4294967296 - 2147483648)
                if pixelate then
                    local sx = math.min((((self.width_pGDWorldImage - 1) + 2147483648) % 4294967296 - 2147483648), (((luau_imul(luau_idiv(x, size), size) + luau_idiv(size, 2)) + 2147483648) % 4294967296 - 2147483648))
                    local sy = math.min((((self.height_pGDWorldImage - 1) + 2147483648) % 4294967296 - 2147483648), (((luau_imul(luau_idiv(y, size), size) + luau_idiv(size, 2)) + 2147483648) % 4294967296 - 2147483648))
                    result[index + 1] = pixels[luau_imul(sy, self.width_pGDWorldImage) + sx + 1]
                else
                    result[index + 1] = pixels[index + 1]
                    if (JR.rshift(pixels[index + 1], 24)) > 0 then
                        continue
                    end
                    do
                        local row = math.max(0, (((y - size) + 2147483648) % 4294967296 - 2147483648))
                        while row <= math.min((((self.height_pGDWorldImage - 1) + 2147483648) % 4294967296 - 2147483648), (((y + size) + 2147483648) % 4294967296 - 2147483648)) do
                        do
                            local col = math.max(0, (((x - size) + 2147483648) % 4294967296 - 2147483648))
                            while col <= math.min((((self.width_pGDWorldImage - 1) + 2147483648) % 4294967296 - 2147483648), (((x + size) + 2147483648) % 4294967296 - 2147483648)) do
                            if (((luau_imul((col - x), (col - x)) + luau_imul((row - y), (row - y))) + 2147483648) % 4294967296 - 2147483648) <= luau_imul(size, size) and (JR.rshift(pixels[luau_imul(row, self.width_pGDWorldImage) + col + 1], 24)) > 0 then
                                result[index + 1] = color
                                break
                            end
                            col = col + (1)
                            end
                        end
                        if result[index + 1] == color then
                            break
                        end
                        row = row + (1)
                        end
                    end
                end
            end
        end
        return GDWorldImage.new(Image.createRGBImage(result, self.width_pGDWorldImage, self.height_pGDWorldImage, true))
end


function GDWorldImage.panelCoordinate(position, span, sourceSpan, start, end_, tiled)
        local first = math.max(0, math.min(start, math.min(sourceSpan, span)))
        local last = math.max(0, math.min(end_, math.min(sourceSpan, span) - first))
        if position < first then
            return position
        end
        if position >= (((span - last) + 2147483648) % 4294967296 - 2147483648) then
            return (((sourceSpan - (span - position)) + 2147483648) % 4294967296 - 2147483648)
        end
        local center = (((sourceSpan - first - last) + 2147483648) % 4294967296 - 2147483648)
        if center <= 0 then
            return math.min(first, (((sourceSpan - 1) + 2147483648) % 4294967296 - 2147483648))
        end
        return (((first + ((function() if tiled then return luau_irem(((((position - first) + 2147483648) % 4294967296 - 2147483648)), center) else return luau_idiv(luau_imul((position - first), center), ((((span - first - last) + 2147483648) % 4294967296 - 2147483648))) end end)())) + 2147483648) % 4294967296 - 2147483648)
end


function GDWorldImage:panel(graphics, x, y, w, h, borders, tiled)
        if w <= 0 or h <= 0 or w * h > 4194304 then
            return
        end
        if self.panelWidth_pGDWorldImage ~= w or self.panelHeight_pGDWorldImage ~= h or not rawequal(self.panelBorders_pGDWorldImage, borders) or self.tiledPanel_pGDWorldImage ~= tiled then
            if (self.original_pGDWorldImage.n or #self.original_pGDWorldImage) == 0 then
                self.original_pGDWorldImage = java_typed_array("I", java_new_array(0, luau_imul(self.width_pGDWorldImage, self.height_pGDWorldImage)))
                self.source_pGDWorldImage:getRGB(self.original_pGDWorldImage, 0, self.width_pGDWorldImage, 0, 0, self.width_pGDWorldImage, self.height_pGDWorldImage)
            end
            if (self.panelPixels_pGDWorldImage.n or #self.panelPixels_pGDWorldImage) ~= luau_imul(w, h) then
                self.panelPixels_pGDWorldImage = java_typed_array("I", java_new_array(0, luau_imul(w, h)))
            end
            for row = 0, h - 1 do
                local sy = GDWorldImage.panelCoordinate(row, h, self.height_pGDWorldImage, borders[2], borders[4], tiled)
                for col = 0, w - 1 do
                    local sx = GDWorldImage.panelCoordinate(col, w, self.width_pGDWorldImage, borders[1], borders[3], tiled)
                    self.panelPixels_pGDWorldImage[luau_imul(row, w) + col + 1] = self.original_pGDWorldImage[luau_imul(sy, self.width_pGDWorldImage) + sx + 1]
                end
            end
            self.panelWidth_pGDWorldImage = w
            self.panelHeight_pGDWorldImage = h
            self.panelBorders_pGDWorldImage = borders
            self.tiledPanel_pGDWorldImage = tiled
        end
        graphics:drawRGB(self.panelPixels_pGDWorldImage, 0, w, x, y, w, h, true)
end


function GDWorldImage:tileImage(opacity)
        if opacity >= 255 then
            return self.source_pGDWorldImage
        end
        if self.lastAlpha_pGDWorldImage ~= opacity then
            local tinted = java_typed_array("I", java_new_array(0, luau_imul(self.width_pGDWorldImage, self.height_pGDWorldImage)))
            self.source_pGDWorldImage:getRGB(tinted, 0, self.width_pGDWorldImage, 0, 0, self.width_pGDWorldImage, self.height_pGDWorldImage)
            for i = 0, (tinted.n or #tinted) - 1 do
                local alpha = luau_idiv(luau_imul((JR.rshift(tinted[i + 1], 24)), opacity), 255)
                tinted[i + 1] = JR.bor((JR.band(tinted[i + 1], 0xffffff)), (JR.lshift(alpha, 24)))
            end
            self.translucent_pGDWorldImage = {Image.createRGBImage(tinted, self.width_pGDWorldImage, self.height_pGDWorldImage, true)}
            self.lastAlpha_pGDWorldImage = opacity
        end
        return self.translucent_pGDWorldImage[1]
end


function GDWorldImage:repeatedTile()
        if (self.repeated_pGDWorldImage.n or #self.repeated_pGDWorldImage) == 0 then
            local width = luau_imul(luau_idiv(256, self.width_pGDWorldImage), self.width_pGDWorldImage)
            local height = luau_imul(luau_idiv(256, self.height_pGDWorldImage), self.height_pGDWorldImage)
            local sourcePixels = java_typed_array("I", java_new_array(0, luau_imul(self.width_pGDWorldImage, self.height_pGDWorldImage)))
            self.source_pGDWorldImage:getRGB(sourcePixels, 0, self.width_pGDWorldImage, 0, 0, self.width_pGDWorldImage, self.height_pGDWorldImage)
            local pixels = java_typed_array("I", java_new_array(0, luau_imul(width, height)))
            for y = 0, height - 1 do
                do
                    local x = 0
                    while x < width do
                    table.move(sourcePixels, (luau_imul((luau_irem(y, self.height_pGDWorldImage)), self.width_pGDWorldImage)) + 1, (luau_imul((luau_irem(y, self.height_pGDWorldImage)), self.width_pGDWorldImage)) + (self.width_pGDWorldImage), ((((luau_imul(y, width) + x) + 2147483648) % 4294967296 - 2147483648)) + 1, pixels)
                    x = (((x + (self.width_pGDWorldImage)) + 2147483648) % 4294967296 - 2147483648)
                    end
                end
            end
            self.repeated_pGDWorldImage = {Image.createRGBImage(pixels, width, height, true)}
        end
        return self.repeated_pGDWorldImage[1]
end


function GDWorldImage:tile(graphics, x, y, w, h, offsetX, offsetY, opacity)
        if opacity <= 0 then
            return
        end
        local repeat_ = not (self.suppliedFrame_pGDWorldImage) and opacity >= 255 and self.width_pGDWorldImage > 0 and self.height_pGDWorldImage > 0 and self.width_pGDWorldImage <= 128 and self.height_pGDWorldImage <= 128 and w * h > 256 * 256
        local tile = (function() if self.suppliedFrame_pGDWorldImage then return self.source_pGDWorldImage else return (function() if repeat_ then return self:repeatedTile() else return self:tileImage(opacity) end end)() end end)()
        local tileWidth = tile:getWidth()
        local tileHeight = tile:getHeight()
        local left = math.max(x, graphics:getClipX())
        local top = math.max(y, graphics:getClipY())
        local right = math.min((((x + w) + 2147483648) % 4294967296 - 2147483648), (((graphics:getClipX() + graphics:getClipWidth()) + 2147483648) % 4294967296 - 2147483648))
        local bottom = math.min((((y + h) + 2147483648) % 4294967296 - 2147483648), (((graphics:getClipY() + graphics:getClipHeight()) + 2147483648) % 4294967296 - 2147483648))
        do
            local row = top
            while row < bottom do
            local sy = require("java.lang.Math").floorMod((((row - y + offsetY) + 2147483648) % 4294967296 - 2147483648), tileHeight)
            local rows = math.min((((tileHeight - sy) + 2147483648) % 4294967296 - 2147483648), (((bottom - row) + 2147483648) % 4294967296 - 2147483648))
            do
                local col = left
                while col < right do
                local sx = require("java.lang.Math").floorMod((((col - x + offsetX) + 2147483648) % 4294967296 - 2147483648), tileWidth)
                local columns = math.min((((tileWidth - sx) + 2147483648) % 4294967296 - 2147483648), (((right - col) + 2147483648) % 4294967296 - 2147483648))
                if self.suppliedFrame_pGDWorldImage then
                    graphics:drawRGB(self.original_pGDWorldImage, (((luau_imul(sy, tileWidth) + sx) + 2147483648) % 4294967296 - 2147483648), tileWidth, col, row, columns, rows, true)
                else
                    graphics:drawRegion(tile, sx, sy, columns, rows, 0, col, row, JR.bor(Graphics.LEFT, Graphics.TOP))
                end
                col = (((col + (columns)) + 2147483648) % 4294967296 - 2147483648)
                end
            end
            row = (((row + (rows)) + 2147483648) % 4294967296 - 2147483648)
            end
        end
end


function GDWorldImage:region(graphics, x, y, maskX, maskY, maskWidth, maskHeight)
        local left = math.max(x, maskX)
        local top = math.max(y, maskY)
        local right = math.min((((x + self.width_pGDWorldImage) + 2147483648) % 4294967296 - 2147483648), (((maskX + maskWidth) + 2147483648) % 4294967296 - 2147483648))
        local bottom = math.min((((y + self.height_pGDWorldImage) + 2147483648) % 4294967296 - 2147483648), (((maskY + maskHeight) + 2147483648) % 4294967296 - 2147483648))
        if left < right and top < bottom then
            graphics:drawRegion(self.source_pGDWorldImage, (((left - x) + 2147483648) % 4294967296 - 2147483648), (((top - y) + 2147483648) % 4294967296 - 2147483648), (((right - left) + 2147483648) % 4294967296 - 2147483648), (((bottom - top) + 2147483648) % 4294967296 - 2147483648), 0, left, top, JR.bor(Graphics.LEFT, Graphics.TOP))
        end
end


function GDWorldImage.tint(pixel, tint)
        if tint == (0xffffffff - 0x100000000) then
            return pixel
        end
        local alpha = luau_idiv((JR.rshift(pixel, 24)) * (JR.rshift(tint, 24)), 255)
        local red = luau_idiv((JR.band(JR.arshift(pixel, 16), 255)) * (JR.band(JR.arshift(tint, 16), 255)), 255)
        local green = luau_idiv((JR.band(JR.arshift(pixel, 8), 255)) * (JR.band(JR.arshift(tint, 8), 255)), 255)
        local blue = luau_idiv((JR.band(pixel, 255)) * (JR.band(tint, 255)), 255)
        return JR.bor(JR.bor(JR.bor(JR.lshift(alpha, 24), JR.lshift(red, 16)), JR.lshift(green, 8)), blue)
end


function GDWorldImage:draw_j6(graphics, x, y, angle, w, h)
        self:draw(graphics, x, y, angle, w, h, (0xffffffff - 0x100000000))
end


function GDWorldImage:draw_j7(graphics, x, y, angle, w, h, tint)
        if w <= 0 or h <= 0 then
            return
        end
        local heading = require("java.lang.Math").floorMod(angle, 360)
        if self.suppliedFrame_pGDWorldImage and heading == 0 and w == self.width_pGDWorldImage and h == self.height_pGDWorldImage and tint == (0xffffffff - 0x100000000) then
            graphics:drawRGB(self.original_pGDWorldImage, 0, w, x, y, w, h, true)
            return
        end
        if not (self.suppliedFrame_pGDWorldImage) and ((tint == (0xffffffff - 0x100000000) and heading == 0 and w == self.width_pGDWorldImage and h == self.height_pGDWorldImage) or w * h > 1048576) then
            local left = math.max(x, graphics:getClipX())
            local top = math.max(y, graphics:getClipY())
            local right = math.min((((x + self.width_pGDWorldImage) + 2147483648) % 4294967296 - 2147483648), (((graphics:getClipX() + graphics:getClipWidth()) + 2147483648) % 4294967296 - 2147483648))
            local bottom = math.min((((y + self.height_pGDWorldImage) + 2147483648) % 4294967296 - 2147483648), (((graphics:getClipY() + graphics:getClipHeight()) + 2147483648) % 4294967296 - 2147483648))
            if left < right and top < bottom then
                graphics:drawRegion(self.source_pGDWorldImage, (((left - x) + 2147483648) % 4294967296 - 2147483648), (((top - y) + 2147483648) % 4294967296 - 2147483648), (((right - left) + 2147483648) % 4294967296 - 2147483648), (((bottom - top) + 2147483648) % 4294967296 - 2147483648), 0, left, top, JR.bor(Graphics.LEFT, Graphics.TOP))
            end
            return
        end
        local columns = (function() if heading == 0 then return w else return JR.d2i(math.ceil(require("java.lang.Math").hypot(w, h))) end end)()
        local rows = (function() if heading == 0 then return h else return columns end end)()
        local drawX = (((x + luau_idiv(((((w - columns) + 2147483648) % 4294967296 - 2147483648)), 2)) + 2147483648) % 4294967296 - 2147483648)
        local drawY = (((y + luau_idiv(((((h - rows) + 2147483648) % 4294967296 - 2147483648)), 2)) + 2147483648) % 4294967296 - 2147483648)
        if (((drawX + columns) + 2147483648) % 4294967296 - 2147483648) <= graphics:getClipX() or (((drawY + rows) + 2147483648) % 4294967296 - 2147483648) <= graphics:getClipY() or drawX >= (((graphics:getClipX() + graphics:getClipWidth()) + 2147483648) % 4294967296 - 2147483648) or drawY >= (((graphics:getClipY() + graphics:getClipHeight()) + 2147483648) % 4294967296 - 2147483648) then
            return
        end
        if (self.original_pGDWorldImage.n or #self.original_pGDWorldImage) == 0 then
            self.original_pGDWorldImage = java_typed_array("I", java_new_array(0, luau_imul(self.width_pGDWorldImage, self.height_pGDWorldImage)))
            self.source_pGDWorldImage:getRGB(self.original_pGDWorldImage, 0, self.width_pGDWorldImage, 0, 0, self.width_pGDWorldImage, self.height_pGDWorldImage)
        end
        if (self.rotated_pGDWorldImage.n or #self.rotated_pGDWorldImage) ~= luau_imul(columns, rows) then
            self.rotated_pGDWorldImage = java_typed_array("I", java_new_array(0, luau_imul(columns, rows)))
        end
        if self.lastAngle_pGDWorldImage ~= heading or self.lastWidth_pGDWorldImage ~= w or self.lastHeight_pGDWorldImage ~= h or self.lastTint_pGDWorldImage ~= tint then
            local cos = math.cos(math.rad(heading))
            local sin = math.sin(math.rad(heading))
            for row = 0, rows - 1 do
                local dy = (row + 0.0) + 0.5 - (rows + 0.0) * 0.5
                for col = 0, columns - 1 do
                    local dx = (col + 0.0) + 0.5 - (columns + 0.0) * 0.5
                    local sx = JR.d2i(math.floor((self.width_pGDWorldImage + 0.0) * 0.5 + (cos * dx + sin * dy) * (self.width_pGDWorldImage + 0.0) / (w + 0.0)))
                    local sy = JR.d2i(math.floor((self.height_pGDWorldImage + 0.0) * 0.5 + (-(sin) * dx + cos * dy) * (self.height_pGDWorldImage + 0.0) / (h + 0.0)))
                    self.rotated_pGDWorldImage[luau_imul(row, columns) + col + 1] = (function() if sx < 0 or sy < 0 or sx >= self.width_pGDWorldImage or sy >= self.height_pGDWorldImage then return 0 else return GDWorldImage.tint(self.original_pGDWorldImage[luau_imul(sy, self.width_pGDWorldImage) + sx + 1], tint) end end)()
                end
            end
            self.lastWidth_pGDWorldImage = w
            self.lastHeight_pGDWorldImage = h
            self.lastAngle_pGDWorldImage = heading
            self.lastTint_pGDWorldImage = tint
        end
        graphics:drawRGB(self.rotated_pGDWorldImage, 0, columns, drawX, drawY, columns, rows, true)
end
function GDWorldImage:draw(...)
    local count = select("#", ...)
    if count == 6 then return self:draw_j6(...) end
    if count == 7 then return self:draw_j7(...) end
    error("No method draw takes " .. count .. " arguments")
end
GDWorldImage.draw__jdispatcher = GDWorldImage.draw

GDWorldImage.loader = Source.new()

return GDWorldImage

