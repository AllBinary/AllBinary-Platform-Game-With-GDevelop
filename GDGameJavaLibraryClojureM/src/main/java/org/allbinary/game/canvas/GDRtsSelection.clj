;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Tracks the drag preview independently of the committed selection. 
(ns GDRtsSelection)

(JR/register 'GDRtsSelection nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :selected nil)
  (JR/fdefault this :preview nil)
  (JR/fdefault this :startX 0)
  (JR/fdefault this :startY 0)
  (JR/fdefault this :dragging false)
  (JR/fdefault this :additive false)
  (JR/fdefault this :subtractive false)
    (JR/fset this :selected (JR/jvm-new java.util.HashSet))
    (JR/fset this :preview (JR/jvm-new java.util.HashSet))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDRtsSelection)] (jinit_0 o) o))

    
(defn jm_reset_0 [this]
  (let []
        (JR/invoke (JR/fget this :selected) :jm_clear_0)
        (JR/invoke (JR/fget this :preview) :jm_clear_0)
        (JR/fset this :dragging false)))

    
(defn jm_contains_2 [this p_unit p_pending]
  (let [ l_unit p_unit l_pending p_pending]
        (JR/invoke (if l_pending (JR/fget this :preview) (JR/fget this :selected)) :jm_contains_1 l_unit)))
(JR/signature 'GDRtsSelection :jm_contains_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_contains_2)

    
(defn jm_update_9 [this p_state p_units p_painter p_x p_y p_button p_add p_subtract p_color]
  (let [ l_state p_state l_units p_units l_painter p_painter l_x p_x l_y p_y l_button p_button l_add p_add l_subtract p_subtract l_color p_color l_pressed (volatile! nil) l_left (volatile! nil) l_right (volatile! nil) l_top (volatile! nil) l_bottom (volatile! nil) l_box (volatile! nil) l_anyType (volatile! nil) l_centerX (volatile! nil) l_centerY (volatile! nil) l_contains (volatile! nil) l_ (volatile! nil) l_unit (volatile! nil)](JR/method
        (JR/invoke (JR/invoke l_painter :jm_control_0) :jm_beginFrame_0)
        (vreset! l_pressed (JR/invoke l_state :jm_pointerDown_1 l_button))
        (if (and @l_pressed (not (JR/fget this :dragging)))
            (do
            (JR/fset this :dragging true)
            (JR/fset this :startX l_x)
            (JR/fset this :startY l_y)
            (JR/fset this :additive (JR/invoke l_state :jm_held_1 l_add))
            (JR/fset this :subtractive (JR/invoke l_state :jm_held_1 l_subtract))
            (if (and (not (JR/fget this :additive)) (not (JR/fget this :subtractive)))
                (do
                (JR/invoke (JR/fget this :selected) :jm_clear_0)))))
        (if (not (JR/fget this :dragging))
            (do
            (JR/jreturn)))
        (vreset! l_left (min (JR/fget this :startX) l_x))
        (vreset! l_right (max (JR/fget this :startX) l_x))
        (vreset! l_top (min (JR/fget this :startY) l_y))
        (vreset! l_bottom (max (JR/fget this :startY) l_y))
        (vreset! l_box (and (not (== @l_left @l_right)) (not (== @l_top @l_bottom))))
        (if (and @l_pressed @l_box)
            (do
            (JR/invoke (JR/invoke l_painter :jm_control_0) :jm_rectangle_5 @l_left @l_top @l_right @l_bottom l_color)))
        (JR/invoke (JR/fget this :preview) :jm_clear_0)
        (let [jfe_N87246 (JR/invoke l_units :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N87246 :jm_hasNext_0) (vreset! l_unit (JR/invoke jfe_N87246 :jm_next_0))
            (if (JR/invoke @l_unit :jm_isDestroyed_0)
                (do
                (JR/invoke (JR/fget this :selected) :jm_remove_1 @l_unit)
                (JR/jcontinue)))
            (vreset! l_anyType (JR/fget @l_unit :gdObject))
            (vreset! l_centerX (unchecked-int (unchecked-subtract (JR/invoke @l_anyType :jm_CenterX_0) (JR/invoke @l_unit :jm_spriteOriginX_0))))
            (vreset! l_centerY (unchecked-int (unchecked-subtract (JR/invoke @l_anyType :jm_CenterY_0) (JR/invoke @l_unit :jm_spriteOriginY_0))))
            (vreset! l_contains (if @l_box (and (and (and (>= @l_centerX @l_left) (<= @l_centerX @l_right)) (>= @l_centerY @l_top)) (<= @l_centerY @l_bottom)) (JR/invoke @l_unit :jm_pathContains_2 l_x l_y)))
            (if @l_contains
                (do
                (JR/invoke (JR/fget this :preview) :jm_add_1 @l_unit)))))
        (if (not @l_pressed)
            (do
            (if (JR/fget this :subtractive)
                (do
                (JR/invoke (JR/fget this :selected) :jm_removeAll_1 (JR/fget this :preview)))
                (do
                (JR/invoke (JR/fget this :selected) :jm_addAll_1 (JR/fget this :preview))))
            (JR/invoke (JR/fget this :preview) :jm_clear_0)
            (JR/fset this :dragging false))))))
(JR/signature 'GDRtsSelection :jm_update_9 "Lorg/allbinary/game/canvas/GDInstructionState;Ljava/util/ArrayList;Lorg/allbinary/game/layer/GDGameLayer;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I" 'jm_update_9)



