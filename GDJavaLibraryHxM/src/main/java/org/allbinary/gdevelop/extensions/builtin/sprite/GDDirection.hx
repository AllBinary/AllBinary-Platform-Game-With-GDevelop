/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.sprite;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDDirection {
    public final logUtil : LogUtil = LogUtil.getInstance();
    public final looping : Bool;
    public final timeBetweenFrames : Int;
    public final spriteList : BasicArrayList = new BasicArrayListD();
    public function new(jsonObject : JSONObject) {
        final projectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.looping = jsonObject.getBoolean(projectStrings.LOOPING);
        this.timeBetweenFrames = jsonObject.getInt(projectStrings.TIME_BETWEEN_FRAMES);
        final jsonArray : JSONArray = jsonObject.getJSONArray(projectStrings.SPRITES);
        final size : Int = jsonArray.length();
        for (index in 0...size) {
            this.spriteList.add(new GDSprite(jsonArray.getJSONObject(index)));
        }
    }

}

