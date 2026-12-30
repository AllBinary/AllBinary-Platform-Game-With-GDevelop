/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.sprite;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.graphics.PointFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDPolygon2d {
    public final pointList : BasicArrayList = new BasicArrayListD();
    public function new(jsonArray : JSONArray) {
        final pointFactory : PointFactory = PointFactory.getInstance();
        final projectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        final size : Int = jsonArray.length();
        var jsonObject : JSONObject = null;
        for (index in 0...size) {
            jsonObject = jsonArray.getJSONObject(index);
            this.pointList.add(pointFactory.createXY(jsonObject.getInt(projectStrings.X), jsonObject.getInt(projectStrings.Y)));
        }
    }

}

