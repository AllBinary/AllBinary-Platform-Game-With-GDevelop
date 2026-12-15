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
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.extensions.builtin.sprite;

public class GDPoint
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    public readonly string name;
    public readonly bool automatic;
    public readonly int x;
    public readonly int y;
    public GDPoint(JSONObject jsonObject)
    {
        GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(projectStrings.NAME);
        bool automatic = false;
        if (jsonObject.has(projectStrings.AUTOMATIC)) {
            automatic = jsonObject.getBoolean(projectStrings.AUTOMATIC);
        }
        this.automatic = automatic;
        this.x = jsonObject.getInt(projectStrings.X);
        this.y = jsonObject.getInt(projectStrings.Y);
    }

}

