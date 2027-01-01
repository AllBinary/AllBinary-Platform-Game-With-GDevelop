// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDExtensionObjectList;

import jall;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDGameLayerFactory;
static import org_allbinary_game_layer_GDWorldImage;
static import org_allbinary_game_layer_special_GDConditionWithGroupActions;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_layout_GDObjectFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_canvas_GDInstructionState;

//Creation bindings for an object-list parameter, including when the live list is empty.
final class GDExtensionObjectList : JObjectBase
{
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDGameLayerFactory = org_allbinary_game_layer_GDGameLayerFactory.GDGameLayerFactory;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    alias GDConditionWithGroupActions = org_allbinary_game_layer_special_GDConditionWithGroupActions.GDConditionWithGroupActions;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDObjectFactory = org_allbinary_game_layout_GDObjectFactory.GDObjectFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private int layout; alias layout_jfield = layout;
    private string name; alias name_jfield = name;
    private GDObjectFactory objects; alias objects_jfield = objects;
    private GDGameLayerFactory layers; alias layers_jfield = layers;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    private float scale = 0; alias scale_jfield = scale;
    BasicArrayList instances; alias instances_jfield = instances;
    private int sequence; alias sequence_jfield = sequence;
    

    this(int layout, string name, GDObjectFactory objects, GDGameLayerFactory layers, BasicArrayList instances, int width, int height, float scale)
    {
        this.layout = layout;
        this.name = name;
        this.objects = objects;
        this.layers = layers;
        this.instances = instances;
        this.width_jfield = width;
        this.height_jfield = height;
        this.scale = scale;
        this.sequence = instances.size();
    }
    

    void createGrid(GDInstructionState state, int rows, int columns, double x, double y, double rowSpacing, double columnSpacing, string batch, string layer, int depth)
    {
        double stepX = cast(double) (this.width_jfield) + columnSpacing;
        double stepY = cast(double) (this.height_jfield) + rowSpacing;
        int creation = 0;
        for (int row = 0; row < rows; row++) {
            for (int column = 0; column < columns; column++) {
                GDGameLayer item = this.create(state, jdoubleToInt((x + cast(double) (column) * stepX)), jdoubleToInt((y + cast(double) (row) * stepY)), layer);
                state.variables.set(item.gdObject, "RowID", Integer.valueOf(row + 1));
                state.variables.set(item.gdObject, "ColumnID", Integer.valueOf(column + 1));
                state.variables.set(item.gdObject, "CreationID", Integer.valueOf(++creation));
                state.variables.set(item.gdObject, "BatchID", jbox(batch));
                if (depth != 0) {
                    item.gdObject.zOrder = item.gdObject.placementDepthBase + depth;
                    item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP());
                    state.updateDepth(item);
                }
            }
        }
    }
    

    void fill(GDInstructionState state, GDObject target, double rowSpacing, double columnSpacing, string layer, int depth)
    {
        double stepX = cast(double) (this.width_jfield) + columnSpacing;
        double stepY = cast(double) (this.height_jfield) + rowSpacing;
        if (stepX <= 0.0 || stepY <= 0.0) {
            return;
        }
        int columns = jdoubleToInt(Math.floor(cast(double) (target.width_jfield) / stepX));
        int rows = jdoubleToInt(Math.floor(cast(double) (target.height_jfield) / stepY));
        for (int row = 0; row < rows; row++) {
            for (int column = 0; column < columns; column++) {
                GDGameLayer item = this.create(state, target.X() + jdoubleToInt((cast(double) (column) * stepX)), target.Y() + jdoubleToInt((cast(double) (row) * stepY)), layer);
                item.gdObject.zOrder = item.gdObject.placementDepthBase + depth;
                item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP());
                state.updateDepth(item);
            }
        }
    }
    

    GDGameLayer create(GDInstructionState state, int x, int y, string layer)
    {
        return this.createSized(state, x, y, layer, this.width_jfield, this.height_jfield, GDObject.NO_SHARED_FRAME);
    }
    

    GDGameLayer createSized(GDInstructionState state, int x, int y, string layer, int width, int height, GDWorldImage[] frame)
    {
        GDObject anyType = jcast!(GDObject)(this.objects.get(width, height, this.name));
        anyType.sharedFrame = frame;
        anyType.set("", x, y, state.creationDepth(layer));
        anyType.gdLayerName = layer;
        anyType.placementDepthBase = state.layerDepthOffset(layer);
        GDGameLayer instance = this.layers.create(this.layout, jstr(this.name) ~ "_extension_" ~ jstr(this.sequence++), anyType, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
        instance.setAllBinaryGameLayerManager(state.layerManager);
        instance.updateGDObject(0);
        this.instances.add(instance);
        state.layerManager.insert(instance);
        return instance;
    }
}

