# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Graphics

# Text properties used by BBText and label-effect events. 
mutable struct GDRichText <: JObject
    markup::Bool
    family::Any
    align::Any
    size::Int32
    fontScale::Float64
    fontPixels::Float64
    naturalWrap::Float64
    wrap::Int32
    color::Int32
    outline::Int32
    outlineWidth::Int32
    shadow::Bool
    shadowColor::Int32
    distance::Int32
    direction::Float64
    drawnLines::Int32
    drawnStyles::Int32
    GDRichText() = new(false, nothing, nothing, Int32(0), 0.0, 0.0, 0.0, Int32(0), Int32(0), Int32(0), Int32(0), false, Int32(0), Int32(0), 0.0, Int32(0), Int32(0))
end

const GDRichText_NONEValue = Ref{Any}(nothing)
const GDRichText_NONESet = Ref(false)
function staticGet_NONE(::Type{GDRichText})
    initializeJavaClass(GDRichText)
    if !GDRichText_NONESet[]
        GDRichText_NONESet[] = true
        GDRichText_NONEValue[] = AllBinary.newGDRichText()
    end
    GDRichText_NONEValue[]
end
function staticSet_NONE(::Type{GDRichText}, value)
    initializeJavaClass(GDRichText)
    GDRichText_NONESet[] = true
    GDRichText_NONEValue[] = value
end
const GDRichText_rendererValue = Ref{Any}(nothing)
const GDRichText_rendererSet = Ref(false)
function staticGet_renderer(::Type{GDRichText})
    initializeJavaClass(GDRichText)
    if !GDRichText_rendererSet[]
        GDRichText_rendererSet[] = true
        GDRichText_rendererValue[] = AllBinary.newRenderer()
    end
    GDRichText_rendererValue[]
end
function staticSet_renderer(::Type{GDRichText}, value)
    initializeJavaClass(GDRichText)
    GDRichText_rendererSet[] = true
    GDRichText_rendererValue[] = value
end
const GDRichText_javaInit = JClassInit()
function initializeJavaClass(::Type{GDRichText})
    GDRichText_javaInit.state[] == 2 && return nothing
    jInitialize!(GDRichText_javaInit, GDRichText) do
        GDRichText_NONEValue[] = nothing
        GDRichText_NONESet[] = true
        GDRichText_rendererValue[] = nothing
        GDRichText_rendererSet[] = true
        GDRichText_NONEValue[] = AllBinary.newGDRichText()
        GDRichText_rendererValue[] = AllBinary.newRenderer()
    end
    nothing
end


function initFieldsGDRichText(this::GDRichText)
    
    this.family = "Arial"
    this.align = "left"
    this.size = (24 % Int32)
    this.fontScale = 1.0
    this.fontPixels = 24.0
    
    
    this.color = (0xffffff % Int32)
    
    
    
    
    
    
    
    
    nothing
end

function initGDRichText(this::GDRichText)
    initFieldsGDRichText(this)
end

function newGDRichText()
    initializeJavaClass(GDRichText)
    this = GDRichText()
    initGDRichText(this)
    this
end


function install(::Type{GDRichText}, renderer::jOverloadType(:Renderer))
        initializeJavaClass(GDRichText)
        staticSet_renderer(GDRichText, renderer)
        nothing
end


function refreshDimensions(this::GDRichText)
        this.size = Base.max((1 % Int32), jNarrow(Int32, jMath_round(this.fontPixels * this.fontScale)))
        this.wrap = Base.max((0 % Int32), jNarrow(Int32, jMath_round(this.naturalWrap * this.fontScale)))
        nothing
end


function configure(this::GDRichText, font, alignment, fontSize, color, width)
        this.markup = true
        this.family = font
        this.align = alignment
        this.size = fontSize
        this.fontPixels = Float64(fontSize)
        this.naturalWrap = Float64(width)
        this.color = color
        this.wrap = width
        nothing
end


function configureOutlined(this::GDRichText, alignment, fontSize, color, width, strokeColor, strokeWidth)
        fontSize = jAs(Int32, fontSize)
        color = jAs(Int32, color)
        width = jAs(Int32, width)
        AllBinary.configure(this, this.family, alignment, fontSize, color, width)
        this.markup = false
        this.outline = AllBinary.rgb(GDRichText, strokeColor)
        this.outlineWidth = strokeWidth
        nothing
end


function rgb(::Type{GDRichText}, value)
        initializeJavaClass(GDRichText)
        if jStartsWith(value, "#")
            return jAs(Int32, jParseInteger(Int32, jSubstring(value, (1 % Int32)), (16 % Int32)))
        end
        local first::Int32 = jIndexOf(value, UInt16(';'))
        local last::Int32 = jLastIndexOf(value, UInt16(';'))
        if first <= (0 % Int32) || first == last
            throw(jNewException("IllegalArgumentException", value))
        end
        return jAs(Int32, (jShl(jParseInteger(Int32, jSubstring(value, (0 % Int32), first)), (16 % Int32))) | (jShl(jParseInteger(Int32, jSubstring(value, first + (1 % Int32), last)), (8 % Int32))) | jParseInteger(Int32, jSubstring(value, last + (1 % Int32))))
end


function paint(this::GDRichText, graphics::jOverloadType(:Graphics), layer::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        return AllBinary.paint(staticGet_renderer(GDRichText), this, graphics, layer, x, y)
end

mutable struct Renderer <: JObject
    Renderer() = new()
end


function initFieldsRenderer(this::Renderer)
    nothing
end

function initRenderer(this::Renderer)
    initFieldsRenderer(this)
end

function newRenderer()
    this = Renderer()
    initRenderer(this)
    this
end
    

function paint(this::Renderer, style::jOverloadType(:GDRichText), graphics::jOverloadType(:Graphics), layer::jOverloadType(:GDGameLayer), x, y)
            return false
end

