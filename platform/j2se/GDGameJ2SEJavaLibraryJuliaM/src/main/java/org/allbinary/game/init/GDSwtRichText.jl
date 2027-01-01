# Generated Code Do Not Modify
# package org.allbinary.game.init
# java-import java.awt.BasicStroke
# java-import java.awt.Color
# java-import java.awt.Font
# java-import java.awt.Graphics2D
# java-import java.awt.RenderingHints
# java-import java.awt.Shape
# java-import java.awt.font.FontRenderContext
# java-import java.awt.font.LineBreakMeasurer
# java-import java.awt.font.TextAttribute
# java-import java.awt.font.TextLayout
# java-import java.awt.geom.AffineTransform
# java-import java.awt.image.BufferedImage
# java-import java.awt.image.DataBufferInt
# java-import java.text.AttributedString
# java-import java.util.ArrayList
# java-import java.util.Locale
# java-import java.util.Objects
# java-import java.util.WeakHashMap
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDRichText

# Lay out styled labels into transparent pixels for the existing game graphics surface. 
# extends Renderer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSwtRichText <: JObject
    cache_pGDSwtRichText::Any
    GDSwtRichText() = new(nothing)
end

const GDSwtRichText_CONTEXTValue = Ref{Any}(nothing)
const GDSwtRichText_CONTEXTSet = Ref(false)
function staticGet_CONTEXT(::Type{GDSwtRichText})
    initializeJavaClass(GDSwtRichText)
    if !GDSwtRichText_CONTEXTSet[]
        GDSwtRichText_CONTEXTSet[] = true
        GDSwtRichText_CONTEXTValue[] = AllBinary.newFontRenderContext(AllBinary.newAffineTransform(), true, true)
    end
    GDSwtRichText_CONTEXTValue[]
end
function staticSet_CONTEXT(::Type{GDSwtRichText}, value)
    initializeJavaClass(GDSwtRichText)
    GDSwtRichText_CONTEXTSet[] = true
    GDSwtRichText_CONTEXTValue[] = value
end
const GDSwtRichText_javaInit = JClassInit()
function initializeJavaClass(::Type{GDSwtRichText})
    GDSwtRichText_javaInit.state[] == 2 && return nothing
    jInitialize!(GDSwtRichText_javaInit, GDSwtRichText) do
        GDSwtRichText_CONTEXTValue[] = nothing
        GDSwtRichText_CONTEXTSet[] = true
        initializeJavaClass(Renderer)
        GDSwtRichText_CONTEXTValue[] = AllBinary.newFontRenderContext(AllBinary.newAffineTransform(), true, true)
    end
    nothing
end


function initFieldsGDSwtRichText(this::GDSwtRichText)
    this.cache_pGDSwtRichText = AllBinary.newWeakHashMap()
    nothing
end

function initGDSwtRichText(this::GDSwtRichText)
    jInitBase(:Renderer, this)
    initFieldsGDSwtRichText(this)
end

function newGDSwtRichText()
    initializeJavaClass(GDSwtRichText)
    this = GDSwtRichText()
    initGDSwtRichText(this)
    this
end


function parse(::Type{GDSwtRichText}, source, base::jOverloadType(:GDRichText), spans::jOverloadType(:ArrayList))
        initializeJavaClass(GDSwtRichText)
        local stack = AllBinary.newArrayList()
        local plain = AllBinary.newStringBuilder()
        local current = AllBinary.newSpan(base)
        let
            local i::Int32 = (0 % Int32)
            while i < jLength(source)
            local ch::UInt16 = jCharAt(source, i)
            if base.markup && ch == UInt16('[')
                local end_::Int32 = jIndexOf(source, UInt16(']'), i + (1 % Int32))
                if end_ > i
                    local tag = jSubstring(source, i + (1 % Int32), end_)
                    local close::Bool = jStartsWith(tag, "/") && !AllBinary.isEmpty(stack)
                    local next = (close ? AllBinary.newSpan(AllBinary.get(stack, AllBinary.size(stack) - (1 % Int32))) : AllBinary.newSpan(current))
                    if close || AllBinary.apply(next, tag)
                        current.end_ = AllBinary.length(plain)
                        if current.end_ > current.begin_
                            AllBinary.add(spans, current)
                        end
                        if close
                            AllBinary.remove(stack, AllBinary.size(stack) - (1 % Int32))
                        else
                            AllBinary.add(stack, current)
                        end
                        current = next
                        current.begin_ = AllBinary.length(plain)
                        i = end_
                        @goto jNext3
                    end
                end
            end
            if ch != UInt16('\r')
                AllBinary.append(plain, ch)
            end
                @label jNext3
                i += Int32(1)
            end
        end
        current.end_ = AllBinary.length(plain)
        if current.end_ > current.begin_
            AllBinary.add(spans, current)
        end
        return AllBinary.toString(plain)
