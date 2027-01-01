# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import java.util.HashMap
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image

# Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
mutable struct GDBitmapText <: JObject
    glyphs_pGDBitmapText::Any
    lineHeight_pGDBitmapText::Int32
    wrap_pGDBitmapText::Int32
    atlasWidth_pGDBitmapText::Int32
    scale_pGDBitmapText::Float64
    atlas_pGDBitmapText::Any
    pixels_pGDBitmapText::Any
    mask_pGDBitmapText::Any
    width_pGDBitmapText::Int32
    height_pGDBitmapText::Int32
    tint_pGDBitmapText::Int32
    text_pGDBitmapText::Any
    recolor_pGDBitmapText::Bool
    outlined_pGDBitmapText::Any
    buttonThickness_pGDBitmapText::Int32
    buttonColor_pGDBitmapText::Int32
    buttonPixels_pGDBitmapText::Any
    GDBitmapText() = new(nothing, Int32(0), Int32(0), Int32(0), 0.0, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), nothing, false, nothing, Int32(0), Int32(0), nothing)
end

const GDBitmapText_EMPTYValue = Ref{Any}(nothing)
const GDBitmapText_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDBitmapText})
    initializeJavaClass(GDBitmapText)
    if !GDBitmapText_EMPTYSet[]
        GDBitmapText_EMPTYSet[] = true
        GDBitmapText_EMPTYValue[] = AllBinary.newGDBitmapText()
    end
    GDBitmapText_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDBitmapText}, value)
    initializeJavaClass(GDBitmapText)
    GDBitmapText_EMPTYSet[] = true
    GDBitmapText_EMPTYValue[] = value
end
const GDBitmapText_javaInit = JClassInit()
function initializeJavaClass(::Type{GDBitmapText})
    GDBitmapText_javaInit.state[] == 2 && return nothing
    jInitialize!(GDBitmapText_javaInit, GDBitmapText) do
        GDBitmapText_EMPTYValue[] = nothing
        GDBitmapText_EMPTYSet[] = true
        GDBitmapText_EMPTYValue[] = AllBinary.newGDBitmapText()
    end
    nothing
end


function initFieldsGDBitmapText(this::GDBitmapText)
    this.glyphs_pGDBitmapText = AllBinary.newHashMap()
    
    
    
    
    this.atlas_pGDBitmapText = jNewArray(Int32, (0 % Int32), Int32(0))
    this.pixels_pGDBitmapText = jNewArray(Int32, (0 % Int32), Int32(0))
    this.mask_pGDBitmapText = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    
    this.text_pGDBitmapText = ""
    this.recolor_pGDBitmapText = true
    this.outlined_pGDBitmapText = ""
    
    
    this.buttonPixels_pGDBitmapText = jNewArray(Int32, (0 % Int32), Int32(0))
    nothing
end


function buttonOutline(this::GDBitmapText, thickness, color)
        if this == staticGet_EMPTY(GDBitmapText)
            return
        end
        local edge::Int32 = (thickness > (0 % Int32) && !Base.isempty(color) ? AllBinary.rgb(GDRichText, color) : (0 % Int32))
        if this.buttonThickness_pGDBitmapText == thickness && this.buttonColor_pGDBitmapText == edge
            return
        end
        this.buttonThickness_pGDBitmapText = thickness
        this.buttonColor_pGDBitmapText = edge
        this.recolor_pGDBitmapText = true
        nothing
end


function initGDBitmapText(this::GDBitmapText)
        initFieldsGDBitmapText(this)
        nothing
        nothing
end

function newGDBitmapText()
    initializeJavaClass(GDBitmapText)
    this = GDBitmapText()
    initGDBitmapText(this)
    this
end


