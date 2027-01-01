;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
(ns GDFlashTransition)

(JR/register 'GDFlashTransition nil '[])

(def jsv_NONE (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NONE [] (JR/ensure-init jclinit-state jclinit) @jsv_NONE)
(defn jstatic_set_NONE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NONE v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NONE (JR/anew "Object" 1 0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :clock nil)
  (JR/fdefault this :start 0)
  (JR/fdefault this :duration 0)
  (JR/fdefault this :color 0)
  (JR/fdefault this :opacity 0)
  (JR/fdefault this :type nil)
  (JR/fdefault this :direction nil)
  (JR/fdefault this :row nil)
    (JR/fset this :row (JR/anew "INT" 1 0))
  this)

    
(defn jinit_6 [this p_clock p_color p_seconds p_type p_direction p_opacity]
  (let [ l_clock p_clock l_color p_color l_seconds p_seconds l_type p_type l_direction p_direction l_opacity p_opacity]
    nil (jinitfields this)
        (JR/fset this :clock l_clock)
        (JR/fset this :start (JR/invoke l_clock :jm_sceneTime_0))
        (JR/fset this :duration (max 0 (java.lang.Math/round (double (* l_seconds 1000.0)))))
        (JR/fset this :color (bit-and l_color (unchecked-int 0xffffff)))
        (JR/fset this :opacity (if (<= l_opacity 0) 255 (min 255 l_opacity)))
        (JR/fset this :type (if (JR/invoke l_type :jm_isEmpty_0) "Flash" l_type))
        (JR/fset this :direction l_direction))
  this)

(defn jnew_6 [p_clock p_color p_seconds p_type p_direction p_opacity ]
  (let [o (JR/alloc 'GDFlashTransition)] (jinit_6 o p_clock p_color p_seconds p_type p_direction p_opacity) o))

    
(defn jm_ended_0 [this]
  (let []
        (>= (unchecked-subtract (JR/invoke (JR/fget this :clock) :jm_sceneTime_0) (JR/fget this :start)) (JR/fget this :duration))))

    
(defn jm_progress_0 [this]
  (let [ l_elapsed (volatile! nil) l_t (volatile! nil)](JR/method
        (vreset! l_elapsed (max 0 (unchecked-subtract (JR/invoke (JR/fget this :clock) :jm_sceneTime_0) (JR/fget this :start))))
        (vreset! l_t (if (== (JR/fget this :duration) 0) 1 (min 1.0 (/ (double (double (JR/c2i @l_elapsed))) (double (JR/c2i (JR/fget this :duration)))))))
        (if (JR/sequals (JR/fget this :direction) "Backward")
            (do
            (JR/jreturn (- 1.0 @l_t))))
        (if (JR/sequals (JR/fget this :direction) "Both")
            (do
            (JR/jreturn (min (* 2.0 @l_t) (* 2.0 (- 1.0 @l_t))))))
        @l_t)))

    
(defn jm_paint_1 [this p_graphics]
  (let [ l_graphics p_graphics l_progress (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_alpha (volatile! nil) l_w (volatile! nil) l_h (volatile! nil) l_circle (volatile! nil) l_radius (volatile! nil) l_original (volatile! nil) l_inset (volatile! nil) l_dy (volatile! nil) l_half (volatile! nil) l_y (volatile! nil)](JR/method
        (vreset! l_progress (GDFlashTransition/jm_progress_0 this))
        (if (<= @l_progress 0.0)
            (do
            (JR/jreturn)))
        (vreset! l_left (JR/invoke l_graphics :jm_getClipX_0))
        (vreset! l_top (JR/invoke l_graphics :jm_getClipY_0))
        (vreset! l_width (JR/invoke l_graphics :jm_getClipWidth_0))
        (vreset! l_height (JR/invoke l_graphics :jm_getClipHeight_0))
        (if (or (<= @l_width 0) (<= @l_height 0))
            (do
            (JR/jreturn)))
        (vreset! l_alpha (if (JR/sequals (JR/fget this :type) "Flash") (JR/i32 (java.lang.Math/round (double (* @l_progress (double (JR/c2i (JR/fget this :opacity))))))) (JR/fget this :opacity)))
        (if (== @l_alpha 0)
            (do
            (JR/jreturn)))
        (vreset! l_w (if (JR/sequals (JR/fget this :type) "Horizontal") (JR/i32 (java.lang.Math/round (double (* @l_progress (double (JR/c2i @l_width)))))) @l_width))
        (vreset! l_h (if (JR/sequals (JR/fget this :type) "Vertical") (JR/i32 (java.lang.Math/round (double (* @l_progress (double (JR/c2i @l_height)))))) @l_height))
        (if (or (== @l_w 0) (== @l_h 0))
            (do
            (JR/jreturn)))
        (vreset! l_circle (and (JR/sequals (JR/fget this :type) "Circular") (< @l_progress 1.0)))
        (vreset! l_radius (JR/d2i (java.lang.Math/ceil (double (* (JR/add (* (java.lang.Math/hypot (double @l_width) (double @l_height)) 0.5) 1.0) @l_progress)))))
        (if (== @l_alpha 255)
            (do
            (vreset! l_original (JR/invoke l_graphics :jm_getColor_0))
            (try (do
                (JR/invoke l_graphics :jm_setColor_1 (bit-or (unchecked-int 0xff000000) (JR/fget this :color)))
                (if @l_circle
                    (do
                    (JR/invoke l_graphics :jm_fillArc_6 (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_left (JR/idiv @l_width 2))) @l_radius)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_top (JR/idiv @l_height 2))) @l_radius)) (unchecked-int (unchecked-multiply @l_radius 2)) (unchecked-int (unchecked-multiply @l_radius 2)) 0 360))
                    (do
                    (JR/invoke l_graphics :jm_fillRect_4 @l_left @l_top @l_w @l_h))))
                (finally
                (JR/invoke l_graphics :jm_setColor_1 @l_original)))
            (JR/jreturn)))
        (if (< (JR/alen (JR/fget this :row)) @l_w)
            (do
            (JR/fset this :row (JR/anew "INT" 1 @l_w))))
        (java.util.Arrays/fill (JR/fget this :row) (bit-or (JR/ishl @l_alpha 24) (JR/fget this :color)))
        (do (vreset! l_y 0)
            (JR/jfor false true (< @l_y @l_h) (do (JR/vinc l_y 1 :int false))
            (vreset! l_inset 0)
            (if @l_circle
                (do
                (vreset! l_dy (unchecked-int (unchecked-subtract @l_y (JR/idiv @l_height 2))))
                (if (>= (abs @l_dy) @l_radius)
                    (do
                    (JR/jcontinue)))
                (vreset! l_half (JR/d2i (java.lang.Math/sqrt (double (- (* (double (JR/c2i @l_radius)) (double (JR/c2i @l_radius))) (* (double (JR/c2i @l_dy)) (double (JR/c2i @l_dy))))))))
                (vreset! l_inset (max 0 (unchecked-int (unchecked-subtract (JR/idiv @l_width 2) @l_half))))))
            (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :row) 0 @l_w (unchecked-int (unchecked-add @l_left @l_inset)) (unchecked-int (unchecked-add @l_top @l_y)) (unchecked-int (unchecked-subtract @l_w (unchecked-int (unchecked-multiply 2 @l_inset)))) 1 true))))))
(JR/signature 'GDFlashTransition :jm_paint_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_paint_1)



