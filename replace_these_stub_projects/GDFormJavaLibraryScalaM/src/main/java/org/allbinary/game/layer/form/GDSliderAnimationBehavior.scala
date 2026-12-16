/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.form

import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject

/**  *  * @author User  */
class GDSliderAnimationBehavior() extends GDItemAnimationBehavior with GDGameLayerItemStateListener {

    override def init(gdObject : GDObject, animationInterfaceFactoryInterfaceArray : Array[AnimationInterfaceFactoryInterface]) : Array[IndexedAnimation] = {
        throw new RuntimeException()
    }

    override def setAnimationArray(animationArray : Array[IndexedAnimation]) : Unit = {
    }

    def setValue(value : Int) : Unit = {
    }

    override def add(gameLayer : GDGameLayer) : Unit = {
    }

    override def itemStateChanged(gameLayerAsItem : GDGameLayer) : Unit = {
    }

    def Value() : Int = {
        throw new RuntimeException()
    }

}

object GDSliderAnimationBehavior {
}


