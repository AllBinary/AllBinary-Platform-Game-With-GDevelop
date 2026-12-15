/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json;

public class GDBehavior
{
    public readonly string name;
    public readonly string type;
    public readonly JSONObject jsonObject;
    public GDBehavior(JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.type = jsonObject.getString(gdProjectStrings.TYPE);
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.jsonObject = jsonObject;
    }

}

