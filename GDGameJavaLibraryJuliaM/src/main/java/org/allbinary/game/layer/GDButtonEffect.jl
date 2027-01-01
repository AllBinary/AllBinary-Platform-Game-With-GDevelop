# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image

# State transitions for built-in sprite button effects with a single idle frame. 
mutable struct GDButtonEffect <: JObject
    mode_pGDButtonEffect::Any
    state_pGDButtonEffect::Any
    target_pGDButtonEffect::Any
    easing_pGDButtonEffect::Any
    start_pGDButtonEffect::Int64
    duration_pGDButtonEffect::Int64
    from_pGDButtonEffect::Float64
    to_pGDButtonEffect::Float64
    value_pGDButtonEffect::Float64
    color_pGDButtonEffect::Int32
    fromColor_pGDButtonEffect::Int32
    toColor_pGDButtonEffect::Int32
    source_pGDButtonEffect::Any
    output_pGDButtonEffect::Any
    width_pGDButtonEffect::Int32
    height_pGDButtonEffect::Int32
    drawWidth_pGDButtonEffect::Int32
    drawHeight_pGDButtonEffect::Int32
    thickness_pGDButtonEffect::Int32
    edge_pGDButtonEffect::Int32
    outlined_pGDButtonEffect::Bool
    outline_pGDButtonEffect::Any
    GDButtonEffect() = new(nothing, nothing, nothing, nothing, Int64(0), Int64(0), 0.0, 0.0, 0.0, Int32(0), Int32(0), Int32(0), nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), false, nothing)
end

const GDButtonEffect_EMPTYValue = Ref{Any}(nothing)
const GDButtonEffect_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDButtonEffect})
    initializeJavaClass(GDButtonEffect)
    if !GDButtonEffect_EMPTYSet[]
        GDButtonEffect_EMPTYSet[] = true
        GDButtonEffect_EMPTYValue[] = AllBinary.newGDButtonEffect()
    end
    GDButtonEffect_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDButtonEffect}, value)
    initializeJavaClass(GDButtonEffect)
    GDButtonEffect_EMPTYSet[] = true
    GDButtonEffect_EMPTYValue[] = value
end
const GDButtonEffect_javaInit = JClassInit()
function initializeJavaClass(::Type{GDButtonEffect})
    GDButtonEffect_javaInit.state[] == 2 && return nothing
    jInitialize!(GDButtonEffect_javaInit, GDButtonEffect) do
        GDButtonEffect_EMPTYValue[] = nothing
        GDButtonEffect_EMPTYSet[] = true
        GDButtonEffect_EMPTYValue[] = AllBinary.newGDButtonEffect()
    end
    nothing
end


function initFieldsGDButtonEffect(this::GDButtonEffect)
    this.mode_pGDButtonEffect = ""
    this.state_pGDButtonEffect = ""
    this.target_pGDButtonEffect = ""
    this.easing_pGDButtonEffect = ""
    
    
    
    
    
    this.color_pGDButtonEffect = (0xffffff % Int32)
    
    
    this.source_pGDButtonEffect = jNewArray(Int32, (0 % Int32), Int32(0))
    this.output_pGDButtonEffect = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    
    
    
    
    
    this.outline_pGDButtonEffect = jNewArray(Int32, (0 % Int32), Int32(0))
    nothing
end


function initGDButtonEffect(this::GDButtonEffect)
        initFieldsGDButtonEffect(this)
        nothing
        nothing
end

function newGDButtonEffect()
    initializeJavaClass(GDButtonEffect)
    this = GDButtonEffect()
    initGDButtonEffect(this)
    this
end


function initGDButtonEffect(this::GDButtonEffect, mode, asset, thickness, outline)
        initFieldsGDButtonEffect(this)
        this.mode_pGDButtonEffect = mode
        this.thickness_pGDButtonEffect = thickness
        if !Base.isempty(outline)
            this.edge_pGDButtonEffect = AllBinary.rgb(GDRichText, outline)
        end
        if jEndsWith(mode, "ButtonAnimationName") || jEndsWith(mode, "ButtonAngleTween")
            return
        end
        local image = AllBinary.load(GDWorldImage, asset)
        this.width_pGDButtonEffect = AllBinary.getWidth(image)
        this.height_pGDButtonEffect = AllBinary.getHeight(image)
        this.source_pGDButtonEffect = jNewArray(Int32, this.width_pGDButtonEffect * this.height_pGDButtonEffect, Int32(0))
        AllBinary.getRGB(image, this.source_pGDButtonEffect, (0 % Int32), this.width_pGDButtonEffect, (0 % Int32), (0 % Int32), this.width_pGDButtonEffect, this.height_pGDButtonEffect)
        nothing
end

function newGDButtonEffect(mode, asset, thickness, outline)
    initializeJavaClass(GDButtonEffect)
    this = GDButtonEffect()
    initGDButtonEffect(this, mode, asset, thickness, outline)
    this
