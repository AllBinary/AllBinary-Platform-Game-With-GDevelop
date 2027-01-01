# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.HashMap
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.json.me.JSONArray
# java-import org.json.me.JSONObject

# Local save slots for primitive scene variables and sprite placements. 
mutable struct GDSceneSave <: JObject
    settings_pGDSceneSave::Any
    saveFrame_pGDSceneSave::Int64
    loadFrame_pGDSceneSave::Int64
    lastSave_pGDSceneSave::Int64
    lastLoad_pGDSceneSave::Int64
    saved_pGDSceneSave::Bool
    loaded_pGDSceneSave::Bool
    GDSceneSave() = new(nothing, Int64(0), Int64(0), Int64(0), Int64(0), false, false)
end

const GDSceneSave_DEFAULTValue = Ref{Any}(nothing)
const GDSceneSave_DEFAULTSet = Ref(false)
function staticGet_DEFAULT(::Type{GDSceneSave})
    if !GDSceneSave_DEFAULTSet[]
        GDSceneSave_DEFAULTSet[] = true
        GDSceneSave_DEFAULTValue[] = "default"
    end
    GDSceneSave_DEFAULTValue[]
end
function staticSet_DEFAULT(::Type{GDSceneSave}, value)
    GDSceneSave_DEFAULTSet[] = true
    GDSceneSave_DEFAULTValue[] = value
end

function initFieldsGDSceneSave(this::GDSceneSave)
    this.settings_pGDSceneSave = AllBinary.newHashMap()
    this.saveFrame_pGDSceneSave = jNarrow(Int64, -(1 % Int32))
    this.loadFrame_pGDSceneSave = jNarrow(Int64, -(1 % Int32))
    this.lastSave_pGDSceneSave = jNarrow(Int64, -(1 % Int32))
    this.lastLoad_pGDSceneSave = jNarrow(Int64, -(1 % Int32))
    
    
    nothing
end

function initGDSceneSave(this::GDSceneSave)
    initFieldsGDSceneSave(this)
end

function newGDSceneSave()
    this = GDSceneSave()
    initGDSceneSave(this)
    this
end


function clear(this::GDSceneSave)
        this.saveFrame_pGDSceneSave = jNarrow(Int64, -(1 % Int32))
        this.loadFrame_pGDSceneSave = jNarrow(Int64, -(1 % Int32))
        this.lastSave_pGDSceneSave = jNarrow(Int64, -(1 % Int32))
        this.lastLoad_pGDSceneSave = jNarrow(Int64, -(1 % Int32))
        AllBinary.clear(this.settings_pGDSceneSave)
        nothing
end


function configure(this::GDSceneSave, name, standard, profiles)
        AllBinary.put(this.settings_pGDSceneSave, name, AllBinary.newProfiles(standard, profiles))
        nothing
end


function completed(this::GDSceneSave, save, success, frame)
        frame = jAs(Int64, frame)
        return (save ? this.saveFrame_pGDSceneSave == frame && this.saved_pGDSceneSave == success : this.loadFrame_pGDSceneSave == frame && this.loaded_pGDSceneSave == success)
end


function elapsed(this::GDSceneSave, save, now)
        now = jAs(Int64, now)
        local then::Int64 = (save ? this.lastSave_pGDSceneSave : this.lastLoad_pGDSceneSave)
        return (then < Int64(0) ? Float64(-(1 % Int32)) : Float64((now - then)) * 0.001)
end


function allowed(this::GDSceneSave, variable, profile)
        if AllBinary.containsKey(this.settings_pGDSceneSave, variable)
            return AllBinary.allows(AllBinary.get(this.settings_pGDSceneSave, variable), profile)
        end
        return Base.isempty(profile) || AllBinary.equals(staticGet_DEFAULT(GDSceneSave), profile)
end


