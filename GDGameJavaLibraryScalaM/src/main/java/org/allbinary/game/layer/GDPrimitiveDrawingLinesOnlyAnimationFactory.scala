/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.Animation
import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import _root_.org.allbinary.media.ScaleProperties

/**  *  * @author User  */
class GDPrimitiveDrawingLinesOnlyAnimationFactory extends AnimationInterfaceFactoryInterface with ProceduralAnimationInterfaceFactoryInterface {

    override def getInstance(instanceId : Int) : Animation = {
        return new GDPrimitiveDrawingLinesOnly()
    }

    override def getInstanceAnimation(animationInterface : Animation) : Animation = {
        return new GDPrimitiveDrawingLinesOnly()
    }

    override def setInitialScale(scaleProperties : ScaleProperties) : Unit = {
    }

}

object GDPrimitiveDrawingLinesOnlyAnimationFactory {
}


