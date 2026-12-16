/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.string.CommonStrings

/**  *  * @author User  */
class GDSingleAnimationBehavior extends GDAnimationBehaviorBase {
    import _root_.org.allbinary.game.layer.GDSingleAnimationBehavior.{*}

    private var elapsedTime : Long = 0

    override def animate(gdObject : GDObject, initIndexedAnimationInterfaceArray : Array[IndexedAnimation], timeDelta : Long) : Unit = {
        try {
            this.elapsedTime += timeDelta
            //animations/directions/timeBetweenFrames
            if (this.elapsedTime > 200) {
                this.elapsedTime = this.elapsedTime - 200
                initIndexedAnimationInterfaceArray(gdObject.animation).nextFrame()
            }
        } catch {
            case e : Exception => {
                val commonStrings : CommonStrings = CommonStrings.getInstance()
                //logUtil.put(new StringMaker().append(this.getName()).append(" GDObject name: ").append(this.gdObject.name).toString(), this, "animate");
                this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e)
            }
        }
    }

}

object GDSingleAnimationBehavior {
    export GDAnimationBehaviorBase.{instance as _, getInstance as _, *}
    private val instance : GDSingleAnimationBehavior = new GDSingleAnimationBehavior()

    /**      * @return the instance      */
    def getInstance() : GDSingleAnimationBehavior = {
        return GDSingleAnimationBehavior.instance
    }

}