end


function paint(this::GDSwtRichText, style::jOverloadType(:GDRichText), graphics::jOverloadType(:Graphics), layer::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local content = AllBinary.Text(layer)
        local signature::Int32 = AllBinary.hash(Objects, style.family, style.align, style.size, style.color, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction)
        local frame = AllBinary.get(this.cache_pGDSwtRichText, style)
        if frame === nothing || frame.signature_pFrame != signature || !AllBinary.equals(frame.source_pFrame, content)
            frame = AllBinary.newFrame(style, content, signature)
            AllBinary.put(this.cache_pGDSwtRichText, style, frame)
            AllBinary.setTextGeometry(layer, frame.width_pFrame, frame.height_pFrame)
        end
        local alpha::Int32 = Base.min((255 % Int32), Base.max((0 % Int32), jNarrow(Int32, layer.gdObject.opacity)))
        if alpha > (0 % Int32)
            local pixels = jArrayLocal(Int32, nothing)
            if alpha == (255 % Int32)
                pixels = frame.pixels_pFrame
            else
                pixels = jNewArray(Int32, jArrayLength(frame.pixels_pFrame), Int32(0))
                let
                    local i::Int32 = (0 % Int32)
                    while i < jArrayLength(pixels)
                    local rgba::Int32 = frame.pixels_pFrame[i + 1]
                    pixels[i + 1] = ((jDivide(((rgba >>> (24 % Int32)) * alpha), (255 % Int32))) << (24 % Int32)) | (rgba & (0xffffff % Int32))
                        i += Int32(1)
                    end
                end
            end
            AllBinary.drawRGB(graphics, pixels, (0 % Int32), frame.width_pFrame, x, y, frame.width_pFrame, frame.height_pFrame, true)
        end
        return true
end

mutable struct Span <: JObject
    begin_::Int32
    end_::Int32
    style::Int32
    size::Int32
    color::Int32
    outline::Int32
    shadow::Int32
    spacing::Float32
    family::Any
    Span() = new(Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), 0.0f0, nothing)
end


function initFieldsSpan(this::Span)
        
        
        
        
        
        
        
        
        
    nothing
end
    

function initSpan(this::Span, base::jOverloadType(:GDRichText))
    jConstruct_Span_1(this, base)
end
function jConstruct_Span_1(this::Span, base)
        initFieldsSpan(this)
            this.size = base.size
            this.color = base.color
            this.outline = (base.outlineWidth > (0 % Int32) ? jConditionalAs(base.outline, jConditionalType(jFieldType(base, :outline), Int32)) : jConditionalAs(-(1 % Int32), jConditionalType(jFieldType(base, :outline), Int32)))
            this.shadow = (base.shadow ? jConditionalAs(base.shadowColor, jConditionalType(jFieldType(base, :shadowColor), Int32)) : jConditionalAs(-(1 % Int32), jConditionalType(jFieldType(base, :shadowColor), Int32)))
            this.family = base.family
        nothing
end

function newSpan(base::jOverloadType(:GDRichText))
    initializeJavaClass(Span)
    this = Span()
    jConstruct_Span_1(this, base)
    this
end
    

function initSpan(this::Span, source::jOverloadType(:Span))
    jConstruct_Span_2(this, source)
end
function jConstruct_Span_2(this::Span, source)
        initFieldsSpan(this)
            this.style = source.style
            this.size = source.size
            this.family = source.family
            this.color = source.color
            this.spacing = source.spacing
            this.outline = source.outline
            this.shadow = source.shadow
        nothing
end

function newSpan(source::jOverloadType(:Span))
    initializeJavaClass(Span)
    this = Span()
    jConstruct_Span_2(this, source)
    this
end
    

function color(::Type{Span}, value)
            let selector = Base.lowercase(value)
                if selector == "red"
                    return (0xff0000 % Int32)
                elseif selector == "blue"
                    return (0x0000ff % Int32)
                elseif selector == "green"
                    return (0x008000 % Int32)
                elseif selector == "yellow"
                    return (0xffff00 % Int32)
                elseif selector == "white"
                    return (0xffffff % Int32)
                elseif selector == "black"
                    return (0 % Int32)
                else
                    return jAs(Int32, AllBinary.rgb(GDRichText, value))
                end
            end
end
    

