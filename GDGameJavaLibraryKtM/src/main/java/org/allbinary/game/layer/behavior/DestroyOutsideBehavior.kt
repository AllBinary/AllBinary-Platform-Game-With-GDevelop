/*
* AllBinary Open License Version 1
* Copyright (c) 2011 AllBinary
* 
* By agreeing to this license you and any business entity you represent are
* legally bound to the AllBinary Open License Version 1 legal agreement.
* 
* You may obtain the AllBinary Open License Version 1 legal agreement from
* AllBinary or the root directory of AllBinary's AllBinary Platform repository.
* 
* Created By: Travis Berthelot
*
 */

/* Generated Code Do Not Modify */
package org.allbinary.game.layer.behavior

import org.allbinary.util.BasicArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import org.allbinary.game.layout.GDUtil
import javax.microedition.lcdui.Graphics

open class DestroyOutsideBehavior : GDBehavior {
    constructor() : super()

    private val gdUtil: GDUtil? = GDUtil.getInstance()

    public override fun process(gameLayerList: BasicArrayList, index: Int, graphics: Graphics): Boolean {
        return this.process(gameLayerList, index, graphics, 0.0)
    }

    open fun process(gameLayerList: BasicArrayList, index: Int, graphics: Graphics, border: Double): Boolean {
        return this.process(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight())
    }

    open fun process(gameLayerList: BasicArrayList, index: Int, graphics: Graphics, border: Double, sceneWidth: Int, sceneHeight: Int): Boolean {
        val gameLayer: GDGameLayer = gameLayerList.get(index) as GDGameLayer
        val gdObject: GDObject = gameLayer.gdObject
        if (gdObject == null) {
            return false
        }
        if (gdObject.xP.toDouble() > (sceneWidth + gdObject.Width(graphics)).toDouble() + border) {
            return true
        }
        if (gdObject.yP.toDouble() > (sceneHeight + gdObject.Height(graphics)).toDouble() + border) {
            return true
        }
        if ((gdObject.yP + gdObject.Height(graphics)).toDouble() < -border) {
            return true
        }
        if ((gdObject.xP + gdObject.Width(graphics)).toDouble() < -border) {
            return true
        }
        return false
    }

    open fun SceneWindowWidth(): Int {
        return this.gdUtil!!.SceneWindowWidth()
    }

    open fun SceneWindowHeight(): Int {
        return this.gdUtil!!.SceneWindowHeight()
    }

}