function variables(this::GDSceneSave, vars::jOverloadType(:GDInstructionVariables), scope, names::jOverloadType(:ArrayList), profile, data::jOverloadType(:JSONObject), save)
        for name in jIterable(names)
            if !AllBinary.allowed(this, name, profile)
                continue
            end
            if save
                local value = AllBinary.get(vars, scope, name)
                if Base.isa(value, Number) || Base.isa(value, String) || Base.isa(value, Bool)
                    AllBinary.put(data, name, value)
                end
            elseif AllBinary.has(data, name)
                AllBinary.set(vars, scope, name, AllBinary.get(data, name))
            end
        end
        nothing
end


function capture(::Type{GDSceneSave}, factory::jOverloadType(:GDExtensionObjectList))
        local records = AllBinary.newJSONArray()
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(factory.instances)
            local layer = (AllBinary.get(factory.instances, i))
            if AllBinary.isDestroyed(layer)
                @goto jNext4
            end
            local anyType = layer.gdObject
            local row = AllBinary.newJSONObject()
            AllBinary.put(row, "x", AllBinary.X(anyType))
            AllBinary.put(row, "y", AllBinary.Y(anyType))
            AllBinary.put(row, "angle", jNarrow(Int32, AllBinary.Angle(anyType)))
            AllBinary.put(row, "animation", anyType.animation)
            AllBinary.put(row, "z", anyType.zOrder)
            AllBinary.put(row, "layer", anyType.gdLayerName)
            AllBinary.put(row, "visible", AllBinary.isVisible(layer))
            AllBinary.put(records, row)
                @label jNext4
                i += Int32(1)
            end
        end
        return records
end


function restore(::Type{GDSceneSave}, state::jOverloadType(:GDInstructionState), factory::jOverloadType(:GDExtensionObjectList), records::jOverloadType(:JSONArray))
        let
            local i::Int32 = AllBinary.size(factory.instances) - (1 % Int32)
            while i >= AllBinary.length(records)
            AllBinary.setDestroyed(((AllBinary.get(factory.instances, i))), true)
                i -= Int32(1)
            end
        end
        let
            i = (0 % Int32)
            while i < AllBinary.length(records)
            local row = AllBinary.getJSONObject(records, i)
            local x::Int32 = AllBinary.getInt(row, "x")
            local y::Int32 = AllBinary.getInt(row, "y")
            local layerName = AllBinary.getString(row, "layer")
            local layer = (i < AllBinary.size(factory.instances) ? (AllBinary.get(factory.instances, i)) : AllBinary.create(factory, state, x, y, layerName))
            local anyType = layer.gdObject
            anyType.gdLayerName = layerName
            anyType.zOrder = AllBinary.getInt(row, "z")
            AllBinary.setPosition(layer, x, y, anyType.zOrder)
            AllBinary.updateGDObject(layer, (0 % Int32))
            if AllBinary.setAnimationByIndex(anyType, AllBinary.getInt(row, "animation"))
                AllBinary.resetAnimation(layer)
            end
            AllBinary.setAngle(anyType, jNarrow(Int16, AllBinary.getInt(row, "angle")), layer)
            if AllBinary.hasPhysics(state)
                AllBinary.restorePlacement(AllBinary.physics(state), layer)
            end
            AllBinary.setVisible(layer, AllBinary.getBoolean(row, "visible"))
                i += Int32(1)
            end
        end
        nothing
end


