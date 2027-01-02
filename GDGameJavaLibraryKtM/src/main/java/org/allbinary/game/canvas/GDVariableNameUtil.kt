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

import org.allbinary.logic.NullUtil

open class GDVariableNameUtil : java.lang.Object {
    companion object {
        private val instance: GDVariableNameUtil = GDVariableNameUtil()

        fun getInstance(): GDVariableNameUtil? {
            return GDVariableNameUtil.instance
        }

    }

    @JvmField val NOT_FOUND: Any? = NullUtil.getInstance().NULL_OBJECT

    private constructor() : super() {
    }

    open fun convert(old: Int, value: Any?): Int {
        return if (value is Number) (value as Number?)!!.toInt() else old
    }

    open fun convert(old: Long, value: Any?): Long {
        return if (value is Number) (value as Number?)!!.toLong() else old
    }

    open fun convert(old: Float, value: Any?): Float {
        return if (value is Number) (value as Number?)!!.toFloat() else old
    }

    open fun convert(old: Double, value: Any?): Double {
        return if (value is Number) (value as Number?)!!.toDouble() else old
    }

    open fun convert(old: Boolean, value: Any?): Boolean {
        return if (value is Boolean) (value as Boolean?)!! else old
    }

    open fun <T> arrayValue(current: T?, value: Any?): T? {
        if (value != null && (current!! as java.lang.Object).getClass() === (value!! as java.lang.Object).getClass()) {
            return value as T?
        }
        return current
    }

    open fun convert(old: String?, value: Any?): String? {
        return value!!.toString()
    }

}


