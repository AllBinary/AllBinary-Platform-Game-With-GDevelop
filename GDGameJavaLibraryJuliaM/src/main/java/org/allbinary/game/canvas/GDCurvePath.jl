# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.HashMap
# java-import java.util.WeakHashMap
# java-import org.allbinary.game.layer.GDGameLayer

# Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
mutable struct GDCurvePath <: JObject
    paths_pGDCurvePath::Any
    motions_pGDCurvePath::Any
    GDCurvePath() = new(nothing, nothing)
end


function initFieldsGDCurvePath(this::GDCurvePath)
    this.paths_pGDCurvePath = AllBinary.newHashMap()
    this.motions_pGDCurvePath = AllBinary.newWeakHashMap()
    nothing
end

function initGDCurvePath(this::GDCurvePath)
    initFieldsGDCurvePath(this)
end

function newGDCurvePath()
    this = GDCurvePath()
    initGDCurvePath(this)
    this
end


function create(this::GDCurvePath, name, svg)
        local track = AllBinary.newTrack()
        AllBinary.parse(track, svg)
        AllBinary.put(this.paths_pGDCurvePath, name, track)
        nothing
end


function endpoint(this::GDCurvePath, name, horizontal)
        if !AllBinary.containsKey(this.paths_pGDCurvePath, name)
            return 0.0
        end
        local track = AllBinary.get(this.paths_pGDCurvePath, name)
        return jAs(Float64, (horizontal ? jConditionalAs(track.x, jConditionalType(jFieldType(track, :x), jFieldType(track, :y))) : jConditionalAs(track.y, jConditionalType(jFieldType(track, :x), jFieldType(track, :y)))))
end


