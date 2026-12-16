/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDCamera(param_jsonObject : JSONObject) {

    var defaultSize : Boolean = scala.compiletime.uninitialized

    var defaultViewport : Boolean = scala.compiletime.uninitialized

    var x1 : Double = scala.compiletime.uninitialized

    var y1 : Double = scala.compiletime.uninitialized

    var x2 : Double = scala.compiletime.uninitialized

    var y2 : Double = scala.compiletime.uninitialized

    var width : Double = scala.compiletime.uninitialized

    var height : Double = scala.compiletime.uninitialized

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.defaultSize = jsonObject.getBoolean(gdProjectStrings.DEFAULT_SIZE)
        this.defaultViewport = jsonObject.getBoolean(gdProjectStrings.DEFAULT_VIEWPORT)
        this.width = jsonObject.getDouble(gdProjectStrings.WIDTH)
        this.height = jsonObject.getDouble(gdProjectStrings.HEIGHT)
        this.x1 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_LEFT)
        this.y1 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_TOP)
        this.x2 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_RIGHT)
        this.y2 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_BOTTOM)
    }

}

object GDCamera {
}


