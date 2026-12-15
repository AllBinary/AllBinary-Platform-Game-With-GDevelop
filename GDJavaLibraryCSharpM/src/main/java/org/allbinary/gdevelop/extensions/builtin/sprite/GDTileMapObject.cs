/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDObject = org.allbinary.gdevelop.json.GDObject;
using GDProjectStrings = org.allbinary.gdevelop.json.GDProjectStrings;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.extensions.builtin.sprite;

public class GDTileMapObject : GDObject
{
    private readonly GDContent content;
    public GDTileMapObject(string type, JSONObject jsonObject) : base(type, jsonObject)
    {
        // Constructor invocation emitted in the initializer.
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        JSONObject contentJSONObject = jsonObject.getJSONObject(projectStrings.CONTENT);
        this.content = new GDContent(contentJSONObject);
    }

}

