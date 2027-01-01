# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- FileSystem/jm_DesktopPath [& args] (JR/call jfile "../../../../org/allbinary/logic/io/file/FileSystem" "jm_DesktopPath" args))

# Host capability for the synchronous, single-directory GDevelop action. 
# Java class GDDirectories
(var jproto nil)
(var jcell_OK :jnone)
(var jstatic_OK nil)
(var jsetstatic_OK nil)
(var jcell_ERROR :jnone)
(var jstatic_ERROR nil)
(var jsetstatic_ERROR nil)
(var jcell_service :jnone)
(var jstatic_service nil)
(var jsetstatic_service nil)
(var jnew_0 nil)
(var jm_install nil)
(var jm_getInstance nil)
(var jm_desktopPath nil)
(var jm_documentsPath nil)
(var jm_makeDirectory nil)

(set jstatic_OK (fn jstatic_OK []
  (when (= jcell_OK :jnone) (set jcell_OK "ok"))
  jcell_OK))
(set jsetstatic_OK (fn jsetstatic_OK [value] (set jcell_OK value)))

(set jstatic_ERROR (fn jstatic_ERROR []
  (when (= jcell_ERROR :jnone) (set jcell_ERROR "error"))
  jcell_ERROR))
(set jsetstatic_ERROR (fn jsetstatic_ERROR [value] (set jcell_ERROR value)))

(set jstatic_service (fn jstatic_service []
  (when (= jcell_service :jnone) (set jcell_service (jnew_0)))
  jcell_service))
(set jsetstatic_service (fn jsetstatic_service [value] (set jcell_service value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDDirectories" :jname "org.allbinary.game.canvas.GDDirectories"} jproto))
    this))

    
(set jm_install (fn jm_install [_service]
        (set jcell_service _service)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_service)))
    
(set jm_desktopPath (fn jm_desktopPath [this]
        (FileSystem/jm_DesktopPath)))
    
(set jm_documentsPath (fn jm_documentsPath [this]
        ""))
    
(set jm_makeDirectory (fn jm_makeDirectory [this _path]
        false))

(set jproto @{:java-type "GDDirectories" :java-interfaces [] :jm_desktopPath jm_desktopPath :jm_desktopPath_0 jm_desktopPath :jm_documentsPath jm_documentsPath :jm_documentsPath_0 jm_documentsPath :jm_makeDirectory jm_makeDirectory :types_jm_makeDirectory_1 ["Any" "String" ]  :jm_makeDirectory_1 jm_makeDirectory})


