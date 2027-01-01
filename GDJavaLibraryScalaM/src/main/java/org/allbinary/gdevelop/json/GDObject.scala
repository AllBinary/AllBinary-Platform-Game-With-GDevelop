/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDObject(param_type : String, param_jsonObject : JSONObject) {

    var jsonObject : JSONObject = scala.compiletime.uninitialized

    var `type` : String = scala.compiletime.uninitialized

    var name : String = scala.compiletime.uninitialized

    var tags : String = scala.compiletime.uninitialized

    val variableList : BasicArrayList = new BasicArrayListD()

    val effectsList : BasicArrayList = new BasicArrayListD()

    val behaviorContentList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val `type` : String = param_type
        val jsonObject : JSONObject = param_jsonObject
        this.jsonObject = jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.`type` = `type`
        this.name = jsonObject.getString(gdProjectStrings.NAME)
        if (jsonObject.has(gdProjectStrings.TAGS)) {
            this.tags = jsonObject.getString(gdProjectStrings.TAGS)
        } else {
            this.tags = StringUtil.getInstance().EMPTY_STRING
        }
        val variableJSONArray : JSONArray = (if (jsonObject.has(gdProjectStrings.VARIABLES)) jsonObject.getJSONArray(gdProjectStrings.VARIABLES) else new JSONArray())
        var size : Int = variableJSONArray.length()

        {
            var index : Int = 0
            while (index < size) {
                this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index)))
                index += 1
            }
        }
        if (jsonObject.has(gdProjectStrings.EFFECTS)) {
            val effectsJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.EFFECTS)
            size = effectsJSONArray.length()

            {
                var index : Int = 0
                while (index < size) {
                    this.effectsList.add(new GDEffect(effectsJSONArray.getJSONObject(index)))
                    index += 1
                }
            }
        }
        val behaviorsJSONArray : JSONArray = (if (jsonObject.has(gdProjectStrings.BEHAVIORS)) jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS) else new JSONArray())
        size = behaviorsJSONArray.length()

        {
            var index : Int = 0
            while (index < size) {
                this.behaviorContentList.add(new GDBehavior(behaviorsJSONArray.getJSONObject(index)))
                index += 1
            }
        }
    }

}

object GDObject {
}


