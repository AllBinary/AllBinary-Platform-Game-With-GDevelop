/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDForEachEvent : GDStandardEvent
{
    GDExpression@ objectsToPickExpression;
    bool objectsToPickSelected;
    

    GDForEachEvent@ jinit_GDForEachEvent(string type, JSONObject@ jsonObject)
    {
        this.jinit_GDStandardEvent(type, jsonObject);
        @this.objectsToPickExpression = GDExpression().jinit_GDExpression(StringUtil::getInstance().EMPTY_STRING);
        this.objectsToPickSelected = false;
        return this;
    }
}

