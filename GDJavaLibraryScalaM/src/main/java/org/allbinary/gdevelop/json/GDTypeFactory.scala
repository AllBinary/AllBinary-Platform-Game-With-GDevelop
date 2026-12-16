/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.allbinary.logic.string.StringUtil

/**  *  * @author User  */
class GDTypeFactory {
    import _root_.org.allbinary.gdevelop.json.GDTypeFactory.{*}

    val STRING : String = "String"

    val NUMBER : String = "Number"

    val BOOLEAN : String = "Boolean"

    val STRUCTURE : String = "Structure"

    val ARRAY : String = "Array"

    def get(`type` : String) : String = {
        if (this.STRING.compareTo(`type`) == 0) {
            return this.STRING
        } else if (this.NUMBER.compareTo(`type`) == 0) {
            return this.NUMBER
        } else if (this.BOOLEAN.compareTo(`type`) == 0) {
            return this.BOOLEAN
        } else if (this.STRUCTURE.compareTo(`type`) == 0) {
            return this.STRUCTURE
        } else if (this.ARRAY.compareTo(`type`) == 0) {
            return this.ARRAY
        }
        return StringUtil.getInstance().NULL_STRING
    }

    def isPrimitive(`type` : String) : Boolean = {
        if (this.STRING eq `type`) {
            return true
        } else if (this.NUMBER eq `type`) {
            return true
        } else if (this.BOOLEAN eq `type`) {
            return true
        }
        return false
    }

}

object GDTypeFactory {
    private val instance : GDTypeFactory = new GDTypeFactory()

    /**      * @return the instance      */
    def getInstance() : GDTypeFactory = {
        return GDTypeFactory.instance
    }

}


