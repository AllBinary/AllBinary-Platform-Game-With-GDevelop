/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.sprite

import _root_.org.allbinary.gdevelop.json.GDObject
import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDSpriteObject(param_type : String, param_jsonObject : JSONObject) extends GDObject(param_type, param_jsonObject) {

    private val animationList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val `type` : String = param_type
        val jsonObject : JSONObject = param_jsonObject
        val projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        val jsonArray : JSONArray = jsonObject.getJSONArray(projectStrings.ANIMATIONS)
        val size : Int = jsonArray.length()

        {
            var index : Int = 0
            while (index < size) {
                this.animationList.add(new GDAnimation(jsonArray.getJSONObject(index)))
                index += 1
            }
        }
    }

}

object GDSpriteObject {
}


