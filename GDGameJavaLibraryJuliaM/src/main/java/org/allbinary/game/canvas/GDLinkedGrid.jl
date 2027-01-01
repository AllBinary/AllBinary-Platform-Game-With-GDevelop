# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.IdentityHashMap
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.util.BasicArrayList

# LinkTools searches expand from the targets through the caller's eligible objects. 
mutable struct GDLinkedGrid <: JObject
    GDLinkedGrid() = new()
end

const GDLinkedGrid_DISTANCEValue = Ref{Any}(nothing)
const GDLinkedGrid_DISTANCESet = Ref(false)
function staticGet_DISTANCE(::Type{GDLinkedGrid})
    if !GDLinkedGrid_DISTANCESet[]
        GDLinkedGrid_DISTANCESet[] = true
        GDLinkedGrid_DISTANCEValue[] = "__linkTools.weightSum"
    end
    GDLinkedGrid_DISTANCEValue[]
end
function staticSet_DISTANCE(::Type{GDLinkedGrid}, value)
    GDLinkedGrid_DISTANCESet[] = true
    GDLinkedGrid_DISTANCEValue[] = value
end

function initFieldsGDLinkedGrid(this::GDLinkedGrid)
    nothing
end


function initGDLinkedGrid(this::GDLinkedGrid)
        initFieldsGDLinkedGrid(this)
        nothing
        nothing
end

function newGDLinkedGrid()
    initializeJavaClass(GDLinkedGrid)
    this = GDLinkedGrid()
    initGDLinkedGrid(this)
    this
end


function enqueue(::Type{GDLinkedGrid}, open::jOverloadType(:ArrayList), node::jOverloadType(:Node))
        local left::Int32 = (0 % Int32)
        local right::Int32 = AllBinary.size(open)
        while left < right
            local middle::Int32 = jDivide((left + right), (2 % Int32))
            local current = AllBinary.get(open, middle)
            if current.cost < node.cost || (current.cost == node.cost && current.depth < node.depth)
                right = middle
            else
                left = middle + (1 % Int32)
            end
        end
        AllBinary.add(open, left, node)
        nothing
end


function pathAction(::Type{GDLinkedGrid}, data::jOverloadType(:GDInstruction), operation)
        AllBinary.collect(data, AllBinary.p(data, (0 % Int32)), data.selection)
        local terrain = AllBinary.newArrayList()
        local destinations = AllBinary.newArrayList()
        if (operation == "MoveTo")
            AllBinary.collect(data, AllBinary.p(data, (2 % Int32)), terrain)
            AllBinary.collect(data, AllBinary.p(data, (3 % Int32)), destinations)
        end
        local result::Bool = false
        let
            data.selected = (0 % Int32)
            while data.selected < AllBinary.size(data.selection)
            local actor = AllBinary.get(data.selection, data.selected)
            if AllBinary.isDestroyed(actor)
                @goto jNext7
            end
            if (operation == "MoveTo")
                local motion = AllBinary.newMotion()
                if AllBinary.route(motion, data, actor, terrain, destinations, AllBinary.text(data, AllBinary.p(data, (4 % Int32))))
                    AllBinary.put(data.state.linkMotion, actor, motion)
                    result = true
                else
                    AllBinary.remove(data.state.linkMotion, actor)
                end
                @goto jNext7
            end
            motion = AllBinary.get(data.state.linkMotion, actor)
            if motion === nothing
                @goto jNext7
            end
            if (operation == "ForgetPath")
                AllBinary.remove(data.state.linkMotion, actor)
                result = true
            elseif (operation == "HasReachedNode") && motion.atNode || (operation == "HasReachedDestination") && AllBinary.arrived(motion) || (operation == "IsMoving") && AllBinary.moving(motion)
                result = true
            end
                @label jNext7
                data.selected += true
            end
        end
        return result
end


