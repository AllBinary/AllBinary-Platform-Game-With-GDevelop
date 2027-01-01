;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Selection and hit areas for a sprite-backed GDevelop title menu. 
(ns GDTitleMenu)

(JR/register 'GDTitleMenu nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDTitleMenu/jnew_4 false false (JR/anew "String" 1 0) (JR/anew "INT" 1 0)))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :horizontal false)
  (JR/fdefault this :keyboard false)
  (JR/fdefault this :names nil)
  (JR/fdefault this :disabled nil)
  (JR/fdefault this :bounds nil)
  (JR/fdefault this :selected 0)
  (JR/fdefault this :clicked nil)
  (JR/fdefault this :lastFrame 0)
  (JR/fdefault this :focused false)
  (JR/fdefault this :initialized false)
  (JR/fdefault this :initialVisibility false)
    (JR/fset this :clicked "")
    (JR/fset this :lastFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
  this)

    
(defn jinit_4 [this p_horizontal p_keyboard p_names p_bounds]
  (let [ l_horizontal p_horizontal l_keyboard p_keyboard l_names p_names l_bounds p_bounds]
    nil (jinitfields this)
        (JR/fset this :horizontal l_horizontal)
        (JR/fset this :keyboard l_keyboard)
        (JR/fset this :names l_names)
        (JR/fset this :disabled (JR/anew "BOOLEAN" 1 (JR/alen l_names)))
        (JR/fset this :bounds l_bounds))
  this)

(defn jnew_4 [p_horizontal p_keyboard p_names p_bounds ]
  (let [o (JR/alloc 'GDTitleMenu)] (jinit_4 o p_horizontal p_keyboard p_names p_bounds) o))

    
(defn jm_clicked_0 [this]
  (let []
        (JR/fget this :clicked)))

    
(defn jm_move_1 [this p_step]
  (let [ l_step p_step l_i (volatile! nil)]
        (do (vreset! l_i 0)
            (JR/jfor true false (< @l_i (JR/alen (JR/fget this :names))) (do (JR/vinc l_i 1 :int false))
            (JR/fset this :selected (rem (unchecked-int (unchecked-add (unchecked-int (unchecked-add (JR/fget this :selected) l_step)) (JR/alen (JR/fget this :names)))) (JR/alen (JR/fget this :names))))
            (if (not (JR/aget* (JR/fget this :disabled) (JR/fget this :selected)))
                (do
                (JR/jbreak)))))))
(JR/signature 'GDTitleMenu :jm_move_1 "I" 'jm_move_1)

    
(defn jm_enable_2 [this p_name p_enabled]
  (let [ l_name p_name l_enabled p_enabled l_i (volatile! nil)]
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/alen (JR/fget this :names))) (do (JR/vinc l_i 1 :int false))
            (if (JR/invoke (JR/aget* (JR/fget this :names) @l_i) :jm_equals_1 l_name)
                (do
                (JR/aset* (JR/fget this :disabled) @l_i (not l_enabled))
                (if (and (not l_enabled) (== (JR/fget this :selected) @l_i))
                    (do
                    (GDTitleMenu/jm_move_1 this 1)))))))))
(JR/signature 'GDTitleMenu :jm_enable_2 "Ljava/lang/String;Z" 'jm_enable_2)

    
(defn jm_show_2 [this p_layer p_visible]
  (let [ l_layer p_layer l_visible p_visible]
        (if (not (JR/fget this :initialized))
            (do
            (JR/fset this :initialVisibility l_visible)
            (JR/fset this :initialized true)))
        (JR/invoke l_layer :jm_setVisible_1 l_visible)
        (JR/fset this :clicked "")
        (JR/fset this :focused false)
        (JR/fset this :selected 0)
        (if (and (> (JR/alen (JR/fget this :disabled)) 0) (JR/aget* (JR/fget this :disabled) 0))
            (do
            (GDTitleMenu/jm_move_1 this 1)))))
(JR/signature 'GDTitleMenu :jm_show_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_show_2)

    
(defn jm_reset_1 [this p_layer]
  (let [ l_layer p_layer l_i (volatile! nil)]
        (JR/fset this :lastFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/alen (JR/fget this :disabled))) (do (JR/vinc l_i 1 :int false))
            (JR/aset* (JR/fget this :disabled) @l_i false)))
        (GDTitleMenu/jm_show_2 this l_layer (JR/fget this :initialVisibility))))
