/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.sprite

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDAnimation(param_jsonObject : JSONObject) {

    var name : String = scala.compiletime.uninitialized

    var useMultipleDirections : Boolean = scala.compiletime.uninitialized

    val directionList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name = jsonObject.getString(projectStrings.NAME)
        this.useMultipleDirections = jsonObject.getBoolean(projectStrings.USE_MULTIPLE_DIRECTIONS)
        val jsonArray : JSONArray = jsonObject.getJSONArray(projectStrings.DIRECTIONS)
        val size : Int = jsonArray.length()

        {
            var index : Int = 0
            while (index < size) {
                this.directionList.add(new GDDirection(jsonArray.getJSONObject(index)))
                index += 1
            }
        }
    }

}

object GDAnimation {
}


