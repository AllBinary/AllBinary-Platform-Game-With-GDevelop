/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.animation.compound

import _root_.org.allbinary.animation.Animation
import _root_.org.allbinary.animation.AnimationBehaviorFactory
import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.media.ScaleProperties

class ScrollBarAnimationInterfaceFactory(param_basicAnimationInterfaceFactoryInterfaceArray : Array[AnimationInterfaceFactoryInterface], param_width : Int, param_height : Int, param_animationBehaviorFactory : AnimationBehaviorFactory) extends CompoundAnimationInterfaceFactory(param_basicAnimationInterfaceFactoryInterfaceArray, param_animationBehaviorFactory) {

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    var scaleProperties : ScaleProperties = ScaleProperties.instance

    //    }
    //Constructor
    {
        val basicAnimationInterfaceFactoryInterfaceArray : Array[AnimationInterfaceFactoryInterface] = param_basicAnimationInterfaceFactoryInterfaceArray
        val width : Int = param_width
        val height : Int = param_height
        val animationBehaviorFactory : AnimationBehaviorFactory = param_animationBehaviorFactory
        this.width = width
        this.height = height
    }

    override def createArray(size : Int) : Array[Animation] = {
        return new Array[IndexedAnimation](size).asInstanceOf[Array[Animation]]
    }

    override def createAnimation(animationInterfaceArray : Array[Animation]) : Animation = {
        return new ScrollBarAnimation(animationInterfaceArray.asInstanceOf[Array[IndexedAnimation]], this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance())
    }

    override def setInitialScale(scaleProperties : ScaleProperties) : Unit = {
        this.scaleProperties = scaleProperties
    }

}

object ScrollBarAnimationInterfaceFactory {
}


