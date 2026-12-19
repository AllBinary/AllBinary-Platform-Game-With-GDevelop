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
(import ./CommonGameInitialization :as CommonGameInitialization)

# Java class GDGameStaticInitializer
(var jproto nil)
(var jnew_2 nil)
(var jm_initGame nil)

    
(set jnew_2 (fn jnew_2 [_resourceInitializationArray _portion]
    (var this (JR/constructorTable @{:jclass "GDGameStaticInitializer" :jname "org.allbinary.game.init.GDGameStaticInitializer"} jproto))
        (JR/initReceiver this CommonGameInitialization/jproto CommonGameInitialization/jnew_2 _resourceInitializationArray _portion)
    this))
    
(set jm_initGame (fn jm_initGame [this]
    nil))

(set jproto (table/setproto @{:java-type "GDGameStaticInitializer" :java-interfaces [] :jm_initGame jm_initGame :jm_initGame_0 jm_initGame} CommonGameInitialization/jproto))


