/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer


/**  *  * @author User  */
class GDRotationBehaviorFactory extends GDAnimationBehaviorBaseFactory {
    import _root_.org.allbinary.game.layer.GDRotationBehaviorFactory.{*}

    override def create() : GDAnimationBehaviorBase = {
        return new GDRotationBehavior()
    }

}

object GDRotationBehaviorFactory {
    export GDAnimationBehaviorBaseFactory.{instance as _, getInstance as _, *}
    private val instance : GDRotationBehaviorFactory = new GDRotationBehaviorFactory()

    /**      * @return the instance      */
    def getInstance() : GDAnimationBehaviorBaseFactory = {
        return GDRotationBehaviorFactory.instance
    }

}


