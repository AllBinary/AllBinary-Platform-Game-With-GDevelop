/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.event.builtin

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.gdevelop.json.event.GDEvent
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDLinkEvent(param_type : String, param_jsonObject : JSONObject) extends GDEvent(param_type, param_jsonObject) {
    import _root_.org.allbinary.gdevelop.json.event.builtin.GDLinkEvent.*

    val logUtil : LogUtil = LogUtil.getInstance()

    var target : String = scala.compiletime.uninitialized

    var includeConfig : Int = scala.compiletime.uninitialized

    var eventsGroupName : String = scala.compiletime.uninitialized

    var includeStart : Int = scala.compiletime.uninitialized

    var includeEnd : Int = scala.compiletime.uninitialized

    var linkWasInvalid : Boolean = scala.compiletime.uninitialized

    //Constructor
    {
        val `type` : String = param_type
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        val includeConfigFactory : GDIncludeConfigFactory = GDIncludeConfigFactory.getInstance()
        val includeJSONObject : JSONObject = jsonObject.getJSONObject(gdProjectStrings.INCLUDE)
        this.includeConfig = includeJSONObject.getInt(gdProjectStrings.INCLUDE_CONFIG)
        this.target = jsonObject.getString(gdProjectStrings.TARGET)
        if (this.includeConfig == includeConfigFactory.INCLUDE_ALL) {
            this.eventsGroupName = StringUtil.getInstance().NULL_STRING
        } else if (this.includeConfig == includeConfigFactory.INCLUDE_EVENTS_GROUP) {
            this.eventsGroupName = includeJSONObject.getString(gdProjectStrings.EVENTS_GROUP)
        } else {
            this.eventsGroupName = StringUtil.getInstance().NULL_STRING
            val commonStrings : CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, new Exception())
        }
        this.includeStart = 0
        this.includeEnd = 0
        this.linkWasInvalid = false
    }

}

object GDLinkEvent {
    export GDEvent.{*}
}


