/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.logic.NullUtil

/**  * Converts a value to the type of the variable that gets it. A number does not take a text.  */
class GDVariableNameUtil private() {
    import _root_.org.allbinary.game.canvas.GDVariableNameUtil.{*}

    val NOT_FOUND : Object = NullUtil.getInstance().NULL_OBJECT

    def convert(old : Int, value : Object) : Int = {
        return (if (value.isInstanceOf[Number]) (value.asInstanceOf[Number]).intValue() else old)
    }

    def convert(old : Long, value : Object) : Long = {
        return (if (value.isInstanceOf[Number]) (value.asInstanceOf[Number]).longValue() else old)
    }

    def convert(old : Float, value : Object) : Float = {
        return (if (value.isInstanceOf[Number]) (value.asInstanceOf[Number]).floatValue() else old)
    }

    def convert(old : Double, value : Object) : Double = {
        return (if (value.isInstanceOf[Number]) (value.asInstanceOf[Number]).doubleValue() else old)
    }

    def convert(old : Boolean, value : Object) : Boolean = {
        return (if (value.isInstanceOf[_root_.java.lang.Boolean]) (value.asInstanceOf[_root_.java.lang.Boolean]).booleanValue() else old)
    }

    // The generated setter knows the field's component type even on platforms without reflection.
    def arrayValue[T](current : T, value : Object) : T = {
        if ((value != null) && (current.getClass() == value.getClass())) {
            return value.asInstanceOf[T]
        }
        return current
    }

    def convert(old : String, value : Object) : String = {
        return value.toString()
    }

}

object GDVariableNameUtil {
    private val instance : GDVariableNameUtil = new GDVariableNameUtil()

    def getInstance() : GDVariableNameUtil = {
        return GDVariableNameUtil.instance
    }

}


