# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import javax.microedition.lcdui.Graphics
# java-import java.util.ArrayList
# java-import java.util.Collections
# java-import java.util.PriorityQueue
# java-import java.util.WeakHashMap
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.util.BasicArrayList
# java-interfaces GridNavigation Navigation
# java-interfaces GridNavigationFactory NavigationFactory
# java-interfaces Node Comparable

# Cell paths with rectangular obstacle costs, in layer coordinates. 
mutable struct GDPathMotion <: JObject
    provider_pGDPathMotion::Any
    obstacles_pGDPathMotion::Any
    speedLimits_pGDPathMotion::Any
    grids_pGDPathMotion::Any
    routes_pGDPathMotion::Any
    navigationCells_pGDPathMotion::Any
    originX_pGDPathMotion::Int32
    originY_pGDPathMotion::Int32
    columns_pGDPathMotion::Int32
    rows_pGDPathMotion::Int32
    cellWidth_pGDPathMotion::Int32
    cellHeight_pGDPathMotion::Int32
    navigationObstacles_pGDPathMotion::Any
    GDPathMotion() = new(nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), nothing)
end

const GDPathMotion_GRIDValue = Ref{Any}(nothing)
const GDPathMotion_GRIDSet = Ref(false)
function staticGet_GRID(::Type{GDPathMotion})
    initializeJavaClass(GDPathMotion)
    if !GDPathMotion_GRIDSet[]
        GDPathMotion_GRIDSet[] = true
        GDPathMotion_GRIDValue[] = AllBinary.newGridNavigation()
    end
    GDPathMotion_GRIDValue[]
end
function staticSet_GRID(::Type{GDPathMotion}, value)
    initializeJavaClass(GDPathMotion)
    GDPathMotion_GRIDSet[] = true
    GDPathMotion_GRIDValue[] = value
end
const GDPathMotion_factoryValue = Ref{Any}(nothing)
const GDPathMotion_factorySet = Ref(false)
function staticGet_factory(::Type{GDPathMotion})
    initializeJavaClass(GDPathMotion)
    if !GDPathMotion_factorySet[]
        GDPathMotion_factorySet[] = true
        GDPathMotion_factoryValue[] = AllBinary.newGridNavigationFactory()
    end
    GDPathMotion_factoryValue[]
end
function staticSet_factory(::Type{GDPathMotion}, value)
    initializeJavaClass(GDPathMotion)
    GDPathMotion_factorySet[] = true
    GDPathMotion_factoryValue[] = value
end
const GDPathMotion_EMPTYValue = Ref{Any}(nothing)
const GDPathMotion_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDPathMotion})
    initializeJavaClass(GDPathMotion)
    if !GDPathMotion_EMPTYSet[]
        GDPathMotion_EMPTYSet[] = true
        GDPathMotion_EMPTYValue[] = AllBinary.newGDPathMotion()
    end
    GDPathMotion_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDPathMotion}, value)
    initializeJavaClass(GDPathMotion)
    GDPathMotion_EMPTYSet[] = true
    GDPathMotion_EMPTYValue[] = value
end
const GDPathMotion_javaInit = JClassInit()
function initializeJavaClass(::Type{GDPathMotion})
    GDPathMotion_javaInit.state[] == 2 && return nothing
    jInitialize!(GDPathMotion_javaInit, GDPathMotion) do
        GDPathMotion_GRIDValue[] = nothing
        GDPathMotion_GRIDSet[] = true
        GDPathMotion_factoryValue[] = nothing
        GDPathMotion_factorySet[] = true
        GDPathMotion_EMPTYValue[] = nothing
        GDPathMotion_EMPTYSet[] = true
        GDPathMotion_GRIDValue[] = AllBinary.newGridNavigation()
        GDPathMotion_factoryValue[] = AllBinary.newGridNavigationFactory()
        GDPathMotion_EMPTYValue[] = AllBinary.newGDPathMotion()
    end
    nothing
end


