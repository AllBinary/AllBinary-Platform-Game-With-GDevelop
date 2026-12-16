/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

class GDSpriteObject : GDObject
{
    BasicArrayList@ animationList_GDSpriteObject;

    // Java field initializers run after the super constructor
    void jfields_GDSpriteObject()
    {
    @this.animationList_GDSpriteObject = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDSpriteObject@ jinit_GDSpriteObject(string type, JSONObject@ jsonObject)
    {
        this.jinit_GDObject(type, jsonObject);
        this.jfields_GDSpriteObject();
        GDProjectStrings@ projectStrings = GDProjectStrings::getInstance();
        JSONArray@ jsonArray = jsonObject.getJSONArray(projectStrings.ANIMATIONS);
        int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.animationList_GDSpriteObject.add(GDAnimation().jinit_GDAnimation(jsonArray.getJSONObject(index)));
        }
        return this;
    }
}

