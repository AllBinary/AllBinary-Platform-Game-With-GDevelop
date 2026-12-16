/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.animation.AnimationBehavior
import _root_.org.allbinary.animation.special.SpecialAnimation

/**  *  * @author User  */
class GDSpecialAnimation() extends SpecialAnimation(AnimationBehavior.getInstance()) {
    import _root_.org.allbinary.game.canvas.GDSpecialAnimation.*

    def getGlobals() : GDSceneGlobals = {
        throw new RuntimeException()
    }

}

object GDSpecialAnimation {
    export SpecialAnimation.{*}
}


