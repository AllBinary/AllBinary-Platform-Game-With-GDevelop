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
# package org.allbinary.game.init

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/game/resource/ResourceInitialization :as ResourceInitialization)

# Java class GDGameResourceInitialization
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameResourceInitialization" :jname "org.allbinary.game.init.GDGameResourceInitialization"} jproto))
    (JR/initReceiver this ResourceInitialization/jproto ResourceInitialization/jnew_0)
    this))
    
(set jm_init (fn jm_init [this]
        (JR/invokeFrom ResourceInitialization/jproto this :jm_init)))

(set jproto (table/setproto @{:java-type "GDGameResourceInitialization" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init} ResourceInitialization/jproto))


