/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.communication.log.LogUtil

/**  *  * @author User  */
class GDAnimationBehaviorBase {
    import _root_.org.allbinary.game.layer.GDAnimationBehaviorBase.{*}

    val logUtil : LogUtil = LogUtil.getInstance()

    def init(gdObject : GDObject, animationInterfaceFactoryInterfaceArray : Array[AnimationInterfaceFactoryInterface]) : Array[IndexedAnimation] = {
        val size : Int = animationInterfaceFactoryInterfaceArray.length
        val initIndexedAnimationInterfaceArray : Array[IndexedAnimation] = new Array[IndexedAnimation](size)

        {
            var index : Int = 0
            while (index < size) {
                try {
                    initIndexedAnimationInterfaceArray(index) = animationInterfaceFactoryInterfaceArray(index).getInstance(gdObject.hashCode()).asInstanceOf[IndexedAnimation]
                } catch {
                    case e : Exception => {
                        //stringMaker.toString()
                        val commonStrings : CommonStrings = CommonStrings.getInstance()
                        this.logUtil.put(new StringMaker().append(animationInterfaceFactoryInterfaceArray(index).toString()).append(" index: ").appendint(index).toString(), this, commonStrings.CONSTRUCTOR, e)
                        this.logUtil.put(gdObject.toString(), this, commonStrings.CONSTRUCTOR, e)
                    }
                }
                index += 1
            }
        }
        return initIndexedAnimationInterfaceArray
    }

    def setAnimationArray(rotationAnimationInterfaceArray : Array[IndexedAnimation]) : Unit = {
    }

    /** Form-backed behaviors override this for the currently focused item. */
    def hasFocus() : Boolean = {
        return false
    }

    def setFocus(focused : Boolean) : Unit = {
    }

    def add(gameLayer : GDGameLayer) : Unit = {
    }

    def set(gameLayer : GDGameLayer, gdObject : GDObject) : Unit = {
    }

    def setRotation(gameLayer : GDGameLayer, angleAdjustment : Short) : Unit = {
    }

    def animate(gdObject : GDObject, initIndexedAnimationInterfaceArray : Array[IndexedAnimation], timeDelta : Long) : Unit = {
    }

    def toString(gdObject : GDObject, stringBuffer : StringMaker) : Unit = {
    }

}

object GDAnimationBehaviorBase {
    private val instance : GDAnimationBehaviorBase = new GDAnimationBehaviorBase()

    /**      * @return the instance      */
    def getInstance() : GDAnimationBehaviorBase = {
        return GDAnimationBehaviorBase.instance
    }

}


