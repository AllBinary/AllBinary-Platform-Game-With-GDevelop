/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.game.layout.GDObject

/**  *  * @author User  */
class ScalableProcessor extends ScalableBaseProcessor {
    import _root_.org.allbinary.game.layer.ScalableProcessor.{*}

    override def process(gameLayer : GDGameLayer, initIndexedAnimationInterface : IndexedAnimation) : Unit = {
        val gdObject : GDObject = gameLayer.gdObject
        initIndexedAnimationInterface.setScale(gdObject.scaleX, gdObject.scaleY)
    }

}

object ScalableProcessor {
    export ScalableBaseProcessor.{instance as _, getInstance as _, *}
    private val instance : ScalableProcessor = new ScalableProcessor()

    /**      * @return the instance      */
    def getInstance() : ScalableProcessor = {
        return ScalableProcessor.instance
    }

}