function initFieldsGDPathMotion(this::GDPathMotion)
    this.provider_pGDPathMotion = staticGet_GRID(GDPathMotion)
    this.obstacles_pGDPathMotion = AllBinary.newArrayList()
    this.speedLimits_pGDPathMotion = AllBinary.newWeakHashMap()
    this.grids_pGDPathMotion = AllBinary.newWeakHashMap()
    this.routes_pGDPathMotion = AllBinary.newWeakHashMap()
    this.navigationCells_pGDPathMotion = ""
    
    
    
    
    
    
    this.navigationObstacles_pGDPathMotion = ""
    nothing
end

function initGDPathMotion(this::GDPathMotion)
    initFieldsGDPathMotion(this)
end

function newGDPathMotion()
    initializeJavaClass(GDPathMotion)
    this = GDPathMotion()
    initGDPathMotion(this)
    this
end


function registerNavigation(::Type{GDPathMotion}, factory::jOverloadType(:NavigationFactory))
        initializeJavaClass(GDPathMotion)
        staticSet_factory(GDPathMotion, factory)
        nothing
end


function movingAround(this::GDPathMotion, layer::jOverloadType(:GDGameLayer), angle, tolerance)
        angle = jAs(Float64, angle)
        tolerance = jAs(Float64, tolerance)
        local route = AllBinary.get(this.routes_pGDPathMotion, layer)
        return route !== nothing && route.speed > (0 % Int32) && Base.abs(jMath_IEEEremainder(jSub(route.heading, angle), (360 % Int32))) <= tolerance
end


function speed(this::GDPathMotion, layer::jOverloadType(:GDGameLayer))
        local route = AllBinary.get(this.routes_pGDPathMotion, layer)
        return jAs(Float64, (route === nothing ? jConditionalAs(0.0, jConditionalType(Float64, jFieldType(route, :speed))) : jConditionalAs(route.speed, jConditionalType(Float64, jFieldType(route, :speed)))))
end


function found(this::GDPathMotion, layer::jOverloadType(:GDGameLayer))
        local route = AllBinary.get(this.routes_pGDPathMotion, layer)
        return route !== nothing && !route.pending && !route.failedRefresh && !AllBinary.isEmpty(route.points)
end


