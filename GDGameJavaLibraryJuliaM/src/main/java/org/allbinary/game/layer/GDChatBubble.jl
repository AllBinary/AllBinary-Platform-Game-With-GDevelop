# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics

# Screen-space speech bubble with a multiline label and optional name tag. 
mutable struct GDChatBubble <: JObject
    background_pGDChatBubble::Int32
    tag_pGDChatBubble::Int32
    message_pGDChatBubble::Any
    title_pGDChatBubble::Any
    lines_pGDChatBubble::Any
    x_pGDChatBubble::Int32
    y_pGDChatBubble::Int32
    width_pGDChatBubble::Int32
    height_pGDChatBubble::Int32
    style_pGDChatBubble::Any
    nameStyle_pGDChatBubble::Any
    nameLayers_pGDChatBubble::Any
    pixels_pGDChatBubble::Any
    heading_pGDChatBubble::Any
    GDChatBubble() = new(Int32(0), Int32(0), nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing, nothing, nothing, nothing)
end

const GDChatBubble_NONEValue = Ref{Any}(nothing)
const GDChatBubble_NONESet = Ref(false)
function staticGet_NONE(::Type{GDChatBubble})
    initializeJavaClass(GDChatBubble)
    if !GDChatBubble_NONESet[]
        GDChatBubble_NONESet[] = true
        GDChatBubble_NONEValue[] = AllBinary.newGDChatBubble("255;255;255", "")
    end
    GDChatBubble_NONEValue[]
end
function staticSet_NONE(::Type{GDChatBubble}, value)
    initializeJavaClass(GDChatBubble)
    GDChatBubble_NONESet[] = true
    GDChatBubble_NONEValue[] = value
end
const GDChatBubble_javaInit = JClassInit()
function initializeJavaClass(::Type{GDChatBubble})
    GDChatBubble_javaInit.state[] == 2 && return nothing
    jInitialize!(GDChatBubble_javaInit, GDChatBubble) do
        GDChatBubble_NONEValue[] = nothing
        GDChatBubble_NONESet[] = true
        GDChatBubble_NONEValue[] = AllBinary.newGDChatBubble("255;255;255", "")
    end
    nothing
end


function initFieldsGDChatBubble(this::GDChatBubble)
    
    
    this.message_pGDChatBubble = ""
    this.title_pGDChatBubble = ""
    this.lines_pGDChatBubble = jNewArray(Any, (0 % Int32), nothing)
    
    
    
    
    this.style_pGDChatBubble = AllBinary.newGDRichText()
    this.nameStyle_pGDChatBubble = AllBinary.newGDRichText()
    this.nameLayers_pGDChatBubble = jNewArray(Any, (0 % Int32), nothing)
    this.pixels_pGDChatBubble = jNewArray(Int32, (0 % Int32), Int32(0))
    this.heading_pGDChatBubble = jNewArray(Int32, (0 % Int32), Int32(0))
    nothing
end


function initGDChatBubble(this::GDChatBubble, background, tag)
        initFieldsGDChatBubble(this)
        this.background_pGDChatBubble = AllBinary.rgb(GDRichText, background)
        this.tag_pGDChatBubble = (Base.isempty(tag) ? this.background_pGDChatBubble : AllBinary.rgb(GDRichText, tag))
        nothing
end

function newGDChatBubble(background, tag)
    initializeJavaClass(GDChatBubble)
    this = GDChatBubble()
    initGDChatBubble(this, background, tag)
    this
end


function update(this::GDChatBubble, x, y, message, title)
        this.x_pGDChatBubble = x
        this.y_pGDChatBubble = y
        this.title_pGDChatBubble = title
        if !(this.message_pGDChatBubble == message)
            this.message_pGDChatBubble = message
            this.lines_pGDChatBubble = jSplit(message, "\n", -(1 % Int32))
        end
        nothing
end


function nameLayer(this::GDChatBubble, layer::jOverloadType(:GDGameLayer))
        if jArrayLength(this.nameLayers_pGDChatBubble) == (0 % Int32) || this.nameLayers_pGDChatBubble[(0 % Int32) + 1] !== layer
            this.nameLayers_pGDChatBubble = Any[layer]
        end
        nothing
end


