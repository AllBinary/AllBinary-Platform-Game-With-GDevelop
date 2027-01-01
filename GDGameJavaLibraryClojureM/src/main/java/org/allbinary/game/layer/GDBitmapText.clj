;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
(ns GDBitmapText)

(JR/register 'GDBitmapText nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDBitmapText/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :glyphs nil)
  (JR/fdefault this :lineHeight 0)
  (JR/fdefault this :wrap 0)
  (JR/fdefault this :atlasWidth 0)
  (JR/fdefault this :scale 0.0)
  (JR/fdefault this :atlas nil)
  (JR/fdefault this :pixels nil)
  (JR/fdefault this :mask nil)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :tint 0)
  (JR/fdefault this :text nil)
  (JR/fdefault this :recolor false)
  (JR/fdefault this :outlined nil)
  (JR/fdefault this :buttonThickness 0)
  (JR/fdefault this :buttonColor 0)
  (JR/fdefault this :buttonPixels nil)
    (JR/fset this :glyphs (JR/jvm-new java.util.HashMap))
    (JR/fset this :atlas (JR/anew "INT" 1 0))
    (JR/fset this :pixels (JR/anew "INT" 1 0))
    (JR/fset this :mask (JR/anew "INT" 1 0))
    (JR/fset this :text "")
    (JR/fset this :recolor true)
    (JR/fset this :outlined "")
    (JR/fset this :buttonPixels (JR/anew "INT" 1 0))
  this)

    
(defn jm_buttonOutline_2 [this p_thickness p_color]
  (let [ l_thickness p_thickness l_color p_color l_edge (volatile! nil)](JR/method
        (if (JR/eq this (GDBitmapText/jstatic_EMPTY))
            (do
            (JR/jreturn)))
        (vreset! l_edge (if (and (> l_thickness 0) (not (JR/invoke l_color :jm_isEmpty_0))) (JR/scall 'GDRichText :jm_rgb_1 l_color) 0))
        (if (and (== (JR/fget this :buttonThickness) l_thickness) (== (JR/fget this :buttonColor) @l_edge))
            (do
            (JR/jreturn)))
        (JR/fset this :buttonThickness l_thickness)
        (JR/fset this :buttonColor @l_edge)
        (JR/fset this :recolor true))))
(JR/signature 'GDBitmapText :jm_buttonOutline_2 "ILjava/lang/String;" 'jm_buttonOutline_2)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDBitmapText)] (jinit_0 o) o))

    
(defn jinit_6 [this p_asset p_metrics p_scale p_wrap p_tint p_initial]
  (let [ l_asset p_asset l_metrics p_metrics l_scale p_scale l_wrap p_wrap l_tint p_tint l_initial p_initial l_image (volatile! nil) l_fields (volatile! nil) l_glyph (volatile! nil) l_k (volatile! nil) l_i (volatile! nil) l_value (volatile! nil) l_ (volatile! nil) l_code (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_image (JR/scall 'GDWorldImage :jm_load_1 l_asset))
        (JR/fset this :atlasWidth (JR/invoke @l_image :jm_getWidth_0))
        (JR/fset this :atlas (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :atlasWidth) (JR/invoke @l_image :jm_getHeight_0)))))
        (JR/invoke @l_image :jm_getRGB_7 (JR/fget this :atlas) 0 (JR/fget this :atlasWidth) 0 0 (JR/fget this :atlasWidth) (JR/invoke @l_image :jm_getHeight_0))
        (JR/fset this :scale l_scale)
        (JR/fset this :wrap l_wrap)
        (JR/fset this :tint l_tint)
        (vreset! l_fields (JR/invoke l_metrics :jm_split_1 ","))
        (JR/fset this :lineHeight (java.lang.Integer/parseInt (JR/aget* @l_fields 0)))
        (do (vreset! l_i 1)
            (JR/jfor false false (< (unchecked-int (unchecked-add @l_i 7)) (JR/alen @l_fields)) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 8))))
            (vreset! l_glyph (JR/anew "INT" 1 7))
            (do (vreset! l_k 0)
                (JR/jfor false false (< @l_k 7) (do (JR/vinc l_k 1 :int false))
                (JR/aset* @l_glyph @l_k (java.lang.Integer/parseInt (JR/aget* @l_fields (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_i @l_k)) 1)))))))
            (JR/invoke (JR/fget this :glyphs) :jm_put_2 (java.lang.Integer/parseInt (JR/aget* @l_fields @l_i)) @l_glyph)))
        (vreset! l_value (JR/jvm-new java.lang.StringBuilder))
        (if (not (JR/invoke l_initial :jm_isEmpty_0))
            (do
            (let [jfe_N73425 (JR/invoke l_initial :jm_split_1 ",") jfi_N73425 (volatile! 0)]
                (JR/jfor false false (< @jfi_N73425 (JR/alen jfe_N73425)) (vswap! jfi_N73425 inc) (vreset! l_code (JR/aget* jfe_N73425 @jfi_N73425))
                (JR/invoke @l_value :jm_append_1 (JR/i2c (java.lang.Integer/parseInt @l_code)))))))
        (GDBitmapText/jm_setText_1 this (JR/to-string-of @l_value)))
  this)

