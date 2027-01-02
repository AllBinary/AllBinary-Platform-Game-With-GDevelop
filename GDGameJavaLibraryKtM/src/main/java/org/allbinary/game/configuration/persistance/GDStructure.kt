/*
 * AllBinary Open License Version 1
 * Copyright (c) 2026 AllBinary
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
package org.allbinary.game.configuration.persistance


open class GDStructure : java.lang.Object {
    companion object {
        private val instance: GDStructure = GDStructure()

        fun getInstance(): GDStructure {
            return GDStructure.instance
        }

    }

    constructor() : super()

    @JvmField var Size: Int = -1

    open fun getJSONType(): Int {
        throw RuntimeException()
    }

    open fun toJSONAsString(): String {
        throw RuntimeException()
    }

}


