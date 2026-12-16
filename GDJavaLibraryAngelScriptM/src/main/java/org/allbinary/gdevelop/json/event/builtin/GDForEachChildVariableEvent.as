/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDForEachChildVariableEvent : GDStandardEvent
{
    string valueIteratorVariableName;
    string keyIteratorVariableName;
    string iterableVariableName;
    

    GDForEachChildVariableEvent@ jinit_GDForEachChildVariableEvent(string type, JSONObject@ jsonObject)
    {
        this.jinit_GDStandardEvent(type, jsonObject);
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.valueIteratorVariableName = jsonObject.getString(gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME);
        this.keyIteratorVariableName = jsonObject.getString(gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME);
        this.iterableVariableName = jsonObject.getString(gdProjectStrings.ITERABLE_VARIABLE_NAME);
        return this;
    }
}

