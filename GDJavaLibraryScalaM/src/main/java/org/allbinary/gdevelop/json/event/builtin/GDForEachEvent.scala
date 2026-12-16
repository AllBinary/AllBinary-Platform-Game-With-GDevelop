/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.event.builtin

import _root_.org.allbinary.gdevelop.json.event.GDExpression
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.json.JSONObject

/**  * Looks like the child events are what the ForEach type is for.  * @author User  */
class GDForEachEvent(param_type : String, param_jsonObject : JSONObject) extends GDStandardEvent(param_type, param_jsonObject) {

    var objectsToPickExpression : GDExpression = scala.compiletime.uninitialized

    var objectsToPickSelected : Boolean = scala.compiletime.uninitialized

    //Constructor
    {
        val `type` : String = param_type
        val jsonObject : JSONObject = param_jsonObject
        //final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.objectsToPickExpression = new GDExpression(StringUtil.getInstance().EMPTY_STRING)
        this.objectsToPickSelected = false
    }

}

object GDForEachEvent {
}


