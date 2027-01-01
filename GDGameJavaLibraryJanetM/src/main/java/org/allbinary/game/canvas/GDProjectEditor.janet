# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
# Java class GDProjectEditor
(var jproto nil)
(var jcell_service :jnone)
(var jstatic_service nil)
(var jsetstatic_service nil)
(var jnew_0 nil)
(var jm_install nil)
(var jm_getInstance nil)
(var jm_run nil)
(var jm_text nil)
(var jm_number nil)
(var jm_mayClose nil)
(var jm_paintPart nil)

(set jstatic_service (fn jstatic_service []
  (when (= jcell_service :jnone) (set jcell_service (jnew_0)))
  jcell_service))
(set jsetstatic_service (fn jsetstatic_service [value] (set jcell_service value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDProjectEditor" :jname "org.allbinary.game.canvas.GDProjectEditor"} jproto))
    this))

    
(set jm_install (fn jm_install [_service]
        (set jcell_service _service)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_service)))
    
(set jm_run (fn jm_run [this _command _argument]
        ""))
    
(set jm_text (fn jm_text [this _part _row _key]
        ""))
    
(set jm_number (fn jm_number [this _part _row _key]
        0))
    
(set jm_mayClose (fn jm_mayClose [this]
        true))
    
(set jm_paintPart (fn jm_paintPart [this _graphics _part _x _y _width _height]
    nil))

(set jproto @{:java-type "GDProjectEditor" :java-interfaces [] :jm_run jm_run :types_jm_run_2 ["Any" "String" "String" ]  :jm_run_2 jm_run :jm_text jm_text :types_jm_text_3 ["Any" "String" "INT" "String" ]  :jm_text_3 jm_text :jm_number jm_number :types_jm_number_3 ["Any" "String" "INT" "String" ]  :jm_number_3 jm_number :jm_mayClose jm_mayClose :jm_mayClose_0 jm_mayClose :jm_paintPart jm_paintPart :types_jm_paintPart_6 ["Any" "Graphics" "String" "INT" "INT" "INT" "INT" ]  :jm_paintPart_6 jm_paintPart})


