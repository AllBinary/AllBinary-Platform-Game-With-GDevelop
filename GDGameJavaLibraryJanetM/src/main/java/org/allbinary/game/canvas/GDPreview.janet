# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
# Java class GDPreview
(var jproto nil)
(var jcell_service :jnone)
(var jstatic_service nil)
(var jsetstatic_service nil)
(var jnew_0 nil)
(var jm_install nil)
(var jm_getInstance nil)
(var jm_load nil)
(var jm_show_0 nil)
(var jm_show_2 nil)

(set jstatic_service (fn jstatic_service []
  (when (= jcell_service :jnone) (set jcell_service (jnew_0)))
  jcell_service))
(set jsetstatic_service (fn jsetstatic_service [value] (set jcell_service value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPreview" :jname "org.allbinary.game.canvas.GDPreview"} jproto))
    this))

    
(set jm_install (fn jm_install [_service]
        (set jcell_service _service)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_service)))
    
(set jm_load (fn jm_load [this _path]
    nil))
    
(set jm_show_0 (fn jm_show_0 [this]
    nil))
    
(set jm_show_2 (fn jm_show_2 [this _path _text]
    nil))

(set jproto @{:java-type "GDPreview" :java-interfaces [] :jm_load jm_load :types_jm_load_1 ["Any" "String" ]  :jm_load_1 jm_load :jm_show_0 jm_show_0 :jm_show_2 jm_show_2 :types_jm_show_2 ["Any" "String" "String" ] })


