/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDResourceFolder(param_jsonObject : JSONObject) {
    import _root_.org.allbinary.gdevelop.json.GDResourceFolder.{*}

    val logUtil : LogUtil = LogUtil.getInstance()

    var name : String = scala.compiletime.uninitialized

    val resourceList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name = jsonObject.getString(gdProjectStrings.NAME)
        val jsonArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES)
        val size : Int = jsonArray.length()
        var nextJSONObject : JSONObject = null

        {
            var index : Int = 0
            while (index < size) {
                nextJSONObject = jsonArray.getJSONObject(index)
                this.resourceList.add(nextJSONObject.getString(gdProjectStrings.NAME))
                index += 1
            }
        }
        val commonStrings : CommonStrings = CommonStrings.getInstance()
        this.logUtil.putF(GDResourceFolder.RESOURCES + this.resourceList.size(), this, commonStrings.CONSTRUCTOR)
    }

}

object GDResourceFolder {
    private val RESOURCES : String = "Resources: "

}


