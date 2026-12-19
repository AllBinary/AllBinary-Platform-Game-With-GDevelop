# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./BaseOffsetBehavior :as BaseOffsetBehavior)

# Java class OffsetBehavior
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_PointX nil)
(var jm_PointY nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OffsetBehavior" :jname "org.allbinary.game.layout.OffsetBehavior"} jproto))
    (JR/initReceiver this BaseOffsetBehavior/jproto BaseOffsetBehavior/jnew_0)
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_PointX (fn jm_PointX [this _value]
        _value))
    
(set jm_PointY (fn jm_PointY [this _value]
        _value))

(set jproto (table/setproto @{:java-type "OffsetBehavior" :java-interfaces [] :jm_PointX jm_PointX :jm_PointX_1 jm_PointX :jm_PointY jm_PointY :jm_PointY_1 jm_PointY} BaseOffsetBehavior/jproto))


