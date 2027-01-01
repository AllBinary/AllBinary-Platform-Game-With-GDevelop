# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image

# A vertical ScrollableText surface with a fixed track and a draggable thumb. 
mutable struct GDScrollView <: JObject
    width_pGDScrollView::Int32
    height_pGDScrollView::Int32
    track_pGDScrollView::Int32
    thumb_pGDScrollView::Int32
    stride_pGDScrollView::Int32
    limit_pGDScrollView::Int32
    pixels_pGDScrollView::Any
    view_pGDScrollView::Any
    pointer_pGDScrollView::Int32
    start_pGDScrollView::Int32
    initial_pGDScrollView::Int32
    thumbDrag_pGDScrollView::Bool
    page_pGDScrollView::Bool
    offset_pGDScrollView::Int32
    GDScrollView() = new(Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing, Int32(0), Int32(0), Int32(0), false, false, Int32(0))
end

const GDScrollView_EMPTYValue = Ref{Any}(nothing)
const GDScrollView_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDScrollView})
    initializeJavaClass(GDScrollView)
    if !GDScrollView_EMPTYSet[]
        GDScrollView_EMPTYSet[] = true
        GDScrollView_EMPTYValue[] = AllBinary.newGDScrollView()
    end
    GDScrollView_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDScrollView}, value)
    initializeJavaClass(GDScrollView)
    GDScrollView_EMPTYSet[] = true
    GDScrollView_EMPTYValue[] = value
end
const GDScrollView_javaInit = JClassInit()
function initializeJavaClass(::Type{GDScrollView})
    GDScrollView_javaInit.state[] == 2 && return nothing
    jInitialize!(GDScrollView_javaInit, GDScrollView) do
        GDScrollView_EMPTYValue[] = nothing
        GDScrollView_EMPTYSet[] = true
        GDScrollView_EMPTYValue[] = AllBinary.newGDScrollView()
    end
    nothing
end


function initFieldsGDScrollView(this::GDScrollView)
    
    
    
    
    
    
    this.pixels_pGDScrollView = jNewArray(Int32, (0 % Int32), Int32(0))
    this.view_pGDScrollView = jNewArray(Int32, (0 % Int32), Int32(0))
    this.pointer_pGDScrollView = -(1 % Int32)
    
    
    
    
    
    nothing
end


function initGDScrollView(this::GDScrollView)
        initFieldsGDScrollView(this)
        nothing
        nothing
end

function newGDScrollView()
    initializeJavaClass(GDScrollView)
    this = GDScrollView()
    initGDScrollView(this)
    this
end


function initGDScrollView(this::GDScrollView, asset, width, height, track, thumb)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        track = jAs(Int32, track)
        initFieldsGDScrollView(this)
        local atlas = AllBinary.load(GDWorldImage, asset)
        this.width_pGDScrollView = width
        this.height_pGDScrollView = height
        this.track_pGDScrollView = track
        this.thumb_pGDScrollView = thumb
        this.stride_pGDScrollView = AllBinary.getWidth(atlas)
        this.limit_pGDScrollView = jSub(AllBinary.getHeight(atlas), height)
        if this.limit_pGDScrollView < (0 % Int32) || this.stride_pGDScrollView < width + track || thumb > height
            throw(jNewException("IllegalArgumentException", asset))
        end
        this.pixels_pGDScrollView = jNewArray(Int32, jMul(this.stride_pGDScrollView, AllBinary.getHeight(atlas)), Int32(0))
        this.view_pGDScrollView = jNewArray(Int32, width * height, Int32(0))
        AllBinary.getRGB(atlas, this.pixels_pGDScrollView, (0 % Int32), this.stride_pGDScrollView, (0 % Int32), (0 % Int32), this.stride_pGDScrollView, AllBinary.getHeight(atlas))
        nothing
end

function newGDScrollView(asset, width, height, track, thumb)
    initializeJavaClass(GDScrollView)
    this = GDScrollView()
    initGDScrollView(this, asset, width, height, track, thumb)
    this
end


function position(this::GDScrollView)
        return this.offset_pGDScrollView
