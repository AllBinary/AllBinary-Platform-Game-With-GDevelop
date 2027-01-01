# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.Arrays
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDMarchingField
# java-import org.allbinary.game.layer.GDPrimitiveDrawing

# A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
mutable struct GDFieldPath <: JObject
    width_pGDFieldPath::Float64
    height_pGDFieldPath::Float64
    minimumLength_pGDFieldPath::Float64
    x_pGDFieldPath::Any
    y_pGDFieldPath::Any
    count_pGDFieldPath::Int32
    frame_pGDFieldPath::Int64
    length_pGDFieldPath::Float64
    start_pGDFieldPath::Bool
    vertex_pGDFieldPath::Bool
    done_pGDFieldPath::Bool
    drawing_pGDFieldPath::Bool
    hitX::Float64
    hitY::Float64
    GDFieldPath() = new(0.0, 0.0, 0.0, nothing, nothing, Int32(0), Int64(0), 0.0, false, false, false, false, 0.0, 0.0)
end


function initFieldsGDFieldPath(this::GDFieldPath)
    
    
    
    this.x_pGDFieldPath = jNewArray(Float64, (32 % Int32), 0.0)
    this.y_pGDFieldPath = jNewArray(Float64, (32 % Int32), 0.0)
    
    this.frame_pGDFieldPath = jNarrow(Int64, -(1 % Int32))
    
    
    
    
    
    
    
    nothing
end


function initGDFieldPath(this::GDFieldPath, width, height, minimumLength)
        width = jAs(Float64, width)
        height = jAs(Float64, height)
        minimumLength = jAs(Float64, minimumLength)
        initFieldsGDFieldPath(this)
        this.width_pGDFieldPath = Base.max((1 % Int32), width)
        this.height_pGDFieldPath = Base.max((1 % Int32), height)
        this.minimumLength_pGDFieldPath = minimumLength
        nothing
end

function newGDFieldPath(width, height, minimumLength)
    initializeJavaClass(GDFieldPath)
    this = GDFieldPath()
    initGDFieldPath(this, width, height, minimumLength)
    this
end


