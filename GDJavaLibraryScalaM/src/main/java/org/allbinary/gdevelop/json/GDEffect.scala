/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.allbinary.util.ABHashMap
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDEffect(param_jsonObject : JSONObject) {

    var name : String = scala.compiletime.uninitialized

    var effectType : String = scala.compiletime.uninitialized

    val doubleParameterMap : ABHashMap[String, _root_.java.lang.Double] = new ABHashMap[String, _root_.java.lang.Double]()

    val stringParameterMap : ABHashMap[String, String] = new ABHashMap[String, String]()

    val booleanParameterMap : ABHashMap[String, _root_.java.lang.Boolean] = new ABHashMap[String, _root_.java.lang.Boolean]()

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name = jsonObject.getString(gdProjectStrings.NAME)
        this.effectType = jsonObject.getString(gdProjectStrings.EFFECT_TYPE)
    }

}

object GDEffect {
}


