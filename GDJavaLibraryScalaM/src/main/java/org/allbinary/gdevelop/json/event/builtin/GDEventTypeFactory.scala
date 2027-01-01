/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.event.builtin

import _root_.org.allbinary.logic.string.StringUtil

/**  *  * @author User  */
class GDEventTypeFactory {
    import _root_.org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory.{*}

    val COMMENT : String = "BuiltinCommonInstructions::Comment"

    val FOR_EACH : String = "BuiltinCommonInstructions::ForEach"

    val FOR_EACH_CHILD : String = "BuiltinCommonInstructions::ForEachChild"

    val GROUP : String = "BuiltinCommonInstructions::Group"

    val LINK : String = "BuiltinCommonInstructions::Link"

    val REPEAT : String = "BuiltinCommonInstructions::Repeat"

    val STANDARD : String = "BuiltinCommonInstructions::Standard"

    val WHILE : String = "BuiltinCommonInstructions::While"

    def get(`type` : String) : String = {
        if (`type`.compareTo(this.COMMENT) == 0) {
            return this.COMMENT
        } else if (`type`.compareTo(this.FOR_EACH) == 0) {
            return this.FOR_EACH
        } else if (this.FOR_EACH_CHILD.equals(`type`) || "BuiltinCommonInstructions::ForEachChildVariable".equals(`type`)) {
            return this.FOR_EACH_CHILD
        } else if (`type`.compareTo(this.GROUP) == 0) {
            return this.GROUP
        } else if (`type`.compareTo(this.LINK) == 0) {
            return this.LINK
        } else if (`type`.compareTo(this.REPEAT) == 0) {
            return this.REPEAT
        } else if (`type`.compareTo(this.STANDARD) == 0) {
            return this.STANDARD
        } else if (`type`.compareTo(this.WHILE) == 0) {
            return this.WHILE
        }
        return StringUtil.getInstance().NULL_STRING
    }

}

object GDEventTypeFactory {
    private val instance : GDEventTypeFactory = new GDEventTypeFactory()

    /**      * @return the instance      */
    def getInstance() : GDEventTypeFactory = {
        return GDEventTypeFactory.instance
    }

}


