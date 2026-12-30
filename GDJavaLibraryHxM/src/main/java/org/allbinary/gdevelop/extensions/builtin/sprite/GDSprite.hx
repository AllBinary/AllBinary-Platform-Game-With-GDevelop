/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.sprite;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDSprite {
    public final hasCustomCollisionMask : Bool;
    public final imageAsString : String;
    public final pointList : BasicArrayList = new BasicArrayListD();
    public final originPoint : GDPoint;
    public final centerPoint : GDPoint;
    public final polygon2dList : BasicArrayList = new BasicArrayListD();
    public function new(jsonObject : JSONObject) {
        final projectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.hasCustomCollisionMask = jsonObject.getBoolean(projectStrings.HAS_CUSTOM_COLLISION_MASK);
        this.imageAsString = jsonObject.getString(projectStrings.IMAGE);
        final jsonArray : JSONArray = jsonObject.getJSONArray(projectStrings.POINTS);
        final size : Int = jsonArray.length();
        for (index in 0...size) {
            this.pointList.add(new GDPoint(jsonArray.getJSONObject(index)));
        }
        this.originPoint = new GDPoint(jsonObject.getJSONObject(projectStrings.ORIGIN_POINTS));
        this.centerPoint = new GDPoint(jsonObject.getJSONObject(projectStrings.CENTER_POINTS));
        final polygon2dJSONArray : JSONArray = jsonObject.getJSONArray(projectStrings.CUSTOM_COLLISION_MASK);
        final size2 : Int = polygon2dJSONArray.length();
        for (index in 0...size2) {
            this.polygon2dList.add(new GDPolygon2d(polygon2dJSONArray.getJSONArray(index)));
        }
    }

}