function run(this::GDSceneSave, state::jOverloadType(:GDInstructionState), scene::jOverloadType(:GDSceneGlobals), globals::jOverloadType(:GDGlobals), definition::jOverloadType(:Definition), slot, profile, save, client::jOverloadType(:AbeClientInformationInterface))
        local name = jstr("GDState_") * jstr(jReplace(jReplace(slot, UInt16('/'), UInt16('_')), UInt16('\\'), UInt16('_')))
        try
            local data = nothing
            if save
                data = AllBinary.newJSONObject()
                AllBinary.put(data, "globals", AllBinary.newJSONObject())
                AllBinary.put(data, "scene", AllBinary.newJSONObject())
                AllBinary.put(data, "sprites", AllBinary.newJSONObject())
            else
                data = AllBinary.getJSONObject(AllBinary.getJSONObject(AllBinary.load(state, name, client, false), "snapshot"), "value")
            end
            AllBinary.variables(this, state.variables, globals, definition.globals_pDefinition, profile, AllBinary.getJSONObject(data, "globals"), save)
            AllBinary.variables(this, state.variables, scene, definition.locals_pDefinition, profile, AllBinary.getJSONObject(data, "scene"), save)
            local sprites = AllBinary.getJSONObject(data, "sprites")
            for type_ in jIterable(AllBinary.keySet(definition.types_pDefinition))
                if !AllBinary.allows(AllBinary.get(definition.profiles_pDefinition, type_), profile)
                    continue
                end
                local factory = AllBinary.get(definition.types_pDefinition, type_)
                if save
                    AllBinary.put(sprites, type_, AllBinary.capture(GDSceneSave, factory))
                elseif AllBinary.has(sprites, type_)
                    AllBinary.restore(GDSceneSave, state, factory, AllBinary.getJSONArray(sprites, type_))
                end
            end
            if save
                AllBinary.storeValue(state, name, AllBinary.newJSONObject(), "snapshot", data, client)
                this.lastSave_pGDSceneSave = AllBinary.sceneTime(state)
                this.saved_pGDSceneSave = true
            else
                this.lastLoad_pGDSceneSave = AllBinary.sceneTime(state)
                this.loaded_pGDSceneSave = true
            end
        catch jError
            if save
                this.saved_pGDSceneSave = false
            else
                this.loaded_pGDSceneSave = false
            end
        end
        if save
            this.saveFrame_pGDSceneSave = AllBinary.frameIndex(state)
        else
            this.loadFrame_pGDSceneSave = AllBinary.frameIndex(state)
        end
        return (save ? this.saved_pGDSceneSave : this.loaded_pGDSceneSave)
end

mutable struct Profiles <: JObject
    standard_pProfiles::Bool
    names_pProfiles::Any
    Profiles() = new(false, nothing)
end


function initFieldsProfiles(this::Profiles)
        
        
    nothing
end
    

function initProfiles(this::Profiles, standard, names)
        initFieldsProfiles(this)
            this.standard_pProfiles = standard
            this.names_pProfiles = jSplit(names, ",")
        nothing
end

function newProfiles(standard, names)
    initializeJavaClass(Profiles)
    this = Profiles()
    initProfiles(this, standard, names)
    this
end
    

function allows(this::Profiles, profile)
            for candidate in jIterable(jSplit(profile, ","))
                local value = jTrim(candidate)
                if (Base.isempty(value) || AllBinary.equals(staticGet_DEFAULT(GDSceneSave), value)) && this.standard_pProfiles
                    return true
                end
                if Base.isempty(value)
                    continue
                end
                for name in jIterable(this.names_pProfiles)
                    if (value == jTrim(name))
                        return true
                    end
                end
            end
            return false
end

mutable struct Definition <: JObject
    profiles_pDefinition::Any
    types_pDefinition::Any
    globals_pDefinition::Any
    locals_pDefinition::Any
    Definition() = new(nothing, nothing, nothing, nothing)
end


function initFieldsDefinition(this::Definition)
        this.profiles_pDefinition = AllBinary.newHashMap()
        this.types_pDefinition = AllBinary.newHashMap()
        this.globals_pDefinition = AllBinary.newArrayList()
        this.locals_pDefinition = AllBinary.newArrayList()
    nothing
end

function initDefinition(this::Definition)
    initFieldsDefinition(this)
end

function newDefinition()
    this = Definition()
    initDefinition(this)
    this
end
    

function variable(this::Definition, name, global_)
            if global_
                AllBinary.add(this.globals_pDefinition, name)
            else
                AllBinary.add(this.locals_pDefinition, name)
            end
        nothing
end
    

function anyType(this::Definition, name, factory::jOverloadType(:GDExtensionObjectList), standard, profiles)
            AllBinary.put(this.profiles_pDefinition, name, AllBinary.newProfiles(standard, profiles))
            AllBinary.put(this.types_pDefinition, name, factory)
        nothing
end

