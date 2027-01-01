# Generated Code Do Not Modify
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GDPointer
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_watchButtons nil)
(var jm_recordButton nil)
(var jm_rightPresses nil)
(var jm_latestButton nil)
(var jm_getInstance nil)
(var jm_install nil)
(var jm_setVisible nil)
(var jm_updateCursor nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPointer" :jname "org.allbinary.game.layout.GDPointer" :f_visible false :f_latestButton 0 :f_rightPresses 0} jproto))
    (put this :f_visible true)
    (put this :f_latestButton 1)
    
    this))

    
(set jm_watchButtons (fn jm_watchButtons [this]
    nil))
    
(set jm_recordButton (fn jm_recordButton [this _button]
        (if (= _button 3)
            (do
            (set (this :f_rightPresses) (JR/i32 (+ (this :f_rightPresses) 1)))))
        (set (this :f_latestButton) _button)))
    
(set jm_rightPresses (fn jm_rightPresses [this]
        (this :f_rightPresses)))
    
(set jm_latestButton (fn jm_latestButton [this]
        (this :f_latestButton)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_install (fn jm_install [_pointer]
        (set jcell_instance _pointer)))
    
(set jm_setVisible (fn jm_setVisible [this _show]
        (if (not= (this :f_visible) _show)
            (do
            (set (this :f_visible) _show)
            (JR/invoke this :jm_updateCursor _show)))))
    
(set jm_updateCursor (fn jm_updateCursor [this _show]
    nil))

(set jproto @{:java-type "GDPointer" :java-interfaces [] :jm_watchButtons jm_watchButtons :jm_watchButtons_0 jm_watchButtons :jm_recordButton jm_recordButton :jm_recordButton_1 jm_recordButton :jm_rightPresses jm_rightPresses :jm_rightPresses_0 jm_rightPresses :jm_latestButton jm_latestButton :jm_latestButton_0 jm_latestButton :jm_setVisible jm_setVisible :jm_setVisible_1 jm_setVisible :jm_updateCursor jm_updateCursor :jm_updateCursor_1 jm_updateCursor})


