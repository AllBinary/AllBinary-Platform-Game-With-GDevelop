/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.game.input.GameInputProcessor
import _root_.org.allbinary.game.input.InputFactory

/**  *  * @author User  */
class GDSceneGlobals {
    import _root_.org.allbinary.game.canvas.GDSceneGlobals.{*}

    val instructions : GDInstructionState = new GDInstructionState()

    val anyKeyProcessorArray : Array[GameInputProcessor] = new Array[GameInputProcessor](1)

    val inputProcessorArray : Array[GameInputProcessor] = new Array[GameInputProcessor](InputFactory.getInstance().MAX)

    val unmappedInputProcessorArray : Array[GameInputProcessor] = new Array[GameInputProcessor](InputFactory.getInstance().MAX)

    def deactivate() : Unit = {
        if (GDSceneGlobals.ACTIVE.get() eq this) {
            GDSceneGlobals.ACTIVE.remove()
        }
    }

    def activate() : Unit = {
        GDSceneGlobals.ACTIVE.set(this)
    }

}

object GDSceneGlobals {
    /** Public field names match the named children in a GDevelop coordinate array. */
    final class VariablePoint(param_x : Double, param_y : Double) {

        var X : Double = scala.compiletime.uninitialized

        var Y : Double = scala.compiletime.uninitialized

        //Constructor
        {
            val x : Double = param_x
            val y : Double = param_y
            this.X = x
            this.Y = y
        }

    }

    private val ACTIVE : ThreadLocal[GDSceneGlobals] = new ThreadLocal()

    def hasCurrent() : Boolean = {
        return GDSceneGlobals.ACTIVE.get() != null
    }

    def current() : GDSceneGlobals = {
        val globals : GDSceneGlobals = GDSceneGlobals.ACTIVE.get()
        if (globals == null) {
            throw new IllegalStateException("No active GDevelop scene")
        }
        return globals
    }

}


