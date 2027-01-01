# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.canvas.GDProjectEditor

# Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
mutable struct GDRenderView <: JObject
    layers_pGDRenderView::Any
    left::Int32
    top::Int32
    width_pGDRenderView::Int32
    height_pGDRenderView::Int32
    excluded_pGDRenderView::Any
    projectPart_pGDRenderView::Any
    GDRenderView() = new(nothing, Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing)
end

const GDRenderView_EMPTYValue = Ref{Any}(nothing)
const GDRenderView_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDRenderView})
    initializeJavaClass(GDRenderView)
    if !GDRenderView_EMPTYSet[]
        GDRenderView_EMPTYSet[] = true
        GDRenderView_EMPTYValue[] = AllBinary.newGDRenderView()
    end
    GDRenderView_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDRenderView}, value)
    initializeJavaClass(GDRenderView)
    GDRenderView_EMPTYSet[] = true
    GDRenderView_EMPTYValue[] = value
end
const GDRenderView_javaInit = JClassInit()
function initializeJavaClass(::Type{GDRenderView})
    GDRenderView_javaInit.state[] == 2 && return nothing
    jInitialize!(GDRenderView_javaInit, GDRenderView) do
        GDRenderView_EMPTYValue[] = nothing
        GDRenderView_EMPTYSet[] = true
        GDRenderView_EMPTYValue[] = AllBinary.newGDRenderView()
    end
    nothing
end


function initFieldsGDRenderView(this::GDRenderView)
    this.layers_pGDRenderView = AllBinary.getNullInstance(AllBinaryGameLayerManager)
    
    
    
    
    this.excluded_pGDRenderView = ""
    this.projectPart_pGDRenderView = ""
    nothing
end

function initGDRenderView(this::GDRenderView)
    initFieldsGDRenderView(this)
end

function newGDRenderView()
    initializeJavaClass(GDRenderView)
    this = GDRenderView()
    initGDRenderView(this)
    this
end


function showProject(this::GDRenderView, part, width, height)
        this.width_pGDRenderView = width
        this.height_pGDRenderView = height
        this.projectPart_pGDRenderView = part
        nothing
end


function capture(this::GDRenderView, layers::jOverloadType(:AllBinaryGameLayerManager), left, top, width, height, excluded)
        this.layers_pGDRenderView = layers
        this.left = left
        this.top = top
        this.width_pGDRenderView = width
        this.height_pGDRenderView = height
        this.excluded_pGDRenderView = excluded
        nothing
end


function paint(this::GDRenderView, graphics::jOverloadType(:Graphics), x, y, width, height)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        if jLength(this.projectPart_pGDRenderView) > (0 % Int32)
            local color::Int32 = AllBinary.getColor(graphics)
            AllBinary.paintPart(AllBinary.getInstance(GDProjectEditor), graphics, this.projectPart_pGDRenderView, x, y, this.width_pGDRenderView, this.height_pGDRenderView)
            AllBinary.setColor(graphics, color)
            return true
        end
        if this.width_pGDRenderView <= (0 % Int32) || this.height_pGDRenderView <= (0 % Int32) || width <= (0 % Int32) || height <= (0 % Int32)
            return false
        end
        local clipX::Int32 = AllBinary.getClipX(graphics)
        local clipY::Int32 = AllBinary.getClipY(graphics)
        local clipW::Int32 = AllBinary.getClipWidth(graphics)
        local clipH::Int32 = AllBinary.getClipHeight(graphics)
        if x >= clipX + clipW || y >= clipY + clipH || x + width <= clipX || y + height <= clipY
            return true
        end
        local projection = AllBinary.getInstance(GDCameraProjection)
        local saved::Int32 = AllBinary.clipViewport(projection, graphics, x, y, width, height)
        local mapped::Bool = false
        try
            mapped = AllBinary.viewport(projection, graphics, x, y, jDivide(Float32(width), Float32(this.width_pGDRenderView)), jDivide(Float32(height), Float32(this.height_pGDRenderView)))
            if !mapped
                return false
            end
            let
                local i::Int32 = jSub(AllBinary.getSize(this.layers_pGDRenderView), (1 % Int32))
                while i >= (0 % Int32)
                if !(Base.isa(AllBinary.getLayerAt(this.layers_pGDRenderView, i), GDGameLayer))
                    @goto jNext1
                end
                local item = (AllBinary.getLayerAt(this.layers_pGDRenderView, i))
                if !AllBinary.isVisible(item) || AllBinary.isDestroyed(item) || item.renderView != staticGet_EMPTY(GDRenderView) || (this.excluded_pGDRenderView == item.gdObject.name)
                    @goto jNext1
                end
                AllBinary.paintView(item, graphics, this.left, this.top, true)
                    @label jNext1
                    i -= Int32(1)
                end
            end
        finally
            if mapped
                AllBinary.transform(projection, graphics, 1.0)
            end
            AllBinary.restoreViewport(projection, graphics, saved, clipX, clipY, clipW, clipH)
        end
        return true
end