end


function target(this::GDButtonEffect)
        return this.target_pGDButtonEffect
end


function value(this::GDButtonEffect)
        return this.value_pGDButtonEffect
end


function color(this::GDButtonEffect)
        return this.color_pGDButtonEffect
end


function ease(this::GDButtonEffect, t)
        t = jAs(Float64, t)
        if ("easeOutQuad" == this.easing_pGDButtonEffect)
            return t * (2.0 - t)
        end
        if ("easeInOutQuad" == this.easing_pGDButtonEffect)
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t))
        end
        if ("easeOutBounce" == this.easing_pGDButtonEffect)
            if t < jDivide(1.0, 2.75)
                return 7.5625 * t * t
            end
            local shift::Float64 = (t < jDivide(2.0, 2.75) ? 1.5 : (t < jDivide(2.5, 2.75) ? 2.25 : 2.625))
            local bump::Float64 = t - jDivide(shift, 2.75)
            return 7.5625 * bump * bump + ((shift == 1.5 ? 0.75 : (shift == 2.25 ? 0.9375 : 0.984375)))
        end
        return t
end


function update(this::GDButtonEffect, layer::jOverloadType(:GDGameLayer), next, requested, now, easing, millis)
        now = jAs(Int64, now)
        millis = jAs(Int64, millis)
        local changed::Bool = !(next == this.state_pGDButtonEffect)
        if changed
            this.duration_pGDButtonEffect = (Base.isempty(this.state_pGDButtonEffect) ? Int64(0) : millis)
            this.state_pGDButtonEffect = next
            this.start_pGDButtonEffect = now
            this.easing_pGDButtonEffect = easing
            this.target_pGDButtonEffect = requested
            if jEndsWith(this.mode_pGDButtonEffect, "ButtonAnimationName")
                if !Base.isempty(requested) && AllBinary.setAnimation(layer.gdObject, AllBinary.getAnimation(layer.gdObject, requested))
                    AllBinary.resetAnimation(layer)
                end
                return
            end
            if jEndsWith(this.mode_pGDButtonEffect, "ButtonColorTintTween")
                this.fromColor_pGDButtonEffect = this.color_pGDButtonEffect
                this.toColor_pGDButtonEffect = AllBinary.rgb(GDRichText, requested)
            elseif !jEndsWith(this.mode_pGDButtonEffect, "ButtonObjectEffects")
                this.from_pGDButtonEffect = this.value_pGDButtonEffect
                this.to_pGDButtonEffect = Base.parse(Float64, requested)
            end
        elseif this.duration_pGDButtonEffect == Int64(0)
            return
        end
        local elapsed::Int64 = Base.max((0 % Int32), now - this.start_pGDButtonEffect)
        if elapsed >= this.duration_pGDButtonEffect
            this.duration_pGDButtonEffect = Int64(0)
        end
        local progress::Float64 = (this.duration_pGDButtonEffect == Int64(0) ? 1.0 : AllBinary.ease(this, jDivide(Float64(elapsed), Float64(this.duration_pGDButtonEffect))))
        this.value_pGDButtonEffect = this.from_pGDButtonEffect + (this.to_pGDButtonEffect - this.from_pGDButtonEffect) * progress
        if jEndsWith(this.mode_pGDButtonEffect, "ButtonAngleTween")
            AllBinary.setAngle(layer.gdObject, jNarrow(Int16, jMath_round(this.value_pGDButtonEffect)), layer)
            return
        end
        if jEndsWith(this.mode_pGDButtonEffect, "ButtonScaleTween")
            layer.gdObject.scaleX = Float32(this.value_pGDButtonEffect)
            layer.gdObject.scaleY = Float32(this.value_pGDButtonEffect)
        end
        if jEndsWith(this.mode_pGDButtonEffect, "ButtonColorTintTween")
            this.color_pGDButtonEffect = (0 % Int32)
            let
                local shift::Int32 = (0 % Int32)
                while shift <= (16 % Int32)
                local a::Int32 = (jUshr(this.fromColor_pGDButtonEffect, shift)) & (255 % Int32)
                local b::Int32 = (jUshr(this.toColor_pGDButtonEffect, shift)) & (255 % Int32)
                this.color_pGDButtonEffect |= jShl(jNarrow(Int32, jMath_round(Float64(a) + Float64((b - a)) * progress)), shift)
                    shift += (8 % Int32)
                end
            end
        end
        AllBinary.rasterize(this, layer)
        nothing
end


