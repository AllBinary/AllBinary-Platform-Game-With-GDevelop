/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_resource_GDImageResource;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_resource_GDResource;

class GDImageResource : org_allbinary_gdevelop_json_resource_GDResource.GDResource
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDResource = org_allbinary_gdevelop_json_resource_GDResource.GDResource;
    bool smooth; alias smooth_jfield = smooth;
    

    this(string kind, JSONObject jsonObject)
    {
        super(kind, jsonObject);
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.smooth = jsonObject.optBoolean(gdProjectStrings.SMOOTHED, false);
    }
}

