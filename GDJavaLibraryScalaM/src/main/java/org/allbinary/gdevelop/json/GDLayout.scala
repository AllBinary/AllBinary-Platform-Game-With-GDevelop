/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.allbinary.gdevelop.json.event.GDEvent
import _root_.org.allbinary.gdevelop.json.event.builtin.GDEventFactory
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.graphics.color.BasicColorUtil
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDLayout(param_jsonObject : JSONObject) {

    val logUtil : LogUtil = LogUtil.getInstance()

    var name : String = scala.compiletime.uninitialized

    var basicColor : BasicColor = scala.compiletime.uninitialized

    var title : String = scala.compiletime.uninitialized

    //public final double oglZFar;
    var standardSortMethod : Boolean = scala.compiletime.uninitialized

    var stopSoundsOnStartup : Boolean = scala.compiletime.uninitialized

    var disableInputWhenNotFocused : Boolean = scala.compiletime.uninitialized

    val objectList : BasicArrayList = new BasicArrayListD()

    val initialInstanceList : BasicArrayList = new BasicArrayListD()

    val layerList : BasicArrayList = new BasicArrayListD()

    private val variableList : BasicArrayList = new BasicArrayListD()

    val behaviorContentList : BasicArrayList = new BasicArrayListD()

    val eventList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name = jsonObject.getString(gdProjectStrings.NAME)
        this.basicColor = BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.R), jsonObject.getInt(gdProjectStrings.G_V), jsonObject.getInt(gdProjectStrings.B), this.name)
        if (jsonObject.has(gdProjectStrings.TITLE)) {
            this.title = jsonObject.getString(gdProjectStrings.TITLE)
        } else {
            this.title = StringUtil.getInstance().EMPTY_STRING
        }
        //this.oglZNear = jsonObject.getDouble(gdProjectStrings.OGL_Z_NEAR);
        this.standardSortMethod = jsonObject.getBoolean(gdProjectStrings.STANDARD_SORT_METHOD)
        this.stopSoundsOnStartup = jsonObject.getBoolean(gdProjectStrings.STOP_SOUNDS_ON_STARTUP)
        this.disableInputWhenNotFocused = jsonObject.getBoolean(gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED)
        val objectFactory : GDObjectFactory = GDObjectFactory.getInstance()
        val objectJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.OBJECTS)
        var size : Int = objectJSONArray.length()
        var nextJSONObject : JSONObject = null

        {
            var index : Int = 0
            while (index < size) {
                nextJSONObject = objectJSONArray.getJSONObject(index)
                this.objectList.add(objectFactory.create(nextJSONObject))
                index += 1
            }
        }
        val initialInstancesJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES)
        size = initialInstancesJSONArray.length()

        {
            var index : Int = 0
            while (index < size) {
                nextJSONObject = initialInstancesJSONArray.getJSONObject(index)
                this.initialInstanceList.add(new GDInitialInstance(nextJSONObject))
                index += 1
            }
        }
        val variableJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.VARIABLES)
        size = variableJSONArray.length()

        {
            var index : Int = 0
            while (index < size) {
                this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index)))
                index += 1
            }
        }
        val layersJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.LAYERS)
        size = layersJSONArray.length()

        {
            var index : Int = 0
            while (index < size) {
                nextJSONObject = layersJSONArray.getJSONObject(index)
                this.layerList.add(new GDLayer(nextJSONObject))
                index += 1
            }
        }
        val behaviorsJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS_SHARED_DATA)
        size = behaviorsJSONArray.length()

        {
            var index : Int = 0
            while (index < size) {
                nextJSONObject = behaviorsJSONArray.getJSONObject(index)
                this.behaviorContentList.add(new GDBehavior(nextJSONObject))
                index += 1
            }
        }
        val eventFactory : GDEventFactory = GDEventFactory.getInstance()
        val eventJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS)
        size = eventJSONArray.length()
        var event : GDEvent = null

        {
            var index : Int = 0
            while (index < size) {
                event = eventFactory.create(eventJSONArray.getJSONObject(index))
                if (event ne GDEvent.NULL_GDEVENT) {
                    this.eventList.add(event)
                } else {
                    val commonStrings : CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, new Exception())
                }
                index += 1
            }
        }
    }

}

object GDLayout {
}


