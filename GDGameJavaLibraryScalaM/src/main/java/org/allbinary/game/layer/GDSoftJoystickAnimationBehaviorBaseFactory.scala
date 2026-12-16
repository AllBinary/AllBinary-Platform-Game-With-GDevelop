/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer


/**  *  * @author User  */
class GDSoftJoystickAnimationBehaviorBaseFactory extends GDAnimationBehaviorBaseFactory {
    import _root_.org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory.{*}

    override def create() : GDAnimationBehaviorBase = {
        return new GDSoftJoystickAnimationBehavior()
    }

}

object GDSoftJoystickAnimationBehaviorBaseFactory {
    export GDAnimationBehaviorBaseFactory.{instance as _, getInstance as _, *}
    private val instance : GDSoftJoystickAnimationBehaviorBaseFactory = new GDSoftJoystickAnimationBehaviorBaseFactory()

    /**      * @return the instance      */
    def getInstance() : GDAnimationBehaviorBaseFactory = {
        return GDSoftJoystickAnimationBehaviorBaseFactory.instance
    }

}


