/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_sprite_GDSprite;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_extensions_builtin_sprite_GDPoint;
static import org_allbinary_gdevelop_extensions_builtin_sprite_GDPolygon2d;

class GDSprite : JObjectBase
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDPoint = org_allbinary_gdevelop_extensions_builtin_sprite_GDPoint.GDPoint;
    alias GDPolygon2d = org_allbinary_gdevelop_extensions_builtin_sprite_GDPolygon2d.GDPolygon2d;
    bool hasCustomCollisionMask;
    string imageAsString;
    BasicArrayList pointList;
    GDPoint originPoint;
    GDPoint centerPoint;
    BasicArrayList polygon2dList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDSprite()
{
    this.pointList = new BasicArrayListD();
    this.polygon2dList = new BasicArrayListD();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDSprite();
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.hasCustomCollisionMask = jsonObject.getBoolean(projectStrings.HAS_CUSTOM_COLLISION_MASK);
        this.imageAsString = jsonObject.getString(projectStrings.IMAGE);
        JSONArray jsonArray = jsonObject.getJSONArray(projectStrings.POINTS);
        int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.pointList.add(new GDPoint(jsonArray.getJSONObject(index)));
        }
        this.originPoint = new GDPoint(jsonObject.getJSONObject(projectStrings.ORIGIN_POINTS));
        this.centerPoint = new GDPoint(jsonObject.getJSONObject(projectStrings.CENTER_POINTS));
        JSONArray polygon2dJSONArray = jsonObject.getJSONArray(projectStrings.CUSTOM_COLLISION_MASK);
        int size2 = polygon2dJSONArray.length();
        for (int index = 0; index < size2; index++) {
            this.polygon2dList.add(new GDPolygon2d(polygon2dJSONArray.getJSONArray(index)));
        }
    }
}

