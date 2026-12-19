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
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/InputFactory" "jm_getInstance" args))

# Java class GDSceneGlobals
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSceneGlobals" :jname "org.allbinary.game.canvas.GDSceneGlobals" :f_anyKeyProcessorArray nil :f_inputProcessorArray nil :f_unmappedInputProcessorArray nil} jproto))
    (put this :f_anyKeyProcessorArray (array/new-filled 1 nil))
    (put this :f_inputProcessorArray (array/new-filled ((InputFactory/jm_getInstance) :f_MAX) nil))
    (put this :f_unmappedInputProcessorArray (array/new-filled ((InputFactory/jm_getInstance) :f_MAX) nil))
    this))


(set jproto @{:java-type "GDSceneGlobals" :java-interfaces [] })


