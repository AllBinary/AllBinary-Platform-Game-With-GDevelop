/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.sprite

import _root_.org.allbinary.gdevelop.json.GDObject
import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDTileMapObject(param_type : String, param_jsonObject : JSONObject) extends GDObject(param_type, param_jsonObject) {

    private var content : GDContent = scala.compiletime.uninitialized

    //Constructor
    {
        val `type` : String = param_type
        val jsonObject : JSONObject = param_jsonObject
        val projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        val contentJSONObject : JSONObject = jsonObject.getJSONObject(projectStrings.CONTENT)
        this.content = new GDContent(contentJSONObject)
    }

}

object GDTileMapObject {
}


