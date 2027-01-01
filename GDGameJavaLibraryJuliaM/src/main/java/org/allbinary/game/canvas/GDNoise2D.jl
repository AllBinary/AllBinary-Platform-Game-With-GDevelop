# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.Random

# Scene-local 2D simplex noise for procedural terrain expressions. 
mutable struct GDNoise2D <: JObject
    permutation_pGDNoise2D::Any
    seed_pGDNoise2D::Int32
    GDNoise2D() = new(nothing, Int32(0))
end

const GDNoise2D_SKEWValue = Ref{Float64}(0.0)
const GDNoise2D_SKEWSet = Ref(false)
function staticGet_SKEW(::Type{GDNoise2D})
    initializeJavaClass(GDNoise2D)
    if !GDNoise2D_SKEWSet[]
        GDNoise2D_SKEWSet[] = true
        GDNoise2D_SKEWValue[] = jDivide((jMath_sqrt((3 % Int32)) - 1.0), 2.0)
    end
    GDNoise2D_SKEWValue[]
end
function staticSet_SKEW(::Type{GDNoise2D}, value)
    initializeJavaClass(GDNoise2D)
    GDNoise2D_SKEWSet[] = true
    GDNoise2D_SKEWValue[] = value
end
const GDNoise2D_UNSKEWValue = Ref{Float64}(0.0)
const GDNoise2D_UNSKEWSet = Ref(false)
function staticGet_UNSKEW(::Type{GDNoise2D})
    initializeJavaClass(GDNoise2D)
    if !GDNoise2D_UNSKEWSet[]
        GDNoise2D_UNSKEWSet[] = true
        GDNoise2D_UNSKEWValue[] = jDivide((3.0 - jMath_sqrt((3 % Int32))), 6.0)
    end
    GDNoise2D_UNSKEWValue[]
end
function staticSet_UNSKEW(::Type{GDNoise2D}, value)
    initializeJavaClass(GDNoise2D)
    GDNoise2D_UNSKEWSet[] = true
    GDNoise2D_UNSKEWValue[] = value
end
const GDNoise2D_XValue = Ref{Any}(nothing)
const GDNoise2D_XSet = Ref(false)
function staticGet_X(::Type{GDNoise2D})
    initializeJavaClass(GDNoise2D)
    if !GDNoise2D_XSet[]
        GDNoise2D_XSet[] = true
        GDNoise2D_XValue[] = Int32[(1 % Int32), -(1 % Int32), (1 % Int32), -(1 % Int32), (1 % Int32), -(1 % Int32), (1 % Int32), -(1 % Int32), (0 % Int32), (0 % Int32), (0 % Int32), (0 % Int32)]
    end
    GDNoise2D_XValue[]
end
function staticSet_X(::Type{GDNoise2D}, value)
    initializeJavaClass(GDNoise2D)
    GDNoise2D_XSet[] = true
    GDNoise2D_XValue[] = value
end
const GDNoise2D_YValue = Ref{Any}(nothing)
const GDNoise2D_YSet = Ref(false)
function staticGet_Y(::Type{GDNoise2D})
    initializeJavaClass(GDNoise2D)
    if !GDNoise2D_YSet[]
        GDNoise2D_YSet[] = true
        GDNoise2D_YValue[] = Int32[(1 % Int32), (1 % Int32), -(1 % Int32), -(1 % Int32), (0 % Int32), (0 % Int32), (0 % Int32), (0 % Int32), (1 % Int32), -(1 % Int32), (1 % Int32), -(1 % Int32)]
    end
    GDNoise2D_YValue[]
end
function staticSet_Y(::Type{GDNoise2D}, value)
    initializeJavaClass(GDNoise2D)
    GDNoise2D_YSet[] = true
    GDNoise2D_YValue[] = value
