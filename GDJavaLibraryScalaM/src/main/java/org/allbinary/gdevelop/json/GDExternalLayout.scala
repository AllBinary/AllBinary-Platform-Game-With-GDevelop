/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDExternalLayout(param_jsonObject : JSONObject) {

    var name : String = scala.compiletime.uninitialized

    val initialInstanceList : BasicArrayList = new BasicArrayListD()

    //public final EditorSettings editorSettings;
    var associatedLayout : String = scala.compiletime.uninitialized

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name = jsonObject.getString(gdProjectStrings.NAME)
        val initialInstancesJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES)
        val size : Int = initialInstancesJSONArray.length()
        var nextJSONObject : JSONObject = null

        {
            var index : Int = 0
            while (index < size) {
                nextJSONObject = initialInstancesJSONArray.getJSONObject(index)
                this.initialInstanceList.add(new GDInitialInstance(nextJSONObject))
                index += 1
            }
        }
        this.associatedLayout = jsonObject.getString(gdProjectStrings.ASSOCIATED_LAYOUT)
    }

}

object GDExternalLayout {
}


