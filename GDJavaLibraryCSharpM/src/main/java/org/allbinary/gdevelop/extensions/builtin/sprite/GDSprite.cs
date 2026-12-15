/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDProjectStrings = org.allbinary.gdevelop.json.GDProjectStrings;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.extensions.builtin.sprite;

public class GDSprite
{
    public readonly bool hasCustomCollisionMask;
    public readonly string imageAsString;
    public readonly BasicArrayList pointList = new BasicArrayListD();
    public readonly GDPoint originPoint;
    public readonly GDPoint centerPoint;
    public readonly BasicArrayList polygon2dList = new BasicArrayListD();
    public GDSprite(JSONObject jsonObject)
    {
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.hasCustomCollisionMask = jsonObject.getBoolean(projectStrings.HAS_CUSTOM_COLLISION_MASK);
        this.imageAsString = jsonObject.getString(projectStrings.IMAGE);
        JSONArray jsonArray = jsonObject.getJSONArray(projectStrings.POINTS);
        int size = jsonArray.length();
        for (int index_swtLocal0 = 0; index_swtLocal0 < size; index_swtLocal0++) {
            this.pointList.add(new GDPoint(jsonArray.getJSONObject(index_swtLocal0)));
        }
        this.originPoint = new GDPoint(jsonObject.getJSONObject(projectStrings.ORIGIN_POINTS));
        this.centerPoint = new GDPoint(jsonObject.getJSONObject(projectStrings.CENTER_POINTS));
        JSONArray polygon2dJSONArray = jsonObject.getJSONArray(projectStrings.CUSTOM_COLLISION_MASK);
        int size2 = polygon2dJSONArray.length();
        for (int index_swtLocal1 = 0; index_swtLocal1 < size2; index_swtLocal1++) {
            this.polygon2dList.add(new GDPolygon2d(polygon2dJSONArray.getJSONArray(index_swtLocal1)));
        }
    }

}

