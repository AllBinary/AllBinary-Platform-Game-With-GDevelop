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
package org.allbinary.game.layer

import org.allbinary.animation.Animation
import org.allbinary.animation.AnimationInterfaceFactoryInterface
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import org.allbinary.media.ScaleProperties

open class GDPrimitiveDrawingLinesOnlyAnimationFactory : java.lang.Object, AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface {
    constructor() : super()

    public override fun getInstance(instanceId: Int): Animation {
        return GDPrimitiveDrawingLinesOnly()
    }

    public override fun getInstanceAnimation(animationInterface: Animation): Animation {
        return GDPrimitiveDrawingLinesOnly()
    }

    public override fun setInitialScale(scaleProperties: ScaleProperties) {
    }

}


