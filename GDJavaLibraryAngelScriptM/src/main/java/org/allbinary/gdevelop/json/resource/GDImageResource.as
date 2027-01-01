/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

class GDImageResource : GDResource
{
    bool smooth;
    

    GDImageResource@ jinit_GDImageResource(string kind, JSONObject@ jsonObject)
    {
        this.jinit_GDResource(kind, jsonObject);
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.smooth = jsonObject.optBoolean(gdProjectStrings.SMOOTHED, false);
        return this;
    }
}