(defn jnew_6 [p_asset p_metrics p_scale p_wrap p_tint p_initial ]
  (let [o (JR/alloc 'GDBitmapText)] (jinit_6 o p_asset p_metrics p_scale p_wrap p_tint p_initial) o))

    
(defn jm_text_0 [this]
  (let []
        (JR/fget this :text)))

    
(defn jm_tint_0 [this]
  (let []
        (JR/fget this :tint)))

    
(defn jm_width_0 [this]
  (let []
        (JR/fget this :width)))

    
(defn jm_height_0 [this]
  (let []
        (JR/fget this :height)))

    
(defn jm_setTint_1 [this p_color]
  (let [ l_color p_color]
        (if (and (not (JR/eq this (GDBitmapText/jstatic_EMPTY))) (not (== (JR/fget this :tint) l_color)))
            (do
            (JR/fset this :tint l_color)
            (JR/fset this :recolor true)))))
(JR/signature 'GDBitmapText :jm_setTint_1 "I" 'jm_setTint_1)

    
(defn jm_wordWidth_1 [this p_start]
  (let [ l_start p_start l_length (volatile! nil) l_glyph (volatile! nil) l_i (volatile! nil)]
        (vreset! l_length 0)
        (do (vreset! l_i l_start)
            (JR/jfor false false (and (< @l_i (JR/slength (JR/fget this :text))) (not (java.lang.Character/isWhitespace (JR/char-at (JR/fget this :text) @l_i)))) (do (JR/vinc l_i 1 :int false))
            (vreset! l_glyph (JR/invoke (JR/fget this :glyphs) :jm_get_1 (JR/c2i (JR/char-at (JR/fget this :text) @l_i))))
            (if (some? @l_glyph)
                (do
                (vreset! l_length (unchecked-int (unchecked-add @l_length (JR/aget* @l_glyph 6))))))))
        @l_length))
(JR/signature 'GDBitmapText :jm_wordWidth_1 "I" 'jm_wordWidth_1)

    
(defn jm_colorGlyphs_2 [this p_symbols p_rgb]
  (let [ l_symbols p_symbols l_rgb p_rgb l_glyph (volatile! nil) l_start (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_i (volatile! nil)]
        (JR/fset this :outlined (if (== (bit-and l_rgb (unchecked-int 0xffffff)) (unchecked-int 0xffffff)) l_symbols ""))
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/slength l_symbols)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_glyph (JR/invoke (JR/fget this :glyphs) :jm_get_1 (JR/c2i (JR/char-at l_symbols @l_i))))
            (if (nil? @l_glyph)
                (do
                (JR/jcontinue)))
            (do (vreset! l_y 0)
                (JR/jfor false false (< @l_y (JR/aget* @l_glyph 3)) (do (JR/vinc l_y 1 :int false))
                (vreset! l_start (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (JR/aget* @l_glyph 1) @l_y)) (JR/fget this :atlasWidth))) (JR/aget* @l_glyph 0))))
                (do (vreset! l_x 0)
                    (JR/jfor false false (< @l_x (JR/aget* @l_glyph 2)) (do (JR/vinc l_x 1 :int false))
                    (JR/aset* (JR/fget this :atlas) (unchecked-int (unchecked-add @l_start @l_x)) (bit-or (bit-and (JR/aget* (JR/fget this :atlas) (unchecked-int (unchecked-add @l_start @l_x))) (unchecked-int 0xff000000)) (bit-and l_rgb (unchecked-int 0xffffff))))))))))))
