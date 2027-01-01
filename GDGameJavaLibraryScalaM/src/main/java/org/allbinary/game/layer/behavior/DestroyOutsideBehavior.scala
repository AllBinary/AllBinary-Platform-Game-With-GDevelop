/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.behavior

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.game.layout.GDUtil
import _root_.org.allbinary.util.BasicArrayList

/**  *  * @author User  */
class DestroyOutsideBehavior extends GDBehavior {

    // Object positions are in scene coordinates even when the physical canvas is smaller.
    private val gdUtil : GDUtil = GDUtil.getInstance()

    override def process(gameLayerList : BasicArrayList, index : Int, graphics : Graphics) : Boolean = {
        return this.process(gameLayerList, index, graphics, 0)
    }

    def process(gameLayerList : BasicArrayList, index : Int, graphics : Graphics, border : Double) : Boolean = {
        return this.process(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight())
    }

    def process(gameLayerList : BasicArrayList, index : Int, graphics : Graphics, border : Double, sceneWidth : Int, sceneHeight : Int) : Boolean = {
        val gameLayer : GDGameLayer = gameLayerList.get(index).asInstanceOf[GDGameLayer]
        val gdObject : GDObject = gameLayer.gdObject
        if (gdObject == null) {
            return false
        }
        if (gdObject.xP > ((sceneWidth + gdObject.Width(graphics)) + border)) {
            return true
        }
        if (gdObject.yP > ((sceneHeight + gdObject.Height(graphics)) + border)) {
            return true
        }
        if ((gdObject.yP + gdObject.Height(graphics)) < -border) {
            return true
        }
        if ((gdObject.xP + gdObject.Width(graphics)) < -border) {
            return true
        }
        return false
    }

    def SceneWindowWidth() : Int = {
        return this.gdUtil.SceneWindowWidth()
    }

    def SceneWindowHeight() : Int = {
        return this.gdUtil.SceneWindowHeight()
    }

}

object DestroyOutsideBehavior {
}


