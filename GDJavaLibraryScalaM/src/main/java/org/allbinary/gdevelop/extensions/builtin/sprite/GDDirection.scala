/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.sprite

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDDirection(param_jsonObject : JSONObject) {

    val logUtil : LogUtil = LogUtil.getInstance()

    var looping : Boolean = scala.compiletime.uninitialized

    var timeBetweenFrames : Int = scala.compiletime.uninitialized

    val spriteList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.looping = jsonObject.getBoolean(projectStrings.LOOPING)
        this.timeBetweenFrames = jsonObject.getInt(projectStrings.TIME_BETWEEN_FRAMES)
        //logUtil.put(jsonObject.toString(3), this, "GDirection");
        val jsonArray : JSONArray = jsonObject.getJSONArray(projectStrings.SPRITES)
        val size : Int = jsonArray.length()

        {
            var index : Int = 0
            while (index < size) {
                this.spriteList.add(new GDSprite(jsonArray.getJSONObject(index)))
                index += 1
            }
        }
    }

}

object GDDirection {
}


