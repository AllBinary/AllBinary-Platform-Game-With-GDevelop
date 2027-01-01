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
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.resource;

public class GDImageResource : GDResource
{
    public readonly bool smooth;
    public GDImageResource(string kind, JSONObject jsonObject) : base(kind, jsonObject)
    {
        // Constructor invocation emitted in the initializer.
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.smooth = jsonObject.optBoolean(gdProjectStrings.SMOOTHED, false);
    }

}

