/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.event

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDInstruction(param_jsonObject : JSONObject) {

    var typeValue : String = scala.compiletime.uninitialized

    //public final boolean inverted;
    val parametersExpressionList : BasicArrayList = new BasicArrayListD()

    //originalInstruction?
    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        val typeJSONObject : JSONObject = jsonObject.getJSONObject(gdProjectStrings.TYPE)
        this.typeValue = typeJSONObject.getString(gdProjectStrings.VALUE)
        //this.inverted = typeJSONObject.getBoolean(gdProjectStrings.INVERTED);
        val expressionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS)
        var size : Int = expressionJSONArray.length()

        {
            var index : Int = 0
            while (index < size) {
                this.parametersExpressionList.add(new GDExpression(expressionJSONArray.getString(index)))
                index += 1
            }
        }
    }

}

object GDInstruction {
}