function apply(this::Span, tag)
            local equal::Int32 = jIndexOf(tag, UInt16('='))
            local token = (equal < (0 % Int32) ? tag : jSubstring(tag, (0 % Int32), equal))
            local value = jSubstring(tag, equal + (1 % Int32))
            try
                let selector = token
                    if selector == "b"
                        this.style = jCompound((|), this.style, staticGet_BOLD(Font))
                        nothing
                    elseif selector == "i"
                        this.style = jCompound((|), this.style, staticGet_ITALIC(Font))
                        nothing
                    elseif selector == "color"
                        this.color = AllBinary.color(Span, value)
                        nothing
                    elseif selector == "outline"
                        this.outline = AllBinary.color(Span, value)
                        nothing
                    elseif selector == "shadow"
                        this.shadow = AllBinary.color(Span, value)
                        nothing
                    elseif selector == "font"
                        this.family = (jEqualsIgnoreCase("times", value) ? "Serif" : value)
                        nothing
                    elseif selector == "size"
                        this.size = Base.min((512 % Int32), Base.max((1 % Int32), jParseInteger(Int32, value)))
                        nothing
                    elseif selector == "spacing"
                        this.spacing = jDivide(Base.parse(Float32, value), Base.max((1 % Int32), this.size))
                        nothing
                    else
                        return false
                    end
                end
                return true
            catch jError
                local jE = jCaught(jError)
                if jCatches(jE, :IllegalArgumentException)
                return false
                else
                    rethrow()
                end
            end
end
    

function attribute(this::Span, text::jOverloadType(:AttributedString))
            local font = AllBinary.newFont(this.family, this.style, this.size)
            AllBinary.addAttribute(text, staticGet_FAMILY(TextAttribute), AllBinary.getFamily(font), this.begin_, this.end_)
            AllBinary.addAttribute(text, staticGet_SIZE(TextAttribute), Float32(this.size), this.begin_, this.end_)
            AllBinary.addAttribute(text, staticGet_FOREGROUND(TextAttribute), AllBinary.newColor(this.color), this.begin_, this.end_)
            if AllBinary.isBold(font)
                AllBinary.addAttribute(text, staticGet_WEIGHT(TextAttribute), staticGet_WEIGHT_BOLD(TextAttribute), this.begin_, this.end_)
            end
            if AllBinary.isItalic(font)
                AllBinary.addAttribute(text, staticGet_POSTURE(TextAttribute), staticGet_POSTURE_OBLIQUE(TextAttribute), this.begin_, this.end_)
            end
            if this.spacing != 0.0f0
                AllBinary.addAttribute(text, staticGet_TRACKING(TextAttribute), this.spacing, this.begin_, this.end_)
            end
        nothing
end

mutable struct Line <: JObject
    layout::Any
    start::Int32
    baseline::Int32
    Line() = new(nothing, Int32(0), Int32(0))
end


function initFieldsLine(this::Line)
        
        
        
    nothing
end
    

function initLine(this::Line, layout::jOverloadType(:TextLayout), start, baseline)
        initFieldsLine(this)
            this.layout = layout
            this.start = start
            this.baseline = baseline
        nothing
end

function newLine(layout::jOverloadType(:TextLayout), start, baseline)
    initializeJavaClass(Line)
    this = Line()
    initLine(this, layout, start, baseline)
    this
end

mutable struct Frame <: JObject
    source_pFrame::Any
    signature_pFrame::Int32
    width_pFrame::Int32
    height_pFrame::Int32
    pixels_pFrame::Any
    Frame() = new(nothing, Int32(0), Int32(0), Int32(0), nothing)
end


function initFieldsFrame(this::Frame)
        
        
        
        
        
    nothing
end
    

