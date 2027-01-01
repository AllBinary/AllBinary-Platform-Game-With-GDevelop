# Generated Code Do Not Modify
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/io/File :as File)
(import ../../../../java/lang/System :as System)

# Capture the game's published frame through the current rendering backend. 
# Java class GDScreenshot
(var jproto nil)
(var jcell_backend :jnone)
(var jstatic_backend nil)
(var jsetstatic_backend nil)
(var jnew_0 nil)
(var jm_install nil)
(var jm_getInstance nil)
(var jm_desktopPath nil)
(var jm_save nil)

(set jstatic_backend (fn jstatic_backend []
  (when (= jcell_backend :jnone) (set jcell_backend (jnew_0)))
  jcell_backend))
(set jsetstatic_backend (fn jsetstatic_backend [value] (set jcell_backend value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDScreenshot" :jname "org.allbinary.game.layout.GDScreenshot"} jproto))
    this))

    
(set jm_install (fn jm_install [_service]
        (set jcell_backend _service)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_backend)))
    
(set jm_desktopPath (fn jm_desktopPath [this]
        (JR/invoke (File/jnew_2 (System/jm_getProperty "user.home") "Desktop") :jm_getPath)))
    
(set jm_save (fn jm_save [this _filename]
        (error (JR/newException "UnsupportedOperationException" "No screenshot backend installed"))))

(set jproto @{:java-type "GDScreenshot" :java-interfaces [] :jm_desktopPath jm_desktopPath :jm_desktopPath_0 jm_desktopPath :jm_save jm_save :types_jm_save_1 ["Any" "String" ]  :jm_save_1 jm_save})


