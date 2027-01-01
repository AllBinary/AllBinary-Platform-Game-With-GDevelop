-- Generated Code Do Not Modify
-- package org.allbinary.game.init

local GDSwtRichText = {}
package.loaded["org.allbinary.game.init.GDSwtRichText"] = GDSwtRichText

local Frame = {}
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

-- local BasicStroke = require("java.awt.BasicStroke")
-- local Color = require("java.awt.Color")
-- local Font = require("java.awt.Font")
-- local Graphics2D = require("java.awt.Graphics2D")
-- local RenderingHints = require("java.awt.RenderingHints")
-- local Shape = require("java.awt.Shape")
-- local FontRenderContext = require("java.awt.font.FontRenderContext")
-- local LineBreakMeasurer = require("java.awt.font.LineBreakMeasurer")
-- local TextAttribute = require("java.awt.font.TextAttribute")
-- local TextLayout = require("java.awt.font.TextLayout")
-- local AffineTransform = require("java.awt.geom.AffineTransform")
-- local BufferedImage = require("java.awt.image.BufferedImage")
-- local DataBufferInt = require("java.awt.image.DataBufferInt")
-- local AttributedString = require("java.text.AttributedString")
local ArrayList = java_lazy("java.util.ArrayList")
local Locale = java_lazy("java.util.Locale")
local Objects = java_lazy("java.util.Objects")
local WeakHashMap = java_lazy("java.util.WeakHashMap")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDRichText = java_lazy("org.allbinary.game.layer.GDRichText")
local Renderer = require("GDRichText.Renderer")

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

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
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

