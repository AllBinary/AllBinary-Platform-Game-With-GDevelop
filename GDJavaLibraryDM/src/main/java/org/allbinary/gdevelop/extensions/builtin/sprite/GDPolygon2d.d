/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_builtin_sprite_GDPolygon2d;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;

class GDPolygon2d : JObjectBase
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    BasicArrayList pointList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDPolygon2d()
{
    this.pointList = new BasicArrayListD();
}
    

    this(JSONArray jsonArray)
    {
        this.jfields_GDPolygon2d();
        PointFactory pointFactory = PointFactory.getInstance();
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        int size = jsonArray.length();
        JSONObject jsonObject;
        for (int index = 0; index < size; index++) {
            jsonObject = jsonArray.getJSONObject(index);
            this.pointList.add(pointFactory.createXY(jsonObject.getInt(projectStrings.X), jsonObject.getInt(projectStrings.Y)));
        }
    }
}

