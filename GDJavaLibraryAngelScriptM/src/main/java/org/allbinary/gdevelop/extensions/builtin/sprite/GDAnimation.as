/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

class GDAnimation : JObjectBase
{
    string name;
    bool useMultipleDirections;
    BasicArrayList@ directionList;

    // Java field initializers run after the super constructor
    void jfields_GDAnimation()
    {
    
    
    @this.directionList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDAnimation@ jinit_GDAnimation(JSONObject@ jsonObject)
    {
        this.jfields_GDAnimation();
        GDProjectStrings@ projectStrings = GDProjectStrings::getInstance();
        this.name = jsonObject.getString(projectStrings.NAME);
        this.useMultipleDirections = jsonObject.getBoolean(projectStrings.USE_MULTIPLE_DIRECTIONS);
        JSONArray@ jsonArray = jsonObject.getJSONArray(projectStrings.DIRECTIONS);
        int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.directionList.add(GDDirection().jinit_GDDirection(jsonArray.getJSONObject(index)));
        }
        return this;
    }
}

