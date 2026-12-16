/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_sprite_GDSpriteObject;

import jall;
static import org_allbinary_gdevelop_json_GDObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_extensions_builtin_sprite_GDAnimation;

class GDSpriteObject : org_allbinary_gdevelop_json_GDObject.GDObject
{
    alias GDObject = org_allbinary_gdevelop_json_GDObject.GDObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDAnimation = org_allbinary_gdevelop_extensions_builtin_sprite_GDAnimation.GDAnimation;
    private BasicArrayList animationList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDSpriteObject()
{
    this.animationList = new BasicArrayListD();
}
    

    this(string type, JSONObject jsonObject)
    {
        super(type, jsonObject);
        this.jfields_GDSpriteObject();
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        JSONArray jsonArray = jsonObject.getJSONArray(projectStrings.ANIMATIONS);
        int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.animationList.add(new GDAnimation(jsonArray.getJSONObject(index)));
        }
    }
}