-- Lay out styled labels into transparent pixels for the existing game graphics surface. 
-- class table GDSwtRichText is declared before the requires
GDSwtRichText.__index = GDSwtRichText
GDSwtRichText.className = "GDSwtRichText"
GDSwtRichText.javaClassName = "org.allbinary.game.init.GDSwtRichText"
setmetatable(GDSwtRichText, {__index = Renderer})
local Span = {}
    Span.__index = Span
    Span.className = "Span"
    Span.javaClassName = "org.allbinary.game.init.GDSwtRichText$Span"
    GDSwtRichText.Span = Span

    function Span:_init_fields()
        if self.begin == nil then self.begin = 0 end
        if self.end_ == nil then self.end_ = 0 end
        if self.style == nil then self.style = 0 end
        if self.size_f == nil then self.size_f = 0 end
        if self.color_f == nil then self.color_f = 0 end
        if self.outline == nil then self.outline = 0 end
        if self.shadow == nil then self.shadow = 0 end
        if self.spacing == nil then self.spacing = 0.0 end
        if self.family == nil then self.family = nil end
    end

    function Span._jinit(self, ...)
        local count = select("#", ...)
        if count == 1 then return Span._new1(self, ...)
        end
        error("No constructor of Span takes " .. count .. " arguments")
    end

    function Span.new(...)
        local self = setmetatable({}, Span)
        Span._jinit(self, ...)
        return self
    end

    function Span._new1(self, ...)
    local java_a1 = ...
    if true and (java_a1 == nil or java_is(java_a1, "GDRichText")) then return Span._new1_1(self, ...) end
    return Span._new1_2(self, ...)
    end
    

    function Span._new1_1(self, base)
        Span._init_fields(self)
            self.size_f = base.size_f
            self.color_f = base.color_f
            self.outline = (function() if base.outlineWidth > 0 then return base.outline else return -(1) end end)()
            self.shadow = (function() if base.shadow then return base.shadowColor else return -(1) end end)()
            self.family = base.family
        return self
    end
    

    function Span._new1_2(self, source)
        Span._init_fields(self)
            self.style = source.style
            self.size_f = source.size_f
            self.family = source.family
            self.color_f = source.color_f
            self.spacing = source.spacing
            self.outline = source.outline
            self.shadow = source.shadow
        return self
    end
    

    function Span.color(value)
            do
                local switch_value = string.lower(value)
                if switch_value == "red" then
                    return 0xff0000
                elseif switch_value == "blue" then
                    return 0x0000ff
                elseif switch_value == "green" then
                    return 0x008000
                elseif switch_value == "yellow" then
                    return 0xffff00
                elseif switch_value == "white" then
                    return 0xffffff
                elseif switch_value == "black" then
                    return 0
                else
                    return GDRichText.rgb(value)
                end
                ::switch_N66998::
            end
    end
    

    function Span:apply(tag)
            local equal = ((string.find(tag, "=", 1, true) or 0) - 1)
            local token = (function() if equal < 0 then return tag else return string.sub(tag, (0) + 1, equal) end end)()
            local value = string.sub(tag, ((((equal + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)
            local try_ok, try_error, try_value = pcall(function()
                do
                    local switch_value = token
                    if switch_value == "b" then
                        self.style = self.style | (Font.BOLD)
                        
                    elseif switch_value == "i" then
                        self.style = self.style | (Font.ITALIC)
                        
                    elseif switch_value == "color" then
                        self.color_f = Span.color(value)
                        
                    elseif switch_value == "outline" then
                        self.outline = Span.color(value)
                        
                    elseif switch_value == "shadow" then
                        self.shadow = Span.color(value)
                        
                    elseif switch_value == "font" then
                        self.family = (function() if (string.lower(("times")) == string.lower(value)) then return "Serif" else return value end end)()
                        
                    elseif switch_value == "size" then
                        self.size_f = math.min(512, math.max(1, require("java.lang.Integer").parseInt(value)))
                        
                    elseif switch_value == "spacing" then
                        self.spacing = require("java.lang.Float").parseFloat(value) / (math.max(1, self.size_f) + 0.0)
                        
                    else
                        do return "__jreturn", false end
                    end
                    ::switch_N67506::
                end
                do return "__jreturn", true end
            end)
            if not try_ok then
                try_error = require("allbinary_java").throwable(try_error)
                if require("allbinary_java").catches(try_error, "IllegalArgumentException") then
                    try_ok = true
                    local invalid = try_error
                return false
                end
            end
            if not try_ok then error(try_error, 0) end
            if try_ok and try_error == "__jreturn" then return try_value end
    end
    

    function Span:attribute(text)
            local font = Font.new(self.family, self.style, self.size_f)
            text:addAttribute(TextAttribute.FAMILY, font:getFamily(), self.begin, self.end_)
            text:addAttribute(TextAttribute.SIZE, (self.size_f + 0.0), self.begin, self.end_)
            text:addAttribute(TextAttribute.FOREGROUND, Color.new(self.color_f), self.begin, self.end_)
            if font:isBold() then
                text:addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, self.begin, self.end_)
            end
            if font:isItalic() then
                text:addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, self.begin, self.end_)
            end
            if not rawequal(self.spacing, 0.0) then
                text:addAttribute(TextAttribute.TRACKING, self.spacing, self.begin, self.end_)
            end
    end

local Line = {}
    Line.__index = Line
    Line.className = "Line"
    Line.javaClassName = "org.allbinary.game.init.GDSwtRichText$Line"
    GDSwtRichText.Line = Line

    function Line:_init_fields()
        if self.layout_f == nil then self.layout_f = nil end
        if self.start == nil then self.start = 0 end
        if self.baseline == nil then self.baseline = 0 end
    end
    

    function Line._jinit(self, layout, start, baseline)
        Line._init_fields(self)
            self.layout_f = layout
            self.start = start
            self.baseline = baseline
        return self
    end

    function Line.new(...)
        local self = setmetatable({}, Line)
        Line._jinit(self, ...)
        return self
    end

-- class table Frame is declared before the requires
    Frame.__index = Frame
    Frame.className = "Frame"
    Frame.javaClassName = "org.allbinary.game.init.GDSwtRichText$Frame"
    GDSwtRichText.Frame = Frame

    function Frame:_init_fields()
        if self.source_pFrame == nil then self.source_pFrame = nil end
        if self.signature_pFrame == nil then self.signature_pFrame = 0 end
        if self.width_pFrame == nil then self.width_pFrame = 0 end
        if self.height_pFrame == nil then self.height_pFrame = 0 end
        if self.pixels_pFrame == nil then self.pixels_pFrame = nil end
    end
    

    function Frame._jinit(self, style, source, signature)
        Frame._init_fields(self)
            self.source_pFrame = source
            self.signature_pFrame = signature
            local spans = ArrayList.new()
            local plain = GDSwtRichText.parse(source, style, spans)
            style.drawnStyles = spans:size()
            local text = AttributedString.new((function() if plain:isEmpty() then return " " else return plain end end)())
            for java_i_N71120, span in require("allbinary_java").each(spans) do
                span:attribute(text)
            end
            if plain:isEmpty() then
                text:addAttribute(TextAttribute.FONT, Font.new(style.family, Font.PLAIN, style.size_f))
            end
            local lines = ArrayList.new()
            local measure = LineBreakMeasurer.new(text:getIterator(), GDSwtRichText.CONTEXT)
            local top = 2
            local widest = 1
            local widthLimit = (function() if style.wrap > 0 then return math.min(style.wrap, 4096) else return 4096 end end)()
            while measure:getPosition() < plain:length() and top < 4096 do
                do
                local first = measure:getPosition()
                if rawequal(plain:charAt(first), "\n") then
                    measure:setPosition((((first + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    top = java_int(top + (style.size_f))
                    goto continue_N71625
                end
                local next = plain:indexOf("\n", first)
                local layout = measure:nextLayout(widthLimit, (function() if next < 0 then return plain:length() else return next end end)(), false)
                top = (((top + (java_int(math.ceil(layout:getAscent())))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                lines:add(Line.new(layout, first, top))
                widest = math.max(widest, java_int(math.ceil(layout:getAdvance())))
                top = (((top + (java_int(math.ceil(layout:getDescent() + layout:getLeading())))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                if rawequal(next, measure:getPosition()) then
                    measure:setPosition((((next + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                end
                end
                ::continue_N71625::
            end
            style.drawnLines = lines:size()
            self.width_pFrame = math.min(4104, (((((function() if style.wrap > 0 then return widthLimit else return widest end end)()) + 8) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            self.height_pFrame = math.min(4104, (((top + 6) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local image = BufferedImage.new(self.width_pFrame, self.height_pFrame, BufferedImage.TYPE_INT_ARGB)
            local g = image:createGraphics()
            local try_ok, try_error, try_value = pcall(function()
                g:setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON)
                g:setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON)
                for java_i_N72889, line in require("allbinary_java").each(lines) do
                    local layout = line.layout_f
                    local spare = ((((self.width_pFrame - 8) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - layout:getAdvance() + 0.0)
                    local x = 2.0 + ((function() if (("center") == style.align) then return spare / 2.0 else return (function() if (("right") == style.align) then return spare else return 0 end end)() end end)())
                    local position = AffineTransform.getTranslateInstance(x, line.baseline)
                    for java_i_N73237, span in require("allbinary_java").each(spans) do
                        do
                        if span.shadow < 0 and span.outline < 0 then
                            goto continue_N73237
                        end
                        local start = math.max(0, (((span.begin - line.start) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                        local end_ = math.min(layout:getCharacterCount(), (((span.end_ - line.start) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                        if start >= end_ then
                            goto continue_N73237
                        end
                        local glyphs = layout:getOutline(position)
                        local selection = position:createTransformedShape(layout:getLogicalHighlightShape(start, end_))
                        g:setClip(selection)
                        if span.shadow >= 0 then
                            local distance = (function() if style.markup then return 2 else return style.distance end end)()
                            local angle = ((function() if style.markup then return java_div(require("java.lang.Math").PI, 4) else return math.rad(style.direction) end end)() + 0.0)
                            local shadow = AffineTransform.getTranslateInstance((distance + 0.0) * math.cos(angle), (distance + 0.0) * math.sin(angle))
                            g:setColor(Color.new(span.shadow))
                            g:fill(shadow:createTransformedShape(glyphs))
                        end
                        if span.outline >= 0 then
                            g:setColor(Color.new(span.outline))
                            g:setStroke(BasicStroke.new(math.max(1, style.outlineWidth) * 2.0))
                            g:draw(glyphs)
                        end
                        g:setClip(nil)
                        end
                        ::continue_N73237::
                    end
                    layout:draw(g, x, line.baseline)
                end
            end)
            do -- finally
                g:dispose()
            end
            if not try_ok then error(try_error, 0) end
            self.pixels_pFrame = (image:getRaster():getDataBuffer()):getData()
        return self
    end

    function Frame.new(...)
        local self = setmetatable({}, Frame)
        Frame._jinit(self, ...)
        return self
    end


function GDSwtRichText:_init_fields()
    self.cache_pGDSwtRichText = WeakHashMap.new()
end

function GDSwtRichText._jinit(self)
    java_super_init(Renderer, self)
    GDSwtRichText._init_fields(self)
    return self
end

function GDSwtRichText.new()
    return GDSwtRichText._jinit(setmetatable({}, GDSwtRichText))
end


function GDSwtRichText.parse(source, base, spans)
        local stack = ArrayList.new()
        local plain = require("java.lang.StringBuilder").new()
        local current = Span.new(base)
        do
            local i = 0
            while i < source:length() do
            do
            local ch = source:charAt(i)
            if base.markup and rawequal(ch, "[") then
                local end_ = source:indexOf("]", (((i + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                if end_ > i then
                    local tag = source:substring((((i + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), end_)
                    local close = (string.sub(tag, 1, #"/") == "/") and not (stack:isEmpty())
                    local next = (function() if close then return Span.new(stack:get(stack:size() - 1)) else return Span.new(current) end end)()
                    if close or next:apply(tag) then
                        current.end_ = plain:length()
                        if current.end_ > current.begin then
                            spans:add(current)
                        end
                        if close then
                            stack:remove(stack:size() - 1)
                        else
                            stack:add(current)
                        end
                        current = next
                        current.begin = plain:length()
                        i = end_
                        goto continue_N69373
                    end
                end
            end
            if not rawequal(ch, "\r") then
                plain:append(ch)
            end
            end
            ::continue_N69373::
            i = (((i + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        current.end_ = plain:length()
        if current.end_ > current.begin then
            spans:add(current)
        end
        return require("allbinary_java").to_string(plain)
end


function GDSwtRichText:paint(style, graphics, layer, x, y)
        local content = layer:Text()
        local signature = Objects.hash(style.family, style.align, style.size_f, style.color_f, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction)
        local frame = self.cache_pGDSwtRichText:get(style)
        if rawequal(frame, nil) or not rawequal(frame.signature_pFrame, signature) or not ((frame.source_pFrame == content)) then
            frame = Frame.new(style, content, signature)
            self.cache_pGDSwtRichText:put(style, frame)
            layer:setTextGeometry(frame.width_pFrame, frame.height_pFrame)
        end
        local alpha = math.min(255, math.max(0, java_int(layer.gdObject.opacity)))
        if alpha > 0 then
            local pixels = nil
            if rawequal(alpha, 255) then
                pixels = frame.pixels_pFrame
            else
                pixels = java_typed_array("I", java_new_array(0, (frame.pixels_pFrame.n or #frame.pixels_pFrame)))
                for i = 0, (pixels.n or #pixels) - 1 do
                    local rgba = frame.pixels_pFrame[i + 1]
                    pixels[i + 1] = (((((((java_idiv(((((((((rgba) & 0xFFFFFFFF) >> ((24) & 31))) * alpha) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 255))) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | (rgba & 0xffffff)
                end
            end
            graphics:drawRGB(pixels, 0, frame.width_pFrame, x, y, frame.width_pFrame, frame.height_pFrame, true)
        end
        return true
end
java_overload(GDSwtRichText, "paint", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or java_is(java_a1, "GDRichText")) and (java_a2 == nil or java_is(java_a2, "Graphics")) and (java_a3 == nil or java_is(java_a3, "GDGameLayer")) and type(java_a4) == "number" and type(java_a5) == "number" end, "ClassOrInterfaceType:GDRichText,ClassOrInterfaceType:Graphics,ClassOrInterfaceType:GDGameLayer,INT:,INT:")

GDSwtRichText.CONTEXT = FontRenderContext.new(AffineTransform.new(), true, true)

return GDSwtRichText

