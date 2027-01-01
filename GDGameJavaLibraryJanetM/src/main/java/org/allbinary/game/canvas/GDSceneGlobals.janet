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
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/InputFactory" "jm_getInstance" args))
(import ../../../../java/lang/ThreadLocal :as ThreadLocal)
(defn- GDInstructionState/jnew_0 [& args] (JR/call jfile "./GDInstructionState" "jnew_0" args))

# Java class GDSceneGlobals
(var jproto nil)
(var jcell_ACTIVE :jnone)
(var jstatic_ACTIVE nil)
(var jsetstatic_ACTIVE nil)
(var jnew_0 nil)
(var jm_hasCurrent nil)
(var jm_deactivate nil)
(var jm_current nil)
(var jm_activate nil)
(JR/aliasClass (curenv) "GDSceneGlobals/")
(var VariablePoint/jproto nil)
(var VariablePoint/jnew_2 nil)

# Java member class VariablePoint
(def- jenv_VariablePoint (make-env (curenv)))
(each jform '[
# Public field names match the named children in a GDevelop coordinate array. 
# Java class VariablePoint
(var jproto nil)
(var jnew_2 nil)

        
(set jnew_2 (fn jnew_2 [_x _y]
    (var this (JR/constructorTable @{:jclass "VariablePoint" :jname "org.allbinary.game.canvas.VariablePoint" :f_X 0.0 :f_Y 0.0} jproto))
        
        
            (set (this :f_X) _x)
            (set (this :f_Y) _y)
    this))

(set jproto @{:java-type "VariablePoint" :java-interfaces [] })

] (eval jform jenv_VariablePoint))
(JR/mergeClass (curenv) jenv_VariablePoint "VariablePoint/")

(set jstatic_ACTIVE (fn jstatic_ACTIVE []
  (when (= jcell_ACTIVE :jnone) (set jcell_ACTIVE (ThreadLocal/jnew_0)))
  jcell_ACTIVE))
(set jsetstatic_ACTIVE (fn jsetstatic_ACTIVE [value] (set jcell_ACTIVE value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSceneGlobals" :jname "org.allbinary.game.canvas.GDSceneGlobals" :f_instructions nil :f_anyKeyProcessorArray nil :f_inputProcessorArray nil :f_unmappedInputProcessorArray nil} jproto))
    (put this :f_instructions (GDInstructionState/jnew_0))
    (put this :f_anyKeyProcessorArray (array/new-filled 1 nil))
    (put this :f_inputProcessorArray (array/new-filled ((InputFactory/jm_getInstance) :f_MAX) nil))
    (put this :f_unmappedInputProcessorArray (array/new-filled ((InputFactory/jm_getInstance) :f_MAX) nil))
    this))

    
(set jm_hasCurrent (fn jm_hasCurrent []
        (not (nil? (JR/invoke (jstatic_ACTIVE) :jm_get)))))
    
(set jm_deactivate (fn jm_deactivate [this]
        (if (= (JR/invoke (jstatic_ACTIVE) :jm_get) this)
            (do
            (JR/invoke (jstatic_ACTIVE) :jm_remove)))))
    
(set jm_current (fn jm_current []
        (var _globals (JR/invoke (jstatic_ACTIVE) :jm_get))
        (if (nil? _globals)
            (do
            (error (JR/newException "IllegalStateException" "No active GDevelop scene"))))
        _globals))
    
(set jm_activate (fn jm_activate [this]
        (JR/invoke (jstatic_ACTIVE) :jm_set this)))

(set jproto @{:java-type "GDSceneGlobals" :java-interfaces [] :jm_deactivate jm_deactivate :jm_deactivate_0 jm_deactivate :jm_activate jm_activate :jm_activate_0 jm_activate})