function paint(this::GDChatBubble, graphics::jOverloadType(:Graphics), layer::jOverloadType(:GDGameLayer))
        this.style_pGDChatBubble.size = (jArrayLength(this.lines_pGDChatBubble) > (4 % Int32) ? (16 % Int32) : (20 % Int32))
        this.style_pGDChatBubble.color = (0 % Int32)
        local w::Int32 = Base.max((100 % Int32), jAdd(jField(layer.gdObject, Val(:width_pGDChatBubble), Val(:width))[], (48 % Int32)))
        local h::Int32 = Base.max((60 % Int32), jAdd(jField(layer.gdObject, Val(:height_pGDChatBubble), Val(:height))[], (36 % Int32)))
        local px::Int32 = this.x_pGDChatBubble - (32 % Int32)
        local py::Int32 = this.y_pGDChatBubble - (24 % Int32) - h
        if w != this.width_pGDChatBubble || h != this.height_pGDChatBubble
            this.width_pGDChatBubble = w
            this.height_pGDChatBubble = h
            this.pixels_pGDChatBubble = jNewArray(Int32, w * (h + (24 % Int32)), Int32(0))
            let
                local row::Int32 = (0 % Int32)
                while row < h + (24 % Int32)
                local radius::Int32 = Base.max((0 % Int32), jSub((10 % Int32), Base.min(row, h - (1 % Int32) - row)))
                local inset::Int32 = (row < h ? (10 % Int32) - (jToInt32(jMath_sqrt((100 % Int32) - radius * radius)) % Int32) : (0 % Int32))
                local start::Int32 = (row < h ? inset : (32 % Int32))
                local end_::Int32 = (row < h ? w - inset : (32 % Int32) + h + (24 % Int32) - row)
                let
                    local col::Int32 = start
                    while col < end_
                    this.pixels_pGDChatBubble[row * w + col + 1] = (0xff000000 % Int32) | this.background_pGDChatBubble
                        col += Int32(1)
                    end
                end
                    row += Int32(1)
                end
            end
        end
        AllBinary.drawRGB(graphics, this.pixels_pGDChatBubble, (0 % Int32), w, px, py, w, h + (24 % Int32), true)
        if !Base.isempty(this.title_pGDChatBubble)
            local labelWidth::Int32 = (15 % Int32) + jLength(this.title_pGDChatBubble) * (10 % Int32)
            if jArrayLength(this.heading_pGDChatBubble) != labelWidth * (24 % Int32)
                this.heading_pGDChatBubble = jNewArray(Int32, labelWidth * (24 % Int32), Int32(0))
                let
                    local i::Int32 = (0 % Int32)
                    while i < jArrayLength(this.heading_pGDChatBubble)
                    this.heading_pGDChatBubble[i + 1] = (0xff000000 % Int32) | this.tag_pGDChatBubble
                        i += Int32(1)
                    end
                end
            end
            AllBinary.drawRGB(graphics, this.heading_pGDChatBubble, (0 % Int32), labelWidth, px - (3 % Int32), py - (15 % Int32), labelWidth, (24 % Int32), true)
            if jArrayLength(this.nameLayers_pGDChatBubble) != (0 % Int32)
                this.nameStyle_pGDChatBubble.size = (15 % Int32)
                this.nameStyle_pGDChatBubble.color = (0xffffff % Int32)
                AllBinary.paint(this.nameStyle_pGDChatBubble, graphics, this.nameLayers_pGDChatBubble[(0 % Int32) + 1], px + (4 % Int32), py - (12 % Int32))
            end
        end
        if !AllBinary.paint(this.style_pGDChatBubble, graphics, layer, px + (24 % Int32), py + (18 % Int32))
            AllBinary.fallback(this, graphics)
        end
        nothing
end


function fallback(this::GDChatBubble, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        local row::Int32 = AllBinary.getHeight(font)
        local longest::Int32 = AllBinary.stringWidth(font, this.title_pGDChatBubble)
        for line in jIterable(this.lines_pGDChatBubble)
            longest = Base.max(longest, AllBinary.stringWidth(font, line))
        end
        local left::Int32 = this.x_pGDChatBubble - (32 % Int32)
        local top::Int32 = this.y_pGDChatBubble - (24 % Int32) - this.height_pGDChatBubble
        local previous::Int32 = AllBinary.getColor(graphics)
        AllBinary.setColor(graphics, this.background_pGDChatBubble)
        AllBinary.fillRoundRect(graphics, left, top, longest + (48 % Int32), row * jArrayLength(this.lines_pGDChatBubble) + (36 % Int32), (20 % Int32), (20 % Int32))
        let
            local index::Int32 = (0 % Int32)
            while index < (25 % Int32)
            AllBinary.drawLine(graphics, this.x_pGDChatBubble, this.y_pGDChatBubble - index, this.x_pGDChatBubble + index, this.y_pGDChatBubble - index)
                index += Int32(1)
            end
        end
        AllBinary.setColor(graphics, (0 % Int32))
        let
            index = (0 % Int32)
            while index < jArrayLength(this.lines_pGDChatBubble)
            AllBinary.drawString(graphics, this.lines_pGDChatBubble[index + 1], left + (24 % Int32), top + (18 % Int32) + index * row, staticGet_LEFT(Graphics) | staticGet_TOP(Graphics))
                index += Int32(1)
            end
        end
        if !Base.isempty(this.title_pGDChatBubble)
            AllBinary.setColor(graphics, this.tag_pGDChatBubble)
            AllBinary.fillRoundRect(graphics, left - (3 % Int32), top - jDivide(row, (2 % Int32)), jAdd(AllBinary.stringWidth(font, this.title_pGDChatBubble), (16 % Int32)), row + (6 % Int32), (10 % Int32), (10 % Int32))
            AllBinary.setColor(graphics, (0xffffff % Int32))
            AllBinary.drawString(graphics, this.title_pGDChatBubble, left + (4 % Int32), top - jDivide(row, (2 % Int32)) + (3 % Int32), staticGet_LEFT(Graphics) | staticGet_TOP(Graphics))
        end
        AllBinary.setColor(graphics, previous)
        nothing
end

