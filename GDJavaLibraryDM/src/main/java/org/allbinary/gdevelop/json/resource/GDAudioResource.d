/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_resource_GDAudioResource;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_resource_GDResource;

class GDAudioResource : org_allbinary_gdevelop_json_resource_GDResource.GDResource
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDResource = org_allbinary_gdevelop_json_resource_GDResource.GDResource;
    bool preloadAsSound; alias preloadAsSound_jfield = preloadAsSound;
    bool preloadAsMusic; alias preloadAsMusic_jfield = preloadAsMusic;
    

    this(string kind, JSONObject jsonObject)
    {
        super(kind, jsonObject);
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.preloadAsSound = jsonObject.has(gdProjectStrings.PRELOAD_AS_SOUND) && jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_SOUND);
        this.preloadAsMusic = jsonObject.has(gdProjectStrings.PRELOAD_AS_MUSIC) && jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_MUSIC);
    }
}