function append(this::GDFieldPath, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        if this.count_pGDFieldPath == jArrayLength(this.x_pGDFieldPath)
            this.x_pGDFieldPath = AllBinary.copyOf(Arrays, this.x_pGDFieldPath, this.count_pGDFieldPath * (2 % Int32))
            this.y_pGDFieldPath = AllBinary.copyOf(Arrays, this.y_pGDFieldPath, this.count_pGDFieldPath * (2 % Int32))
        end
        if this.count_pGDFieldPath > (0 % Int32)
            this.length_pGDFieldPath = jCompound(jAdd, this.length_pGDFieldPath, jMath_hypot(this.x_pGDFieldPath[this.count_pGDFieldPath - (1 % Int32) + 1] - x, this.y_pGDFieldPath[this.count_pGDFieldPath - (1 % Int32) + 1] - y))
        end
        this.x_pGDFieldPath[this.count_pGDFieldPath + 1] = x
        this.y_pGDFieldPath[this.count_pGDFieldPath + 1] = y
        this.count_pGDFieldPath += Int32(1)
        nothing
end


function reset(this::GDFieldPath, down, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        this.start_pGDFieldPath = false
        this.vertex_pGDFieldPath = false
        this.done_pGDFieldPath = false
        this.drawing_pGDFieldPath = down
        this.count_pGDFieldPath = (0 % Int32)
        this.length_pGDFieldPath = (0 % Int32)
        if down
            AllBinary.append(this, x, y)
        end
        nothing
end


function step(this::GDFieldPath, frame, down, x, y)
        frame = jAs(Int64, frame)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        if this.frame_pGDFieldPath == frame
            return false
        end
        this.frame_pGDFieldPath = frame
        this.start_pGDFieldPath = false
        this.vertex_pGDFieldPath = false
        this.done_pGDFieldPath = false
        if !this.drawing_pGDFieldPath && down
            AllBinary.reset(this, true, x, y)
            this.start_pGDFieldPath = true
        elseif this.drawing_pGDFieldPath
            local last::Int32 = this.count_pGDFieldPath - (1 % Int32)
            if jMath_floor(jDivide(x, this.width_pGDFieldPath)) != jMath_floor(jDivide(this.x_pGDFieldPath[last + 1], this.width_pGDFieldPath)) || jMath_floor(jDivide(y, this.height_pGDFieldPath)) != jMath_floor(jDivide(this.y_pGDFieldPath[last + 1], this.height_pGDFieldPath))
                AllBinary.append(this, x, y)
                this.vertex_pGDFieldPath = true
            end
            if !down
                this.drawing_pGDFieldPath = false
                this.done_pGDFieldPath = Float64(this.length_pGDFieldPath) >= this.minimumLength_pGDFieldPath
                this.vertex_pGDFieldPath = false
            end
        end
        return true
end


function condition(this::GDFieldPath, type_)
        if jEndsWith(type_, "::PathIsStarted")
            return this.start_pGDFieldPath
        end
        if jEndsWith(type_, "::VertexIsAdded")
            return this.vertex_pGDFieldPath
        end
        if jEndsWith(type_, "::PathIsDone")
            return this.done_pGDFieldPath
        end
        if jEndsWith(type_, "::IsDrawingPath")
            return this.drawing_pGDFieldPath
        end
        if jEndsWith(type_, "::PathIsLongEnough")
            return Float64(this.length_pGDFieldPath) >= this.minimumLength_pGDFieldPath
        end
        if jEndsWith(type_, "::HasIntersection")
            return AllBinary.crossed(this)
        end
        return false
end


function crossed(this::GDFieldPath)
        local last::Int32 = this.count_pGDFieldPath - (1 % Int32)
        if last < (3 % Int32)
            return false
        end
        local ax::Float64 = this.x_pGDFieldPath[last - (1 % Int32) + 1]
        local ay::Float64 = this.y_pGDFieldPath[last - (1 % Int32) + 1]
        local dx::Float64 = this.x_pGDFieldPath[last + 1] - ax
        local dy::Float64 = this.y_pGDFieldPath[last + 1] - ay
        let
            local i::Int32 = (1 % Int32)
            while i < last - (1 % Int32)
            local ex::Float64 = this.x_pGDFieldPath[i + 1] - this.x_pGDFieldPath[i - (1 % Int32) + 1]
            local ey::Float64 = this.y_pGDFieldPath[i + 1] - this.y_pGDFieldPath[i - (1 % Int32) + 1]
            local divisor::Float64 = dx * ey - dy * ex
            if divisor == 0.0
                @goto jNext1
            end
            local ux::Float64 = this.x_pGDFieldPath[i - (1 % Int32) + 1] - ax
            local uy::Float64 = this.y_pGDFieldPath[i - (1 % Int32) + 1] - ay
            local t::Float64 = jDivide((ux * ey - uy * ex), divisor)
            local u::Float64 = jDivide((ux * dy - uy * dx), divisor)
            if t >= 0.0 && t <= 1.0 && u >= 0.0 && u <= 1.0
                this.hitX = ax + t * dx
                this.hitY = ay + t * dy
                return true
            end
                @label jNext1
                i += Int32(1)
            end
        end
        return false
end


function intersects(this::GDFieldPath, field::jOverloadType(:GDMarchingField), x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        let
            local i::Int32 = (0 % Int32)
            while i <= this.count_pGDFieldPath
            local px::Float64 = (i == this.count_pGDFieldPath ? x : this.x_pGDFieldPath[i + 1])
            local py::Float64 = (i == this.count_pGDFieldPath ? y : this.y_pGDFieldPath[i + 1])
            if AllBinary.contains(field, px, py)
                this.hitX = px
                this.hitY = py
                return true
            end
                i += Int32(1)
            end
        end
        return false
end


function deposit(this::GDFieldPath, field::jOverloadType(:GDMarchingField))
        let
            local i::Int32 = (1 % Int32)
            while i < this.count_pGDFieldPath
            AllBinary.stroke(field, this.x_pGDFieldPath[i - (1 % Int32) + 1], this.y_pGDFieldPath[i - (1 % Int32) + 1], this.x_pGDFieldPath[i + 1], this.y_pGDFieldPath[i + 1], (10 % Int32), 1.5, false)
                i += Int32(1)
            end
        end
        nothing
end


function display(this::GDFieldPath, layer::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        if !(Base.isa(layer.primitiveDrawing, GDPrimitiveDrawing))
            return
        end
        local painter = (layer.primitiveDrawing)
        AllBinary.clearShapes(painter)
        if !this.drawing_pGDFieldPath
            return
        end
        let
            local i::Int32 = (1 % Int32)
            while i <= this.count_pGDFieldPath
            local px::Float64 = (i == this.count_pGDFieldPath ? x : this.x_pGDFieldPath[i + 1])
            local py::Float64 = (i == this.count_pGDFieldPath ? y : this.y_pGDFieldPath[i + 1])
            AllBinary.draw(painter, false, jSub((jToInt32(this.x_pGDFieldPath[i - (1 % Int32) + 1]) % Int32), AllBinary.getXP(layer)), jSub((jToInt32(this.y_pGDFieldPath[i - (1 % Int32) + 1]) % Int32), AllBinary.getYP(layer)), jSub((jToInt32(px) % Int32), AllBinary.getXP(layer)), jSub((jToInt32(py) % Int32), AllBinary.getYP(layer)), (4 % Int32))
                i += Int32(1)
            end
        end
        nothing
end

