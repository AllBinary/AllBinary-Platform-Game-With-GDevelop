--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDScrollView = {}
JR.loaded["org.allbinary.game.layer.GDScrollView"] = GDScrollView

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local System = JR.java_lazy("java.lang.System")
local Exception = JR.java_lazy("java.lang.Exception")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")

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

-- A vertical ScrollableText surface with a fixed track and a draggable thumb. 
-- class table GDScrollView is declared before the requires
GDScrollView.__index = GDScrollView
GDScrollView.className = "GDScrollView"
GDScrollView.javaClassName = "org.allbinary.game.layer.GDScrollView"

function GDScrollView:_init_fields()
    if self.width_pGDScrollView == nil then self.width_pGDScrollView = 0 end
    if self.height_pGDScrollView == nil then self.height_pGDScrollView = 0 end
    if self.track_pGDScrollView == nil then self.track_pGDScrollView = 0 end
    if self.thumb_pGDScrollView == nil then self.thumb_pGDScrollView = 0 end
    if self.stride_pGDScrollView == nil then self.stride_pGDScrollView = 0 end
    if self.limit_pGDScrollView == nil then self.limit_pGDScrollView = 0 end
    self.pixels_pGDScrollView = java_typed_array("I", java_new_array(0, 0))
    self.view_pGDScrollView = java_typed_array("I", java_new_array(0, 0))
    self.pointer_pGDScrollView = -(1)
    if self.start_pGDScrollView == nil then self.start_pGDScrollView = 0 end
    if self.initial_pGDScrollView == nil then self.initial_pGDScrollView = 0 end
    if self.thumbDrag_pGDScrollView == nil then self.thumbDrag_pGDScrollView = false end
    if self.page_pGDScrollView == nil then self.page_pGDScrollView = false end
    if self.offset_pGDScrollView == nil then self.offset_pGDScrollView = 0 end
end

function GDScrollView._jinit(self, ...)
    local count = select("#", ...)
    if count == 0 then return GDScrollView._new0(self, ...)
    elseif count == 5 then return GDScrollView._new5(self, ...)
    end
    error("No constructor of GDScrollView takes " .. count .. " arguments")
end

function GDScrollView.new(...)
    local self = setmetatable({}, GDScrollView)
    GDScrollView._jinit(self, ...)
    return self
end


function GDScrollView._new0(self)
    GDScrollView._init_fields(self)
    return self
end


function GDScrollView._new5(self, asset, width, height, track, thumb)
    GDScrollView._init_fields(self)
        local atlas = GDWorldImage.load(asset)
        self.width_pGDScrollView = width
        self.height_pGDScrollView = height
        self.track_pGDScrollView = track
        self.thumb_pGDScrollView = thumb
        self.stride_pGDScrollView = atlas:getWidth()
        self.limit_pGDScrollView = (((atlas:getHeight() - height) + 2147483648) % 4294967296 - 2147483648)
        if self.limit_pGDScrollView < 0 or self.stride_pGDScrollView < (((width + track) + 2147483648) % 4294967296 - 2147483648) or thumb > height then
            error(require("java.lang.IllegalArgumentException").new(asset), 0)
        end
        self.pixels_pGDScrollView = java_typed_array("I", java_new_array(0, luau_imul(self.stride_pGDScrollView, atlas:getHeight())))
        self.view_pGDScrollView = java_typed_array("I", java_new_array(0, luau_imul(width, height)))
        atlas:getRGB(self.pixels_pGDScrollView, 0, self.stride_pGDScrollView, 0, 0, self.stride_pGDScrollView, atlas:getHeight())
    return self
end


function GDScrollView:position()
        return self.offset_pGDScrollView
end


function GDScrollView:range()
        return self.limit_pGDScrollView
end


function GDScrollView:thumbY(position)
        return (function() if self.limit_pGDScrollView == 0 then return 0 else return math.floor((position + 0.0) * (((((self.height_pGDScrollView - self.thumb_pGDScrollView) + 2147483648) % 4294967296 - 2147483648)) + 0.0) / (self.limit_pGDScrollView + 0.0) + 0.5) end end)()
end