function reach(::Type{GDLinkedGrid}, data::jOverloadType(:GDInstruction), node, weighted)
        node = jAs(Int32, node)
        local matches = AllBinary.picks(data.state, node)
        AllBinary.reset(matches)
        local candidates = AllBinary.newArrayList()
        AllBinary.collectScene(data, AllBinary.p(data, (1 % Int32)), candidates)
        for layer in jIterable(candidates)
            AllBinary.consider(matches, layer)
        end
        AllBinary.collect(data, AllBinary.p(data, (1 % Int32)), candidates)
        local available = AllBinary.newIdentityHashMap()
        for layer in jIterable(candidates)
            if !AllBinary.isDestroyed(layer)
                AllBinary.put(available, layer, true)
            end
        end
        local targets = AllBinary.newArrayList()
        AllBinary.collect(data, AllBinary.p(data, (2 % Int32)), targets)
        if AllBinary.isEmpty(targets) || AllBinary.isEmpty(available)
            return false
        end
        local initial = (weighted ? AllBinary.text(data, AllBinary.p(data, (3 % Int32))) : "")
        local limit::Float64 = AllBinary.n(data, (weighted ? (4 % Int32) : (3 % Int32)))
        local costClass = AllBinary.text(data, AllBinary.p(data, (weighted ? (5 % Int32) : (4 % Int32))))
        local maxDepth::Float64 = (weighted ? AllBinary.n(data, (6 % Int32)) : staticGet_MAX_VALUE(Integer))
        local skipFirst::Bool = weighted && (jEqualsIgnoreCase("yes", AllBinary.p(data, (7 % Int32))) || jEqualsIgnoreCase("true", AllBinary.p(data, (7 % Int32))))
        local path = jstr("linktools_Cost.") * jstr(costClass)
        local open = AllBinary.newArrayList()
        for target in jIterable(targets)
            if AllBinary.isDestroyed(target)
                continue
            end
            local start::Float64 = (Base.isempty(initial) ? (0 % Int32) : AllBinary.numericVariable(data, target.gdObject, initial))
            AllBinary.set(data.variables, target.gdObject, staticGet_DISTANCE(GDLinkedGrid), start)
            AllBinary.enqueue(GDLinkedGrid, open, AllBinary.newNode(target, start, (0 % Int32)))
        end
        local found::Bool = false
        while !AllBinary.isEmpty(open)
            local current = AllBinary.remove(open, AllBinary.size(open) - (1 % Int32))
            if current.depth >= maxDepth
                continue
            end
            local links = current.layer.linkedGDGameLayerList
            let
                local i::Int32 = (0 % Int32)
                while i < AllBinary.size(links)
                local next = (AllBinary.get(links, i))
                if !AllBinary.containsKey(available, next)
                    @goto jNext12
                end
                if !Base.isempty(costClass) && !AllBinary.has(data.variables, next.gdObject, path)
                    @goto jNext12
                end
                local terrain::Float64 = (Base.isempty(costClass) ? (1 % Int32) : AllBinary.numericVariable(data, next.gdObject, path))
                local cost::Float64 = (terrain == 0.0 || weighted ? terrain : 1.0)
                if jAdd(current.cost, cost) > limit
                    @goto jNext12
                end
                local sum::Float64 = (skipFirst && current.depth == (0 % Int32) ? current.cost : jAdd(current.cost, cost))
                AllBinary.remove(available, next)
                AllBinary.include_(matches, next)
                found = true
                AllBinary.set(data.variables, next.gdObject, staticGet_DISTANCE(GDLinkedGrid), sum)
                AllBinary.enqueue(GDLinkedGrid, open, AllBinary.newNode(next, sum, jAdd(current.depth, (1 % Int32))))
                    @label jNext12
                    i += Int32(1)
                end
            end
        end
        return found
end


function snap(::Type{GDLinkedGrid}, data::jOverloadType(:GDInstruction))
        local width::Float64 = AllBinary.n(data, (2 % Int32))
        local height::Float64 = AllBinary.n(data, (3 % Int32))
        if !(width > 0.0 && height > 0.0)
            return false
        end
        local offsetX::Float64 = AllBinary.n(data, (4 % Int32))
        local offsetY::Float64 = AllBinary.n(data, (5 % Int32))
        AllBinary.collect(data, AllBinary.p(data, (1 % Int32)), data.selection)
        for layer in jIterable(data.selection)
            if AllBinary.isDestroyed(layer)
                continue
            end
            local x::Float64 = jDivide((jSub(AllBinary.X(layer.gdObject), offsetX)), width)
            local y::Float64 = jDivide((jSub(AllBinary.Y(layer.gdObject), offsetY)), height)
            local col::Int64 = jMath_round(2.0 * x)
            local row::Int64 = jMath_round(2.0 * y)
            if (col + row) % Int64(2) != Int64(0)
                local dx::Float64 = x - Float64(col) * 0.5
                local dy::Float64 = y - Float64(row) * 0.5
                if Base.abs(dx) > Base.abs(dy)
                    col += jNarrow(Int64, (dx > 0.0 ? (1 % Int32) : -(1 % Int32)))
                else
                    row += jNarrow(Int64, (dy > 0.0 ? (1 % Int32) : -(1 % Int32)))
                end
            end
            AllBinary.setPosition(layer, jNarrow(Int32, jMath_round(offsetX + Float64(col) * 0.5 * width)), jNarrow(Int32, jMath_round(offsetY + Float64(row) * 0.5 * height)), AllBinary.getZP(layer))
            AllBinary.updateGDObject(layer, (0 % Int32))
        end
        return true
