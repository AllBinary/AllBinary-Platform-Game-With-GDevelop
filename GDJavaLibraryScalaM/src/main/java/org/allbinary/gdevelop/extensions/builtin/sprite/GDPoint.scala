/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.sprite

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDPoint(param_jsonObject : JSONObject) {

    val logUtil : LogUtil = LogUtil.getInstance()

    var name : String = scala.compiletime.uninitialized

    var automatic : Boolean = scala.compiletime.uninitialized

    var x : Int = scala.compiletime.uninitialized

    var y : Int = scala.compiletime.uninitialized

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name = jsonObject.getString(projectStrings.NAME)
        //logUtil.put(jsonObject.toString(3), this, "GDPoint");
        var automatic : Boolean = false
        if (jsonObject.has(projectStrings.AUTOMATIC)) {
            automatic = jsonObject.getBoolean(projectStrings.AUTOMATIC)
        }
        this.automatic = automatic
        this.x = jsonObject.getInt(projectStrings.X)
        this.y = jsonObject.getInt(projectStrings.Y)
    }

}

object GDPoint {
}


