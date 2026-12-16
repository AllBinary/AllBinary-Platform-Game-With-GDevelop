/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDCommentEvent : GDEvent
{
    int r;
    int g;
    int b;
    int textR;
    int textG;
    int textB;
    string comment1;
    string comment2;
    

    GDCommentEvent@ jinit_GDCommentEvent(string type, JSONObject@ jsonObject)
    {
        this.jinit_GDEvent(type, jsonObject);
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        JSONObject@ colorJSONObject = jsonObject.getJSONObject(gdProjectStrings.COLOR);
        this.r = colorJSONObject.getInt(gdProjectStrings.R);
        this.g = colorJSONObject.getInt(gdProjectStrings.G);
        this.b = colorJSONObject.getInt(gdProjectStrings.B);
        this.textR = colorJSONObject.getInt(gdProjectStrings.TEXT_R);
        this.textG = colorJSONObject.getInt(gdProjectStrings.TEXT_G);
        this.textB = colorJSONObject.getInt(gdProjectStrings.TEXT_B);
        this.comment1 = jsonObject.getString(gdProjectStrings.COMMENT);
        if (jsonObject.has(gdProjectStrings.COMMENT2)) {
            this.comment2 = jsonObject.getString(gdProjectStrings.COMMENT2);
        } else {
            this.comment2 = StringUtil::getInstance().NULL_STRING;
        }
        return this;
    }
}

