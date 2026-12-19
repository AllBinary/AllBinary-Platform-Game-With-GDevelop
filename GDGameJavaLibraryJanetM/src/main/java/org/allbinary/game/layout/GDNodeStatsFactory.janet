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
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./BaseGDNodeStats :as BaseGDNodeStats)
(defn- CallCountGDNodeStats/jnew_0 [& args] (JR/call jfile "./CallCountGDNodeStats" "jnew_0" args))
(defn- CallStackGDNodeStats/jnew_0 [& args] (JR/call jfile "./CallStackGDNodeStats" "jnew_0" args))

# Java class GDNodeStatsFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_reset nil)
(var jm_push nil)
(var jm_log nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (BaseGDNodeStats/jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDNodeStatsFactory" :jname "org.allbinary.game.layout.GDNodeStatsFactory" :f_callCountGDNodeStats nil :f_callStackGDNodeStats nil} jproto))
    (JR/initReceiver this BaseGDNodeStats/jproto BaseGDNodeStats/jnew_0)
    (put this :f_callCountGDNodeStats (CallCountGDNodeStats/jnew_0))
    (put this :f_callStackGDNodeStats (CallStackGDNodeStats/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_callCountGDNodeStats) :jm_reset)
        (JR/invoke (this :f_callStackGDNodeStats) :jm_reset)))
    
(set jm_push (fn jm_push [this _index _name]
        (JR/invoke (this :f_callCountGDNodeStats) :jm_push _index _name)
        (JR/invoke (this :f_callStackGDNodeStats) :jm_push _index _name)))
    
(set jm_log (fn jm_log [this _stringBuilder _anyType]
        (JR/invoke (this :f_callCountGDNodeStats) :jm_log _stringBuilder)
        (JR/invoke (this :f_callStackGDNodeStats) :jm_log _stringBuilder _anyType)))

(set jproto (table/setproto @{:java-type "GDNodeStatsFactory" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_push jm_push :jm_push_2 jm_push :jm_log jm_log :types_jm_log_2 ["Any" "StringMaker" "Any" ]  :jm_log_2 jm_log} BaseGDNodeStats/jproto))