end


function linkIsometric(::Type{GDLinkedGrid}, data::jOverloadType(:GDInstruction))
        local width::Float64 = AllBinary.n(data, (3 % Int32))
        local height::Float64 = AllBinary.n(data, (4 % Int32))
        if !(width > 0.0 && height > 0.0)
            return false
        end
        local diagonal::Bool = jEqualsIgnoreCase("yes", AllBinary.p(data, (5 % Int32))) || jEqualsIgnoreCase("true", AllBinary.p(data, (5 % Int32)))
        local neighbors = AllBinary.newArrayList()
        AllBinary.collect(data, AllBinary.p(data, (1 % Int32)), data.selection)
        AllBinary.collect(data, AllBinary.p(data, (2 % Int32)), neighbors)
        for source in jIterable(data.selection)
            if AllBinary.isDestroyed(source)
                continue
            end
            for neighbor in jIterable(neighbors)
                if source === neighbor || AllBinary.isDestroyed(neighbor)
                    continue
                end
                local x::Float64 = Base.abs(jSub(AllBinary.X(source.gdObject), AllBinary.X(neighbor.gdObject)))
                local y::Float64 = Base.abs(jSub(AllBinary.Y(source.gdObject), AllBinary.Y(neighbor.gdObject)))
                if AllBinary.inCell(GDLinkedGrid, x - width * 0.5, y - height * 0.5, width, height) || (diagonal && (AllBinary.inCell(GDLinkedGrid, x - width, y, width, height) || AllBinary.inCell(GDLinkedGrid, x, y - height, width, height)))
                    AllBinary.link(GDInstruction, source, neighbor)
                end
            end
        end
        return true
end


function inCell(::Type{GDLinkedGrid}, x, y, width, height)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        width = jAs(Float64, width)
        height = jAs(Float64, height)
        return jAdd(jDivide(Base.abs(x), width), jDivide(Base.abs(y), height)) < 0.5
end

mutable struct Node <: JObject
    layer::Any
    cost::Float64
    depth::Int32
    Node() = new(nothing, 0.0, Int32(0))
end


function initFieldsNode(this::Node)
        
        
        
    nothing
end
    

function initNode(this::Node, layer::jOverloadType(:GDGameLayer), cost, depth)
        cost = jAs(Float64, cost)
        initFieldsNode(this)
            this.layer = layer
            this.cost = cost
            this.depth = depth
        nothing
end

function newNode(layer::jOverloadType(:GDGameLayer), cost, depth)
    initializeJavaClass(Node)
    this = Node()
    initNode(this, layer, cost, depth)
    this
end

mutable struct Motion <: JObject
    path_pMotion::Any
    next_pMotion::Int32
    x_pMotion::Float64
    y_pMotion::Float64
    speed_pMotion::Float64
    atNode::Bool
    Motion() = new(nothing, Int32(0), 0.0, 0.0, 0.0, false)
end


function initFieldsMotion(this::Motion)
        this.path_pMotion = AllBinary.newArrayList()
        
        
        
        
        
    nothing
end

function initMotion(this::Motion)
    initFieldsMotion(this)
end

function newMotion()
    this = Motion()
    initMotion(this)
    this
end
    

function moving(this::Motion)
            return this.next_pMotion < AllBinary.size(this.path_pMotion)
end
    

function arrived(this::Motion)
            return this.atNode && !AllBinary.moving(this)
end
    