(JR/signature 'GDBitmapText :jm_colorGlyphs_2 "Ljava/lang/String;I" 'jm_colorGlyphs_2)

    
(defn jm_setText_1 [this p_value]
  (let [ l_value p_value l_maxWidth (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_letter (volatile! nil) l_glyph (volatile! nil) l_i (volatile! nil) l_pass (volatile! nil)](JR/method
        (if (or (JR/eq this (GDBitmapText/jstatic_EMPTY)) (JR/sequals (JR/fget this :text) l_value))
            (do
            (JR/jreturn)))
        (JR/fset this :text l_value)
        (vreset! l_maxWidth 0)
        (do (vreset! l_pass 0)
            (JR/jfor false false (< @l_pass 2) (do (JR/vinc l_pass 1 :int false))
            (vreset! l_x 0)
            (vreset! l_y 0)
            (do (vreset! l_i 0)
                (JR/jfor false true (< @l_i (JR/slength l_value)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_letter (JR/char-at l_value @l_i))
                (if (== (JR/c2i @l_letter) (JR/c2i \newline))
                    (do
                    (vreset! l_x 0)
                    (vreset! l_y (unchecked-int (unchecked-add @l_y (JR/fget this :lineHeight))))
                    (JR/jcontinue)))
                (vreset! l_glyph (JR/invoke (JR/fget this :glyphs) :jm_get_1 (JR/c2i @l_letter)))
                (if (nil? @l_glyph)
                    (do
                    (JR/jcontinue)))
                (if (and (and (and (and (> (JR/fget this :wrap) 0) (> @l_x 0)) (> @l_i 0)) (java.lang.Character/isWhitespace (JR/char-at l_value (unchecked-int (unchecked-subtract @l_i 1))))) (> (* (double (JR/c2i (unchecked-int (unchecked-add @l_x (GDBitmapText/jm_wordWidth_1 this @l_i))))) (JR/fget this :scale)) (double (JR/c2i (JR/fget this :wrap)))))
                    (do
                    (vreset! l_x 0)
                    (vreset! l_y (unchecked-int (unchecked-add @l_y (JR/fget this :lineHeight))))))
                (if (== @l_pass 1)
                    (do
                    (if (>= (JR/invoke (JR/fget this :outlined) :jm_indexOf_1 @l_letter) 0)
                        (do
                        (GDBitmapText/jm_outline_3 this @l_glyph (unchecked-int (unchecked-add @l_x (JR/aget* @l_glyph 4))) (unchecked-int (unchecked-add @l_y (JR/aget* @l_glyph 5))))))
                    (GDBitmapText/jm_drawGlyph_3 this @l_glyph (unchecked-int (unchecked-add @l_x (JR/aget* @l_glyph 4))) (unchecked-int (unchecked-add @l_y (JR/aget* @l_glyph 5))))))
                (vreset! l_maxWidth (max @l_maxWidth (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_x (JR/aget* @l_glyph 4))) (JR/aget* @l_glyph 2)))))
                (vreset! l_x (unchecked-int (unchecked-add @l_x (JR/aget* @l_glyph 6))))))
            (if (== @l_pass 0)
                (do
                (JR/fset this :width (max 1 (JR/d2i (java.lang.Math/ceil (double (* (double (JR/c2i @l_maxWidth)) (JR/fget this :scale)))))))
                (JR/fset this :height (max 1 (JR/d2i (java.lang.Math/ceil (double (* (double (JR/c2i (unchecked-int (unchecked-add @l_y (JR/fget this :lineHeight))))) (JR/fget this :scale)))))))
                (JR/fset this :mask (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :height)))))
                (JR/fset this :pixels (JR/anew "INT" 1 (JR/alen (JR/fget this :mask))))))))
        (JR/fset this :recolor true))))
