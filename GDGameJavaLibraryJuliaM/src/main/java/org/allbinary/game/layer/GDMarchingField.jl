# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import java.util.Arrays
# java-import javax.microedition.lcdui.Graphics

# Inverse-square samples in scene space. Render and collision share the same threshold contour. 
mutable struct GDMarchingField <: JObject
    cellWidth_pGDMarchingField::Float64
    cellHeight_pGDMarchingField::Float64
    threshold_pGDMarchingField::Float64
    outside_pGDMarchingField::Bool
    interpolated_pGDMarchingField::Bool
    territoryBorder_pGDMarchingField::Float64
    values_pGDMarchingField::Any
    width_pGDMarchingField::Int32
    height_pGDMarchingField::Int32
    runs_pGDMarchingField::Any
    bounds_pGDMarchingField::Any
    dirty_pGDMarchingField::Bool
    hitboxesDirty_pGDMarchingField::Bool
    pixels_pGDMarchingField::Any
    fill_pGDMarchingField::Int32
    firstRow_pGDMarchingField::Int32
    lastRow_pGDMarchingField::Int32
    floodQueue_pGDMarchingField::Any
    GDMarchingField() = new(0.0, 0.0, 0.0, false, false, 0.0, nothing, Int32(0), Int32(0), nothing, nothing, false, false, nothing, Int32(0), Int32(0), Int32(0), nothing)
end

const GDMarchingField_EMPTYValue = Ref{Any}(nothing)
const GDMarchingField_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDMarchingField})
    initializeJavaClass(GDMarchingField)
    if !GDMarchingField_EMPTYSet[]
        GDMarchingField_EMPTYSet[] = true
        GDMarchingField_EMPTYValue[] = AllBinary.newGDMarchingField((0 % Int32), (0 % Int32), (1 % Int32), (1 % Int32))
    end
    GDMarchingField_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDMarchingField}, value)
    initializeJavaClass(GDMarchingField)
    GDMarchingField_EMPTYSet[] = true
    GDMarchingField_EMPTYValue[] = value
end
const GDMarchingField_javaInit = JClassInit()
function initializeJavaClass(::Type{GDMarchingField})
    GDMarchingField_javaInit.state[] == 2 && return nothing
    jInitialize!(GDMarchingField_javaInit, GDMarchingField) do
        GDMarchingField_EMPTYValue[] = nothing
        GDMarchingField_EMPTYSet[] = true
        GDMarchingField_EMPTYValue[] = AllBinary.newGDMarchingField((0 % Int32), (0 % Int32), (1 % Int32), (1 % Int32))
    end
    nothing
end


function initFieldsGDMarchingField(this::GDMarchingField)
    
    
    this.threshold_pGDMarchingField = 1.0
    
    
    this.territoryBorder_pGDMarchingField = 19.0
    
    
    
    this.runs_pGDMarchingField = jNewArray(Int32, (0 % Int32), Int32(0))
    this.bounds_pGDMarchingField = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    this.pixels_pGDMarchingField = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    
    this.floodQueue_pGDMarchingField = jNewArray(Int32, (0 % Int32), Int32(0))
    nothing
end


function setFill(this::GDMarchingField, red, green, blue, alpha)
        red = jAs(Int32, red)
        green = jAs(Int32, green)
        blue = jAs(Int32, blue)
        alpha = jAs(Int32, alpha)
        this.fill_pGDMarchingField = (alpha << (24 % Int32)) | (red << (16 % Int32)) | (green << (8 % Int32)) | blue
        this.pixels_pGDMarchingField = jNewArray(Int32, this.width_pGDMarchingField * this.height_pGDMarchingField, Int32(0))
        this.dirty_pGDMarchingField = true
        nothing
end


function fillOpacity(this::GDMarchingField)
        return this.fill_pGDMarchingField >>> (24 % Int32)
end


function setFillColor(this::GDMarchingField, color)
        color = jAs(Int32, color)
        local next::Int32 = (this.fill_pGDMarchingField & (0xff000000 % Int32)) | (color & (0xffffff % Int32))
        if this.fill_pGDMarchingField != next && this != staticGet_EMPTY(GDMarchingField)
            this.fill_pGDMarchingField = next
            this.dirty_pGDMarchingField = true
        end
        nothing
end


function setFillOpacity(this::GDMarchingField, opacity)
        opacity = jAs(Int32, opacity)
        local next::Int32 = (this.fill_pGDMarchingField & (0xffffff % Int32)) | (jShl(Base.max((0 % Int32), Base.min((255 % Int32), opacity)), (24 % Int32)))
        if this.fill_pGDMarchingField != next && this != staticGet_EMPTY(GDMarchingField)
            this.fill_pGDMarchingField = next
            this.dirty_pGDMarchingField = true
        end
        nothing
