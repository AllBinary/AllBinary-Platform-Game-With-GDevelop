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
# package org.allbinary.game.layer.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/game/layer/GDAnimationBehaviorBaseFactory :as GDAnimationBehaviorBaseFactory)
(defn- GDTextInputAnimationBehavior/jnew_0 [& args] (JR/call jfile "./GDTextInputAnimationBehavior" "jnew_0" args))

# Java class GDTextInputAnimationBehaviorFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_create nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDTextInputAnimationBehaviorFactory" :jname "org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory"} jproto))
    (JR/initReceiver this GDAnimationBehaviorBaseFactory/jproto GDAnimationBehaviorBaseFactory/jnew_0)
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_create (fn jm_create [this]
        (GDTextInputAnimationBehavior/jnew_0)))

(set jproto (table/setproto @{:java-type "GDTextInputAnimationBehaviorFactory" :java-interfaces [] :jm_create jm_create :jm_create_0 jm_create} GDAnimationBehaviorBaseFactory/jproto))


