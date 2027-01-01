;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Local queued dialogue and choices. The event sheet owns the results of each choice. 
(ns GDDialogueBox)

(JR/register 'GDDialogueBox nil '[])

(def jsv_EMPTY (atom nil))
(def jsv_WIDTH (atom 0))
(def jsv_HEIGHT (atom 0))
(def jsv_BODY_LEFT (atom 0))
(def jsv_BODY_TOP (atom 0))
(def jsv_BODY_WIDTH (atom 0))
(def jsv_FULL_LEFT (atom 0))
(def jsv_BUTTON_WIDTH (atom 0))
(def jsv_BUTTON_HEIGHT (atom 0))
(def jsv_SIDE_MARGIN (atom 0))
(def jsv_MINIMUM_WIDTH (atom 0))
(def jsv_GAP (atom 0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))
(defn jstatic_WIDTH [] (JR/ensure-init jclinit-state jclinit) @jsv_WIDTH)
(defn jstatic_set_WIDTH [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_WIDTH v))
(defn jstatic_HEIGHT [] (JR/ensure-init jclinit-state jclinit) @jsv_HEIGHT)
(defn jstatic_set_HEIGHT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_HEIGHT v))
(defn jstatic_BODY_LEFT [] (JR/ensure-init jclinit-state jclinit) @jsv_BODY_LEFT)
(defn jstatic_set_BODY_LEFT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_BODY_LEFT v))
(defn jstatic_BODY_TOP [] (JR/ensure-init jclinit-state jclinit) @jsv_BODY_TOP)
(defn jstatic_set_BODY_TOP [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_BODY_TOP v))
(defn jstatic_BODY_WIDTH [] (JR/ensure-init jclinit-state jclinit) @jsv_BODY_WIDTH)
(defn jstatic_set_BODY_WIDTH [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_BODY_WIDTH v))
(defn jstatic_FULL_LEFT [] (JR/ensure-init jclinit-state jclinit) @jsv_FULL_LEFT)
(defn jstatic_set_FULL_LEFT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_FULL_LEFT v))
(defn jstatic_BUTTON_WIDTH [] (JR/ensure-init jclinit-state jclinit) @jsv_BUTTON_WIDTH)
(defn jstatic_set_BUTTON_WIDTH [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_BUTTON_WIDTH v))
(defn jstatic_BUTTON_HEIGHT [] (JR/ensure-init jclinit-state jclinit) @jsv_BUTTON_HEIGHT)
(defn jstatic_set_BUTTON_HEIGHT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_BUTTON_HEIGHT v))
(defn jstatic_SIDE_MARGIN [] (JR/ensure-init jclinit-state jclinit) @jsv_SIDE_MARGIN)
(defn jstatic_set_SIDE_MARGIN [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_SIDE_MARGIN v))
(defn jstatic_MINIMUM_WIDTH [] (JR/ensure-init jclinit-state jclinit) @jsv_MINIMUM_WIDTH)
(defn jstatic_set_MINIMUM_WIDTH [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_MINIMUM_WIDTH v))
(defn jstatic_GAP [] (JR/ensure-init jclinit-state jclinit) @jsv_GAP)
(defn jstatic_set_GAP [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_GAP v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDDialogueBox/jnew_11 0 false false false false false false false "" 0 (JR/anew "INT" 1 0)))
    (reset! jsv_WIDTH 0)
    (reset! jsv_HEIGHT 1)
    (reset! jsv_BODY_LEFT 2)
    (reset! jsv_BODY_TOP 3)
    (reset! jsv_BODY_WIDTH 4)
    (reset! jsv_FULL_LEFT 5)
    (reset! jsv_BUTTON_WIDTH 6)
    (reset! jsv_BUTTON_HEIGHT 7)
    (reset! jsv_SIDE_MARGIN 8)
    (reset! jsv_MINIMUM_WIDTH 9)
    (reset! jsv_GAP 10)
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :lines nil)
  (JR/fdefault this :ids nil)
  (JR/fdefault this :labels nil)
  (JR/fdefault this :starts nil)
  (JR/fdefault this :ends nil)
  (JR/fdefault this :initialSpeed 0.0)
  (JR/fdefault this :openOnAdd false)
  (JR/fdefault this :anywhere false)
  (JR/fdefault this :initialPause false)
  (JR/fdefault this :escape false)
  (JR/fdefault this :initialPortrait false)
  (JR/fdefault this :closeAtEnd false)
  (JR/fdefault this :controls false)
  (JR/fdefault this :widthMode nil)
  (JR/fdefault this :spacing 0)
  (JR/fdefault this :style nil)
  (JR/fdefault this :bounds nil)
  (JR/fdefault this :current 0)
  (JR/fdefault this :focused 0)
  (JR/fdefault this :speed 0.0)
  (JR/fdefault this :revealed 0.0)
  (JR/fdefault this :priorScale 0.0)
  (JR/fdefault this :open false)
  (JR/fdefault this :pause false)
  (JR/fdefault this :portrait false)
  (JR/fdefault this :pendingClose false)
  (JR/fdefault this :layoutDirty false)
  (JR/fdefault this :picked nil)
  (JR/fdefault this :inputFrame 0)
  (JR/fdefault this :openedFrame 0)
  (JR/fdefault this :pickedFrame 0)
  (JR/fdefault this :advancedFrame 0)
  (JR/fdefault this :typedFrame 0)
  (JR/fdefault this :finishedFrame 0)
    (JR/fset this :lines (JR/jvm-new java.util.ArrayList))
    (JR/fset this :ids (JR/jvm-new java.util.ArrayList))
    (JR/fset this :labels (JR/jvm-new java.util.ArrayList))
    (JR/fset this :starts (JR/jvm-new java.util.ArrayList))
    (JR/fset this :ends (JR/jvm-new java.util.ArrayList))
    (JR/fset this :bounds (JR/anew "INT" 1 0))
    (JR/fset this :priorScale 1.0)
    (JR/fset this :picked "")
    (JR/fset this :inputFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :openedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :pickedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :advancedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :typedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :finishedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
  this)

    
