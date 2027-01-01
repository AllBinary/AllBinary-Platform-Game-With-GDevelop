--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.init

local GDSwtRichText = {}
JR.loaded["org.allbinary.game.init.GDSwtRichText"] = GDSwtRichText

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local Float = JR.java_lazy("java.lang.Float")
local Math = JR.java_lazy("java.lang.Math")
local StringBuilder = JR.java_lazy("java.lang.StringBuilder")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")
local BasicStroke = java_lazy("java.awt.BasicStroke")
local Color = java_lazy("java.awt.Color")
local Font = java_lazy("java.awt.Font")
local Graphics2D = java_lazy("java.awt.Graphics2D")
local RenderingHints = java_lazy("java.awt.RenderingHints")
local Shape = java_lazy("java.awt.Shape")
local FontRenderContext = java_lazy("java.awt.font.FontRenderContext")
local LineBreakMeasurer = java_lazy("java.awt.font.LineBreakMeasurer")
local TextAttribute = java_lazy("java.awt.font.TextAttribute")
local TextLayout = java_lazy("java.awt.font.TextLayout")
local AffineTransform = java_lazy("java.awt.geom.AffineTransform")
local BufferedImage = java_lazy("java.awt.image.BufferedImage")
local DataBufferInt = java_lazy("java.awt.image.DataBufferInt")
local AttributedString = java_lazy("java.text.AttributedString")
local ArrayList = java_lazy("java.util.ArrayList")
local Locale = java_lazy("java.util.Locale")
local Objects = java_lazy("java.util.Objects")
local WeakHashMap = java_lazy("java.util.WeakHashMap")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDRichText = java_lazy("org.allbinary.game.layer.GDRichText")
local Renderer = require("GDRichText.Renderer")
local Span, Line, Frame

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

-- Lay out styled labels into transparent pixels for the existing game graphics surface. 
-- class table GDSwtRichText is declared before the requires
GDSwtRichText.__index = GDSwtRichText
GDSwtRichText.className = "GDSwtRichText"
GDSwtRichText.javaClassName = "org.allbinary.game.init.GDSwtRichText"
setmetatable(GDSwtRichText, {__index = Renderer})
Span = {}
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
            end
    end
    

    function Span:apply(tag)
            local equal = ((string.find(tag, "=", 1, true) or 0) - 1)
            local token = (function() if equal < 0 then return tag else return string.sub(tag, (0) + 1, equal) end end)()
            local value = string.sub(tag, ((((equal + 1) + 2147483648) % 4294967296 - 2147483648)) + 1)
            local try_ok, try_error, try_value = pcall(function()
                do
                    local switch_value = token
                    if switch_value == "b" then
                        self.style = JR.bor(self.style, (Font.BOLD))
                        
                    elseif switch_value == "i" then
                        self.style = JR.bor(self.style, (Font.ITALIC))
                        
                    elseif switch_value == "color" then
                        self.color_f = Span.color(value)
                        
                    elseif switch_value == "outline" then
                        self.outline = Span.color(value)
                        
                    elseif switch_value == "shadow" then
                        self.shadow = Span.color(value)
                        
                    elseif switch_value == "font" then
                        self.family = (function() if (string.lower(("times")) == string.lower(value)) then return "Serif" else return value end end)()
                        
                    elseif switch_value == "size" then
                        self.size_f = math.min(512, math.max(1, JR.parse_int(JR.parse_args(value))))
                        
                    elseif switch_value == "spacing" then
                        self.spacing = tonumber(value) / math.max(1, self.size_f)
                        
                    else
                        do return "__jreturn", false end
                    end
                end
                do return "__jreturn", true end
            end)
            if not try_ok then
                try_error = JR.throwable(try_error)
                if JR.catches(try_error, "IllegalArgumentException") then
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
            if self.spacing ~= 0.0 then
                text:addAttribute(TextAttribute.TRACKING, self.spacing, self.begin, self.end_)
            end
    end

Line = {}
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

