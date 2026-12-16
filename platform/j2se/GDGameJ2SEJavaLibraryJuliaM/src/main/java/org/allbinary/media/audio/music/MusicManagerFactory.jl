#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
# java-import org.allbinary.media.audio.music.MusicManager
# java-import org.allbinary.media.audio.music.MusicService
# java-import org.allbinary.util.BasicArrayList

mutable struct MusicManagerFactory <: JObject
    MusicManagerFactory() = new()
end


function initFieldsMusicManagerFactory(this::MusicManagerFactory)
    nothing
end

function initMusicManagerFactory(this::MusicManagerFactory)
    initFieldsMusicManagerFactory(this)
end

function newMusicManagerFactory()
    this = MusicManagerFactory()
    initMusicManagerFactory(this)
    this
end


function createMusicManager(::Type{MusicManagerFactory}, list::jOverloadType(:BasicArrayList))
        return AllBinary.newMusicManager(MusicService, list)
end

