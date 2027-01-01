# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDGameLayerFactory
# java-import org.allbinary.game.layer.GDWorldImage
# java-import org.allbinary.game.layer.special.GDConditionWithGroupActions
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.game.layout.GDObjectFactory
# java-import org.allbinary.util.BasicArrayList

# Creation bindings for an object-list parameter, including when the live list is empty. 
mutable struct GDExtensionObjectList <: JObject
    layout_pGDExtensionObjectList::Int32
    name_pGDExtensionObjectList::Any
    objects_pGDExtensionObjectList::Any
    layers_pGDExtensionObjectList::Any
    width_pGDExtensionObjectList::Int32
    height_pGDExtensionObjectList::Int32
    scale_pGDExtensionObjectList::Float32
    instances::Any
    sequence_pGDExtensionObjectList::Int32
    GDExtensionObjectList() = new(Int32(0), nothing, nothing, nothing, Int32(0), Int32(0), 0.0f0, nothing, Int32(0))
end


function initFieldsGDExtensionObjectList(this::GDExtensionObjectList)
    
    
    
    
    
    
    
    
    
    nothing
end


function initGDExtensionObjectList(this::GDExtensionObjectList, layout, name, objects::jOverloadType(:GDObjectFactory), layers::jOverloadType(:GDGameLayerFactory), instances::jOverloadType(:BasicArrayList), width, height, scale)
        scale = jAs(Float32, scale)
        initFieldsGDExtensionObjectList(this)
        this.layout_pGDExtensionObjectList = layout
        this.name_pGDExtensionObjectList = name
        this.objects_pGDExtensionObjectList = objects
        this.layers_pGDExtensionObjectList = layers
        this.instances = instances
        this.width_pGDExtensionObjectList = width
        this.height_pGDExtensionObjectList = height
        this.scale_pGDExtensionObjectList = scale
        this.sequence_pGDExtensionObjectList = AllBinary.size(instances)
        nothing
end

function newGDExtensionObjectList(layout, name, objects::jOverloadType(:GDObjectFactory), layers::jOverloadType(:GDGameLayerFactory), instances::jOverloadType(:BasicArrayList), width, height, scale)
    initializeJavaClass(GDExtensionObjectList)
    this = GDExtensionObjectList()
    initGDExtensionObjectList(this, layout, name, objects, layers, instances, width, height, scale)
    this
end


function createGrid(this::GDExtensionObjectList, state::jOverloadType(:GDInstructionState), rows, columns, x, y, rowSpacing, columnSpacing, batch, layer, depth)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        rowSpacing = jAs(Float64, rowSpacing)
        columnSpacing = jAs(Float64, columnSpacing)
        depth = jAs(Int32, depth)
        local stepX::Float64 = Float64(this.width_pGDExtensionObjectList) + columnSpacing
        local stepY::Float64 = Float64(this.height_pGDExtensionObjectList) + rowSpacing
        local creation::Int32 = (0 % Int32)
        let
            local row::Int32 = (0 % Int32)
            while row < rows
            let
                local column::Int32 = (0 % Int32)
                while column < columns
                local item = AllBinary.create(this, state, (jToInt32((x + Float64(column) * stepX)) % Int32), (jToInt32((y + Float64(row) * stepY)) % Int32), layer)
                AllBinary.set(state.variables, item.gdObject, "RowID", row + (1 % Int32))
                AllBinary.set(state.variables, item.gdObject, "ColumnID", column + (1 % Int32))
                AllBinary.set(state.variables, item.gdObject, "CreationID", (creation += Int32(1)))
                AllBinary.set(state.variables, item.gdObject, "BatchID", batch)
                if depth != (0 % Int32)
                    item.gdObject.zOrder = jAdd(item.gdObject.placementDepthBase, depth)
                    AllBinary.moveDXYZ(item, (0 % Int32), (0 % Int32), jSub(item.gdObject.zOrder, AllBinary.getZP(item)))
                    AllBinary.updateDepth(state, item)
                end
                    column += Int32(1)
                end
            end
                row += Int32(1)
            end
        end
        nothing
end


function fill(this::GDExtensionObjectList, state::jOverloadType(:GDInstructionState), target::jOverloadType(:GDObject), rowSpacing, columnSpacing, layer, depth)
        rowSpacing = jAs(Float64, rowSpacing)
        columnSpacing = jAs(Float64, columnSpacing)
        depth = jAs(Int32, depth)
        local stepX::Float64 = Float64(this.width_pGDExtensionObjectList) + columnSpacing
        local stepY::Float64 = Float64(this.height_pGDExtensionObjectList) + rowSpacing
        if stepX <= 0.0 || stepY <= 0.0
            return
        end
        local columns::Int32 = (jToInt32(jMath_floor(jDivide(target.width, stepX))) % Int32)
        local rows::Int32 = (jToInt32(jMath_floor(jDivide(target.height, stepY))) % Int32)
        let
            local row::Int32 = (0 % Int32)
            while row < rows
            let
                local column::Int32 = (0 % Int32)
                while column < columns
                local item = AllBinary.create(this, state, jAdd(AllBinary.X(target), (jToInt32((Float64(column) * stepX)) % Int32)), jAdd(AllBinary.Y(target), (jToInt32((Float64(row) * stepY)) % Int32)), layer)
                item.gdObject.zOrder = jAdd(item.gdObject.placementDepthBase, depth)
                AllBinary.moveDXYZ(item, (0 % Int32), (0 % Int32), jSub(item.gdObject.zOrder, AllBinary.getZP(item)))
                AllBinary.updateDepth(state, item)
                    column += Int32(1)
                end
            end
                row += Int32(1)
            end
        end
        nothing
end


function create(this::GDExtensionObjectList, state::jOverloadType(:GDInstructionState), x, y, layer)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        return AllBinary.createSized(this, state, x, y, layer, this.width_pGDExtensionObjectList, this.height_pGDExtensionObjectList, staticGet_NO_SHARED_FRAME(GDObject))
end


function createSized(this::GDExtensionObjectList, state::jOverloadType(:GDInstructionState), x, y, layer, width, height, frame)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        local anyType = AllBinary.get(this.objects_pGDExtensionObjectList, width, height, this.name_pGDExtensionObjectList)
        anyType.sharedFrame = frame
        AllBinary.set(anyType, "", x, y, AllBinary.creationDepth(state, layer))
        anyType.gdLayerName = layer
        anyType.placementDepthBase = AllBinary.layerDepthOffset(state, layer)
        local instance = AllBinary.create(this.layers_pGDExtensionObjectList, this.layout_pGDExtensionObjectList, jstr(jstr(this.name_pGDExtensionObjectList) * jstr("_extension_")) * jstr((let old = this.sequence_pGDExtensionObjectList; this.sequence_pGDExtensionObjectList += Int32(1); old end)), anyType, this.scale_pGDExtensionObjectList, this.scale_pGDExtensionObjectList, staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(GDConditionWithGroupActions))
        AllBinary.setAllBinaryGameLayerManager(instance, state.layerManager)
        AllBinary.updateGDObject(instance, (0 % Int32))
        AllBinary.add(this.instances, instance)
        AllBinary.insert(state.layerManager, instance)
        return instance
end

