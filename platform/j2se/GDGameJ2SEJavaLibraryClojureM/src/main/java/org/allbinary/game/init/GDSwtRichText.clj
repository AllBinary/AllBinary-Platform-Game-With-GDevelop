;; Generated Code Do Not Modify
;; package org.allbinary.game.init

;; Lay out styled labels into transparent pixels for the existing game graphics surface. 
(ns GDSwtRichText)

(JR/register 'GDSwtRichText 'Renderer '[])

(def jsv_CONTEXT (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_CONTEXT [] (JR/ensure-init jclinit-state jclinit) @jsv_CONTEXT)
(defn jstatic_set_CONTEXT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_CONTEXT v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_CONTEXT (JR/jvm-new java.awt.font.FontRenderContext (JR/jvm-new java.awt.geom.AffineTransform) true true))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :cache nil)
    (JR/fset this :cache (JR/jvm-new java.util.WeakHashMap))
  this)

(defn jinit_0 [this]
  (Renderer/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDSwtRichText)] (jinit_0 o) o))

    
(defn jm_parse_3 [p_source p_base p_spans]
  (let [this nil l_source p_source l_base p_base l_spans p_spans l_stack (volatile! nil) l_plain (volatile! nil) l_current (volatile! nil) l_ch (volatile! nil) l_end (volatile! nil) l_tag (volatile! nil) l_close (volatile! nil) l_next (volatile! nil) l_i (volatile! nil)]
        (vreset! l_stack (JR/jvm-new java.util.ArrayList))
        (vreset! l_plain (JR/jvm-new java.lang.StringBuilder))
        (vreset! l_current (GDSwtRichText_Span/jnew_1 l_base))
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/slength l_source)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_ch (JR/char-at l_source @l_i))
            (if (and (JR/fget l_base :markup) (== (JR/c2i @l_ch) (JR/c2i \[)))
                (do
                (vreset! l_end (JR/invoke l_source :jm_indexOf_2 \] (unchecked-int (unchecked-add @l_i 1))))
                (if (> @l_end @l_i)
                    (do
                    (vreset! l_tag (JR/invoke l_source :jm_substring_2 (unchecked-int (unchecked-add @l_i 1)) @l_end))
                    (vreset! l_close (and (JR/invoke @l_tag :jm_startsWith_1 "/") (not (JR/invoke @l_stack :jm_isEmpty_0))))
                    (vreset! l_next (if @l_close (GDSwtRichText_Span/jnew_1 (JR/invoke @l_stack :jm_get_1 (unchecked-int (unchecked-subtract (JR/invoke @l_stack :jm_size_0) 1)))) (GDSwtRichText_Span/jnew_1 @l_current)))
                    (if (or @l_close (JR/invoke @l_next :jm_apply_1 @l_tag))
                        (do
                        (JR/fset @l_current :end (JR/invoke @l_plain :jm_length_0))
                        (if (> (JR/fget @l_current :end) (JR/fget @l_current :begin))
                            (do
                            (JR/invoke l_spans :jm_add_1 @l_current)))
                        (if @l_close
                            (do
                            (JR/remove-at @l_stack (int (unchecked-int (unchecked-subtract (JR/invoke @l_stack :jm_size_0) 1)))))
                            (do
                            (JR/invoke @l_stack :jm_add_1 @l_current)))
                        (vreset! l_current @l_next)
                        (JR/fset @l_current :begin (JR/invoke @l_plain :jm_length_0))
                        (vreset! l_i @l_end)
                        (JR/jcontinue)))))))
            (if (not (== (JR/c2i @l_ch) (JR/c2i \return)))
                (do
                (JR/invoke @l_plain :jm_append_1 @l_ch)))))
        (JR/fset @l_current :end (JR/invoke @l_plain :jm_length_0))
        (if (> (JR/fget @l_current :end) (JR/fget @l_current :begin))
            (do
            (JR/invoke l_spans :jm_add_1 @l_current)))
        (JR/to-string-of @l_plain)))

    
