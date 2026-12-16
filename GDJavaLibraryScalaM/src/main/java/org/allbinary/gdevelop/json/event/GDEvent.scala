/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.event

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDEvent(param_type : String, param_jsonObject : JSONObject) {
    import _root_.org.allbinary.gdevelop.json.event.GDEvent.{NULL_GDEVENT as _, *}
    def NULL_GDEVENT : GDEvent = _root_.org.allbinary.gdevelop.json.event.GDEvent.NULL_GDEVENT

    var `type` : String = scala.compiletime.uninitialized

    //public final boolean disabled;
    //Constructor
    {
        val `type` : String = param_type
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.`type` = `type`
    }

}

object GDEvent {
    val NULL_GDEVENT : GDEvent = new GDEvent(StringUtil.getInstance().NULL_STRING, JSONObject.NULL_JSONOBJECT)

}


