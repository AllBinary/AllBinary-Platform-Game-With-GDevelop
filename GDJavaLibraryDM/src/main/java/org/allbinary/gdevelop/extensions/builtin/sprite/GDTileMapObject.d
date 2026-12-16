/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_sprite_GDTileMapObject;

import jall;
static import org_allbinary_gdevelop_json_GDObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_extensions_builtin_sprite_GDContent;

class GDTileMapObject : org_allbinary_gdevelop_json_GDObject.GDObject
{
    alias GDObject = org_allbinary_gdevelop_json_GDObject.GDObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDContent = org_allbinary_gdevelop_extensions_builtin_sprite_GDContent.GDContent;
    private GDContent content;
    

    this(string type, JSONObject jsonObject)
    {
        super(type, jsonObject);
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        JSONObject contentJSONObject = jsonObject.getJSONObject(projectStrings.CONTENT);
        this.content = new GDContent(contentJSONObject);
    }
}

