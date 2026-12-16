/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.event.builtin

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.gdevelop.json.event.GDEvent
import _root_.org.allbinary.gdevelop.json.event.GDExpression
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDGroupEvent(param_type : String, param_jsonObject : JSONObject) extends GDEvent(param_type, param_jsonObject) {
    import _root_.org.allbinary.gdevelop.json.event.builtin.GDGroupEvent.*

    var name : String = scala.compiletime.uninitialized

    var source : String = scala.compiletime.uninitialized

    // = 0;
    var creationTime : Int = scala.compiletime.uninitialized

    // = 74;
    var colorR : Int = scala.compiletime.uninitialized

    // = 176;
    var colorG : Int = scala.compiletime.uninitialized

    // = 228;
    var colorB : Int = scala.compiletime.uninitialized

    val parametersExpressionList : BasicArrayList = new BasicArrayListD()

    val eventList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val `type` : String = param_type
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        val eventFactory : GDEventFactory = GDEventFactory.getInstance()
        this.name = jsonObject.getString(gdProjectStrings.NAME)
        this.source = jsonObject.getString(gdProjectStrings.SOURCE)
        this.creationTime = jsonObject.getInt(gdProjectStrings.CREATION_TIME)
        this.colorR = jsonObject.getInt(gdProjectStrings.COLOR_R)
        this.colorG = jsonObject.getInt(gdProjectStrings.COLOR_G)
        this.colorB = jsonObject.getInt(gdProjectStrings.COLOR_B)
        val expressionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS)
        var size : Int = expressionJSONArray.length()
        var nextJSONObject : JSONObject = null

        {
            var index : Int = 0
            while (index < size) {
                this.parametersExpressionList.add(new GDExpression(expressionJSONArray.getString(index)))
                index += 1
            }
        }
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

object GDGroupEvent {
    export GDEvent.{*}
}


