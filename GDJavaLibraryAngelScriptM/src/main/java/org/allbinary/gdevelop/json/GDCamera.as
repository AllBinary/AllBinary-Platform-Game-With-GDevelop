/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDCamera : JObjectBase
{
    bool defaultSize;
    bool defaultViewport;
    double x1;
    double y1;
    double x2;
    double y2;
    double width;
    double height;
    

    GDCamera@ jinit_GDCamera(JSONObject@ jsonObject)
    {
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.defaultSize = jsonObject.getBoolean(gdProjectStrings.DEFAULT_SIZE);
        this.defaultViewport = jsonObject.getBoolean(gdProjectStrings.DEFAULT_VIEWPORT);
        this.width = jsonObject.getDouble(gdProjectStrings.WIDTH);
        this.height = jsonObject.getDouble(gdProjectStrings.HEIGHT);
        this.x1 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_LEFT);
        this.y1 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_TOP);
        this.x2 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_RIGHT);
        this.y2 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_BOTTOM);
        return this;
    }
}

