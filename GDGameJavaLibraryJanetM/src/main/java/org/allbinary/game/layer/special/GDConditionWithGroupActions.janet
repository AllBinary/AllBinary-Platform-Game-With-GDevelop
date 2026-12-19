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
# package org.allbinary.game.layer.special

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class GDConditionWithGroupActions
(var jproto nil)
(var jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS :jnone)
(var jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS nil)
(var jsetstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS nil)
(var jnew_0 nil)
(var jm_append nil)

(set jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS (fn jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS []
  (when (= jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS :jnone) (set jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS (jnew_0)))
  jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS))
(set jsetstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS (fn jsetstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS [value] (set jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDConditionWithGroupActions" :jname "org.allbinary.game.layer.special.GDConditionWithGroupActions" :f_groupWithActionsList nil :f_actionForGroupsList nil} jproto))
    (put this :f_groupWithActionsList (BasicArrayListD/jnew_0))
    (put this :f_actionForGroupsList (BasicArrayListD/jnew_0))
    this))
    
(set jm_append (fn jm_append [this _stringBuilder]
        (JR/invoke _stringBuilder :jm_append "GDConditionWithGroupActions: ")
        (var _size (JR/invoke (this :f_groupWithActionsList) :jm_size))
        (JR/invoke _stringBuilder :jm_appendint _size)
        (JR/invoke _stringBuilder :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke _stringBuilder :jm_append (JR/toString (JR/invoke (this :f_groupWithActionsList) :jm_get _index))))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto @{:java-type "GDConditionWithGroupActions" :java-interfaces [] :jm_append jm_append :types_jm_append_1 ["Any" "StringMaker" ]  :jm_append_1 jm_append})


