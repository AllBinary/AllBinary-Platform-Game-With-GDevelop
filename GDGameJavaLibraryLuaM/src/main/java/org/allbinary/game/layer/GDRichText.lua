-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDRichText = {}
package.loaded["org.allbinary.game.layer.GDRichText"] = GDRichText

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
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")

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

-- Text properties used by BBText and label-effect events. 
-- class table GDRichText is declared before the requires
GDRichText.__index = GDRichText
GDRichText.className = "GDRichText"
GDRichText.javaClassName = "org.allbinary.game.layer.GDRichText"
local Renderer = {}
    Renderer.__index = Renderer
    Renderer.className = "Renderer"
    Renderer.javaClassName = "org.allbinary.game.layer.GDRichText$Renderer"
    GDRichText.Renderer = Renderer

    function Renderer._jinit(self)
        return self
    end

    function Renderer.new()
        return Renderer._jinit(setmetatable({}, Renderer))
    end
    

    function Renderer:paint(style, graphics, layer, x, y)
            return false
    end


function GDRichText:_init_fields()
    if self.markup == nil then self.markup = false end
    self.family = "Arial"
    self.align = "left"
    self.size_f = 24
    self.fontScale = 1.0
    self.fontPixels = 24.0
    if self.naturalWrap == nil then self.naturalWrap = 0.0 end
    if self.wrap == nil then self.wrap = 0 end
    self.color = 0xffffff
    if self.outline == nil then self.outline = 0 end
    if self.outlineWidth == nil then self.outlineWidth = 0 end
    if self.shadow == nil then self.shadow = false end
    if self.shadowColor == nil then self.shadowColor = 0 end
    if self.distance == nil then self.distance = 0 end
    if self.direction == nil then self.direction = 0.0 end
    if self.drawnLines == nil then self.drawnLines = 0 end
    if self.drawnStyles == nil then self.drawnStyles = 0 end
end

function GDRichText._jinit(self)
    GDRichText._init_fields(self)
    return self
end

function GDRichText.new()
    return GDRichText._jinit(setmetatable({}, GDRichText))
end


function GDRichText.install(renderer)
        GDRichText.renderer = renderer
end


function GDRichText:refreshDimensions()
        self.size_f = math.max(1, (((java_round_l(self.fontPixels * self.fontScale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        self.wrap = math.max(0, (((java_round_l(self.naturalWrap * self.fontScale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
end


function GDRichText:configure(font, alignment, fontSize, color, width)
        self.markup = true
        self.family = font
        self.align = alignment
        self.size_f = fontSize
        self.fontPixels = (fontSize + 0.0)
        self.naturalWrap = (width + 0.0)
        self.color = color
        self.wrap = width
end


function GDRichText:configureOutlined(alignment, fontSize, color, width, strokeColor, strokeWidth)
        self:configure(self.family, alignment, fontSize, color, width)
        self.markup = false
        self.outline = GDRichText.rgb(strokeColor)
        self.outlineWidth = strokeWidth
end


function GDRichText.rgb(value)
        if (string.sub(value, 1, #"#") == "#") then
            return require("java.lang.Integer").parseInt(string.sub(value, (1) + 1), 16)
        end
        local first = ((string.find(value, ";", 1, true) or 0) - 1)
        local last = value:lastIndexOf(";")
        if first <= 0 or rawequal(first, last) then
            error(require("java.lang.IllegalArgumentException").new(value), 0)
        end
        return ((((((require("java.lang.Integer").parseInt(string.sub(value, (0) + 1, first))) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((require("java.lang.Integer").parseInt(string.sub(value, ((((first + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, last))) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | require("java.lang.Integer").parseInt(string.sub(value, ((((last + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1))
end


function GDRichText:paint(graphics, layer, x, y)
        return GDRichText.renderer:paint(self, graphics, layer, x, y)
end

GDRichText.NONE = GDRichText.new()
GDRichText.renderer = Renderer.new()

return GDRichText

