# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
# Java class GDTextInputFocus
(var jproto nil)
(var jcell_KEY_NONE :jnone)
(var jstatic_KEY_NONE nil)
(var jsetstatic_KEY_NONE nil)
(var jcell_KEY_BACKSPACE :jnone)
(var jstatic_KEY_BACKSPACE nil)
(var jsetstatic_KEY_BACKSPACE nil)
(var jcell_KEY_DELETE :jnone)
(var jstatic_KEY_DELETE nil)
(var jsetstatic_KEY_DELETE nil)
(var jcell_KEY_LEFT :jnone)
(var jstatic_KEY_LEFT nil)
(var jsetstatic_KEY_LEFT nil)
(var jcell_KEY_RIGHT :jnone)
(var jstatic_KEY_RIGHT nil)
(var jsetstatic_KEY_RIGHT nil)
(var jcell_KEY_HOME :jnone)
(var jstatic_KEY_HOME nil)
(var jsetstatic_KEY_HOME nil)
(var jcell_KEY_END :jnone)
(var jstatic_KEY_END nil)
(var jsetstatic_KEY_END nil)
(var jcell_KEY_ENTER :jnone)
(var jstatic_KEY_ENTER nil)
(var jsetstatic_KEY_ENTER nil)
(var jcell_KEY_ESCAPE :jnone)
(var jstatic_KEY_ESCAPE nil)
(var jsetstatic_KEY_ESCAPE nil)
(var jcell_service :jnone)
(var jstatic_service nil)
(var jsetstatic_service nil)
(var jnew_0 nil)
(var jm_install nil)
(var jm_getInstance nil)
(var jm_focus nil)
(var jm_click nil)
(var jm_submissions nil)
(var jm_press nil)
(var jm_key nil)
(var jm_copy nil)
(var jm_paste nil)

(set jstatic_KEY_NONE (fn jstatic_KEY_NONE []
  (when (= jcell_KEY_NONE :jnone) (set jcell_KEY_NONE 0))
  jcell_KEY_NONE))
(set jsetstatic_KEY_NONE (fn jsetstatic_KEY_NONE [value] (set jcell_KEY_NONE value)))

(set jstatic_KEY_BACKSPACE (fn jstatic_KEY_BACKSPACE []
  (when (= jcell_KEY_BACKSPACE :jnone) (set jcell_KEY_BACKSPACE 1))
  jcell_KEY_BACKSPACE))
(set jsetstatic_KEY_BACKSPACE (fn jsetstatic_KEY_BACKSPACE [value] (set jcell_KEY_BACKSPACE value)))

(set jstatic_KEY_DELETE (fn jstatic_KEY_DELETE []
  (when (= jcell_KEY_DELETE :jnone) (set jcell_KEY_DELETE 2))
  jcell_KEY_DELETE))
(set jsetstatic_KEY_DELETE (fn jsetstatic_KEY_DELETE [value] (set jcell_KEY_DELETE value)))

(set jstatic_KEY_LEFT (fn jstatic_KEY_LEFT []
  (when (= jcell_KEY_LEFT :jnone) (set jcell_KEY_LEFT 3))
  jcell_KEY_LEFT))
(set jsetstatic_KEY_LEFT (fn jsetstatic_KEY_LEFT [value] (set jcell_KEY_LEFT value)))

(set jstatic_KEY_RIGHT (fn jstatic_KEY_RIGHT []
  (when (= jcell_KEY_RIGHT :jnone) (set jcell_KEY_RIGHT 4))
  jcell_KEY_RIGHT))
(set jsetstatic_KEY_RIGHT (fn jsetstatic_KEY_RIGHT [value] (set jcell_KEY_RIGHT value)))

(set jstatic_KEY_HOME (fn jstatic_KEY_HOME []
  (when (= jcell_KEY_HOME :jnone) (set jcell_KEY_HOME 5))
  jcell_KEY_HOME))
(set jsetstatic_KEY_HOME (fn jsetstatic_KEY_HOME [value] (set jcell_KEY_HOME value)))

(set jstatic_KEY_END (fn jstatic_KEY_END []
  (when (= jcell_KEY_END :jnone) (set jcell_KEY_END 6))
  jcell_KEY_END))
(set jsetstatic_KEY_END (fn jsetstatic_KEY_END [value] (set jcell_KEY_END value)))

(set jstatic_KEY_ENTER (fn jstatic_KEY_ENTER []
  (when (= jcell_KEY_ENTER :jnone) (set jcell_KEY_ENTER 7))
  jcell_KEY_ENTER))
(set jsetstatic_KEY_ENTER (fn jsetstatic_KEY_ENTER [value] (set jcell_KEY_ENTER value)))

(set jstatic_KEY_ESCAPE (fn jstatic_KEY_ESCAPE []
  (when (= jcell_KEY_ESCAPE :jnone) (set jcell_KEY_ESCAPE 8))
  jcell_KEY_ESCAPE))
(set jsetstatic_KEY_ESCAPE (fn jsetstatic_KEY_ESCAPE [value] (set jcell_KEY_ESCAPE value)))

(set jstatic_service (fn jstatic_service []
  (when (= jcell_service :jnone) (set jcell_service (jnew_0)))
  jcell_service))
(set jsetstatic_service (fn jsetstatic_service [value] (set jcell_service value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDTextInputFocus" :jname "org.allbinary.game.canvas.GDTextInputFocus"} jproto))
    this))

    
(set jm_install (fn jm_install [_service]
        (set jcell_service _service)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_service)))
    
(set jm_focus (fn jm_focus [this _layer]
        (JR/invoke (JR/invoke (JR/invoke _layer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_setFocus true)))
    
(set jm_click (fn jm_click [this _layer _inside]
        (JR/invoke (JR/invoke (JR/invoke _layer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_setFocus _inside)))
    
(set jm_submissions (fn jm_submissions [this _layer]
        0))
    
(set jm_press (fn jm_press [this _layer _x]
    nil))
    
(set jm_key (fn jm_key [this _key _character _isShift _isControl]
        false))
    
(set jm_copy (fn jm_copy [this _isCut]
        ""))
    
(set jm_paste (fn jm_paste [this _text]
        false))

(set jproto @{:java-type "GDTextInputFocus" :java-interfaces [] :jm_focus jm_focus :types_jm_focus_1 ["Any" "GDGameLayer" ]  :jm_focus_1 jm_focus :jm_click jm_click :types_jm_click_2 ["Any" "GDGameLayer" "BOOLEAN" ]  :jm_click_2 jm_click :jm_submissions jm_submissions :types_jm_submissions_1 ["Any" "GDGameLayer" ]  :jm_submissions_1 jm_submissions :jm_press jm_press :types_jm_press_2 ["Any" "GDGameLayer" "INT" ]  :jm_press_2 jm_press :jm_key jm_key :jm_key_4 jm_key :jm_copy jm_copy :jm_copy_1 jm_copy :jm_paste jm_paste :types_jm_paste_1 ["Any" "String" ]  :jm_paste_1 jm_paste})


