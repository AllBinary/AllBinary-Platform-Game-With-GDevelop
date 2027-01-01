;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Screen-space speech bubble with a multiline label and optional name tag. 
(ns GDChatBubble)

(JR/register 'GDChatBubble nil '[])

(def jsv_NONE (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NONE [] (JR/ensure-init jclinit-state jclinit) @jsv_NONE)
(defn jstatic_set_NONE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NONE v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NONE (GDChatBubble/jnew_2 "255;255;255" ""))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :background 0)
  (JR/fdefault this :tag 0)
  (JR/fdefault this :message nil)
  (JR/fdefault this :title nil)
  (JR/fdefault this :lines nil)
  (JR/fdefault this :x 0)
  (JR/fdefault this :y 0)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :style nil)
  (JR/fdefault this :nameStyle nil)
  (JR/fdefault this :nameLayers nil)
  (JR/fdefault this :pixels nil)
  (JR/fdefault this :heading nil)
    (JR/fset this :message "")
    (JR/fset this :title "")
    (JR/fset this :lines (JR/anew "String" 1 0))
    (JR/fset this :style (GDRichText/jnew_0))
    (JR/fset this :nameStyle (GDRichText/jnew_0))
    (JR/fset this :nameLayers (JR/anew "Object" 1 0))
    (JR/fset this :pixels (JR/anew "INT" 1 0))
    (JR/fset this :heading (JR/anew "INT" 1 0))
  this)

    
(defn jinit_2 [this p_background p_tag]
  (let [ l_background p_background l_tag p_tag]
    nil (jinitfields this)
        (JR/fset this :background (JR/scall 'GDRichText :jm_rgb_1 l_background))
        (JR/fset this :tag (if (JR/invoke l_tag :jm_isEmpty_0) (JR/fget this :background) (JR/scall 'GDRichText :jm_rgb_1 l_tag))))
  this)

(defn jnew_2 [p_background p_tag ]
  (let [o (JR/alloc 'GDChatBubble)] (jinit_2 o p_background p_tag) o))

    
(defn jm_update_4 [this p_x p_y p_message p_title]
  (let [ l_x p_x l_y p_y l_message p_message l_title p_title]
        (JR/fset this :x l_x)
        (JR/fset this :y l_y)
        (JR/fset this :title l_title)
        (if (not (JR/sequals (JR/fget this :message) l_message))
            (do
            (JR/fset this :message l_message)
            (JR/fset this :lines (JR/invoke l_message :jm_split_2 "\n" (unchecked-int (unchecked-negate (JR/c2i 1)))))))))
(JR/signature 'GDChatBubble :jm_update_4 "IILjava/lang/String;Ljava/lang/String;" 'jm_update_4)

    
(defn jm_nameLayer_1 [this p_layer]
  (let [ l_layer p_layer]
        (if (or (== (JR/alen (JR/fget this :nameLayers)) 0) (not (JR/eq (JR/aget* (JR/fget this :nameLayers) 0) l_layer)))
            (do
            (JR/fset this :nameLayers (JR/afrom "Object" 1 [l_layer]))))))
(JR/signature 'GDChatBubble :jm_nameLayer_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_nameLayer_1)

    
(defn jm_paint_2 [this p_graphics p_layer]
  (let [ l_graphics p_graphics l_layer p_layer l_w (volatile! nil) l_h (volatile! nil) l_px (volatile! nil) l_py (volatile! nil) l_radius (volatile! nil) l_inset (volatile! nil) l_start (volatile! nil) l_end (volatile! nil) l_col (volatile! nil) l_row (volatile! nil) l_labelWidth (volatile! nil) l_i (volatile! nil)]
        (JR/fset (JR/fget this :style) :size (if (> (JR/alen (JR/fget this :lines)) 4) 16 20))
        (JR/fset (JR/fget this :style) :color 0)
        (vreset! l_w (max 100 (JR/add (JR/fget (JR/fget l_layer :gdObject) :width) 48)))
        (vreset! l_h (max 60 (JR/add (JR/fget (JR/fget l_layer :gdObject) :height) 36)))
        (vreset! l_px (unchecked-int (unchecked-subtract (JR/fget this :x) 32)))
        (vreset! l_py (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract (JR/fget this :y) 24)) @l_h)))
        (if (or (not (== @l_w (JR/fget this :width))) (not (== @l_h (JR/fget this :height))))
            (do
            (JR/fset this :width @l_w)
            (JR/fset this :height @l_h)
            (JR/fset this :pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply @l_w (unchecked-int (unchecked-add @l_h 24))))))
            (do (vreset! l_row 0)
                (JR/jfor false false (< @l_row (unchecked-int (unchecked-add @l_h 24))) (do (JR/vinc l_row 1 :int false))
                (vreset! l_radius (max 0 (- 10 (min @l_row (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_h 1)) @l_row))))))
                (vreset! l_inset (if (< @l_row @l_h) (unchecked-int (unchecked-subtract 10 (JR/d2i (java.lang.Math/sqrt (double (unchecked-int (unchecked-subtract 100 (unchecked-int (unchecked-multiply @l_radius @l_radius))))))))) 0))
                (vreset! l_start (if (< @l_row @l_h) @l_inset 32))
                (vreset! l_end (if (< @l_row @l_h) (unchecked-int (unchecked-subtract @l_w @l_inset)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (unchecked-int (unchecked-add 32 @l_h)) 24)) @l_row))))
                (do (vreset! l_col @l_start)
                    (JR/jfor false false (< @l_col @l_end) (do (JR/vinc l_col 1 :int false))
                    (JR/aset* (JR/fget this :pixels) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row @l_w)) @l_col)) (bit-or (unchecked-int 0xff000000) (JR/fget this :background)))))))))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) 0 @l_w @l_px @l_py @l_w (unchecked-int (unchecked-add @l_h 24)) true)
        (if (not (JR/invoke (JR/fget this :title) :jm_isEmpty_0))
            (do
            (vreset! l_labelWidth (unchecked-int (unchecked-add 15 (unchecked-int (unchecked-multiply (JR/slength (JR/fget this :title)) 10)))))
            (if (not (== (JR/alen (JR/fget this :heading)) (unchecked-int (unchecked-multiply @l_labelWidth 24))))
                (do
                (JR/fset this :heading (JR/anew "INT" 1 (unchecked-int (unchecked-multiply @l_labelWidth 24))))
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i (JR/alen (JR/fget this :heading))) (do (JR/vinc l_i 1 :int false))
                    (JR/aset* (JR/fget this :heading) @l_i (bit-or (unchecked-int 0xff000000) (JR/fget this :tag)))))))
            (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :heading) 0 @l_labelWidth (unchecked-int (unchecked-subtract @l_px 3)) (unchecked-int (unchecked-subtract @l_py 15)) @l_labelWidth 24 true)
            (if (not (== (JR/alen (JR/fget this :nameLayers)) 0))
                (do
                (JR/fset (JR/fget this :nameStyle) :size 15)
                (JR/fset (JR/fget this :nameStyle) :color (unchecked-int 0xffffff))
                (JR/invoke (JR/fget this :nameStyle) :jm_paint_4 l_graphics (JR/aget* (JR/fget this :nameLayers) 0) (unchecked-int (unchecked-add @l_px 4)) (unchecked-int (unchecked-subtract @l_py 12)))))))
        (if (not (JR/invoke (JR/fget this :style) :jm_paint_4 l_graphics l_layer (unchecked-int (unchecked-add @l_px 24)) (unchecked-int (unchecked-add @l_py 18))))
            (do
            (GDChatBubble/jm_fallback_1 this l_graphics)))))
