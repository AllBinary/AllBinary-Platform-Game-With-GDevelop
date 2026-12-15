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
using PointFactory = org.allbinary.graphics.PointFactory;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.extensions.builtin.sprite;

public class GDPolygon2d
{
    public readonly BasicArrayList pointList = new BasicArrayListD();
    public GDPolygon2d(JSONArray jsonArray)
    {
        PointFactory pointFactory = PointFactory.getInstance();
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        int size = jsonArray.length();
        JSONObject jsonObject = null;
        for (int index = 0; index < size; index++) {
            jsonObject = jsonArray.getJSONObject(index);
            this.pointList.add(pointFactory.createXY(jsonObject.getInt(projectStrings.X), jsonObject.getInt(projectStrings.Y)));
        }
    }

}

