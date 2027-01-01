# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.lang.reflect.Array
# java-import java.util.ArrayList
# java-import java.util.Arrays
# java-import java.util.HashMap
# java-import java.util.Map
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDRichText
# java-import org.allbinary.game.layer.GDPrimitiveDrawing
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.game.layout.GDNode
# java-import org.allbinary.util.BasicArrayList

# Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
# extends GDNode: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDExtensionExpression <: JObject
    game_pGDExtensionExpression::Any
    registry_pGDExtensionExpression::Any
    names_pGDExtensionExpression::Any
    result_pGDExtensionExpression::Any
    GDExtensionExpression() = new(nothing, nothing, nothing, nothing)
end


function initFieldsGDExtensionExpression(this::GDExtensionExpression)
    
    
    
    this.result_pGDExtensionExpression = (0 % Int32)
    nothing
end


function initGDExtensionExpression(this::GDExtensionExpression, id, game::jOverloadType(:GDGlobals), registry, names)
        id = jAs(Int32, id)
        jInitBase(:GDNode, this, id)
        initFieldsGDExtensionExpression(this)
        this.game_pGDExtensionExpression = game
        this.names_pGDExtensionExpression = names
        this.registry_pGDExtensionExpression = registry
        nothing
end

function newGDExtensionExpression(id, game::jOverloadType(:GDGlobals), registry, names)
    initializeJavaClass(GDExtensionExpression)
    this = GDExtensionExpression()
    initGDExtensionExpression(this, id, game, registry, names)
    this
end


function processExtensionParams(this::GDExtensionExpression, objects, ints, longs, floats)
        local frame = AllBinary.newFrame(AllBinary.current(GDSceneGlobals), this.game_pGDExtensionExpression, this.registry_pGDExtensionExpression)
        if objects !== nothing && jArrayLength(objects) > (0 % Int32) && jIsCollection(objects[(0 % Int32) + 1], :HashMap)
            for entry in jIterable(AllBinary.entrySet(((objects[(0 % Int32) + 1]))))
                if Base.isa(AllBinary.getValue(entry), GDGameLayer)
                    AllBinary.bind(frame, jstr(AllBinary.getKey(entry)), AllBinary.getValue(entry))
                end
            end
        end
        let
            local i::Int32 = (1 % Int32)
            while i < jArrayLength(this.names_pGDExtensionExpression)
            if objects !== nothing && i < jArrayLength(objects) && objects[i + 1] !== nothing
                AllBinary.bind(frame, this.names_pGDExtensionExpression[i + 1], objects[i + 1])
            elseif ints !== nothing && i < jArrayLength(ints)
                AllBinary.bind(frame, this.names_pGDExtensionExpression[i + 1], ints[i + 1])
            end
                i += Int32(1)
            end
        end
        try
            if objects !== nothing && jArrayLength(objects) > (0 % Int32) && Base.isa(objects[(0 % Int32) + 1], AbstractVector)
                for entry in jIterable((objects[(0 % Int32) + 1]))
                    AllBinary.defaultValue(frame, entry[(0 % Int32) + 1], entry[(1 % Int32) + 1], entry[(2 % Int32) + 1])
                end
            end
            AllBinary.evaluate(this, frame)
            this.result_pGDExtensionExpression = (frame.hasReturn_pFrame ? frame.returned_pFrame : AllBinary.valueOf(Double, frame.result_pFrame))
            return true
        catch jError
            local problem = jCaught(jError)
            throw(jNewException("IllegalStateException", problem))
        end
end


function applyTo(this::GDExtensionExpression, caller::jOverloadType(:GDInstruction), layer::jOverloadType(:GDGameLayer), defaults)
        local args = jNewArray(Any, jArrayLength(this.names_pGDExtensionExpression), nothing)
        args[(0 % Int32) + 1] = defaults
        args[(1 % Int32) + 1] = layer
        args[(2 % Int32) + 1] = AllBinary.p(caller, (1 % Int32))
        let
            local i::Int32 = (3 % Int32)
            while i < jArrayLength(args)
            local argument = AllBinary.p(caller, i - (1 % Int32))
            if AllBinary.numericParameter(this, i)
                args[i + 1] = AllBinary.valueOf(Double, AllBinary.n(caller, i - (1 % Int32)))
            else
                args[i + 1] = argument
            end
                i += Int32(1)
            end
        end
        AllBinary.processExtensionParams(this, args, jNewArray(Int32, jArrayLength(args), Int32(0)), jNewArray(Int64, jArrayLength(args), Int64(0)), jNewArray(Float32, jArrayLength(args), 0.0f0))
        nothing
end


function processBehavior(this::GDExtensionExpression, scene::jOverloadType(:GDSceneGlobals), params, types, index, picks, factories::jOverloadType(:GDExtensionObjectList))
        local frame = AllBinary.newFrame(scene, this.game_pGDExtensionExpression, this.registry_pGDExtensionExpression)
        local layers = AllBinary.newArrayList()
        frame.context = picks
        AllBinary.collect(frame, params[(0 % Int32) + 1], layers)
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(layers)
            local layer = AllBinary.get(layers, i)
            if index >= (0 % Int32) && i != index
                @goto jNext5
            end
            if jArrayLength(picks) > (0 % Int32) && !AllBinary.contains(GDExtensionExpression, picks, layer) && AllBinary.hasSelection(GDExtensionExpression, picks, layers)
                @goto jNext5
            end
            local args = jNewArray(Any, jArrayLength(this.names_pGDExtensionExpression), nothing)
            args[(1 % Int32) + 1] = layer
            let
                local p::Int32 = (1 % Int32)
                while p < jArrayLength(types) && p < jArrayLength(params)
                if (("objectListOrEmptyIfJustDeclared" == types[p + 1]) || ("objectList" == types[p + 1])) && jArrayLength(factories) > (0 % Int32)
                    args[p + (1 % Int32) + 1] = factories[(0 % Int32) + 1]
                elseif ("expression" == types[p + 1])
                    args[p + (1 % Int32) + 1] = AllBinary.valueOf(Double, AllBinary.number(frame, params[p + 1]))
                else
                    args[p + (1 % Int32) + 1] = AllBinary.text(frame, params[p + 1])
                end
                    p += Int32(1)
                end
            end
            if jArrayLength(args) == jArrayLength(types) + (2 % Int32) && ("Value" == this.names_pGDExtensionExpression[jArrayLength(this.names_pGDExtensionExpression) - (1 % Int32) + 1]) && jArrayLength(params) > jArrayLength(types)
                local valueIndex::Int32 = (("=" == params[jArrayLength(types) - (1 % Int32) + 1]) ? jArrayLength(types) : jArrayLength(types) + (1 % Int32))
                if valueIndex < jArrayLength(params)
                    args[jArrayLength(args) - (1 % Int32) + 1] = AllBinary.number(frame, params[valueIndex + 1])
                end
            end
            AllBinary.processExtensionParams(this, args, jNewArray(Int32, jArrayLength(args), Int32(0)), jNewArray(Int64, jArrayLength(args), Int64(0)), jNewArray(Float32, jArrayLength(args), 0.0f0))
                @label jNext5
                i += Int32(1)
            end
        end
        return true
end


function contains(::Type{GDExtensionExpression}, picks, layer::jOverloadType(:GDGameLayer))
        for picked in jIterable(picks)
            if picked === layer
                return true
            end
        end
        return false
end


function hasSelection(::Type{GDExtensionExpression}, picks, layers::jOverloadType(:ArrayList))
        for picked in jIterable(picks)
            if AllBinary.contains(layers, picked)
                return true
            end
        end
        return false
end


function initializeBehavior(this::GDExtensionExpression, layers::jOverloadType(:BasicArrayList), behavior, defaults)
        local variables = AllBinary.current(GDSceneGlobals).instructions.variables
        local initialized = jstr(jstr("__behavior.") * jstr(behavior)) * jstr(".__initialized")
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(layers)
            local layer = (AllBinary.get(layers, i))
            if AllBinary.has(variables, layer.gdObject, initialized)
                @goto jNext9
            end
            local parameters = Any[defaults, layer, behavior]
            AllBinary.processExtensionParams(this, parameters, jNewArray(Int32, (3 % Int32), Int32(0)), jNewArray(Int64, (3 % Int32), Int64(0)), jNewArray(Float32, (3 % Int32), 0.0f0))
            AllBinary.set(variables, layer.gdObject, initialized, true)
                @label jNext9
                i += Int32(1)
            end
        end
        nothing
end


function stepBehavior(this::GDExtensionExpression, layers::jOverloadType(:BasicArrayList), behavior, defaults)
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(layers)
            local layer = (AllBinary.get(layers, i))
            if !AllBinary.enabled(AllBinary.current(GDSceneGlobals).instructions, layer, behavior)
                @goto jNext10
            end
            local parameters = Any[defaults, layer, behavior]
            AllBinary.processExtensionParams(this, parameters, jNewArray(Int32, (3 % Int32), Int32(0)), jNewArray(Int64, (3 % Int32), Int64(0)), jNewArray(Float32, (3 % Int32), 0.0f0))
                @label jNext10
                i += Int32(1)
            end
        end
        nothing
end


function operatorGetter(this::GDExtensionExpression)
        return ""
end


function numericParameter(this::GDExtensionExpression, position)
        return false
end


function evaluate(this::GDExtensionExpression, frame::jOverloadType(:Frame))
        throw(jNewException("UnsupportedOperationException", "Missing expression body"))
        nothing
