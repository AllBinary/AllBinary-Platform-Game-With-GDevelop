# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.logic.io.file.FileSystem
# java-import java.lang.reflect.Array
# java-import java.text.NumberFormat
# java-import java.util.ArrayList
# java-import java.util.HashMap
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDRichText
# java-import org.allbinary.game.layer.SoftJoystickInterface
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.game.layout.GDUtil

# Resolve operands against the selected instance and the generated scene and game globals. 
mutable struct GDInstructionOperands <: JObject
    scene::Any
    game::Any
    state::Any
    variables::Any
    util::Any
    arguments::Any
    selection::Any
    other_pGDInstructionOperands::Any
    context::Any
    selected::Int32
    nearestNode::Int32
    instanceFilters::Any
    pointerSource::Bool
    pointerSelection::Any
    countLayers_pGDInstructionOperands::Any
    positionFilters_pGDInstructionOperands::Any
    pointOffsetX::Int32
    pointOffsetY::Int32
    GDInstructionOperands() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), nothing, false, nothing, nothing, nothing, Int32(0), Int32(0))
end

const GDInstructionOperands_RANKS_PER_SUITValue = Ref{Int32}(Int32(0))
const GDInstructionOperands_RANKS_PER_SUITSet = Ref(false)
function staticGet_RANKS_PER_SUIT(::Type{GDInstructionOperands})
    if !GDInstructionOperands_RANKS_PER_SUITSet[]
        GDInstructionOperands_RANKS_PER_SUITSet[] = true
        GDInstructionOperands_RANKS_PER_SUITValue[] = (13 % Int32)
    end
    GDInstructionOperands_RANKS_PER_SUITValue[]
end
function staticSet_RANKS_PER_SUIT(::Type{GDInstructionOperands}, value)
    GDInstructionOperands_RANKS_PER_SUITSet[] = true
    GDInstructionOperands_RANKS_PER_SUITValue[] = value
end
const GDInstructionOperands_SUITSValue = Ref{Int32}(Int32(0))
const GDInstructionOperands_SUITSSet = Ref(false)
function staticGet_SUITS(::Type{GDInstructionOperands})
    if !GDInstructionOperands_SUITSSet[]
        GDInstructionOperands_SUITSSet[] = true
        GDInstructionOperands_SUITSValue[] = (4 % Int32)
    end
    GDInstructionOperands_SUITSValue[]
end
function staticSet_SUITS(::Type{GDInstructionOperands}, value)
    GDInstructionOperands_SUITSSet[] = true
    GDInstructionOperands_SUITSValue[] = value
end
const GDInstructionOperands_GRID_NEIGHBORSValue = Ref{Any}(nothing)
const GDInstructionOperands_GRID_NEIGHBORSSet = Ref(false)
function staticGet_GRID_NEIGHBORS(::Type{GDInstructionOperands})
    if !GDInstructionOperands_GRID_NEIGHBORSSet[]
        GDInstructionOperands_GRID_NEIGHBORSSet[] = true
        GDInstructionOperands_GRID_NEIGHBORSValue[] = "__Minesweeper.Neighbors"
    end
    GDInstructionOperands_GRID_NEIGHBORSValue[]
end
function staticSet_GRID_NEIGHBORS(::Type{GDInstructionOperands}, value)
    GDInstructionOperands_GRID_NEIGHBORSSet[] = true
    GDInstructionOperands_GRID_NEIGHBORSValue[] = value
end
const GDInstructionOperands_NO_FILTERSValue = Ref{Any}(nothing)
const GDInstructionOperands_NO_FILTERSSet = Ref(false)
function staticGet_NO_FILTERS(::Type{GDInstructionOperands})
    if !GDInstructionOperands_NO_FILTERSSet[]
        GDInstructionOperands_NO_FILTERSSet[] = true
        GDInstructionOperands_NO_FILTERSValue[] = jNewArray(Int32, (0 % Int32), Int32(0))
    end
    GDInstructionOperands_NO_FILTERSValue[]
end
function staticSet_NO_FILTERS(::Type{GDInstructionOperands}, value)
    GDInstructionOperands_NO_FILTERSSet[] = true
    GDInstructionOperands_NO_FILTERSValue[] = value
end

function initFieldsGDInstructionOperands(this::GDInstructionOperands)
    
    
    
    
    this.util = AllBinary.getInstance(GDUtil)
    this.arguments = AllBinary.newHashMap()
    this.selection = AllBinary.newArrayList()
    this.other_pGDInstructionOperands = AllBinary.newArrayList()
    this.context = jNewArray(Any, (0 % Int32), nothing)
    
    this.nearestNode = -(1 % Int32)
    this.instanceFilters = staticGet_NO_FILTERS(GDInstructionOperands)
    
    this.pointerSelection = ""
    this.countLayers_pGDInstructionOperands = AllBinary.newArrayList()
    this.positionFilters_pGDInstructionOperands = AllBinary.newArrayList()
    
    
    nothing
end


function cardColor(::Type{GDInstructionOperands}, id)
        id = jAs(Float64, id)
        return (id <= Float64((2 % Int32) * staticGet_RANKS_PER_SUIT(GDInstructionOperands) - (1 % Int32)) ? "Red" : "Black")
end


function cardId(this::GDInstructionOperands, layer::jOverloadType(:GDGameLayer), behavior)
        local path = jstr(jstr("__behavior.") * jstr(behavior)) * jstr(".CardId")
        if !AllBinary.has(this.variables, layer.gdObject, path)
            return 0.0
        end
        return AllBinary.numericVariable(this, layer.gdObject, path)
end


function setCardId(this::GDInstructionOperands, layer::jOverloadType(:GDGameLayer), behavior, id)
        id = jAs(Float64, id)
        AllBinary.set(this.variables, layer.gdObject, jstr(jstr("__behavior.") * jstr(behavior)) * jstr(".CardId"), id)
        nothing
end


function cardNumber(::Type{GDInstructionOperands}, id, member)
        id = jAs(Float64, id)
        if ("Value" == member)
            return id % Float64(staticGet_RANKS_PER_SUIT(GDInstructionOperands))
        end
        if ("SuiteId" == member)
            return jMath_floor(jDivide(id, Float64(staticGet_RANKS_PER_SUIT(GDInstructionOperands))))
        end
        if ("Id" == member)
            return id
        end
        throw(jNewException("IllegalArgumentException", jstr("Unknown card property ") * jstr(member)))
end


function checkCard(this::GDInstructionOperands, layer::jOverloadType(:GDGameLayer), type_, behavior, expression)
        local id::Float64 = AllBinary.cardId(this, layer, behavior)
        if jEndsWith(type_, "::CheckColor")
            return AllBinary.equals(AllBinary.cardColor(GDInstructionOperands, id), AllBinary.text(this, expression))
        end
        return AllBinary.cardNumber(GDInstructionOperands, id, jSubstring(type_, jAdd(jLastIndexOf(type_, "::Check"), (7 % Int32)))) == AllBinary.number(this, expression)
end


function sourceLayer(this::GDInstructionOperands, candidates::jOverloadType(:ArrayList))
        if this.pointerSource
            for candidate in jIterable(candidates)
                if AllBinary.overPointer(this.state, candidate, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
                    return candidate
                end
            end
        end
        if this.nearestNode >= (0 % Int32) && AllBinary.containsKey(this.state.nearestByNode, this.nearestNode)
            local nearest = AllBinary.get(this.state.nearestByNode, this.nearestNode)
            if AllBinary.contains(candidates, nearest)
                return nearest
            end
        end
        if this.selected < AllBinary.size(this.selection) && AllBinary.contains(candidates, AllBinary.get(this.selection, this.selected))
            return AllBinary.get(this.selection, this.selected)
        end
        for candidate in jIterable(this.context)
            if candidate !== nothing && AllBinary.contains(candidates, candidate)
                return candidate
            end
        end
        return AllBinary.get(candidates, (0 % Int32))
end


function addPositionFilter(this::GDInstructionOperands, target, horizontal, op, threshold, inverted)
        AllBinary.add(this.positionFilters_pGDInstructionOperands, AllBinary.newPositionFilter(target, horizontal, op, threshold, inverted))
        nothing
end


function pickedCount(this::GDInstructionOperands, target, candidates::jOverloadType(:ArrayList))
        if AllBinary.isEmpty(this.positionFilters_pGDInstructionOperands)
            return AllBinary.size(candidates)
        end
        local count::Int32 = (0 % Int32)
        for candidate in jIterable(candidates)
            local picked::Bool = true
            for filter in jIterable(this.positionFilters_pGDInstructionOperands)
                if AllBinary.equals(filter.target, target)
                    local position::Float64 = (filter.horizontal ? AllBinary.X(candidate.gdObject) : AllBinary.Y(candidate.gdObject))
                    if filter.inverted == AllBinary.compare(GDInstructionOperands, position, filter.op, AllBinary.number(this, filter.threshold))
                        picked = false
                        break
                    end
                end
            end
            if picked
                count += Int32(1)
            end
        end
        return count
end


function countInstances(this::GDInstructionOperands, target, picked)
        if picked
            AllBinary.collect(this, target, this.countLayers_pGDInstructionOperands)
        else
            AllBinary.collectScene(this, target, this.countLayers_pGDInstructionOperands)
        end
        return (picked ? AllBinary.pickedCount(this, target, this.countLayers_pGDInstructionOperands) : AllBinary.size(this.countLayers_pGDInstructionOperands))
end


function initGDInstructionOperands(this::GDInstructionOperands, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals))
        initFieldsGDInstructionOperands(this)
        this.scene = scene
        this.game = game
        this.state = scene.instructions
        this.variables = this.state.variables
        nothing
end

function newGDInstructionOperands(scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals))
    initializeJavaClass(GDInstructionOperands)
    this = GDInstructionOperands()
    initGDInstructionOperands(this, scene, game)
    this
end


