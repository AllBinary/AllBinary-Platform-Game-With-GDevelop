-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDScrollView = {}
package.loaded["org.allbinary.game.layer.GDScrollView"] = GDScrollView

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
        self.limit_pGDScrollView = (((atlas:getHeight() - height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if self.limit_pGDScrollView < 0 or self.stride_pGDScrollView < (((width + track) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) or thumb > height then
            error(require("java.lang.IllegalArgumentException").new(asset), 0)
        end
        self.pixels_pGDScrollView = java_typed_array("I", java_new_array(0, (((self.stride_pGDScrollView * atlas:getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        self.view_pGDScrollView = java_typed_array("I", java_new_array(0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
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
        return (function() if rawequal(self.limit_pGDScrollView, 0) then return 0 else return java_round_i((position + 0.0) * (((((self.height_pGDScrollView - self.thumb_pGDScrollView) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) / (self.limit_pGDScrollView + 0.0)) end end)()
end


function GDScrollView:drag(id, x, y, currentY, released)
        if rawequal(self.limit_pGDScrollView, 0) or x < 0 or y < 0 or x >= self.width_pGDScrollView or y >= self.height_pGDScrollView then
            return
        end
        if rawequal(self.pointer_pGDScrollView, -(1)) then
            self.pointer_pGDScrollView = id
            self.initial_pGDScrollView = self.offset_pGDScrollView
            self.start_pGDScrollView = y
            self.thumbDrag_pGDScrollView = self.track_pGDScrollView > 0 and x >= (((self.width_pGDScrollView - self.track_pGDScrollView) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local top = self:thumbY(self.offset_pGDScrollView)
            self.page_pGDScrollView = self.thumbDrag_pGDScrollView and (y < top or y >= (((top + self.thumb_pGDScrollView) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end
        if not rawequal(self.pointer_pGDScrollView, id) then
            return
        end
        if self.page_pGDScrollView then
            if released then
                self.offset_pGDScrollView = (function() if currentY < self:thumbY(self.initial_pGDScrollView) then return 0 else return self.limit_pGDScrollView end end)()
            end
        else
            local delta = (((currentY - self.start_pGDScrollView) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local change = (function() if self.thumbDrag_pGDScrollView then return java_round_i((delta + 0.0) * (self.limit_pGDScrollView + 0.0) / (math.max(1, (((self.height_pGDScrollView - self.thumb_pGDScrollView) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0)) else return (((-(delta)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
            self.offset_pGDScrollView = math.max(0, math.min(self.limit_pGDScrollView, (((self.initial_pGDScrollView + change) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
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
        local textWidth = (((self.width_pGDScrollView - self.track_pGDScrollView) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        for row = 0, self.height_pGDScrollView - 1 do
            do
            local dest = (((row * self.width_pGDScrollView) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            table.move(self.pixels_pGDScrollView, (((((position + row) * self.stride_pGDScrollView) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, (((((position + row) * self.stride_pGDScrollView) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + (textWidth), (dest) + 1, self.view_pGDScrollView)
            if rawequal(self.track_pGDScrollView, 0) then
                goto continue_N68475
            end
            table.move(self.pixels_pGDScrollView, ((((row * self.stride_pGDScrollView + textWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, ((((row * self.stride_pGDScrollView + textWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + (self.track_pGDScrollView), ((((dest + textWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, self.view_pGDScrollView)
            if row >= top and row < (((top + self.thumb_pGDScrollView) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                local start = ((((row - top) * self.stride_pGDScrollView + self.width_pGDScrollView) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                for col = 0, self.track_pGDScrollView - 1 do
                    local color = self.pixels_pGDScrollView[start + col + 1]
                    if ((((color) & 0xFFFFFFFF) >> ((24) & 31))) > 127 then
                        self.view_pGDScrollView[dest + textWidth + col + 1] = color
                    end
                end
            end
            end
            ::continue_N68475::
        end
        graphics:drawRGB(self.view_pGDScrollView, 0, self.width_pGDScrollView, x, y, self.width_pGDScrollView, self.height_pGDScrollView, true)
end

GDScrollView.EMPTY = GDScrollView.new()

return GDScrollView

