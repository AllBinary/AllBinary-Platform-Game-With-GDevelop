/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.allbinary.gdevelop.json.resource.GDResourceFactory
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDResourcesManager(param_jsonObject : JSONObject) {
    import _root_.org.allbinary.gdevelop.json.GDResourcesManager.{NULL_GDRESOURCEMANAGER as _, *}
    def NULL_GDRESOURCEMANAGER : GDResourcesManager = _root_.org.allbinary.gdevelop.json.GDResourcesManager.NULL_GDRESOURCEMANAGER

    val logUtil : LogUtil = LogUtil.getInstance()

    private val RESOURCES : String = "GDResources: "

    //    private final String RESOURCE_FOLDERS = "GDResourceFolders: ";
    val resourceList : BasicArrayList = new BasicArrayListD()

    //    public final BasicArrayList resourceFolderList = new BasicArrayListD();
    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        if (jsonObject eq JSONObject.NULL_JSONOBJECT) {
        } else {
            val commonStrings : CommonStrings = CommonStrings.getInstance()
            val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
            val resourceFactory : GDResourceFactory = GDResourceFactory.getInstance()
            val conditionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES)
            var size : Int = conditionJSONArray.length()
            var nextJSONObject : JSONObject = null

            {
                var index : Int = 0
                while (index < size) {
                    nextJSONObject = conditionJSONArray.getJSONObject(index)
                    this.resourceList.add(resourceFactory.create(nextJSONObject))
                    index += 1
                }
            }
            this.logUtil.putF(this.RESOURCES + this.resourceList.size(), this, commonStrings.CONSTRUCTOR)
        }
    }

}

object GDResourcesManager {
    val NULL_GDRESOURCEMANAGER : GDResourcesManager = new GDResourcesManager(JSONObject.NULL_JSONOBJECT)

}


