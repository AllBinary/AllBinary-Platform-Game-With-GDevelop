/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDProjectStrings = org.allbinary.gdevelop.json.GDProjectStrings;
//using GDEvent = org.allbinary.gdevelop.json.@event.GDEvent;
//using BasicArrayList = org.allbinary.util.BasicArrayList;
//using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.@event.builtin;

public class GDForEachChildVariableEvent : GDStandardEvent
{
    public readonly string valueIteratorVariableName;
    public readonly string keyIteratorVariableName;
    public readonly string iterableVariableName;
    public GDForEachChildVariableEvent(string type, JSONObject jsonObject) : base(type, jsonObject)
    {
        // Constructor invocation emitted in the initializer.
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.valueIteratorVariableName = jsonObject.getString(gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME);
        this.keyIteratorVariableName = jsonObject.getString(gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME);
        this.iterableVariableName = jsonObject.getString(gdProjectStrings.ITERABLE_VARIABLE_NAME);
    }

}

