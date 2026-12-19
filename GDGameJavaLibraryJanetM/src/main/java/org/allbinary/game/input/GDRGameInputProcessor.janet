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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./GameInputProcessor :as GameInputProcessor)

# Java class GDRGameInputProcessor
(var jproto nil)
(var jnew_0 nil)
(var jm_processReleasedEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDRGameInputProcessor" :jname "org.allbinary.game.input.GDRGameInputProcessor" :f_releasedGameInputProcessor nil} jproto))
    (JR/initReceiver this GameInputProcessor/jproto GameInputProcessor/jnew_0)
    (put this :f_releasedGameInputProcessor (GameInputProcessor/jm_getInstance))
    this))

    
(set jm_processReleasedEvent (fn jm_processReleasedEvent [this _allbinaryLayerManager _gameKeyEvent]
    nil))

(set jproto (table/setproto @{:java-type "GDRGameInputProcessor" :java-interfaces [] :jm_processReleasedEvent jm_processReleasedEvent :types_jm_processReleasedEvent_2 ["Any" "AllBinaryLayerManager" "GameKeyEvent" ]  :jm_processReleasedEvent_2 jm_processReleasedEvent} GameInputProcessor/jproto))


