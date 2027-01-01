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
# package org.allbinary.game.layer.behavior

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- DraggableBehavior/jm_getInstance_0 [& args] (JR/call jfile "./DraggableBehavior" "jm_getInstance_0" args))
(defn- PathFindingBehavior/jm_getInstance_0 [& args] (JR/call jfile "./PathFindingBehavior" "jm_getInstance_0" args))

# Java class GDBehaviorUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance_0 nil)
(var jm_getInstance_1 nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDBehaviorUtil" :jname "org.allbinary.game.layer.behavior.GDBehaviorUtil" :f_PATHFINDING_BEHAVIOR_INDEX 0 :f_DRAGGABLE_BEHAVIOR_INDEX 0 :f_PHYSICS2_BEHAVIOR_INDEX 0 :f_TOPDOWNMOVEMENT_BEHAVIOR_INDEX 0 :f_SPRITEPROJECTION_BEHAVIOR_INDEX 0 :f_MAX 0} jproto))
    (put this :f_PATHFINDING_BEHAVIOR_INDEX 0)
    (put this :f_DRAGGABLE_BEHAVIOR_INDEX 1)
    (put this :f_PHYSICS2_BEHAVIOR_INDEX 2)
    (put this :f_TOPDOWNMOVEMENT_BEHAVIOR_INDEX (JR/i32 (+ (this :f_PHYSICS2_BEHAVIOR_INDEX) 1)))
    (put this :f_SPRITEPROJECTION_BEHAVIOR_INDEX (JR/i32 (+ (this :f_TOPDOWNMOVEMENT_BEHAVIOR_INDEX) 1)))
    (put this :f_MAX (JR/i32 (+ (this :f_SPRITEPROJECTION_BEHAVIOR_INDEX) 1)))
    this))

    
(set jm_getInstance_0 (fn jm_getInstance_0 []
        (jstatic_instance)))
    
(set jm_getInstance_1 (fn jm_getInstance_1 [this _index]
        (if (= _index (this :f_PATHFINDING_BEHAVIOR_INDEX))
            (do
            (break (PathFindingBehavior/jm_getInstance_0)))
            (if (= _index (this :f_DRAGGABLE_BEHAVIOR_INDEX))
            (do
            (break (DraggableBehavior/jm_getInstance_0)))
            (do
            (error (JR/newException "RuntimeException")))))))

(set jproto @{:java-type "GDBehaviorUtil" :java-interfaces [] :jm_getInstance_1 jm_getInstance_1})


