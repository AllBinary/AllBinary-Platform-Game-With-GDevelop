/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.form

import _root_.org.allbinary.game.layer.GDAnimationBehaviorBase
import _root_.org.allbinary.game.layer.GDAnimationBehaviorBaseFactory

/**  *  * @author User  */
class GDSliderAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory {
    import _root_.org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory.{*}

    override def create() : GDAnimationBehaviorBase = {
        return new GDSliderAnimationBehavior()
    }

}

object GDSliderAnimationBehaviorFactory {
    export GDAnimationBehaviorBaseFactory.{instance as _, getInstance as _, *}
    private val instance : GDSliderAnimationBehaviorFactory = new GDSliderAnimationBehaviorFactory()

    /**      * @return the instance      */
    def getInstance() : GDSliderAnimationBehaviorFactory = {
        return GDSliderAnimationBehaviorFactory.instance
    }

}


