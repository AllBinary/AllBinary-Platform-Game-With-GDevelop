/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDBehavior(param_jsonObject : JSONObject) {

    var name : String = scala.compiletime.uninitialized

    var `type` : String = scala.compiletime.uninitialized

    var jsonObject : JSONObject = scala.compiletime.uninitialized

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.`type` = jsonObject.getString(gdProjectStrings.TYPE)
        this.name = jsonObject.getString(gdProjectStrings.NAME)
        this.jsonObject = jsonObject
    }

}

object GDBehavior {
}