end


function getReturnValue(this::GDExtensionExpression)
        return this.result_pGDExtensionExpression
end

# extends GDInstructionOperands: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct Frame <: JObject
    groups_pFrame::Any
    factories_pFrame::Any
    iterationCount_pFrame::Int32
    result_pFrame::Float64
    returned_pFrame::Any
    hasReturn_pFrame::Bool
    receiverDeleted_pFrame::Bool
    registry_pFrame::Any
    extension::Any
    behaviorType::Any
    opacity_pFrame::Int32
    outlineOpacity_pFrame::Int32
    outlineWidth_pFrame::Int32
    fillColor_pFrame::Any
    outlineColor_pFrame::Any
    Frame() = new(nothing, nothing, Int32(0), 0.0, nothing, false, false, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), nothing, nothing)
end


function initFieldsFrame(this::Frame)
        this.groups_pFrame = AllBinary.newHashMap()
        this.factories_pFrame = AllBinary.newHashMap()
        
        
        this.returned_pFrame = (0 % Int32)
        
        
        
        this.extension = ""
        this.behaviorType = ""
        this.opacity_pFrame = (255 % Int32)
        this.outlineOpacity_pFrame = (255 % Int32)
        
        this.fillColor_pFrame = "255;255;255"
        this.outlineColor_pFrame = "0;0;0"
    nothing
end
    

function canContinue(this::Frame)
            if (this.iterationCount_pFrame += Int32(1)) > (1000000 % Int32)
                throw(jNewException("IllegalStateException", "Extension loop did not finish"))
            end
            return true
end
    

function repetitions(this::Frame, expression)
            return jAs(Int32, Base.max((0 % Int32), (jToInt32(AllBinary.number(this, expression)) % Int32)))
end
    

function indexedPath(this::Frame, path)
            local start::Int32 = jIndexOf(path, UInt16('['))
            if start < (0 % Int32)
                return path
            end
            local result = AllBinary.newStringBuilder(jSubstring(path, (0 % Int32), start))
            while start >= (0 % Int32)
                local end_::Int32 = jIndexOf(path, UInt16(']'), start + (1 % Int32))
                if end_ < (0 % Int32)
                    throw(jNewException("IllegalArgumentException", path))
                end
                local key = jSubstring(path, start + (1 % Int32), end_)
                if jContains(key, "GetArgumentAsString(")
                    AllBinary.append(AllBinary.append(result, UInt16('.')), AllBinary.text(this, key))
                elseif Base.isa(AllBinary.get(this.arguments, key), String)
                    AllBinary.append(AllBinary.append(result, UInt16('.')), AllBinary.get(this.arguments, key))
                else
                    AllBinary.append(AllBinary.append(result, UInt16('.')), (jToInt32(AllBinary.number(this, key)) % Int32))
                end
                start = jIndexOf(path, UInt16('['), end_ + (1 % Int32))
                AllBinary.append(result, path, end_ + (1 % Int32), (start < (0 % Int32) ? jLength(path) : start))
            end
            return AllBinary.toString(result)
end
    

function initFrame(this::Frame, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), registry)
            jInitBase(:GDInstructionOperands, this, scene, game)
            initFieldsFrame(this)
            this.registry_pFrame = registry
        nothing
end

function newFrame(scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), registry)
    initializeJavaClass(Frame)
    this = Frame()
    initFrame(this, scene, game, registry)
    this
end
    

function bind(this::Frame, name, value)
            local layers = AllBinary.newArrayList()
            if Base.isa(value, GDExtensionObjectList)
                local factory = (value)
                AllBinary.put(this.factories_pFrame, name, factory)
                AllBinary.bind(this, name, factory.instances)
                return
            end
            if Base.isa(value, BasicArrayList)
                local group = (value)
                let
                    local i::Int32 = (0 % Int32)
                    while i < AllBinary.size(group)
                    AllBinary.add(layers, (AllBinary.get(group, i)))
                        i += Int32(1)
                    end
                end
            elseif Base.isa(value, AbstractVector)
                for layer in jIterable((value))
                    if layer !== nothing
                        AllBinary.add(layers, layer)
                    end
                end
            elseif Base.isa(value, GDGameLayer)
                AllBinary.add(layers, (value))
            else
                AllBinary.put(this.arguments, name, value)
                return
            end
            AllBinary.put(this.groups_pFrame, name, layers)
            if !AllBinary.isEmpty(layers)
                AllBinary.select(this, name, AllBinary.get(layers, (0 % Int32)))
            end
        nothing
end
    

function layers(this::Frame, name)
            if !AllBinary.containsKey(this.groups_pFrame, name)
                throw(jNewException("IllegalArgumentException", jstr("No object argument ") * jstr(name)))
            end
            return AllBinary.get(this.groups_pFrame, name)
end
    

function snapshot(this::Frame, name)
            return AllBinary.newArrayList(AllBinary.layers(this, name))
end
    

function select(this::Frame, name, layer::jOverloadType(:GDGameLayer))
            AllBinary.put(this.arguments, name, layer)
        nothing
end
    

function collect(this::Frame, name, list::jOverloadType(:ArrayList))
            if AllBinary.containsKey(this.groups_pFrame, name)
                AllBinary.clear(list)
                if Base.isa(AllBinary.get(this.arguments, name), GDGameLayer)
                    AllBinary.add(list, (AllBinary.get(this.arguments, name)))
                end
            else
                jSuperInvoke(AllBinary.collect, GDInstructionOperands, this, name, list)
            end
        nothing
end
    

function countInstances(this::Frame, name, picked)
            if AllBinary.containsKey(this.groups_pFrame, name)
                return AllBinary.size(AllBinary.get(this.groups_pFrame, name))
            end
            return jAs(Int32, jSuperInvoke(AllBinary.countInstances, GDInstructionOperands, this, name, picked))
end
    

function childKeys(this::Frame, source)
            local keys = AllBinary.newArrayList()
            local container = AllBinary.get(this.variables, this.scene, source)
            if jIsCollection(container, :Map)
                for key in jIterable(AllBinary.keySet(((container))))
                    AllBinary.add(keys, jstr(key))
                end
            elseif AllBinary.isArray(getClass(container))
                let
                    local i::Int32 = (0 % Int32)
                    while i < AllBinary.getLength(Array, container)
                    AllBinary.add(keys, jstr(i))
                        i += Int32(1)
                    end
                end
            end
            return keys
end
    

function bindChild(this::Frame, source, key, keyName, valueName)
            local container = AllBinary.get(this.variables, this.scene, source)
            local child = (jIsCollection(container, :Map) ? AllBinary.get(((container)), key) : AllBinary.get(Array, container, jParseInteger(Int32, key)))
            if !Base.isempty(keyName)
                AllBinary.put(this.arguments, keyName, key)
            end
            if !Base.isempty(valueName)
                AllBinary.put(this.arguments, valueName, child)
            end
        nothing
end
    

function animateClones(this::Frame)
            local source = AllBinary.target(this, "Object")
            if AllBinary.isDestroyed(source)
                return
            end
            local shadows = AllBinary.get(this.state.shadows, source)
            if shadows === nothing
                shadows = AllBinary.newGDShadowClones(source)
                AllBinary.put(this.state.shadows, source, shadows)
            end
            AllBinary.animate(shadows, this.state, AllBinary.get(this.factories_pFrame, "Clone"), (jToInt32(AllBinary.number(this, "ClonesCount")) % Int32), (jToInt32(AllBinary.number(this, "FramesGap")) % Int32), AllBinary.number(this, "OpacityStart"), AllBinary.number(this, "OpacityEnd"), AllBinary.number(this, "ScaleEnd"), AllBinary.equals(true, AllBinary.behaviorField(this, "MatchScaleX")), AllBinary.equals(true, AllBinary.behaviorField(this, "MatchScaleY")), AllBinary.equals(true, AllBinary.behaviorField(this, "MatchAngle")), AllBinary.equals(true, AllBinary.behaviorField(this, "MatchAnimation")), AllBinary.equals(true, AllBinary.behaviorField(this, "MatchAnimationFrame")), AllBinary.equals(true, AllBinary.behaviorField(this, "MatchHorizontalFlip")), AllBinary.equals(true, AllBinary.behaviorField(this, "MatchVerticalFlip")))
        nothing
end
    

function snapPointyGrid(this::Frame)
            local width::Float64 = AllBinary.number(this, "CellWidth")
            local height::Float64 = AllBinary.number(this, "CellHeight")
            if width <= 0.0 || height <= 0.0
                return
            end
            local offsetX::Float64 = AllBinary.number(this, "OffsetX")
            local offsetY::Float64 = AllBinary.number(this, "OffsetY")
            for layer in jIterable(AllBinary.layers(this, "Object"))
                local z::Float64 = jDivide(jMul((jSub(AllBinary.Y(layer.gdObject), offsetY)), (4 % Int32)), (3.0 * height))
                local x::Float64 = jSub(jDivide((jSub(AllBinary.X(layer.gdObject), offsetX)), width), 0.5 * z)
                local y::Float64 = -x - z
                local column::Float64 = jMath_floor(x + 0.5)
                local row::Float64 = jMath_floor(z + 0.5)
                local diagonal::Float64 = jMath_floor(y + 0.5)
                local dx::Float64 = Base.abs(column - x)
                local dy::Float64 = Base.abs(diagonal - y)
                local dz::Float64 = Base.abs(row - z)
                if dx > dy && dx > dz
                    column = -diagonal - row
                elseif dy <= dz
                    row = -column - diagonal
                end
                local px::Int32 = jNarrow(Int32, jMath_round((column + row * 0.5) * width + offsetX))
                local py::Int32 = jNarrow(Int32, jMath_round(row * 0.75 * height + offsetY))
                AllBinary.setPosition(layer, px, py, AllBinary.getZP(layer))
                AllBinary.updateGDObject(layer, (0 % Int32))
            end
        nothing
