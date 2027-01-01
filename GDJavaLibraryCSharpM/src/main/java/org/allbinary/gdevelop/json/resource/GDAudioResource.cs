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
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.resource;

public class GDAudioResource : GDResource
{
    public readonly bool preloadAsSound;
    public readonly bool preloadAsMusic;
    public GDAudioResource(string kind, JSONObject jsonObject) : base(kind, jsonObject)
    {
        // Constructor invocation emitted in the initializer.
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.preloadAsSound = jsonObject.has(gdProjectStrings.PRELOAD_AS_SOUND) && jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_SOUND);
        this.preloadAsMusic = jsonObject.has(gdProjectStrings.PRELOAD_AS_MUSIC) && jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_MUSIC);
    }

}