(JR/signature 'GDBitmapText :jm_setText_1 "Ljava/lang/String;" 'jm_setText_1)

    
(defn jm_drawGlyph_3 [this p_glyph p_dx p_dy]
  (let [ l_glyph p_glyph l_dx p_dx l_dy p_dy l_left (volatile! nil) l_top (volatile! nil) l_pixel (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)]
        (vreset! l_left (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i l_dx)) (JR/fget this :scale))))))
        (vreset! l_top (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i l_dy)) (JR/fget this :scale))))))
        (do (vreset! l_y 0)
            (JR/jfor false true (and (< (double (JR/c2i @l_y)) (* (double (JR/c2i (JR/aget* l_glyph 3))) (JR/fget this :scale))) (< (unchecked-int (unchecked-add @l_top @l_y)) (JR/fget this :height))) (do (JR/vinc l_y 1 :int false))
            (if (< (unchecked-int (unchecked-add @l_top @l_y)) 0)
                (do
                (JR/jcontinue)))
            (do (vreset! l_x 0)
                (JR/jfor false true (and (< (double (JR/c2i @l_x)) (* (double (JR/c2i (JR/aget* l_glyph 2))) (JR/fget this :scale))) (< (unchecked-int (unchecked-add @l_left @l_x)) (JR/fget this :width))) (do (JR/vinc l_x 1 :int false))
                (if (< (unchecked-int (unchecked-add @l_left @l_x)) 0)
                    (do
                    (JR/jcontinue)))
                (vreset! l_pixel (JR/aget* (JR/fget this :atlas) (unchecked-int (unchecked-add (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (JR/aget* l_glyph 1) (JR/d2i (/ (double (double (JR/c2i @l_y))) (JR/fget this :scale))))) (JR/fget this :atlasWidth))) (JR/aget* l_glyph 0))) (JR/d2i (/ (double (double (JR/c2i @l_x))) (JR/fget this :scale)))))))
                (if (not (== (JR/urshift @l_pixel 24) 0))
                    (do
                    (JR/aset* (JR/fget this :mask) (unchecked-int (unchecked-add (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add @l_top @l_y)) (JR/fget this :width))) @l_left)) @l_x)) @l_pixel)))))))))
(JR/signature 'GDBitmapText :jm_drawGlyph_3 "[III" 'jm_drawGlyph_3)

    
(defn jm_outline_3 [this p_glyph p_dx p_dy]
  (let [ l_glyph p_glyph l_dx p_dx l_dy p_dy l_left (volatile! nil) l_top (volatile! nil) l_pixel (volatile! nil) l_index (volatile! nil) l_col (volatile! nil) l_row (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)]
        (vreset! l_left (JR/d2i (* (double (JR/c2i l_dx)) (JR/fget this :scale))))
        (vreset! l_top (JR/d2i (* (double (JR/c2i l_dy)) (JR/fget this :scale))))
        (do (vreset! l_y 0)
            (JR/jfor false false (< (double (JR/c2i @l_y)) (* (double (JR/c2i (JR/aget* l_glyph 3))) (JR/fget this :scale))) (do (JR/vinc l_y 1 :int false))
            (do (vreset! l_x 0)
                (JR/jfor false true (< (double (JR/c2i @l_x)) (* (double (JR/c2i (JR/aget* l_glyph 2))) (JR/fget this :scale))) (do (JR/vinc l_x 1 :int false))
                (vreset! l_pixel (JR/aget* (JR/fget this :atlas) (unchecked-int (unchecked-add (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (JR/aget* l_glyph 1) (JR/d2i (/ (double (double (JR/c2i @l_y))) (JR/fget this :scale))))) (JR/fget this :atlasWidth))) (JR/aget* l_glyph 0))) (JR/d2i (/ (double (double (JR/c2i @l_x))) (JR/fget this :scale)))))))
                (if (< (JR/urshift @l_pixel 24) 128)
                    (do
                    (JR/jcontinue)))
                (do (vreset! l_row (max 0 (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_top @l_y)) 1))))
                    (JR/jfor false false (<= @l_row (min (unchecked-int (unchecked-subtract (JR/fget this :height) 1)) (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_top @l_y)) 1)))) (do (JR/vinc l_row 1 :int false))
                    (do (vreset! l_col (max 0 (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add @l_left @l_x)) 1))))
                        (JR/jfor false false (<= @l_col (min (unchecked-int (unchecked-subtract (JR/fget this :width) 1)) (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_left @l_x)) 1)))) (do (JR/vinc l_col 1 :int false))
                        (vreset! l_index (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row (JR/fget this :width))) @l_col)))
                        (if (== (JR/aget* (JR/fget this :mask) @l_index) 0)
                            (do
                            (JR/aset* (JR/fget this :mask) @l_index (unchecked-int 0xff202020))))))))))))))
