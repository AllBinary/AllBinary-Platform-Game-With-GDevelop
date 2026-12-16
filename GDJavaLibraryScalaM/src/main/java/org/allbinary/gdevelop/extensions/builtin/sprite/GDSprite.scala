/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.sprite

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDSprite(param_jsonObject : JSONObject) {

    var hasCustomCollisionMask : Boolean = scala.compiletime.uninitialized

    var imageAsString : String = scala.compiletime.uninitialized

    val pointList : BasicArrayList = new BasicArrayListD()

    var originPoint : GDPoint = scala.compiletime.uninitialized

    var centerPoint : GDPoint = scala.compiletime.uninitialized

    val polygon2dList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.hasCustomCollisionMask = jsonObject.getBoolean(projectStrings.HAS_CUSTOM_COLLISION_MASK)
        this.imageAsString = jsonObject.getString(projectStrings.IMAGE)
        val jsonArray : JSONArray = jsonObject.getJSONArray(projectStrings.POINTS)
        val size : Int = jsonArray.length()

        {
            var index : Int = 0
            while (index < size) {
                this.pointList.add(new GDPoint(jsonArray.getJSONObject(index)))
                index += 1
            }
        }
        this.originPoint = new GDPoint(jsonObject.getJSONObject(projectStrings.ORIGIN_POINTS))
        this.centerPoint = new GDPoint(jsonObject.getJSONObject(projectStrings.CENTER_POINTS))
        val polygon2dJSONArray : JSONArray = jsonObject.getJSONArray(projectStrings.CUSTOM_COLLISION_MASK)
        val size2 : Int = polygon2dJSONArray.length()

        {
            var index : Int = 0
            while (index < size2) {
                this.polygon2dList.add(new GDPolygon2d(polygon2dJSONArray.getJSONArray(index)))
                index += 1
            }
        }
    }

}

object GDSprite {
}