(JR/signature 'GDChatBubble :jm_paint_2 "Ljavax/microedition/lcdui/Graphics;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_paint_2)

    
(defn jm_fallback_1 [this p_graphics]
  (let [ l_graphics p_graphics l_font (volatile! nil) l_row (volatile! nil) l_longest (volatile! nil) l_ (volatile! nil) l_line (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_previous (volatile! nil) l_index (volatile! nil)]
        (vreset! l_font (JR/invoke l_graphics :jm_getFont_0))
        (vreset! l_row (JR/invoke @l_font :jm_getHeight_0))
        (vreset! l_longest (JR/invoke @l_font :jm_stringWidth_1 (JR/fget this :title)))
        (let [jfe_N84659 (JR/fget this :lines) jfi_N84659 (volatile! 0)]
            (JR/jfor false false (< @jfi_N84659 (JR/alen jfe_N84659)) (vswap! jfi_N84659 inc) (vreset! l_line (JR/aget* jfe_N84659 @jfi_N84659))
            (vreset! l_longest (max @l_longest (JR/invoke @l_font :jm_stringWidth_1 @l_line)))))
        (vreset! l_left (unchecked-int (unchecked-subtract (JR/fget this :x) 32)))
        (vreset! l_top (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract (JR/fget this :y) 24)) (JR/fget this :height))))
        (vreset! l_previous (JR/invoke l_graphics :jm_getColor_0))
        (JR/invoke l_graphics :jm_setColor_1 (JR/fget this :background))
        (JR/invoke l_graphics :jm_fillRoundRect_6 @l_left @l_top (unchecked-int (unchecked-add @l_longest 48)) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row (JR/alen (JR/fget this :lines)))) 36)) 20 20)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index 25) (do (JR/vinc l_index 1 :int false))
            (JR/invoke l_graphics :jm_drawLine_4 (JR/fget this :x) (unchecked-int (unchecked-subtract (JR/fget this :y) @l_index)) (unchecked-int (unchecked-add (JR/fget this :x) @l_index)) (unchecked-int (unchecked-subtract (JR/fget this :y) @l_index)))))
        (JR/invoke l_graphics :jm_setColor_1 0)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/alen (JR/fget this :lines))) (do (JR/vinc l_index 1 :int false))
            (JR/invoke l_graphics :jm_drawString_4 (JR/aget* (JR/fget this :lines) @l_index) (unchecked-int (unchecked-add @l_left 24)) (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_top 18)) (unchecked-int (unchecked-multiply @l_index @l_row)))) (bit-or (JR/sget 'Graphics "LEFT") (JR/sget 'Graphics "TOP")))))
        (if (not (JR/invoke (JR/fget this :title) :jm_isEmpty_0))
            (do
            (JR/invoke l_graphics :jm_setColor_1 (JR/fget this :tag))
            (JR/invoke l_graphics :jm_fillRoundRect_6 (unchecked-int (unchecked-subtract @l_left 3)) (unchecked-int (unchecked-subtract @l_top (JR/idiv @l_row 2))) (unchecked-int (unchecked-add (JR/invoke @l_font :jm_stringWidth_1 (JR/fget this :title)) 16)) (unchecked-int (unchecked-add @l_row 6)) 10 10)
            (JR/invoke l_graphics :jm_setColor_1 (unchecked-int 0xffffff))
            (JR/invoke l_graphics :jm_drawString_4 (JR/fget this :title) (unchecked-int (unchecked-add @l_left 4)) (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_top (JR/idiv @l_row 2))) 3)) (bit-or (JR/sget 'Graphics "LEFT") (JR/sget 'Graphics "TOP")))))
        (JR/invoke l_graphics :jm_setColor_1 @l_previous)))
(JR/signature 'GDChatBubble :jm_fallback_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_fallback_1)