(defn jm_paint_5 [this p_style p_graphics p_layer p_x p_y]
  (let [ l_style p_style l_graphics p_graphics l_layer p_layer l_x p_x l_y p_y l_content (volatile! nil) l_signature (volatile! nil) l_frame (volatile! nil) l_alpha (volatile! nil) l_pixels (volatile! nil) l_rgba (volatile! nil) l_i (volatile! nil)]
        (vreset! l_content (JR/invoke l_layer :jm_Text_0))
        (vreset! l_signature (java.util.Objects/hash (JR/fget l_style :family) (JR/fget l_style :align) (JR/fget l_style :size) (JR/fget l_style :color) (JR/fget l_style :wrap) (JR/fget l_style :shadow) (JR/fget l_style :shadowColor) (JR/fget l_style :outline) (JR/fget l_style :outlineWidth) (JR/fget l_style :distance) (JR/fget l_style :direction)))
        (vreset! l_frame (JR/invoke (JR/fget this :cache) :jm_get_1 l_style))
        (if (or (or (nil? @l_frame) (not (JR/eq (JR/fget @l_frame :signature) @l_signature))) (not (JR/invoke (JR/fget @l_frame :source) :jm_equals_1 @l_content)))
            (do
            (vreset! l_frame (GDSwtRichText_Frame/jnew_3 l_style @l_content @l_signature))
            (JR/invoke (JR/fget this :cache) :jm_put_2 l_style @l_frame)
            (JR/invoke l_layer :jm_setTextGeometry_2 (JR/fget @l_frame :width) (JR/fget @l_frame :height))))
        (vreset! l_alpha (min 255 (max 0 (JR/i32 (JR/fget (JR/fget l_layer :gdObject) :opacity)))))
        (if (> @l_alpha 0)
            (do
            (vreset! l_pixels nil)
            (if (== @l_alpha 255)
                (do
                (vreset! l_pixels (JR/fget @l_frame :pixels)))
                (do
                (vreset! l_pixels (JR/anew "INT" 1 (JR/alen (JR/fget @l_frame :pixels))))
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i (JR/alen @l_pixels)) (do (JR/vinc l_i 1 :int false))
                    (vreset! l_rgba (JR/aget* (JR/fget @l_frame :pixels) @l_i))
                    (JR/aset* @l_pixels @l_i (bit-or (JR/ishl (JR/idiv (unchecked-int (unchecked-multiply (JR/urshift @l_rgba 24) @l_alpha)) 255) 24) (bit-and @l_rgba (unchecked-int 0xffffff))))))))
            (JR/invoke l_graphics :jm_drawRGB_8 @l_pixels 0 (JR/fget @l_frame :width) l_x l_y (JR/fget @l_frame :width) (JR/fget @l_frame :height) true)))
        true))
