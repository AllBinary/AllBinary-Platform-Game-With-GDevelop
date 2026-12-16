/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.IndexedAnimation

/**  *  * @author User  */
class ScalableBaseProcessor {
    import _root_.org.allbinary.game.layer.ScalableBaseProcessor.{*}

    def process(gameLayer : GDGameLayer, initIndexedAnimationInterface : IndexedAnimation) : Unit = {
    }

}

object ScalableBaseProcessor {
    private val instance : ScalableBaseProcessor = new ScalableBaseProcessor()

    /**      * @return the instance      */
    def getInstance() : ScalableBaseProcessor = {
        return ScalableBaseProcessor.instance
    }

}


