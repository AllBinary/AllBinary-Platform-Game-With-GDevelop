/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDIdeLayout;

import jall;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDEditorSettings;
static import org_allbinary_gdevelop_json_GDProjectStrings;

class GDIdeLayout : JObjectBase
{
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDEditorSettings = org_allbinary_gdevelop_json_GDEditorSettings.GDEditorSettings;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    GDEditorSettings editorSettings;
    JSONArray objectsGroups;
    

    this(JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.editorSettings = new GDEditorSettings(jsonObject.getJSONObject(gdProjectStrings.EDITOR_SETTINGS));
        this.objectsGroups = jsonObject.getJSONArray(gdProjectStrings.OBJECT_GROUPS);
    }
}