(defn jinit_11 [this p_speed p_openOnAdd p_anywhere p_pause p_escape p_portrait p_closeAtEnd p_controls p_widthMode p_spacing p_style]
  (let [ l_speed p_speed l_openOnAdd p_openOnAdd l_anywhere p_anywhere l_pause p_pause l_escape p_escape l_portrait p_portrait l_closeAtEnd p_closeAtEnd l_controls p_controls l_widthMode p_widthMode l_spacing p_spacing l_style p_style]
    nil (jinitfields this)
        (JR/fset this :initialSpeed l_speed)
        (JR/fset this :openOnAdd l_openOnAdd)
        (JR/fset this :anywhere l_anywhere)
        (JR/fset this :initialPause l_pause)
        (JR/fset this :escape l_escape)
        (JR/fset this :initialPortrait l_portrait)
        (JR/fset this :closeAtEnd l_closeAtEnd)
        (JR/fset this :controls l_controls)
        (JR/fset this :widthMode l_widthMode)
        (JR/fset this :spacing l_spacing)
        (JR/fset this :style l_style)
        (GDDialogueBox/jm_reset_0 this))
  this)

(defn jnew_11 [p_speed p_openOnAdd p_anywhere p_pause p_escape p_portrait p_closeAtEnd p_controls p_widthMode p_spacing p_style ]
  (let [o (JR/alloc 'GDDialogueBox)] (jinit_11 o p_speed p_openOnAdd p_anywhere p_pause p_escape p_portrait p_closeAtEnd p_controls p_widthMode p_spacing p_style) o))

    
(defn jm_reset_0 [this]
  (let []
        (GDDialogueBox/jm_clear_0 this)
        (JR/fset this :open false)
        (JR/fset this :pause (JR/fget this :initialPause))
        (JR/fset this :portrait (JR/fget this :initialPortrait))
        (JR/fset this :speed (JR/fget this :initialSpeed))
        (JR/fset this :inputFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :openedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :pickedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :finishedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :advancedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :typedFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :picked "")))

    
(defn jm_clear_0 [this]
  (let []
        (JR/invoke (JR/fget this :lines) :jm_clear_0)
        (JR/invoke (JR/fget this :ids) :jm_clear_0)
        (JR/invoke (JR/fget this :labels) :jm_clear_0)
        (JR/fset this :current 0)
        (JR/fset this :focused 0)
        (JR/fset this :revealed 0.0)
        (JR/fset this :layoutDirty true)
        (JR/fset this :bounds (JR/anew "INT" 1 0))))

    
(defn jm_setPause_2 [this p_state p_pause]
  (let [ l_state p_state l_pause p_pause]
        (if (and (JR/fget this :open) (not= (JR/fget this :pause) l_pause))
            (do
            (if l_pause
                (do
                (JR/fset this :priorScale (JR/fget l_state :timeScale))
                (JR/fset l_state :timeScale 0.0))
                (do
                (JR/fset l_state :timeScale (JR/fget this :priorScale))))))
        (JR/fset this :pause l_pause)))
(JR/signature 'GDDialogueBox :jm_setPause_2 "Lorg/allbinary/game/canvas/GDInstructionState;Z" 'jm_setPause_2)

    
(defn jm_setPortrait_1 [this p_portrait]
  (let [ l_portrait p_portrait]
        (JR/fset this :portrait l_portrait)
        (JR/fset this :layoutDirty true)))
(JR/signature 'GDDialogueBox :jm_setPortrait_1 "Z" 'jm_setPortrait_1)

    
(defn jm_setSpeed_1 [this p_speed]
  (let [ l_speed p_speed]
        (JR/fset this :speed l_speed)
        (if (<= l_speed 0.0)
            (do
            (GDDialogueBox/jm_skip_0 this)))))
(JR/signature 'GDDialogueBox :jm_setSpeed_1 "D" 'jm_setSpeed_1)

    
(defn jm_open_1 [this p_state]
  (let [ l_state p_state]
        (if (and (not (JR/fget this :open)) (JR/fget this :pause))
            (do
            (JR/fset this :priorScale (JR/fget l_state :timeScale))
            (JR/fset l_state :timeScale 0.0)))
        (JR/fset this :open true)
        (JR/fset this :openedFrame (JR/invoke l_state :jm_frameIndex_0))
        (JR/fset this :inputFrame (JR/fget this :openedFrame))
        (JR/fset this :pendingClose false)
        (JR/fset this :current 0)
        (GDDialogueBox/jm_loadLine_0 this)))
(JR/signature 'GDDialogueBox :jm_open_1 "Lorg/allbinary/game/canvas/GDInstructionState;" 'jm_open_1)

    
(defn jm_close_1 [this p_state]
  (let [ l_state p_state]
        (if (and (JR/fget this :open) (JR/fget this :pause))
            (do
            (JR/fset l_state :timeScale (JR/fget this :priorScale))))
        (JR/fset this :open false)
        (JR/fset this :pendingClose false)))
(JR/signature 'GDDialogueBox :jm_close_1 "Lorg/allbinary/game/canvas/GDInstructionState;" 'jm_close_1)

    
(defn jm_addLine_5 [this p_state p_speaker p_body p_portrait p_replace]
  (let [ l_state p_state l_speaker p_speaker l_body p_body l_portrait p_portrait l_replace p_replace]
        (if l_replace
            (do
            (GDDialogueBox/jm_clear_0 this)))
        (JR/invoke (JR/fget this :lines) :jm_add_1 (GDDialogueBox_Line/jnew_3 l_speaker l_body l_portrait))
        (JR/fset this :pendingClose false)
        (if (and (not (JR/fget this :open)) (or (JR/fget this :openOnAdd) l_replace))
            (do
            (GDDialogueBox/jm_open_1 this l_state))
            (if (== (JR/invoke (JR/fget this :lines) :jm_size_0) 1)
            (do
            (GDDialogueBox/jm_loadLine_0 this))))))
(JR/signature 'GDDialogueBox :jm_addLine_5 "Lorg/allbinary/game/canvas/GDInstructionState;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z" 'jm_addLine_5)

    
(defn jm_addChoice_2 [this p_id p_label]
  (let [ l_id p_id l_label p_label]
        (JR/invoke (JR/fget this :ids) :jm_add_1 l_id)
        (JR/invoke (JR/fget this :labels) :jm_add_1 l_label)
        (JR/fset this :layoutDirty true)))
(JR/signature 'GDDialogueBox :jm_addChoice_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_addChoice_2)

    
(defn jm_loadLine_0 [this]
  (let []
        (JR/fset this :focused 0)
        (JR/fset this :revealed 0.0)
        (JR/fset this :layoutDirty true)
        (if (<= (JR/fget this :speed) 0.0)
            (do
            (GDDialogueBox/jm_skip_0 this)))))

    
(defn jm_skip_0 [this]
  (let []
        (if (< (JR/fget this :current) (JR/invoke (JR/fget this :lines) :jm_size_0))
            (do
            (JR/fset this :revealed (double (JR/c2i (JR/invoke (JR/fget (JR/invoke (JR/fget this :lines) :jm_get_1 (JR/fget this :current)) :body) :jm_length_0))))))))

    
(defn jm_typing_0 [this]
  (let []
        (and (and (JR/fget this :open) (< (JR/fget this :current) (JR/invoke (JR/fget this :lines) :jm_size_0))) (< (JR/fget this :revealed) (double (JR/c2i (JR/invoke (JR/fget (JR/invoke (JR/fget this :lines) :jm_get_1 (JR/fget this :current)) :body) :jm_length_0)))))))

    
(defn jm_waiting_0 [this]
  (let []
        (and (and (and (JR/fget this :open) (not (GDDialogueBox/jm_typing_0 this))) (== (unchecked-int (unchecked-add (JR/fget this :current) 1)) (JR/invoke (JR/fget this :lines) :jm_size_0))) (not (JR/invoke (JR/fget this :ids) :jm_isEmpty_0)))))

    
(defn jm_isOpen_0 [this]
  (let []
        (JR/fget this :open)))

    
(defn jm_finished_1 [this p_frame]
  (let [ l_frame p_frame]
        (== (JR/fget this :finishedFrame) l_frame)))
(JR/signature 'GDDialogueBox :jm_finished_1 "J" 'jm_finished_1)

    
(defn jm_advanced_1 [this p_frame]
  (let [ l_frame p_frame]
        (== (JR/fget this :advancedFrame) l_frame)))
(JR/signature 'GDDialogueBox :jm_advanced_1 "J" 'jm_advanced_1)

    
(defn jm_typed_1 [this p_frame]
  (let [ l_frame p_frame]
        (== (JR/fget this :typedFrame) l_frame)))
(JR/signature 'GDDialogueBox :jm_typed_1 "J" 'jm_typed_1)

    
(defn jm_chose_1 [this p_frame]
  (let [ l_frame p_frame]
        (== (JR/fget this :pickedFrame) l_frame)))
(JR/signature 'GDDialogueBox :jm_chose_1 "J" 'jm_chose_1)

    
(defn jm_picked_1 [this p_frame]
  (let [ l_frame p_frame]
        (if (GDDialogueBox/jm_chose_1 this l_frame) (JR/fget this :picked) "")))
(JR/signature 'GDDialogueBox :jm_picked_1 "J" 'jm_picked_1)

    
(defn jm_focusedChoice_0 [this]
  (let []
        (if (GDDialogueBox/jm_waiting_0 this) (JR/invoke (JR/fget this :ids) :jm_get_1 (JR/fget this :focused)) "")))

    
(defn jm_speaker_0 [this]
  (let []
        (if (JR/invoke (JR/fget this :lines) :jm_isEmpty_0) "" (JR/fget (JR/invoke (JR/fget this :lines) :jm_get_1 (JR/fget this :current)) :speaker))))

    
(defn jm_portrait_0 [this]
  (let []
        (if (JR/invoke (JR/fget this :lines) :jm_isEmpty_0) "" (JR/fget (JR/invoke (JR/fget this :lines) :jm_get_1 (JR/fget this :current)) :portrait))))

    
(defn jm_lineIndex_0 [this]
  (let []
        (JR/fget this :current)))

    
(defn jm_lineCount_0 [this]
  (let []
        (JR/invoke (JR/fget this :lines) :jm_size_0)))

    
(defn jm_advance_1 [this p_state]
  (let [ l_state p_state](JR/method
        (if (or (not (JR/fget this :open)) (JR/invoke (JR/fget this :lines) :jm_isEmpty_0))
            (do
            (JR/jreturn)))
        (if (GDDialogueBox/jm_typing_0 this)
            (do
            (GDDialogueBox/jm_skip_0 this))
            (if (GDDialogueBox/jm_waiting_0 this)
            (do
            (JR/fset this :picked (JR/invoke (JR/fget this :ids) :jm_get_1 (JR/fget this :focused)))
            (JR/fset this :pickedFrame (JR/invoke l_state :jm_frameIndex_0))
            (GDDialogueBox/jm_clear_0 this)
            (JR/fset this :pendingClose (JR/fget this :closeAtEnd)))
            (if (< (unchecked-int (unchecked-add (JR/fget this :current) 1)) (JR/invoke (JR/fget this :lines) :jm_size_0))
            (do
            (JR/finc this :current 1 :int false)
            (JR/fset this :advancedFrame (JR/invoke l_state :jm_frameIndex_0))
            (GDDialogueBox/jm_loadLine_0 this))
            (do
            (JR/fset this :finishedFrame (JR/invoke l_state :jm_frameIndex_0))
            (GDDialogueBox/jm_clear_0 this)
            (if (JR/fget this :closeAtEnd)
                (do
                (GDDialogueBox/jm_close_1 this l_state))))))))))
(JR/signature 'GDDialogueBox :jm_advance_1 "Lorg/allbinary/game/canvas/GDInstructionState;" 'jm_advance_1)

    
(defn jm_input_2 [this p_state p_layer]
  (let [ l_state p_state l_layer p_layer l_frame (volatile! nil) l_before (volatile! nil) l_hit (volatile! nil)](JR/method
        (vreset! l_frame (JR/invoke l_state :jm_frameIndex_0))
        (if (or (not (JR/fget this :open)) (== (JR/fget this :inputFrame) @l_frame))
            (do
            (JR/jreturn)))
        (JR/fset this :inputFrame @l_frame)
        (if (JR/fget this :pendingClose)
            (do
            (GDDialogueBox/jm_close_1 this l_state)
            (JR/jreturn)))
        (if (GDDialogueBox/jm_typing_0 this)
            (do
            (vreset! l_before (JR/d2i (JR/fget this :revealed)))
            (JR/fset this :revealed (min (JR/invoke (JR/fget (JR/invoke (JR/fget this :lines) :jm_get_1 (JR/fget this :current)) :body) :jm_length_0) (JR/add (JR/fget this :revealed) (* (JR/fget this :speed) (JR/fget l_state :dialogueDelta)))))
            (if (> (JR/d2i (JR/fget this :revealed)) @l_before)
                (do
                (JR/fset this :typedFrame @l_frame)))))
        (if (or (or (or (not (JR/fget this :controls)) (not (JR/invoke l_layer :jm_isVisible_0))) (not (JR/invoke l_state :jm_layerVisible_1 (JR/fget (JR/fget l_layer :gdObject) :gdLayerName)))) (< (unchecked-subtract @l_frame (JR/fget this :openedFrame)) 2))
            (do
            (JR/jreturn)))
        (if (and (JR/fget this :escape) (JR/invoke l_state :jm_justPressed_1 "Escape"))
            (do
            (GDDialogueBox/jm_close_1 this l_state)
            (JR/jreturn)))
        (if (GDDialogueBox/jm_waiting_0 this)
            (do
            (if (not (== (JR/alen (JR/fget this :bounds)) (unchecked-int (unchecked-add 2 (unchecked-int (unchecked-multiply 4 (JR/invoke (JR/fget this :ids) :jm_size_0)))))))
                (do
                (GDDialogueBox/jm_choiceBounds_2 this (JR/invoke l_layer :jm_getYP_0) (JR/anew "INT" 1 0))))
            (vreset! l_hit (JR/invoke l_state :jm_titleHit_2 l_layer (JR/fget this :bounds)))
            (if (>= @l_hit 0)
                (do
                (JR/fset this :focused @l_hit)
                (GDDialogueBox/jm_advance_1 this l_state)
                (JR/jreturn)))
            (if (or (JR/invoke l_state :jm_justPressed_1 "Up") (JR/invoke l_state :jm_justPressed_1 "w"))
                (do
                (JR/fset this :focused (rem (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/fget this :focused) (JR/invoke (JR/fget this :ids) :jm_size_0))) 1)) (JR/invoke (JR/fget this :ids) :jm_size_0))))
                (if (or (JR/invoke l_state :jm_justPressed_1 "Down") (JR/invoke l_state :jm_justPressed_1 "s"))
                (do
                (JR/fset this :focused (rem (unchecked-int (unchecked-add (JR/fget this :focused) 1)) (JR/invoke (JR/fget this :ids) :jm_size_0)))))))
            (if (if (JR/fget this :anywhere) (JR/invoke l_state :jm_hasDialogueClick_0) (JR/invoke l_state :jm_clicked_1 l_layer))
            (do
            (GDDialogueBox/jm_advance_1 this l_state)
            (JR/jreturn))))
        (if (or (JR/invoke l_state :jm_justPressed_1 "Space") (JR/invoke l_state :jm_justPressed_1 "Return"))
            (do
            (GDDialogueBox/jm_advance_1 this l_state))))))
(JR/signature 'GDDialogueBox :jm_input_2 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_input_2)

    
(defn jm_choiceBounds_2 [this p_originY p_measured]
  (let [ l_originY p_originY l_measured p_measured l_width (volatile! nil) l_height (volatile! nil) l_margin (volatile! nil) l_h (volatile! nil) l_stack (volatile! nil) l_gap (volatile! nil) l_top (volatile! nil) l_shape (volatile! nil) l_widest (volatile! nil) l_ (volatile! nil) l_label (volatile! nil) l_w (volatile! nil) l_text (volatile! nil) l_start (volatile! nil) l_i (volatile! nil)]
        (vreset! l_width (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_WIDTH)))
        (vreset! l_height (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_HEIGHT)))
        (vreset! l_margin (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_SIDE_MARGIN)))
        (vreset! l_h (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_BUTTON_HEIGHT)))
        (vreset! l_stack (unchecked-int (unchecked-subtract (unchecked-int (unchecked-multiply (JR/invoke (JR/fget this :ids) :jm_size_0) (unchecked-int (unchecked-add @l_h (JR/fget this :spacing))))) (JR/fget this :spacing))))
        (vreset! l_gap (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_GAP)))
        (vreset! l_top (if (>= l_originY (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_stack @l_gap)) 8))) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-negate (JR/c2i @l_stack))) @l_gap)) (unchecked-int (unchecked-add @l_height @l_gap))))
        (vreset! l_shape (JR/anew "INT" 1 (unchecked-int (unchecked-add 2 (unchecked-int (unchecked-multiply 4 (JR/invoke (JR/fget this :ids) :jm_size_0)))))))
        (JR/aset* @l_shape 0 @l_width)
        (JR/aset* @l_shape 1 @l_height)
        (vreset! l_widest 0)
        (let [jfe_N97725 l_measured jfi_N97725 (volatile! 0)]
            (JR/jfor false false (< @jfi_N97725 (JR/alen jfe_N97725)) (vswap! jfi_N97725 inc) (vreset! l_label (JR/aget* jfe_N97725 @jfi_N97725))
            (vreset! l_widest (max @l_widest @l_label))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :ids) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_w (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_BUTTON_WIDTH)))
            (if (and (< @l_i (JR/alen l_measured)) (JR/invoke (JR/fget this :widthMode) :jm_startsWith_1 "Fit to"))
                (do
                (vreset! l_text (if (JR/sequals (JR/fget this :widthMode) "Fit to each label") (JR/aget* l_measured @l_i) @l_widest))
                (vreset! l_w (min (unchecked-int (unchecked-subtract @l_width (unchecked-int (unchecked-multiply 2 @l_margin)))) (max (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_MINIMUM_WIDTH)) (unchecked-int (unchecked-add @l_text @l_h)))))))
            (vreset! l_start (unchecked-int (unchecked-add 2 (unchecked-int (unchecked-multiply @l_i 4)))))
            (JR/aset* @l_shape @l_start (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_width @l_margin)) @l_w)))
            (JR/aset* @l_shape (unchecked-int (unchecked-add @l_start 1)) (unchecked-int (unchecked-add @l_top (unchecked-int (unchecked-multiply @l_i (unchecked-int (unchecked-add @l_h (JR/fget this :spacing))))))))
            (JR/aset* @l_shape (unchecked-int (unchecked-add @l_start 2)) @l_w)
            (JR/aset* @l_shape (unchecked-int (unchecked-add @l_start 3)) @l_h)))
        (JR/fset this :bounds @l_shape)))