function initFrame(this::Frame, style::jOverloadType(:GDRichText), source, signature)
        initFieldsFrame(this)
            this.source_pFrame = source
            this.signature_pFrame = signature
            local spans = AllBinary.newArrayList()
            local plain = AllBinary.parse(GDSwtRichText, source, style, spans)
            style.drawnStyles = AllBinary.size(spans)
            local text = AllBinary.newAttributedString((Base.isempty(plain) ? " " : plain))
            for span in jIterable(spans)
                AllBinary.attribute(span, text)
            end
            if Base.isempty(plain)
                AllBinary.addAttribute(text, staticGet_FONT(TextAttribute), AllBinary.newFont(style.family, staticGet_PLAIN(Font), style.size))
            end
            local lines = AllBinary.newArrayList()
            local measure = AllBinary.newLineBreakMeasurer(AllBinary.getIterator(text), staticGet_CONTEXT(GDSwtRichText))
            local top::Int32 = (2 % Int32)
            local widest::Int32 = (1 % Int32)
            local widthLimit::Int32 = (style.wrap > (0 % Int32) ? Base.min(style.wrap, (4096 % Int32)) : (4096 % Int32))
            while AllBinary.getPosition(measure) < jLength(plain) && top < (4096 % Int32)
                local first::Int32 = AllBinary.getPosition(measure)
                if jCharAt(plain, first) == UInt16('\n')
                    AllBinary.setPosition(measure, first + (1 % Int32))
                    top = jCompound(jAdd, top, style.size)
                    continue
                end
                local next::Int32 = jIndexOf(plain, UInt16('\n'), first)
                local layout = AllBinary.nextLayout(measure, widthLimit, (next < (0 % Int32) ? jLength(plain) : next), false)
                top += (jToInt32(jMath_ceil(AllBinary.getAscent(layout))) % Int32)
                AllBinary.add(lines, AllBinary.newLine(layout, first, top))
                widest = Base.max(widest, (jToInt32(jMath_ceil(AllBinary.getAdvance(layout))) % Int32))
                top += (jToInt32(jMath_ceil(jAdd(AllBinary.getDescent(layout), AllBinary.getLeading(layout)))) % Int32)
                if next == AllBinary.getPosition(measure)
                    AllBinary.setPosition(measure, next + (1 % Int32))
                end
            end
            style.drawnLines = AllBinary.size(lines)
            this.width_pFrame = Base.min((4104 % Int32), ((style.wrap > (0 % Int32) ? widthLimit : widest)) + (8 % Int32))
            this.height_pFrame = Base.min((4104 % Int32), top + (6 % Int32))
            local image = AllBinary.newBufferedImage(this.width_pFrame, this.height_pFrame, staticGet_TYPE_INT_ARGB(BufferedImage))
            local g = AllBinary.createGraphics(image)
            try
                AllBinary.setRenderingHint(g, staticGet_KEY_ANTIALIASING(RenderingHints), staticGet_VALUE_ANTIALIAS_ON(RenderingHints))
                AllBinary.setRenderingHint(g, staticGet_KEY_TEXT_ANTIALIASING(RenderingHints), staticGet_VALUE_TEXT_ANTIALIAS_ON(RenderingHints))
                for line in jIterable(lines)
                    layout = line.layout
                    local spare::Float32 = jSub(this.width_pFrame - (8 % Int32), AllBinary.getAdvance(layout))
                    local x::Float32 = jAdd((2 % Int32), ((("center" == style.align) ? jDivide(spare, 2.0f0) : (("right" == style.align) ? spare : 0.0f0))))
                    local position = AllBinary.getTranslateInstance(AffineTransform, x, line.baseline)
                    for span in jIterable(spans)
                        if span.shadow < (0 % Int32) && span.outline < (0 % Int32)
                            continue
                        end
                        local start::Int32 = Base.max((0 % Int32), jSub(span.begin_, line.start))
                        local end_::Int32 = Base.min(AllBinary.getCharacterCount(layout), jSub(span.end_, line.start))
                        if start >= end_
                            continue
                        end
                        local glyphs = AllBinary.getOutline(layout, position)
                        local selection = AllBinary.createTransformedShape(position, AllBinary.getLogicalHighlightShape(layout, start, end_))
                        AllBinary.setClip(g, selection)
                        if span.shadow >= (0 % Int32)
                            local distance::Int32 = (style.markup ? jConditionalAs((2 % Int32), jConditionalType(Int32, jFieldType(style, :distance))) : jConditionalAs(style.distance, jConditionalType(Int32, jFieldType(style, :distance))))
                            local angle::Float64 = (style.markup ? jDivide(staticGet_PI(Math), 4.0) : jMath_toRadians(style.direction))
                            local shadow = AllBinary.getTranslateInstance(AffineTransform, Float64(distance) * jMath_cos(angle), Float64(distance) * jMath_sin(angle))
                            AllBinary.setColor(g, AllBinary.newColor(span.shadow))
                            AllBinary.fill(g, AllBinary.createTransformedShape(shadow, glyphs))
                        end
                        if span.outline >= (0 % Int32)
                            AllBinary.setColor(g, AllBinary.newColor(span.outline))
                            AllBinary.setStroke(g, AllBinary.newBasicStroke(jMul(Base.max((1 % Int32), style.outlineWidth), 2.0f0)))
                            AllBinary.draw(g, glyphs)
                        end
                        AllBinary.setClip(g, nothing)
                    end
                    AllBinary.draw(layout, g, x, line.baseline)
                end
            finally
                AllBinary.dispose(g)
            end
            this.pixels_pFrame = AllBinary.getData(((AllBinary.getDataBuffer(AllBinary.getRaster(image)))))
        nothing
end

function newFrame(style::jOverloadType(:GDRichText), source, signature)
    initializeJavaClass(Frame)
    this = Frame()
    initFrame(this, style, source, signature)
    this
end

