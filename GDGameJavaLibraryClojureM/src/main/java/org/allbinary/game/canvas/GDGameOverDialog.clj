;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Score and retry controls for the GameOverDialog extension. 
(ns GDGameOverDialog)

(JR/register 'GDGameOverDialog nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDGameOverDialog/jnew_5 "" "" "" 0 (JR/anew "INT" 1 0)))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :header nil)
  (JR/fdefault this :highScore nil)
  (JR/fdefault this :retry nil)
  (JR/fdefault this :maximum 0)
  (JR/fdefault this :bounds nil)
  (JR/fdefault this :ready false)
  (JR/fdefault this :scoreLabel nil)
  (JR/fdefault this :challenge nil)
    (JR/fset this :scoreLabel "")
    (JR/fset this :challenge "")
  this)

    
(defn jinit_5 [this p_header p_highScore p_retry p_maximum p_bounds]
  (let [ l_header p_header l_highScore p_highScore l_retry p_retry l_maximum p_maximum l_bounds p_bounds]
    nil (jinitfields this)
        (JR/fset this :header l_header)
        (JR/fset this :highScore l_highScore)
        (JR/fset this :retry l_retry)
        (JR/fset this :maximum l_maximum)
        (JR/fset this :bounds l_bounds))
  this)

(defn jnew_5 [p_header p_highScore p_retry p_maximum p_bounds ]
  (let [o (JR/alloc 'GDGameOverDialog)] (jinit_5 o p_header p_highScore p_retry p_maximum p_bounds) o))

    
(defn jm_reset_0 [this]
  (let []
        (JR/fset this :ready false)))

    
(defn jm_setScore_1 [this p_score]
  (let [ l_score p_score]
        (JR/fset this :scoreLabel (str (JR/s (str (JR/s "You got ") (JR/s l_score))) (JR/s " points!")))
        (JR/fset this :challenge (if (< l_score (JR/fget this :maximum)) (str (JR/s (str (JR/s "Can you get ") (JR/s (JR/fget this :maximum)))) (JR/s " points?")) (JR/fget this :highScore)))
        (JR/fset this :ready true)))
(JR/signature 'GDGameOverDialog :jm_setScore_1 "I" 'jm_setScore_1)

    
(defn jm_retryClicked_2 [this p_state p_layer]
  (let [ l_state p_state l_layer p_layer]
        (and (and (JR/fget this :ready) (JR/invoke l_layer :jm_isVisible_0)) (== (JR/invoke l_state :jm_titleHit_2 l_layer (JR/fget this :bounds)) 0))))
(JR/signature 'GDGameOverDialog :jm_retryClicked_2 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_retryClicked_2)

    
(defn jm_paint_5 [this p_graphics p_x p_y p_width p_height]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_width p_width l_height p_height l_font (volatile! nil) l_color (volatile! nil) l_center (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_w (volatile! nil) l_h (volatile! nil)](JR/method
        (if (or (or (or (or (not (JR/fget this :ready)) (<= l_width 0)) (<= l_height 0)) (<= (JR/aget* (JR/fget this :bounds) 0) 0)) (<= (JR/aget* (JR/fget this :bounds) 1) 0))
            (do
            (JR/jreturn)))
        (vreset! l_font (JR/invoke l_graphics :jm_getFont_0))
        (vreset! l_color (JR/invoke l_graphics :jm_getColor_0))
        (try (do
            (vreset! l_center (unchecked-int (unchecked-add l_x (JR/idiv l_width 2))))
            (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics l_x l_y l_width l_height (unchecked-int 0x20213b))
            (JR/invoke l_graphics :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_BOLD") (max 12 (JR/idiv l_height 11))))
            (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget this :header) @l_center (unchecked-int (unchecked-add l_y (JR/idiv l_height 4))))
            (JR/invoke l_graphics :jm_setFont_1 (JR/scall 'Font :jm_getFont_3 (JR/sget 'Font "FACE_SYSTEM") (JR/sget 'Font "STYLE_PLAIN") (max 10 (JR/idiv l_height 16))))
            (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget this :scoreLabel) @l_center (unchecked-int (unchecked-add l_y (JR/idiv (unchecked-int (unchecked-multiply l_height 2)) 5))))
            (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget this :challenge) @l_center (unchecked-int (unchecked-add l_y (JR/idiv (unchecked-int (unchecked-multiply l_height 3)) 5))))
            (vreset! l_left (unchecked-int (unchecked-add l_x (JR/idiv (unchecked-int (unchecked-multiply (JR/aget* (JR/fget this :bounds) 2) l_width)) (JR/aget* (JR/fget this :bounds) 0)))))
            (vreset! l_top (unchecked-int (unchecked-add l_y (JR/idiv (unchecked-int (unchecked-multiply (JR/aget* (JR/fget this :bounds) 3) l_height)) (JR/aget* (JR/fget this :bounds) 1)))))
            (vreset! l_w (JR/idiv (unchecked-int (unchecked-multiply (JR/aget* (JR/fget this :bounds) 4) l_width)) (JR/aget* (JR/fget this :bounds) 0)))
            (vreset! l_h (JR/idiv (unchecked-int (unchecked-multiply (JR/aget* (JR/fget this :bounds) 5) l_height)) (JR/aget* (JR/fget this :bounds) 1)))
            (JR/scall 'GDSettingsDialog :jm_box_6 l_graphics @l_left @l_top @l_w @l_h (unchecked-int 0x783ac2))
            (JR/scall 'GDSettingsDialog :jm_center_4 l_graphics (JR/fget this :retry) (unchecked-int (unchecked-add @l_left (JR/idiv @l_w 2))) (unchecked-int (unchecked-add @l_top (JR/idiv @l_h 2)))))
            (finally
            (JR/invoke l_graphics :jm_setFont_1 @l_font)
            (JR/invoke l_graphics :jm_setColor_1 @l_color))))))
(JR/signature 'GDGameOverDialog :jm_paint_5 "Ljavax/microedition/lcdui/Graphics;IIII" 'jm_paint_5)