(JR/signature 'GDDialogueBox :jm_choiceBounds_2 "I[I" 'jm_choiceBounds_2)

    
(defn jm_layoutBodyText_3 [this p_text p_font p_width]
  (let [ l_text p_text l_font p_font l_width p_width l_first (volatile! nil) l_end (volatile! nil) l_space (volatile! nil)]
        (JR/invoke (JR/fget this :starts) :jm_clear_0)
        (JR/invoke (JR/fget this :ends) :jm_clear_0)
        (vreset! l_first 0)
        (JR/jwhile false false (< @l_first (JR/slength l_text))
            (vreset! l_end @l_first)
            (vreset! l_space (unchecked-int (unchecked-negate (JR/c2i 1))))
            (JR/jwhile true false (and (< @l_end (JR/slength l_text)) (not (== (JR/c2i (JR/char-at l_text @l_end)) (JR/c2i \newline))))
                (if (and (> @l_end @l_first) (> (JR/invoke l_font :jm_stringWidth_1 (JR/invoke l_text :jm_substring_2 @l_first (unchecked-int (unchecked-add @l_end 1)))) l_width))
                    (do
                    (JR/jbreak)))
                (if (== (JR/c2i (JR/char-at l_text @l_end)) (JR/c2i \space))
                    (do
                    (vreset! l_space @l_end)))
                (JR/vinc l_end 1 :int false))
            (if (and (and (< @l_end (JR/slength l_text)) (not (== (JR/c2i (JR/char-at l_text @l_end)) (JR/c2i \newline)))) (> @l_space @l_first))
                (do
                (vreset! l_end @l_space)))
            (JR/invoke (JR/fget this :starts) :jm_add_1 @l_first)
            (JR/invoke (JR/fget this :ends) :jm_add_1 @l_end)
            (vreset! l_first @l_end)
            (JR/jwhile false false (and (< @l_first (JR/slength l_text)) (== (JR/c2i (JR/char-at l_text @l_first)) (JR/c2i \space)))
                (JR/vinc l_first 1 :int false))
            (if (and (< @l_first (JR/slength l_text)) (== (JR/c2i (JR/char-at l_text @l_first)) (JR/c2i \newline)))
                (do
                (JR/vinc l_first 1 :int false))))))
