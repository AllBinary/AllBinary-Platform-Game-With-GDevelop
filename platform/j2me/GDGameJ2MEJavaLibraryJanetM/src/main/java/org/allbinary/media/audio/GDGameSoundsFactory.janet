#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.media.audio

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDGameSounds/jnew_0 [& args] (JR/call jfile "./GDGameSounds" "jnew_0" args))

# Java class GDGameSoundsFactory
(var jproto nil)
(var jcell_STATIC :jnone)
(var jstatic_STATIC nil)
(var jsetstatic_STATIC nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_STATIC (fn jstatic_STATIC []
  (when (= jcell_STATIC :jnone) (set jcell_STATIC (GDGameSounds/jnew_0)))
  jcell_STATIC))
(set jsetstatic_STATIC (fn jsetstatic_STATIC [value] (set jcell_STATIC value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameSoundsFactory" :jname "org.allbinary.media.audio.GDGameSoundsFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_STATIC)))

(set jproto @{:java-type "GDGameSoundsFactory" :java-interfaces [] })