(JR/signature 'GDBitmapText :jm_outline_3 "[III" 'jm_outline_3)

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_pixel (volatile! nil) l_red (volatile! nil) l_green (volatile! nil) l_blue (volatile! nil) l_i (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_step (volatile! nil)](JR/method
        (if (== (JR/alen (JR/fget this :pixels)) 0)
            (do
            (JR/jreturn)))
        (if (JR/fget this :recolor)
            (do
            (if (and (> (JR/fget this :buttonThickness) 0) (not (== (JR/alen (JR/fget this :buttonPixels)) (JR/alen (JR/fget this :mask)))))
                (do
                (JR/fset this :buttonPixels (JR/anew "INT" 1 (JR/alen (JR/fget this :mask))))))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/alen (JR/fget this :mask))) (do (JR/vinc l_i 1 :int false))
                (vreset! l_pixel (JR/aget* (JR/fget this :mask) @l_i))
                (if (> (JR/fget this :buttonThickness) 0)
                    (do
                    (JR/aset* (JR/fget this :buttonPixels) @l_i (bit-or (bit-and @l_pixel (unchecked-int 0xff000000)) (bit-and (JR/fget this :buttonColor) (unchecked-int 0xffffff))))))
                (vreset! l_red (JR/idiv (unchecked-int (unchecked-multiply (bit-and (JR/urshift @l_pixel 16) 255) (bit-and (JR/urshift (JR/fget this :tint) 16) 255))) 255))
                (vreset! l_green (JR/idiv (unchecked-int (unchecked-multiply (bit-and (JR/urshift @l_pixel 8) 255) (bit-and (JR/urshift (JR/fget this :tint) 8) 255))) 255))
                (vreset! l_blue (JR/idiv (unchecked-int (unchecked-multiply (bit-and @l_pixel 255) (bit-and (JR/fget this :tint) 255))) 255))
                (JR/aset* (JR/fget this :pixels) @l_i (bit-or (bit-or (bit-or (bit-and @l_pixel (unchecked-int 0xff000000)) (JR/ishl @l_red 16)) (JR/ishl @l_green 8)) @l_blue))))
            (JR/fset this :recolor false)))
        (if (> (JR/fget this :buttonThickness) 0)
            (do
            (do (vreset! l_step 0)
                (JR/jfor false false (< @l_step 16) (do (JR/vinc l_step 1 :int false))
                (vreset! l_dx (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i (JR/fget this :buttonThickness))) (java.lang.Math/cos (double (/ (double (* (double (JR/c2i @l_step)) java.lang.Math/PI)) 8.0))))))))
                (vreset! l_dy (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i (JR/fget this :buttonThickness))) (java.lang.Math/sin (double (/ (double (* (double (JR/c2i @l_step)) java.lang.Math/PI)) 8.0))))))))
                (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :buttonPixels) 0 (JR/fget this :width) (unchecked-int (unchecked-add l_x @l_dx)) (unchecked-int (unchecked-add l_y @l_dy)) (JR/fget this :width) (JR/fget this :height) true)))))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) 0 (JR/fget this :width) l_x l_y (JR/fget this :width) (JR/fget this :height) true))))
(JR/signature 'GDBitmapText :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)



