/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.json.JSONArray
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDIdeLayout(param_jsonObject : JSONObject) {

    var editorSettings : GDEditorSettings = scala.compiletime.uninitialized

    var objectsGroups : JSONArray = scala.compiletime.uninitialized

    //Constructor
    {
        val jsonObject : JSONObject = param_jsonObject
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.editorSettings = new GDEditorSettings(jsonObject.getJSONObject(gdProjectStrings.EDITOR_SETTINGS))
        this.objectsGroups = jsonObject.getJSONArray(gdProjectStrings.OBJECT_GROUPS)
    }

}

object GDIdeLayout {
}


