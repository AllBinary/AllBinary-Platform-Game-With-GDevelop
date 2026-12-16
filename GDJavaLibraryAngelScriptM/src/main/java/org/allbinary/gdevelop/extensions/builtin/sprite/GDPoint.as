/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

class GDPoint : JObjectBase
{
    LogUtil@ logUtil;
    string name;
    bool automatic;
    int x;
    int y;

    // Java field initializers run after the super constructor
    void jfields_GDPoint()
    {
    @this.logUtil = LogUtil::getInstance();
    
    
    
    
    }
    

    GDPoint@ jinit_GDPoint(JSONObject@ jsonObject)
    {
        this.jfields_GDPoint();
        GDProjectStrings@ projectStrings = GDProjectStrings::getInstance();
        this.name = jsonObject.getString(projectStrings.NAME);
        bool automatic = false;
        if (jsonObject.has(projectStrings.AUTOMATIC)) {
            automatic = jsonObject.getBoolean(projectStrings.AUTOMATIC);
        }
        this.automatic = automatic;
        this.x = jsonObject.getInt(projectStrings.X);
        this.y = jsonObject.getInt(projectStrings.Y);
        return this;
    }
}