function initGDBitmapText(this::GDBitmapText, asset, metrics, scale, wrap, tint, initial)
        scale = jAs(Float64, scale)
        initFieldsGDBitmapText(this)
        local image = AllBinary.load(GDWorldImage, asset)
        this.atlasWidth_pGDBitmapText = AllBinary.getWidth(image)
        this.atlas_pGDBitmapText = jNewArray(Int32, jMul(this.atlasWidth_pGDBitmapText, AllBinary.getHeight(image)), Int32(0))
        AllBinary.getRGB(image, this.atlas_pGDBitmapText, (0 % Int32), this.atlasWidth_pGDBitmapText, (0 % Int32), (0 % Int32), this.atlasWidth_pGDBitmapText, AllBinary.getHeight(image))
        this.scale_pGDBitmapText = scale
        this.wrap_pGDBitmapText = wrap
        this.tint_pGDBitmapText = tint
        local fields = jSplit(metrics, ",")
        this.lineHeight_pGDBitmapText = jParseInteger(Int32, fields[(0 % Int32) + 1])
        let
            local i::Int32 = (1 % Int32)
            while i + (7 % Int32) < jArrayLength(fields)
            local glyph = jArrayLocal(Int32, jNewArray(Int32, (7 % Int32), Int32(0)))
            let
                local k::Int32 = (0 % Int32)
                while k < (7 % Int32)
                glyph[k + 1] = jParseInteger(Int32, fields[i + k + (1 % Int32) + 1])
                    k += Int32(1)
                end
            end
            AllBinary.put(this.glyphs_pGDBitmapText, jParseInteger(Int32, fields[i + 1]), glyph)
                i += (8 % Int32)
            end
        end
        local value = AllBinary.newStringBuilder()
        if !Base.isempty(initial)
            for code in jIterable(jSplit(initial, ","))
                AllBinary.append(value, jNarrow(UInt16, jParseInteger(Int32, code)))
            end
        end
        AllBinary.setText(this, AllBinary.toString(value))
        nothing
end

function newGDBitmapText(asset, metrics, scale, wrap, tint, initial)
    initializeJavaClass(GDBitmapText)
    this = GDBitmapText()
    initGDBitmapText(this, asset, metrics, scale, wrap, tint, initial)
    this
end


function text(this::GDBitmapText)
        return this.text_pGDBitmapText
end


function tint(this::GDBitmapText)
        return this.tint_pGDBitmapText
end


function width(this::GDBitmapText)
        return this.width_pGDBitmapText
end


function height(this::GDBitmapText)
        return this.height_pGDBitmapText
end


function setTint(this::GDBitmapText, color)
        if this != staticGet_EMPTY(GDBitmapText) && this.tint_pGDBitmapText != color
            this.tint_pGDBitmapText = color
            this.recolor_pGDBitmapText = true
        end
        nothing
end


function wordWidth(this::GDBitmapText, start)
        local length::Int32 = (0 % Int32)
        let
            local i::Int32 = start
            while i < jLength(this.text_pGDBitmapText) && !AllBinary.isWhitespace(Character, jCharAt(this.text_pGDBitmapText, i))
            local glyph = jArrayLocal(Int32, AllBinary.get(this.glyphs_pGDBitmapText, jNarrow(Int32, jCharAt(this.text_pGDBitmapText, i))))
            if glyph !== nothing
                length += glyph[(6 % Int32) + 1]
            end
                i += Int32(1)
            end
        end
        return length
end


function colorGlyphs(this::GDBitmapText, symbols, rgb)
        rgb = jAs(Int32, rgb)
        this.outlined_pGDBitmapText = ((rgb & (0xffffff % Int32)) == (0xffffff % Int32) ? symbols : "")
        let
            local i::Int32 = (0 % Int32)
            while i < jLength(symbols)
            local glyph = jArrayLocal(Int32, AllBinary.get(this.glyphs_pGDBitmapText, jNarrow(Int32, jCharAt(symbols, i))))
            if glyph === nothing
                @goto jNext5
            end
            let
                local y::Int32 = (0 % Int32)
                while y < glyph[(3 % Int32) + 1]
                local start::Int32 = (glyph[(1 % Int32) + 1] + y) * this.atlasWidth_pGDBitmapText + glyph[(0 % Int32) + 1]
                let
                    local x::Int32 = (0 % Int32)
                    while x < glyph[(2 % Int32) + 1]
                    this.atlas_pGDBitmapText[start + x + 1] = (this.atlas_pGDBitmapText[start + x + 1] & (0xff000000 % Int32)) | (rgb & (0xffffff % Int32))
                        x += Int32(1)
                    end
                end
                    y += Int32(1)
                end
            end
                @label jNext5
                i += Int32(1)
            end
        end
        nothing
end


