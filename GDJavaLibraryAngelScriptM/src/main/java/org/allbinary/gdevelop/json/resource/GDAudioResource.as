/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

class GDAudioResource : GDResource
{
    bool preloadAsSound;
    bool preloadAsMusic;
    

    GDAudioResource@ jinit_GDAudioResource(string kind, JSONObject@ jsonObject)
    {
        this.jinit_GDResource(kind, jsonObject);
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.preloadAsSound = jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_SOUND);
        this.preloadAsMusic = jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_MUSIC);
        return this;
    }
}

