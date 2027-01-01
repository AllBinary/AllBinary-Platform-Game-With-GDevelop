--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDRichText = {}
JR.loaded["org.allbinary.game.layer.GDRichText"] = GDRichText

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local Math = JR.java_lazy("java.lang.Math")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local Renderer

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

-- Text properties used by BBText and label-effect events. 
-- class table GDRichText is declared before the requires
GDRichText.__index = GDRichText
GDRichText.className = "GDRichText"
GDRichText.javaClassName = "org.allbinary.game.layer.GDRichText"
Renderer = {}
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
        self.size_f = math.max(1, JR.toint(math.floor(self.fontPixels * self.fontScale + 0.5)))
        self.wrap = math.max(0, JR.toint(math.floor(self.naturalWrap * self.fontScale + 0.5)))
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
            return JR.parse_int(JR.parse_args(string.sub(value, (1) + 1), 16))
        end
        local first = ((string.find(value, ";", 1, true) or 0) - 1)
        local last = value:lastIndexOf(";")
        if first <= 0 or first == last then
            error(require("java.lang.IllegalArgumentException").new(value), 0)
        end
        return JR.bor(JR.bor((JR.lshift(JR.parse_int(JR.parse_args(string.sub(value, (0) + 1, first))), 16)), (JR.lshift(JR.parse_int(JR.parse_args(string.sub(value, ((((first + 1) + 2147483648) % 4294967296 - 2147483648)) + 1, last))), 8))), JR.parse_int(JR.parse_args(string.sub(value, ((((last + 1) + 2147483648) % 4294967296 - 2147483648)) + 1))))
end


function GDRichText:paint(graphics, layer, x, y)
        return GDRichText.renderer:paint(self, graphics, layer, x, y)
end

GDRichText.NONE = GDRichText.new()
GDRichText.renderer = Renderer.new()

return GDRichText

