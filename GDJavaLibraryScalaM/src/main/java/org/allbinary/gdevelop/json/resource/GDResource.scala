/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.resource

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDResource(param_kind : String, param_jsonObject : JSONObject) {

    var kind : String = scala.compiletime.uninitialized

    var name : String = scala.compiletime.uninitialized

    var metadata : String = scala.compiletime.uninitialized

    var originName : String = scala.compiletime.uninitialized

    var originIdentifier : String = scala.compiletime.uninitialized

    var userAdded : Boolean = scala.compiletime.uninitialized

    var fileAsString : String = scala.compiletime.uninitialized

    //Constructor
    {
        val kind : String = param_kind
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.kind = kind
        this.name = jsonObject.getString(gdProjectStrings.NAME)
        this.metadata = jsonObject.getString(gdProjectStrings.METADATA)
        this.userAdded = jsonObject.getBoolean(gdProjectStrings.USER_ADDED)
        if (jsonObject.has(gdProjectStrings.ORIGIN)) {
            val originJSONObject : JSONObject = jsonObject.getJSONObject(gdProjectStrings.ORIGIN)
            this.originName = originJSONObject.getString(gdProjectStrings.NAME)
            this.originIdentifier = originJSONObject.getString(gdProjectStrings.IDENTIFIER)
        } else {
            this.originName = StringUtil.getInstance().NULL_STRING
            this.originIdentifier = StringUtil.getInstance().NULL_STRING
        }
        this.fileAsString = jsonObject.getString(gdProjectStrings.FILE)
    }

}

object GDResource {
}