function setText(this::GDBitmapText, value)
        if this == staticGet_EMPTY(GDBitmapText) || (this.text_pGDBitmapText == value)
            return
        end
        this.text_pGDBitmapText = value
        local maxWidth::Int32 = (0 % Int32)
        let
            local pass::Int32 = (0 % Int32)
            while pass < (2 % Int32)
            local x::Int32 = (0 % Int32)
            local y::Int32 = (0 % Int32)
            let
                local i::Int32 = (0 % Int32)
                while i < jLength(value)
                local letter::UInt16 = jCharAt(value, i)
                if letter == UInt16('\n')
                    x = (0 % Int32)
                    y += this.lineHeight_pGDBitmapText
                    @goto jNext9
                end
                local glyph = jArrayLocal(Int32, AllBinary.get(this.glyphs_pGDBitmapText, jNarrow(Int32, letter)))
                if glyph === nothing
                    @goto jNext9
                end
                if this.wrap_pGDBitmapText > (0 % Int32) && x > (0 % Int32) && i > (0 % Int32) && AllBinary.isWhitespace(Character, jCharAt(value, i - (1 % Int32))) && Float64((x + AllBinary.wordWidth(this, i))) * this.scale_pGDBitmapText > Float64(this.wrap_pGDBitmapText)
                    x = (0 % Int32)
                    y += this.lineHeight_pGDBitmapText
                end
                if pass == (1 % Int32)
                    if jIndexOf(this.outlined_pGDBitmapText, letter) >= (0 % Int32)
                        AllBinary.outline(this, glyph, x + glyph[(4 % Int32) + 1], y + glyph[(5 % Int32) + 1])
                    end
                    AllBinary.drawGlyph(this, glyph, x + glyph[(4 % Int32) + 1], y + glyph[(5 % Int32) + 1])
                end
                maxWidth = Base.max(maxWidth, x + glyph[(4 % Int32) + 1] + glyph[(2 % Int32) + 1])
                x += glyph[(6 % Int32) + 1]
                    @label jNext9
                    i += Int32(1)
                end
            end
            if pass == (0 % Int32)
                this.width_pGDBitmapText = Base.max((1 % Int32), (jToInt32(jMath_ceil(Float64(maxWidth) * this.scale_pGDBitmapText)) % Int32))
                this.height_pGDBitmapText = Base.max((1 % Int32), (jToInt32(jMath_ceil(Float64((y + this.lineHeight_pGDBitmapText)) * this.scale_pGDBitmapText)) % Int32))
                this.mask_pGDBitmapText = jNewArray(Int32, this.width_pGDBitmapText * this.height_pGDBitmapText, Int32(0))
                this.pixels_pGDBitmapText = jNewArray(Int32, jArrayLength(this.mask_pGDBitmapText), Int32(0))
            end
                pass += Int32(1)
            end
        end
        this.recolor_pGDBitmapText = true
        nothing
end


function drawGlyph(this::GDBitmapText, glyph, dx, dy)
        dx = jAs(Int32, dx)
        dy = jAs(Int32, dy)
        local left::Int32 = jNarrow(Int32, jMath_round(Float64(dx) * this.scale_pGDBitmapText))
        local top::Int32 = jNarrow(Int32, jMath_round(Float64(dy) * this.scale_pGDBitmapText))
        let
            local y::Int32 = (0 % Int32)
            while Float64(y) < Float64(glyph[(3 % Int32) + 1]) * this.scale_pGDBitmapText && top + y < this.height_pGDBitmapText
            if top + y < (0 % Int32)
                @goto jNext10
            end
            let
                local x::Int32 = (0 % Int32)
                while Float64(x) < Float64(glyph[(2 % Int32) + 1]) * this.scale_pGDBitmapText && left + x < this.width_pGDBitmapText
                if left + x < (0 % Int32)
                    @goto jNext11
                end
                local pixel::Int32 = this.atlas_pGDBitmapText[(glyph[(1 % Int32) + 1] + (jToInt32((jDivide(Float64(y), this.scale_pGDBitmapText))) % Int32)) * this.atlasWidth_pGDBitmapText + glyph[(0 % Int32) + 1] + (jToInt32((jDivide(Float64(x), this.scale_pGDBitmapText))) % Int32) + 1]
                if (pixel >>> (24 % Int32)) != (0 % Int32)
                    this.mask_pGDBitmapText[(top + y) * this.width_pGDBitmapText + left + x + 1] = pixel
                end
                    @label jNext11
                    x += Int32(1)
                end
            end
                @label jNext10
                y += Int32(1)
            end
        end
        nothing
end


