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

import "../../../../../allbinary_java" for JObject, JException, JR

class MusicManagerFactory is JObject {
  javaClassName { "org.allbinary.media.audio.music.MusicManagerFactory" }


  initZeroes_MusicManagerFactory() {
  }
  initFields_MusicManagerFactory() {
  }

  construct new() {
    initZeroes_MusicManagerFactory()
    super()
    initFields_MusicManagerFactory()
  }
    

    static createMusicManager(list) {
        return MusicManager.new("org.allbinary.media.audio.music.MusicService", list)
    }
}

import "../../../../../org/allbinary/media/audio/music/MusicManager" for MusicManager
import "../../../../../org/allbinary/media/audio/music/MusicService" for MusicService