function paint(this::GDPathMotion, layer::jOverloadType(:GDGameLayer), graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local route = AllBinary.get(this.routes_pGDPathMotion, layer)
        if route === nothing || route.pending
            return
        end
        local previous::Int32 = AllBinary.getColor(graphics)
        AllBinary.setColor(graphics, (0x4a4a4a % Int32))
        local startX::Int32 = jAdd(x, jDivide(layer.gdObject.width, (2 % Int32)))
        local startY::Int32 = jAdd(y, jDivide(layer.gdObject.height, (2 % Int32)))
        let
            local index::Int32 = route.next
            while index < AllBinary.size(route.points)
            local node = jArrayLocal(Int32, AllBinary.get(route.points, index))
            local nextX::Int32 = jAdd(jSub(x + node[(0 % Int32) + 1], AllBinary.X(layer.gdObject)), jDivide(layer.gdObject.width, (2 % Int32)))
            local nextY::Int32 = jAdd(jSub(y + node[(1 % Int32) + 1], AllBinary.Y(layer.gdObject)), jDivide(layer.gdObject.height, (2 % Int32)))
            AllBinary.drawLine(graphics, startX, startY, nextX, nextY)
            AllBinary.drawLine(graphics, startX, startY + (1 % Int32), nextX, nextY + (1 % Int32))
            startX = nextX
            startY = nextY
                index += Int32(1)
            end
        end
        AllBinary.setColor(graphics, previous)
        nothing
end


function limit(this::GDPathMotion, layer::jOverloadType(:GDGameLayer))
        return jAs(Float64, AllBinary.getOrDefault(this.speedLimits_pGDPathMotion, layer, 0.0))
end


function setSpeedLimit(this::GDPathMotion, layer::jOverloadType(:GDGameLayer), limit)
        limit = jAs(Float64, limit)
        AllBinary.put(this.speedLimits_pGDPathMotion, layer, Base.max((0 % Int32), limit))
        nothing
end


function containsObstacle(this::GDPathMotion, obstacle::jOverloadType(:GDGameLayer))
        return !Base.isempty(this.navigationCells_pGDPathMotion) && jContains(this.navigationObstacles_pGDPathMotion, jstr(jstr("|") * jstr(obstacle.gdObject.name)) * jstr("|"))
end


function traversable(this::GDPathMotion, x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        return AllBinary.cost(this, x, y, (0 % Int32), (0 % Int32)) > 0.0
end


function setNavigation(this::GDPathMotion, cells, x, y, width, height, cellWidth, cellHeight, obstacles)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        if this.columns_pGDPathMotion == width && this.rows_pGDPathMotion == height && this.originX_pGDPathMotion == x && this.originY_pGDPathMotion == y && this.cellWidth_pGDPathMotion == cellWidth && this.cellHeight_pGDPathMotion == cellHeight && (this.navigationCells_pGDPathMotion == cells) && (this.navigationObstacles_pGDPathMotion == obstacles)
            return
        end
        if jLength(cells) != width * height || cellWidth < (1 % Int32) || cellHeight < (1 % Int32)
            throw(jNewException("IllegalArgumentException", "Invalid scene navigation dimensions"))
        end
        this.provider_pGDPathMotion = AllBinary.bake(staticGet_factory(GDPathMotion), cells, width, height)
        this.navigationCells_pGDPathMotion = cells
        this.navigationObstacles_pGDPathMotion = obstacles
        this.originX_pGDPathMotion = x
        this.originY_pGDPathMotion = y
        this.columns_pGDPathMotion = width
        this.rows_pGDPathMotion = height
        this.cellWidth_pGDPathMotion = cellWidth
        this.cellHeight_pGDPathMotion = cellHeight
        nothing
end


function distanceSquared(this::GDPathMotion, layer::jOverloadType(:GDGameLayer))
        local route = AllBinary.get(this.routes_pGDPathMotion, layer)
        if route === nothing
            return (0 % Int32)
        end
        local dx::Float64 = jSub(AllBinary.X(layer.gdObject), route.targetX)
        local dy::Float64 = jSub(AllBinary.Y(layer.gdObject), route.targetY)
        return (jToInt32((dx * dx + dy * dy)) % Int32)
end


function moving(this::GDPathMotion, layer::jOverloadType(:GDGameLayer))
        return AllBinary.found(this, layer) && AllBinary.speed(this, layer) > 0.0
end


function reached(this::GDPathMotion, layer::jOverloadType(:GDGameLayer))
        return !AllBinary.containsKey(this.routes_pGDPathMotion, layer)
end


function stepNavigation(this::GDPathMotion, layer::jOverloadType(:GDGameLayer), state::jOverloadType(:GDInstructionState), behavior, elapsed, speed, acceleration, rotate, rotation, offset, prefix, directions, directionOffset)
        elapsed = jAs(Int64, elapsed)
        speed = jAs(Float64, speed)
        acceleration = jAs(Float64, acceleration)
        rotation = jAs(Float64, rotation)
        offset = jAs(Float64, offset)
        directions = jAs(Int32, directions)
        directionOffset = jAs(Float64, directionOffset)
        if !AllBinary.enabled(state, layer, behavior)
            AllBinary.remove(this.routes_pGDPathMotion, layer)
            return
        end
        local width::Int32 = Base.max((1 % Int32), this.cellWidth_pGDPathMotion)
        local height::Int32 = Base.max((1 % Int32), this.cellHeight_pGDPathMotion)
        AllBinary.step(this, layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, (0 % Int32), this.originX_pGDPathMotion, this.originY_pGDPathMotion)
        if !AllBinary.moving(this, layer) || directions <= (0 % Int32) || Base.isempty(prefix)
            return
        end
        local route = AllBinary.get(this.routes_pGDPathMotion, layer)
        local angle::Float64 = jSub(route.heading, directionOffset)
        local direction::Int32 = jMath_floorMod(jNarrow(Int32, jMath_round(jDivide(angle * Float64(directions), 360.0))), directions)
        local animation = AllBinary.getAnimation(layer.gdObject, jstr(prefix) * jstr(direction))
        if AllBinary.setAnimation(layer.gdObject, animation)
            AllBinary.resetAnimation(layer)
        end
        nothing
end


function clear(this::GDPathMotion)
        this.provider_pGDPathMotion = staticGet_GRID(GDPathMotion)
        this.navigationCells_pGDPathMotion = ""
        AllBinary.clear(this.obstacles_pGDPathMotion)
        AllBinary.clear(this.speedLimits_pGDPathMotion)
        AllBinary.clear(this.grids_pGDPathMotion)
        AllBinary.clear(this.routes_pGDPathMotion)
        nothing
end


function beginFrame(this::GDPathMotion)
        AllBinary.clear(this.obstacles_pGDPathMotion)
        nothing
end


function obstacles(this::GDPathMotion, objects::jOverloadType(:BasicArrayList), blocked, cost)
        cost = jAs(Float64, cost)
        AllBinary.add(this.obstacles_pGDPathMotion, AllBinary.newObstacle(objects, (blocked ? -(1 % Int32) : Base.max((1 % Int32), cost))))
        nothing
end


function destination(this::GDPathMotion, layer::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local previous = AllBinary.get(this.routes_pGDPathMotion, layer)
        if previous !== nothing && previous.targetX == x && previous.targetY == y
            previous.failedRefresh = false
            return
        end
        local route = AllBinary.newRoute(layer.gdObject, x, y)
        if previous !== nothing && jMath_round(previous.x) == AllBinary.X(layer.gdObject) && jMath_round(previous.y) == AllBinary.Y(layer.gdObject)
            route.x = previous.x
            route.y = previous.y
            route.speed = previous.speed
            route.angle = previous.angle
            route.heading = previous.heading
        end
        AllBinary.put(this.routes_pGDPathMotion, layer, route)
        local grid = jArrayLocal(Int32, AllBinary.get(this.grids_pGDPathMotion, layer))
        if grid !== nothing
            AllBinary.plan(this, route, layer, grid[(0 % Int32) + 1], grid[(1 % Int32) + 1], grid[(2 % Int32) + 1] != (0 % Int32), grid[(3 % Int32) + 1], grid[(4 % Int32) + 1], grid[(5 % Int32) + 1])
            if AllBinary.isEmpty(route.points) && previous !== nothing && previous.next < AllBinary.size(previous.points) && jMath_round(previous.x) == AllBinary.X(layer.gdObject) && jMath_round(previous.y) == AllBinary.Y(layer.gdObject)
                previous.failedRefresh = true
                AllBinary.put(this.routes_pGDPathMotion, layer, previous)
            end
        end
        nothing
end


function cellCost(this::GDPathMotion, costs, index, x, y, borderX, borderY)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        borderX = jAs(Int32, borderX)
        borderY = jAs(Int32, borderY)
        if costs[index + 1] == 0.0
            costs[index + 1] = AllBinary.cost(this, x, y, borderX, borderY)
        end
        return costs[index + 1]
end


function cost(this::GDPathMotion, x, y, borderX, borderY)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        borderX = jAs(Int32, borderX)
        borderY = jAs(Int32, borderY)
        if !Base.isempty(this.navigationCells_pGDPathMotion)
            local col::Int32 = jMath_floorDiv(x - this.originX_pGDPathMotion, this.cellWidth_pGDPathMotion)
            local row::Int32 = jMath_floorDiv(y - this.originY_pGDPathMotion, this.cellHeight_pGDPathMotion)
            if col < (0 % Int32) || row < (0 % Int32) || col >= this.columns_pGDPathMotion || row >= this.rows_pGDPathMotion
                return Float64(-(1 % Int32))
            end
            return Float64((jCharAt(this.navigationCells_pGDPathMotion, row * this.columns_pGDPathMotion + col) == UInt16('1') ? -(1 % Int32) : (1 % Int32)))
        end
        local rate::Float64 = 1.0
        for set in jIterable(this.obstacles_pGDPathMotion)
            let
                local i::Int32 = (0 % Int32)
                while i < AllBinary.size(set.objects)
                local obstacle = (AllBinary.get(set.objects, i))
                if AllBinary.isDestroyed(obstacle)
                    @goto jNext3
                end
                local obj = obstacle.gdObject
                if x >= jSub(AllBinary.X(obj), borderX) && x < jAdd(jAdd(AllBinary.X(obj), obj.width), borderX) && y >= jSub(AllBinary.Y(obj), borderY) && y < jAdd(jAdd(AllBinary.Y(obj), obj.height), borderY)
                    if set.cost < (0 % Int32)
                        return Float64(-(1 % Int32))
                    end
                    rate = Base.max(rate, set.cost)
                end
                    @label jNext3
                    i += Int32(1)
                end
            end
        end
        return rate
end


function plan(this::GDPathMotion, route::jOverloadType(:Route), layer::jOverloadType(:GDGameLayer), width, height, diagonal, border, offsetX, offsetY)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        border = jAs(Int32, border)
        offsetX = jAs(Int32, offsetX)
        offsetY = jAs(Int32, offsetY)
        route.pending = false
        local obj = layer.gdObject
        if this.provider_pGDPathMotion !== staticGet_GRID(GDPathMotion)
            AllBinary.findRoute(this, AllBinary.X(obj), AllBinary.Y(obj), route.targetX, route.targetY, route.points)
            return
        end
        local halfWidth::Int32 = (AllBinary.hasPathOrigin(layer) || !Base.isempty(this.navigationCells_pGDPathMotion) ? (0 % Int32) : jDivide(obj.width, (2 % Int32)))
        local halfHeight::Int32 = (AllBinary.hasPathOrigin(layer) || !Base.isempty(this.navigationCells_pGDPathMotion) ? (0 % Int32) : jDivide(obj.height, (2 % Int32)))
        local borderX::Int32 = halfWidth + border
        local borderY::Int32 = halfHeight + border
        local sx::Int32 = jMath_floorDiv(jSub(jAdd(AllBinary.X(obj), halfWidth), offsetX), width)
        local sy::Int32 = jMath_floorDiv(jSub(jAdd(AllBinary.Y(obj), halfHeight), offsetY), height)
        local tx::Int32 = jMath_floorDiv(jSub(jAdd(route.targetX, halfWidth), offsetX), width)
        local ty::Int32 = jMath_floorDiv(jSub(jAdd(route.targetY, halfHeight), offsetY), height)
        if (sx != tx || sy != ty) && AllBinary.cost(this, offsetX + tx * width + jDivide(width, (2 % Int32)), offsetY + ty * height + jDivide(height, (2 % Int32)), borderX, borderY) < 0.0
            return
        end
        local left::Int32 = jSub(Base.min(sx, tx), (32 % Int32))
        local top::Int32 = jSub(Base.min(sy, ty), (32 % Int32))
        local cols::Int32 = jAdd(Base.abs(tx - sx), (65 % Int32))
        local rows::Int32 = jAdd(Base.abs(ty - sy), (65 % Int32))
        if cols < (1 % Int32) || rows < (1 % Int32) || jNarrow(Int64, cols) * jNarrow(Int64, rows) > Int64(1000000)
            return
        end
        local size::Int32 = cols * rows
        local start::Int32 = (sy - top) * cols + sx - left
        local end_::Int32 = (ty - top) * cols + tx - left
        local distances = jArrayLocal(Float64, jNewArray(Float64, size, 0.0))
        local costs = jArrayLocal(Float64, jNewArray(Float64, size, 0.0))
        local parent = jArrayLocal(Int32, jNewArray(Int32, size, Int32(0)))
        local visited = jArrayLocal(Bool, jNewArray(Bool, size, false))
        local queue = AllBinary.newPriorityQueue()
        AllBinary.add(queue, AllBinary.newNode(start, (0 % Int32)))
        while !AllBinary.isEmpty(queue)
            local id::Int32 = AllBinary.remove(queue).id
            if visited[id + 1]
                continue
            end
            visited[id + 1] = true
            if id == end_
                break
            end
            local x::Int32 = id % cols
            local y::Int32 = jDivide(id, cols)
            let
                local dy::Int32 = -(1 % Int32)
                while dy <= (1 % Int32)
                let
                    local dx::Int32 = -(1 % Int32)
                    while dx <= (1 % Int32)
                    if (!diagonal && dx * dy != (0 % Int32)) || x + dx < (0 % Int32) || x + dx >= cols || y + dy < (0 % Int32) || y + dy >= rows
                        @goto jNext6
                    end
                    local next::Int32 = id + dx + dy * cols
                    if visited[next + 1]
                        @goto jNext6
                    end
                    local px::Int32 = offsetX + (x + dx + left) * width + jDivide(width, (2 % Int32))
                    local py::Int32 = offsetY + (y + dy + top) * height + jDivide(height, (2 % Int32))
                    local cost::Float64 = AllBinary.cellCost(this, costs, next, px, py, borderX, borderY)
                    if cost < 0.0 || (dx * dy != (0 % Int32) && (AllBinary.cellCost(this, costs, next - dx, px - dx * width, py, borderX, borderY) < 0.0 || AllBinary.cellCost(this, costs, next - dy * cols, px, py - dy * height, borderX, borderY) < 0.0))
                        @goto jNext6
                    end
                    local d::Float64 = distances[id + 1] + jMath_hypot(dx * width, dy * height) * cost
                    if distances[next + 1] != 0.0 && distances[next + 1] <= d
                        @goto jNext6
                    end
                    distances[next + 1] = d
                    parent[next + 1] = id
                    AllBinary.add(queue, AllBinary.newNode(next, d + jMath_hypot((tx - x - dx - left) * width, (ty - y - dy - top) * height)))
                        @label jNext6
                        dx += Int32(1)
                    end
                end
                    dy += Int32(1)
                end
            end
        end
        if !visited[end_ + 1]
            return
        end
        AllBinary.add(route.points, Int32[route.targetX, route.targetY])
        if end_ != start
            let
                local v::Int32 = parent[end_ + 1]
                while v != start
                AllBinary.add(route.points, Int32[offsetX + (v % cols + left) * width + jDivide(width, (2 % Int32)) - halfWidth, offsetY + (jDivide(v, cols) + top) * height + jDivide(height, (2 % Int32)) - halfHeight])
                    v = parent[v + 1]
                end
            end
        end
        AllBinary.reverse(Collections, route.points)
        nothing
end


function findRoute(this::GDPathMotion, x, y, tx, ty, points::jOverloadType(:ArrayList))
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        tx = jAs(Int32, tx)
        ty = jAs(Int32, ty)
        if !AllBinary.traversable(this, x, y) || !AllBinary.traversable(this, tx, ty)
            return
        end
        local path = jArrayLocal(Float32, AllBinary.findPath(this.provider_pGDPathMotion, jAdd(jMath_floorDiv(x - this.originX_pGDPathMotion, this.cellWidth_pGDPathMotion), 0.5f0), jAdd(jMath_floorDiv(y - this.originY_pGDPathMotion, this.cellHeight_pGDPathMotion), 0.5f0), jAdd(jMath_floorDiv(tx - this.originX_pGDPathMotion, this.cellWidth_pGDPathMotion), 0.5f0), jAdd(jMath_floorDiv(ty - this.originY_pGDPathMotion, this.cellHeight_pGDPathMotion), 0.5f0)))
        if jArrayLength(path) == (0 % Int32)
            return
        end
        let
            local i::Int32 = (3 % Int32)
            while i < jArrayLength(path) - (3 % Int32)
            AllBinary.add(points, Int32[jAdd(this.originX_pGDPathMotion, jMath_round(path[i + 1] * Float32(this.cellWidth_pGDPathMotion))), jAdd(this.originY_pGDPathMotion, jMath_round(path[i + (1 % Int32) + 1] * Float32(this.cellHeight_pGDPathMotion)))])
                i += (3 % Int32)
            end
        end
        AllBinary.add(points, Int32[tx, ty])
        nothing
end


function step(this::GDPathMotion, layer::jOverloadType(:GDGameLayer), milliseconds, cellWidth, cellHeight, diagonal, speed, acceleration, rotate, rotationSpeed, offset, border, offsetX, offsetY)
        milliseconds = jAs(Int64, milliseconds)
        cellWidth = jAs(Int32, cellWidth)
        cellHeight = jAs(Int32, cellHeight)
        speed = jAs(Float64, speed)
        acceleration = jAs(Float64, acceleration)
        rotationSpeed = jAs(Float64, rotationSpeed)
        offset = jAs(Float64, offset)
        border = jAs(Int32, border)
        offsetX = jAs(Int32, offsetX)
        offsetY = jAs(Int32, offsetY)
        local route = AllBinary.get(this.routes_pGDPathMotion, layer)
        if !AllBinary.containsKey(this.grids_pGDPathMotion, layer)
            AllBinary.put(this.grids_pGDPathMotion, layer, Int32[Base.max((1 % Int32), cellWidth), Base.max((1 % Int32), cellHeight), (diagonal ? (1 % Int32) : (0 % Int32)), border, offsetX, offsetY])
        end
        if route === nothing || milliseconds <= Int64(0)
            return
        end
        local obj = layer.gdObject
        if route.pending
            AllBinary.plan(this, route, layer, Base.max((1 % Int32), cellWidth), Base.max((1 % Int32), cellHeight), diagonal, border, offsetX, offsetY)
        end
        local seconds::Float64 = Float64(milliseconds) * 0.001
        local limitSpeed::Float64 = AllBinary.getOrDefault(this.speedLimits_pGDPathMotion, layer, speed)
        route.speed = (acceleration > 0.0 ? Base.min(limitSpeed, jAdd(route.speed, acceleration * seconds)) : limitSpeed)
        local remaining::Float64 = jMul(route.speed, seconds)
        while route.next < AllBinary.size(route.points) && remaining > 0.0
            local point = jArrayLocal(Int32, AllBinary.get(route.points, route.next))
            local dx::Float64 = jSub(point[(0 % Int32) + 1], route.x)
            local dy::Float64 = jSub(point[(1 % Int32) + 1], route.y)
            local distance::Float64 = jMath_hypot(dx, dy)
            if distance > 0.0
                route.heading = jMath_toDegrees(jMath_atan2(dy, dx))
            end
            if rotate && distance > 0.0
                local turn::Float64 = jMath_IEEEremainder(jSub(jAdd(route.heading, offset), route.angle), (360 % Int32))
                local limit::Float64 = rotationSpeed * seconds
                route.angle = jCompound(jAdd, route.angle, Base.max(-limit, Base.min(turn, limit)))
                AllBinary.setAngle(obj, jNarrow(Int16, jMath_round(route.angle)), layer)
            end
            if distance <= remaining
                route.x = point[(0 % Int32) + 1]
                route.y = point[(1 % Int32) + 1]
                remaining -= distance
                route.next += true
            else
                route.x = jCompound(jAdd, route.x, jDivide(dx * remaining, distance))
                route.y = jCompound(jAdd, route.y, jDivide(dy * remaining, distance))
                break
            end
        end
        if !AllBinary.isEmpty(route.points)
            AllBinary.setX(obj, jNarrow(Int32, jMath_round(route.x)))
            AllBinary.setY(obj, jNarrow(Int32, jMath_round(route.y)))
            AllBinary.updatePosition(layer)
        end
        if route.next >= AllBinary.size(route.points)
            AllBinary.remove(this.routes_pGDPathMotion, layer)
        end
        nothing
end

# Java interface Navigation: Julia dispatches on the class so an interface is an abstract type
abstract type Navigation <: JObject end


# Java interface NavigationFactory: Julia dispatches on the class so an interface is an abstract type
abstract type NavigationFactory <: JObject end


# No mesh provider: the cells are searched here. 
mutable struct GridNavigation <: JObject
    GridNavigation() = new()
end


function initFieldsGridNavigation(this::GridNavigation)
    nothing
end

function initGridNavigation(this::GridNavigation)
    initFieldsGridNavigation(this)
end

function newGridNavigation()
    this = GridNavigation()
    initGridNavigation(this)
    this
end
    

function findPath(this::GridNavigation, startX, startY, endX, endY)
            return jNewArray(Float32, (0 % Int32), 0.0f0)
end

mutable struct GridNavigationFactory <: JObject
    GridNavigationFactory() = new()
end


function initFieldsGridNavigationFactory(this::GridNavigationFactory)
    nothing
end

function initGridNavigationFactory(this::GridNavigationFactory)
    initFieldsGridNavigationFactory(this)
end

function newGridNavigationFactory()
    this = GridNavigationFactory()
    initGridNavigationFactory(this)
    this
end
    

function bake(this::GridNavigationFactory, cells, columns, rows)
            return staticGet_GRID(GDPathMotion)
end

mutable struct Obstacle <: JObject
    objects::Any
    cost::Float64
    Obstacle() = new(nothing, 0.0)
end


function initFieldsObstacle(this::Obstacle)
        
        
    nothing
end
    

function initObstacle(this::Obstacle, objects::jOverloadType(:BasicArrayList), cost)
        cost = jAs(Float64, cost)
        initFieldsObstacle(this)
            this.objects = objects
            this.cost = cost
        nothing
end

function newObstacle(objects::jOverloadType(:BasicArrayList), cost)
    initializeJavaClass(Obstacle)
    this = Obstacle()
    initObstacle(this, objects, cost)
    this
end

mutable struct Node <: JObject
    id::Int32
    score::Float64
    Node() = new(Int32(0), 0.0)
end


function initFieldsNode(this::Node)
        
        
    nothing
end
    

function initNode(this::Node, id, score)
        score = jAs(Float64, score)
        initFieldsNode(this)
            this.id = id
            this.score = score
        nothing
end

function newNode(id, score)
    initializeJavaClass(Node)
    this = Node()
    initNode(this, id, score)
    this
end
    

function compareTo(this::Node, other::jOverloadType(:Node))
            return jAs(Int32, AllBinary.compare(Double, this.score, other.score))
end

mutable struct Route <: JObject
    points::Any
    x::Float64
    y::Float64
    speed::Float64
    angle::Float64
    heading::Float64
    targetX::Int32
    targetY::Int32
    next::Int32
    pending::Bool
    failedRefresh::Bool
    Route() = new(nothing, 0.0, 0.0, 0.0, 0.0, 0.0, Int32(0), Int32(0), Int32(0), false, false)
end


function initFieldsRoute(this::Route)
        this.points = AllBinary.newArrayList()
        
        
        
        
        
        
        
        
        this.pending = true
        
    nothing
end
    

function initRoute(this::Route, anyType::jOverloadType(:GDObject), x, y)
        initFieldsRoute(this)
            this.x = AllBinary.X(anyType)
            this.y = AllBinary.Y(anyType)
            this.angle = AllBinary.Angle(anyType)
            this.targetX = x
            this.targetY = y
        nothing
end

function newRoute(anyType::jOverloadType(:GDObject), x, y)
    initializeJavaClass(Route)
    this = Route()
    initRoute(this, anyType, x, y)
    this
end