(JR/signature 'GDDialogueBox :jm_layoutBodyText_3 "Ljava/lang/String;Ljavax/microedition/lcdui/Font;I" 'jm_layoutBodyText_3)

    
(defn jm_paint_5 [this p_graphics p_x p_y p_width p_height]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_width p_width l_height p_height l_line (volatile! nil) l_previous (volatile! nil) l_color (volatile! nil) l_sx (volatile! nil) l_sy (volatile! nil) l_hasPortrait (volatile! nil) l_left (volatile! nil) l_textWidth (volatile! nil) l_top (volatile! nil) l_accent (volatile! nil) l_normal (volatile! nil) l_bold (volatile! nil) l_widths (volatile! nil) l_i (volatile! nil) l_plate (volatile! nil) l_inset (volatile! nil) l_size (volatile! nil) l_start (volatile! nil) l_end (volatile! nil) l_bx (volatile! nil) l_by (volatile! nil) l_w (volatile! nil) l_h (volatile! nil)](JR/method
        (if (or (or (or (not (JR/fget this :open)) (JR/invoke (JR/fget this :lines) :jm_isEmpty_0)) (<= l_width 0)) (<= l_height 0))
            (do
            (JR/jreturn)))
        (vreset! l_line (JR/invoke (JR/fget this :lines) :jm_get_1 (JR/fget this :current)))
        (vreset! l_previous (JR/invoke l_graphics :jm_getFont_0))
        (vreset! l_color (JR/invoke l_graphics :jm_getColor_0))
        (vreset! l_sx (/ (double (double (JR/c2i l_width))) (double (JR/c2i (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_WIDTH))))))
        (vreset! l_sy (/ (double (double (JR/c2i l_height))) (double (JR/c2i (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_HEIGHT))))))
        (vreset! l_hasPortrait (and (and (JR/fget this :portrait) (not (JR/invoke (JR/fget @l_line :portrait) :jm_isEmpty_0))) (< (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_FULL_LEFT)) (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_BODY_LEFT)))))
        (vreset! l_left (if @l_hasPortrait (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_BODY_LEFT)) (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_FULL_LEFT))))
        (vreset! l_textWidth (max 1 (JR/d2i (* (double (JR/c2i (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_BODY_WIDTH)) (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_BODY_LEFT)))) @l_left)))) @l_sx))))
        (vreset! l_top (unchecked-int (unchecked-add l_y (JR/d2i (* (double (JR/c2i (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_BODY_TOP)))) @l_sy)))))
        (vreset! l_accent (if (> (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_WIDTH)) 800) (unchecked-int 0x296451) (unchecked-int 0x246181)))
        (try (do
            (vreset! l_normal (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_PLAIN") (max 10 (JR/idiv l_height 11))))
            (vreset! l_bold (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") (max 10 (JR/idiv l_height 11))))
            (if (JR/fget this :layoutDirty)
                (do
                (GDDialogueBox/jm_layoutBodyText_3 this (JR/fget @l_line :body) @l_normal @l_textWidth)
                (vreset! l_widths (JR/anew "INT" 1 (JR/invoke (JR/fget this :labels) :jm_size_0)))
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i (JR/alen @l_widths)) (do (JR/vinc l_i 1 :int false))
                    (JR/aset* @l_widths @l_i (JR/d2i (java.lang.Math/ceil (double (/ (double (double (JR/c2i (JR/invoke @l_bold :jm_stringWidth_1 (JR/invoke (JR/fget this :labels) :jm_get_1 @l_i))))) @l_sx)))))))
                (GDDialogueBox/jm_choiceBounds_2 this (JR/d2i (/ (double (double (JR/c2i l_y))) @l_sy)) @l_widths)
                (JR/fset this :layoutDirty false)))
            (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics l_x (unchecked-int (unchecked-add l_y (JR/idiv l_height 8))) l_width (JR/idiv (unchecked-int (unchecked-multiply l_height 7)) 8) @l_accent)
            (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics (unchecked-int (unchecked-add l_x 4)) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_y (JR/idiv l_height 8))) 4)) (unchecked-int (unchecked-subtract l_width 8)) (unchecked-int (unchecked-subtract (JR/idiv (unchecked-int (unchecked-multiply l_height 7)) 8) 8)) (unchecked-int 0x162338))
            (JR/invoke l_graphics :jm_setFont_1 @l_bold)
            (if (not (JR/invoke (JR/fget @l_line :speaker) :jm_isEmpty_0))
                (do
                (vreset! l_plate (min (JR/idiv (unchecked-int (unchecked-multiply l_width 4)) 5) (max (JR/idiv l_width 4) (unchecked-int (unchecked-add (JR/invoke @l_bold :jm_stringWidth_1 (JR/fget @l_line :speaker)) 40)))))
                (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics (unchecked-int (unchecked-add l_x (JR/idiv l_width 16))) l_y @l_plate (JR/idiv l_height 4) @l_accent)
                (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget @l_line :speaker) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_x (JR/idiv l_width 16))) (JR/idiv @l_plate 2))) (unchecked-int (unchecked-add l_y (JR/idiv l_height 8))))))
            (if @l_hasPortrait
                (do
                (vreset! l_inset (unchecked-int (unchecked-add l_x (JR/d2i (* (double (JR/c2i (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_FULL_LEFT)))) @l_sx)))))
                (vreset! l_size (unchecked-int (unchecked-subtract (JR/d2i (* (double (JR/c2i (unchecked-int (unchecked-subtract @l_left (JR/aget* (JR/fget this :style) (GDDialogueBox/jstatic_FULL_LEFT)))))) @l_sx)) 14)))
                (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics @l_inset @l_top @l_size @l_size @l_accent)
                (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget @l_line :portrait) (unchecked-int (unchecked-add @l_inset (JR/idiv @l_size 2))) (unchecked-int (unchecked-add @l_top (JR/idiv @l_size 2))))))
            (JR/invoke l_graphics :jm_setFont_1 @l_normal)
            (do (vreset! l_i 0)
                (JR/jfor false true (< @l_i (JR/invoke (JR/fget this :starts) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_start (JR/invoke (JR/fget this :starts) :jm_get_1 @l_i))
                (vreset! l_end (min (JR/invoke (JR/fget this :ends) :jm_get_1 @l_i) (JR/d2i (JR/fget this :revealed))))
                (if (<= @l_end @l_start)
                    (do
                    (JR/jcontinue)))
                (JR/scall 'GDSettingsDialog :jm_text_5 l_graphics (JR/invoke (JR/fget @l_line :body) :jm_substring_2 @l_start @l_end) (unchecked-int (unchecked-add l_x (JR/d2i (* (double (JR/c2i @l_left)) @l_sx)))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_top (unchecked-int (unchecked-multiply @l_i (JR/invoke @l_normal :jm_getHeight_0))))) (JR/idiv (JR/invoke @l_normal :jm_getHeight_0) 2))) (unchecked-int 0xffffff))))
            (if (GDDialogueBox/jm_waiting_0 this)
                (do
                (JR/invoke l_graphics :jm_setFont_1 @l_bold)
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i (JR/invoke (JR/fget this :ids) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                    (vreset! l_start (unchecked-int (unchecked-add 2 (unchecked-int (unchecked-multiply 4 @l_i)))))
                    (vreset! l_bx (unchecked-int (unchecked-add l_x (JR/d2i (* (double (JR/c2i (JR/aget* (JR/fget this :bounds) @l_start))) @l_sx)))))
                    (vreset! l_by (unchecked-int (unchecked-add l_y (JR/d2i (* (double (JR/c2i (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_start 1))))) @l_sy)))))
                    (vreset! l_w (JR/d2i (* (double (JR/c2i (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_start 2))))) @l_sx)))
                    (vreset! l_h (JR/d2i (* (double (JR/c2i (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_start 3))))) @l_sy)))
                    (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics @l_bx @l_by @l_w @l_h (if (== @l_i (JR/fget this :focused)) (unchecked-int 0x8c5b26) @l_accent))
                    (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/invoke (JR/fget this :labels) :jm_get_1 @l_i) (unchecked-int (unchecked-add @l_bx (JR/idiv @l_w 2))) (unchecked-int (unchecked-add @l_by (JR/idiv @l_h 2)))))))
                (if (not (GDDialogueBox/jm_typing_0 this))
                (do
                (JR/scall 'GDSettingsDialog :jm_text_5 l_graphics ">" (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_x l_width)) 46)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_y l_height)) 34)) (unchecked-int 0xffdc84))))))
            (finally
            (JR/invoke l_graphics :jm_setFont_1 @l_previous)
            (JR/invoke l_graphics :jm_setColor_1 @l_color))))))
(JR/signature 'GDDialogueBox :jm_paint_5 "Ljavax/microedition/lcdui/Graphics;IIII" 'jm_paint_5)


(ns GDDialogueBox_Line)

(JR/register 'GDDialogueBox_Line nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :speaker nil)
  (JR/fdefault this :body nil)
  (JR/fdefault this :portrait nil)
  this)

        
(defn jinit_3 [this p_speaker p_body p_portrait]
  (let [ l_speaker p_speaker l_body p_body l_portrait p_portrait]
    nil (jinitfields this)
            (JR/fset this :speaker l_speaker)
            (JR/fset this :body l_body)
            (JR/fset this :portrait l_portrait))
  this)

(defn jnew_3 [p_speaker p_body p_portrait ]
  (let [o (JR/alloc 'GDDialogueBox_Line)] (jinit_3 o p_speaker p_body p_portrait) o))



