/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDBehavior : JObjectBase
{
    string name;
    string type;
    JSONObject@ jsonObject;
    

    GDBehavior@ jinit_GDBehavior(JSONObject@ jsonObject)
    {
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.type = jsonObject.getString(gdProjectStrings.TYPE);
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        @this.jsonObject = jsonObject;
        return this;
    }
}

