/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.sprite;

import org.allbinary.gdevelop.json.GDObject;
import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDSpriteObject extends GDObject {
    private final animationList : BasicArrayList;
    public function new(type : String, jsonObject : JSONObject) {
        super(type, jsonObject);
        this.animationList = new BasicArrayListD();
        final projectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        final jsonArray : JSONArray = jsonObject.getJSONArray(projectStrings.ANIMATIONS);
        final size : Int = jsonArray.length();
        for (index in 0...size) {
            this.animationList.add(new GDAnimation(jsonArray.getJSONObject(index)));
        }
    }

}

