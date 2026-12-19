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
# package org.allbinary.game.resource

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/game/init/GDGameResourceInitialization :as GDGameResourceInitialization)

# Java class GDGameJ2MEResourceInitialization
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameJ2MEResourceInitialization" :jname "org.allbinary.game.resource.GDGameJ2MEResourceInitialization"} jproto))
    (JR/initReceiver this GDGameResourceInitialization/jproto GDGameResourceInitialization/jnew_0)
    this))

    
(set jm_init (fn jm_init [this]
        (JR/invokeFrom GDGameResourceInitialization/jproto this :jm_init)))

(set jproto (table/setproto @{:java-type "GDGameJ2MEResourceInitialization" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init} GDGameResourceInitialization/jproto))


