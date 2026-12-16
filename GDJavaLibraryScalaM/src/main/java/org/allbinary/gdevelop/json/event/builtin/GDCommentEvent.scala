/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.event.builtin

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.gdevelop.json.event.GDEvent
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDCommentEvent(param_type : String, param_jsonObject : JSONObject) extends GDEvent(param_type, param_jsonObject) {
    import _root_.org.allbinary.gdevelop.json.event.builtin.GDCommentEvent.*

    var r : Int = scala.compiletime.uninitialized

    var g : Int = scala.compiletime.uninitialized

    var b : Int = scala.compiletime.uninitialized

    var textR : Int = scala.compiletime.uninitialized

    var textG : Int = scala.compiletime.uninitialized

    var textB : Int = scala.compiletime.uninitialized

    var comment1 : String = scala.compiletime.uninitialized

    var comment2 : String = scala.compiletime.uninitialized

    //Constructor
    {
        val `type` : String = param_type
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        val colorJSONObject : JSONObject = jsonObject.getJSONObject(gdProjectStrings.COLOR)
        this.r = colorJSONObject.getInt(gdProjectStrings.R)
        this.g = colorJSONObject.getInt(gdProjectStrings.G)
        this.b = colorJSONObject.getInt(gdProjectStrings.B)
        this.textR = colorJSONObject.getInt(gdProjectStrings.TEXT_R)
        this.textG = colorJSONObject.getInt(gdProjectStrings.TEXT_G)
        this.textB = colorJSONObject.getInt(gdProjectStrings.TEXT_B)
        this.comment1 = jsonObject.getString(gdProjectStrings.COMMENT)
        if (jsonObject.has(gdProjectStrings.COMMENT2)) {
            this.comment2 = jsonObject.getString(gdProjectStrings.COMMENT2)
        } else {
            this.comment2 = StringUtil.getInstance().NULL_STRING
        }
    }

}

object GDCommentEvent {
    export GDEvent.{*}
}


