
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.game.layer.AllBinaryGameLayerManager
import org.allbinary.layer.AllBinaryLayer
import org.allbinary.util.BasicArrayList
import org.allbinary.game.layer.special.GDConditionWithGroupActions
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layer.GDGameLayerFactory
import org.allbinary.game.layout.GDObject
import org.allbinary.game.layout.GDObjectFactory
import org.allbinary.game.layer.GDWorldImage

open class GDExtensionObjectList : java.lang.Object {
    private var layout: Int = 0

    private var name: String? = null

    private var objects: GDObjectFactory? = null

    private var layers: GDGameLayerFactory? = null

    private var width: Int = 0

    private var height: Int = 0

    private var scale: Float = 0.0f

    @JvmField var instances: BasicArrayList? = null

    private var sequence: Int = 0

    constructor(layout: Int, name: String?, objects: GDObjectFactory?, layers: GDGameLayerFactory?, instances: BasicArrayList?, width: Int, height: Int, scale: Float) : super() {
        this.layout = layout
        this.name = name
        this.objects = objects
        this.layers = layers
        this.instances = instances
        this.width = width
        this.height = height
        this.scale = scale
        this.sequence = instances!!.size()
    }

    open fun createGrid(state: GDInstructionState?, rows: Int, columns: Int, x: Double, y: Double, rowSpacing: Double, columnSpacing: Double, batch: String?, layer: String?, depth: Int) {
        val stepX: Double = this.width.toDouble() + columnSpacing
        val stepY: Double = this.height.toDouble() + rowSpacing
        var creation: Int = 0
        var row: Int = 0
        while (row < rows) {
            var column: Int = 0
            while (column < columns) {
                val item: GDGameLayer? = this.create(state, (x + column.toDouble() * stepX).toInt(), (y + row.toDouble() * stepY).toInt(), layer)
                state!!.variables.set(item!!.gdObject, "RowID", row + 1)
                state!!.variables.set(item!!.gdObject, "ColumnID", column + 1)
                state!!.variables.set(item!!.gdObject, "CreationID", ++creation)
                state!!.variables.set(item!!.gdObject, "BatchID", batch)
                if (depth != 0) {
                    item!!.gdObject.zOrder = item!!.gdObject.placementDepthBase + depth
                    item!!.moveDXYZ(0, 0, item!!.gdObject.zOrder - item!!.getZP())
                    state!!.updateDepth(item)
                }
                column++
            }
            row++
        }
    }

    open fun fill(state: GDInstructionState?, target: GDObject?, rowSpacing: Double, columnSpacing: Double, layer: String?, depth: Int) {
        val stepX: Double = this.width.toDouble() + columnSpacing
        val stepY: Double = this.height.toDouble() + rowSpacing
        if (stepX <= 0.0 || stepY <= 0.0) {
            return
        }
        val columns: Int = Math.floor(target!!.width.toDouble() / stepX).toInt()
        val rows: Int = Math.floor(target!!.height.toDouble() / stepY).toInt()
        var row: Int = 0
        while (row < rows) {
            var column: Int = 0
            while (column < columns) {
                val item: GDGameLayer? = this.create(state, target!!.X() + (column.toDouble() * stepX).toInt(), target!!.Y() + (row.toDouble() * stepY).toInt(), layer)
                item!!.gdObject.zOrder = item!!.gdObject.placementDepthBase + depth
                item!!.moveDXYZ(0, 0, item!!.gdObject.zOrder - item!!.getZP())
                state!!.updateDepth(item)
                column++
            }
            row++
        }
    }

    open fun create(state: GDInstructionState?, x: Int, y: Int, layer: String?): GDGameLayer? {
        return this.createSized(state, x, y, layer, this.width, this.height, GDObject.NO_SHARED_FRAME)
    }

    open fun createSized(state: GDInstructionState?, x: Int, y: Int, layer: String?, width: Int, height: Int, frame: Array<GDWorldImage?>?): GDGameLayer? {
        val anyType: GDObject = this.objects!!.get(width, height, this.name!!)
        anyType.sharedFrame = frame
        anyType.set("", x, y, state!!.creationDepth(layer))
        anyType.gdLayerName = layer
        anyType.placementDepthBase = state!!.layerDepthOffset(layer)
        val instance: GDGameLayer = this.layers!!.create(this.layout, this.name + "_extension_" + this.sequence++, anyType, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
        instance.setAllBinaryGameLayerManager(state!!.layerManager!!)
        instance.updateGDObject(0L)
        this.instances!!.add(instance)
        state!!.layerManager!!.insert(instance)
        return instance
    }

}


