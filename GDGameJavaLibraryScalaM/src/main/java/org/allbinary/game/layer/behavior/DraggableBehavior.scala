/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.behavior

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.util.BasicArrayList

/**  *  * @author User  */
class DraggableBehavior private() extends GDBehavior {
    import _root_.org.allbinary.game.layer.behavior.DraggableBehavior.{*}

    override def process(gameLayerList : BasicArrayList, index : Int, graphics : Graphics) : Boolean = {
        return false
    }

}

object DraggableBehavior {
    private val instance : DraggableBehavior = new DraggableBehavior()

    /**      * @return the instance      */
    def getInstance() : DraggableBehavior = {
        return DraggableBehavior.instance
    }

}


