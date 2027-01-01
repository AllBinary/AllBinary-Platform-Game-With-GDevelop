// Generated Code Do Not Modify

using System;
using System.Linq;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDGameLayerFactory = org.allbinary.game.layer.GDGameLayerFactory;
using GDWorldImage = org.allbinary.game.layer.GDWorldImage;
using GDConditionWithGroupActions = org.allbinary.game.layer.special.GDConditionWithGroupActions;
using GDObject = org.allbinary.game.layout.GDObject;
using GDObjectFactory = org.allbinary.game.layout.GDObjectFactory;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.canvas;

// Creation bindings for an object-list parameter, including when the live list is empty. 
public class GDExtensionObjectList
{
    private readonly int layout;
    private readonly string name;
    private readonly GDObjectFactory objects;
    private readonly GDGameLayerFactory layers;
    private readonly int width;
    private readonly int height;
    private readonly float scale;
    public readonly BasicArrayList instances;
    private int sequence;
    public GDExtensionObjectList(int layout, string name, GDObjectFactory objects, GDGameLayerFactory layers, BasicArrayList instances, int width, int height, float scale)
    {
        this.layout = layout;
        this.name = name;
        this.objects = objects;
        this.layers = layers;
        this.instances = instances;
        this.width = width;
        this.height = height;
        this.scale = scale;
        this.sequence = instances.size();
    }

    // throws Exception
    public virtual void createGrid(GDInstructionState state, int rows, int columns, double x, double y, double rowSpacing, double columnSpacing, string batch, string layer, int depth)
    {
        double stepX = ((double) this.width) + columnSpacing;
        double stepY = ((double) this.height) + rowSpacing;
        int creation = 0;
        for (int row = 0; row < rows; row++) {
            for (int column = 0; column < columns; column++) {
                GDGameLayer item = this.create(state, ((int) (x + ((double) column) * stepX)), ((int) (y + ((double) row) * stepY)), layer);
                state.variables.set(item.gdObject, "RowID", row + 1);
                state.variables.set(item.gdObject, "ColumnID", column + 1);
                state.variables.set(item.gdObject, "CreationID", ++creation);
                state.variables.set(item.gdObject, "BatchID", batch);
                if (depth != 0) {
                    item.gdObject.zOrder = item.gdObject.placementDepthBase + depth;
                    item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP());
                    state.updateDepth(item);
                }
            }
        }
    }

    // throws Exception
    public virtual void fill(GDInstructionState state, GDObject target, double rowSpacing, double columnSpacing, string layer, int depth)
    {
        double stepX = ((double) this.width) + columnSpacing;
        double stepY = ((double) this.height) + rowSpacing;
        if (stepX <= 0.0 || stepY <= 0.0) {
            return;
        }
        int columns = ((int) Math.Floor(target.width / stepX));
        int rows = ((int) Math.Floor(target.height / stepY));
        for (int row = 0; row < rows; row++) {
            for (int column = 0; column < columns; column++) {
                GDGameLayer item = this.create(state, target.X() + ((int) (((double) column) * stepX)), target.Y() + ((int) (((double) row) * stepY)), layer);
                item.gdObject.zOrder = item.gdObject.placementDepthBase + depth;
                item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP());
                state.updateDepth(item);
            }
        }
    }

    // throws Exception
    public virtual GDGameLayer create(GDInstructionState state, int x, int y, string layer)
    {
        return this.createSized(state, x, y, layer, this.width, this.height, GDObject.NO_SHARED_FRAME);
    }

    // throws Exception
    public virtual GDGameLayer createSized(GDInstructionState state, int x, int y, string layer, int width, int height, GDWorldImage[] frame)
    {
        GDObject anyType = this.objects.get(width, height, this.name);
        anyType.sharedFrame = frame;
        anyType.set("", x, y, state.creationDepth(layer));
        anyType.gdLayerName = layer;
        anyType.placementDepthBase = state.layerDepthOffset(layer);
        GDGameLayer instance = this.layers.create(this.layout, JavaText.of(this.name) + "_extension_" + this.sequence++, anyType, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
        instance.setAllBinaryGameLayerManager(state.layerManager);
        instance.updateGDObject(0);
        this.instances.add(instance);
        state.layerManager.insert(instance);
        return instance;
    }

}

