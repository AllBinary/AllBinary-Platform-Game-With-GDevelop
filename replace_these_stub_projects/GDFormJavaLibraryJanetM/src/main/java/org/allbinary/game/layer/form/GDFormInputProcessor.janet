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
# package org.allbinary.game.layer.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDForm/jnew_0 [& args] (JR/call jfile "./GDForm" "jnew_0" args))

# Java class GDFormInputProcessor
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jcell_gdForm :jnone)
(var jstatic_gdForm nil)
(var jsetstatic_gdForm nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_append nil)
(var jm_open nil)
(var jm_close nil)
(var jm_reset nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jstatic_gdForm (fn jstatic_gdForm []
  (when (= jcell_gdForm :jnone) (set jcell_gdForm (GDForm/jnew_0)))
  jcell_gdForm))
(set jsetstatic_gdForm (fn jsetstatic_gdForm [value] (set jcell_gdForm value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDFormInputProcessor" :jname "org.allbinary.game.layer.form.GDFormInputProcessor"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_append (fn jm_append [this _gdFormInput]
    nil))
    
(set jm_open (fn jm_open [this]
    nil))
    
(set jm_close (fn jm_close [this]
    nil))
    
(set jm_reset (fn jm_reset [this]
    nil))

(set jproto @{:java-type "GDFormInputProcessor" :java-interfaces [] :jm_append jm_append :types_jm_append_1 ["Any" "GDFormInput" ]  :jm_append_1 jm_append :jm_open jm_open :jm_open_0 jm_open :jm_close jm_close :jm_close_0 jm_close :jm_reset jm_reset :jm_reset_0 jm_reset})


