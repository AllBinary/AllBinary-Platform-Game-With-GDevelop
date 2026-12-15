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
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.extensions.builtin.sprite;

public class GDSpriteObject : GDObject
{
    private readonly BasicArrayList animationList = new BasicArrayListD();
    public GDSpriteObject(string type, JSONObject jsonObject) : base(type, jsonObject)
    {
        // Constructor invocation emitted in the initializer.
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        JSONArray jsonArray = jsonObject.getJSONArray(projectStrings.ANIMATIONS);
        int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.animationList.add(new GDAnimation(jsonArray.getJSONObject(index)));
        }
    }

}

