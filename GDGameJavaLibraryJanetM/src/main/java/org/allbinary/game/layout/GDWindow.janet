# Generated Code Do Not Modify
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Host capability to ask before the window of the program closes. A host without it closes at once. 
# Java class GDWindow
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_install nil)
(var jm_watchClose nil)
(var jm_close nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDWindow" :jname "org.allbinary.game.layout.GDWindow"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_install (fn jm_install [_window]
        (set jcell_instance _window)))
    
(set jm_watchClose (fn jm_watchClose [this]
    nil))
    
(set jm_close (fn jm_close [this]
    nil))

(set jproto @{:java-type "GDWindow" :java-interfaces [] :jm_watchClose jm_watchClose :jm_watchClose_0 jm_watchClose :jm_close jm_close :jm_close_0 jm_close})