end
    

function setNoiseFrequency(this::Frame)
            local name = jstr(jstr(this.extension) * jstr("/")) * jstr(AllBinary.get(this.arguments, "Name"))
            AllBinary.put(this.state.noiseFrequencies, name, Base.parse(Float64, jstr(AllBinary.get(this.arguments, "Frequency"))))
        nothing
end
    

function readNoiseFrequency(this::Frame)
            local name = jstr(jstr(this.extension) * jstr("/")) * jstr(AllBinary.get(this.arguments, "Name"))
            this.result_pFrame = AllBinary.getOrDefault(this.state.noiseFrequencies, name, 0.0)
        nothing
end
    

function assign(this::Frame, path, op, source)
            AllBinary.assign(this, this.scene, AllBinary.indexedPath(this, path), op, source)
        nothing
end
    

function assign(this::Frame, owner, path, op, source)
            local right::Float64 = AllBinary.number(this, source)
            if ("=" == op)
                AllBinary.set(this.variables, owner, path, right)
                return
            end
            local left::Float64 = (AllBinary.has(this.variables, owner, path) ? AllBinary.doubleValue(((AllBinary.get(this.variables, owner, path)))) : (0 % Int32))
            let selector = op
                if selector == "+"
                    AllBinary.set(this.variables, owner, path, left + right)
                    nothing
                elseif selector == "-"
                    AllBinary.set(this.variables, owner, path, left - right)
                    nothing
                elseif selector == "*"
                    AllBinary.set(this.variables, owner, path, left * right)
                    nothing
                elseif selector == "/"
                    AllBinary.set(this.variables, owner, path, jDivide(left, right))
                    nothing
                else
                    throw(jNewException("IllegalArgumentException", jstr("Assignment ") * jstr(op)))
                end
            end
        nothing
end
    

function firstStep(this::Frame, event)
            local layer = AllBinary.target(this, "Object")
            local key = AllBinary.propertyPath(this, jstr(AllBinary.get(this.arguments, "Behavior")), jstr("firstStep") * jstr(event))
            if AllBinary.has(this.variables, layer.gdObject, key)
                return false
            end
            AllBinary.set(this.variables, layer.gdObject, key, true)
            return true
end
    

function timerSeconds(this::Frame, params)
            return jAs(Float64, AllBinary.objectSeconds(this.state, AllBinary.target(this, params[(0 % Int32) + 1]), AllBinary.text(this, params[(1 % Int32) + 1])))
end
    

function dispatch(this::Frame, type_, parameters)
            local function_ = AllBinary.extensionNode(this.game, jstr(jReplace(type_, "::", "__")) * jstr("GDNode"), this.registry_pFrame)
            local callerSlot::Bool = Base.isa(function_, GDExtensionExpression) && jIndexOf(type_, "::") == jLastIndexOf(type_, "::") && jArrayLength(parameters) > jArrayLength(((function_)).names_pGDExtensionExpression) && Base.isa(AllBinary.get(this.arguments, parameters[(0 % Int32) + 1]), GDGameLayer)
            local start::Int32 = (jArrayLength(parameters) > (0 % Int32) && (AllBinary.isEmpty(parameters[(0 % Int32) + 1]) || callerSlot) ? (1 % Int32) : (0 % Int32))
            local args = jNewArray(Any, jArrayLength(parameters) + (1 % Int32), nothing)
            let
                local i::Int32 = start
                while i < jArrayLength(parameters)
                local token = parameters[i + 1]
                local dot::Int32 = jIndexOf(token, UInt16('.'))
                if AllBinary.containsKey(this.factories_pFrame, token)
                    args[i - start + (1 % Int32) + 1] = AllBinary.get(this.factories_pFrame, token)
                elseif dot > (0 % Int32) && jIsCollection(AllBinary.get(this.arguments, jSubstring(token, (0 % Int32), dot)), :Map)
                    args[i - start + (1 % Int32) + 1] = AllBinary.get(this.variables, AllBinary.get(this.arguments, jSubstring(token, (0 % Int32), dot)), jSubstring(token, dot + (1 % Int32)))
                elseif AllBinary.containsKey(this.arguments, token)
                    args[i - start + (1 % Int32) + 1] = AllBinary.get(this.arguments, token)
                elseif Base.isa(function_, GDExtensionExpression) && AllBinary.numericParameter(((function_)), i - start + (1 % Int32)) && !Base.isempty(token)
                    args[i - start + (1 % Int32) + 1] = AllBinary.number(this, token)
                elseif jContains(token, "::")
                    args[i - start + (1 % Int32) + 1] = AllBinary.property(this, jReplace(token, "::this.gdUtil.", "::"))
                else
                    args[i - start + (1 % Int32) + 1] = AllBinary.text(this, token)
                end
                    i += Int32(1)
                end
            end
            if Base.isa(function_, GDExtensionExpression)
                local action = (function_)
                local getterName = AllBinary.operatorGetter(action)
                if !Base.isempty(getterName) && jArrayLength(args) > (2 % Int32) && jArrayLength(parameters) >= start + (2 % Int32)
                    local operator = parameters[start + 1]
                    local operand::Float64 = AllBinary.number(this, parameters[start + (1 % Int32) + 1])
                    local target::Int32 = jArrayLength(action.names_pGDExtensionExpression) - (1 % Int32)
                    jArraycopy(args, (3 % Int32), args, (1 % Int32), target - (1 % Int32))
                    local value::Float64 = operand
                    if !("=" == operator)
                        local getter = AllBinary.extensionNode(this.game, getterName, this.registry_pFrame)
                        AllBinary.processExtensionParams(getter, args, jNewArray(Int32, jArrayLength(args), Int32(0)), jNewArray(Int64, jArrayLength(args), Int64(0)), jNewArray(Float32, jArrayLength(args), 0.0f0))
                        local previous::Float64 = AllBinary.doubleValue(((AllBinary.getReturnValue(getter))))
                        let selector = operator
                            if selector == "+"
                                value = previous + operand
                                nothing
                            elseif selector == "-"
                                value = previous - operand
                                nothing
                            elseif selector == "*"
                                value = previous * operand
                                nothing
                            elseif selector == "/"
                                value = jDivide(previous, operand)
                                nothing
                            else
                                throw(jNewException("IllegalArgumentException", jstr("Unsupported operator ") * jstr(operator)))
                            end
                        end
                    end
                    args[target + 1] = value
                end
            end
            AllBinary.processExtensionParams(function_, args, jNewArray(Int32, jArrayLength(args), Int32(0)), jNewArray(Int64, jArrayLength(args), Int64(0)), jNewArray(Float32, jArrayLength(args), 0.0f0))
            return AllBinary.getReturnValue(function_)
end
    

