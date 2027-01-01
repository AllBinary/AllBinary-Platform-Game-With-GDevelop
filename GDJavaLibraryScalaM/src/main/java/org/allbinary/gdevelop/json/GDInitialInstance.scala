/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.allbinary.util.ABHashMap
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDInitialInstance(param_jsonObject : JSONObject) {

    val numberPropertiesMap : ABHashMap[String, _root_.java.lang.Double] = new ABHashMap[String, _root_.java.lang.Double]()

    val stringPropertiesMap : ABHashMap[String, String] = new ABHashMap[String, String]()

    var name : String = scala.compiletime.uninitialized

    var x : Double = scala.compiletime.uninitialized

    var y : Double = scala.compiletime.uninitialized

    var angle : Double = scala.compiletime.uninitialized

    var zOrder : Int = scala.compiletime.uninitialized

    var layer : String = scala.compiletime.uninitialized

    var personalizedSize : Boolean = scala.compiletime.uninitialized

    var width : Double = scala.compiletime.uninitialized

    var height : Double = scala.compiletime.uninitialized

    val initialVariableList : BasicArrayList = new BasicArrayListD()

    //public final boolean locked;
    var persistentUuid : String = scala.compiletime.uninitialized

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name = jsonObject.getString(gdProjectStrings.NAME)
        this.x = jsonObject.getDouble(gdProjectStrings.X)
        this.y = jsonObject.getDouble(gdProjectStrings.Y)
        this.angle = jsonObject.getDouble(gdProjectStrings.ANGLE)
        this.zOrder = jsonObject.getInt(gdProjectStrings.Z_ORDER)
        this.personalizedSize = jsonObject.getBoolean(gdProjectStrings.CUSTOM_SIZE)
        this.layer = jsonObject.getString(gdProjectStrings.LAYER)
        // Instances that inherit their model size can omit both dimensions.
        this.width = (if (this.personalizedSize || jsonObject.has(gdProjectStrings.WIDTH)) jsonObject.getDouble(gdProjectStrings.WIDTH) else 0)
        this.height = (if (this.personalizedSize || jsonObject.has(gdProjectStrings.HEIGHT)) jsonObject.getDouble(gdProjectStrings.HEIGHT) else 0)
        //this.locked = jsonObject.getBoolean(gdProjectStrings.LOCKED);
        this.persistentUuid = (if (jsonObject.has(gdProjectStrings.PERSISTED_UUID)) jsonObject.getString(gdProjectStrings.PERSISTED_UUID) else "")
        val numberPropertiesJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.NUMBER_PROPERTIES)
        var size : Int = numberPropertiesJSONArray.length()
        var nextJSONObject : JSONObject = null
        var name : String = null
        var valueAsDouble : _root_.java.lang.Double = null

        {
            var index : Int = 0
            while (index < size) {
                nextJSONObject = numberPropertiesJSONArray.getJSONObject(index)
                name = nextJSONObject.getString(gdProjectStrings.NAME)
                valueAsDouble = nextJSONObject.getDouble(gdProjectStrings.VALUE)
                this.numberPropertiesMap.put(name, valueAsDouble)
                index += 1
            }
        }
        val stringPropertiesJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.STRING_PROPERTIES)
        size = stringPropertiesJSONArray.length()
        var value : String = null

        {
            var index : Int = 0
            while (index < size) {
                nextJSONObject = stringPropertiesJSONArray.getJSONObject(index)
                name = nextJSONObject.getString(gdProjectStrings.NAME)
                value = nextJSONObject.getString(gdProjectStrings.VALUE)
                this.stringPropertiesMap.put(name, value)
                index += 1
            }
        }
        val variableJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.INITIAL_VARIABLE)
        size = variableJSONArray.length()

        {
            var index : Int = 0
            while (index < size) {
                this.initialVariableList.add(new GDVariable(variableJSONArray.getJSONObject(index)))
                index += 1
            }
        }
    }

}

object GDInitialInstance {
}