end


function threshold(this::GDMarchingField)
        return this.threshold_pGDMarchingField
end


function cellWidth(this::GDMarchingField)
        return this.cellWidth_pGDMarchingField
end


function cellHeight(this::GDMarchingField)
        return this.cellHeight_pGDMarchingField
end


function fillOutside(this::GDMarchingField)
        return this.outside_pGDMarchingField
end


function setInterpolated(this::GDMarchingField, value)
        this.interpolated_pGDMarchingField = value
        nothing
end


function setThreshold(this::GDMarchingField, threshold)
        threshold = jAs(Float64, threshold)
        if this != staticGet_EMPTY(GDMarchingField) && this.threshold_pGDMarchingField != threshold
            this.threshold_pGDMarchingField = threshold
            this.dirty_pGDMarchingField = true
            this.hitboxesDirty_pGDMarchingField = true
        end
        nothing
end


function setFillOutside(this::GDMarchingField, value)
        if this != staticGet_EMPTY(GDMarchingField) && this.outside_pGDMarchingField != value
            this.outside_pGDMarchingField = value
            this.dirty_pGDMarchingField = true
        end
        nothing
end


function setCellSize(this::GDMarchingField, width, height)
        width = jAs(Float64, width)
        height = jAs(Float64, height)
        if this == staticGet_EMPTY(GDMarchingField) || width < 1.0 || height < 1.0 || AllBinary.isNaN(Double, width) || AllBinary.isNaN(Double, height)
            return
        end
        if width != this.cellWidth_pGDMarchingField || height != this.cellHeight_pGDMarchingField
            this.cellWidth_pGDMarchingField = width
            this.cellHeight_pGDMarchingField = height
            if this.interpolated_pGDMarchingField
                AllBinary.clear(this)
            end
            this.dirty_pGDMarchingField = true
            this.hitboxesDirty_pGDMarchingField = true
        end
        nothing
end


