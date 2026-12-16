/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.sprite

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.graphics.PointFactory
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDPolygon2d(param_jsonArray : JSONArray) {

    val pointList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val jsonArray : JSONArray = param_jsonArray
        val pointFactory : PointFactory = PointFactory.getInstance()
        val projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        val size : Int = jsonArray.length()
        var jsonObject : JSONObject = null

        {
            var index : Int = 0
            while (index < size) {
                jsonObject = jsonArray.getJSONObject(index)
                this.pointList.add(pointFactory.createXY(jsonObject.getInt(projectStrings.X), jsonObject.getInt(projectStrings.Y)))
                index += 1
            }
        }
    }

}

object GDPolygon2d {
}


