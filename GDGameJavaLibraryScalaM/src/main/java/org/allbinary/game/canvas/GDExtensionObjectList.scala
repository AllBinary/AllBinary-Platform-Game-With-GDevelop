/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.GDGameLayerFactory
import _root_.org.allbinary.game.layer.GDWorldImage
import _root_.org.allbinary.game.layer.special.GDConditionWithGroupActions
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.game.layout.GDObjectFactory
import _root_.org.allbinary.util.BasicArrayList

/** Creation bindings for an object-list parameter, including when the live list is empty. */
final class GDExtensionObjectList(param_layout : Int, param_name : String, param_objects : GDObjectFactory, param_layers : GDGameLayerFactory, param_instances : BasicArrayList, param_width : Int, param_height : Int, param_scale : Float) {

    private var layout : Int = scala.compiletime.uninitialized

    private var name : String = scala.compiletime.uninitialized

    private var objects : GDObjectFactory = scala.compiletime.uninitialized

    private var layers : GDGameLayerFactory = scala.compiletime.uninitialized

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private var scale : Float = scala.compiletime.uninitialized

    var instances : BasicArrayList = scala.compiletime.uninitialized

    private var sequence : Int = scala.compiletime.uninitialized

    //Constructor
    {
        val layout : Int = param_layout
        val name : String = param_name
        val objects : GDObjectFactory = param_objects
        val layers : GDGameLayerFactory = param_layers
        val instances : BasicArrayList = param_instances
        val width : Int = param_width
        val height : Int = param_height
        val scale : Float = param_scale
        this.layout = layout
        this.name = name
        this.objects = objects
        this.layers = layers
        this.instances = instances
        this.width = width
        this.height = height
        this.scale = scale
        this.sequence = instances.size()
    }

    /** Use the factory dimensions directly. A newly generated board has no instances to measure. */
    def createGrid(state : GDInstructionState, rows : Int, columns : Int, x : Double, y : Double, rowSpacing : Double, columnSpacing : Double, batch : String, layer : String, depth : Int) : Unit = {
        val stepX : Double = this.width + columnSpacing
        val stepY : Double = this.height + rowSpacing
        var creation : Int = 0

        {
            var row : Int = 0
            while (row < rows) {

                {
                    var column : Int = 0
                    while (column < columns) {
                        val item : GDGameLayer = this.create(state, (x + (column * stepX)).toInt, (y + (row * stepY)).toInt, layer)
                        state.variables.set(item.gdObject, "RowID", Integer.valueOf(row + 1))
                        state.variables.set(item.gdObject, "ColumnID", Integer.valueOf(column + 1))
                        state.variables.set(item.gdObject, "CreationID", Integer.valueOf({ creation += 1; creation }))
                        state.variables.set(item.gdObject, "BatchID", batch)
                        if (depth != 0) {
                            item.gdObject.zOrder = item.gdObject.placementDepthBase + depth
                            item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP())
                            state.updateDepth(item)
                        }
                        column += 1
                    }
                }
                row += 1
            }
        }
    }

    def fill(state : GDInstructionState, target : GDObject, rowSpacing : Double, columnSpacing : Double, layer : String, depth : Int) : Unit = {
        val stepX : Double = this.width + columnSpacing
        val stepY : Double = this.height + rowSpacing
        if ((stepX <= 0) || (stepY <= 0)) {
            return
        }
        val columns : Int = Math.floor(target.width / stepX).toInt
        val rows : Int = Math.floor(target.height / stepY).toInt

        {
            var row : Int = 0
            while (row < rows) {

                {
                    var column : Int = 0
                    while (column < columns) {
                        val item : GDGameLayer = this.create(state, target.X() + (column * stepX).toInt, target.Y() + (row * stepY).toInt, layer)
                        item.gdObject.zOrder = item.gdObject.placementDepthBase + depth
                        item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP())
                        state.updateDepth(item)
                        column += 1
                    }
                }
                row += 1
            }
        }
    }

    def create(state : GDInstructionState, x : Int, y : Int, layer : String) : GDGameLayer = {
        return this.createSized(state, x, y, layer, this.width, this.height, GDObject.NO_SHARED_FRAME)
    }

    def createSized(state : GDInstructionState, x : Int, y : Int, layer : String, width : Int, height : Int, frame : Array[GDWorldImage]) : GDGameLayer = {
        val anyType : GDObject = this.objects.get(width, height, this.name)
        anyType.sharedFrame = frame
        anyType.set("", x, y, state.creationDepth(layer))
        anyType.gdLayerName = layer
        anyType.placementDepthBase = state.layerDepthOffset(layer)
        val instance : GDGameLayer = this.layers.create(this.layout, (this.name + "_extension_") + { val value_N88553 = this.sequence; this.sequence += 1; value_N88553 }, anyType, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
        instance.setAllBinaryGameLayerManager(state.layerManager)
        instance.updateGDObject(0)
        this.instances.add(instance)
        state.layerManager.insert(instance)
        return instance
    }

}

object GDExtensionObjectList {
}


