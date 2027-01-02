/*
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 * 
 */

/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.game.input.GameInputProcessor
import org.allbinary.game.input.InputFactory

open class GDSceneGlobals : java.lang.Object {
    companion object {
        private val ACTIVE: ThreadLocal<GDSceneGlobals?> = ThreadLocal<GDSceneGlobals?>()

        fun hasCurrent(): Boolean {
            return GDSceneGlobals.ACTIVE.get() != null
        }

        fun current(): GDSceneGlobals? {
            val globals: GDSceneGlobals? = GDSceneGlobals.ACTIVE.get()
            if (globals == null) {
                throw IllegalStateException("No active GDevelop scene")
            }
            return globals
        }

    }

    constructor() : super()

    open class VariablePoint : java.lang.Object {
        @JvmField var X: Double = 0.0

        @JvmField var Y: Double = 0.0

        constructor(x: Double, y: Double) : super() {
            this.X = x
            this.Y = y
        }

    }

    open fun deactivate() {
        if (GDSceneGlobals.ACTIVE.get() === this) {
            GDSceneGlobals.ACTIVE.remove()
        }
    }

    open fun activate() {
        GDSceneGlobals.ACTIVE.set(this)
    }

    @JvmField val instructions: GDInstructionState = GDInstructionState()

    @JvmField val anyKeyProcessorArray: Array<GameInputProcessor?> = arrayOfNulls<GameInputProcessor>(1)

    @JvmField val inputProcessorArray: Array<GameInputProcessor?> = arrayOfNulls<GameInputProcessor>(InputFactory.getInstance().MAX)

    @JvmField val unmappedInputProcessorArray: Array<GameInputProcessor?> = arrayOfNulls<GameInputProcessor>(InputFactory.getInstance().MAX)

}


