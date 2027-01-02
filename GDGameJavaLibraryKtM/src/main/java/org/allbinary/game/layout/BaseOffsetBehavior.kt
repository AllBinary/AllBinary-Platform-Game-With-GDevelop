/*
 * AllBinary Open License Version 1
 * Copyright (c) 2025 AllBinary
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
package org.allbinary.game.layout


open class BaseOffsetBehavior : java.lang.Object {
    companion object {
        private val instance: BaseOffsetBehavior = BaseOffsetBehavior()

        fun getInstance(): BaseOffsetBehavior {
            return BaseOffsetBehavior.instance
        }

    }

    constructor() : super()

    open fun PointX(value: Int): Int {
        return 0
    }

    open fun PointY(value: Int): Int {
        return 0
    }

}