function collect(this::GDInstructionOperands, name, list::jOverloadType(:ArrayList))
        AllBinary.collectScene(this, name, list)
        if !Base.isempty(this.pointerSelection) && (this.pointerSelection == name)
            let
                local n::Int32 = AllBinary.size(list) - (1 % Int32)
                while n >= (0 % Int32)
                if !AllBinary.overPointer(this.state, AllBinary.get(list, n), AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
                    AllBinary.remove(list, n)
                end
                    n -= Int32(1)
                end
            end
        end
        for node in jIterable(this.instanceFilters)
            AllBinary.restrict(AllBinary.picks(this.state, node), list)
        end
        nothing
end


function copyGridFields(this::GDInstructionOperands, source::jOverloadType(:GDGameLayer), target::jOverloadType(:GDGameLayer), fields)
        if source === nothing || target === nothing || AllBinary.isDestroyed(source) || AllBinary.isDestroyed(target)
            return false
        end
        for field in jIterable(fields)
            if !AllBinary.equals(source.gdObject.name, field[(0 % Int32) + 1])
                continue
            end
            local path = field[(1 % Int32) + 1]
            local value = (AllBinary.has(this.variables, source.gdObject, path) ? AllBinary.get(this.variables, source.gdObject, path) : field[(2 % Int32) + 1])
            AllBinary.set(this.variables, target.gdObject, path, value)
        end
        return true
end


function collectScene(this::GDInstructionOperands, name, list::jOverloadType(:ArrayList))
        AllBinary.clear(list)
        if AllBinary.containsKey(this.state.releasedGroups, name)
            local picked = AllBinary.get(this.state.releasedGroups, name)
            if !AllBinary.isDestroyed(picked)
                AllBinary.add(list, picked)
            end
            return
        end
        AllBinary.collect(this.variables, this.scene, name, list)
        if AllBinary.isEmpty(list)
            AllBinary.collect(this.variables, this.game, name, list)
        end
        nothing
end


function owner(this::GDInstructionOperands, path)
        local dot::Int32 = jIndexOf(path, UInt16('.'))
        local bracket::Int32 = jIndexOf(path, UInt16('['))
        local end_::Int32 = (bracket < (0 % Int32) ? dot : (dot < (0 % Int32) ? bracket : Base.min(dot, bracket)))
        local root = (end_ < (0 % Int32) ? path : jSubstring(path, (0 % Int32), end_))
        if !AllBinary.has(this.variables, this.scene, root) && AllBinary.has(this.variables, this.game, root)
            return this.game
        end
        return this.scene
end


function unquote(::Type{GDInstructionOperands}, value)
        if jLength(value) >= (2 % Int32) && jStartsWith(value, "\"") && jEndsWith(value, "\"")
            local literal = jSubstring(value, (1 % Int32), jLength(value) - (1 % Int32))
            if jIndexOf(literal, UInt16('\\')) < (0 % Int32)
                return literal
            end
            local text = AllBinary.newStringBuilder()
            let
                local i::Int32 = (0 % Int32)
                while i < jLength(literal)
                local ch::UInt16 = jCharAt(literal, i)
                if ch == UInt16('\\') && i + (1 % Int32) < jLength(literal)
                    local escaped::UInt16 = jCharAt(literal, (i += Int32(1)))
                    if escaped != UInt16('\\') && escaped != UInt16('"')
                        AllBinary.append(text, UInt16('\\'))
                    end
                    AllBinary.append(text, escaped)
                else
                    AllBinary.append(text, ch)
                end
                    i += Int32(1)
                end
            end
            return AllBinary.toString(text)
        end
        return value
end


function compare(::Type{GDInstructionOperands}, left, op, right)
        left = jAs(Float64, left)
        right = jAs(Float64, right)
        let selector = op
            if selector == "=" || selector == "=="
                return left == right
            elseif selector == "!=" || selector == "<>"
                return left != right
            elseif selector == "<"
                return left < right
            elseif selector == "<="
                return left <= right
            elseif selector == ">"
                return left > right
            elseif selector == ">="
                return left >= right
            else
                throw(jNewException("IllegalArgumentException", jstr("Comparison ") * jstr(op)))
            end
        end
end


function expressionProperty(this::GDInstructionOperands, anyType::jOverloadType(:GDObject), name)
        return jAs(Float64, AllBinary.property(GDInstructionOperands, anyType, name))
end


function halfExtent(::Type{GDInstructionOperands}, anyType::jOverloadType(:GDObject), horizontal)
        local width::Float64 = (horizontal ? jConditionalAs(anyType.width, jConditionalType(jFieldType(anyType, :width), jFieldType(anyType, :height))) : jConditionalAs(anyType.height, jConditionalType(jFieldType(anyType, :width), jFieldType(anyType, :height))))
        local height::Float64 = (horizontal ? jConditionalAs(anyType.height, jConditionalType(jFieldType(anyType, :height), jFieldType(anyType, :width))) : jConditionalAs(anyType.width, jConditionalType(jFieldType(anyType, :height), jFieldType(anyType, :width))))
        local angle::Int32 = AllBinary.Angle(anyType) % (180 % Int32)
        if angle == (0 % Int32)
            return width * 0.5
        end
        if Base.abs(angle) == (90 % Int32)
            return height * 0.5
        end
        local radians::Float64 = jMath_toRadians(angle)
        return jAs(Float64, jMul((jAdd(jMul(Base.abs(jMath_cos(radians)), width), jMul(Base.abs(jMath_sin(radians)), height))), 0.5))
end


function edgeCoordinate(::Type{GDInstructionOperands}, layer::jOverloadType(:GDGameLayer), side)
        local horizontal::Bool = ("BoundingBoxLeft" == side) || ("BoundingBoxRight" == side)
        return jAs(Float64, jSub(AllBinary.property(GDInstructionOperands, layer.gdObject, side), ((horizontal ? AllBinary.spriteOriginX(layer) : AllBinary.spriteOriginY(layer)))))
end


function movingCenter(::Type{GDInstructionOperands}, layer::jOverloadType(:GDGameLayer), horizontal)
        local origin::Int32 = (horizontal ? AllBinary.spriteOriginX(layer) : AllBinary.spriteOriginY(layer))
        if origin == (0 % Int32)
            return jAs(Float64, AllBinary.property(GDInstructionOperands, layer.gdObject, (horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY")))
        end
        return jAs(Float64, jSub(((horizontal ? jAdd(AllBinary.X(layer.gdObject), jMul(layer.gdObject.width, 0.5)) : jAdd(AllBinary.Y(layer.gdObject), jMul(layer.gdObject.height, 0.5)))), origin))
end


function distanceToClosestEdge(::Type{GDInstructionOperands}, center::jOverloadType(:GDGameLayer), moving::jOverloadType(:GDGameLayer))
        local x::Float64 = AllBinary.movingCenter(GDInstructionOperands, moving, true)
        local y::Float64 = AllBinary.movingCenter(GDInstructionOperands, moving, false)
        local left::Float64 = AllBinary.edgeCoordinate(GDInstructionOperands, center, "BoundingBoxLeft")
        local right::Float64 = AllBinary.edgeCoordinate(GDInstructionOperands, center, "BoundingBoxRight")
        local top::Float64 = AllBinary.edgeCoordinate(GDInstructionOperands, center, "BoundingBoxTop")
        local bottom::Float64 = AllBinary.edgeCoordinate(GDInstructionOperands, center, "BoundingBoxBottom")
        if x >= left && x <= right && y >= top && y <= bottom
            return jAs(Float64, Base.min(Base.min(x - left, right - x), Base.min(y - top, bottom - y)))
        end
        return jMath_hypot(jSub(x, Base.max(left, Base.min(right, x))), jSub(y, Base.max(top, Base.min(bottom, y))))
end


function rectangleObjects(this::GDInstructionOperands, name)
        if Base.isa(AllBinary.get(this.arguments, name), GDGameLayer)
            AllBinary.clear(this.other_pGDInstructionOperands)
            AllBinary.add(this.other_pGDInstructionOperands, (AllBinary.get(this.arguments, name)))
        else
            AllBinary.collect(this, name, this.other_pGDInstructionOperands)
        end
        nothing
end


function property(::Type{GDInstructionOperands}, anyType::jOverloadType(:GDObject), name)
        let selector = name
            if selector == "Opacity"
                return jAs(Float64, anyType.opacity)
            elseif selector == "CurrentTime"
                return jAs(Float64, AllBinary.time(anyType.video))
            elseif selector == "Duration"
                return jAs(Float64, AllBinary.duration(anyType.video))
            elseif selector == "Volume"
                return jAs(Float64, AllBinary.volume(anyType.video))
            elseif selector == "PlaybackSpeed"
                return 1.0
            elseif selector == "Width"
                return jAs(Float64, anyType.width)
            elseif selector == "Height"
                return jAs(Float64, anyType.height)
            elseif selector == "X"
                return jAs(Float64, AllBinary.X(anyType))
            elseif selector == "Y"
                return jAs(Float64, AllBinary.Y(anyType))
            elseif selector == "BoundingBoxLeft"
                return jAs(Float64, jSub(jAdd(AllBinary.X(anyType), jMul(anyType.width, 0.5)), AllBinary.halfExtent(GDInstructionOperands, anyType, true)))
            elseif selector == "BoundingBoxTop"
                return jAs(Float64, jSub(jAdd(AllBinary.Y(anyType), jMul(anyType.height, 0.5)), AllBinary.halfExtent(GDInstructionOperands, anyType, false)))
            elseif selector == "CenterX" || selector == "BoundingBoxCenterX"
                return jAs(Float64, jAdd(AllBinary.X(anyType), jMul(anyType.width, (jSub(0.5, anyType.maskAnchorX)))))
            elseif selector == "CenterY" || selector == "BoundingBoxCenterY"
                return jAs(Float64, jAdd(AllBinary.Y(anyType), jMul(anyType.height, (jSub(0.5, anyType.maskAnchorY)))))
            elseif selector == "BoundingBoxRight"
                return jAs(Float64, jAdd(jAdd(AllBinary.X(anyType), jMul(anyType.width, 0.5)), AllBinary.halfExtent(GDInstructionOperands, anyType, true)))
            elseif selector == "BoundingBoxBottom"
                return jAs(Float64, jAdd(jAdd(AllBinary.Y(anyType), jMul(anyType.height, 0.5)), AllBinary.halfExtent(GDInstructionOperands, anyType, false)))
            elseif selector == "Animation"
                return jAs(Float64, anyType.animation)
            elseif selector == "AnimationSpeedScale"
                return jAs(Float64, anyType.timeScale)
            elseif selector == "SpineObject::Animation" || selector == "SpineObject::SpineObject::Animation"
                return jAs(Float64, anyType.animationMixingDuration)
            elseif selector == "ZOrder"
                return jAs(Float64, jSub(anyType.zOrder, anyType.placementDepthBase))
            elseif selector == "Direction"
                return jAs(Float64, AllBinary.directionOrAngle(anyType))
            elseif selector == "ScaleX"
                return jAs(Float64, anyType.scaleX)
            elseif selector == "ScaleY"
                return jAs(Float64, anyType.scaleY)
            elseif selector == "Angle"
                return jAs(Float64, AllBinary.Angle(anyType))
            else
                throw(jNewException("IllegalArgumentException", jstr("Object property ") * jstr(name)))
            end
        end
end


function operator(::Type{GDInstructionOperands}, expression, operators)
        local depth::Int32 = (0 % Int32)
        local last::Int32 = -(1 % Int32)
        local quoted::Bool = false
        let
            local i::Int32 = (0 % Int32)
            while i < jLength(expression)
            local ch::UInt16 = jCharAt(expression, i)
            if quoted && ch == UInt16('\\')
                i += Int32(1)
                @goto jNext11
            end
            if ch == UInt16('"')
                quoted = !quoted
            end
            if quoted
                @goto jNext11
            end
            if ch == UInt16('(') || ch == UInt16('[')
                depth += Int32(1)
            end
            if ch == UInt16(')') || ch == UInt16(']')
                depth -= Int32(1)
            end
            if depth < (0 % Int32)
                throw(jNewException("IllegalArgumentException", jstr("Unbalanced expression ") * jstr(expression)))
            end
            if depth == (0 % Int32) && jIndexOf(operators, ch) >= (0 % Int32)
                local previous::Int32 = i - (1 % Int32)
                while previous >= (0 % Int32) && AllBinary.isWhitespace(Character, jCharAt(expression, previous))
                    previous -= Int32(1)
                end
                if previous < (0 % Int32) || jIndexOf("+-*/(", jCharAt(expression, previous)) >= (0 % Int32)
                    @goto jNext11
                end
                if previous > (0 % Int32) && jIndexOf("eE", jCharAt(expression, previous)) >= (0 % Int32) && AllBinary.isDigit(Character, jCharAt(expression, previous - (1 % Int32))) && (ch == UInt16('+') || ch == UInt16('-'))
                    @goto jNext11
                end
                last = i
            end
                @label jNext11
                i += Int32(1)
            end
        end
        if depth != (0 % Int32) || quoted
            throw(jNewException("IllegalArgumentException", jstr("Unbalanced expression ") * jstr(expression)))
        end
        return last
end


function term(::Type{GDInstructionOperands}, value)
        local term = jTrim(value)
        if jStartsWith(term, "this.gdUtil.")
            return jSubstring(term, jLength("this.gdUtil."))
        end
        if jStartsWith(term, "gdUtil.")
            return jSubstring(term, jLength("gdUtil."))
        end
        return term
end


function path(::Type{GDInstructionOperands}, value)
        local name = jTrim(value)
        if jStartsWith(name, "this.globals.")
            return jSubstring(name, jLength("this.globals."))
        end
        if jStartsWith(name, "this.gameGlobals.")
            return jSubstring(name, jLength("this.gameGlobals."))
        end
        if jStartsWith(name, "globals.")
            return jSubstring(name, jLength("globals."))
        end
        if jStartsWith(name, "gameGlobals.")
            return jSubstring(name, jLength("gameGlobals."))
        end
        if jStartsWith(name, "this.")
            return jSubstring(name, jLength("this."))
        end
        return name
end


function scope(this::GDInstructionOperands, expression)
        if jStartsWith(expression, "this.gameGlobals.") || jStartsWith(expression, "gameGlobals.")
            return this.game
        end
        if jStartsWith(expression, "this.") || jStartsWith(expression, "globals.")
            return this.scene
        end
        return AllBinary.owner(this, expression)
end


function stringValue(::Type{GDInstructionOperands}, value)
        if Base.isa(value, Number)
            local number = (value)
            if AllBinary.doubleValue(number) == AllBinary.longValue(number)
                return jstr(AllBinary.longValue(number))
            end
        end
        return jstr(value)
end


function variableText(this::GDInstructionOperands, owner, path)
        local open::Int32 = jIndexOf(path, UInt16('['))
        if open > (0 % Int32) && jEndsWith(path, "]") && !jContains(path, "][")
            local base = jSubstring(path, (0 % Int32), open)
            if AllBinary.has(this.variables, owner, base)
                local array = AllBinary.get(this.variables, owner, base)
                if AllBinary.isArray(getClass(array))
                    local index::Int32 = (jToInt32(AllBinary.number(this, jSubstring(path, open + (1 % Int32), jLength(path) - (1 % Int32)))) % Int32)
                    if index < (0 % Int32) || index >= AllBinary.getLength(Array, array)
                        return ""
                    end
                    return AllBinary.stringValue(GDInstructionOperands, AllBinary.get(Array, array, index))
                end
            end
        end
        if !AllBinary.has(this.variables, owner, path)
            return ""
        end
        return AllBinary.stringValue(GDInstructionOperands, AllBinary.get(this.variables, owner, path))
end


function channel(::Type{GDInstructionOperands}, hue, saturation, lightness, offset)
        hue = jAs(Float64, hue)
        saturation = jAs(Float64, saturation)
        lightness = jAs(Float64, lightness)
        offset = jAs(Int32, offset)
        local k::Float64 = (Float64(offset) + jDivide(hue, 30.0)) % 12.0
        local amplitude::Float64 = jMul(saturation, Base.min(lightness, 1.0 - lightness))
        local factor::Float64 = Base.max(-(1 % Int32), Base.min((1 % Int32), Base.min(k - 3.0, 9.0 - k)))
        return jNarrow(Int32, jMath_round(255.0 * (lightness - amplitude * factor)))
end


function rgbMean(this::GDInstructionOperands, arguments)
        local last::Int32 = AllBinary.operator(GDInstructionOperands, arguments, ",")
        local first::Int32 = AllBinary.operator(GDInstructionOperands, jSubstring(arguments, (0 % Int32), last), ",")
        local low::Int32 = AllBinary.rgb(GDRichText, AllBinary.text(this, jSubstring(arguments, (0 % Int32), first)))
        local high::Int32 = AllBinary.rgb(GDRichText, AllBinary.text(this, jSubstring(arguments, first + (1 % Int32), last)))
        local ratio::Float64 = AllBinary.number(this, jSubstring(arguments, last + (1 % Int32)))
        local color = AllBinary.newStringBuilder()
        let
            local shift::Int32 = (16 % Int32)
            while shift >= (0 % Int32)
            if shift < (16 % Int32)
                AllBinary.append(color, UInt16(';'))
            end
            local a::Int32 = (jUshr(low, shift)) & (255 % Int32)
            local b::Int32 = (jUshr(high, shift)) & (255 % Int32)
            AllBinary.append(color, Base.max((0 % Int32), Base.min((255 % Int32), jNarrow(Int32, jMath_round(Float64(a) + ratio * Float64((b - a)))))))
                shift -= (8 % Int32)
            end
        end
        return AllBinary.toString(color)
end


function hslToRgb(this::GDInstructionOperands, arguments)
        local last::Int32 = AllBinary.operator(GDInstructionOperands, arguments, ",")
        if last <= (0 % Int32)
            throw(jNewException("IllegalArgumentException", "Expected HSL components"))
        end
        local first::Int32 = AllBinary.operator(GDInstructionOperands, jSubstring(arguments, (0 % Int32), last), ",")
        if first <= (0 % Int32) || AllBinary.operator(GDInstructionOperands, jSubstring(arguments, (0 % Int32), first), ",") >= (0 % Int32)
            throw(jNewException("IllegalArgumentException", "Expected three HSL components"))
        end
        local hue::Float64 = (AllBinary.number(this, jSubstring(arguments, (0 % Int32), first)) % 360.0 + 360.0) % 360.0
        local saturation::Float64 = jDivide(Base.max((0 % Int32), Base.min((100 % Int32), AllBinary.number(this, jSubstring(arguments, first + (1 % Int32), last)))), (100 % Int32))
        local lightness::Float64 = jDivide(Base.max((0 % Int32), Base.min((100 % Int32), AllBinary.number(this, jSubstring(arguments, last + (1 % Int32))))), (100 % Int32))
        return jstr(jstr(jstr(jstr(AllBinary.channel(GDInstructionOperands, hue, saturation, lightness, (0 % Int32))) * jstr(";")) * jstr(AllBinary.channel(GDInstructionOperands, hue, saturation, lightness, (8 % Int32)))) * jstr(";")) * jstr(AllBinary.channel(GDInstructionOperands, hue, saturation, lightness, (4 % Int32)))
end


function cameraLayer(this::GDInstructionOperands, arguments)
        local comma::Int32 = AllBinary.operator(GDInstructionOperands, arguments, ",")
        return AllBinary.text(this, (comma < (0 % Int32) ? arguments : jSubstring(arguments, (0 % Int32), comma)))
end


function structurePath(this::GDInstructionOperands, raw)
        local path = AllBinary.path(GDInstructionOperands, raw)
        local result = AllBinary.newStringBuilder()
        local start::Int32 = (0 % Int32)
        local open::Int32 = jIndexOf(path, UInt16('['))
        while open >= (0 % Int32)
            local end_::Int32 = jIndexOf(path, UInt16(']'), open)
            if end_ == -(1 % Int32)
                return path
            end
            local identifier = jSubstring(path, open + (1 % Int32), end_)
            local base = jSubstring(path, (0 % Int32), open)
            local arrayOwner = AllBinary.owner(this, base)
            if start == (0 % Int32) && AllBinary.has(this.variables, arrayOwner, base) && AllBinary.isArray(getClass(AllBinary.get(this.variables, arrayOwner, base)))
                AllBinary.append(AllBinary.append(AllBinary.append(result, base), UInt16('.')), (jToInt32(AllBinary.number(this, identifier)) % Int32))
            elseif jIndexOf(identifier, UInt16('.')) > (0 % Int32) && !jStartsWith(identifier, "\"")
                AllBinary.append(AllBinary.append(AllBinary.append(result, path, start, open), UInt16('.')), AllBinary.text(this, identifier))
            elseif AllBinary.containsKey(this.arguments, identifier)
                AllBinary.append(AllBinary.append(AllBinary.append(result, path, start, open), UInt16('.')), AllBinary.get(this.arguments, identifier))
            elseif jStartsWith(identifier, "\"") || jEndsWith(identifier, ")")
                AllBinary.append(AllBinary.append(AllBinary.append(result, path, start, open), UInt16('.')), AllBinary.text(this, identifier))
            else
                AllBinary.append(AllBinary.append(AllBinary.append(result, path, start, open), UInt16('.')), identifier)
            end
            start = end_ + (1 % Int32)
            open = jIndexOf(path, UInt16('['), start)
        end
        return AllBinary.toString(AllBinary.append(result, jSubstring(path, start)))
end


function objectText(this::GDInstructionOperands, name, field)
        AllBinary.collect(this, name, this.other_pGDInstructionOperands)
        if AllBinary.isEmpty(this.other_pGDInstructionOperands)
            return ""
        end
        local owner = AllBinary.sourceLayer(this, this.other_pGDInstructionOperands).gdObject
        return (AllBinary.has(this.variables, owner, field) ? AllBinary.variableText(this, owner, field) : "")
end


function choose(this::GDInstructionOperands, argument)
        local choices = jSplit(AllBinary.text(this, argument), ",", -(1 % Int32))
        return choices[AllBinary.Random(this.util, jArrayLength(choices) - (1 % Int32)) + 1]
end


function parseChoice(::Type{GDInstructionOperands}, raw)
        local value = jTrim(raw)
        local index::Int32 = (jStartsWith(value, "+") || jStartsWith(value, "-") ? (1 % Int32) : (0 % Int32))
        local start::Int32 = index
        while index < jLength(value) && jCharAt(value, index) >= UInt16('0') && jCharAt(value, index) <= UInt16('9')
            index += Int32(1)
        end
        local digits::Int32 = index - start
        if index < jLength(value) && jCharAt(value, index) == UInt16('.')
            index += Int32(1)
            while index < jLength(value) && jCharAt(value, index) >= UInt16('0') && jCharAt(value, index) <= UInt16('9')
                index += Int32(1)
                digits += Int32(1)
            end
        end
        if digits == (0 % Int32)
            return jAs(Float64, staticGet_NaN(Double))
        end
        if index < jLength(value) && (jCharAt(value, index) == UInt16('E') || jCharAt(value, index) == UInt16('e'))
            local exp::Int32 = (let old = index; index += Int32(1); old end)
            if index < jLength(value) && (jCharAt(value, index) == UInt16('-') || jCharAt(value, index) == UInt16('+'))
                index += Int32(1)
            end
            local after::Int32 = index
            while index < jLength(value) && jCharAt(value, index) >= UInt16('0') && jCharAt(value, index) <= UInt16('9')
                index += Int32(1)
            end
            if index == after
                index = exp
            end
        end
        return jAs(Float64, Base.parse(Float64, jSubstring(value, (0 % Int32), index)))
end


function digits(this::GDInstructionOperands, value, size)
        value = jAs(Int64, value)
        size = jAs(Int32, size)
        local text = jstr(value)
        return (jLength(text) < size ? jstr(jSubstring("000", (0 % Int32), size - jLength(text))) * jstr(text) : text)
end


function text(this::GDInstructionOperands, value)
        local expression = AllBinary.term(GDInstructionOperands, value)
        if Base.isempty(expression) || (expression == "EMPTY_STRING")
            return ""
        end
        local plus::Int32 = AllBinary.operator(GDInstructionOperands, expression, "+")
        if plus > (0 % Int32)
            return jAdd(AllBinary.text(this, jSubstring(expression, (0 % Int32), plus)), AllBinary.text(this, jSubstring(expression, plus + (1 % Int32))))
        end
        if jStartsWith(expression, "\"")
            return AllBinary.unquote(GDInstructionOperands, expression)
        end
        if jEndsWith(expression, ".ClickedButtonId()")
            local objectName = AllBinary.path(GDInstructionOperands, jSubstring(expression, (0 % Int32), jIndexOf(expression, ".ClickedButtonId()")))
            return AllBinary.getOrDefault(this.state.titleClicks, objectName, "")
        end
        local open::Int32 = jIndexOf(expression, UInt16('('))
        if open >= (0 % Int32) && jEndsWith(expression, ")")
            local function_ = jSubstring(expression, (0 % Int32), open)
            local arg = jTrim(jSubstring(expression, open + (1 % Int32), jLength(expression) - (1 % Int32)))
            if jStartsWith(function_, "DialogueTree::")
                local operation = AllBinary.term(GDInstructionOperands, jSubstring(function_, jLength("DialogueTree::")))
                if ("Option" == operation)
                    return AllBinary.option(this.state.dialogue, (jToInt32(AllBinary.number(this, arg)) % Int32))
                end
                if ("OptionsCount" == operation)
                    return jstr(AllBinary.optionCount(this.state.dialogue))
                end
                return AllBinary.expression(this.state.dialogue, operation, AllBinary.unquote(GDInstructionOperands, arg))
            end
            if jEndsWith(function_, ".PickedChoice") || jEndsWith(function_, ".FocusedChoice") || jEndsWith(function_, ".Speaker") || jEndsWith(function_, ".Portrait")
                AllBinary.collect(this, jSubstring(function_, (0 % Int32), jIndexOf(function_, UInt16('.'))), this.other_pGDInstructionOperands)
                if !AllBinary.isEmpty(this.other_pGDInstructionOperands)
                    local box = AllBinary.sourceLayer(this, this.other_pGDInstructionOperands).dialogueBox
                    if box !== staticGet_EMPTY(GDDialogueBox)
                        if jEndsWith(function_, ".PickedChoice")
                            return AllBinary.picked(box, AllBinary.frameIndex(this.state))
                        end
                        if jEndsWith(function_, ".FocusedChoice")
                            return AllBinary.focusedChoice(box)
                        end
                        if jEndsWith(function_, ".Speaker")
                            return AllBinary.speaker(box)
                        end
                        return AllBinary.portrait(box)
                    end
                end
            end
            if jEndsWith(function_, ".SelectedItem") || jEndsWith(function_, ".LockedItemChoice") || jEndsWith(function_, ".FocusedItem")
                AllBinary.collect(this, jSubstring(function_, (0 % Int32), jIndexOf(function_, UInt16('.'))), this.other_pGDInstructionOperands)
                if AllBinary.isEmpty(this.other_pGDInstructionOperands)
                    return ""
                end
                local owner = AllBinary.sourceLayer(this, this.other_pGDInstructionOperands)
                if owner.characterSelector != staticGet_EMPTY(GDCharacterSelector)
                    if jEndsWith(function_, ".LockedItemChoice")
                        return AllBinary.lockedChoice(owner.characterSelector)
                    end
                    if jEndsWith(function_, ".FocusedItem")
                        return AllBinary.focused(owner.characterSelector)
                    end
                    return AllBinary.selected(owner.characterSelector)
                end
                return AllBinary.variableText(this, owner.gdObject, "SelectedItemId")
            end
            if jEndsWith(function_, ".ItemIcon") || jEndsWith(function_, ".EquippedItem") || jEndsWith(function_, ".FailureReason")
                AllBinary.collect(this, jSubstring(function_, (0 % Int32), jIndexOf(function_, UInt16('.'))), this.other_pGDInstructionOperands)
                if AllBinary.isEmpty(this.other_pGDInstructionOperands)
                    return ""
                end
                local shop = AllBinary.get(this.other_pGDInstructionOperands, (0 % Int32)).shop
                if jEndsWith(function_, ".FailureReason")
                    return AllBinary.failure(shop)
                end
                return (jEndsWith(function_, ".ItemIcon") ? AllBinary.image(shop, AllBinary.text(this, arg)) : AllBinary.equipped(shop, AllBinary.text(this, arg)))
            end
            if (function_ == "SettingsDialog::ChoiceValue") || (function_ == "SettingsDialog::this.gdUtil.ChoiceValue")
                return AllBinary.label(this.state.dialogs, AllBinary.text(this, arg))
            end
            if jContains(function_, ".Swipe::") && jEndsWith(function_, "Average4Direction")
                return AllBinary.average(this.state.objectSwipe, false)
            end
            if jContains(function_, ".Swipe::") && jEndsWith(function_, "Average8Direction")
                return AllBinary.average(this.state.objectSwipe, true)
            end
            let selector = function_
                if selector == ""
                    return AllBinary.text(this, arg)
                elseif selector == "FileSystem.DesktopPath" || selector == "FileSystem::DesktopPath" || selector == "FileSystem::this.gdUtil.DesktopPath"
                    return AllBinary.desktopPath(AllBinary.getInstance(GDDirectories))
                elseif selector == "FileSystem.DocumentsPath" || selector == "FileSystem::DocumentsPath" || selector == "FileSystem::this.gdUtil.DocumentsPath"
                    return AllBinary.documentsPath(AllBinary.getInstance(GDDirectories))
                elseif selector == "FileSystem.PathDelimiter" || selector == "FileSystem::PathDelimiter" || selector == "FileSystem::this.gdUtil.PathDelimiter"
                    return jstr(AllBinary.PathDelimiter(FileSystem))
                elseif selector == "FileSystem.UserHomePath" || selector == "FileSystem::UserHomePath" || selector == "FileSystem::this.gdUtil.UserHomePath"
                    return AllBinary.UserHomePath(FileSystem)
                elseif selector == "FileSystem.DirectoryName" || selector == "FileSystem::DirectoryName" || selector == "FileSystem::this.gdUtil.DirectoryName"
                    return AllBinary.DirectoryName(FileSystem, AllBinary.text(this, arg))
                elseif selector == "FileSystem.ExtensionName" || selector == "FileSystem::ExtensionName" || selector == "FileSystem::this.gdUtil.ExtensionName"
                    return AllBinary.ExtensionName(FileSystem, AllBinary.text(this, arg))
                elseif selector == "LastPressedKey"
                    return AllBinary.lastPressedKey(this.state)
                elseif selector == "Toolbar::SelectedTool" || selector == "Toolbar::this.gdUtil.SelectedTool"
                    return this.state.selectedTool
                elseif selector == "NewLine"
                    return "\n"
                elseif selector == "GetArgumentAsString"
                    return AllBinary.stringValue(GDInstructionOperands, AllBinary.getOrDefault(this.arguments, AllBinary.unquote(GDInstructionOperands, arg), ""))
                elseif selector == "VariableString"
                    return AllBinary.variableText(this, AllBinary.scope(this, arg), (jContains(arg, "[") ? AllBinary.structurePath(this, arg) : AllBinary.path(GDInstructionOperands, arg)))
                elseif selector == "GlobalVariableString"
                    local globalTextPath = (jContains(arg, "][") || jContains(arg, ".") ? AllBinary.structurePath(this, arg) : AllBinary.path(GDInstructionOperands, arg))
                    if AllBinary.containsKey(this.game.implicitStructureStrings, globalTextPath)
                        return AllBinary.get(this.game.implicitStructureStrings, globalTextPath)
                    end
                    return AllBinary.variableText(this, this.game, globalTextPath)
                elseif selector == "Choose::RandomString" || selector == "Choose::this.gdUtil.RandomString"
                    return AllBinary.choose(this, arg)
                elseif selector == "ArrayTools::Join" || selector == "ArrayTools::this.gdUtil.Join"
                    local comma::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    local source = jTrim(jSubstring(arg, (0 % Int32), comma))
                    local values = AllBinary.get(this.variables, AllBinary.scope(this, source), AllBinary.path(GDInstructionOperands, source))
                    if !(Base.isa(values, AbstractVector))
                        return ""
                    end
                    return AllBinary.join(String, AllBinary.text(this, jSubstring(arg, comma + (1 % Int32))), (values))
                elseif selector == "StrReplaceAll" || selector == "StrReplaceOne"
                    local last::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    local first::Int32 = AllBinary.operator(GDInstructionOperands, jSubstring(arg, (0 % Int32), last), ",")
                    local whole = AllBinary.text(this, jSubstring(arg, (0 % Int32), first))
                    local find = AllBinary.text(this, jSubstring(arg, first + (1 % Int32), last))
                    local replacement = AllBinary.text(this, jSubstring(arg, last + (1 % Int32)))
                    if (function_ == "StrReplaceAll")
                        return jReplace(whole, find, replacement)
                    end
                    local found::Int32 = jIndexOf(whole, find)
                    return (found < (0 % Int32) ? whole : jstr(jstr(jSubstring(whole, (0 % Int32), found)) * jstr(replacement)) * jstr(jSubstring(whole, found + jLength(find))))
                elseif selector == "SubStr"
                    local end_::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    local split::Int32 = AllBinary.operator(GDInstructionOperands, jSubstring(arg, (0 % Int32), end_), ",")
                    local original = AllBinary.text(this, jSubstring(arg, (0 % Int32), split))
                    local begin_::Int32 = Base.min(jLength(original), Base.max((0 % Int32), (jToInt32(AllBinary.number(this, jSubstring(arg, split + (1 % Int32), end_))) % Int32)))
                    local length::Int32 = Base.max((0 % Int32), (jToInt32(AllBinary.number(this, jSubstring(arg, end_ + (1 % Int32)))) % Int32))
                    return jSubstring(original, begin_, jAdd(begin_, Base.min(length, jLength(original) - begin_)))
                elseif selector == "VoiceRecognition::RetrieveStatus" || selector == "VoiceRecognition::this.gdUtil.RetrieveStatus"
                    return AllBinary.status(this.state.voiceRecognition)
                elseif selector == "VoiceRecognition::RetrieveError" || selector == "VoiceRecognition::this.gdUtil.RetrieveError"
                    return AllBinary.error(this.state.voiceRecognition)
                elseif selector == "VoiceRecognition::RetrievetResultText" || selector == "VoiceRecognition::this.gdUtil.RetrievetResultText"
                    return AllBinary.result(this.state.voiceRecognition)
                elseif selector == "Gamepads::this.gdUtil.GamepadType"
                    return AllBinary.gamepadType(this.state, (jToInt32(AllBinary.number(this, arg)) % Int32))
                elseif selector == "Gamepads::this.gdUtil.LastButtonString"
                    local layoutComma::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    return AllBinary.lastGamepadButton(this.state, (jToInt32(AllBinary.number(this, jSubstring(arg, (0 % Int32), layoutComma))) % Int32), AllBinary.text(this, jSubstring(arg, layoutComma + (1 % Int32))))
                elseif selector == "CommonUtils::this.gdUtil.ToLocaleString"
                    return AllBinary.format(AllBinary.getNumberInstance(NumberFormat), AllBinary.number(this, arg))
                elseif selector == "TimeFormatter::ClipTime" || selector == "TimeFormatter::this.gdUtil.ClipTime"
                    begin
                        local seconds::Int64 = Base.max((0 % Int64), jMath_round(AllBinary.number(this, arg)))
                        local partial = jstr(jstr(AllBinary.digits(this, jDivide(seconds, Int64(60)) % Int64(60), (2 % Int32))) * jstr(":")) * jstr(AllBinary.digits(this, seconds % Int64(60), (2 % Int32)))
                        return (seconds < Int64(3600) ? partial : jstr(jstr(AllBinary.digits(this, jDivide(seconds, Int64(3600)), (2 % Int32))) * jstr(":")) * jstr(partial))
                    end
                elseif selector == "TimeFormatter::this.gdUtil.SecondsToHHMMSS000"
                    local millis::Int64 = jMath_floorMod(jToInt64((AllBinary.number(this, arg) * 1000.0)), (86400000 % Int64))
                    local clock = jstr(jstr(jstr(jstr(jstr(jstr(AllBinary.digits(this, jDivide(millis, Int64(3600000)), (2 % Int32))) * jstr(":")) * jstr(AllBinary.digits(this, jDivide(millis, Int64(60000)) % Int64(60), (2 % Int32)))) * jstr(":")) * jstr(AllBinary.digits(this, jDivide(millis, Int64(1000)) % Int64(60), (2 % Int32)))) * jstr(".")) * jstr(AllBinary.digits(this, millis % Int64(1000), (3 % Int32)))
                    return (millis < Int64(3600000) ? jSubstring(clock, (3 % Int32)) : clock)
                elseif selector == "PlayerAuthentication::this.gdUtil.Username"
                    return ""
                elseif selector == "SwipeGesture::Layer" || selector == "SwipeGesture::this.gdUtil.Layer"
                    return this.state.swipe.layer
                elseif selector == "LargeNumberToString" || selector == "ToString"
                    return AllBinary.stringValue(GDInstructionOperands, AllBinary.number(this, arg))
                elseif selector == "PlayingCard::Color" || selector == "PlayingCard::this.gdUtil.Color"
                    return AllBinary.cardColor(GDInstructionOperands, AllBinary.number(this, arg))
                elseif selector == "ColorConversion::HslToRgb" || selector == "ColorConversion::this.gdUtil.HslToRgb"
                    return AllBinary.hslToRgb(this, arg)
                elseif selector == "ColorConversion::RgbMean" || selector == "ColorConversion::this.gdUtil.RgbMean"
                    return AllBinary.rgbMean(this, arg)
                else
                    if jEndsWith(function_, ".VariableString") && this.selected < AllBinary.size(this.selection)
                        local anyType = AllBinary.get(this.selection, this.selected).gdObject
                        if (function_ == jstr(anyType.name) * jstr(".VariableString"))
                            return AllBinary.variableText(this, anyType, AllBinary.path(GDInstructionOperands, arg))
                        end
                    end
                    if jEndsWith(function_, ".AnimationName")
                        AllBinary.collect(this, jSubstring(function_, (0 % Int32), jLength(function_) - jLength(".AnimationName")), this.other_pGDInstructionOperands)
                        if AllBinary.isEmpty(this.other_pGDInstructionOperands)
                            return ""
                        end
                        anyType = AllBinary.sourceLayer(this, this.other_pGDInstructionOperands).gdObject
                        return AllBinary.getAnimationFromIndex(anyType, anyType.animation)
                    end
                    if jEndsWith(function_, ".ObjectName")
                        AllBinary.collect(this, jSubstring(function_, (0 % Int32), jLength(function_) - jLength(".ObjectName")), this.other_pGDInstructionOperands)
                        return (AllBinary.isEmpty(this.other_pGDInstructionOperands) ? "" : AllBinary.get(this.other_pGDInstructionOperands, (0 % Int32)).gdObject.name)
                    end
                    if jEndsWith(function_, ".String")
                        AllBinary.collect(this, jSubstring(function_, (0 % Int32), jLength(function_) - jLength(".String")), this.other_pGDInstructionOperands)
                        return (AllBinary.isEmpty(this.other_pGDInstructionOperands) ? "" : AllBinary.Text(AllBinary.get(this.other_pGDInstructionOperands, (0 % Int32))))
                    end
                    if jEndsWith(function_, "GDGameLayer.Text")
                        AllBinary.collect(this, jSubstring(function_, (0 % Int32), jLength(function_) - jLength("GDGameLayer.Text")), this.other_pGDInstructionOperands)
                        return (AllBinary.isEmpty(this.other_pGDInstructionOperands) ? "" : AllBinary.Text(AllBinary.sourceLayer(this, this.other_pGDInstructionOperands)))
                    end
                    if jEndsWith(function_, ".VariableString")
                        return AllBinary.objectText(this, jSubstring(function_, (0 % Int32), jIndexOf(function_, UInt16('.'))), arg)
                    end
                    if jEndsWith(function_, ".Animation::Name") || jEndsWith(function_, ".Animation::this.gdUtil.Name")
                        AllBinary.collect(this, jSubstring(function_, (0 % Int32), jIndexOf(function_, UInt16('.'))), this.other_pGDInstructionOperands)
                        if AllBinary.isEmpty(this.other_pGDInstructionOperands)
                            return ""
                        end
                        local animated = AllBinary.sourceLayer(this, this.other_pGDInstructionOperands).gdObject
                        return AllBinary.getAnimationFromIndex(animated, animated.animation)
                    end
                    if jEndsWith(function_, ".AnimationName")
                        AllBinary.collect(this, jSubstring(function_, (0 % Int32), jLength(function_) - jLength(".AnimationName")), this.other_pGDInstructionOperands)
                        if AllBinary.isEmpty(this.other_pGDInstructionOperands)
                            return ""
                        end
                        anyType = AllBinary.sourceLayer(this, this.other_pGDInstructionOperands).gdObject
                        return AllBinary.getAnimationFromIndex(anyType, anyType.animation)
                    end
                    if jEndsWith(function_, ".ObjectName")
                        if !AllBinary.isEmpty(this.state.clickedObject)
                            return this.state.clickedObject
                        end
                        AllBinary.collect(this, jSubstring(function_, (0 % Int32), jLength(function_) - (11 % Int32)), this.other_pGDInstructionOperands)
                        return (AllBinary.isEmpty(this.other_pGDInstructionOperands) ? "" : AllBinary.get(this.other_pGDInstructionOperands, (0 % Int32)).gdObject.name)
                    end
                    if jEndsWith(function_, ".Layer")
                        local name = jSubstring(function_, (0 % Int32), jLength(function_) - (6 % Int32))
                        if Base.isa(AllBinary.get(this.arguments, name), GDGameLayer)
                            return ((AllBinary.get(this.arguments, name))).gdObject.gdLayerName
                        end
                        if this.selected < AllBinary.size(this.selection) && (name == AllBinary.get(this.selection, this.selected).gdObject.name)
                            return AllBinary.get(this.selection, this.selected).gdObject.gdLayerName
                        end
                        AllBinary.collect(this, name, this.other_pGDInstructionOperands)
                        return (AllBinary.isEmpty(this.other_pGDInstructionOperands) ? "" : AllBinary.get(this.other_pGDInstructionOperands, (0 % Int32)).gdObject.gdLayerName)
                    end
                    return AllBinary.stringValue(GDInstructionOperands, AllBinary.number(this, expression))
                end
            end
        end
        if AllBinary.containsKey(this.state.eventNumbers, expression)
            return AllBinary.stringValue(GDInstructionOperands, AllBinary.get(this.state.eventNumbers, expression))
        end
        if AllBinary.containsKey(this.arguments, expression)
            return AllBinary.stringValue(GDInstructionOperands, AllBinary.get(this.arguments, expression))
        end
        name = AllBinary.path(GDInstructionOperands, expression)
        local separator::Int32 = jIndexOf(expression, UInt16('.'))
        if separator > (0 % Int32) && !jStartsWith(expression, "this.") && !jStartsWith(expression, "globals.") && !jStartsWith(expression, "gameGlobals.")
            AllBinary.collect(this, jSubstring(expression, (0 % Int32), separator), this.other_pGDInstructionOperands)
            if !AllBinary.isEmpty(this.other_pGDInstructionOperands)
                local data = AllBinary.sourceLayer(this, this.other_pGDInstructionOperands).gdObject
                local property = jSubstring(expression, separator + (1 % Int32))
                local arrayStart::Int32 = jIndexOf(property, UInt16('['))
                if arrayStart > (0 % Int32) && jEndsWith(property, "]") && AllBinary.has(this.variables, data, jSubstring(property, (0 % Int32), arrayStart))
                    return AllBinary.variableText(this, data, property)
                end
                if AllBinary.has(this.variables, data, property)
                    return AllBinary.variableText(this, data, property)
                end
            end
        end
        local bracket::Int32 = jIndexOf(name, UInt16('['))
        if bracket > (0 % Int32) && jEndsWith(name, "]") && AllBinary.has(this.variables, AllBinary.owner(this, name), jSubstring(name, (0 % Int32), bracket))
            return AllBinary.variableText(this, AllBinary.owner(this, name), name)
        end
        local close::Int32 = jIndexOf(name, "].", bracket + (1 % Int32))
        if bracket > (0 % Int32) && close > bracket
            local index::Int32 = (jToInt32(AllBinary.number(this, jSubstring(name, bracket + (1 % Int32), close))) % Int32)
            local field = jstr(jstr(jSubstring(name, (0 % Int32), bracket + (1 % Int32))) * jstr(index)) * jstr(jSubstring(name, close))
            if AllBinary.containsKey(this.state.structureStrings, field)
                return AllBinary.get(this.state.structureStrings, field)
            end
            local childPath = AllBinary.structurePath(this, field)
            local childOwner = AllBinary.scope(this, expression)
            if AllBinary.has(this.variables, childOwner, childPath)
                return AllBinary.variableText(this, childOwner, childPath)
            end
        end
        local scope = AllBinary.scope(this, expression)
        if AllBinary.has(this.variables, scope, name)
            return AllBinary.variableText(this, scope, name)
        end
        field = jAs(Int32, jIndexOf(expression, UInt16('.')))
        if field > (0 % Int32) && AllBinary.isJavaIdentifierStart(Character, jCharAt(expression, (0 % Int32)))
            return AllBinary.objectText(this, jSubstring(expression, (0 % Int32), field), jSubstring(expression, field + (1 % Int32)))
        end
        return expression
end


function numericVariable(this::GDInstructionOperands, scope, path)
        if scope === this.scene && AllBinary.containsKey(this.state.sliderNumbers, path)
            return jAs(Float64, AllBinary.get(this.state.sliderNumbers, path))
        end
        if !AllBinary.has(this.variables, scope, path)
            return 0.0
        end
        local value = AllBinary.get(this.variables, scope, path)
        if Base.isa(value, Number)
            return jAs(Float64, AllBinary.doubleValue(((value))))
        end
        if Base.isa(value, Bool)
            return Float64((AllBinary.equals(true, value) ? (1 % Int32) : (0 % Int32)))
        end
        local literal = jTrim(AllBinary.toString(value))
        if Base.isempty(literal)
            return 0.0
        end
        return jAs(Float64, Base.parse(Float64, literal))
end


function behaviorValue(this::GDInstructionOperands, layer::jOverloadType(:GDGameLayer), function_, argument)
        local method = jReplace(function_, "::this.gdUtil.", "::")
        if jContains(method, ".PlayingCard::")
            return jAs(Float64, AllBinary.cardNumber(GDInstructionOperands, AllBinary.cardId(this, layer, "PlayingCard"), jSubstring(method, jAdd(jLastIndexOf(method, "::"), (2 % Int32)))))
        end
        if jEndsWith(method, "::AimingAngle")
            return jAs(Float64, AllBinary.angle(AllBinary.turret(layer.gdObject, jSubstring(method, jAdd(jIndexOf(method, UInt16('.')), (1 % Int32)), jIndexOf(method, "::")))))
        end
        if jEndsWith(method, ".PathPainter::IntersectionX") || jEndsWith(method, ".PathPainter::IntersectionY")
            if AllBinary.containsKey(this.state.fieldPaths, layer)
                local path = AllBinary.get(this.state.fieldPaths, layer)
                return jAs(Float64, (jEndsWith(method, "IntersectionX") ? jConditionalAs(path.hitX, jConditionalType(jFieldType(path, :hitX), jFieldType(path, :hitY))) : jConditionalAs(path.hitY, jConditionalType(jFieldType(path, :hitX), jFieldType(path, :hitY)))))
            end
            local field = jstr("__behavior.PathPainter.MarchingSquare") * jstr(jSubstring(method, jAdd(jIndexOf(method, "::"), (2 % Int32))))
            if AllBinary.has(this.variables, layer.gdObject, field)
                return AllBinary.numericVariable(this, layer.gdObject, field)
            end
        end
        throw(jNewException("IllegalArgumentException", jstr("Unknown behavior expression ") * jstr(function_)))
end


function groupCenter(this::GDInstructionOperands, group, horizontal)
        local layers = AllBinary.newArrayList()
        AllBinary.collect(this, jTrim(group), layers)
        local min::Float64 = staticGet_POSITIVE_INFINITY(Double)
        local max::Float64 = staticGet_NEGATIVE_INFINITY(Double)
        for layer in jIterable(layers)
            if AllBinary.isDestroyed(layer)
                continue
            end
            min = Base.min(min, AllBinary.property(GDInstructionOperands, layer.gdObject, (horizontal ? "BoundingBoxLeft" : "BoundingBoxTop")))
            max = Base.max(max, AllBinary.property(GDInstructionOperands, layer.gdObject, (horizontal ? "BoundingBoxRight" : "BoundingBoxBottom")))
        end
        return (min <= max ? (min + max) * 0.5 : 0.0)
end


function betweenPositions(this::GDInstructionOperands, coordinates, distance)
        local third::Int32 = AllBinary.operator(GDInstructionOperands, coordinates, ",")
        local second::Int32 = AllBinary.operator(GDInstructionOperands, jSubstring(coordinates, (0 % Int32), third), ",")
        local first::Int32 = AllBinary.operator(GDInstructionOperands, jSubstring(coordinates, (0 % Int32), second), ",")
        local x1::Float64 = AllBinary.number(this, jSubstring(coordinates, (0 % Int32), first))
        local y1::Float64 = AllBinary.number(this, jSubstring(coordinates, first + (1 % Int32), second))
        local x2::Float64 = AllBinary.number(this, jSubstring(coordinates, second + (1 % Int32), third))
        local y2::Float64 = AllBinary.number(this, jSubstring(coordinates, third + (1 % Int32)))
        if distance
            return jMath_hypot(x2 - x1, y2 - y1)
        end
        return jMath_toDegrees(jMath_atan2(y2 - y1, x2 - x1))
end


function number(this::GDInstructionOperands, value)
        local expression = AllBinary.term(GDInstructionOperands, value)
        if Base.isempty(expression)
            return 0.0
        end
        if (expression == "gameTickTimeDelayHelper.startTime") || (expression == "this.gameTickTimeDelayHelper.startTime")
            return jAs(Float64, this.util.globalsGameTickTimeDelayHelper.startTime)
        end
        try
            return jAs(Float64, Base.parse(Float64, expression))
        catch jError
            local jE = jCaught(jError)
            if jCatches(jE, :NumberFormatException)
            nothing
            else
                rethrow()
            end
        end
        local split::Int32 = AllBinary.operator(GDInstructionOperands, expression, "+-")
        if split < (0 % Int32)
            split = AllBinary.operator(GDInstructionOperands, expression, "*/")
        end
        if split > (0 % Int32)
            local left::Float64 = AllBinary.number(this, jSubstring(expression, (0 % Int32), split))
            local right::Float64 = AllBinary.number(this, jSubstring(expression, split + (1 % Int32)))
            let selector = jCharAt(expression, split)
                if selector == UInt16('+')
                    return left + right
                elseif selector == UInt16('-')
                    return left - right
                elseif selector == UInt16('*')
                    return left * right
                else
                    return jDivide(left, right)
                end
            end
        end
        if jStartsWith(expression, "-")
            return -AllBinary.number(this, jSubstring(expression, (1 % Int32)))
        end
        local open::Int32 = jIndexOf(expression, UInt16('('))
        if open >= (0 % Int32) && jEndsWith(expression, ")")
            local function_ = jSubstring(expression, (0 % Int32), open)
            local arg = jSubstring(expression, open + (1 % Int32), jLength(expression) - (1 % Int32))
            if jContains(function_, ".Swipe::")
                return jAs(Float64, AllBinary.measure(this.state.objectSwipe, function_))
            end
            if jStartsWith(function_, "SwipeGesture::")
                return jAs(Float64, AllBinary.value(this.state.swipe, function_, AllBinary.sceneTime(this.state)))
            end
            let selector = function_
                if selector == "Gamepads::GamepadCount" || selector == "Gamepads::this.gdUtil.GamepadCount"
                    return jAs(Float64, AllBinary.gamepadCount(this.state))
                elseif selector == "SpriteMultitouchJoystick::StickAngle" || selector == "SpriteMultitouchJoystick::this.gdUtil.StickAngle" || selector == "SpriteMultitouchJoystick::StickForce" || selector == "SpriteMultitouchJoystick::this.gdUtil.StickForce"
                    begin
                        local separator::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                        if separator < (0 % Int32)
                            return 0.0
                        end
                        return jAs(Float64, AllBinary.touchStick(this.state, (jToInt32(AllBinary.number(this, jSubstring(arg, (0 % Int32), separator))) % Int32), AllBinary.text(this, jSubstring(arg, separator + (1 % Int32))), jEndsWith(function_, "StickAngle")))
                    end
                elseif selector == "Gamepads::StickAngle" || selector == "Gamepads::this.gdUtil.StickAngle" || selector == "Gamepads::StickForce" || selector == "Gamepads::this.gdUtil.StickForce"
                    begin
                        local stickComma::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                        return jAs(Float64, AllBinary.stick(this.state, (jToInt32(AllBinary.number(this, jSubstring(arg, (0 % Int32), stickComma))) % Int32), AllBinary.text(this, jSubstring(arg, stickComma + (1 % Int32))), jEndsWith(function_, "StickAngle")))
                    end
                elseif selector == "Gamepads::LastButtonID" || selector == "Gamepads::this.gdUtil.LastButtonID"
                    return jAs(Float64, AllBinary.lastButtonId(this.state, (jToInt32(AllBinary.number(this, arg)) % Int32)))
                elseif selector == "Gamepads::AxisValue" || selector == "Gamepads::this.gdUtil.AxisValue"
                    begin
                        local lastComma::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                        local firstComma::Int32 = AllBinary.operator(GDInstructionOperands, jSubstring(arg, (0 % Int32), lastComma), ",")
                        return jAs(Float64, AllBinary.axisValue(this.state, (jToInt32(AllBinary.number(this, jSubstring(arg, (0 % Int32), firstComma))) % Int32), AllBinary.text(this, jSubstring(arg, firstComma + (1 % Int32), lastComma)), AllBinary.text(this, jSubstring(arg, lastComma + (1 % Int32)))))
                    end
                elseif selector == "SettingsDialog::NumberValue" || selector == "SettingsDialog::this.gdUtil.NumberValue"
                    return jAs(Float64, AllBinary.number(this.state.dialogs, AllBinary.text(this, arg)))
                elseif selector == "StrFind"
                    begin
                        separator = jAs(Int32, AllBinary.operator(GDInstructionOperands, arg, ","))
                        if separator < (0 % Int32)
                            return Float64(-(1 % Int32))
                        end
                        local searched = AllBinary.text(this, jSubstring(arg, (0 % Int32), separator))
                        return jAs(Float64, jIndexOf(searched, AllBinary.text(this, jSubstring(arg, separator + (1 % Int32)))))
                    end
                elseif selector == "StrLength"
                    return Float64(jLength(AllBinary.text(this, arg)))
                elseif selector == "DistanceBetweenPositions"
                    return AllBinary.betweenPositions(this, arg, true)
                elseif selector == "DeviceSensors::OrientationAlpha" || selector == "DeviceSensors::this.gdUtil.OrientationAlpha"
                    return jAs(Float64, AllBinary.orientationAlpha(this.state))
                elseif selector == "DeviceSensors::OrientationBeta" || selector == "DeviceSensors::this.gdUtil.OrientationBeta"
                    return jAs(Float64, AllBinary.orientationBeta(this.state))
                elseif selector == "DeviceSensors::OrientationGamma" || selector == "DeviceSensors::this.gdUtil.OrientationGamma"
                    return jAs(Float64, AllBinary.orientationGamma(this.state))
                elseif selector == "SaveState::TimeSinceLastSave" || selector == "SaveState::this.gdUtil.TimeSinceLastSave"
                    return jAs(Float64, AllBinary.elapsed(this.state.saves, true, AllBinary.sceneTime(this.state)))
                elseif selector == "SaveState::TimeSinceLastLoad" || selector == "SaveState::this.gdUtil.TimeSinceLastLoad"
                    return jAs(Float64, AllBinary.elapsed(this.state.saves, false, AllBinary.sceneTime(this.state)))
                elseif selector == "ToRad"
                    return jMath_toRadians(AllBinary.number(this, arg))
                elseif selector == "ToDeg"
                    return jMath_toDegrees(AllBinary.number(this, arg))
                elseif selector == "cos"
                    return jMath_cos(AllBinary.number(this, arg))
                elseif selector == "sign"
                    return jAs(Float64, jMath_signum(AllBinary.number(this, arg)))
                elseif selector == "sin"
                    return jMath_sin(AllBinary.number(this, arg))
                elseif selector == "atan2"
                    local axes::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    return jMath_atan2(AllBinary.number(this, jSubstring(arg, (0 % Int32), axes)), AllBinary.number(this, jSubstring(arg, axes + (1 % Int32))))
                elseif selector == "AngleBetweenPositions"
                    return AllBinary.betweenPositions(this, arg, false)
                elseif selector == "FindCenterOfObjects::CenterOfObjectsX" || selector == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX" || selector == "FindCenterOfObjects::CenterOfObjectsY" || selector == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY"
                    begin
                        AllBinary.collect(this, AllBinary.path(GDInstructionOperands, arg), this.other_pGDInstructionOperands)
                        local horizontal::Bool = jEndsWith(function_, "X")
                        local min::Int32 = staticGet_MAX_VALUE(Integer)
                        local max::Int32 = staticGet_MIN_VALUE(Integer)
                        for item in jIterable(this.other_pGDInstructionOperands)
                            if !AllBinary.isDestroyed(item)
                                min = Base.min(min, (horizontal ? AllBinary.getXP(item) : AllBinary.getYP(item)))
                                max = Base.max(max, (horizontal ? AllBinary.getX2(item) : AllBinary.getY2(item)))
                            end
                        end
                        if max < min
                            return jAs(Float64, ((horizontal ? jAdd(AllBinary.cameraLeft(this.state, ""), jDivide(AllBinary.SceneWindowWidth(this.util), (2 % Int32))) : jAdd(AllBinary.cameraTop(this.state, ""), jDivide(AllBinary.SceneWindowHeight(this.util), (2 % Int32))))))
                        end
                        return jDivide((Float64(max) + Float64(min)), 2.0)
                    end
                elseif selector == "DungeonGenerator::RoomID" || selector == "DungeonGenerator::this.gdUtil.RoomID" || selector == "DungeonGenerator::NeighborCount" || selector == "DungeonGenerator::this.gdUtil.NeighborCount"
                    AllBinary.collect(this, AllBinary.path(GDInstructionOperands, arg), this.other_pGDInstructionOperands)
                    return (AllBinary.isEmpty(this.other_pGDInstructionOperands) ? 0.0 : AllBinary.numericVariable(this, AllBinary.sourceLayer(this, this.other_pGDInstructionOperands).gdObject, (jEndsWith(function_, "RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")))
                elseif selector == "MinesweeperFunctions::NeighborCount" || selector == "MinesweeperFunctions::this.gdUtil.NeighborCount"
                    AllBinary.collect(this, AllBinary.path(GDInstructionOperands, arg), this.other_pGDInstructionOperands)
                    return (AllBinary.isEmpty(this.other_pGDInstructionOperands) ? 0.0 : AllBinary.numericVariable(this, AllBinary.sourceLayer(this, this.other_pGDInstructionOperands).gdObject, staticGet_GRID_NEIGHBORS(GDInstructionOperands)))
                elseif selector == "Count"
                    return Float64(AllBinary.countInstances(this, AllBinary.path(GDInstructionOperands, arg), true))
                elseif selector == "" || selector == "Variable" || selector == "VariableNumber"
                    if jContains(arg, "][") || jContains(arg, "].") || jContains(arg, ".VariableString(") || jContains(arg, "[\"")
                        return AllBinary.numericVariable(this, AllBinary.scope(this, arg), AllBinary.structurePath(this, arg))
                    end
                    return AllBinary.number(this, arg)
                elseif selector == "GlobalVariable"
                    return AllBinary.numericVariable(this, this.game, AllBinary.path(GDInstructionOperands, arg))
                elseif selector == "GetArgumentAsNumber"
                    begin
                        local argument = jTrim(AllBinary.toString(AllBinary.getOrDefault(this.arguments, AllBinary.unquote(GDInstructionOperands, arg), (0 % Int32))))
                        return jAs(Float64, (Base.isempty(argument) ? 0.0 : Base.parse(Float64, argument)))
                    end
                elseif selector == "SceneWindowWidth" || selector == "CameraWidth"
                    return jAs(Float64, AllBinary.SceneWindowWidth(this.util))
                elseif selector == "ScreenHeight" || selector == "SceneWindowHeight" || selector == "CameraHeight"
                    return jAs(Float64, AllBinary.SceneWindowHeight(this.util))
                elseif selector == "MouseX" || selector == "CursorX"
                    local centerX::Float64 = jDivide(AllBinary.SceneWindowWidth(this.util), 2.0)
                    local mouseLayerX = AllBinary.cameraLayer(this, arg)
                    return jAs(Float64, jAdd(jAdd(AllBinary.projectedOrigin(this.state, mouseLayerX, true), centerX), jDivide((jSub(AllBinary.MouseX(this.util), centerX)), AllBinary.cameraZoom(this.state, mouseLayerX))))
                elseif selector == "MouseY" || selector == "CursorY"
                    local centerY::Float64 = jDivide(AllBinary.SceneWindowHeight(this.util), 2.0)
                    local mouseLayerY = AllBinary.cameraLayer(this, arg)
                    return jAs(Float64, jAdd(jAdd(AllBinary.projectedOrigin(this.state, mouseLayerY, false), centerY), jDivide((jSub(AllBinary.MouseY(this.util), centerY)), AllBinary.cameraZoom(this.state, mouseLayerY))))
                elseif selector == "min" || selector == "max"
                    local divider::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    local lhs::Float64 = AllBinary.number(this, jSubstring(arg, (0 % Int32), divider))
                    local rhs::Float64 = AllBinary.number(this, jSubstring(arg, divider + (1 % Int32)))
                    return jAs(Float64, (("min" == function_) ? Base.min(lhs, rhs) : Base.max(lhs, rhs)))
                elseif selector == "lerp"
                    local weight::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    local boundary::Int32 = AllBinary.operator(GDInstructionOperands, jSubstring(arg, (0 % Int32), weight), ",")
                    local from::Float64 = AllBinary.number(this, jSubstring(arg, (0 % Int32), boundary))
                    return from + (AllBinary.number(this, jSubstring(arg, boundary + (1 % Int32), weight)) - from) * AllBinary.number(this, jSubstring(arg, weight + (1 % Int32)))
                elseif selector == "clamp"
                    local last::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    local first::Int32 = AllBinary.operator(GDInstructionOperands, jSubstring(arg, (0 % Int32), last), ",")
                    return jAs(Float64, Base.max(AllBinary.number(this, jSubstring(arg, first + (1 % Int32), last)), Base.min(AllBinary.number(this, jSubstring(arg, last + (1 % Int32))), AllBinary.number(this, jSubstring(arg, (0 % Int32), first)))))
                elseif selector == "PinchGesture::CurrentCenterX" || selector == "PinchGesture::this.gdUtil.CurrentCenterX"
                    return jAs(Float64, AllBinary.pinchCenter(this.state, true, AllBinary.text(this, arg)))
                elseif selector == "PinchGesture::CurrentCenterY" || selector == "PinchGesture::this.gdUtil.CurrentCenterY"
                    return jAs(Float64, AllBinary.pinchCenter(this.state, false, AllBinary.text(this, arg)))
                elseif selector == "StartedTouchOrMouseCount" || selector == "StartedTouchCount"
                    return jAs(Float64, AllBinary.startedTouches(this.state))
                elseif selector == "StartedTouchOrMouseId" || selector == "StartedTouchId"
                    return jAs(Float64, AllBinary.startedId(this.state, (jToInt32(AllBinary.number(this, arg)) % Int32)))
                elseif selector == "TouchX" || selector == "TouchY"
                    local idExpression = arg
                    local touchSeparator::Int32 = AllBinary.operator(GDInstructionOperands, idExpression, ",")
                    while touchSeparator >= (0 % Int32)
                        idExpression = jSubstring(idExpression, (0 % Int32), touchSeparator)
                        touchSeparator = AllBinary.operator(GDInstructionOperands, idExpression, ",")
                    end
                    local touchId::Int32 = (jToInt32(AllBinary.number(this, idExpression)) % Int32)
                    return jAs(Float64, AllBinary.touchCoordinate(this.state, touchId, ("TouchX" == function_)))
                elseif selector == "ToNumber"
                    try
                        return jAs(Float64, Base.parse(Float64, AllBinary.text(this, arg)))
                    catch jError
                        local jE = jCaught(jError)
                        if jCatches(jE, :NumberFormatException)
                        return 0.0
                        else
                            rethrow()
                        end
                    end
                    @goto jCase21_42
                elseif selector == "sqrt"
                    @label jCase21_42
                    return jMath_sqrt(AllBinary.number(this, arg))
                elseif selector == "mod"
                    local moduloComma::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    local divisor::Float64 = AllBinary.number(this, jSubstring(arg, moduloComma + (1 % Int32)))
                    return (divisor == 0.0 ? 0.0 : AllBinary.number(this, jSubstring(arg, (0 % Int32), moduloComma)) % divisor)
                elseif selector == "pow"
                    local powerComma::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    return jMath_pow(AllBinary.number(this, jSubstring(arg, (0 % Int32), powerComma)), AllBinary.number(this, jSubstring(arg, powerComma + (1 % Int32))))
                elseif selector == "floor"
                    return jMath_floor(AllBinary.number(this, arg))
                elseif selector == "ReadPixels::this.gdUtil.ReadPixelRed" || selector == "ReadPixels::this.gdUtil.ReadPixelGreen" || selector == "ReadPixels::this.gdUtil.ReadPixelBlue" || selector == "ReadPixels::this.gdUtil.ReadPixelAlpha" || selector == "ReadPixels::ReadPixelRed" || selector == "ReadPixels::ReadPixelGreen" || selector == "ReadPixels::ReadPixelBlue" || selector == "ReadPixels::ReadPixelAlpha"
                    local pixelComma::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    local px::Int32 = (jToInt32(AllBinary.number(this, jSubstring(arg, (0 % Int32), pixelComma))) % Int32)
                    local py::Int32 = (jToInt32(AllBinary.number(this, jSubstring(arg, pixelComma + (1 % Int32)))) % Int32)
                    return jAs(Float64, AllBinary.channel(this.state, function_, px, py))
                elseif selector == "roundTo"
                    local roundSeparator::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    local precision::Float64 = jMath_pow((10 % Int32), AllBinary.number(this, jSubstring(arg, roundSeparator + (1 % Int32))))
                    return jDivide(jMath_floor(AllBinary.number(this, jSubstring(arg, (0 % Int32), roundSeparator)) * precision + 0.5), precision)
                elseif selector == "round"
                    return jMath_floor(AllBinary.number(this, arg) + 0.5)
                elseif selector == "ceil"
                    return jMath_ceil(AllBinary.number(this, arg))
                elseif selector == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX" || selector == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY" || selector == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX" || selector == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY"
                    return AllBinary.groupCenter(this, arg, jEndsWith(function_, "X"))
                elseif selector == "PlayingCard::Value" || selector == "PlayingCard::this.gdUtil.Value" || selector == "PlayingCard::SuiteId" || selector == "PlayingCard::this.gdUtil.SuiteId"
                    return jAs(Float64, AllBinary.cardNumber(GDInstructionOperands, AllBinary.number(this, arg), jReplace(jSubstring(function_, jAdd(jLastIndexOf(function_, "::"), (2 % Int32))), "this.gdUtil.", "")))
                elseif selector == "PlayingCard::Count" || selector == "PlayingCard::this.gdUtil.Count"
                    return Float64(staticGet_RANKS_PER_SUIT(GDInstructionOperands) * staticGet_SUITS(GDInstructionOperands))
                elseif selector == "RectangleMovement::DistanceToClosestEdge" || selector == "RectangleMovement::this.gdUtil.DistanceToClosestEdge"
                    begin
                        local edgeSeparator::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                        if edgeSeparator < (0 % Int32)
                            return 0.0
                        end
                        AllBinary.rectangleObjects(this, jTrim(jSubstring(arg, (0 % Int32), edgeSeparator)))
                        if AllBinary.isEmpty(this.other_pGDInstructionOperands)
                            return 0.0
                        end
                        local center = AllBinary.sourceLayer(this, this.other_pGDInstructionOperands)
                        AllBinary.rectangleObjects(this, jTrim(jSubstring(arg, edgeSeparator + (1 % Int32))))
                        if AllBinary.isEmpty(this.other_pGDInstructionOperands)
                            return 0.0
                        end
                        return jAs(Float64, AllBinary.distanceToClosestEdge(GDInstructionOperands, center, AllBinary.sourceLayer(this, this.other_pGDInstructionOperands)))
                    end
                elseif selector == "PlayingCard::MaxValue" || selector == "PlayingCard::this.gdUtil.MaxValue"
                    return Float64(staticGet_RANKS_PER_SUIT(GDInstructionOperands) - (1 % Int32))
                elseif selector == "CurvedMovement::PathEndX" || selector == "CurvedMovement::PathEndY" || selector == "CurvedMovement::this.gdUtil.PathEndX" || selector == "CurvedMovement::this.gdUtil.PathEndY"
                    return jAs(Float64, AllBinary.endpoint(this.state.curves, AllBinary.text(this, arg), jEndsWith(function_, "X")))
                elseif selector == "XFromAngleAndDistance" || selector == "YFromAngleAndDistance"
                    begin
                        local splitAt::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                        if splitAt < (0 % Int32)
                            throw(jNewException("IllegalArgumentException", "Expected angle and distance"))
                        end
                        local radians::Float64 = jMath_toRadians(AllBinary.number(this, jSubstring(arg, (0 % Int32), splitAt)))
                        local distance::Float64 = AllBinary.number(this, jSubstring(arg, splitAt + (1 % Int32)))
                        return distance * ((jStartsWith(function_, "X") ? jMath_cos(radians) : jMath_sin(radians)))
                    end
                elseif selector == "Choose::RandomNumber" || selector == "Choose::this.gdUtil.RandomNumber"
                    return jAs(Float64, AllBinary.parseChoice(GDInstructionOperands, AllBinary.choose(this, arg)))
                elseif selector == "RandomWithStep"
                    local stepSeparator::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    local limitSeparator::Int32 = AllBinary.operator(GDInstructionOperands, jSubstring(arg, (0 % Int32), stepSeparator), ",")
                    return jAs(Float64, AllBinary.RandomWithStep(this.util, (jToInt32(AllBinary.number(this, jSubstring(arg, (0 % Int32), limitSeparator))) % Int32), (jToInt32(AllBinary.number(this, jSubstring(arg, limitSeparator + (1 % Int32), stepSeparator))) % Int32), (jToInt32(AllBinary.number(this, jSubstring(arg, stepSeparator + (1 % Int32)))) % Int32)))
                elseif selector == "Noise::Seed" || selector == "Noise::this.gdUtil.Seed"
                    return jAs(Float64, AllBinary.seed(this.state.noise))
                elseif selector == "Noise::Simplex2" || selector == "Noise::this.gdUtil.Simplex2"
                    begin
                        local noiseSeparator::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                        return jAs(Float64, AllBinary.noise2d(this.state, "", AllBinary.number(this, jSubstring(arg, (0 % Int32), noiseSeparator)), AllBinary.number(this, jSubstring(arg, noiseSeparator + (1 % Int32)))))
                    end
                elseif selector == "Noise::Noise2d" || selector == "Noise::this.gdUtil.Noise2d"
                    begin
                        local noiseSecondComma::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                        local noiseFirstComma::Int32 = AllBinary.operator(GDInstructionOperands, jSubstring(arg, (0 % Int32), noiseSecondComma), ",")
                        local generator = AllBinary.text(this, jSubstring(arg, (0 % Int32), noiseFirstComma))
                        return jAs(Float64, AllBinary.noise2d(this.state, generator, AllBinary.number(this, jSubstring(arg, noiseFirstComma + (1 % Int32), noiseSecondComma)), AllBinary.number(this, jSubstring(arg, noiseSecondComma + (1 % Int32)))))
                    end
                elseif selector == "ExtendedMath::Map" || selector == "ExtendedMath::this.gdUtil.Map"
                    begin
                        local numbers = jArrayLocal(Float64, jNewArray(Float64, (5 % Int32), 0.0))
                        local end_::Int32 = jLength(arg)
                        let
                            local index::Int32 = (4 % Int32)
                            while index >= (0 % Int32)
                            local start::Int32 = AllBinary.operator(GDInstructionOperands, jSubstring(arg, (0 % Int32), end_), ",")
                            numbers[index + 1] = AllBinary.number(this, jSubstring(arg, start + (1 % Int32), end_))
                            end_ = start
                                index -= Int32(1)
                            end
                        end
                        if numbers[(2 % Int32) + 1] == numbers[(1 % Int32) + 1]
                            return numbers[(3 % Int32) + 1]
                        end
                        return numbers[(3 % Int32) + 1] + jDivide((numbers[(0 % Int32) + 1] - numbers[(1 % Int32) + 1]) * (numbers[(4 % Int32) + 1] - numbers[(3 % Int32) + 1]), (numbers[(2 % Int32) + 1] - numbers[(1 % Int32) + 1]))
                    end
                elseif selector == "RandomFloat"
                    return jAs(Float64, AllBinary.RandomFloat(this.util, AllBinary.number(this, arg)))
                elseif selector == "RandomFloatInRange"
                    local floatComma::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    return jAs(Float64, AllBinary.RandomFloatInRange(this.util, AllBinary.number(this, jSubstring(arg, (0 % Int32), floatComma)), AllBinary.number(this, jSubstring(arg, floatComma + (1 % Int32)))))
                elseif selector == "RandomInRange"
                    local comma::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    return jAs(Float64, AllBinary.RandomInRange(this.util, (jToInt32(AllBinary.number(this, jSubstring(arg, (0 % Int32), comma))) % Int32), (jToInt32(AllBinary.number(this, jSubstring(arg, comma + (1 % Int32)))) % Int32)))
                elseif selector == "Random"
                    return jAs(Float64, AllBinary.Random(this.util, (jToInt32(AllBinary.number(this, arg)) % Int32)))
                elseif selector == "DialogueTree::OptionsCount" || selector == "DialogueTree::this.gdUtil.OptionsCount"
                    return jAs(Float64, AllBinary.optionCount(this.state.dialogue))
                elseif selector == "AngleDifference"
                    local angleSeparator::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                    return jAs(Float64, jMath_IEEEremainder(AllBinary.number(this, jSubstring(arg, (0 % Int32), angleSeparator)) - AllBinary.number(this, jSubstring(arg, angleSeparator + (1 % Int32))), 360.0))
                elseif selector == "exp"
                    return jMath_exp(AllBinary.number(this, arg))
                elseif selector == "abs"
                    return jAs(Float64, Base.abs(AllBinary.number(this, arg)))
                elseif selector == "MousePointerLock::MovementX" || selector == "MousePointerLock::this.gdUtil.MovementX" || selector == "MousePointerLock::MovementY" || selector == "MousePointerLock::this.gdUtil.MovementY"
                    AllBinary.hover(this.state.relativePointer, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
                    return jAs(Float64, (jEndsWith(function_, "MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy))
                elseif selector == "MousePointerLock::TouchSpeedFactor" || selector == "MousePointerLock::this.gdUtil.TouchSpeedFactor"
                    return jAs(Float64, this.state.relativePointer.touchSpeed)
                elseif selector == "MousePointerLock::TouchX" || selector == "MousePointerLock::this.gdUtil.TouchX" || selector == "MousePointerLock::TouchY" || selector == "MousePointerLock::this.gdUtil.TouchY"
                    return jAs(Float64, AllBinary.touchCoordinate(this.state, (jToInt32(AllBinary.number(this, arg)) % Int32), jEndsWith(function_, "TouchX")))
                elseif selector == "WithThreeJS::this.gdUtil.CameraAngle"
                    local axis = AllBinary.text(this, arg)
                    if ("X" == axis)
                        return jAs(Float64, jNeg(jMath_IEEEremainder(this.state.cameraPitch, (360 % Int32))))
                    end
                    if ("Y" == axis)
                        return jAs(Float64, jMath_IEEEremainder(this.state.cameraYaw, (360 % Int32)))
                    end
                    throw(jNewException("UnsupportedOperationException", jstr("Camera axis ") * jstr(axis)))
                elseif selector == "TimerElapsedTime"
                    return jAs(Float64, AllBinary.timerSeconds(this.state, AllBinary.text(this, arg)))
                elseif selector == "Raycaster3D::IntersectionX" || selector == "Raycaster3D::this.gdUtil.IntersectionX"
                    return jAs(Float64, this.state.intersectionX)
                elseif selector == "Raycaster3D::IntersectionY" || selector == "Raycaster3D::this.gdUtil.IntersectionY"
                    return jAs(Float64, this.state.intersectionY)
                elseif selector == "ColorConversion::Hue" || selector == "ColorConversion::this.gdUtil.Hue"
                    return jAs(Float64, jMul(AllBinary.newHsl(AllBinary.tintColor(GDInstruction, AllBinary.text(this, arg))).hue, (360 % Int32)))
                elseif selector == "ColorConversion::Saturation" || selector == "ColorConversion::this.gdUtil.Saturation"
                    return jAs(Float64, jMul(AllBinary.newHsl(AllBinary.tintColor(GDInstruction, AllBinary.text(this, arg))).saturation, (100 % Int32)))
                elseif selector == "ColorConversion::Lightness" || selector == "ColorConversion::this.gdUtil.Lightness"
                    return jAs(Float64, jMul(AllBinary.newHsl(AllBinary.tintColor(GDInstruction, AllBinary.text(this, arg))).lightness, (100 % Int32)))
                elseif selector == "LinkTools::CostSum" || selector == "LinkTools::this.gdUtil.CostSum"
                    AllBinary.collect(this, jTrim(arg), this.other_pGDInstructionOperands)
                    if AllBinary.isEmpty(this.other_pGDInstructionOperands)
                        return 0.0
                    end
                    return AllBinary.numericVariable(this, AllBinary.sourceLayer(this, this.other_pGDInstructionOperands).gdObject, staticGet_DISTANCE(GDLinkedGrid))
                elseif selector == "FPS::FPS" || selector == "FPS::PreciseFPS"
                    return jAs(Float64, AllBinary.frameRate(this.state))
                elseif selector == "TimeDelta"
                    return jAs(Float64, AllBinary.TimeDelta(this.util))
                elseif selector == "SoundChannelVolume" || selector == "MusicChannelVolume"
                    begin
                        local volumeChannel = AllBinary.get(((("SoundChannelVolume" == function_) ? this.game.soundChannels : this.game.musicChannels)), (jToInt32(AllBinary.number(this, arg)) % Int32))
                        return jAs(Float64, (volumeChannel === nothing ? (0 % Int32) : jAdd(volumeChannel.volume, volumeChannel.volumeFraction)))
                    end
                elseif selector == "MusicChannelPlayingOffset"
                    local music = AllBinary.get(this.game.musicChannels, (jToInt32(AllBinary.number(this, arg)) % Int32))
                    return jAs(Float64, (music === nothing ? (0 % Int32) : jDivide(AllBinary.getMediaTime(music.player), 1000000.0)))
                elseif selector == "TimeFromStart"
                    return jAs(Float64, jMul(AllBinary.sceneTime(this.state), 0.001))
                elseif selector == "TimeScale"
                    return jAs(Float64, this.state.timeScale)
                elseif selector == "LayerTimeScale"
                    return jAs(Float64, AllBinary.getOrDefault(this.state.layerTimeScale, AllBinary.text(this, arg), 1.0))
                elseif selector == "Time"
                    return jAs(Float64, AllBinary.Time(this.util, AllBinary.text(this, arg)))
                elseif selector == "CameraZoom"
                    return jAs(Float64, AllBinary.cameraZoom(this.state, AllBinary.cameraLayer(this, arg)))
                elseif selector == "CameraX" || selector == "CameraCenterX"
                    return jAs(Float64, jAdd(AllBinary.cameraLeft(this.state, AllBinary.cameraLayer(this, arg)), jDivide(AllBinary.SceneWindowWidth(this.util), 2.0)))
                elseif selector == "CameraY" || selector == "CameraCenterY"
                    return jAs(Float64, jAdd(AllBinary.cameraTop(this.state, AllBinary.cameraLayer(this, arg)), jDivide(AllBinary.SceneWindowHeight(this.util), 2.0)))
                elseif selector == "CameraRotation" || selector == "VueRotation" || selector == "CameraAngle"
                    return jAs(Float64, AllBinary.getOrDefault(this.state.cameraAngles, AllBinary.cameraLayer(this, arg), 0.0))
                elseif selector == "CameraBorderLeft"
                    return jAs(Float64, AllBinary.cameraLeft(this.state, AllBinary.cameraLayer(this, arg)))
                elseif selector == "CameraBorderTop"
                    return jAs(Float64, AllBinary.cameraTop(this.state, AllBinary.cameraLayer(this, arg)))
                elseif selector == "CameraBorderRight"
                    return jAs(Float64, jAdd(AllBinary.cameraLeft(this.state, AllBinary.cameraLayer(this, arg)), AllBinary.SceneWindowWidth(this.util)))
                elseif selector == "CameraBorderBottom"
                    return jAs(Float64, jAdd(AllBinary.cameraTop(this.state, AllBinary.cameraLayer(this, arg)), AllBinary.SceneWindowHeight(this.util)))
                elseif selector == "ArrayTools::IndexOf" || selector == "ArrayTools::this.gdUtil.IndexOf"
                    splitAt = jAs(Int32, AllBinary.operator(GDInstructionOperands, arg, ","))
                    if splitAt < (0 % Int32)
                        return Float64(-(1 % Int32))
                    end
                    local sourceName = AllBinary.path(GDInstructionOperands, jTrim(jSubstring(arg, (0 % Int32), splitAt)))
                    local items = AllBinary.get(this.variables, AllBinary.scope(this, sourceName), sourceName)
                    if !AllBinary.isArray(getClass(items))
                        return Float64(-(1 % Int32))
                    end
                    local sought::Float64 = AllBinary.number(this, jSubstring(arg, splitAt + (1 % Int32)))
                    let
                        local at::Int32 = (0 % Int32)
                        while at < AllBinary.getLength(Array, items)
                        item = AllBinary.get(Array, items, at)
                        if Base.isa(item, Number) && AllBinary.doubleValue(((item))) == sought
                            return Float64(at)
                        end
                            at += Int32(1)
                        end
                    end
                    return Float64(-(1 % Int32))
                elseif selector == "Inventory::Count" || selector == "Inventories::ItemCount" || selector == "Inventories::this.gdUtil.ItemCount" || selector == "Inventories::ItemCapacity" || selector == "Inventories::this.gdUtil.ItemCapacity"
                    separator = jAs(Int32, AllBinary.operator(GDInstructionOperands, arg, ","))
                    if separator < (0 % Int32)
                        return 0.0
                    end
                    local inventoryName = AllBinary.text(this, jSubstring(arg, (0 % Int32), separator))
                    local itemName = AllBinary.text(this, jSubstring(arg, separator + (1 % Int32)))
                    if Base.isempty(itemName)
                        return 0.0
                    end
                    return AllBinary.numericVariable(this, this.scene, jstr(jstr(jstr(jstr("Inventories.") * jstr(inventoryName)) * jstr(".")) * jstr(itemName)) * jstr(((jEndsWith(function_, "ItemCapacity") ? ".Capacity" : ".Count"))))
                elseif selector == "SceneInstancesCount"
                    return Float64(AllBinary.countInstances(this, AllBinary.path(GDInstructionOperands, arg), false))
                elseif selector == "PickedInstancesCount"
                    return Float64(AllBinary.countInstances(this, AllBinary.path(GDInstructionOperands, arg), true))
                elseif selector == "VariableChildCount"
                    return jAs(Float64, AllBinary.count(this.variables, AllBinary.scope(this, arg), (jContains(arg, "][") ? AllBinary.structurePath(this, arg) : AllBinary.path(GDInstructionOperands, arg))))
                elseif selector == "GlobalVariableChildCount"
                    return jAs(Float64, AllBinary.count(this.variables, this.game, AllBinary.path(GDInstructionOperands, arg)))
                else
                    local dot::Int32 = jIndexOf(function_, UInt16('.'))
                    if dot > (0 % Int32)
                        local name = jSubstring(function_, (0 % Int32), dot)
                        local method = jSubstring(function_, dot + (1 % Int32))
                        local layer = nothing
                        if this.selected < AllBinary.size(this.selection) && (name == AllBinary.get(this.selection, this.selected).gdObject.name)
                            layer = AllBinary.get(this.selection, this.selected)
                        else
                            AllBinary.collect(this, name, this.other_pGDInstructionOperands)
                            if AllBinary.isEmpty(this.other_pGDInstructionOperands)
                                return 0.0
                            end
                            layer = AllBinary.sourceLayer(this, this.other_pGDInstructionOperands)
                        end
                        local behaviorSeparator::Int32 = jIndexOf(method, "::")
                        if layer.dialogueBox != staticGet_EMPTY(GDDialogueBox)
                            if (method == "LineCount")
                                return jAs(Float64, AllBinary.lineCount(layer.dialogueBox))
                            end
                            if (method == "CurrentLineIndex")
                                return jAs(Float64, AllBinary.lineIndex(layer.dialogueBox))
                            end
                        end
                        if layer.weaponHud != staticGet_EMPTY(GDWeaponHud) && (method == "ActiveSlot")
                            return jAs(Float64, AllBinary.selected(layer.weaponHud))
                        end
                        if jStartsWith(method, "FireBullet::")
                            local stat = AllBinary.term(GDInstructionOperands, jSubstring(method, jLength("FireBullet::")))
                            if (stat == "ReloadTimeLeft")
                                return jAs(Float64, Base.max((0 % Int32), jSub(AllBinary.numericVariable(this, layer.gdObject, "__behavior.FireBullet.ReloadDuration"), AllBinary.readObjectTimer(this.state, layer, "__FireBullet.ReloadingTimer"))))
                            end
                            if (stat == "ShotsPerReload") || (stat == "ShotsBeforeNextReload") || (stat == "AmmoQuantity") || (stat == "ReloadDuration")
                                return AllBinary.numericVariable(this, layer.gdObject, jstr("__behavior.FireBullet.") * jstr(stat))
                            end
                        end
                        if layer.upgradePicker != staticGet_EMPTY(GDUpgradePicker)
                            if (method == "RerollCount") || (method == "this.gdUtil.RerollCount")
                                return jAs(Float64, layer.upgradePicker.rerolls)
                            end
                            if (method == "CardCount") || (method == "this.gdUtil.CardCount")
                                return jAs(Float64, AllBinary.count(layer.upgradePicker))
                            end
                        end
                        if jStartsWith(method, "PlayingCard::")
                            return AllBinary.behaviorValue(this, layer, function_, arg)
                        end
                        if behaviorSeparator > (0 % Int32) && jEndsWith(method, "Id") && Base.isempty(arg)
                            local behavior = jSubstring(method, (0 % Int32), behaviorSeparator + (2 % Int32))
                            local property = AllBinary.term(GDInstructionOperands, jSubstring(method, behaviorSeparator + (2 % Int32)))
                            return AllBinary.numericVariable(this, layer.gdObject, jstr(behavior) * jstr(property))
                        end
                        if (method == "TweenBehavior::Progress") || (method == "TweenBehavior::this.gdUtil.Progress")
                            return jAs(Float64, AllBinary.progress(this.state.tweens, layer, AllBinary.text(this, arg), AllBinary.sceneTime(this.state)))
                        end
                        if ("JoystickAngle" == method) || ("JoystickForce" == method) || ("StickAngle" == method)
                            return jAs(Float64, AllBinary.joystick(this.state, layer, !("JoystickForce" == method)))
                        end
                        if ("StickForce" == method) && Base.isa(layer.gdObject, SoftJoystickInterface)
                            return jAs(Float64, AllBinary.joystick(this.state, layer, false))
                        end
                        if (method == "PlatformerObject::MaxSpeed") || (method == "PlatformerObject::this.gdUtil.MaxSpeed")
                            return jAs(Float64, AllBinary.maximumSpeed(this.state.platforms, layer))
                        end
                        if jStartsWith(method, "PlatformerObject::")
                            local setting = jReplace(jSubstring(method, behaviorSeparator + (2 % Int32)), "this.gdUtil.", "")
                            let selector = setting
                                if selector == "Gravity"
                                    return jAs(Float64, AllBinary.gravity(this.state.platforms, layer))
                                elseif selector == "MaxFallingSpeed"
                                    return jAs(Float64, AllBinary.maxFall(this.state.platforms, layer))
                                elseif selector == "JumpSustainTime"
                                    return jAs(Float64, AllBinary.sustain(this.state.platforms, layer))
                                elseif selector == "JumpSpeed"
                                    return jAs(Float64, AllBinary.jumpSpeed(this.state.platforms, layer))
                                end
                            end
                        end
                        if jStartsWith(method, "PlatformerEvaluator::")
                            local measurement = jReplace(jSubstring(method, behaviorSeparator + (2 % Int32)), "this.gdUtil.", "")
                            local jumpSeparator::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                            if (measurement == "JumpPeakY") || (measurement == "JumpPeakTime")
                                return jAs(Float64, AllBinary.evaluateJump(this.state.platforms, layer, measurement, (0 % Int32), AllBinary.number(this, arg)))
                            end
                            if jumpSeparator >= (0 % Int32) && ((measurement == "JumpY") || (measurement == "JumpUpTime") || (measurement == "JumpDownTime"))
                                return jAs(Float64, AllBinary.evaluateJump(this.state.platforms, layer, measurement, AllBinary.number(this, jSubstring(arg, (0 % Int32), jumpSeparator)), AllBinary.number(this, jSubstring(arg, jumpSeparator + (1 % Int32)))))
                            end
                        end
                        if jEndsWith(method, "::CurrentSpeed") || jEndsWith(method, "::this.gdUtil.CurrentSpeed")
                            return jAs(Float64, AllBinary.horizontalSpeed(this.state.platforms, layer))
                        end
                        if jStartsWith(method, "Physics2::") || jStartsWith(method, "Physics2Behavior::")
                            property = jReplace(jSubstring(method, jAdd(jIndexOf(method, "::"), (2 % Int32))), "this.gdUtil.", "")
                            if (property == "TimeScale")
                                return jAs(Float64, AllBinary.timeScale(AllBinary.physics(this.state)))
                            end
                            if jContains(property, "Joint") && !(property == "JointReactionForce")
                                return jAs(Float64, AllBinary.jointValue(AllBinary.physics(this.state), property, (jToInt32(AllBinary.number(this, arg)) % Int32)))
                            end
                            if (property == "Mass")
                                return jAs(Float64, AllBinary.mass(AllBinary.physics(this.state), layer))
                            end
                            if (property == "MassCenterX")
                                return jAs(Float64, AllBinary.massCenter(AllBinary.physics(this.state), layer, true))
                            end
                            if (property == "MassCenterY")
                                return jAs(Float64, AllBinary.massCenter(AllBinary.physics(this.state), layer, false))
                            end
                            if (property == "LinearVelocityAngle")
                                if !AllBinary.ready(AllBinary.physics(this.state))
                                    return 0.0
                                end
                                return jMath_toDegrees(jMath_atan2(AllBinary.velocity(AllBinary.physics(this.state), layer, false), AllBinary.velocity(AllBinary.physics(this.state), layer, true)))
                            end
                            if (property == "LinearVelocity") || (property == "LinearVelocityLength")
                                if !AllBinary.ready(AllBinary.physics(this.state))
                                    return 0.0
                                end
                                return jMath_hypot(AllBinary.velocity(AllBinary.physics(this.state), layer, true), AllBinary.velocity(AllBinary.physics(this.state), layer, false))
                            end
                            if (property == "LinearVelocityX") || (property == "LinearVelocityY")
                                if AllBinary.ready(AllBinary.physics(this.state))
                                    return jAs(Float64, AllBinary.velocity(AllBinary.physics(this.state), layer, jEndsWith(property, "X")))
                                end
                            end
                        end
                        if jEndsWith(method, "::JointReactionForce") || jEndsWith(method, "::this.gdUtil.JointReactionForce")
                            return jAs(Float64, AllBinary.reactionForce(AllBinary.physics(this.state), (jToInt32(AllBinary.number(this, arg)) % Int32)))
                        end
                        if jStartsWith(method, "RectangleMovement::")
                            return jAs(Float64, AllBinary.value(layer.rectanglePath, jReplace(jSubstring(method, jAdd(jLastIndexOf(method, UInt16(':')), (1 % Int32))), "this.gdUtil.", "")))
                        end
                        if jStartsWith(method, "SpeedPathMovement::") && jEndsWith(method, "MovementAngle")
                            return jAs(Float64, AllBinary.angle(this.state.curves, layer))
                        end
                        if jStartsWith(method, "SpeedPathMovement::") && jEndsWith(method, "Speed")
                            return jAs(Float64, AllBinary.speed(this.state.curves, layer))
                        end
                        if ("TopDownMovement::Angle" == method) || ("TopDownMovement::this.gdUtil.Angle" == method)
                            return jAs(Float64, AllBinary.angle(this.state.topDown, layer))
                        end
                        if (method == "Territory::Completion") || (method == "Territory::this.gdUtil.Completion")
                            return jAs(Float64, AllBinary.completion(layer.field))
                        end
                        if jStartsWith(method, "MarchingSquaresBehavior::")
                            local fieldMethod = AllBinary.term(GDInstructionOperands, jSubstring(method, jAdd(jIndexOf(method, "::"), (2 % Int32))))
                            if ("CellWidth" == fieldMethod)
                                return jAs(Float64, AllBinary.cellWidth(layer.field))
                            end
                            if ("CellHeight" == fieldMethod)
                                return jAs(Float64, AllBinary.cellHeight(layer.field))
                            end
                            if ("ContourThreshold" == fieldMethod)
                                return jAs(Float64, AllBinary.threshold(layer.field))
                            end
                            if ("DimensionX" == fieldMethod)
                                return jAs(Float64, AllBinary.columns(layer.field))
                            end
                            if ("DimensionY" == fieldMethod)
                                return jAs(Float64, AllBinary.rows(layer.field))
                            end
                            if ("AreaLeft" == fieldMethod) || ("AreaTop" == fieldMethod)
                                return 0.0
                            end
                            if ("AreaRight" == fieldMethod)
                                return jAs(Float64, AllBinary.width(layer.field))
                            end
                            if ("AreaBottom" == fieldMethod)
                                return jAs(Float64, AllBinary.height(layer.field))
                            end
                            if ("NormalX" == fieldMethod) || ("NormalY" == fieldMethod) || ("NormalZ" == fieldMethod)
                                local normalSeparator::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                                return jAs(Float64, AllBinary.normal(layer.field, AllBinary.number(this, jSubstring(arg, (0 % Int32), normalSeparator)), AllBinary.number(this, jSubstring(arg, normalSeparator + (1 % Int32))), jSub(jCharAt(fieldMethod, (6 % Int32)), UInt16('X'))))
                            end
                            if ("FieldValue" == fieldMethod)
                                local pointComma::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                                return jAs(Float64, AllBinary.valueAt(layer.field, AllBinary.number(this, jSubstring(arg, (0 % Int32), pointComma)), AllBinary.number(this, jSubstring(arg, pointComma + (1 % Int32)))))
                            end
                        end
                        if jContains(method, "::") && !jStartsWith(method, "DraggableSliderControl::") && !jStartsWith(method, "Physics2::this.gdUtil.LinearVelocity")
                            return AllBinary.behaviorValue(this, layer, function_, arg)
                        end
                        if (method == "Charges") || (method == "this.gdUtil.Charges")
                            return jAs(Float64, AllBinary.charges(layer.abilities, AllBinary.text(this, arg)))
                        end
                        if (method == "ForceLength")
                            return jAs(Float64, AllBinary.speed(this.state.eventForces, layer))
                        end
                        if (method == "ForceX") || (method == "ForceY")
                            return jAs(Float64, AllBinary.component(this.state.eventForces, layer, (method == "ForceX"), AllBinary.frameIndex(this.state)))
                        end
                        if (method == "ForceAngle")
                            return jAs(Float64, AllBinary.angle(this.state.eventForces, layer))
                        end
                        if (method == "ObjectTimerElapsedTime")
                            return jAs(Float64, AllBinary.readObjectTimer(this.state, layer, AllBinary.text(this, arg)))
                        end
                        if (method == "AngleToObject")
                            AllBinary.collect(this, jTrim(arg), this.other_pGDInstructionOperands)
                            if AllBinary.isEmpty(this.other_pGDInstructionOperands)
                                return 0.0
                            end
                            center = AllBinary.sourceLayer(this, this.other_pGDInstructionOperands).gdObject
                            return jMath_toDegrees(jMath_atan2(jSub(AllBinary.CenterY(center), AllBinary.CenterY(layer.gdObject)), jSub(AllBinary.CenterX(center), AllBinary.CenterX(layer.gdObject))))
                        end
                        if (method == "AngleToPosition")
                            local angleSeparatorForPoint::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                            return jMath_toDegrees(jMath_atan2(jSub(AllBinary.number(this, jSubstring(arg, angleSeparatorForPoint + (1 % Int32))), AllBinary.CenterY(layer.gdObject)), jSub(AllBinary.number(this, jSubstring(arg, (0 % Int32), angleSeparatorForPoint)), AllBinary.CenterX(layer.gdObject))))
                        end
                        if (method == "VariableChildCount")
                            return jAs(Float64, AllBinary.count(this.variables, layer.gdObject, AllBinary.path(GDInstructionOperands, arg)))
                        end
                        if (method == "Sprite")
                            return jAs(Float64, AllBinary.getFrame(AllBinary.getIndexedAnimationInterface(layer)))
                        end
                        if (method == "XOffset")
                            return jAs(Float64, layer.textureOffsetX)
                        end
                        if (method == "YOffset")
                            return jAs(Float64, layer.textureOffsetY)
                        end
                        if (method == "ClaimedReward")
                            return AllBinary.numericVariable(this, layer.gdObject, "ClaimedAmount")
                        end
                        if (method == "ActiveSlot")
                            return AllBinary.numericVariable(this, layer.gdObject, "ActiveSlotNum")
                        end
                        if (method == "Variable")
                            return AllBinary.numericVariable(this, layer.gdObject, arg)
                        end
                        if ("Physics2::this.gdUtil.LinearVelocityX" == method)
                            return jAs(Float64, AllBinary.isMovingX(layer))
                        end
                        if ("Physics2::this.gdUtil.LinearVelocityY" == method)
                            return jAs(Float64, AllBinary.isMovingY(layer))
                        end
                        if ("DistanceToPosition" == method)
                            local distanceComma::Int32 = AllBinary.operator(GDInstructionOperands, arg, ",")
                            return jMath_hypot(jSub(AllBinary.number(this, jSubstring(arg, (0 % Int32), distanceComma)), AllBinary.CenterX(layer.gdObject)), jSub(AllBinary.number(this, jSubstring(arg, distanceComma + (1 % Int32))), AllBinary.CenterY(layer.gdObject)))
                        end
                        if ("Distance" == method)
                            AllBinary.collect(this, arg, this.other_pGDInstructionOperands)
                            if AllBinary.isEmpty(this.other_pGDInstructionOperands)
                                return 0.0
                            end
                            local target = AllBinary.get(this.other_pGDInstructionOperands, (0 % Int32)).gdObject
                            return jMath_hypot(jSub(AllBinary.CenterX(target), AllBinary.CenterX(layer.gdObject)), jSub(AllBinary.CenterY(target), AllBinary.CenterY(layer.gdObject)))
                        end
                        if ("ChosenLevel" == method)
                            return jAs(Float64, layer.selector.chosen)
                        end
                        if ("ItemLevel" == method)
                            return jAs(Float64, AllBinary.level(layer.shop, AllBinary.text(this, arg)))
                        end
                        if ("Money" == method)
                            return jAs(Float64, AllBinary.money(layer.shop, AllBinary.text(this, arg)))
                        end
                        if ("Scale::Value" == method) || ("Scale::this.gdUtil.Value" == method)
                            return jAs(Float64, layer.gdObject.scaleX)
                        end
                        if ("Value" == method) || ("this.gdUtil.Value" == method)
                            return jAs(Float64, AllBinary.get(this.state.panelControls, layer))
                        end
                        if ("DraggableSliderControl::this.gdUtil.Value" == method) || ("DraggableSliderControl::Value" == method)
                            return jAs(Float64, AllBinary.getOrDefault(this.state.sliderValues, layer, 0.0))
                        end
                        if (("PointX" == method) || ("PointY" == method)) && AllBinary.hasPhysics(this.state) && AllBinary.hasAnchor(AllBinary.physics(this.state), layer, AllBinary.path(GDInstructionOperands, AllBinary.unquote(GDInstructionOperands, arg)))
                            return jAs(Float64, AllBinary.anchorValue(AllBinary.physics(this.state), layer, AllBinary.path(GDInstructionOperands, AllBinary.unquote(GDInstructionOperands, arg)), ("PointX" == method)))
                        end
                        if ("PointX" == method) || ("PointY" == method)
                            horizontal = ("PointX" == method)
                            local point = AllBinary.path(GDInstructionOperands, AllBinary.unquote(GDInstructionOperands, arg))
                            if AllBinary.hasOffsetOrigin(this.state, layer.gdObject, point) && !AllBinary.usesLayerBounds(this.state.platforms, layer)
                                return jAs(Float64, AllBinary.spriteWorldPoint(this.state, layer.gdObject, point, horizontal))
                            end
                            local coordinate::Int32 = AllBinary.pointOffset(this.state, layer, point, (horizontal ? (0 % Int32) : (1 % Int32)), (horizontal ? this.pointOffsetX : this.pointOffsetY))
                            local scale::Float32 = (horizontal ? layer.gdObject.scaleX : layer.gdObject.scaleY)
                            local offset::Int32 = jMath_round(jMul(Base.abs(scale), coordinate))
                            local dimension::Int32 = (horizontal ? layer.gdObject.width : layer.gdObject.height)
                            return jAs(Float64, jAdd(((horizontal ? AllBinary.getXP(layer) : AllBinary.getYP(layer))), ((scale < 0.0f0 ? dimension - offset : offset))))
                        end
                        return AllBinary.expressionProperty(this, layer.gdObject, method)
                    end
                end
            end
            throw(jNewException("IllegalArgumentException", jstr("Unsupported numeric expression ") * jstr(expression)))
        end
        if AllBinary.containsKey(this.arguments, expression)
            return jAs(Float64, Base.parse(Float64, AllBinary.toString(AllBinary.get(this.arguments, expression))))
        end
        if AllBinary.containsKey(this.state.eventNumbers, expression)
            return jAs(Float64, AllBinary.get(this.state.eventNumbers, expression))
        end
        local arrayStart::Int32 = jIndexOf(expression, UInt16('['))
        local arrayEnd::Int32 = jIndexOf(expression, "].", arrayStart + (1 % Int32))
        if arrayStart > (0 % Int32) && arrayEnd > arrayStart && !AllBinary.isEmpty(this.state.structureStrings)
            local arrayName = AllBinary.path(GDInstructionOperands, jSubstring(expression, (0 % Int32), arrayStart))
            item = (jToInt32(AllBinary.number(this, jSubstring(expression, arrayStart + (1 % Int32), arrayEnd))) % Int32)
            local key = jstr(jstr(jstr(arrayName) * jstr(UInt16('['))) * jstr(item)) * jstr(jSubstring(expression, arrayEnd))
            if AllBinary.containsKey(this.state.structureStrings, key)
                local valueText = AllBinary.get(this.state.structureStrings, key)
                return jAs(Float64, (Base.isempty(valueText) ? (0 % Int32) : Base.parse(Float64, valueText)))
            end
        end
        dot = jAs(Int32, jIndexOf(expression, UInt16('.')))
        if dot > (0 % Int32) && !jStartsWith(expression, "this.")
            AllBinary.collect(this, jSubstring(expression, (0 % Int32), dot), this.other_pGDInstructionOperands)
            if !AllBinary.isEmpty(this.other_pGDInstructionOperands)
                local owner = AllBinary.sourceLayer(this, this.other_pGDInstructionOperands).gdObject
                local path = jSubstring(expression, dot + (1 % Int32))
                local bracket::Int32 = jIndexOf(path, UInt16('['))
                if bracket > (0 % Int32) && jEndsWith(path, "]")
                    local fieldName = jSubstring(path, (0 % Int32), bracket)
                    if !AllBinary.has(this.variables, owner, fieldName)
                        return 0.0
                    end
                    local array = AllBinary.get(this.variables, owner, fieldName)
                    index = (jToInt32(AllBinary.number(this, jSubstring(path, bracket + (1 % Int32), jLength(path) - (1 % Int32)))) % Int32)
                    if !AllBinary.isArray(getClass(array)) || index < (0 % Int32) || index >= AllBinary.getLength(Array, array)
                        return 0.0
                    end
                    return jAs(Float64, Base.parse(Float64, AllBinary.toString(AllBinary.get(Array, array, index))))
                end
                return AllBinary.numericVariable(this, owner, path)
            end
        end
        local bracketStart::Int32 = jIndexOf(expression, UInt16('['))
        if bracketStart > (0 % Int32) && jEndsWith(expression, "]")
            local container = jSubstring(expression, (0 % Int32), bracketStart)
            local parent = AllBinary.scope(this, container)
            local field = AllBinary.path(GDInstructionOperands, container)
            if !AllBinary.has(this.variables, parent, field)
                return 0.0
            end
            local values = AllBinary.get(this.variables, parent, field)
            if !AllBinary.isArray(getClass(values)) && jContains(jSubstring(expression, bracketStart), ".")
                return AllBinary.numericVariable(this, parent, AllBinary.structurePath(this, expression))
            end
            local nested::Int32 = jIndexOf(expression, "][", bracketStart + (1 % Int32))
            if nested > (0 % Int32) && Base.isa(values, AbstractVector)
                local row::Int32 = (jToInt32(AllBinary.number(this, jSubstring(expression, bracketStart + (1 % Int32), nested))) % Int32)
                local col::Int32 = (jToInt32(AllBinary.number(this, jSubstring(expression, nested + (2 % Int32), jLength(expression) - (1 % Int32)))) % Int32)
                local rows = (values)
                if row < (0 % Int32) || row >= jArrayLength(rows) || col < (0 % Int32) || col >= jArrayLength(rows[row + 1])
                    return 0.0
                end
                return jAs(Float64, Base.parse(Float64, rows[row + 1][col + 1]))
            end
            index = (jToInt32(AllBinary.number(this, jSubstring(expression, bracketStart + (1 % Int32), jLength(expression) - (1 % Int32)))) % Int32)
            if !AllBinary.isArray(getClass(values)) || index < (0 % Int32) || index >= AllBinary.getLength(Array, values)
                return 0.0
            end
            local entry = AllBinary.get(Array, values, index)
            if entry === nothing
                return 0.0
            end
            if Base.isa(entry, Number)
                return jAs(Float64, AllBinary.doubleValue(((entry))))
            end
            return jAs(Float64, Base.parse(Float64, AllBinary.toString(entry)))
        end
        return AllBinary.numericVariable(this, AllBinary.scope(this, expression), AllBinary.path(GDInstructionOperands, expression))
end

mutable struct PositionFilter <: JObject
    target::Any
    horizontal::Bool
    op::Any
    threshold::Any
    inverted::Bool
    PositionFilter() = new(nothing, false, nothing, nothing, false)
end


function initFieldsPositionFilter(this::PositionFilter)
        
        
        
        
        
    nothing
end
    

function initPositionFilter(this::PositionFilter, target, horizontal, op, threshold, inverted)
        initFieldsPositionFilter(this)
            this.target = target
            this.horizontal = horizontal
            this.op = op
            this.threshold = threshold
            this.inverted = inverted
        nothing
end

function newPositionFilter(target, horizontal, op, threshold, inverted)
    initializeJavaClass(PositionFilter)
    this = PositionFilter()
    initPositionFilter(this, target, horizontal, op, threshold, inverted)
    this
end

