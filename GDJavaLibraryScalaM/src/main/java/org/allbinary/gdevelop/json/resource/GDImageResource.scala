/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.resource

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDImageResource(param_kind : String, param_jsonObject : JSONObject) extends GDResource(param_kind, param_jsonObject) {

    var smooth : Boolean = scala.compiletime.uninitialized

    //public final boolean alwaysLoaded;
    //Constructor
    {
        val kind : String = param_kind
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        //this.alwaysLoaded = jsonObject.getBoolean(gdProjectStrings.ALWAYS_LOADED);
        this.smooth = jsonObject.optBoolean(gdProjectStrings.SMOOTHED, false)
    }

}

object GDImageResource {
}


