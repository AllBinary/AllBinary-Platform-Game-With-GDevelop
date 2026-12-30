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

class GDAnimation {
    public final name : String;
    public final useMultipleDirections : Bool;
    public final directionList : BasicArrayList = new BasicArrayListD();
    public function new(jsonObject : JSONObject) {
        final projectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(projectStrings.NAME);
        this.useMultipleDirections = jsonObject.getBoolean(projectStrings.USE_MULTIPLE_DIRECTIONS);
        final jsonArray : JSONArray = jsonObject.getJSONArray(projectStrings.DIRECTIONS);
        final size : Int = jsonArray.length();
        for (index in 0...size) {
            this.directionList.add(new GDDirection(jsonArray.getJSONObject(index)));
        }
    }

}