function GDScrollView:drag(id, x, y, currentY, released)
        if self.limit_pGDScrollView == 0 or x < 0 or y < 0 or x >= self.width_pGDScrollView or y >= self.height_pGDScrollView then
            return
        end
        if self.pointer_pGDScrollView == -(1) then
            self.pointer_pGDScrollView = id
            self.initial_pGDScrollView = self.offset_pGDScrollView
            self.start_pGDScrollView = y
            self.thumbDrag_pGDScrollView = self.track_pGDScrollView > 0 and x >= (((self.width_pGDScrollView - self.track_pGDScrollView) + 2147483648) % 4294967296 - 2147483648)
            local top = self:thumbY(self.offset_pGDScrollView)
            self.page_pGDScrollView = self.thumbDrag_pGDScrollView and (y < top or y >= (((top + self.thumb_pGDScrollView) + 2147483648) % 4294967296 - 2147483648))
        end
        if self.pointer_pGDScrollView ~= id then
            return
        end
        if self.page_pGDScrollView then
            if released then
                self.offset_pGDScrollView = (function() if currentY < self:thumbY(self.initial_pGDScrollView) then return 0 else return self.limit_pGDScrollView end end)()
            end
        else
            local delta = (((currentY - self.start_pGDScrollView) + 2147483648) % 4294967296 - 2147483648)
            local change = (function() if self.thumbDrag_pGDScrollView then return math.floor((delta + 0.0) * (self.limit_pGDScrollView + 0.0) / math.max(1, (((self.height_pGDScrollView - self.thumb_pGDScrollView) + 2147483648) % 4294967296 - 2147483648)) + 0.5) else return (((-(delta)) + 2147483648) % 4294967296 - 2147483648) end end)()
            self.offset_pGDScrollView = math.max(0, math.min(self.limit_pGDScrollView, (((self.initial_pGDScrollView + change) + 2147483648) % 4294967296 - 2147483648)))
        end
        if released then
            self.pointer_pGDScrollView = -(1)
        end
end


function GDScrollView:end_()
        self.pointer_pGDScrollView = -(1)
end


function GDScrollView:paint(graphics, x, y)
        local position = self.offset_pGDScrollView
        local top = self:thumbY(position)
        local textWidth = (((self.width_pGDScrollView - self.track_pGDScrollView) + 2147483648) % 4294967296 - 2147483648)
        do
            local row = 0
            while row < self.height_pGDScrollView do
            local dest = luau_imul(row, self.width_pGDScrollView)
            table.move(self.pixels_pGDScrollView, (luau_imul((position + row), self.stride_pGDScrollView)) + 1, (luau_imul((position + row), self.stride_pGDScrollView)) + (textWidth), (dest) + 1, self.view_pGDScrollView)
            if self.track_pGDScrollView == 0 then
                row = row + (1); continue
            end
            table.move(self.pixels_pGDScrollView, ((((luau_imul(row, self.stride_pGDScrollView) + textWidth) + 2147483648) % 4294967296 - 2147483648)) + 1, ((((luau_imul(row, self.stride_pGDScrollView) + textWidth) + 2147483648) % 4294967296 - 2147483648)) + (self.track_pGDScrollView), ((((dest + textWidth) + 2147483648) % 4294967296 - 2147483648)) + 1, self.view_pGDScrollView)
            if row >= top and row < (((top + self.thumb_pGDScrollView) + 2147483648) % 4294967296 - 2147483648) then
                local start = (((luau_imul((row - top), self.stride_pGDScrollView) + self.width_pGDScrollView) + 2147483648) % 4294967296 - 2147483648)
                for col = 0, self.track_pGDScrollView - 1 do
                    local color = self.pixels_pGDScrollView[start + col + 1]
                    if (JR.rshift(color, 24)) > 127 then
                        self.view_pGDScrollView[dest + textWidth + col + 1] = color
                    end
                end
            end
            row = row + (1)
            end
        end
        graphics:drawRGB(self.view_pGDScrollView, 0, self.width_pGDScrollView, x, y, self.width_pGDScrollView, self.height_pGDScrollView, true)
end

GDScrollView.EMPTY = GDScrollView.new()

return GDScrollView

