/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

::GDAudioResource <- class(::GDResource) {
    static jclassname = "GDAudioResource";
    static jpackage = "org.allbinary.gdevelop.json.resource";
    static jinterfaces = " ";
    preloadAsSound = false;
    preloadAsMusic = false;

    function initFields_GDAudioResource() {
        ;
        ;
    }
    

    function jinit_GDAudioResource_2(kind, jsonObject) {
        ::GDResource.jinit_GDResource_2.call(this, kind, jsonObject);
        this.initFields_GDAudioResource();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.preloadAsSound = (jsonObject.has_1(gdProjectStrings.PRELOAD_AS_SOUND) && jsonObject.getBoolean_1(gdProjectStrings.PRELOAD_AS_SOUND));
        this.preloadAsMusic = (jsonObject.has_1(gdProjectStrings.PRELOAD_AS_MUSIC) && jsonObject.getBoolean_1(gdProjectStrings.PRELOAD_AS_MUSIC));
        return this;
    }
}


