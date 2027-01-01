// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Creation bindings for an object-list parameter, including when the live list is empty. 
class GDExtensionObjectList : JObjectBase
{
    int layout_GDExtensionObjectList;
    string name_GDExtensionObjectList;
    GDObjectFactory@ objects_GDExtensionObjectList;
    GDGameLayerFactory@ layers_GDExtensionObjectList;
    int width_GDExtensionObjectList;
    int height_GDExtensionObjectList;
    float scale_GDExtensionObjectList;
    BasicArrayList@ instances;
    int sequence_GDExtensionObjectList;
    

    GDExtensionObjectList@ jinit_GDExtensionObjectList(int layout, string name, GDObjectFactory@ objects, GDGameLayerFactory@ layers, BasicArrayList@ instances, int width, int height, float scale)
    {
        this.layout_GDExtensionObjectList = layout;
        this.name_GDExtensionObjectList = name;
        @this.objects_GDExtensionObjectList = objects;
        @this.layers_GDExtensionObjectList = layers;
        @this.instances = instances;
        this.width_GDExtensionObjectList = width;
        this.height_GDExtensionObjectList = height;
        this.scale_GDExtensionObjectList = scale;
        this.sequence_GDExtensionObjectList = instances.size();
        return this;
    }
    

    void createGrid(GDInstructionState@ state, int rows, int columns, double x, double y, double rowSpacing, double columnSpacing, string batch, string layer, int depth)
    {
        double stepX = double(this.width_GDExtensionObjectList) + columnSpacing;
        double stepY = double(this.height_GDExtensionObjectList) + rowSpacing;
        int creation = 0;
        for (int row = 0; row < rows; row++) {
            for (int column = 0; column < columns; column++) {
                GDGameLayer@ item = this.create(state, int(jdoubleToInt((x + double(column) * stepX))), int(jdoubleToInt((y + double(row) * stepY))), layer);
                state.variables.set(item.gdObject, "RowID", Integer::valueOf(row + 1));
                state.variables.set(item.gdObject, "ColumnID", Integer::valueOf(column + 1));
                state.variables.set(item.gdObject, "CreationID", Integer::valueOf(++creation));
                state.variables.set(item.gdObject, "BatchID", jbox(batch));
                if (depth != 0) {
                    item.gdObject.zOrder = item.gdObject.placementDepthBase + depth;
                    item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP());
                    state.updateDepth(item);
                }
            }
        }
    }
    

    void fill(GDInstructionState@ state, GDObject@ target, double rowSpacing, double columnSpacing, string layer, int depth)
    {
        double stepX = double(this.width_GDExtensionObjectList) + columnSpacing;
        double stepY = double(this.height_GDExtensionObjectList) + rowSpacing;
        if (stepX <= 0.0 || stepY <= 0.0) {
            return;
        }
        int columns = int(jdoubleToInt(Math::floor((stepX == 0 ? jdiv(stepX, double(target.width)) : double(target.width) / stepX))));
        int rows = int(jdoubleToInt(Math::floor((stepY == 0 ? jdiv(stepY, double(target.height)) : double(target.height) / stepY))));
        for (int row = 0; row < rows; row++) {
            for (int column = 0; column < columns; column++) {
                GDGameLayer@ item = this.create(state, target.X() + int(jdoubleToInt((double(column) * stepX))), target.Y() + int(jdoubleToInt((double(row) * stepY))), layer);
                item.gdObject.zOrder = item.gdObject.placementDepthBase + depth;
                item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP());
                state.updateDepth(item);
            }
        }
    }
    

    GDGameLayer@ create(GDInstructionState@ state, int x, int y, string layer)
    {
        return this.createSized(state, x, y, layer, this.width_GDExtensionObjectList, this.height_GDExtensionObjectList, GDObject::NO_SHARED_FRAME);
    }
    

    GDGameLayer@ createSized(GDInstructionState@ state, int x, int y, string layer, int width, int height, GDWorldImage@[]@ frame)
    {
        GDObject@ anyType = this.objects_GDExtensionObjectList.get(width, height, this.name_GDExtensionObjectList);
        @anyType.sharedFrame = frame;
        anyType.set("", x, y, state.creationDepth(layer));
        anyType.gdLayerName = layer;
        anyType.placementDepthBase = state.layerDepthOffset(layer);
        GDGameLayer@ instance = this.layers_GDExtensionObjectList.create(this.layout_GDExtensionObjectList, this.name_GDExtensionObjectList + "_extension_" + jstr(this.sequence_GDExtensionObjectList++), anyType, this.scale_GDExtensionObjectList, this.scale_GDExtensionObjectList, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
        instance.setAllBinaryGameLayerManager(state.layerManager);
        instance.updateGDObject(0);
        this.instances.add(instance);
        state.layerManager.insert(instance);
        return instance;
    }
}

