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
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.extensions.builtin.sprite;

public class GDAnimation
{
    public readonly string name;
    public readonly bool useMultipleDirections;
    public readonly BasicArrayList directionList = new BasicArrayListD();
    public GDAnimation(JSONObject jsonObject)
    {
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(projectStrings.NAME);
        this.useMultipleDirections = jsonObject.getBoolean(projectStrings.USE_MULTIPLE_DIRECTIONS);
        JSONArray jsonArray = jsonObject.getJSONArray(projectStrings.DIRECTIONS);
        int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.directionList.add(new GDDirection(jsonArray.getJSONObject(index)));
        }
    }

}

