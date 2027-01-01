# Generated Code Do Not Modify
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
# Java class GDClipboard
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_install nil)
(var jm_watchPaste nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDClipboard" :jname "org.allbinary.game.layout.GDClipboard"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_install (fn jm_install [_clipboard]
        (set jcell_instance _clipboard)))
    
(set jm_watchPaste (fn jm_watchPaste [this]
    nil))

(set jproto @{:java-type "GDClipboard" :java-interfaces [] :jm_watchPaste jm_watchPaste :jm_watchPaste_0 jm_watchPaste})


