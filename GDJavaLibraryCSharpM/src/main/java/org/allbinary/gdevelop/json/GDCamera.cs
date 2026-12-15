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

public class GDCamera
{
    public readonly bool defaultSize;
    public readonly bool defaultViewport;
    public readonly double x1;
    public readonly double y1;
    public readonly double x2;
    public readonly double y2;
    public readonly double width;
    public readonly double height;
    public GDCamera(JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.defaultSize = jsonObject.getBoolean(gdProjectStrings.DEFAULT_SIZE);
        this.defaultViewport = jsonObject.getBoolean(gdProjectStrings.DEFAULT_VIEWPORT);
        this.width = jsonObject.getDouble(gdProjectStrings.WIDTH);
        this.height = jsonObject.getDouble(gdProjectStrings.HEIGHT);
        this.x1 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_LEFT);
        this.y1 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_TOP);
        this.x2 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_RIGHT);
        this.y2 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_BOTTOM);
    }

}