(JR/signature 'GDTitleMenu :jm_reset_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_reset_1)

    
(defn jm_input_2 [this p_state p_layer]
  (let [ l_state p_state l_layer p_layer l_hit (volatile! nil) l_next (volatile! nil) l_previous (volatile! nil)](JR/method
        (if (or (not (JR/invoke l_layer :jm_isVisible_0)) (== (JR/alen (JR/fget this :names)) 0))
            (do
            (JR/jreturn false)))
        (if (== (JR/fget this :lastFrame) (JR/invoke l_state :jm_frameIndex_0))
            (do
            (JR/jreturn (not (JR/invoke (JR/fget this :clicked) :jm_isEmpty_0)))))
        (JR/fset this :lastFrame (JR/invoke l_state :jm_frameIndex_0))
        (JR/fset this :clicked "")
        (vreset! l_hit (JR/invoke l_state :jm_titleHit_2 l_layer (JR/fget this :bounds)))
        (if (and (>= @l_hit 0) (not (JR/aget* (JR/fget this :disabled) @l_hit)))
            (do
            (JR/fset this :selected @l_hit)
            (JR/fset this :focused true)
            (JR/fset this :clicked (JR/aget* (JR/fget this :names) @l_hit)))
            (if (JR/fget this :keyboard)
            (do
            (vreset! l_next (or (JR/invoke l_state :jm_justPressed_1 (if (JR/fget this :horizontal) "Right" "Down")) (JR/invoke l_state :jm_justPressed_1 (if (JR/fget this :horizontal) "d" "s"))))
            (vreset! l_previous (or (JR/invoke l_state :jm_justPressed_1 (if (JR/fget this :horizontal) "Left" "Up")) (JR/invoke l_state :jm_justPressed_1 (if (JR/fget this :horizontal) "a" "w"))))
            (if (or @l_next @l_previous)
                (do
                (GDTitleMenu/jm_move_1 this (if @l_next 1 (unchecked-int (unchecked-negate (JR/c2i 1)))))
                (JR/fset this :focused true)))
            (if (and (not (JR/aget* (JR/fget this :disabled) (JR/fget this :selected))) (or (JR/invoke l_state :jm_justPressed_1 "Return") (JR/invoke l_state :jm_justPressed_1 "Space")))
                (do
                (JR/fset this :clicked (JR/aget* (JR/fget this :names) (JR/fget this :selected))))))))
        (not (JR/invoke (JR/fget this :clicked) :jm_isEmpty_0)))))
(JR/signature 'GDTitleMenu :jm_input_2 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_input_2)

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_index (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_row (volatile! nil) l_i (volatile! nil)]
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/alen (JR/fget this :names))) (do (JR/vinc l_i 1 :int false))
            (vreset! l_index (unchecked-int (unchecked-add 2 (unchecked-int (unchecked-multiply 4 @l_i)))))
            (vreset! l_left (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :bounds) @l_index))))
            (vreset! l_top (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_index 1))))))
            (vreset! l_width (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_index 2))))
            (vreset! l_height (JR/aget* (JR/fget this :bounds) (unchecked-int (unchecked-add @l_index 3))))
            (if (JR/aget* (JR/fget this :disabled) @l_i)
                (do
                (JR/invoke l_graphics :jm_setColor_1 (unchecked-int 0x393939))
                (do (vreset! l_row 0)
                    (JR/jfor false false (< @l_row @l_height) (do (vreset! l_row (unchecked-int (unchecked-add @l_row 3))))
                    (JR/invoke l_graphics :jm_fillRect_4 @l_left (unchecked-int (unchecked-add @l_top @l_row)) @l_width 1))))
                (if (and (JR/fget this :focused) (== @l_i (JR/fget this :selected)))
                (do
                (JR/invoke l_graphics :jm_setColor_1 (unchecked-int 0xffffff))
                (JR/invoke l_graphics :jm_drawRect_4 (unchecked-int (unchecked-subtract @l_left 2)) (unchecked-int (unchecked-subtract @l_top 2)) (unchecked-int (unchecked-add @l_width 3)) (unchecked-int (unchecked-add @l_height 3))))))))))
(JR/signature 'GDTitleMenu :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)



