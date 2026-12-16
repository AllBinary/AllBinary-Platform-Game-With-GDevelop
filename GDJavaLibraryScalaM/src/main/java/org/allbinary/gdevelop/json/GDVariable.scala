/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.util.ABHashMap
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDVariable(param_jsonObject : JSONObject) {

    var `type` : String = scala.compiletime.uninitialized

    var string : String = scala.compiletime.uninitialized

    var value : Double = scala.compiletime.uninitialized

    var boolValue : Boolean = scala.compiletime.uninitialized

    val childVariableMap : ABHashMap[String, GDVariable] = new ABHashMap[String, GDVariable]()

    val childVariableList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        val typeFactory : GDTypeFactory = GDTypeFactory.getInstance()
        this.`type` = typeFactory.get(jsonObject.getString(gdProjectStrings.TYPE))
        var string : String = null
        var value : Double = 0.0
        var boolValue : Boolean = false
        if (typeFactory.isPrimitive(this.`type`)) {
            if (this.`type` eq typeFactory.STRING) {
                string = jsonObject.getString(gdProjectStrings.VALUE)
                value = (0).toDouble
                boolValue = false
            } else if (this.`type` eq typeFactory.NUMBER) {
                string = StringUtil.getInstance().EMPTY_STRING
                value = jsonObject.getDouble(gdProjectStrings.VALUE)
                boolValue = false
            } else if (this.`type` eq typeFactory.BOOLEAN) {
                string = StringUtil.getInstance().EMPTY_STRING
                value = (0).toDouble
                boolValue = jsonObject.getBoolean(gdProjectStrings.VALUE)
            } else {
                string = StringUtil.getInstance().EMPTY_STRING
                value = (0).toDouble
                boolValue = false
            }
        } else {
            string = StringUtil.getInstance().EMPTY_STRING
            value = (0).toDouble
            boolValue = false
            if (jsonObject.has(gdProjectStrings.CHILDREN)) {
                val variableJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.CHILDREN)
                val size : Int = variableJSONArray.length()
                var childJSONObject : JSONObject = null

                {
                    var index : Int = 0
                    while (index < size) {
                        childJSONObject = variableJSONArray.getJSONObject(index)
                        if (this.`type` eq typeFactory.STRUCTURE) {
                            this.childVariableMap.put(childJSONObject.getString(gdProjectStrings.NAME), new GDVariable(childJSONObject))
                        } else if (this.`type` eq typeFactory.ARRAY) {
                            this.childVariableList.add(new GDVariable(childJSONObject))
                        }
                        index += 1
                    }
                }
            }
        }
        this.string = string
        this.value = value
        this.boolValue = boolValue
    }

}

object GDVariable {
}


