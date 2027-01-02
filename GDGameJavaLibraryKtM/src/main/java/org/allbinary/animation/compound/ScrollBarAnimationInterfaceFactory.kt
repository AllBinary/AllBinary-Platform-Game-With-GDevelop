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
package org.allbinary.animation.compound

import org.allbinary.animation.Animation
import org.allbinary.animation.AnimationBehavior
import org.allbinary.animation.AnimationBehaviorFactory
import org.allbinary.animation.AnimationInterfaceFactoryInterface
import org.allbinary.animation.IndexedAnimation
import org.allbinary.media.ScaleProperties

open class ScrollBarAnimationInterfaceFactory : CompoundAnimationInterfaceFactory {
    private var width: Int = 0

    private var height: Int = 0

    @JvmField var scaleProperties: ScaleProperties = ScaleProperties.instance

    constructor(basicAnimationInterfaceFactoryInterfaceArray: Array<AnimationInterfaceFactoryInterface?>, width: Int, height: Int, animationBehaviorFactory: AnimationBehaviorFactory) : super(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
        this.width = width
        this.height = height
    }

    public override fun createArray(size: Int): Array<Animation?> {
        return arrayOfNulls<IndexedAnimation>(size) as Array<Animation?>
    }

    public override fun createAnimation(animationInterfaceArray: Array<Animation?>): Animation {
        return ScrollBarAnimation(animationInterfaceArray as Array<IndexedAnimation?>, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance())
    }

    public override fun setInitialScale(scaleProperties: ScaleProperties) {
        this.scaleProperties = scaleProperties
    }

}