function route(this::Motion, data::jOverloadType(:GDInstruction), actor::jOverloadType(:GDGameLayer), terrain::jOverloadType(:ArrayList), destinations::jOverloadType(:ArrayList), costClass)
            AllBinary.clear(this.path_pMotion)
            this.next_pMotion = (0 % Int32)
            this.atNode = false
            this.speed_pMotion = 0.0
            this.x_pMotion = AllBinary.X(actor.gdObject)
            this.y_pMotion = AllBinary.Y(actor.gdObject)
            local toward = AllBinary.newIdentityHashMap()
            local available = AllBinary.newIdentityHashMap()
            for cell in jIterable(terrain)
                if !AllBinary.isDestroyed(cell)
                    AllBinary.put(available, cell, true)
                end
            end
            local open = AllBinary.newArrayList()
            for destination in jIterable(destinations)
                if !AllBinary.isDestroyed(destination)
                    AllBinary.add(open, AllBinary.newNode(destination, (0 % Int32), (0 % Int32)))
                    AllBinary.remove(available, destination)
                end
            end
            local field = jstr("linktools_Cost.") * jstr(costClass)
            while !AllBinary.isEmpty(open) && !AllBinary.containsKey(toward, actor)
                local current = AllBinary.remove(open, AllBinary.size(open) - (1 % Int32))
                local linked = current.layer.linkedGDGameLayerList
                let
                    local i::Int32 = (0 % Int32)
                    while i < AllBinary.size(linked)
                    local adjacent = (AllBinary.get(linked, i))
                    if adjacent === actor
                        AllBinary.put(toward, actor, current.layer)
                        break
                    end
                    if AllBinary.remove(available, adjacent) === nothing
                        @goto jNext5
                    end
                    if !Base.isempty(costClass) && !AllBinary.has(data.variables, adjacent.gdObject, field)
                        @goto jNext5
                    end
                    local weight::Float64 = (Base.isempty(costClass) ? (1 % Int32) : AllBinary.numericVariable(data, adjacent.gdObject, field))
                    AllBinary.put(toward, adjacent, current.layer)
                    AllBinary.enqueue(GDLinkedGrid, open, AllBinary.newNode(adjacent, jAdd(current.cost, weight), jAdd(current.depth, (1 % Int32))))
                        @label jNext5
                        i += Int32(1)
                    end
                end
            end
            local step = actor
            while AllBinary.containsKey(toward, step)
                destination = AllBinary.get(toward, step)
                if AllBinary.X(destination.gdObject) != AllBinary.X(step.gdObject) || AllBinary.Y(destination.gdObject) != AllBinary.Y(step.gdObject)
                    AllBinary.add(this.path_pMotion, Int32[AllBinary.X(destination.gdObject), AllBinary.Y(destination.gdObject)])
                end
                step = destination
            end
            return AllBinary.moving(this)
end
    

function step(this::Motion, actor::jOverloadType(:GDGameLayer), millis, acceleration, maximum, rotate, rotationSpeed, offset)
        millis = jAs(Int64, millis)
        acceleration = jAs(Float64, acceleration)
        maximum = jAs(Float64, maximum)
        rotationSpeed = jAs(Float64, rotationSpeed)
        offset = jAs(Float64, offset)
            if !AllBinary.moving(this)
                return
            end
            local dt::Float64 = jDivide(Float64(millis), 1000.0)
            this.speed_pMotion = Base.min(maximum, this.speed_pMotion + acceleration * dt)
            local target = jArrayLocal(Int32, AllBinary.get(this.path_pMotion, this.next_pMotion))
            local dx::Float64 = Float64(target[(0 % Int32) + 1]) - this.x_pMotion
            local dy::Float64 = Float64(target[(1 % Int32) + 1]) - this.y_pMotion
            local remaining::Float64 = jMath_hypot(dx, dy)
            local travel::Float64 = this.speed_pMotion * dt
            this.atNode = remaining <= travel
            if this.atNode
                this.x_pMotion = Float64(target[(0 % Int32) + 1])
                this.y_pMotion = Float64(target[(1 % Int32) + 1])
                this.next_pMotion += Int32(1)
                if !AllBinary.moving(this)
                    this.speed_pMotion = 0.0
                end
            else
                this.x_pMotion += jDivide(dx * travel, remaining)
                this.y_pMotion += jDivide(dy * travel, remaining)
            end
            if rotate
                local heading::Float64 = jMath_toDegrees(jMath_atan2(dy, dx)) + offset
                local angle::Float64 = AllBinary.Angle(actor.gdObject)
                local turn::Float64 = jMath_IEEEremainder(heading - angle, (360 % Int32))
                local maxTurn::Float64 = rotationSpeed * dt
                AllBinary.setAngle(actor.gdObject, jNarrow(Int16, jMath_round(jAdd(angle, Base.max(-maxTurn, Base.min(maxTurn, turn))))), actor)
            end
            AllBinary.setPosition(actor, jNarrow(Int32, jMath_round(this.x_pMotion)), jNarrow(Int32, jMath_round(this.y_pMotion)), AllBinary.getZP(actor))
            AllBinary.updateGDObject(actor, (0 % Int32))
        nothing
end

