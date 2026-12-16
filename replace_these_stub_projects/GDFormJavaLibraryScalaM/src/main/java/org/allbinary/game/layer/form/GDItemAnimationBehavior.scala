/* Generated Code Do Not Modify */
package org.allbinary.game.layer.form

import _root_.org.allbinary.game.input.GameKey
import _root_.org.allbinary.game.input.GameKeyFactory
import _root_.org.allbinary.game.layer.GDAnimationBehaviorBase
import _root_.org.allbinary.input.motion.gesture.observer.MotionGestureEvent

class GDItemAnimationBehavior extends GDAnimationBehaviorBase {
    import _root_.org.allbinary.game.layer.form.GDItemAnimationBehavior.*

    val gameKeyFactory : GameKeyFactory = GameKeyFactory.getInstance()

    var hasFocus_GDItemAnimationBehavior : Boolean = scala.compiletime.uninitialized

    def select(gameKey : GameKey, keyCode : Int) : Int = {
        return 0
    }

    def onMotionGestureEvent(motionGestureEvent : MotionGestureEvent) : Unit = {
    }

    def keyPressed(keyCode : Int) : Unit = {
    }

    def isFocusable() : Boolean = {
        return true
    }

    def setFocus(hasFocus : Boolean) : Unit = {
        this.hasFocus_GDItemAnimationBehavior = hasFocus
    }

    def hasFocus() : Boolean = {
        return this.hasFocus_GDItemAnimationBehavior
    }

    def traverse(gameKeyCode : Int, top : Int, bottom : Int, action : Boolean) : Int = {
        return 0
    }

}

object GDItemAnimationBehavior {
    export GDAnimationBehaviorBase.{*}
}


