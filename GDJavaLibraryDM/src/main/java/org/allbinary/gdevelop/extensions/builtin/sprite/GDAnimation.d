/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_sprite_GDAnimation;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_extensions_builtin_sprite_GDDirection;

class GDAnimation : JObjectBase
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDDirection = org_allbinary_gdevelop_extensions_builtin_sprite_GDDirection.GDDirection;
    string name;
    bool useMultipleDirections;
    BasicArrayList directionList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDAnimation()
{
    this.directionList = new BasicArrayListD();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDAnimation();
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(projectStrings.NAME);
        this.useMultipleDirections = jsonObject.getBoolean(projectStrings.USE_MULTIPLE_DIRECTIONS);
        JSONArray jsonArray = jsonObject.getJSONArray(projectStrings.DIRECTIONS);
        int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.directionList.add(new GDDirection(jsonArray.getJSONObject(index)));
        }
    }
}

