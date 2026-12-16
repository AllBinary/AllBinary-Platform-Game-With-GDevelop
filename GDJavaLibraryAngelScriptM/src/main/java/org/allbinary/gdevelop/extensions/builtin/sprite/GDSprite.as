/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

class GDSprite : JObjectBase
{
    bool hasCustomCollisionMask;
    string imageAsString;
    BasicArrayList@ pointList;
    GDPoint@ originPoint;
    GDPoint@ centerPoint;
    BasicArrayList@ polygon2dList;

    // Java field initializers run after the super constructor
    void jfields_GDSprite()
    {
    
    
    @this.pointList = BasicArrayListD().jinit_BasicArrayListD();
    
    
    @this.polygon2dList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDSprite@ jinit_GDSprite(JSONObject@ jsonObject)
    {
        this.jfields_GDSprite();
        GDProjectStrings@ projectStrings = GDProjectStrings::getInstance();
        this.hasCustomCollisionMask = jsonObject.getBoolean(projectStrings.HAS_CUSTOM_COLLISION_MASK);
        this.imageAsString = jsonObject.getString(projectStrings.IMAGE);
        JSONArray@ jsonArray = jsonObject.getJSONArray(projectStrings.POINTS);
        int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.pointList.add(GDPoint().jinit_GDPoint(jsonArray.getJSONObject(index)));
        }
        @this.originPoint = GDPoint().jinit_GDPoint(jsonObject.getJSONObject(projectStrings.ORIGIN_POINTS));
        @this.centerPoint = GDPoint().jinit_GDPoint(jsonObject.getJSONObject(projectStrings.CENTER_POINTS));
        JSONArray@ polygon2dJSONArray = jsonObject.getJSONArray(projectStrings.CUSTOM_COLLISION_MASK);
        int size2 = polygon2dJSONArray.length();
        for (int index = 0; index < size2; index++) {
            this.polygon2dList.add(GDPolygon2d().jinit_GDPolygon2d(polygon2dJSONArray.getJSONArray(index)));
        }
        return this;
    }
}

