/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.resource

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDAudioResource(param_kind : String, param_jsonObject : JSONObject) extends GDResource(param_kind, param_jsonObject) {

    var preloadAsSound : Boolean = scala.compiletime.uninitialized

    var preloadAsMusic : Boolean = scala.compiletime.uninitialized

    //Constructor
    {
        val kind : String = param_kind
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.preloadAsSound = jsonObject.has(gdProjectStrings.PRELOAD_AS_SOUND) && jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_SOUND)
        this.preloadAsMusic = jsonObject.has(gdProjectStrings.PRELOAD_AS_MUSIC) && jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_MUSIC)
    }

}

object GDAudioResource {
}


