/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.event.builtin

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.gdevelop.json.event.GDEvent
import _root_.org.allbinary.gdevelop.json.event.GDInstruction
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDStandardEvent(param_type : String, param_jsonObject : JSONObject) extends GDEvent(param_type, param_jsonObject) {
    import _root_.org.allbinary.gdevelop.json.event.builtin.GDStandardEvent.*

    val conditionList : BasicArrayList = new BasicArrayListD()

    val actionList : BasicArrayList = new BasicArrayListD()

    val eventList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val `type` : String = param_type
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        val eventFactory : GDEventFactory = GDEventFactory.getInstance()
        val conditionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.CONDITIIONS)
        var size : Int = conditionJSONArray.length()
        var nextJSONObject : JSONObject = null

        {
            var index : Int = 0
            while (index < size) {
                nextJSONObject = conditionJSONArray.getJSONObject(index)
                this.conditionList.add(new GDInstruction(nextJSONObject))
                index += 1
            }
        }
        val actionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.ACTIONS)
        size = actionJSONArray.length()

        {
            var index : Int = 0
            while (index < size) {
                nextJSONObject = actionJSONArray.getJSONObject(index)
                this.actionList.add(new GDInstruction(nextJSONObject))
                index += 1
            }
        }
        //Optional
        if (jsonObject.has(gdProjectStrings.EVENTS)) {
            val eventJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS)
            size = eventJSONArray.length()

            {
                var index : Int = 0
                while (index < size) {
                    nextJSONObject = eventJSONArray.getJSONObject(index)
                    this.eventList.add(eventFactory.create(nextJSONObject))
                    index += 1
                }
            }
        }
    }

}

object GDStandardEvent {
    export GDEvent.{*}
}