function scale(this::GDCurvePath, name, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        local result = AllBinary.newTrack()
        for point in jIterable(AllBinary.get(this.paths_pGDCurvePath, name).points)
            AllBinary.add(result, x * point[(0 % Int32) + 1], y * point[(1 % Int32) + 1])
        end
        AllBinary.put(this.paths_pGDCurvePath, name, result)
        nothing
end


function assign(this::GDCurvePath, owner::jOverloadType(:GDGameLayer), name, repeat)
        AllBinary.put(this.motions_pGDCurvePath, owner, AllBinary.newMotion(AllBinary.get(this.paths_pGDCurvePath, name), owner, repeat))
        nothing
end


function position(this::GDCurvePath, owner::jOverloadType(:GDGameLayer), offset)
        offset = jAs(Float64, offset)
        if AllBinary.containsKey(this.motions_pGDCurvePath, owner)
            let jO = AllBinary.get(this.motions_pGDCurvePath, owner); jO.offset = offset; end
        end
        nothing
end


function accelerate(this::GDCurvePath, owner::jOverloadType(:GDGameLayer), target, amount)
        target = jAs(Float64, target)
        amount = jAs(Float64, amount)
        if !AllBinary.containsKey(this.motions_pGDCurvePath, owner)
            return
        end
        local motion = AllBinary.get(this.motions_pGDCurvePath, owner)
        motion.target = target
        motion.acceleration = Base.abs(amount)
        nothing
end


function speed(this::GDCurvePath, owner::jOverloadType(:GDGameLayer))
        return jAs(Float64, (AllBinary.containsKey(this.motions_pGDCurvePath, owner) ? AllBinary.get(this.motions_pGDCurvePath, owner).speed : (0 % Int32)))
end


function angle(this::GDCurvePath, owner::jOverloadType(:GDGameLayer))
        return jAs(Float64, (AllBinary.containsKey(this.motions_pGDCurvePath, owner) ? AllBinary.get(this.motions_pGDCurvePath, owner).angle : (0 % Int32)))
end


function step(this::GDCurvePath, layer::jOverloadType(:GDGameLayer), delta)
        delta = jAs(Int64, delta)
        if !AllBinary.containsKey(this.motions_pGDCurvePath, layer)
            return
        end
        local motion = AllBinary.get(this.motions_pGDCurvePath, layer)
        local change::Float64 = jDivide(jMul(motion.acceleration, delta), 1000.0)
        motion.speed = jCompound(jAdd, motion.speed, Base.max(-change, Base.min(change, jSub(motion.target, motion.speed))))
        local track = motion.track
        motion.offset = jCompound(jAdd, motion.offset, jDivide(jMul(motion.speed, delta), 1000.0))
        if motion.repeat
            motion.offset = jCompound(jSub, motion.offset, jMath_floor(jDivide(motion.offset, jArrayLength(track))) * Float64(jArrayLength(track)))
        else
            motion.offset = Base.max((0 % Int32), Base.min(jArrayLength(track), motion.offset))
        end
        local high::Int32 = AllBinary.size(track.points) - (1 % Int32)
        local low::Int32 = (0 % Int32)
        while high - low > (1 % Int32)
            local middle::Int32 = jDivide((high + low), (2 % Int32))
            if AllBinary.get(track.points, middle)[(2 % Int32) + 1] < motion.offset
                low = middle
            else
                high = middle
            end
        end
        local a = jArrayLocal(Float64, AllBinary.get(track.points, low))
        local b = jArrayLocal(Float64, AllBinary.get(track.points, high))
        local t::Float64 = jDivide((jSub(motion.offset, a[(2 % Int32) + 1])), Base.max(0.000001, b[(2 % Int32) + 1] - a[(2 % Int32) + 1]))
        motion.angle = jMath_toDegrees(jMath_atan2(b[(1 % Int32) + 1] - a[(1 % Int32) + 1], b[(0 % Int32) + 1] - a[(0 % Int32) + 1])) + Float64(((motion.speed < (0 % Int32) ? (180 % Int32) : (0 % Int32))))
        if motion.angle < (0 % Int32)
            motion.angle = jCompound(jAdd, motion.angle, (360 % Int32))
        end
        AllBinary.setX(layer.gdObject, jNarrow(Int32, jMath_round(jAdd(jAdd(motion.x, a[(0 % Int32) + 1]), (b[(0 % Int32) + 1] - a[(0 % Int32) + 1]) * t))))
        AllBinary.setY(layer.gdObject, jNarrow(Int32, jMath_round(jAdd(jAdd(motion.y, a[(1 % Int32) + 1]), (b[(1 % Int32) + 1] - a[(1 % Int32) + 1]) * t))))
        AllBinary.updatePosition(layer)
        nothing
end

mutable struct Track <: JObject
    points::Any
    length::Float64
    x::Float64
    y::Float64
    cx::Float64
    cy::Float64
    Track() = new(nothing, 0.0, 0.0, 0.0, 0.0, 0.0)
end


function initFieldsTrack(this::Track)
        this.points = AllBinary.newArrayList()
        
        
        
        
        
    nothing
end

function initTrack(this::Track)
    initFieldsTrack(this)
end

function newTrack()
    this = Track()
    initTrack(this)
    this
end
    

function add(this::Track, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
            if !AllBinary.isEmpty(this.points)
                this.length = jCompound(jAdd, this.length, jMath_hypot(x - this.x, y - this.y))
            end
            this.x = x
            this.y = y
            AllBinary.add(this.points, Float64[x, y, Float64(this.length)])
        nothing
end
    

function cubic(this::Track, a, b, c, d, e, f)
        a = jAs(Float64, a)
        b = jAs(Float64, b)
        c = jAs(Float64, c)
        d = jAs(Float64, d)
        e = jAs(Float64, e)
        f = jAs(Float64, f)
            local startX::Float64 = this.x
            local startY::Float64 = this.y
            let
                local i::Int32 = (1 % Int32)
                while i <= (48 % Int32)
                local t::Float64 = jDivide(Float64(i), 48.0)
                local u::Float64 = 1.0 - t
                AllBinary.add(this, u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f)
                    i += Int32(1)
                end
            end
            this.cx = c
            this.cy = d
        nothing
end
    

function parse(this::Track, svg)
            local index::Int32 = (0 % Int32)
            local mode::UInt16 = UInt16('M')
            local values = jArrayLocal(Float64, jNewArray(Float64, (6 % Int32), 0.0))
            local count::Int32 = (0 % Int32)
            while index < jLength(svg)
                local first::UInt16 = jCharAt(svg, index)
                if AllBinary.isWhitespace(Character, first) || first == UInt16(',')
                    index += Int32(1)
                    continue
                end
                if AllBinary.isLetter(Character, first)
                    mode = first
                    index += Int32(1)
                    if mode == UInt16('z') || mode == UInt16('Z')
                        AllBinary.add(this, AllBinary.get(this.points, (0 % Int32))[(0 % Int32) + 1], AllBinary.get(this.points, (0 % Int32))[(1 % Int32) + 1])
                    end
                    continue
                end
                local start::Int32 = index
                if first == UInt16('-') || first == UInt16('+')
                    index += Int32(1)
                end
                while index < jLength(svg) && AllBinary.isDigit(Character, jCharAt(svg, index))
                    index += Int32(1)
                end
                if index < jLength(svg) && jCharAt(svg, index) == UInt16('.')
                    index += Int32(1)
                    while index < jLength(svg) && AllBinary.isDigit(Character, jCharAt(svg, index))
                        index += Int32(1)
                    end
                end
                local base::Float64 = (AllBinary.isLowerCase(Character, mode) ? ((count % (2 % Int32) == (0 % Int32) ? this.x : this.y)) : 0.0)
                let jA = values, jI = (let old = count; count += Int32(1); old end); jA[jI + 1] = jAdd(base, Base.parse(Float64, jSubstring(svg, start, index))); end
                let selector = AllBinary.toUpperCase(Character, mode)
                    if selector == UInt16('M') || selector == UInt16('L')
                        if count == (2 % Int32)
                            AllBinary.add(this, values[(0 % Int32) + 1], values[(1 % Int32) + 1])
                            count = (0 % Int32)
                        end
                        nothing
                    elseif selector == UInt16('C')
                        if count == (6 % Int32)
                            AllBinary.cubic(this, values[(0 % Int32) + 1], values[(1 % Int32) + 1], values[(2 % Int32) + 1], values[(3 % Int32) + 1], values[(4 % Int32) + 1], values[(5 % Int32) + 1])
                            count = (0 % Int32)
                        end
                        nothing
                    elseif selector == UInt16('S')
                        if count == (4 % Int32)
                            AllBinary.cubic(this, 2.0 * this.x - this.cx, 2.0 * this.y - this.cy, values[(0 % Int32) + 1], values[(1 % Int32) + 1], values[(2 % Int32) + 1], values[(3 % Int32) + 1])
                            count = (0 % Int32)
                        end
                        nothing
                    else
                        throw(jNewException("IllegalArgumentException", jstr("Unsupported SVG command ") * jstr(mode)))
                    end
                end
            end
            if count != (0 % Int32) || this.length == (0 % Int32)
                throw(jNewException("IllegalArgumentException", "Incomplete SVG path"))
            end
        nothing
end

mutable struct Motion <: JObject
    track::Any
    x::Float64
    y::Float64
    repeat::Bool
    speed::Float64
    target::Float64
    acceleration::Float64
    offset::Float64
    angle::Float64
    Motion() = new(nothing, 0.0, 0.0, false, 0.0, 0.0, 0.0, 0.0, 0.0)
end


function initFieldsMotion(this::Motion)
        
        
        
        
        
        
        
        
        
    nothing
end
    

function initMotion(this::Motion, track::jOverloadType(:Track), layer::jOverloadType(:GDGameLayer), repeat)
        initFieldsMotion(this)
            this.track = track
            this.x = jSub(AllBinary.getXP(layer), AllBinary.get(track.points, (0 % Int32))[(0 % Int32) + 1])
            this.y = jSub(AllBinary.getYP(layer), AllBinary.get(track.points, (0 % Int32))[(1 % Int32) + 1])
            this.repeat = repeat
        nothing
end

function newMotion(track::jOverloadType(:Track), layer::jOverloadType(:GDGameLayer), repeat)
    initializeJavaClass(Motion)
    this = Motion()
    initMotion(this, track, layer, repeat)
    this
end