Frame = {}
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
            local text = AttributedString.new((function() if (#plain == 0) then return " " else return plain end end)())
            for java_i_N71120, span in JR.each(spans) do
                span:attribute(text)
            end
            if (#plain == 0) then
                text:addAttribute(TextAttribute.FONT, Font.new(style.family, Font.PLAIN, style.size_f))
            end
            local lines = ArrayList.new()
            local measure = LineBreakMeasurer.new(text:getIterator(), GDSwtRichText.CONTEXT)
            local top = 2
            local widest = 1
            local widthLimit = (function() if style.wrap > 0 then return math.min(style.wrap, 4096) else return 4096 end end)()
            while measure:getPosition() < #plain and top < 4096 do
                local first = measure:getPosition()
                if string.sub(plain, (first) + 1, (first) + 1) == "\n" then
                    measure:setPosition((((first + 1) + 2147483648) % 4294967296 - 2147483648))
                    top = JR.toint(top + (style.size_f))
                    continue
                end
                local next = ((string.find(plain, "\n", (first) + 1, true) or 0) - 1)
                local layout = measure:nextLayout(widthLimit, (function() if next < 0 then return #plain else return next end end)(), false)
                top = (((top + (JR.d2i(math.ceil(layout:getAscent())))) + 2147483648) % 4294967296 - 2147483648)
                lines:add(Line.new(layout, first, top))
                widest = math.max(widest, JR.d2i(math.ceil(layout:getAdvance())))
                top = (((top + (JR.d2i(math.ceil(JR.add(layout:getDescent(), layout:getLeading()))))) + 2147483648) % 4294967296 - 2147483648)
                if next == measure:getPosition() then
                    measure:setPosition((((next + 1) + 2147483648) % 4294967296 - 2147483648))
                end
            end
            style.drawnLines = lines:size()
            self.width_pFrame = math.min(4104, (((((function() if style.wrap > 0 then return widthLimit else return widest end end)()) + 8) + 2147483648) % 4294967296 - 2147483648))
            self.height_pFrame = math.min(4104, (((top + 6) + 2147483648) % 4294967296 - 2147483648))
            local image = BufferedImage.new(self.width_pFrame, self.height_pFrame, BufferedImage.TYPE_INT_ARGB)
            local g = image:createGraphics()
            local try_ok, try_error, try_value = pcall(function()
                g:setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON)
                g:setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON)
                for java_i_N72889, line in JR.each(lines) do
                    local layout = line.layout_f
                    local spare = (((self.width_pFrame - 8) + 2147483648) % 4294967296 - 2147483648) - layout:getAdvance()
                    local x = JR.add(2, ((function() if (("center") == style.align) then return spare / 2.0 else return (function() if (("right") == style.align) then return spare else return 0 end end)() end end)()))
                    local position = AffineTransform.getTranslateInstance(x, line.baseline)
                    for java_i_N73237, span in JR.each(spans) do
                        if span.shadow < 0 and span.outline < 0 then
                            continue
                        end
                        local start = math.max(0, (((span.begin - line.start) + 2147483648) % 4294967296 - 2147483648))
                        local end_ = math.min(layout:getCharacterCount(), (((span.end_ - line.start) + 2147483648) % 4294967296 - 2147483648))
                        if start >= end_ then
                            continue
                        end
                        local glyphs = layout:getOutline(position)
                        local selection = position:createTransformedShape(layout:getLogicalHighlightShape(start, end_))
                        g:setClip(selection)
                        if span.shadow >= 0 then
                            local distance = (function() if style.markup then return 2 else return style.distance end end)()
                            local angle = (function() if style.markup then return luau_ldiv(require("java.lang.Math").PI, 4) else return math.rad(style.direction) end end)()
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
            while i < #source do
            local ch = string.sub(source, (i) + 1, (i) + 1)
            if base.markup and ch == "[" then
                local end_ = ((string.find(source, "]", ((((i + 1) + 2147483648) % 4294967296 - 2147483648)) + 1, true) or 0) - 1)
                if end_ > i then
                    local tag = string.sub(source, ((((i + 1) + 2147483648) % 4294967296 - 2147483648)) + 1, end_)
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
                        i = i + (1); continue
                    end
                end
            end
            if ch ~= "\r" then
                plain:append(ch)
            end
            i = i + (1)
            end
        end
        current.end_ = plain:length()
        if current.end_ > current.begin then
            spans:add(current)
        end
        return tostring(plain)
end


function GDSwtRichText:paint(style, graphics, layer, x, y)
        local content = layer:Text()
        local signature = Objects.hash(style.family, style.align, style.size_f, style.color_f, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction)
        local frame = self.cache_pGDSwtRichText:get(style)
        if frame == nil or frame.signature ~= signature or not (require("allbinary_java").equals(frame.source, content)) then
            frame = Frame.new(style, content, signature)
            self.cache_pGDSwtRichText:put(style, frame)
            layer:setTextGeometry(frame.width, frame.height)
        end
        local alpha = math.min(255, math.max(0, JR.toint(layer.gdObject.opacity)))
        if alpha > 0 then
            local pixels = nil
            if alpha == 255 then
                pixels = frame.pixels
            else
                pixels = java_typed_array("I", java_new_array(0, (frame.pixels.n or #frame.pixels)))
                for i = 0, (pixels.n or #pixels) - 1 do
                    local rgba = frame.pixels[i + 1]
                    pixels[i + 1] = JR.bor((JR.lshift((luau_idiv((luau_imul((JR.rshift(rgba, 24)), alpha)), 255)), 24)), (JR.band(rgba, 0xffffff)))
                end
            end
            graphics:drawRGB(pixels, 0, frame.width, x, y, frame.width, frame.height, true)
        end
        return true
end
java_overload(GDSwtRichText, "paint", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or java_is(java_a1, "GDRichText")) and (java_a2 == nil or java_is(java_a2, "Graphics")) and (java_a3 == nil or java_is(java_a3, "GDGameLayer")) and type(java_a4) == "number" and type(java_a5) == "number" end, "ClassOrInterfaceType:GDRichText,ClassOrInterfaceType:Graphics,ClassOrInterfaceType:GDGameLayer,INT:,INT:")

GDSwtRichText.CONTEXT = FontRenderContext.new(AffineTransform.new(), true, true)

return GDSwtRichText