end
const GDNoise2D_javaInit = JClassInit()
function initializeJavaClass(::Type{GDNoise2D})
    GDNoise2D_javaInit.state[] == 2 && return nothing
    jInitialize!(GDNoise2D_javaInit, GDNoise2D) do
        GDNoise2D_SKEWValue[] = 0.0
        GDNoise2D_SKEWSet[] = true
        GDNoise2D_UNSKEWValue[] = 0.0
        GDNoise2D_UNSKEWSet[] = true
        GDNoise2D_XValue[] = nothing
        GDNoise2D_XSet[] = true
        GDNoise2D_YValue[] = nothing
        GDNoise2D_YSet[] = true
        GDNoise2D_SKEWValue[] = jDivide((jMath_sqrt((3 % Int32)) - 1.0), 2.0)
        GDNoise2D_UNSKEWValue[] = jDivide((3.0 - jMath_sqrt((3 % Int32))), 6.0)
        GDNoise2D_XValue[] = Int32[(1 % Int32), -(1 % Int32), (1 % Int32), -(1 % Int32), (1 % Int32), -(1 % Int32), (1 % Int32), -(1 % Int32), (0 % Int32), (0 % Int32), (0 % Int32), (0 % Int32)]
        GDNoise2D_YValue[] = Int32[(1 % Int32), (1 % Int32), -(1 % Int32), -(1 % Int32), (0 % Int32), (0 % Int32), (0 % Int32), (0 % Int32), (1 % Int32), -(1 % Int32), (1 % Int32), -(1 % Int32)]
    end
    nothing
end


function initFieldsGDNoise2D(this::GDNoise2D)
    this.permutation_pGDNoise2D = jNewArray(Int32, (256 % Int32), Int32(0))
    
    nothing
end


function initGDNoise2D(this::GDNoise2D)
        initFieldsGDNoise2D(this)
        AllBinary.setSeed(this, (0 % Int32))
        nothing
end

function newGDNoise2D()
    initializeJavaClass(GDNoise2D)
    this = GDNoise2D()
    initGDNoise2D(this)
    this
end


function seed(this::GDNoise2D)
        return this.seed_pGDNoise2D
end


function setSeed(this::GDNoise2D, seed)
        seed = jAs(Int32, seed)
        this.seed_pGDNoise2D = seed
        local random = AllBinary.newRandom(seed)
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(this.permutation_pGDNoise2D)
            local j::Int32 = AllBinary.nextInt(random, i + (1 % Int32))
            this.permutation_pGDNoise2D[i + 1] = this.permutation_pGDNoise2D[j + 1]
            this.permutation_pGDNoise2D[j + 1] = i
                i += Int32(1)
            end
        end
        nothing
end


function contribution(this::GDNoise2D, i, j, x, y)
        i = jAs(Int32, i)
        j = jAs(Int32, j)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        local weight::Float64 = 0.5 - x * x - y * y
        if weight <= 0.0
            return 0.0
        end
        local gradient::Int32 = this.permutation_pGDNoise2D[(i + this.permutation_pGDNoise2D[j & (255 % Int32) + 1]) & (255 % Int32) + 1] % jArrayLength(staticGet_X(GDNoise2D))
        local square::Float64 = weight * weight
        return jAs(Float64, jMul(square * square, (jAdd(jMul(x, staticGet_X(GDNoise2D)[gradient + 1]), jMul(y, staticGet_Y(GDNoise2D)[gradient + 1])))))
end


function value(this::GDNoise2D, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        local skew::Float64 = (x + y) * staticGet_SKEW(GDNoise2D)
        local i::Int32 = (jToInt32(jMath_floor(x + skew)) % Int32)
        local j::Int32 = (jToInt32(jMath_floor(y + skew)) % Int32)
        local unskew::Float64 = Float64((i + j)) * staticGet_UNSKEW(GDNoise2D)
        local a::Float64 = x - Float64(i) + unskew
        local b::Float64 = y - Float64(j) + unskew
        local stepX::Int32 = (a > b ? (1 % Int32) : (0 % Int32))
        local stepY::Int32 = (1 % Int32) - stepX
        local far::Float64 = 2.0 * staticGet_UNSKEW(GDNoise2D) - 1.0
        local total::Float64 = AllBinary.contribution(this, i, j, a, b) + AllBinary.contribution(this, i + stepX, j + stepY, a - Float64(stepX) + staticGet_UNSKEW(GDNoise2D), b - Float64(stepY) + staticGet_UNSKEW(GDNoise2D)) + AllBinary.contribution(this, i + (1 % Int32), j + (1 % Int32), a + far, b + far)
        return jAs(Float64, Base.max(-1.0, Base.min(1.0, 70.0 * total)))
end

