# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- MusicManager/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/music/MusicManager" "jnew_2" args))

# Java class MusicManagerFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_createMusicManager nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "MusicManagerFactory" :jname "org.allbinary.media.audio.music.MusicManagerFactory"} jproto))
    this))

    
(set jm_createMusicManager (fn jm_createMusicManager [_list]
        (MusicManager/jnew_2 (JR/classForName "org.allbinary.media.audio.music.MusicService") _list)))

(set jproto @{:java-type "MusicManagerFactory" :java-interfaces [] })


