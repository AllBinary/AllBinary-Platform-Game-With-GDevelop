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
(import ./GDBehavior :as GDBehavior)

# Java class DraggableBehavior
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_process nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DraggableBehavior" :jname "org.allbinary.game.layer.behavior.DraggableBehavior"} jproto))
    (JR/initReceiver this GDBehavior/jproto GDBehavior/jnew_0)
    this))
    
(set jm_process (fn jm_process [this _gameLayerList _index _graphics]
        false))

(set jproto (table/setproto @{:java-type "DraggableBehavior" :java-interfaces [] :jm_process jm_process :types_jm_process_3 ["Any" "BasicArrayList" "INT" "Graphics" ]  :jm_process_3 jm_process} GDBehavior/jproto))


