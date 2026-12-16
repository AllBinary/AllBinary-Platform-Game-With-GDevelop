/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer


/**  *  * @author User  */
class GDAnimationBehaviorBaseFactory {
    import _root_.org.allbinary.game.layer.GDAnimationBehaviorBaseFactory.{*}

    def create() : GDAnimationBehaviorBase = {
        return GDAnimationBehaviorBase.getInstance()
    }

}

object GDAnimationBehaviorBaseFactory {
    private val instance : GDAnimationBehaviorBaseFactory = new GDAnimationBehaviorBaseFactory()

    /**      * @return the instance      */
    def getInstance() : GDAnimationBehaviorBaseFactory = {
        return GDAnimationBehaviorBaseFactory.instance
    }

}


