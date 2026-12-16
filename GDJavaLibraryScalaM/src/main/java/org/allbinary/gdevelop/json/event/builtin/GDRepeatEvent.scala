/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.event.builtin

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.gdevelop.json.event.GDExpression
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDRepeatEvent(param_type : String, param_jsonObject : JSONObject) extends GDStandardEvent(param_type, param_jsonObject) {

    var repeatNumberExpression : GDExpression = scala.compiletime.uninitialized

    val repeatNumberExpressionSelected : Boolean = false

    //Constructor
    {
        val `type` : String = param_type
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.repeatNumberExpression = new GDExpression(jsonObject.getString(gdProjectStrings.REPEAT_EXPRESSION))
    }

}

object GDRepeatEvent {
}


