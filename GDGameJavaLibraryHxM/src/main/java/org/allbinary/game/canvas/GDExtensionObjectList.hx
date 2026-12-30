// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.GDWorldImage;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.util.BasicArrayList;

// Creation bindings for an object-list parameter, including when the live list is empty. 
class GDExtensionObjectList {
    private final layout : Int;
    private final name : String;
    private final objects : GDObjectFactory;
    private final layers : GDGameLayerFactory;
    private final width : Int;
    private final height : Int;
    private final scale : Float;
    public final instances : BasicArrayList;
    private var sequence : Int;
    public function new(layout : Int, name : String, objects : GDObjectFactory, layers : GDGameLayerFactory, instances : BasicArrayList, width : Int, height : Int, scale : Float) {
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
    public function createGrid(state : GDInstructionState, rows : Int, columns : Int, x : Float, y : Float, rowSpacing : Float, columnSpacing : Float, batch : String, layer : String, depth : Int) : Void {
        final stepX : Float = this.width + columnSpacing;
        final stepY : Float = this.height + rowSpacing;
        var creation : Int = 0;
        for (row in 0...rows) {
            for (column in 0...columns) {
                final item : GDGameLayer = this.create(state, jre.lang.JavaMath.d2i((x + column * stepX)), jre.lang.JavaMath.d2i((y + row * stepY)), layer);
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
    public function fill(state : GDInstructionState, target : GDObject, rowSpacing : Float, columnSpacing : Float, layer : String, depth : Int) : Void {
        final stepX : Float = this.width + columnSpacing;
        final stepY : Float = this.height + rowSpacing;
        if (stepX <= 0.0 || stepY <= 0.0) {
            return;
        }
        final columns : Int = jre.lang.JavaMath.d2i(Math.ffloor(jre.lang.JavaNumber.toFloat(target.width) /stepX));
        final rows : Int = jre.lang.JavaMath.d2i(Math.ffloor(jre.lang.JavaNumber.toFloat(target.height) /stepY));
        for (row in 0...rows) {
            for (column in 0...columns) {
                final item : GDGameLayer = this.create(state, target.X() + jre.lang.JavaMath.d2i((column * stepX)), target.Y() + jre.lang.JavaMath.d2i((row * stepY)), layer);
                item.gdObject.zOrder = item.gdObject.placementDepthBase + depth;
                item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP());
                state.updateDepth(item);
            }
        }
    }

    // throws Exception
    public function create(state : GDInstructionState, x : Int, y : Int, layer : String) : GDGameLayer {
        return this.createSized(state, x, y, layer, this.width, this.height, GDObject.NO_SHARED_FRAME);
    }

    // throws Exception
    public function createSized(state : GDInstructionState, x : Int, y : Int, layer : String, width : Int, height : Int, frame : haxe.ds.Vector<GDWorldImage>) : GDGameLayer {
        final anyType : GDObject = this.objects.get(width, height, this.name);
        anyType.sharedFrame = frame;
        anyType.set("", x, y, state.creationDepth(layer));
        anyType.gdLayerName = layer;
        anyType.placementDepthBase = state.layerDepthOffset(layer);
        final instance : GDGameLayer = this.layers.create(this.layout, this.name + "_extension_" + this.sequence++, anyType, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
        instance.setAllBinaryGameLayerManager(state.layerManager);
        instance.updateGDObject(0);
        this.instances.add(instance);
        state.layerManager.insert(instance);
        return instance;
    }

}

