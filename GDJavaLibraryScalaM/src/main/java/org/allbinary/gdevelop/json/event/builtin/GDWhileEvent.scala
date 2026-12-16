/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.event.builtin

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.gdevelop.json.event.GDExpression
import _root_.org.allbinary.gdevelop.json.event.GDInstruction
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONObject
import _root_.org.json.JSONArray

/**  *  * @author User  */
class GDWhileEvent(param_type : String, param_jsonObject : JSONObject) extends GDStandardEvent(param_type, param_jsonObject) {

    val whileConditionInstructionList : BasicArrayList = new BasicArrayListD()

    var infiniteLoopWarning : Boolean = scala.compiletime.uninitialized

    var justCreatedByTheUser : Boolean = scala.compiletime.uninitialized

    //Constructor
    {
        val `type` : String = param_type
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.justCreatedByTheUser = false
        this.infiniteLoopWarning = jsonObject.getBoolean(gdProjectStrings.INFINITE_LOOP_WARNING)
        val whileConditionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.WHILE_CONDITIONS)
        var size : Int = whileConditionJSONArray.length()
        var nextJSONObject : JSONObject = null

        {
            var index : Int = 0
            while (index < size) {
                nextJSONObject = whileConditionJSONArray.getJSONObject(index)
                this.whileConditionInstructionList.add(new GDInstruction(nextJSONObject))
                index += 1
            }
        }
    }

}

object GDWhileEvent {
}


