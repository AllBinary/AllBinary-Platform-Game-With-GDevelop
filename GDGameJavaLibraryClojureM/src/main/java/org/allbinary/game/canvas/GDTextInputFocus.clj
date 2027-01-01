;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
(ns GDTextInputFocus)

(JR/register 'GDTextInputFocus nil '[])

(def jsv_KEY_NONE (atom 0))
(def jsv_KEY_BACKSPACE (atom 0))
(def jsv_KEY_DELETE (atom 0))
(def jsv_KEY_LEFT (atom 0))
(def jsv_KEY_RIGHT (atom 0))
(def jsv_KEY_HOME (atom 0))
(def jsv_KEY_END (atom 0))
(def jsv_KEY_ENTER (atom 0))
(def jsv_KEY_ESCAPE (atom 0))
(def jsv_service (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_KEY_NONE [] (JR/ensure-init jclinit-state jclinit) @jsv_KEY_NONE)
(defn jstatic_set_KEY_NONE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_KEY_NONE v))
(defn jstatic_KEY_BACKSPACE [] (JR/ensure-init jclinit-state jclinit) @jsv_KEY_BACKSPACE)
(defn jstatic_set_KEY_BACKSPACE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_KEY_BACKSPACE v))
(defn jstatic_KEY_DELETE [] (JR/ensure-init jclinit-state jclinit) @jsv_KEY_DELETE)
(defn jstatic_set_KEY_DELETE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_KEY_DELETE v))
(defn jstatic_KEY_LEFT [] (JR/ensure-init jclinit-state jclinit) @jsv_KEY_LEFT)
(defn jstatic_set_KEY_LEFT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_KEY_LEFT v))
(defn jstatic_KEY_RIGHT [] (JR/ensure-init jclinit-state jclinit) @jsv_KEY_RIGHT)
(defn jstatic_set_KEY_RIGHT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_KEY_RIGHT v))
(defn jstatic_KEY_HOME [] (JR/ensure-init jclinit-state jclinit) @jsv_KEY_HOME)
(defn jstatic_set_KEY_HOME [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_KEY_HOME v))
(defn jstatic_KEY_END [] (JR/ensure-init jclinit-state jclinit) @jsv_KEY_END)
(defn jstatic_set_KEY_END [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_KEY_END v))
(defn jstatic_KEY_ENTER [] (JR/ensure-init jclinit-state jclinit) @jsv_KEY_ENTER)
(defn jstatic_set_KEY_ENTER [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_KEY_ENTER v))
(defn jstatic_KEY_ESCAPE [] (JR/ensure-init jclinit-state jclinit) @jsv_KEY_ESCAPE)
(defn jstatic_set_KEY_ESCAPE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_KEY_ESCAPE v))
(defn jstatic_service [] (JR/ensure-init jclinit-state jclinit) @jsv_service)
(defn jstatic_set_service [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_service v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_KEY_NONE 0)
    (reset! jsv_KEY_BACKSPACE 1)
    (reset! jsv_KEY_DELETE 2)
    (reset! jsv_KEY_LEFT 3)
    (reset! jsv_KEY_RIGHT 4)
    (reset! jsv_KEY_HOME 5)
    (reset! jsv_KEY_END 6)
    (reset! jsv_KEY_ENTER 7)
    (reset! jsv_KEY_ESCAPE 8)
    (reset! jsv_service (GDTextInputFocus/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDTextInputFocus)] (jinit_0 o) o))

    
(defn jm_install_1 [p_service]
  (let [this nil l_service p_service]
        (GDTextInputFocus/jstatic_set_service l_service)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDTextInputFocus/jstatic_service)))

    
(defn jm_focus_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_setFocus_1 true)))
(JR/signature 'GDTextInputFocus :jm_focus_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_focus_1)

    
(defn jm_click_2 [this p_layer p_inside]
  (let [ l_layer p_layer l_inside p_inside]
        (JR/invoke (JR/invoke (JR/invoke l_layer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_setFocus_1 l_inside)))
(JR/signature 'GDTextInputFocus :jm_click_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_click_2)

    
(defn jm_submissions_1 [this p_layer]
  (let [ l_layer p_layer]
        0))
(JR/signature 'GDTextInputFocus :jm_submissions_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_submissions_1)

    
(defn jm_press_2 [this p_layer p_x]
  (let [ l_layer p_layer l_x p_x]
        nil))
(JR/signature 'GDTextInputFocus :jm_press_2 "Lorg/allbinary/game/layer/GDGameLayer;I" 'jm_press_2)

    
(defn jm_key_4 [this p_key p_character p_isShift p_isControl]
  (let [ l_key p_key l_character p_character l_isShift p_isShift l_isControl p_isControl]
        false))
(JR/signature 'GDTextInputFocus :jm_key_4 "ICZZ" 'jm_key_4)

    
(defn jm_copy_1 [this p_isCut]
  (let [ l_isCut p_isCut]
        ""))
(JR/signature 'GDTextInputFocus :jm_copy_1 "Z" 'jm_copy_1)

    
(defn jm_paste_1 [this p_text]
  (let [ l_text p_text]
        false))
(JR/signature 'GDTextInputFocus :jm_paste_1 "Ljava/lang/String;" 'jm_paste_1)



