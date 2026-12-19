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
# package org.allbinary.game.layer.behavior

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GDBehavior
(var jproto nil)
(var jnew_0 nil)
(var jm_process nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDBehavior" :jname "org.allbinary.game.layer.behavior.GDBehavior"} jproto))
    this))

    
(set jm_process (fn jm_process [this _gameLayerList _index _graphics]
        false))

(set jproto @{:java-type "GDBehavior" :java-interfaces [] :jm_process jm_process :types_jm_process_3 ["Any" "BasicArrayList" "INT" "Graphics" ]  :jm_process_3 jm_process})