(JR/signature 'GDSwtRichText :jm_paint_5 "Lorg/allbinary/game/layer/GDRichText;Ljavax/microedition/lcdui/Graphics;Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_paint_5)


(ns GDSwtRichText_Span)

(JR/register 'GDSwtRichText_Span nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :begin 0)
  (JR/fdefault this :end 0)
  (JR/fdefault this :style 0)
  (JR/fdefault this :size 0)
  (JR/fdefault this :color 0)
  (JR/fdefault this :outline 0)
  (JR/fdefault this :shadow 0)
  (JR/fdefault this :spacing 0.0)
  (JR/fdefault this :family nil)
  this)

        
(defn jinit_1_oLorg_allbinary_game_layer_GDRichText_ [this p_base]
  (let [ l_base p_base]
    nil (jinitfields this)
            (JR/fset this :size (JR/fget l_base :size))
            (JR/fset this :color (JR/fget l_base :color))
            (JR/fset this :outline (if (> (JR/fget l_base :outlineWidth) 0) (JR/fget l_base :outline) (unchecked-int (unchecked-negate (JR/c2i 1)))))
            (JR/fset this :shadow (if (JR/fget l_base :shadow) (JR/fget l_base :shadowColor) (unchecked-int (unchecked-negate (JR/c2i 1)))))
            (JR/fset this :family (JR/fget l_base :family)))
  this)

(declare jinit_1_oLorg_allbinary_game_layer_GDRichText_ jinit_1_oLorg_allbinary_game_init_GDSwtRichText_Span_)
(defn jinit_1 [& jargs]
  (JR/overload "jinit_1" [["Lorg/allbinary/game/layer/GDRichText;" jinit_1_oLorg_allbinary_game_layer_GDRichText_]["Lorg/allbinary/game/init/GDSwtRichText$Span;" jinit_1_oLorg_allbinary_game_init_GDSwtRichText_Span_]] (rest jargs) jargs))

(defn jnew_1 [p_base ]
  (let [o (JR/alloc 'GDSwtRichText_Span)] (jinit_1 o p_base) o))

        
(defn jinit_1_oLorg_allbinary_game_init_GDSwtRichText_Span_ [this p_source]
  (let [ l_source p_source]
    nil (jinitfields this)
            (JR/fset this :style (JR/fget l_source :style))
            (JR/fset this :size (JR/fget l_source :size))
            (JR/fset this :family (JR/fget l_source :family))
            (JR/fset this :color (JR/fget l_source :color))
            (JR/fset this :spacing (JR/fget l_source :spacing))
            (JR/fset this :outline (JR/fget l_source :outline))
            (JR/fset this :shadow (JR/fget l_source :shadow)))
  this)

        
(defn jm_color_1 [p_value]
  (let [this nil l_value p_value](JR/method
            (let [jswitch (JR/invoke l_value :jm_toLowerCase_1 java.util.Locale/ROOT)]
                (cond
                (or (JR/case-eq jswitch "red")) (do
                    (JR/jreturn (unchecked-int 0xff0000)))
                (or (JR/case-eq jswitch "blue")) (do
                    (JR/jreturn (unchecked-int 0x0000ff)))
                (or (JR/case-eq jswitch "green")) (do
                    (JR/jreturn (unchecked-int 0x008000)))
                (or (JR/case-eq jswitch "yellow")) (do
                    (JR/jreturn (unchecked-int 0xffff00)))
                (or (JR/case-eq jswitch "white")) (do
                    (JR/jreturn (unchecked-int 0xffffff)))
                (or (JR/case-eq jswitch "black")) (do
                    (JR/jreturn 0))
                :else (do
                    (JR/jreturn (JR/scall 'GDRichText :jm_rgb_1 l_value))))))))

        
(defn jm_apply_1 [this p_tag]
  (let [ l_tag p_tag l_equal (volatile! nil) l_token (volatile! nil) l_value (volatile! nil) l_invalid (volatile! nil)](JR/method
            (vreset! l_equal (JR/invoke l_tag :jm_indexOf_1 \=))
            (vreset! l_token (if (< @l_equal 0) l_tag (JR/invoke l_tag :jm_substring_2 0 @l_equal)))
            (vreset! l_value (JR/invoke l_tag :jm_substring_1 (unchecked-int (unchecked-add @l_equal 1))))
            (try (do
                (let [jswitch @l_token]
                    (cond
                    (or (JR/case-eq jswitch "b")) (do
                        (JR/fset this :style (bit-or (JR/fget this :style) java.awt.Font/BOLD))
                        nil)
                    (or (JR/case-eq jswitch "i")) (do
                        (JR/fset this :style (bit-or (JR/fget this :style) java.awt.Font/ITALIC))
                        nil)
                    (or (JR/case-eq jswitch "color")) (do
                        (JR/fset this :color (GDSwtRichText_Span/jm_color_1 @l_value))
                        nil)
                    (or (JR/case-eq jswitch "outline")) (do
                        (JR/fset this :outline (GDSwtRichText_Span/jm_color_1 @l_value))
                        nil)
                    (or (JR/case-eq jswitch "shadow")) (do
                        (JR/fset this :shadow (GDSwtRichText_Span/jm_color_1 @l_value))
                        nil)
                    (or (JR/case-eq jswitch "font")) (do
                        (JR/fset this :family (if (JR/invoke "times" :jm_equalsIgnoreCase_1 @l_value) "Serif" @l_value))
                        nil)
                    (or (JR/case-eq jswitch "size")) (do
                        (JR/fset this :size (min 512 (max 1 (java.lang.Integer/parseInt @l_value))))
                        nil)
                    (or (JR/case-eq jswitch "spacing")) (do
                        (JR/fset this :spacing (/ (double (java.lang.Float/parseFloat @l_value)) (max 1 (JR/fget this :size))))
                        nil)
                    :else (do
                        (JR/jreturn false))))
                (JR/jreturn true))
                (catch Throwable jt (let [je (JR/caught jt)] (cond
                    (JR/instance-of je java.lang.IllegalArgumentException) (do (vreset! l_invalid je)
                (JR/jreturn false)) :else (throw jt))))))))
(JR/signature 'GDSwtRichText_Span :jm_apply_1 "Ljava/lang/String;" 'jm_apply_1)

        
(defn jm_attribute_1 [this p_text]
  (let [ l_text p_text l_font (volatile! nil)]
            (vreset! l_font (JR/jvm-new java.awt.Font (JR/fget this :family) (JR/fget this :style) (JR/fget this :size)))
            (JR/invoke l_text :jm_addAttribute_4 java.awt.font.TextAttribute/FAMILY (JR/invoke @l_font :jm_getFamily_0) (JR/fget this :begin) (JR/fget this :end))
            (JR/invoke l_text :jm_addAttribute_4 java.awt.font.TextAttribute/SIZE (JR/f32 (JR/fget this :size)) (JR/fget this :begin) (JR/fget this :end))
            (JR/invoke l_text :jm_addAttribute_4 java.awt.font.TextAttribute/FOREGROUND (JR/jvm-new java.awt.Color (JR/fget this :color)) (JR/fget this :begin) (JR/fget this :end))
            (if (JR/invoke @l_font :jm_isBold_0)
                (do
                (JR/invoke l_text :jm_addAttribute_4 java.awt.font.TextAttribute/WEIGHT java.awt.font.TextAttribute/WEIGHT_BOLD (JR/fget this :begin) (JR/fget this :end))))
            (if (JR/invoke @l_font :jm_isItalic_0)
                (do
                (JR/invoke l_text :jm_addAttribute_4 java.awt.font.TextAttribute/POSTURE java.awt.font.TextAttribute/POSTURE_OBLIQUE (JR/fget this :begin) (JR/fget this :end))))
            (if (not (== (JR/fget this :spacing) 0.0))
                (do
                (JR/invoke l_text :jm_addAttribute_4 java.awt.font.TextAttribute/TRACKING (JR/fget this :spacing) (JR/fget this :begin) (JR/fget this :end))))))
(JR/signature 'GDSwtRichText_Span :jm_attribute_1 "Ljava/text/AttributedString;" 'jm_attribute_1)


(ns GDSwtRichText_Line)

(JR/register 'GDSwtRichText_Line nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :layout nil)
  (JR/fdefault this :start 0)
  (JR/fdefault this :baseline 0)
  this)

        
(defn jinit_3 [this p_layout p_start p_baseline]
  (let [ l_layout p_layout l_start p_start l_baseline p_baseline]
    nil (jinitfields this)
            (JR/fset this :layout l_layout)
            (JR/fset this :start l_start)
            (JR/fset this :baseline l_baseline))
  this)

(defn jnew_3 [p_layout p_start p_baseline ]
  (let [o (JR/alloc 'GDSwtRichText_Line)] (jinit_3 o p_layout p_start p_baseline) o))


(ns GDSwtRichText_Frame)

(JR/register 'GDSwtRichText_Frame nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :source nil)
  (JR/fdefault this :signature 0)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :pixels nil)
  this)

        
(defn jinit_3 [this p_style p_source p_signature]
  (let [ l_style p_style l_source p_source l_signature p_signature l_spans (volatile! nil) l_plain (volatile! nil) l_text (volatile! nil) l_ (volatile! nil) l_span (volatile! nil) l_lines (volatile! nil) l_measure (volatile! nil) l_top (volatile! nil) l_widest (volatile! nil) l_widthLimit (volatile! nil) l_first (volatile! nil) l_next (volatile! nil) l_layout (volatile! nil) l_image (volatile! nil) l_g (volatile! nil) l_spare (volatile! nil) l_x (volatile! nil) l_position (volatile! nil) l_start (volatile! nil) l_end (volatile! nil) l_glyphs (volatile! nil) l_selection (volatile! nil) l_distance (volatile! nil) l_angle (volatile! nil) l_shadow (volatile! nil) l_ (volatile! nil) l_ (volatile! nil) l_line (volatile! nil)]
    nil (jinitfields this)
            (JR/fset this :source l_source)
            (JR/fset this :signature l_signature)
            (vreset! l_spans (JR/jvm-new java.util.ArrayList))
            (vreset! l_plain (GDSwtRichText/jm_parse_3 l_source l_style @l_spans))
            (JR/fset l_style :drawnStyles (JR/invoke @l_spans :jm_size_0))
            (vreset! l_text (JR/jvm-new java.text.AttributedString (if (JR/invoke @l_plain :jm_isEmpty_0) " " @l_plain)))
            (let [jfe_N106916 (JR/invoke @l_spans :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N106916 :jm_hasNext_0) (vreset! l_span (JR/invoke jfe_N106916 :jm_next_0))
                (JR/invoke @l_span :jm_attribute_1 @l_text)))
            (if (JR/invoke @l_plain :jm_isEmpty_0)
                (do
                (JR/invoke @l_text :jm_addAttribute_2 java.awt.font.TextAttribute/FONT (JR/jvm-new java.awt.Font (JR/fget l_style :family) java.awt.Font/PLAIN (JR/fget l_style :size)))))
            (vreset! l_lines (JR/jvm-new java.util.ArrayList))
            (vreset! l_measure (JR/jvm-new java.awt.font.LineBreakMeasurer (JR/invoke @l_text :jm_getIterator_0) (GDSwtRichText/jstatic_CONTEXT)))
            (vreset! l_top 2)
            (vreset! l_widest 1)
            (vreset! l_widthLimit (if (> (JR/fget l_style :wrap) 0) (min (JR/fget l_style :wrap) 4096) 4096))
            (JR/jwhile false true (and (< (JR/invoke @l_measure :jm_getPosition_0) (JR/slength @l_plain)) (< @l_top 4096))
                (vreset! l_first (JR/invoke @l_measure :jm_getPosition_0))
                (if (== (JR/c2i (JR/char-at @l_plain @l_first)) (JR/c2i \newline))
                    (do
                    (JR/invoke @l_measure :jm_setPosition_1 (unchecked-int (unchecked-add @l_first 1)))
                    (vreset! l_top (unchecked-int (unchecked-add @l_top (JR/fget l_style :size))))
                    (JR/jcontinue)))
                (vreset! l_next (JR/invoke @l_plain :jm_indexOf_2 \newline @l_first))
                (vreset! l_layout (JR/invoke @l_measure :jm_nextLayout_3 @l_widthLimit (if (< @l_next 0) (JR/slength @l_plain) @l_next) false))
                (vreset! l_top (unchecked-int (unchecked-add @l_top (JR/d2i (java.lang.Math/ceil (double (JR/invoke @l_layout :jm_getAscent_0)))))))
                (JR/invoke @l_lines :jm_add_1 (GDSwtRichText_Line/jnew_3 @l_layout @l_first @l_top))
                (vreset! l_widest (max @l_widest (JR/d2i (java.lang.Math/ceil (double (JR/invoke @l_layout :jm_getAdvance_0))))))
                (vreset! l_top (unchecked-int (unchecked-add @l_top (JR/d2i (java.lang.Math/ceil (double (unchecked-int (unchecked-add (JR/invoke @l_layout :jm_getDescent_0) (JR/invoke @l_layout :jm_getLeading_0)))))))))
                (if (JR/eq @l_next (JR/invoke @l_measure :jm_getPosition_0))
                    (do
                    (JR/invoke @l_measure :jm_setPosition_1 (unchecked-int (unchecked-add @l_next 1))))))
            (JR/fset l_style :drawnLines (JR/invoke @l_lines :jm_size_0))
            (JR/fset this :width (min 4104 (unchecked-int (unchecked-add (if (> (JR/fget l_style :wrap) 0) @l_widthLimit @l_widest) 8))))
            (JR/fset this :height (min 4104 (unchecked-int (unchecked-add @l_top 6))))
            (vreset! l_image (JR/jvm-new java.awt.image.BufferedImage (JR/fget this :width) (JR/fget this :height) java.awt.image.BufferedImage/TYPE_INT_ARGB))
            (vreset! l_g (JR/invoke @l_image :jm_createGraphics_0))
            (try (do
                (JR/invoke @l_g :jm_setRenderingHint_2 java.awt.RenderingHints/KEY_ANTIALIASING java.awt.RenderingHints/VALUE_ANTIALIAS_ON)
                (JR/invoke @l_g :jm_setRenderingHint_2 java.awt.RenderingHints/KEY_TEXT_ANTIALIASING java.awt.RenderingHints/VALUE_TEXT_ANTIALIAS_ON)
                (let [jfe_N108685 (JR/invoke @l_lines :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N108685 :jm_hasNext_0) (vreset! l_line (JR/invoke jfe_N108685 :jm_next_0))
                    (vreset! l_layout (JR/fget @l_line :layout))
                    (vreset! l_spare (- (unchecked-int (unchecked-subtract (JR/fget this :width) 8)) (JR/invoke @l_layout :jm_getAdvance_0)))
                    (vreset! l_x (JR/add 2 (if (JR/sequals "center" (JR/fget l_style :align)) (/ (double @l_spare) 2.0) (if (JR/sequals "right" (JR/fget l_style :align)) @l_spare 0))))
                    (vreset! l_position (java.awt.geom.AffineTransform/getTranslateInstance @l_x (JR/fget @l_line :baseline)))
                    (let [jfe_N109033 (JR/invoke @l_spans :jm_iterator_0)]
                        (JR/jwhile false true (JR/invoke jfe_N109033 :jm_hasNext_0) (vreset! l_span (JR/invoke jfe_N109033 :jm_next_0))
                        (if (and (< (JR/fget @l_span :shadow) 0) (< (JR/fget @l_span :outline) 0))
                            (do
                            (JR/jcontinue)))
                        (vreset! l_start (max 0 (- (JR/fget @l_span :begin) (JR/fget @l_line :start))))
                        (vreset! l_end (min (JR/invoke @l_layout :jm_getCharacterCount_0) (- (JR/fget @l_span :end) (JR/fget @l_line :start))))
                        (if (>= @l_start @l_end)
                            (do
                            (JR/jcontinue)))
                        (vreset! l_glyphs (JR/invoke @l_layout :jm_getOutline_1 @l_position))
                        (vreset! l_selection (JR/invoke @l_position :jm_createTransformedShape_1 (JR/invoke @l_layout :jm_getLogicalHighlightShape_2 @l_start @l_end)))
                        (JR/invoke @l_g :jm_setClip_1 @l_selection)
                        (if (>= (JR/fget @l_span :shadow) 0)
                            (do
                            (vreset! l_distance (if (JR/fget l_style :markup) 2 (JR/fget l_style :distance)))
                            (vreset! l_angle (if (JR/fget l_style :markup) (/ (double java.lang.Math/PI) 4.0) (java.lang.Math/toRadians (double (JR/fget l_style :direction)))))
                            (vreset! l_shadow (java.awt.geom.AffineTransform/getTranslateInstance (* (double (JR/c2i @l_distance)) (java.lang.Math/cos (double @l_angle))) (* (double (JR/c2i @l_distance)) (java.lang.Math/sin (double @l_angle)))))
                            (JR/invoke @l_g :jm_setColor_1 (JR/jvm-new java.awt.Color (JR/fget @l_span :shadow)))
                            (JR/invoke @l_g :jm_fill_1 (JR/invoke @l_shadow :jm_createTransformedShape_1 @l_glyphs))))
                        (if (>= (JR/fget @l_span :outline) 0)
                            (do
                            (JR/invoke @l_g :jm_setColor_1 (JR/jvm-new java.awt.Color (JR/fget @l_span :outline)))
                            (JR/invoke @l_g :jm_setStroke_1 (JR/jvm-new java.awt.BasicStroke (* (max 1 (JR/fget l_style :outlineWidth)) 2.0)))
                            (JR/invoke @l_g :jm_draw_1 @l_glyphs)))
                        (JR/invoke @l_g :jm_setClip_1 nil)))
                    (JR/invoke @l_layout :jm_draw_3 @l_g @l_x (JR/fget @l_line :baseline)))))
                (finally
                (JR/invoke @l_g :jm_dispose_0)))
            (JR/fset this :pixels (JR/invoke (JR/invoke (JR/invoke @l_image :jm_getRaster_0) :jm_getDataBuffer_0) :jm_getData_0)))
  this)

(defn jnew_3 [p_style p_source p_signature ]
  (let [o (JR/alloc 'GDSwtRichText_Frame)] (jinit_3 o p_style p_source p_signature) o))



