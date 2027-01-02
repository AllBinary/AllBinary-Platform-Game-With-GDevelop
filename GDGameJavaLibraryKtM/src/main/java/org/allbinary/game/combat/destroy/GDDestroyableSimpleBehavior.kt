/*
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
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
package org.allbinary.game.combat.destroy

import org.allbinary.game.layer.CollidableCompositeLayer
import org.allbinary.logic.communication.log.LogUtil

open class GDDestroyableSimpleBehavior : DestroyableSimpleBehavior {
    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    constructor(ownerLayer: CollidableCompositeLayer) : super(ownerLayer) {
    }

    public override fun setDestroyed(destroyed: Boolean) {
        super.setDestroyed(destroyed)
    }

}