function valueAt(this::GDMarchingField, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        local column::Int32 = (jToInt32(jMath_floor(jDivide(x, this.cellWidth_pGDMarchingField))) % Int32)
        local row::Int32 = (jToInt32(jMath_floor(jDivide(y, this.cellHeight_pGDMarchingField))) % Int32)
        if row < (0 % Int32) || column < (0 % Int32) || row >= jArrayLength(this.values_pGDMarchingField) || column >= jArrayLength(this.values_pGDMarchingField[(0 % Int32) + 1])
            return 0.0
        end
        if !this.interpolated_pGDMarchingField
            return jAs(Float64, this.values_pGDMarchingField[row + 1][column + 1])
        end
        if row + (1 % Int32) >= AllBinary.rows(this) || column + (1 % Int32) >= AllBinary.columns(this)
            return 0.0
        end
        local gridX::Float64 = jDivide(x, this.cellWidth_pGDMarchingField)
        local gridY::Float64 = jDivide(y, this.cellHeight_pGDMarchingField)
        local weighted::Float64 = 0.0
        local total::Float64 = 0.0
        let
            local v::Int32 = row
            while v <= row + (1 % Int32)
            let
                local u::Int32 = column
                while u <= column + (1 % Int32)
                local distance::Float64 = jMath_hypot(Float64(u) - gridX, Float64(v) - gridY)
                if distance == 0.0
                    return jAs(Float64, this.values_pGDMarchingField[v + 1][u + 1])
                end
                weighted = jCompound(jAdd, weighted, jDivide(this.values_pGDMarchingField[v + 1][u + 1], distance))
                total += jDivide(1.0, distance)
                    u += Int32(1)
                end
            end
                v += Int32(1)
            end
        end
        return jDivide(weighted, total)
end


function contains(this::GDMarchingField, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        if this.interpolated_pGDMarchingField && this.outside_pGDMarchingField
            return AllBinary.valueAt(this, x, y) < this.threshold_pGDMarchingField
        end
        return AllBinary.valueAt(this, x, y) > this.threshold_pGDMarchingField
end


function initializeTerritory(this::GDMarchingField, border)
        border = jAs(Float64, border)
        if this == staticGet_EMPTY(GDMarchingField)
            return
        end
        this.territoryBorder_pGDMarchingField = border
        AllBinary.clear(this)
        AllBinary.stroke(this, (0 % Int32), (0 % Int32), this.width_pGDMarchingField, (0 % Int32), border, 1.5, false)
        AllBinary.stroke(this, this.width_pGDMarchingField, (0 % Int32), this.width_pGDMarchingField, this.height_pGDMarchingField, border, 1.5, false)
        AllBinary.stroke(this, this.width_pGDMarchingField, this.height_pGDMarchingField, (0 % Int32), this.height_pGDMarchingField, border, 1.5, false)
        AllBinary.stroke(this, (0 % Int32), this.height_pGDMarchingField, (0 % Int32), (0 % Int32), border, 1.5, false)
        AllBinary.draw(this)
        AllBinary.updateHitboxes(this)
        nothing
end


function completion(this::GDMarchingField)
        local start::Float64 = this.territoryBorder_pGDMarchingField * 1.5
        local strideX::Float64 = jDivide((Float64(this.width_pGDMarchingField) - 2.0 * start), 9.0)
        local strideY::Float64 = jDivide((Float64(this.height_pGDMarchingField) - 2.0 * start), 9.0)
        local count::Int32 = (0 % Int32)
        let
            local y::Int32 = (0 % Int32)
            while y < (10 % Int32)
            let
                local x::Int32 = (0 % Int32)
                while x < (10 % Int32)
                if AllBinary.valueAt(this, start + Float64(x) * strideX, start + Float64(y) * strideY) > 1.0
                    count += Int32(1)
                end
                    x += Int32(1)
                end
            end
                y += Int32(1)
            end
        end
        return count
end


function visit(this::GDMarchingField, x, y, threshold, fillValue, erase, count)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        threshold = jAs(Float64, threshold)
        fillValue = jAs(Float64, fillValue)
        count = jAs(Int32, count)
        if x < (0 % Int32) || x >= AllBinary.columns(this) || y < (0 % Int32) || y >= AllBinary.rows(this)
            return count
        end
        local old::Float64 = this.values_pGDMarchingField[y + 1][x + 1]
        if old == fillValue || ((erase ? old <= threshold : old >= threshold))
            return count
        end
        this.values_pGDMarchingField[y + 1][x + 1] = fillValue
        let jA = this.floodQueue_pGDMarchingField, jI = count; jA[jI + 1] = y * AllBinary.columns(this) + x; end
        return count + (1 % Int32)
end


function flood(this::GDMarchingField, originX, originY, limit, thickness, cappingRatio, erase)
        originX = jAs(Float64, originX)
        originY = jAs(Float64, originY)
        limit = jAs(Float64, limit)
        thickness = jAs(Float64, thickness)
        cappingRatio = jAs(Float64, cappingRatio)
        if this == staticGet_EMPTY(GDMarchingField)
            return
        end
        local columns::Int32 = AllBinary.columns(this)
        local rows::Int32 = AllBinary.rows(this)
        if jArrayLength(this.floodQueue_pGDMarchingField) < rows * columns
            this.floodQueue_pGDMarchingField = jNewArray(Int32, rows * columns, Int32(0))
        end
        local radius::Float64 = jDivide(thickness, this.cellWidth_pGDMarchingField)
        local fillValue::Float64 = (erase ? (0 % Int32) : Base.max(limit, radius * radius * 1024.0 * 1024.0))
        local count::Int32 = AllBinary.visit(this, jNarrow(Int32, jMath_round(jDivide(originX, this.cellWidth_pGDMarchingField))), jNarrow(Int32, jMath_round(jDivide(originY, this.cellHeight_pGDMarchingField))), limit, fillValue, erase, (0 % Int32))
        if count == (0 % Int32)
            return
        end
        let
            local i::Int32 = (0 % Int32)
            while i < count
            local x::Int32 = this.floodQueue_pGDMarchingField[i + 1] % columns
            local y::Int32 = jDivide(this.floodQueue_pGDMarchingField[i + 1], columns)
            count = AllBinary.visit(this, x - (1 % Int32), y, limit, fillValue, erase, count)
            count = AllBinary.visit(this, x + (1 % Int32), y, limit, fillValue, erase, count)
            count = AllBinary.visit(this, x, y - (1 % Int32), limit, fillValue, erase, count)
            count = AllBinary.visit(this, x, y + (1 % Int32), limit, fillValue, erase, count)
                i += Int32(1)
            end
        end
        if cappingRatio > 0.0 && thickness > 0.0
            let
                i = (0 % Int32)
                while i < count
                x = this.floodQueue_pGDMarchingField[i + 1] % columns
                y = jDivide(this.floodQueue_pGDMarchingField[i + 1], columns)
                if (x > (0 % Int32) && this.values_pGDMarchingField[y + 1][x - (1 % Int32) + 1] != fillValue) || (x + (1 % Int32) < columns && this.values_pGDMarchingField[y + 1][x + (1 % Int32) + 1] != fillValue) || (y > (0 % Int32) && this.values_pGDMarchingField[y - (1 % Int32) + 1][x + 1] != fillValue) || (y + (1 % Int32) < rows && this.values_pGDMarchingField[y + (1 % Int32) + 1][x + 1] != fillValue)
                    AllBinary.stroke(this, Float64(x) * this.cellWidth_pGDMarchingField, Float64(y) * this.cellHeight_pGDMarchingField, Float64(x) * this.cellWidth_pGDMarchingField, Float64(y) * this.cellHeight_pGDMarchingField, thickness, cappingRatio, erase)
                    this.values_pGDMarchingField[y + 1][x + 1] = fillValue
                end
                    i += Int32(1)
                end
            end
        end
        this.dirty_pGDMarchingField = true
        this.hitboxesDirty_pGDMarchingField = true
        nothing
end


function width(this::GDMarchingField)
        return this.width_pGDMarchingField
end


function height(this::GDMarchingField)
        return this.height_pGDMarchingField
end


function columns(this::GDMarchingField)
        return jArrayLength(this.values_pGDMarchingField[(0 % Int32) + 1])
end


function rows(this::GDMarchingField)
        return jArrayLength(this.values_pGDMarchingField)
end


function setGridValue(this::GDMarchingField, column, row, value)
        value = jAs(Float64, value)
        if this == staticGet_EMPTY(GDMarchingField) || column < (0 % Int32) || row < (0 % Int32) || column >= AllBinary.columns(this) || row >= AllBinary.rows(this)
            return
        end
        if this.values_pGDMarchingField[row + 1][column + 1] != value
            this.values_pGDMarchingField[row + 1][column + 1] = value
            this.dirty_pGDMarchingField = true
            this.hitboxesDirty_pGDMarchingField = true
        end
        nothing
end


function transform(this::GDMarchingField, coefficient, offset)
        coefficient = jAs(Float64, coefficient)
        offset = jAs(Float64, offset)
        if this == staticGet_EMPTY(GDMarchingField)
            return
        end
        for row in jIterable(this.values_pGDMarchingField)
            let
                local x::Int32 = (0 % Int32)
                while x < jArrayLength(row)
                row[x + 1] = (coefficient == 0.0 ? offset : coefficient * row[x + 1] + offset)
                    x += Int32(1)
                end
            end
        end
        this.dirty_pGDMarchingField = true
        this.hitboxesDirty_pGDMarchingField = true
        nothing
end


function clamp(this::GDMarchingField, minimum, maximum)
        minimum = jAs(Float64, minimum)
        maximum = jAs(Float64, maximum)
        if this == staticGet_EMPTY(GDMarchingField)
            return
        end
        for row in jIterable(this.values_pGDMarchingField)
            let
                local x::Int32 = (0 % Int32)
                while x < jArrayLength(row)
                row[x + 1] = Base.max(minimum, Base.min(maximum, row[x + 1]))
                    x += Int32(1)
                end
            end
        end
        this.dirty_pGDMarchingField = true
        this.hitboxesDirty_pGDMarchingField = true
        nothing
end


function combine(::Type{GDMarchingField}, old, value, operation)
        initializeJavaClass(GDMarchingField)
        old = jAs(Float64, old)
        value = jAs(Float64, value)
        let selector = operation
            if selector == "Addition"
                return old + value
            elseif selector == "Subtraction"
                return old - value
            elseif selector == "Multiplication"
                return old * value
            elseif selector == "Minimum"
                return jAs(Float64, Base.min(old, value))
            else
                return jAs(Float64, Base.max(old, value))
            end
        end
end


function hill(this::GDMarchingField, centerX, centerY, height, radius, opacity, cappingRatio, operation)
        centerX = jAs(Float64, centerX)
        centerY = jAs(Float64, centerY)
        height = jAs(Float64, height)
        radius = jAs(Float64, radius)
        opacity = jAs(Float64, opacity)
        cappingRatio = jAs(Float64, cappingRatio)
        if this == staticGet_EMPTY(GDMarchingField) || radius <= 0.0
            return
        end
        local peak::Float64 = Base.max((1 % Int32), height)
        local scale::Float64 = jDivide(jMath_log(peak) * this.cellWidth_pGDMarchingField * this.cellWidth_pGDMarchingField, (radius * radius))
        local reach::Float64 = radius * cappingRatio
        local firstX::Int32 = Base.max((0 % Int32), (jToInt32(jMath_floor(jDivide((centerX - reach), this.cellWidth_pGDMarchingField))) % Int32))
        local lastX::Int32 = Base.min(AllBinary.columns(this) - (1 % Int32), (jToInt32(jMath_ceil(jDivide((centerX + reach), this.cellWidth_pGDMarchingField))) % Int32))
        local firstY::Int32 = Base.max((0 % Int32), (jToInt32(jMath_floor(jDivide((centerY - reach), this.cellHeight_pGDMarchingField))) % Int32))
        local lastY::Int32 = Base.min(AllBinary.rows(this) - (1 % Int32), (jToInt32(jMath_ceil(jDivide((centerY + reach), this.cellHeight_pGDMarchingField))) % Int32))
        let
            local y::Int32 = firstY
            while y <= lastY
            local dy::Float64 = Float64(y) - jDivide(centerY, this.cellHeight_pGDMarchingField)
            let
                local x::Int32 = firstX
                while x <= lastX
                local dx::Float64 = Float64(x) - jDivide(centerX, this.cellWidth_pGDMarchingField)
                local distanceSquared::Float64 = Base.max(jDivide(1.0, Float64(((1024 % Int32) * (1024 % Int32)))), dx * dx + dy * dy)
                local strength::Float64 = opacity * peak * jMath_exp(-distanceSquared * scale)
                AllBinary.setGridValue(this, x, y, AllBinary.combine(GDMarchingField, this.values_pGDMarchingField[y + 1][x + 1], strength, operation))
                    x += Int32(1)
                end
            end
                y += Int32(1)
            end
        end
        nothing
end


function normal(this::GDMarchingField, pointX, pointY, component)
        pointX = jAs(Float64, pointX)
        pointY = jAs(Float64, pointY)
        if pointX < 0.0 || pointY < 0.0 || pointX > Float64(this.width_pGDMarchingField) || pointY > Float64(this.height_pGDMarchingField)
            return 0.0
        end
        if AllBinary.rows(this) < (3 % Int32) || AllBinary.columns(this) < (3 % Int32)
            return Float64((component == (2 % Int32) ? (1 % Int32) : (0 % Int32)))
        end
        local gridX::Float64 = Base.max((1 % Int32), Base.min(AllBinary.columns(this) - (2 % Int32), jDivide(pointX, this.cellWidth_pGDMarchingField)))
        local gridY::Float64 = Base.max((1 % Int32), Base.min(AllBinary.rows(this) - (2 % Int32), jDivide(pointY, this.cellHeight_pGDMarchingField)))
        local column::Int32 = (jToInt32(gridX) % Int32)
        local row::Int32 = (jToInt32(gridY) % Int32)
        local nx::Float64 = 0.0
        local ny::Float64 = 0.0
        local nz::Float64 = 0.0
        let
            local y::Int32 = row
            while Float64(y) <= jMath_ceil(gridY)
            let
                local x::Int32 = column
                while Float64(x) <= jMath_ceil(gridX)
                local z::Float64 = this.values_pGDMarchingField[y + 1][x + 1]
                local left::Float64 = jSub(this.values_pGDMarchingField[y + 1][x - (1 % Int32) + 1], z)
                local right::Float64 = jSub(this.values_pGDMarchingField[y + 1][x + (1 % Int32) + 1], z)
                local top::Float64 = jSub(this.values_pGDMarchingField[y - (1 % Int32) + 1][x + 1], z)
                local bottom::Float64 = jSub(this.values_pGDMarchingField[y + (1 % Int32) + 1][x + 1], z)
                local l::Float64 = jDivide(1.0, jMath_hypot((1 % Int32), left))
                local r::Float64 = jDivide(1.0, jMath_hypot((1 % Int32), right))
                local t::Float64 = jDivide(1.0, jMath_hypot((1 % Int32), top))
                local b::Float64 = jDivide(1.0, jMath_hypot((1 % Int32), bottom))
                local distance::Float64 = jMath_hypot(gridX - Float64(x), gridY - Float64(y))
                local weight::Float64 = (distance == 0.0 ? 1.0 : jDivide(1.0, distance))
                nx += (left * l - right * r) * (t + b) * weight
                ny += (top * t - bottom * b) * (l + r) * weight
                nz += (l + r) * (t + b) * weight
                    x += Int32(1)
                end
            end
                y += Int32(1)
            end
        end
        local length::Float64 = jMath_sqrt(nx * nx + ny * ny + nz * nz)
        if length == 0.0
            return Float64((component == (2 % Int32) ? (1 % Int32) : (0 % Int32)))
        end
        return jDivide(((component == (0 % Int32) ? nx : (component == (1 % Int32) ? ny : nz))), length)
end


function merge(this::GDMarchingField, source::jOverloadType(:GDMarchingField), operation)
        if this == staticGet_EMPTY(GDMarchingField) || source === staticGet_EMPTY(GDMarchingField)
            return
        end
        local rows::Int32 = Base.min(jArrayLength(this.values_pGDMarchingField), jArrayLength(source.values_pGDMarchingField))
        local columns::Int32 = Base.min(jArrayLength(this.values_pGDMarchingField[(0 % Int32) + 1]), jArrayLength(source.values_pGDMarchingField[(0 % Int32) + 1]))
        let
            local row::Int32 = (0 % Int32)
            while row < rows
            local output = jArrayLocal(Float64, this.values_pGDMarchingField[row + 1])
            local input = jArrayLocal(Float64, source.values_pGDMarchingField[row + 1])
            let
                local column::Int32 = (0 % Int32)
                while column < columns
                local old::Float64 = output[column + 1]
                local value::Float64 = input[column + 1]
                output[column + 1] = AllBinary.combine(GDMarchingField, old, value, operation)
                if output[column + 1] != old
                    this.dirty_pGDMarchingField = true
                    this.hitboxesDirty_pGDMarchingField = true
                end
                    column += Int32(1)
                end
            end
                row += Int32(1)
            end
        end
        nothing
end


function clear(this::GDMarchingField)
        local columns::Int32 = (1 % Int32) + (jToInt32(jMath_ceil(jDivide(Float64(this.width_pGDMarchingField), this.cellWidth_pGDMarchingField))) % Int32)
        local rows::Int32 = (1 % Int32) + (jToInt32(jMath_ceil(jDivide(Float64(this.height_pGDMarchingField), this.cellHeight_pGDMarchingField))) % Int32)
        if jArrayLength(this.values_pGDMarchingField) != rows || jArrayLength(this.values_pGDMarchingField[(0 % Int32) + 1]) != columns
            this.values_pGDMarchingField = jNewGrid(Float64, 0.0, rows, columns)
        else
            for row in jIterable(this.values_pGDMarchingField)
                AllBinary.fill(Arrays, row, 0.0)
            end
        end
        this.dirty_pGDMarchingField = true
        this.hitboxesDirty_pGDMarchingField = true
        nothing
end


function initGDMarchingField(this::GDMarchingField, width, height, cellWidth, cellHeight)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        cellWidth = jAs(Int32, cellWidth)
        cellHeight = jAs(Int32, cellHeight)
        initFieldsGDMarchingField(this)
        this.width_pGDMarchingField = width
        this.height_pGDMarchingField = height
        this.cellWidth_pGDMarchingField = Base.max((1 % Int32), cellWidth)
        this.cellHeight_pGDMarchingField = Base.max((1 % Int32), cellHeight)
        this.values_pGDMarchingField = jNewGrid(Float64, 0.0, (1 % Int32) + (jToInt32(jMath_ceil(jDivide(Float64(height), this.cellHeight_pGDMarchingField))) % Int32), (1 % Int32) + (jToInt32(jMath_ceil(jDivide(Float64(width), this.cellWidth_pGDMarchingField))) % Int32))
        nothing
end

function newGDMarchingField(width, height, cellWidth, cellHeight)
    initializeJavaClass(GDMarchingField)
    this = GDMarchingField()
    initGDMarchingField(this, width, height, cellWidth, cellHeight)
    this
end


function stroke(this::GDMarchingField, startX, startY, endX, endY, radius, cap, erase)
        startX = jAs(Float64, startX)
        startY = jAs(Float64, startY)
        endX = jAs(Float64, endX)
        endY = jAs(Float64, endY)
        radius = jAs(Float64, radius)
        cap = jAs(Float64, cap)
        AllBinary.stroke(this, startX, startY, endX, endY, radius, cap, erase, false)
        nothing
end


function stroke(this::GDMarchingField, startX, startY, endX, endY, radius, cap, erase, additive)
        startX = jAs(Float64, startX)
        startY = jAs(Float64, startY)
        endX = jAs(Float64, endX)
        endY = jAs(Float64, endY)
        radius = jAs(Float64, radius)
        cap = jAs(Float64, cap)
        if radius <= 0.0 || this == staticGet_EMPTY(GDMarchingField)
            return
        end
        local dx::Float64 = endX - startX
        local dy::Float64 = endY - startY
        local length2::Float64 = dx * dx + dy * dy
        local r2::Float64 = radius * radius
        local reach::Float64 = (cap <= 0.0 ? staticGet_POSITIVE_INFINITY(Double) : cap * radius)
        local firstX::Int32 = Base.max((0 % Int32), (jToInt32(jMath_ceil(jDivide((jSub(Base.min(startX, endX), reach)), this.cellWidth_pGDMarchingField))) % Int32))
        local lastX::Int32 = Base.min(jArrayLength(this.values_pGDMarchingField[(0 % Int32) + 1]) - (1 % Int32), (jToInt32(jMath_floor(jDivide((jAdd(Base.max(startX, endX), reach)), this.cellWidth_pGDMarchingField))) % Int32))
        local firstY::Int32 = Base.max((0 % Int32), (jToInt32(jMath_ceil(jDivide((jSub(Base.min(startY, endY), reach)), this.cellHeight_pGDMarchingField))) % Int32))
        local lastY::Int32 = Base.min(jArrayLength(this.values_pGDMarchingField) - (1 % Int32), (jToInt32(jMath_floor(jDivide((jAdd(Base.max(startY, endY), reach)), this.cellHeight_pGDMarchingField))) % Int32))
        let
            local row::Int32 = firstY
            while row <= lastY
            local y::Float64 = Float64(row) * this.cellHeight_pGDMarchingField - startY
            let
                local col::Int32 = firstX
                while col <= lastX
                local x::Float64 = Float64(col) * this.cellWidth_pGDMarchingField - startX
                local t::Float64 = (length2 == 0.0 ? (0 % Int32) : Base.max((0 % Int32), Base.min((1 % Int32), jDivide((x * dx + y * dy), length2))))
                local a::Float64 = x - t * dx
                local b::Float64 = y - t * dy
                local d2::Float64 = a * a + b * b
                if cap > 0.0 && d2 > cap * cap * r2
                    @goto jNext20
                end
                local old::Float64 = this.values_pGDMarchingField[row + 1][col + 1]
                local strength::Float64 = jDivide(r2, Base.max(d2, 0.000001))
                local value::Float64 = (erase ? Base.min(old, jDivide(d2, r2)) : (additive ? old + strength : Base.max(old, strength)))
                if old != value
                    this.values_pGDMarchingField[row + 1][col + 1] = value
                    this.dirty_pGDMarchingField = true
                    this.hitboxesDirty_pGDMarchingField = true
                end
                    @label jNext20
                    col += Int32(1)
                end
            end
                row += Int32(1)
            end
        end
        nothing
end


function spans(this::GDMarchingField, vertical)
        local across::Int32 = (vertical ? this.height_pGDMarchingField : this.width_pGDMarchingField)
        local along::Int32 = (vertical ? this.width_pGDMarchingField : this.height_pGDMarchingField)
        local step::Float64 = (vertical ? this.cellHeight_pGDMarchingField : this.cellWidth_pGDMarchingField)
        local stride::Float64 = (vertical ? this.cellWidth_pGDMarchingField : this.cellHeight_pGDMarchingField)
        local axis::Int32 = (vertical ? (1 % Int32) : (0 % Int32))
        local cells::Int32 = ((vertical ? jArrayLength(this.values_pGDMarchingField) : jArrayLength(this.values_pGDMarchingField[(0 % Int32) + 1]))) - (1 % Int32)
        local strips::Int32 = ((vertical ? jArrayLength(this.values_pGDMarchingField[(0 % Int32) + 1]) : jArrayLength(this.values_pGDMarchingField))) - (1 % Int32)
        local inverse::Bool = !vertical && this.outside_pGDMarchingField
        local result = jArrayLocal(Int32, jNewArray(Int32, (128 % Int32), Int32(0)))
        local size::Int32 = (0 % Int32)
        let
            local offset::Int32 = (0 % Int32)
            while offset < along
            local index::Int32 = (jToInt32((jDivide(Float64(offset), stride))) % Int32)
            if index >= strips
                break
            end
            local fraction::Float64 = Base.min((1 % Int32), jDivide((Float64(offset) % stride + 0.5), stride))
            local start::Int32 = -(1 % Int32)
            local previous::Float64 = 0.0
            local wasInside::Bool = false
            let
                local i::Int32 = (0 % Int32)
                while i <= cells
                local lo::Float64 = (vertical ? this.values_pGDMarchingField[i + 1][index + 1] : this.values_pGDMarchingField[index + 1][i + 1])
                local hi::Float64 = (vertical ? this.values_pGDMarchingField[i + 1][index + (1 % Int32) + 1] : this.values_pGDMarchingField[index + (1 % Int32) + 1][i + 1])
                local value::Float64 = lo + (hi - lo) * fraction
                local inside::Bool = inverse != (value >= this.threshold_pGDMarchingField)
                if inside != wasInside || (inside && i == cells)
                    local edge::Int32 = Int32(0)
                    if inside && wasInside
                        edge = across
                    elseif i == (0 % Int32)
                        edge = (0 % Int32)
                    else
                        edge = Base.min(across, jNarrow(Int32, jMath_round((Float64(i - (1 % Int32)) + jDivide((this.threshold_pGDMarchingField - previous), (value - previous))) * step)))
                    end
                    if inside && !wasInside
                        start = edge
                    end
                    wasInside = inside
                    if !inside || i == cells
                        if size + (4 % Int32) > jArrayLength(result)
                            result = AllBinary.copyOf(Arrays, result, jArrayLength(result) * (2 % Int32))
                        end
                        local end_::Int32 = (inside ? across : edge)
                        local thickness::Int32 = Base.min((2 % Int32), along - offset)
                        if end_ == start
                            previous = value
                            @goto jNext22
                        end
                        if size >= (4 % Int32) && result[size - (4 % Int32) + axis + 1] == start && result[size - (2 % Int32) + axis + 1] == end_ - start && result[size - (3 % Int32) - axis + 1] + result[size - (1 % Int32) - axis + 1] == offset
                            result[size - (1 % Int32) - axis + 1] += thickness
                            previous = value
                            @goto jNext22
                        end
                        result[(let old = size; size += Int32(1); old end) + 1] = (vertical ? offset : start)
                        result[(let old = size; size += Int32(1); old end) + 1] = (vertical ? start : offset)
                        result[(let old = size; size += Int32(1); old end) + 1] = (vertical ? thickness : end_ - start)
                        result[(let old = size; size += Int32(1); old end) + 1] = (vertical ? end_ - start : thickness)
                    end
                end
                previous = value
                    @label jNext22
                    i += Int32(1)
                end
            end
                offset += (2 % Int32)
            end
        end
        return AllBinary.copyOf(Arrays, result, size)
end


function draw(this::GDMarchingField)
        if this.dirty_pGDMarchingField
            this.runs_pGDMarchingField = AllBinary.spans(this, false)
            if jArrayLength(this.pixels_pGDMarchingField) > (0 % Int32)
                AllBinary.fill(Arrays, this.pixels_pGDMarchingField, (0 % Int32))
                this.firstRow_pGDMarchingField = this.height_pGDMarchingField
                this.lastRow_pGDMarchingField = (0 % Int32)
                let
                    local i::Int32 = (0 % Int32)
                    while i < jArrayLength(this.runs_pGDMarchingField)
                    local top::Int32 = this.runs_pGDMarchingField[i + (1 % Int32) + 1]
                    local bottom::Int32 = top + this.runs_pGDMarchingField[i + (3 % Int32) + 1]
                    this.firstRow_pGDMarchingField = Base.min(this.firstRow_pGDMarchingField, top)
                    this.lastRow_pGDMarchingField = Base.max(this.lastRow_pGDMarchingField, bottom)
                    let
                        local y::Int32 = top
                        while y < bottom
                        local start::Int32 = this.width_pGDMarchingField * y + this.runs_pGDMarchingField[i + 1]
                        AllBinary.fill(Arrays, this.pixels_pGDMarchingField, start, start + this.runs_pGDMarchingField[i + (2 % Int32) + 1], this.fill_pGDMarchingField)
                            y += Int32(1)
                        end
                    end
                        i += (4 % Int32)
                    end
                end
            end
            this.dirty_pGDMarchingField = false
        end
        nothing
end


function updateHitboxes(this::GDMarchingField)
        if this.hitboxesDirty_pGDMarchingField
            this.bounds_pGDMarchingField = AllBinary.spans(this, true)
            this.hitboxesDirty_pGDMarchingField = false
        end
        nothing
end


function hitboxes(this::GDMarchingField)
        return this.bounds_pGDMarchingField
end


function paintFill(this::GDMarchingField, graphics::jOverloadType(:Graphics))
        if this.lastRow_pGDMarchingField > this.firstRow_pGDMarchingField
            AllBinary.drawRGB(graphics, this.pixels_pGDMarchingField, this.firstRow_pGDMarchingField * this.width_pGDMarchingField, this.width_pGDMarchingField, (0 % Int32), this.firstRow_pGDMarchingField, this.width_pGDMarchingField, this.lastRow_pGDMarchingField - this.firstRow_pGDMarchingField, true)
        end
        nothing
end


function paint(this::GDMarchingField, graphics::jOverloadType(:Graphics), image::jOverloadType(:GDWorldImage), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local spans = jArrayLocal(Int32, this.runs_pGDMarchingField)
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(spans)
            AllBinary.region(image, graphics, x, y, spans[i + 1], spans[i + (1 % Int32) + 1], spans[i + (2 % Int32) + 1], spans[i + (3 % Int32) + 1])
                i += (4 % Int32)
            end
        end
        nothing
end

