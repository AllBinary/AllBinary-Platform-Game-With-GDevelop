/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio.music

::MusicManagerFactory <- class(::JObject) {
    static jclassname = "MusicManagerFactory";
    static jpackage = "org.allbinary.media.audio.music";
    static jinterfaces = " ";

    function initFields_MusicManagerFactory() {
    }

    function jinit_MusicManagerFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MusicManagerFactory();
        return this;
    }
    

    function createMusicManager_1(list) {
        return ::MusicManager().jinit_MusicManager_2("org.allbinary.media.audio.music.MusicService", list);
    }
}