function rasterize(this::GDButtonEffect, layer::jOverloadType(:GDGameLayer))
        if jArrayLength(this.source_pGDButtonEffect) == (0 % Int32)
            return
        end
        local scale::Bool = jEndsWith(this.mode_pGDButtonEffect, "ButtonScaleTween")
        this.drawWidth_pGDButtonEffect = Base.max((1 % Int32), (scale ? jNarrow(Int32, jMath_round(Float64(this.width_pGDButtonEffect) * this.value_pGDButtonEffect)) : jField(layer.gdObject, Val(:width_pGDButtonEffect), Val(:width))[]))
        this.drawHeight_pGDButtonEffect = Base.max((1 % Int32), (scale ? jNarrow(Int32, jMath_round(Float64(this.height_pGDButtonEffect) * this.value_pGDButtonEffect)) : jField(layer.gdObject, Val(:height_pGDButtonEffect), Val(:height))[]))
        local count::Int32 = this.drawWidth_pGDButtonEffect * this.drawHeight_pGDButtonEffect
        if jArrayLength(this.output_pGDButtonEffect) < count
            this.output_pGDButtonEffect = jNewArray(Int32, count, Int32(0))
        end
        local grey::Bool = ("BlackAndWhite" == this.target_pGDButtonEffect)
        local brightness::Float64 = (jEndsWith(this.mode_pGDButtonEffect, "ButtonObjectEffectTween") ? this.value_pGDButtonEffect : 1.0)
        local red::Float64 = jDivide(Float64(((this.color_pGDButtonEffect >> (16 % Int32)) & (255 % Int32))) * brightness, 255.0)
        local green::Float64 = jDivide(Float64(((this.color_pGDButtonEffect >> (8 % Int32)) & (255 % Int32))) * brightness, 255.0)
        local blue::Float64 = jDivide(Float64((this.color_pGDButtonEffect & (255 % Int32))) * brightness, 255.0)
        let
            local y::Int32 = (0 % Int32)
            while y < this.drawHeight_pGDButtonEffect
            local row::Int32 = (jDivide(y * this.height_pGDButtonEffect, this.drawHeight_pGDButtonEffect)) * this.width_pGDButtonEffect
            let
                local x::Int32 = (0 % Int32)
                while x < this.drawWidth_pGDButtonEffect
                local px::Int32 = this.source_pGDButtonEffect[row + jDivide(x * this.width_pGDButtonEffect, this.drawWidth_pGDButtonEffect) + 1]
                local r::Int32 = Base.min((255 % Int32), (jToInt32((Float64(((px >> (16 % Int32)) & (255 % Int32))) * red)) % Int32))
                local g::Int32 = Base.min((255 % Int32), (jToInt32((Float64(((px >> (8 % Int32)) & (255 % Int32))) * green)) % Int32))
                local b::Int32 = Base.min((255 % Int32), (jToInt32((Float64((px & (255 % Int32))) * blue)) % Int32))
                local rgb::Int32 = (grey ? (jDivide((r * (299 % Int32) + g * (587 % Int32) + b * (114 % Int32)), (1000 % Int32))) * (0x010101 % Int32) : (r << (16 % Int32)) | (g << (8 % Int32)) | b)
                this.output_pGDButtonEffect[y * this.drawWidth_pGDButtonEffect + x + 1] = (px & (0xff000000 % Int32)) | rgb
                    x += Int32(1)
                end
            end
                y += Int32(1)
            end
        end
        this.outlined_pGDButtonEffect = ("Outline" == this.target_pGDButtonEffect)
        if this.outlined_pGDButtonEffect
            if jArrayLength(this.outline_pGDButtonEffect) != count
                this.outline_pGDButtonEffect = jNewArray(Int32, count, Int32(0))
            end
            let
                local i::Int32 = (0 % Int32)
                while i < count
                this.outline_pGDButtonEffect[i + 1] = (this.output_pGDButtonEffect[i + 1] & (0xff000000 % Int32)) | this.edge_pGDButtonEffect
                    i += Int32(1)
                end
            end
        end
        nothing
end


function paint(this::GDButtonEffect, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if jArrayLength(this.output_pGDButtonEffect) == (0 % Int32)
            return false
        end
        if this.outlined_pGDButtonEffect
            let
                local step::Int32 = (0 % Int32)
                while step < (16 % Int32)
                local dx::Int32 = jNarrow(Int32, jMath_round(Float64(this.thickness_pGDButtonEffect) * jMath_cos(jDivide(Float64(step) * staticGet_PI(Math), 8.0))))
                local dy::Int32 = jNarrow(Int32, jMath_round(Float64(this.thickness_pGDButtonEffect) * jMath_sin(jDivide(Float64(step) * staticGet_PI(Math), 8.0))))
                AllBinary.drawRGB(graphics, this.outline_pGDButtonEffect, (0 % Int32), this.drawWidth_pGDButtonEffect, x + dx, y + dy, this.drawWidth_pGDButtonEffect, this.drawHeight_pGDButtonEffect, true)
                    step += Int32(1)
                end
            end
        end
        AllBinary.drawRGB(graphics, this.output_pGDButtonEffect, (0 % Int32), this.drawWidth_pGDButtonEffect, x, y, this.drawWidth_pGDButtonEffect, this.drawHeight_pGDButtonEffect, true)
        return true
end

