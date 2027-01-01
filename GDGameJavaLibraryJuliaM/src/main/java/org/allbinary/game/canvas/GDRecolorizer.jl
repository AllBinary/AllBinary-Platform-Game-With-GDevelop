# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.HashMap
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.game.layer.GDWorldImage

# Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
mutable struct GDRecolorizer <: JObject
    rules_pGDRecolorizer::Any
    sources_pGDRecolorizer::Any
    rendered_pGDRecolorizer::Any
    GDRecolorizer() = new(nothing, nothing, nothing)
end

const GDRecolorizer_EMPTYValue = Ref{Any}(nothing)
const GDRecolorizer_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDRecolorizer})
    initializeJavaClass(GDRecolorizer)
    if !GDRecolorizer_EMPTYSet[]
        GDRecolorizer_EMPTYSet[] = true
        GDRecolorizer_EMPTYValue[] = AllBinary.newGDRecolorizer()
    end
    GDRecolorizer_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDRecolorizer}, value)
    initializeJavaClass(GDRecolorizer)
    GDRecolorizer_EMPTYSet[] = true
    GDRecolorizer_EMPTYValue[] = value
end
const GDRecolorizer_javaInit = JClassInit()
function initializeJavaClass(::Type{GDRecolorizer})
    GDRecolorizer_javaInit.state[] == 2 && return nothing
    jInitialize!(GDRecolorizer_javaInit, GDRecolorizer) do
        GDRecolorizer_EMPTYValue[] = nothing
        GDRecolorizer_EMPTYSet[] = true
        GDRecolorizer_EMPTYValue[] = AllBinary.newGDRecolorizer()
    end
    nothing
end


function initFieldsGDRecolorizer(this::GDRecolorizer)
    
    
    this.rendered_pGDRecolorizer = AllBinary.newHashMap()
    nothing
end


function initGDRecolorizer(this::GDRecolorizer)
        initFieldsGDRecolorizer(this)
        this.rules_pGDRecolorizer = jNewArray(Any, (0 % Int32), nothing)
        this.sources_pGDRecolorizer = jNewGrid(Any, nothing, (0 % Int32), (0 % Int32))
        nothing
end

function newGDRecolorizer()
    initializeJavaClass(GDRecolorizer)
    this = GDRecolorizer()
    initGDRecolorizer(this)
    this
end


function initGDRecolorizer(this::GDRecolorizer, previous::jOverloadType(:GDRecolorizer), sources, rule::jOverloadType(:Rule))
        initFieldsGDRecolorizer(this)
        this.sources_pGDRecolorizer = sources
        this.rules_pGDRecolorizer = jNewArray(Any, jArrayLength(previous.rules_pGDRecolorizer) + (1 % Int32), nothing)
        jArraycopy(previous.rules_pGDRecolorizer, (0 % Int32), this.rules_pGDRecolorizer, (0 % Int32), jArrayLength(previous.rules_pGDRecolorizer))
        this.rules_pGDRecolorizer[jArrayLength(previous.rules_pGDRecolorizer) + 1] = rule
        nothing
end

function newGDRecolorizer(previous::jOverloadType(:GDRecolorizer), sources, rule::jOverloadType(:Rule))
    initializeJavaClass(GDRecolorizer)
    this = GDRecolorizer()
    initGDRecolorizer(this, previous, sources, rule)
    this
end


function apply(::Type{GDRecolorizer}, pixels, rules)
        initializeJavaClass(GDRecolorizer)
        local pixel = AllBinary.newHsl((0 % Int32))
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(pixels)
            local color::Int32 = pixels[i + 1]
            if (color >>> (24 % Int32)) == (0 % Int32)
                @goto jNext1
            end
            AllBinary.set(pixel, color)
            let
                local j::Int32 = jArrayLength(rules) - (1 % Int32)
                while j >= (0 % Int32)
                if AllBinary.matches(rules[j + 1], pixel)
                    pixels[i + 1] = (color & (0xff000000 % Int32)) | AllBinary.rgb(rules[j + 1], pixel)
                    break
                end
                    j -= Int32(1)
                end
            end
                @label jNext1
                i += Int32(1)
            end
        end
        nothing
end


function frame(this::GDRecolorizer, animation, frame)
        animation = jAs(Int32, animation)
        frame = jAs(Int32, frame)
        local frames = this.sources_pGDRecolorizer[Base.max((0 % Int32), Base.min(animation, jArrayLength(this.sources_pGDRecolorizer) - (1 % Int32))) + 1]
        local source = frames[jMath_floorMod(frame, jArrayLength(frames)) + 1]
        if !AllBinary.containsKey(this.rendered_pGDRecolorizer, source)
            local image = AllBinary.getSource(source)
            local width::Int32 = AllBinary.getWidth(image)
            local height::Int32 = AllBinary.getHeight(image)
            local pixels = jArrayLocal(Int32, jNewArray(Int32, width * height, Int32(0)))
            AllBinary.getRGB(image, pixels, (0 % Int32), width, (0 % Int32), (0 % Int32), width, height)
            AllBinary.apply(GDRecolorizer, pixels, this.rules_pGDRecolorizer)
            local mapped = AllBinary.newGDWorldImage(image)
            AllBinary.setFrame(mapped, pixels)
            AllBinary.put(this.rendered_pGDRecolorizer, source, mapped)
        end
        return AllBinary.get(this.rendered_pGDRecolorizer, source)
