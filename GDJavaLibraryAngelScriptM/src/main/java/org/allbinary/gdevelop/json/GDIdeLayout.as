/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDIdeLayout : JObjectBase
{
    GDEditorSettings@ editorSettings;
    JSONArray@ objectsGroups;
    

    GDIdeLayout@ jinit_GDIdeLayout(JSONObject@ jsonObject)
    {
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        @this.editorSettings = GDEditorSettings().jinit_GDEditorSettings(jsonObject.getJSONObject(gdProjectStrings.EDITOR_SETTINGS));
        @this.objectsGroups = jsonObject.getJSONArray(gdProjectStrings.OBJECT_GROUPS);
        return this;
    }
}

