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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./GDTwodBehavior :as GDTwodBehavior)

# Java class GDTwodBehavior2
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_animationBehavior]
    (var this (JR/constructorTable @{:jclass "GDTwodBehavior2" :jname "org.allbinary.game.layer.GDTwodBehavior2" :f_rotationRemainder 0.0} jproto))
        (JR/initReceiver this GDTwodBehavior/jproto GDTwodBehavior/jnew_1 _animationBehavior)
    
    this))

(set jproto (table/setproto @{:java-type "GDTwodBehavior2" :java-interfaces [] } GDTwodBehavior/jproto))


