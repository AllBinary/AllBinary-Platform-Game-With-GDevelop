/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

class GDPolygon2d : JObjectBase
{
    BasicArrayList@ pointList;

    // Java field initializers run after the super constructor
    void jfields_GDPolygon2d()
    {
    @this.pointList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDPolygon2d@ jinit_GDPolygon2d(JSONArray@ jsonArray)
    {
        this.jfields_GDPolygon2d();
        PointFactory@ pointFactory = PointFactory::getInstance();
        GDProjectStrings@ projectStrings = GDProjectStrings::getInstance();
        int size = jsonArray.length();
        JSONObject@ jsonObject;
        for (int index = 0; index < size; index++) {
            @jsonObject = jsonArray.getJSONObject(index);
            this.pointList.add(pointFactory.createXY(jsonObject.getInt(projectStrings.X), jsonObject.getInt(projectStrings.Y)));
        }
        return this;
    }
}

