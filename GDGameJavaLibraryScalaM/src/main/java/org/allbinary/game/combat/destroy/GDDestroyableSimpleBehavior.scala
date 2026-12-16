/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.combat.destroy

import _root_.org.allbinary.game.layer.CollidableCompositeLayer
import _root_.org.allbinary.logic.communication.log.LogUtil

/**  *  * @author User  */
class GDDestroyableSimpleBehavior(param_ownerLayer : CollidableCompositeLayer) extends DestroyableSimpleBehavior(param_ownerLayer) {

    val logUtil : LogUtil = LogUtil.getInstance()

    //Constructor
    {
        val ownerLayer : CollidableCompositeLayer = param_ownerLayer
    }

    override def setDestroyed(destroyed : Boolean) : Unit = {
        //logUtil.put("Adding: " + this.ownerLayer.getName(), this, commonStrings.ADD);
        super.setDestroyed(destroyed)
    }

}

object GDDestroyableSimpleBehavior {
}