end

mutable struct Hsl <: JObject
    hue::Float64
    saturation::Float64
    lightness::Float64
    Hsl() = new(0.0, 0.0, 0.0)
end


function initFieldsHsl(this::Hsl)
        
        
        
    nothing
end
    

function initHsl(this::Hsl, color)
        color = jAs(Int32, color)
        initFieldsHsl(this)
            AllBinary.set(this, color)
        nothing
end

function newHsl(color)
    initializeJavaClass(Hsl)
    this = Hsl()
    initHsl(this, color)
    this
end
    

function set(this::Hsl, color)
        color = jAs(Int32, color)
            local r::Float64 = jDivide(Float64(((color >> (16 % Int32)) & (255 % Int32))), 255.0)
            local g::Float64 = jDivide(Float64(((color >> (8 % Int32)) & (255 % Int32))), 255.0)
            local b::Float64 = jDivide(Float64((color & (255 % Int32))), 255.0)
            local high::Float64 = Base.max(r, Base.max(g, b))
            local low::Float64 = Base.min(r, Base.min(g, b))
            local range::Float64 = high - low
            this.lightness = jDivide((high + low), 2.0)
            if range == 0.0
                this.hue = 0.0
                this.saturation = 0.0
            else
                this.saturation = jDivide(range, ((this.lightness > 0.5 ? 2.0 - high - low : high + low)))
                if high == r
                    this.hue = jDivide((g - b), range) + Float64(((g < b ? (6 % Int32) : (0 % Int32))))
                elseif high == g
                    this.hue = jDivide((b - r), range) + 2.0
                else
                    this.hue = jDivide((r - g), range) + 4.0
                end
                this.hue /= 6.0
            end
        nothing
end

mutable struct Rule <: JObject
    from_pRule::Any
    to_pRule::Any
    hueScope_pRule::Float64
    saturationScope_pRule::Float64
    lightnessScope_pRule::Float64
    Rule() = new(nothing, nothing, 0.0, 0.0, 0.0)
end


function initFieldsRule(this::Rule)
        
        
        
        
        
    nothing
end
    

function initRule(this::Rule, from, to, hue, saturation, lightness)
        from = jAs(Int32, from)
        to = jAs(Int32, to)
        hue = jAs(Float64, hue)
        saturation = jAs(Float64, saturation)
        lightness = jAs(Float64, lightness)
        initFieldsRule(this)
            this.from_pRule = AllBinary.newHsl(from)
            this.to_pRule = AllBinary.newHsl(to)
            this.hueScope_pRule = Base.max((0 % Int32), jDivide(hue, 360.0))
            this.saturationScope_pRule = Base.max((0 % Int32), jDivide(saturation, 100.0))
            this.lightnessScope_pRule = Base.max((0 % Int32), jDivide(lightness, 100.0))
        nothing
end

function newRule(from, to, hue, saturation, lightness)
    initializeJavaClass(Rule)
    this = Rule()
    initRule(this, from, to, hue, saturation, lightness)
    this
end
    

function clamp(::Type{Rule}, value)
        value = jAs(Float64, value)
            return jAs(Float64, Base.max((0 % Int32), Base.min((1 % Int32), value)))
end
    

function wrap(::Type{Rule}, value)
        value = jAs(Float64, value)
            return value - jMath_floor(value)
end
    

function matches(this::Rule, pixel::jOverloadType(:Hsl))
            local difference::Float64 = jSub(AllBinary.wrap(Rule, jAdd(jSub(pixel.hue, this.from_pRule.hue), 0.5)), 0.5)
            return (this.hueScope_pRule >= 0.5 || Base.abs(difference) <= this.hueScope_pRule) && Base.abs(jSub(pixel.saturation, this.from_pRule.saturation)) <= this.saturationScope_pRule && Base.abs(jSub(pixel.lightness, this.from_pRule.lightness)) <= this.lightnessScope_pRule
end
    

function rgb(this::Rule, pixel::jOverloadType(:Hsl))
            local hue::Float64 = jMul((360 % Int32), ((pixel.saturation == (0 % Int32) ? this.to_pRule.hue : AllBinary.wrap(Rule, jAdd(jSub(pixel.hue, this.from_pRule.hue), this.to_pRule.hue)))))
            local saturation::Float64 = (pixel.lightness > 0.999 ? this.to_pRule.saturation : AllBinary.clamp(Rule, jSub(jAdd(pixel.saturation, this.to_pRule.saturation), this.from_pRule.saturation)))
            local lightness::Float64 = AllBinary.clamp(Rule, jSub(jAdd(pixel.lightness, this.to_pRule.lightness), this.from_pRule.lightness))
            return jAs(Int32, (jShl(AllBinary.channel(GDInstructionOperands, hue, saturation, lightness, (0 % Int32)), (16 % Int32))) | (jShl(AllBinary.channel(GDInstructionOperands, hue, saturation, lightness, (8 % Int32)), (8 % Int32))) | AllBinary.channel(GDInstructionOperands, hue, saturation, lightness, (4 % Int32)))
end

