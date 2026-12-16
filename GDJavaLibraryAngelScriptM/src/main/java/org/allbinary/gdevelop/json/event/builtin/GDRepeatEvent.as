/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDRepeatEvent : GDStandardEvent
{
    GDExpression@ repeatNumberExpression;
    bool repeatNumberExpressionSelected;

    // Java field initializers run after the super constructor
    void jfields_GDRepeatEvent()
    {
    
    this.repeatNumberExpressionSelected = false;
    }
    

    GDRepeatEvent@ jinit_GDRepeatEvent(string type, JSONObject@ jsonObject)
    {
        this.jinit_GDStandardEvent(type, jsonObject);
        this.jfields_GDRepeatEvent();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        @this.repeatNumberExpression = GDExpression().jinit_GDExpression(jsonObject.getString(gdProjectStrings.REPEAT_EXPRESSION));
        return this;
    }
}