function outline(this::GDBitmapText, glyph, dx, dy)
        dx = jAs(Int32, dx)
        dy = jAs(Int32, dy)
        local left::Int32 = (jToInt32((Float64(dx) * this.scale_pGDBitmapText)) % Int32)
        local top::Int32 = (jToInt32((Float64(dy) * this.scale_pGDBitmapText)) % Int32)
        let
            local y::Int32 = (0 % Int32)
            while Float64(y) < Float64(glyph[(3 % Int32) + 1]) * this.scale_pGDBitmapText
            let
                local x::Int32 = (0 % Int32)
                while Float64(x) < Float64(glyph[(2 % Int32) + 1]) * this.scale_pGDBitmapText
                local pixel::Int32 = this.atlas_pGDBitmapText[(glyph[(1 % Int32) + 1] + (jToInt32((jDivide(Float64(y), this.scale_pGDBitmapText))) % Int32)) * this.atlasWidth_pGDBitmapText + glyph[(0 % Int32) + 1] + (jToInt32((jDivide(Float64(x), this.scale_pGDBitmapText))) % Int32) + 1]
                if (pixel >>> (24 % Int32)) < (128 % Int32)
                    @goto jNext13
                end
                let
                    local row::Int32 = Base.max((0 % Int32), top + y - (1 % Int32))
                    while row <= Base.min(this.height_pGDBitmapText - (1 % Int32), top + y + (1 % Int32))
                    let
                        local col::Int32 = Base.max((0 % Int32), left + x - (1 % Int32))
                        while col <= Base.min(this.width_pGDBitmapText - (1 % Int32), left + x + (1 % Int32))
                        local index::Int32 = row * this.width_pGDBitmapText + col
                        if this.mask_pGDBitmapText[index + 1] == (0 % Int32)
                            this.mask_pGDBitmapText[index + 1] = (0xff202020 % Int32)
                        end
                            col += Int32(1)
                        end
                    end
                        row += Int32(1)
                    end
                end
                    @label jNext13
                    x += Int32(1)
                end
            end
                y += Int32(1)
            end
        end
        nothing
end


function paint(this::GDBitmapText, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if jArrayLength(this.pixels_pGDBitmapText) == (0 % Int32)
            return
        end
        if this.recolor_pGDBitmapText
            if this.buttonThickness_pGDBitmapText > (0 % Int32) && jArrayLength(this.buttonPixels_pGDBitmapText) != jArrayLength(this.mask_pGDBitmapText)
                this.buttonPixels_pGDBitmapText = jNewArray(Int32, jArrayLength(this.mask_pGDBitmapText), Int32(0))
            end
            let
                local i::Int32 = (0 % Int32)
                while i < jArrayLength(this.mask_pGDBitmapText)
                local pixel::Int32 = this.mask_pGDBitmapText[i + 1]
                if this.buttonThickness_pGDBitmapText > (0 % Int32)
                    this.buttonPixels_pGDBitmapText[i + 1] = (pixel & (0xff000000 % Int32)) | (this.buttonColor_pGDBitmapText & (0xffffff % Int32))
                end
                local red::Int32 = jDivide(((pixel >>> (16 % Int32)) & (255 % Int32)) * ((this.tint_pGDBitmapText >>> (16 % Int32)) & (255 % Int32)), (255 % Int32))
                local green::Int32 = jDivide(((pixel >>> (8 % Int32)) & (255 % Int32)) * ((this.tint_pGDBitmapText >>> (8 % Int32)) & (255 % Int32)), (255 % Int32))
                local blue::Int32 = jDivide((pixel & (255 % Int32)) * (this.tint_pGDBitmapText & (255 % Int32)), (255 % Int32))
                this.pixels_pGDBitmapText[i + 1] = (pixel & (0xff000000 % Int32)) | (red << (16 % Int32)) | (green << (8 % Int32)) | blue
                    i += Int32(1)
                end
            end
            this.recolor_pGDBitmapText = false
        end
        if this.buttonThickness_pGDBitmapText > (0 % Int32)
            let
                local step::Int32 = (0 % Int32)
                while step < (16 % Int32)
                local dx::Int32 = jNarrow(Int32, jMath_round(Float64(this.buttonThickness_pGDBitmapText) * jMath_cos(jDivide(Float64(step) * staticGet_PI(Math), 8.0))))
                local dy::Int32 = jNarrow(Int32, jMath_round(Float64(this.buttonThickness_pGDBitmapText) * jMath_sin(jDivide(Float64(step) * staticGet_PI(Math), 8.0))))
                AllBinary.drawRGB(graphics, this.buttonPixels_pGDBitmapText, (0 % Int32), this.width_pGDBitmapText, x + dx, y + dy, this.width_pGDBitmapText, this.height_pGDBitmapText, true)
                    step += Int32(1)
                end
            end
        end
        AllBinary.drawRGB(graphics, this.pixels_pGDBitmapText, (0 % Int32), this.width_pGDBitmapText, x, y, this.width_pGDBitmapText, this.height_pGDBitmapText, true)
        nothing
end