end


function range(this::GDScrollView)
        return this.limit_pGDScrollView
end


function thumbY(this::GDScrollView, position)
        position = jAs(Int32, position)
        return jAs(Int32, (this.limit_pGDScrollView == (0 % Int32) ? (0 % Int32) : jMath_round(jDivide(Float32(position) * Float32((this.height_pGDScrollView - this.thumb_pGDScrollView)), Float32(this.limit_pGDScrollView)))))
end


function drag(this::GDScrollView, id, x, y, currentY, released)
        currentY = jAs(Int32, currentY)
        if this.limit_pGDScrollView == (0 % Int32) || x < (0 % Int32) || y < (0 % Int32) || x >= this.width_pGDScrollView || y >= this.height_pGDScrollView
            return
        end
        if this.pointer_pGDScrollView == -(1 % Int32)
            this.pointer_pGDScrollView = id
            this.initial_pGDScrollView = this.offset_pGDScrollView
            this.start_pGDScrollView = y
            this.thumbDrag_pGDScrollView = this.track_pGDScrollView > (0 % Int32) && x >= this.width_pGDScrollView - this.track_pGDScrollView
            local top::Int32 = AllBinary.thumbY(this, this.offset_pGDScrollView)
            this.page_pGDScrollView = this.thumbDrag_pGDScrollView && (y < top || y >= top + this.thumb_pGDScrollView)
        end
        if this.pointer_pGDScrollView != id
            return
        end
        if this.page_pGDScrollView
            if released
                this.offset_pGDScrollView = (currentY < AllBinary.thumbY(this, this.initial_pGDScrollView) ? (0 % Int32) : this.limit_pGDScrollView)
            end
        else
            local delta::Int32 = currentY - this.start_pGDScrollView
            local change::Int32 = (this.thumbDrag_pGDScrollView ? jMath_round(jDivide(Float32(delta) * Float32(this.limit_pGDScrollView), Base.max((1 % Int32), this.height_pGDScrollView - this.thumb_pGDScrollView))) : -delta)
            this.offset_pGDScrollView = Base.max((0 % Int32), Base.min(this.limit_pGDScrollView, this.initial_pGDScrollView + change))
        end
        if released
            this.pointer_pGDScrollView = -(1 % Int32)
        end
        nothing
end


function end_(this::GDScrollView)
        this.pointer_pGDScrollView = -(1 % Int32)
        nothing
end


function paint(this::GDScrollView, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local position::Int32 = this.offset_pGDScrollView
        local top::Int32 = AllBinary.thumbY(this, position)
        local textWidth::Int32 = this.width_pGDScrollView - this.track_pGDScrollView
        let
            local row::Int32 = (0 % Int32)
            while row < this.height_pGDScrollView
            local dest::Int32 = row * this.width_pGDScrollView
            jArraycopy(this.pixels_pGDScrollView, (position + row) * this.stride_pGDScrollView, this.view_pGDScrollView, dest, textWidth)
            if this.track_pGDScrollView == (0 % Int32)
                @goto jNext1
            end
            jArraycopy(this.pixels_pGDScrollView, row * this.stride_pGDScrollView + textWidth, this.view_pGDScrollView, dest + textWidth, this.track_pGDScrollView)
            if row >= top && row < top + this.thumb_pGDScrollView
                local start::Int32 = (row - top) * this.stride_pGDScrollView + this.width_pGDScrollView
                let
                    local col::Int32 = (0 % Int32)
                    while col < this.track_pGDScrollView
                    local color::Int32 = this.pixels_pGDScrollView[start + col + 1]
                    if (color >>> (24 % Int32)) > (127 % Int32)
                        this.view_pGDScrollView[dest + textWidth + col + 1] = color
                    end
                        col += Int32(1)
                    end
                end
            end
                @label jNext1
                row += Int32(1)
            end
        end
        AllBinary.drawRGB(graphics, this.view_pGDScrollView, (0 % Int32), this.width_pGDScrollView, x, y, this.width_pGDScrollView, this.height_pGDScrollView, true)
        nothing
end

