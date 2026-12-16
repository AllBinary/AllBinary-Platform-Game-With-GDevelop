/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.event.builtin

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.gdevelop.json.event.GDEvent
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDForEachChildVariableEvent(param_type : String, param_jsonObject : JSONObject) extends GDStandardEvent(param_type, param_jsonObject) {

    var valueIteratorVariableName : String = scala.compiletime.uninitialized

    var keyIteratorVariableName : String = scala.compiletime.uninitialized

    var iterableVariableName : String = scala.compiletime.uninitialized

    //Constructor
    {
        val `type` : String = param_type
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.valueIteratorVariableName = jsonObject.getString(gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME)
        this.keyIteratorVariableName = jsonObject.getString(gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME)
        this.iterableVariableName = jsonObject.getString(gdProjectStrings.ITERABLE_VARIABLE_NAME)
    }

}

object GDForEachChildVariableEvent {
}


