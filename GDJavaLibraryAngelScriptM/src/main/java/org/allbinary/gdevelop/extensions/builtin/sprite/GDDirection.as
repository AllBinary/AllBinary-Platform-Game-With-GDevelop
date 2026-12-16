/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

class GDDirection : JObjectBase
{
    LogUtil@ logUtil;
    bool looping;
    int timeBetweenFrames;
    BasicArrayList@ spriteList;

    // Java field initializers run after the super constructor
    void jfields_GDDirection()
    {
    @this.logUtil = LogUtil::getInstance();
    
    
    @this.spriteList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDDirection@ jinit_GDDirection(JSONObject@ jsonObject)
    {
        this.jfields_GDDirection();
        GDProjectStrings@ projectStrings = GDProjectStrings::getInstance();
        this.looping = jsonObject.getBoolean(projectStrings.LOOPING);
        this.timeBetweenFrames = jsonObject.getInt(projectStrings.TIME_BETWEEN_FRAMES);
        JSONArray@ jsonArray = jsonObject.getJSONArray(projectStrings.SPRITES);
        int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.spriteList.add(GDSprite().jinit_GDSprite(jsonArray.getJSONObject(index)));
        }
        return this;
    }
}

