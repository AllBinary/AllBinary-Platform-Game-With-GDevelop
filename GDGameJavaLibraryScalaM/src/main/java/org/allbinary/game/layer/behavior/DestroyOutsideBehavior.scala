/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.behavior

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import _root_.org.allbinary.util.BasicArrayList

/**  *  * @author User  */
class DestroyOutsideBehavior extends GDBehavior {

    private val gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()

    override def process(gameLayerList : BasicArrayList, index : Int, graphics : Graphics) : Boolean = {
        val gameLayer : GDGameLayer = gameLayerList.get(index).asInstanceOf[GDGameLayer]
        val gdObject : GDObject = gameLayer.gdObject
        if (gdObject == null) {
            return false
        }
        if (gdObject.xP > (this.SceneWindowWidth() + gdObject.Width(graphics))) {
            return true
        }
        if (gdObject.yP > (this.SceneWindowHeight() + gdObject.Width(graphics))) {
            return true
        }
        if (gdObject.yP < -gdObject.Width(graphics)) {
            return true
        }
        if (gdObject.xP < -gdObject.Height(graphics)) {
            return true
        }
        return false
    }

    def SceneWindowWidth() : Int = {
        return this.gameTickDisplayInfoSingleton.getLastWidth()
    }

    def SceneWindowHeight() : Int = {
        return this.gameTickDisplayInfoSingleton.getLastHeight()
    }

}

object DestroyOutsideBehavior {
}