function condition(this::Frame, type_, inverted, parameters)
            if this.receiverDeleted_pFrame
                return false
            end
            if jStartsWith(type_, "PlayingCard::PlayingCard::Check")
                return inverted != AllBinary.checkCard(this, AllBinary.target(this, parameters[(0 % Int32) + 1]), type_, jstr(AllBinary.getOrDefault(this.arguments, parameters[(1 % Int32) + 1], parameters[(1 % Int32) + 1])), parameters[(2 % Int32) + 1])
            end
            if ("GlobalVolume" == type_)
                return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.masterVolume(this.game), parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
            end
            if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == type_) || ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == type_)
                return inverted != AllBinary.justSwitched(this.state, AllBinary.target(this, parameters[(0 % Int32) + 1]), jEndsWith(type_, "BeenChecked"))
            end
            if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == type_)
                local button = AllBinary.target(this, parameters[(0 % Int32) + 1])
                return inverted != (AllBinary.isVisible(button) && AllBinary.hovered(this.state, button, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util)))
            end
            if ("ObjectTimer" == type_)
                return inverted != (AllBinary.timerSeconds(this, parameters) > AllBinary.number(this, parameters[(2 % Int32) + 1]))
            end
            if ("CompareObjectTimer" == type_)
                return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.timerSeconds(this, parameters), parameters[(2 % Int32) + 1], AllBinary.number(this, parameters[(3 % Int32) + 1]))
            end
            let selector = type_
                if selector == "VarGlobal"
                    return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.numericVariable(this, this.game, AllBinary.indexedPath(this, parameters[(0 % Int32) + 1])), parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
                elseif selector == "NumberVariable" || selector == "BuiltinCommonInstructions::CompareNumbers"
                    return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.number(this, parameters[(0 % Int32) + 1]), parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
                elseif selector == "BehaviorActivated"
                    return inverted != AllBinary.enabled(this.state, AllBinary.target(this, parameters[(0 % Int32) + 1]), jstr(AllBinary.getOrDefault(this.arguments, parameters[(1 % Int32) + 1], parameters[(1 % Int32) + 1])))
                elseif selector == "Speed" || selector == "Vitesse"
                    return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.speed(this.state.eventForces, AllBinary.target(this, parameters[(0 % Int32) + 1])), parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
                elseif selector == "MouseButtonPressed"
                    return inverted != AllBinary.pointerDown(this.state)
                elseif selector == "IsCursorOnObject"
                    return inverted != AllBinary.hovered(this.state, AllBinary.target(this, parameters[(0 % Int32) + 1]), AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
                elseif selector == "CompareObjectText" || selector == "TextObject::String"
                    return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.compareTo(AllBinary.Text(AllBinary.target(this, parameters[(0 % Int32) + 1])), AllBinary.text(this, parameters[(2 % Int32) + 1])), parameters[(1 % Int32) + 1], (0 % Int32))
                elseif selector == "VarObjet"
                    local layer = AllBinary.target(this, parameters[(0 % Int32) + 1])
                    local path = AllBinary.indexedPath(this, parameters[(1 % Int32) + 1])
                    local current = (AllBinary.has(this.variables, layer.gdObject, path) ? AllBinary.get(this.variables, layer.gdObject, path) : (0 % Int32))
                    local numericText = AllBinary.trim(jstr(current))
                    local number::Float64 = (Base.isempty(numericText) ? (0 % Int32) : Base.parse(Float64, numericText))
                    return inverted != AllBinary.compare(GDInstructionOperands, number, parameters[(2 % Int32) + 1], AllBinary.number(this, parameters[(3 % Int32) + 1]))
                elseif selector == "VariableChildExists2"
                    if AllBinary.containsKey(this.arguments, parameters[(0 % Int32) + 1])
                        return inverted != AllBinary.has(this.variables, AllBinary.get(this.arguments, parameters[(0 % Int32) + 1]), AllBinary.text(this, parameters[(1 % Int32) + 1]))
                    end
                    nothing
                elseif selector == "BooleanVariable"
                    if AllBinary.contains(parameters[(0 % Int32) + 1], "[")
                        return inverted != (AllBinary.equals(true, AllBinary.get(this.variables, this.scene, AllBinary.indexedPath(this, parameters[(0 % Int32) + 1]))) == AllBinary.truth(this, parameters[(1 % Int32) + 1]))
                    end
                    if AllBinary.containsKey(this.arguments, parameters[(0 % Int32) + 1])
                        return inverted != (AllBinary.truth(this, jstr(AllBinary.get(this.arguments, parameters[(0 % Int32) + 1]))) == AllBinary.truth(this, parameters[(1 % Int32) + 1]))
                    end
                    if AllBinary.hasBehaviorField(this, parameters[(0 % Int32) + 1])
                        return inverted != (AllBinary.equals(true, AllBinary.behaviorField(this, parameters[(0 % Int32) + 1])) == AllBinary.truth(this, parameters[(1 % Int32) + 1]))
                    end
                    nothing
                elseif selector == "StringVariable"
                    if AllBinary.containsKey(this.arguments, parameters[(0 % Int32) + 1]) || AllBinary.hasBehaviorField(this, parameters[(0 % Int32) + 1])
                        local source = (AllBinary.containsKey(this.arguments, parameters[(0 % Int32) + 1]) ? AllBinary.get(this.arguments, parameters[(0 % Int32) + 1]) : AllBinary.behaviorField(this, parameters[(0 % Int32) + 1]))
                        return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.compareTo(jstr(source), AllBinary.text(this, parameters[(2 % Int32) + 1])), parameters[(1 % Int32) + 1], (0 % Int32))
                    end
                    nothing
                elseif selector == "CompareArgumentAsString"
                    local argument = jstr(AllBinary.getOrDefault(this.arguments, AllBinary.text(this, parameters[(0 % Int32) + 1]), ""))
                    return inverted != AllBinary.compare(GDInstructionOperands, jCompareTo(argument, AllBinary.text(this, parameters[(2 % Int32) + 1])), parameters[(1 % Int32) + 1], (0 % Int32))
                elseif selector == "TiledSpriteObject::Opacity"
                    return inverted != AllBinary.compare(GDInstructionOperands, jField(AllBinary.target(this, parameters[(0 % Int32) + 1]).gdObject, Val(:opacity_pFrame), Val(:opacity))[], parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
                elseif selector == "SceneVariableAsBoolean"
                    return inverted != (AllBinary.equals(true, AllBinary.get(this.variables, this.scene, parameters[(0 % Int32) + 1])) == AllBinary.truth(this, parameters[(1 % Int32) + 1]))
                elseif selector == "DepartScene"
                    return inverted != this.state.sceneStarted
                elseif selector == "KeyFromTextPressed"
                    return inverted != AllBinary.held(this.state, AllBinary.text(this, parameters[(1 % Int32) + 1]))
                elseif selector == "KeyFromTextReleased"
                    return inverted != AllBinary.justReleased(this.state, AllBinary.text(this, parameters[(1 % Int32) + 1]))
                elseif selector == "CollisionNP"
                    return inverted != AllBinary.collides(this, parameters[(0 % Int32) + 1], parameters[(1 % Int32) + 1])
                elseif selector == "FlippableCapability::FlippableBehavior::FlippedY" || selector == "FlippedY"
                    return inverted != (AllBinary.target(this, parameters[(0 % Int32) + 1]).gdObject.scaleY < (0 % Int32))
                elseif selector == "FlippableCapability::FlippableBehavior::FlippedX" || selector == "FlippedX"
                    return inverted != (AllBinary.target(this, parameters[(0 % Int32) + 1]).gdObject.scaleX < (0 % Int32))
                elseif selector == "Distance"
                    local dx::Float64 = AllBinary.number(this, jstr(parameters[(0 % Int32) + 1]) * jstr(".CenterX()")) - AllBinary.number(this, jstr(parameters[(1 % Int32) + 1]) * jstr(".CenterX()"))
                    local dy::Float64 = AllBinary.number(this, jstr(parameters[(0 % Int32) + 1]) * jstr(".CenterY()")) - AllBinary.number(this, jstr(parameters[(1 % Int32) + 1]) * jstr(".CenterY()"))
                    return inverted != (jMath_hypot(dx, dy) <= AllBinary.number(this, parameters[(2 % Int32) + 1]))
                elseif selector == "ObjectVariableAsBoolean"
                    local flag = AllBinary.get(this.variables, AllBinary.target(this, parameters[(0 % Int32) + 1]).gdObject, parameters[(1 % Int32) + 1])
                    return inverted != (AllBinary.equals(true, flag) == AllBinary.truth(this, parameters[(2 % Int32) + 1]))
                elseif selector == "PosX" || selector == "PosY"
                    local position::Float64 = AllBinary.number(this, jstr(jstr(jstr(parameters[(0 % Int32) + 1]) * jstr(".")) * jstr(jSubstring(type_, (3 % Int32)))) * jstr("()"))
                    return inverted != AllBinary.compare(GDInstructionOperands, position, parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
                elseif selector == "BoundingBoxCenterX" || selector == "BoundingBoxLeft" || selector == "BoundingBoxRight" || selector == "BoundingBoxCenterY" || selector == "BoundingBoxTop" || selector == "BoundingBoxBottom"
                    return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.property(GDInstructionOperands, AllBinary.target(this, parameters[(0 % Int32) + 1]).gdObject, type_), parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
                elseif selector == "PickedInstancesCount"
                    return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.size(AllBinary.layers(this, parameters[(0 % Int32) + 1])), parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
                elseif selector == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle"
                    return inverted != AllBinary.moving(this.scene.instructions.platforms, AllBinary.target(this, parameters[(0 % Int32) + 1]))
                elseif selector == "PlatformBehavior::CanJump"
                    return inverted != AllBinary.canJump(this.state.platforms, AllBinary.target(this, parameters[(0 % Int32) + 1]))
                elseif selector == "PlatformBehavior::IsJumping"
                    return inverted != AllBinary.jumping(this.state.platforms, AllBinary.target(this, parameters[(0 % Int32) + 1]))
                elseif selector == "GetArgumentAsBoolean"
                    return inverted != AllBinary.truth(this, jstr(AllBinary.get(this.arguments, AllBinary.unquote(GDInstructionOperands, parameters[(0 % Int32) + 1]))))
                else
                    nothing
                end
            end
            if (type_ == "LayerVisible")
                layer = AllBinary.target(this, "Object")
                return inverted != (AllBinary.isVisible(layer) && AllBinary.equals(layer.gdObject.gdLayerName, AllBinary.text(this, parameters[(1 % Int32) + 1])))
            end
            if (type_ == "Visible")
                return inverted != AllBinary.isVisible(AllBinary.target(this, parameters[(0 % Int32) + 1]))
            end
            if (type_ == "SourisX") || (type_ == "SourisY")
                layer = AllBinary.text(this, parameters[(3 % Int32) + 1])
                local coordinate::Float64 = ((type_ == "SourisX") ? jAdd(AllBinary.MouseX(this.util), AllBinary.cameraLeft(this.state, layer)) : jAdd(AllBinary.MouseY(this.util), AllBinary.cameraTop(this.state, layer)))
                return inverted != AllBinary.compare(GDInstructionOperands, coordinate, parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
            end
            if (type_ == "SourisBouton")
                return inverted != this.state.touchStarted
            end
            if (type_ == "Egal")
                return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.number(this, parameters[(0 % Int32) + 1]), parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
            end
            local property::Int32 = jLastIndexOf(type_, "::Property")
            if property > (0 % Int32)
                local name = AllBinary.propertyPath(this, jstr(AllBinary.get(this.arguments, parameters[(1 % Int32) + 1])), jSubstring(type_, property + (10 % Int32)))
                local value = AllBinary.get(this.variables, AllBinary.target(this, parameters[(0 % Int32) + 1]).gdObject, name)
                if jArrayLength(parameters) == (2 % Int32)
                    return inverted != AllBinary.equals(true, value)
                end
                if Base.isa(value, String)
                    return inverted != AllBinary.compare(GDInstructionOperands, jCompareTo(((value)), AllBinary.text(this, parameters[(3 % Int32) + 1])), parameters[(2 % Int32) + 1], (0 % Int32))
                end
                return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.doubleValue(((value))), parameters[(2 % Int32) + 1], AllBinary.number(this, parameters[(3 % Int32) + 1]))
            end
            if jStartsWith(type_, jstr(this.extension) * jstr("::"))
                return inverted != AllBinary.equals(true, AllBinary.dispatch(this, type_, parameters))
            end
            if ("VarScene" == type_)
                if AllBinary.endsWith(parameters[(0 % Int32) + 1], "]")
                    return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.number(this, parameters[(0 % Int32) + 1]), parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
                end
                path = AllBinary.indexedPath(this, parameters[(0 % Int32) + 1])
                local left = (AllBinary.has(this.variables, this.scene, path) ? AllBinary.get(this.variables, this.scene, path) : (0 % Int32))
                return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.doubleValue(((left))), parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
            end
            if ("Angle" == type_)
                layer = (AllBinary.get(this.arguments, parameters[(0 % Int32) + 1]))
                return inverted != AllBinary.compare(GDInstructionOperands, AllBinary.Angle(layer.gdObject), parameters[(1 % Int32) + 1], AllBinary.number(this, parameters[(2 % Int32) + 1]))
            end
            local instruction = AllBinary.newGDInstruction(this.scene, this.game, jNewArray(Any, (0 % Int32), nothing), type_, inverted, parameters)
            AllBinary.putAll(instruction.arguments, this.arguments)
            return AllBinary.execute(instruction)
end
    

function truth(this::Frame, value)
            return jEqualsIgnoreCase("true", value) || jEqualsIgnoreCase("yes", value) || ("1" == value)
end
    

function overlap(this::Frame, a::jOverloadType(:GDGameLayer), b::jOverloadType(:GDGameLayer))
            return a !== b && AllBinary.X(a.gdObject) < AllBinary.X2(b.gdObject) && AllBinary.X2(a.gdObject) > AllBinary.X(b.gdObject) && AllBinary.Y(a.gdObject) < AllBinary.Y2(b.gdObject) && AllBinary.Y2(a.gdObject) > AllBinary.Y(b.gdObject)
end
    

function collides(this::Frame, first, second)
            if !AllBinary.containsKey(this.arguments, first)
                return false
            end
            local a = AllBinary.target(this, first)
            for b in jIterable(AllBinary.layers(this, second))
                if AllBinary.overlap(this, a, b)
                    return true
                end
            end
            return false
end
    

function separate(this::Frame, a::jOverloadType(:GDGameLayer), b::jOverloadType(:GDGameLayer))
            if !AllBinary.overlap(this, a, b)
                return
            end
            local left::Int32 = jSub(AllBinary.X(b.gdObject), AllBinary.X2(a.gdObject))
            local right::Int32 = jSub(AllBinary.X2(b.gdObject), AllBinary.X(a.gdObject))
            local top::Int32 = jSub(AllBinary.Y(b.gdObject), AllBinary.Y2(a.gdObject))
            local bottom::Int32 = jSub(AllBinary.Y2(b.gdObject), AllBinary.Y(a.gdObject))
            local dx::Int32 = (Base.abs(left) < Base.abs(right) ? left : right)
            local dy::Int32 = (Base.abs(top) < Base.abs(bottom) ? top : bottom)
            local horizontal::Bool = Base.abs(dx) < Base.abs(dy)
            AllBinary.setPosition(a, jAdd(AllBinary.X(a.gdObject), ((horizontal ? dx : (0 % Int32)))), jAdd(AllBinary.Y(a.gdObject), ((horizontal ? (0 % Int32) : dy))), AllBinary.getZP(a))
            AllBinary.updateGDObject(a, (0 % Int32))
        nothing
end
    

function target(this::Frame, name)
            local value = AllBinary.get(this.arguments, name)
            if !(Base.isa(value, GDGameLayer))
                throw(jNewException("IllegalArgumentException", jstr("Missing object ") * jstr(name)))
            end
            return (value)
end
    

function propertyPath(this::Frame, behavior, property)
            return jstr(jstr(jstr("__behavior.") * jstr(behavior)) * jstr(".")) * jstr(property)
end
    

function defaultValue(this::Frame, key, type_, value)
            local path = AllBinary.propertyPath(this, jstr(AllBinary.get(this.arguments, "Behavior")), key)
            local owner = AllBinary.target(this, "Object")
            if !AllBinary.has(this.variables, owner.gdObject, path)
                local initial = nothing
                if (type_ == "Number")
                    initial = (Base.isempty(value) ? 0.0 : Base.parse(Float64, jReplace(value, UInt16(','), UInt16('.'))))
                elseif (type_ == "Boolean")
                    initial = AllBinary.valueOf(Boolean, value)
                else
                    initial = value
                end
                AllBinary.set(this.variables, owner.gdObject, path, initial)
            end
        nothing
end
    

function fieldPath(this::Frame, key)
            return AllBinary.propertyPath(this, jstr(AllBinary.get(this.arguments, "Behavior")), key)
end
    

function hasBehaviorField(this::Frame, key)
            return AllBinary.containsKey(this.arguments, "Behavior") && Base.isa(AllBinary.get(this.arguments, "Object"), GDGameLayer) && AllBinary.has(this.variables, AllBinary.target(this, "Object").gdObject, AllBinary.fieldPath(this, key))
end
    

function behaviorField(this::Frame, key)
            return AllBinary.get(this.variables, AllBinary.target(this, "Object").gdObject, AllBinary.fieldPath(this, key))
end
    

function text(this::Frame, value)
            local expression = jTrim(value)
            if !AllBinary.containsKey(this.arguments, expression) && AllBinary.hasBehaviorField(this, expression)
                local field = AllBinary.behaviorField(this, expression)
                if Base.isa(field, String)
                    return (field)
                end
            end
            local dot::Int32 = jIndexOf(expression, UInt16('.'))
            local separator::Int32 = jIndexOf(expression, "::")
            if dot > (0 % Int32) && separator > dot && jEndsWith(expression, "()") && jIndexOf(expression, UInt16('(')) == jLength(expression) - (2 % Int32) && Base.isa(AllBinary.get(this.arguments, jSubstring(expression, (0 % Int32), dot)), GDGameLayer) && jIndexOf(expression, UInt16(' ')) < (0 % Int32) && jIndexOf(expression, UInt16('+')) < (0 % Int32)
                return jstr(AllBinary.property(this, jReplace(expression, "::this.gdUtil.", "::")))
            end
            return jSuperInvoke(AllBinary.text, GDInstructionOperands, this, value)
end
    

function property(this::Frame, expression)
            local dot::Int32 = jIndexOf(expression, UInt16('.'))
            local marker::Int32 = jIndexOf(expression, "::")
            local name = jSubstring(expression, dot + (1 % Int32), marker)
            local behavior = jstr(AllBinary.getOrDefault(this.arguments, name, name))
            local owner = AllBinary.target(this, jSubstring(expression, (0 % Int32), dot))
            local member = jSubstring(expression, marker + (2 % Int32), jLength(expression) - (2 % Int32))
            if ("PlayingCard" == behavior) || (("Behavior" == name) && ("PlayingCard" == this.behaviorType))
                if ("Value" == member) || ("SuiteId" == member) || ("Id" == member)
                    return AllBinary.cardNumber(GDInstructionOperands, AllBinary.cardId(this, owner, behavior), member)
                end
            end
            if (member == "MaxSpeed")
                return AllBinary.maximumSpeed(this.state.platforms, owner)
            end
            if jStartsWith(member, "Property")
                return AllBinary.get(this.variables, owner.gdObject, AllBinary.propertyPath(this, behavior, jSubstring(member, (8 % Int32))))
            end
            local type_ = (("Behavior" == name) && !Base.isempty(this.behaviorType) ? this.behaviorType : behavior)
            local node = AllBinary.extensionNode(this.game, jstr(jstr(jstr(jstr(jstr(this.extension) * jstr("__")) * jstr(type_)) * jstr("__")) * jstr(member)) * jstr("GDNode"), this.registry_pFrame)
            AllBinary.processExtensionParams(node, Any[this, owner, behavior], jNewArray(Int32, (3 % Int32), Int32(0)), jNewArray(Int64, (3 % Int32), Int64(0)), jNewArray(Float32, (3 % Int32), 0.0f0))
            return AllBinary.getReturnValue(node)
end
    

function number(this::Frame, source)
            local expression = jReplace(jReplace(jTrim(source), "::this.gdUtil.", "::"), "this.gdUtil.", "")
            if jStartsWith(expression, "PlayingCard::")
                return jAs(Float64, jSuperInvoke(AllBinary.number, GDInstructionOperands, this, expression))
            end
            if AllBinary.hasBehaviorField(this, expression) && Base.isa(AllBinary.behaviorField(this, expression), Number)
                return jAs(Float64, AllBinary.doubleValue(((AllBinary.behaviorField(this, expression)))))
            end
            if jStartsWith(expression, "Inventories[")
                return jAs(Float64, jSuperInvoke(AllBinary.number, GDInstructionOperands, this, AllBinary.structurePath(this, expression)))
            end
            if jStartsWith(expression, "round(") && jEndsWith(expression, ")")
                return jAs(Float64, jMath_round(AllBinary.number(this, jSubstring(expression, (6 % Int32), jLength(expression) - (1 % Int32)))))
            end
            if jStartsWith(expression, "RandomFloatInRange(") && jEndsWith(expression, ")")
                local args = jSubstring(expression, (19 % Int32), jLength(expression) - (1 % Int32))
                local split::Int32 = AllBinary.operator(GDInstructionOperands, args, ",")
                return jAs(Float64, AllBinary.RandomFloatInRange(this.util, AllBinary.number(this, jSubstring(args, (0 % Int32), split)), AllBinary.number(this, jSubstring(args, split + (1 % Int32)))))
            end
            if jStartsWith(expression, "max(") && jEndsWith(expression, ")")
                args = jSubstring(expression, (4 % Int32), jLength(expression) - (1 % Int32))
                split = jAs(Int32, AllBinary.operator(GDInstructionOperands, args, ","))
                return jAs(Float64, Base.max(AllBinary.number(this, jSubstring(args, (0 % Int32), split)), AllBinary.number(this, jSubstring(args, split + (1 % Int32)))))
            end
            local dot::Int32 = jIndexOf(expression, UInt16('.'))
            if dot > (0 % Int32) && jIndexOf(expression, "::") > dot && Base.isa(AllBinary.get(this.arguments, jSubstring(expression, (0 % Int32), dot)), GDGameLayer) && jEndsWith(expression, "()") && jIndexOf(expression, UInt16('(')) == jLength(expression) - (2 % Int32) && jIndexOf(expression, UInt16('*')) < (0 % Int32) && jIndexOf(expression, UInt16('/')) < (0 % Int32) && jIndexOf(expression, UInt16('+')) < (0 % Int32) && jIndexOf(expression, UInt16('-')) < (0 % Int32)
                return jAs(Float64, AllBinary.doubleValue(((AllBinary.property(this, expression)))))
            end
            return jAs(Float64, jSuperInvoke(AllBinary.number, GDInstructionOperands, this, expression))
end
    

function paintColor(this::Frame, drawing::jOverloadType(:GDPrimitiveDrawing), color, alpha)
        alpha = jAs(Int32, alpha)
            local first::Int32 = jIndexOf(color, UInt16(';'))
            local last::Int32 = jLastIndexOf(color, UInt16(';'))
            local rgb::Int32 = jAdd(jAdd(jMul(jParseInteger(Int32, jSubstring(color, (0 % Int32), first)), (65536 % Int32)), jMul(jParseInteger(Int32, jSubstring(color, first + (1 % Int32), last)), (256 % Int32))), jParseInteger(Int32, jSubstring(color, last + (1 % Int32))))
            AllBinary.addFillColor(drawing, AllBinary.createInstanceA(AllBinary.getInstance(BasicColorFactory), alpha << (24 % Int32), rgb))
        nothing
end
    

function draw(this::Frame, kind, args)
            local drawing = (AllBinary.target(this, args[(0 % Int32) + 1]).primitiveDrawing)
            let selector = kind
                if selector == "FillOpacity"
                    this.opacity_pFrame = (jToInt32(AllBinary.number(this, args[(2 % Int32) + 1])) % Int32)
                    return
                elseif selector == "OutlineOpacity"
                    this.outlineOpacity_pFrame = (jToInt32(AllBinary.number(this, args[(2 % Int32) + 1])) % Int32)
                    return
                elseif selector == "OutlineSize"
                    this.outlineWidth_pFrame = (jToInt32(AllBinary.number(this, args[(2 % Int32) + 1])) % Int32)
                    return
                elseif selector == "FillColor"
                    this.fillColor_pFrame = AllBinary.color(this, args[(1 % Int32) + 1])
                    return
                elseif selector == "OutlineColor"
                    this.outlineColor_pFrame = AllBinary.color(this, args[(1 % Int32) + 1])
                    return
                elseif selector == "Rectangle"
                    local x::Int32 = (jToInt32(AllBinary.number(this, args[(1 % Int32) + 1])) % Int32)
                    local y::Int32 = (jToInt32(AllBinary.number(this, args[(2 % Int32) + 1])) % Int32)
                    local right::Int32 = (jToInt32(AllBinary.number(this, args[(3 % Int32) + 1])) % Int32)
                    local bottom::Int32 = (jToInt32(AllBinary.number(this, args[(4 % Int32) + 1])) % Int32)
                    local border::Int32 = this.outlineWidth_pFrame
                    if border > (0 % Int32)
                        AllBinary.paintColor(this, drawing, this.outlineColor_pFrame, this.outlineOpacity_pFrame)
                        AllBinary.addFillRectangle(drawing, x, y, right, bottom)
                    end
                    AllBinary.paintColor(this, drawing, this.fillColor_pFrame, this.opacity_pFrame)
                    AllBinary.addFillRectangle(drawing, x + border, y + border, right - border, bottom - border)
                    return
                elseif selector == "Circle"
                    local cx::Int32 = (jToInt32(AllBinary.number(this, args[(1 % Int32) + 1])) % Int32)
                    local cy::Int32 = (jToInt32(AllBinary.number(this, args[(2 % Int32) + 1])) % Int32)
                    local radius::Int32 = (jToInt32(AllBinary.number(this, args[(3 % Int32) + 1])) % Int32)
                    AllBinary.paintColor(this, drawing, this.fillColor_pFrame, this.opacity_pFrame)
                    let
                        local row::Int32 = -radius
                        while row <= radius
                        local chord::Int32 = (jToInt32(jMath_sqrt(Float64(radius) * Float64(radius) - Float64(row) * Float64(row))) % Int32)
                        AllBinary.addFillRectangle(drawing, cx - chord, cy + row, cx + chord + (1 % Int32), cy + row + (1 % Int32))
                            row += Int32(1)
                        end
                    end
                    return
                else
                    throw(jNewException("UnsupportedOperationException", jstr("Primitive drawing ") * jstr(kind)))
                end
            end
        nothing
end
    

function color(this::Frame, arg)
            return (jContains(arg, "::") ? jstr(AllBinary.property(this, jReplace(arg, "::this.gdUtil.", "::"))) : AllBinary.text(this, arg))
end
    

function action(this::Frame, type_, inverted, parameters)
            if this.receiverDeleted_pFrame
                return
            end
            let selector = type_
                if selector == "PlayingCard::PlayingCard::SetCardId"
                    AllBinary.setCardId(this, AllBinary.target(this, parameters[(0 % Int32) + 1]), jstr(AllBinary.getOrDefault(this.arguments, parameters[(1 % Int32) + 1], parameters[(1 % Int32) + 1])), AllBinary.number(this, parameters[(2 % Int32) + 1]))
                    return
                elseif selector == "Tween::TweenBehavior::AddObjectWidthTween2" || selector == "Tween::TweenBehavior::AddObjectHeightTween2"
                    AllBinary.startSize(this.state.tweens, AllBinary.target(this, parameters[(0 % Int32) + 1]), AllBinary.text(this, parameters[(2 % Int32) + 1]), jEndsWith(type_, "WidthTween2"), AllBinary.number(this, parameters[(3 % Int32) + 1]), AllBinary.text(this, parameters[(4 % Int32) + 1]), AllBinary.sceneTime(this.state), jToInt64((1000.0 * AllBinary.number(this, parameters[(5 % Int32) + 1]))), AllBinary.truth(this, parameters[(6 % Int32) + 1]))
                    return
                elseif selector == "TextObject::ChangeColor"
                    let jO = AllBinary.textStyle(AllBinary.target(this, parameters[(0 % Int32) + 1])); jO.color = AllBinary.rgb(GDRichText, AllBinary.text(this, parameters[(1 % Int32) + 1])); end
                    return
                elseif selector == "TextObject::ShowShadow"
                    let jO = AllBinary.textStyle(AllBinary.target(this, parameters[(0 % Int32) + 1])); jO.shadow = ("yes" == parameters[(1 % Int32) + 1]) || (parameters[(1 % Int32) + 1] == "true"); end
                    return
                elseif selector == "TextObject::SetOutline"
                    local outline = AllBinary.textStyle(AllBinary.target(this, parameters[(0 % Int32) + 1]))
                    outline.outline = AllBinary.rgb(GDRichText, AllBinary.text(this, parameters[(1 % Int32) + 1]))
                    outline.outlineWidth = (jToInt32(AllBinary.number(this, parameters[(2 % Int32) + 1])) % Int32)
                    return
                elseif selector == "TextObject::SetShadow"
                    local shadow = AllBinary.textStyle(AllBinary.target(this, parameters[(0 % Int32) + 1]))
                    shadow.shadowColor = AllBinary.rgb(GDRichText, AllBinary.text(this, parameters[(1 % Int32) + 1]))
                    shadow.distance = (jToInt32(AllBinary.number(this, parameters[(3 % Int32) + 1])) % Int32)
                    shadow.direction = AllBinary.number(this, parameters[(4 % Int32) + 1])
                    return
                elseif selector == "TextObject::Text::SetFontSize"
                    let jO = AllBinary.textStyle(AllBinary.target(this, parameters[(0 % Int32) + 1])); jO.size = Base.max((1 % Int32), (jToInt32(AllBinary.number(this, parameters[(2 % Int32) + 1])) % Int32)); end
                    return
                elseif selector == "TextObject::String"
                    local label = AllBinary.target(this, parameters[(0 % Int32) + 1])
                    local content = AllBinary.text(this, parameters[(2 % Int32) + 1])
                    AllBinary.setText(label, (("+" == parameters[(1 % Int32) + 1]) ? jstr(AllBinary.Text(label)) * jstr(content) : content))
                    return
                elseif selector == "TiledSpriteObject::Opacity" || selector == "SetX" || selector == "SetY"
                    local eventAction = ((type_ == "SetX") ? "MettreX" : ((type_ == "SetY") ? "MettreY" : ((type_ == "TiledSpriteObject::Opacity") ? "Opacity" : type_)))
                    local actionArgs = AllBinary.copyOf(Arrays, parameters, jArrayLength(parameters))
                    if (type_ == "SetX") || (type_ == "SetY")
                        actionArgs[(2 % Int32) + 1] = jstr(AllBinary.number(this, parameters[(2 % Int32) + 1]))
                    end
                    local action = AllBinary.newGDInstruction(this.scene, this.game, jNewArray(Any, (0 % Int32), nothing), eventAction, false, actionArgs)
                    AllBinary.putAll(action.arguments, this.arguments)
                    AllBinary.execute(action)
                    return
                elseif selector == "RotateTowardAngle"
                    local turning = AllBinary.target(this, parameters[(0 % Int32) + 1])
                    local difference::Float64 = jMath_IEEEremainder(jSub(AllBinary.number(this, parameters[(1 % Int32) + 1]), AllBinary.Angle(turning.gdObject)), 360.0)
                    local speedLimit::Float64 = Base.abs(AllBinary.number(this, parameters[(2 % Int32) + 1]))
                    local maxTurn::Float64 = (speedLimit == 0.0 ? (180 % Int32) : jMul(speedLimit, AllBinary.TimeDelta(this.util)))
                    AllBinary.rotate(this.state.eventForces, turning, Base.max(-maxTurn, Base.min(maxTurn, difference)))
                    return
                elseif selector == "SetAngle"
                    local rotated = AllBinary.target(this, parameters[(0 % Int32) + 1])
                    AllBinary.setAngle(rotated.gdObject, jNarrow(Int16, jMath_round(AllBinary.number(this, parameters[(2 % Int32) + 1]))), rotated)
                    return
                elseif selector == "AddForceTowardPosition" || selector == "RotateTowardPosition"
                    local aimed = AllBinary.target(this, parameters[(0 % Int32) + 1])
                    local dx::Float64 = jSub(AllBinary.number(this, parameters[(1 % Int32) + 1]), AllBinary.CenterX(aimed.gdObject))
                    local dy::Float64 = jSub(AllBinary.number(this, parameters[(2 % Int32) + 1]), AllBinary.CenterY(aimed.gdObject))
                    if dx == 0.0 && dy == 0.0
                        return
                    end
                    local direction::Float64 = jMath_toDegrees(jMath_atan2(dy, dx))
                    if ("AddForceTowardPosition" == type_)
                        AllBinary.add(this.state.eventForces, aimed, direction, AllBinary.number(this, parameters[(3 % Int32) + 1]))
                    else
                        local current::Float64 = AllBinary.Angle(aimed.gdObject)
                        local speed::Float64 = Base.abs(AllBinary.number(this, parameters[(3 % Int32) + 1]))
                        local limit::Float64 = (speed == 0.0 ? (180 % Int32) : jMul(speed, AllBinary.TimeDelta(this.util)))
                        local turn::Float64 = jMath_IEEEremainder(direction - current, (360 % Int32))
                        AllBinary.setAngle(aimed.gdObject, jNarrow(Int16, jMath_round(jAdd(current, Base.max(-limit, Base.min(limit, turn))))), aimed)
                    end
                    return
                elseif selector == "AddForceAL"
                    AllBinary.add(this.state.eventForces, AllBinary.target(this, parameters[(0 % Int32) + 1]), AllBinary.number(this, parameters[(1 % Int32) + 1]), AllBinary.number(this, parameters[(2 % Int32) + 1]))
                    return
                elseif selector == "ClearForces" || selector == "Arreter"
                    AllBinary.stop(this.state.eventForces, AllBinary.target(this, parameters[(0 % Int32) + 1]))
                    return
                elseif selector == "SetNumberVariable"
                    if AllBinary.hasBehaviorField(this, parameters[(0 % Int32) + 1])
                        AllBinary.assign(this, AllBinary.target(this, "Object").gdObject, AllBinary.fieldPath(this, parameters[(0 % Int32) + 1]), parameters[(1 % Int32) + 1], parameters[(2 % Int32) + 1])
                        return
                    end
                    AllBinary.assign(this, parameters[(0 % Int32) + 1], parameters[(1 % Int32) + 1], parameters[(2 % Int32) + 1])
                    return
                elseif selector == "SetBooleanVariable"
                    if AllBinary.hasBehaviorField(this, parameters[(0 % Int32) + 1])
                        AllBinary.set(this.variables, AllBinary.target(this, "Object").gdObject, AllBinary.fieldPath(this, parameters[(0 % Int32) + 1]), AllBinary.truth(this, parameters[(1 % Int32) + 1]))
                        return
                    end
                    nothing
                elseif selector == "SetStringVariable"
                    if !AllBinary.hasBehaviorField(this, parameters[(0 % Int32) + 1]) && ("=" == parameters[(1 % Int32) + 1])
                        AllBinary.set(this.variables, this.scene, AllBinary.indexedPath(this, parameters[(0 % Int32) + 1]), AllBinary.text(this, parameters[(2 % Int32) + 1]))
                        return
                    end
                    if AllBinary.hasBehaviorField(this, parameters[(0 % Int32) + 1])
                        local prefix = (("+" == parameters[(1 % Int32) + 1]) ? jstr(AllBinary.behaviorField(this, parameters[(0 % Int32) + 1])) : "")
                        AllBinary.set(this.variables, AllBinary.target(this, "Object").gdObject, AllBinary.fieldPath(this, parameters[(0 % Int32) + 1]), jstr(prefix) * jstr(AllBinary.text(this, parameters[(2 % Int32) + 1])))
                        return
                    end
                    nothing
                elseif selector == "PlaySound"
                    AllBinary.playExtensionSound(this.game, parameters[(1 % Int32) + 1])
                    return
                elseif selector == "SceneVariablePushNumber" || selector == "SceneVariableRemoveAt" || selector == "GlobalVariableRemoveAt" || selector == "GlobalVariablePushString" || selector == "PushStringToObjectVariable" || selector == "CopyVariableToArgument" || selector == "CopyVariableToArgument2" || selector == "CopyArgumentToVariable" || selector == "CopyArgumentToVariable2" || selector == "SetZOrder" || selector == "VariableRemoveChild"
                    local operation = (("CopyArgumentToVariable" == type_) ? "CopyArgumentToVariable2" : type_)
                    local copyOut::Bool = (type_ == "CopyVariableToArgument") || (type_ == "CopyVariableToArgument2")
                    local operands = (copyOut ? Any[parameters[(0 % Int32) + 1], AllBinary.indexedPath(this, parameters[(1 % Int32) + 1])] : parameters)
                    local instruction = AllBinary.newGDInstruction(this.scene, this.game, jNewArray(Any, (0 % Int32), nothing), operation, false, operands)
                    AllBinary.putAll(instruction.arguments, this.arguments)
                    AllBinary.execute(instruction)
                    return
                elseif selector == "ResetTimer"
                    AllBinary.resetTimer(this.state, AllBinary.text(this, parameters[(1 % Int32) + 1]))
                    return
                elseif selector == "RemoveTimer"
                    AllBinary.removeTimer(this.state, AllBinary.text(this, parameters[(1 % Int32) + 1]))
                    return
                elseif selector == "ModVarGlobal"
                    AllBinary.assign(this, this.game, AllBinary.indexedPath(this, parameters[(0 % Int32) + 1]), parameters[(1 % Int32) + 1], parameters[(2 % Int32) + 1])
                    return
                elseif selector == "ModVarGlobalTxt"
                    begin
                        local path = AllBinary.indexedPath(this, parameters[(0 % Int32) + 1])
                        local before = (("+" == parameters[(1 % Int32) + 1]) && AllBinary.has(this.variables, this.game, path) ? AllBinary.toString(AllBinary.get(this.variables, this.game, path)) : "")
                        AllBinary.set(this.variables, this.game, path, jstr(before) * jstr(AllBinary.text(this, parameters[(2 % Int32) + 1])))
                        return
                    end
                elseif selector == "SetGlobalVariableAsBoolean"
                    AllBinary.set(this.variables, this.game, AllBinary.indexedPath(this, parameters[(0 % Int32) + 1]), AllBinary.truth(this, parameters[(1 % Int32) + 1]))
                    return
                elseif selector == "ResetObjectTimer"
                    AllBinary.resetObjectTimer(this.state, AllBinary.target(this, parameters[(0 % Int32) + 1]), AllBinary.text(this, parameters[(1 % Int32) + 1]))
                    return
                elseif selector == "RemoveObjectTimer"
                    AllBinary.removeObjectTimer(this.state, AllBinary.target(this, parameters[(0 % Int32) + 1]), AllBinary.text(this, parameters[(1 % Int32) + 1]))
                    return
                elseif selector == "SetReturnBoolean"
                    this.returned_pFrame = AllBinary.truth(this, parameters[(0 % Int32) + 1])
                    this.hasReturn_pFrame = true
                    return
                elseif selector == "SetReturnString"
                    this.returned_pFrame = AllBinary.text(this, parameters[(0 % Int32) + 1])
                    this.hasReturn_pFrame = true
                    return
                elseif selector == "EnableEffect" || selector == "SetEffectStringParameter"
                    local effect = AllBinary.newGDInstruction(this.scene, this.game, jNewArray(Any, (0 % Int32), nothing), type_, false, parameters)
                    AllBinary.putAll(effect.arguments, this.arguments)
                    AllBinary.execute(effect)
                    return
                elseif selector == "SetSceneVariableAsBoolean"
                    AllBinary.set(this.variables, this.scene, AllBinary.indexedPath(this, parameters[(0 % Int32) + 1]), AllBinary.truth(this, parameters[(1 % Int32) + 1]))
                    return
                elseif selector == "Create"
                    local name = parameters[(1 % Int32) + 1]
                    if !AllBinary.containsKey(this.factories_pFrame, name)
                        throw(jNewException("IllegalArgumentException", jstr("No creation binding for ") * jstr(name)))
                    end
                    local created = AllBinary.create(AllBinary.get(this.factories_pFrame, name), this.state, (jToInt32(AllBinary.number(this, parameters[(2 % Int32) + 1])) % Int32), (jToInt32(AllBinary.number(this, parameters[(3 % Int32) + 1])) % Int32), AllBinary.text(this, parameters[(4 % Int32) + 1]))
                    AllBinary.add(AllBinary.layers(this, name), created)
                    AllBinary.select(this, name, created)
                    return
                elseif selector == "ChangeWidth" || selector == "ChangeHeight"
                    local target = AllBinary.target(this, parameters[(0 % Int32) + 1])
                    local size::Int32 = (jToInt32(AllBinary.number(this, parameters[(2 % Int32) + 1])) % Int32)
                    if !("=" == parameters[(1 % Int32) + 1])
                        throw(jNewException("UnsupportedOperationException", jstr(jstr(type_) * jstr(" ")) * jstr(parameters[(1 % Int32) + 1])))
                    end
                    AllBinary.updateSize(target.gdObject, ((type_ == "ChangeWidth") ? size : target.gdObject.width), ((type_ == "ChangeHeight") ? size : target.gdObject.height))
                    AllBinary.updateSize(target)
                    return
                elseif selector == "Delete"
                    for anyType in jIterable(AllBinary.layers(this, parameters[(0 % Int32) + 1]))
                        if !AllBinary.isDestroyed(anyType)
                            AllBinary.setDestroyed(anyType, true)
                        end
                    end
                    AllBinary.clear(AllBinary.layers(this, parameters[(0 % Int32) + 1]))
                    if ("Object" == parameters[(0 % Int32) + 1]) && AllBinary.containsKey(this.arguments, "Behavior")
                        this.receiverDeleted_pFrame = true
                    end
                    AllBinary.remove(this.arguments, parameters[(0 % Int32) + 1])
                    return
                elseif selector == "TopDownMovementBehavior::SimulateLeftKey" || selector == "TopDownMovementBehavior::SimulateRightKey" || selector == "TopDownMovementBehavior::SimulateUpKey" || selector == "TopDownMovementBehavior::SimulateDownKey"
                    AllBinary.control(this.state.topDown, AllBinary.target(this, parameters[(0 % Int32) + 1]), jSubstring(type_, jAdd(jIndexOf(type_, "::Simulate"), (10 % Int32)), jLength(type_) - (3 % Int32)))
                    return
                elseif selector == "PlatformBehavior::SimulateRightKey" || selector == "PlatformBehavior::SimulateLeftKey"
                    AllBinary.control(this.state.platforms, AllBinary.target(this, parameters[(0 % Int32) + 1]), (jEndsWith(type_, "RightKey") ? "Right" : "Left"))
                    return
                elseif selector == "PlatformBehavior::MaxSpeed"
                    AllBinary.setMaximumSpeed(this.state.platforms, AllBinary.target(this, parameters[(0 % Int32) + 1]), AllBinary.number(this, parameters[(3 % Int32) + 1]))
                    return
                elseif selector == "PlatformBehavior::IgnoreDefaultControls"
                    AllBinary.ignoreControls(this.state.platforms, AllBinary.target(this, parameters[(0 % Int32) + 1]), AllBinary.truth(this, parameters[(2 % Int32) + 1]))
                    return
                elseif selector == "PlatformBehavior::ChangePlatformType"
                    AllBinary.jumpThrough(this.state.platforms, AllBinary.target(this, parameters[(0 % Int32) + 1]), ("Jumpthru" == AllBinary.text(this, parameters[(2 % Int32) + 1])))
                    return
                elseif selector == "SetBooleanObjectVariable" || selector == "SetObjectVariableAsBoolean"
                    AllBinary.set(this.variables, AllBinary.target(this, parameters[(0 % Int32) + 1]).gdObject, parameters[(1 % Int32) + 1], AllBinary.truth(this, parameters[(2 % Int32) + 1]))
                    return
                elseif selector == "SeparateFromObjects"
                    for other in jIterable(AllBinary.layers(this, parameters[(1 % Int32) + 1]))
                        AllBinary.separate(this, AllBinary.target(this, parameters[(0 % Int32) + 1]), other)
                    end
                    return
                elseif selector == "SetStringObjectVariable"
                    local ownerLayer = AllBinary.target(this, parameters[(0 % Int32) + 1])
                    local fieldName = AllBinary.indexedPath(this, parameters[(1 % Int32) + 1])
                    prefix = (("+" == parameters[(2 % Int32) + 1]) && AllBinary.has(this.variables, ownerLayer.gdObject, fieldName) ? jstr(AllBinary.get(this.variables, ownerLayer.gdObject, fieldName)) : "")
                    AllBinary.set(this.variables, ownerLayer.gdObject, fieldName, jstr(prefix) * jstr(AllBinary.text(this, parameters[(3 % Int32) + 1])))
                    return
                elseif selector == "SetNumberObjectVariable" || selector == "ModVarObjet"
                    AllBinary.assign(this, AllBinary.target(this, parameters[(0 % Int32) + 1]).gdObject, parameters[(1 % Int32) + 1], parameters[(2 % Int32) + 1], parameters[(3 % Int32) + 1])
                    return
                else
                    nothing
                end
            end
            if jStartsWith(type_, "PrimitiveDrawing::")
                AllBinary.draw(this, jSubstring(type_, jLength("PrimitiveDrawing::")), parameters)
                return
            end
            if (type_ == "Montre") || (type_ == "Cache") || (type_ == "Show") || (type_ == "Hide")
                AllBinary.setVisible(AllBinary.target(this, parameters[(0 % Int32) + 1]), (type_ == "Montre") || (type_ == "Show"))
                return
            end
            local separator::Int32 = jLastIndexOf(type_, "::")
            if separator > (0 % Int32)
                local member = jSubstring(type_, separator + (2 % Int32))
                if jStartsWith(member, "SetProperty") && jArrayLength(parameters) == (3 % Int32)
                    local behavior = jstr(AllBinary.getOrDefault(this.arguments, parameters[(1 % Int32) + 1], parameters[(1 % Int32) + 1]))
                    path = AllBinary.propertyPath(this, behavior, jSubstring(member, jLength("SetProperty")))
                    AllBinary.set(this.variables, AllBinary.target(this, parameters[(0 % Int32) + 1]).gdObject, path, AllBinary.truth(this, parameters[(2 % Int32) + 1]))
                    return
                end
                if jStartsWith(member, "SetProperty") && jArrayLength(parameters) == (4 % Int32)
                    behavior = jstr(AllBinary.getOrDefault(this.arguments, parameters[(1 % Int32) + 1], parameters[(1 % Int32) + 1]))
                    path = AllBinary.propertyPath(this, behavior, jSubstring(member, jLength("SetProperty")))
                    local owner = AllBinary.target(this, parameters[(0 % Int32) + 1]).gdObject
                    if Base.isa(AllBinary.get(this.variables, owner, path), String)
                        AllBinary.set(this.variables, owner, path, AllBinary.text(this, parameters[(3 % Int32) + 1]))
                    else
                        AllBinary.assign(this, owner, path, parameters[(2 % Int32) + 1], parameters[(3 % Int32) + 1])
                    end
                    return
                end
                if jArrayLength(parameters) >= (4 % Int32) && AllBinary.equals(parameters[(2 % Int32) + 1], "=")
                    local node = AllBinary.extensionNode(this.game, jstr(jReplace(type_, "::", "__")) * jstr("GDNode"), this.registry_pFrame)
                    local objects = Any[this, AllBinary.target(this, parameters[(0 % Int32) + 1]), parameters[(1 % Int32) + 1], AllBinary.valueOf(Double, AllBinary.number(this, parameters[(3 % Int32) + 1]))]
                    AllBinary.processExtensionParams(node, objects, jNewArray(Int32, (4 % Int32), Int32(0)), jNewArray(Int64, (4 % Int32), Int64(0)), jNewArray(Float32, (4 % Int32), 0.0f0))
                    return
                end
            end
            if jStartsWith(type_, jstr(this.extension) * jstr("::"))
                AllBinary.dispatch(this, type_, parameters)
                return
            end
            throw(jNewException("UnsupportedOperationException", jstr("Extension action ") * jstr(type_)))
        nothing
end
    

function setResult(this::Frame, expression)
            this.result_pFrame = AllBinary.number(this, expression)
        nothing
end

