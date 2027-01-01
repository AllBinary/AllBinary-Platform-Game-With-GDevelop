;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Text properties used by BBText and label-effect events. 
(ns GDRichText)

(JR/register 'GDRichText nil '[])

(def jsv_NONE (atom nil))
(def jsv_renderer (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NONE [] (JR/ensure-init jclinit-state jclinit) @jsv_NONE)
(defn jstatic_set_NONE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NONE v))
(defn jstatic_renderer [] (JR/ensure-init jclinit-state jclinit) @jsv_renderer)
(defn jstatic_set_renderer [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_renderer v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NONE (GDRichText/jnew_0))
    (reset! jsv_renderer (GDRichText_Renderer/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :markup false)
  (JR/fdefault this :family nil)
  (JR/fdefault this :align nil)
  (JR/fdefault this :size 0)
  (JR/fdefault this :fontScale 0.0)
  (JR/fdefault this :fontPixels 0.0)
  (JR/fdefault this :naturalWrap 0.0)
  (JR/fdefault this :wrap 0)
  (JR/fdefault this :color 0)
  (JR/fdefault this :outline 0)
  (JR/fdefault this :outlineWidth 0)
  (JR/fdefault this :shadow false)
  (JR/fdefault this :shadowColor 0)
  (JR/fdefault this :distance 0)
  (JR/fdefault this :direction 0.0)
  (JR/fdefault this :drawnLines 0)
  (JR/fdefault this :drawnStyles 0)
    (JR/fset this :family "Arial")
    (JR/fset this :align "left")
    (JR/fset this :size 24)
    (JR/fset this :fontScale 1.0)
    (JR/fset this :fontPixels 24.0)
    (JR/fset this :color (unchecked-int 0xffffff))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDRichText)] (jinit_0 o) o))

    
(defn jm_install_1 [p_renderer]
  (let [this nil l_renderer p_renderer]
        (GDRichText/jstatic_set_renderer l_renderer)))

    
(defn jm_refreshDimensions_0 [this]
  (let []
        (JR/fset this :size (max 1 (JR/i32 (java.lang.Math/round (double (* (JR/fget this :fontPixels) (JR/fget this :fontScale)))))))
        (JR/fset this :wrap (max 0 (JR/i32 (java.lang.Math/round (double (* (JR/fget this :naturalWrap) (JR/fget this :fontScale)))))))))

    
(defn jm_configure_5 [this p_font p_alignment p_fontSize p_color p_width]
  (let [ l_font p_font l_alignment p_alignment l_fontSize p_fontSize l_color p_color l_width p_width]
        (JR/fset this :markup true)
        (JR/fset this :family l_font)
        (JR/fset this :align l_alignment)
        (JR/fset this :size l_fontSize)
        (JR/fset this :fontPixels (double (JR/c2i l_fontSize)))
        (JR/fset this :naturalWrap (double (JR/c2i l_width)))
        (JR/fset this :color l_color)
        (JR/fset this :wrap l_width)))
(JR/signature 'GDRichText :jm_configure_5 "Ljava/lang/String;Ljava/lang/String;III" 'jm_configure_5)

    
(defn jm_configureOutlined_6 [this p_alignment p_fontSize p_color p_width p_strokeColor p_strokeWidth]
  (let [ l_alignment p_alignment l_fontSize p_fontSize l_color p_color l_width p_width l_strokeColor p_strokeColor l_strokeWidth p_strokeWidth]
        (GDRichText/jm_configure_5 this (JR/fget this :family) l_alignment l_fontSize l_color l_width)
        (JR/fset this :markup false)
        (JR/fset this :outline (GDRichText/jm_rgb_1 l_strokeColor))
        (JR/fset this :outlineWidth l_strokeWidth)))
(JR/signature 'GDRichText :jm_configureOutlined_6 "Ljava/lang/String;IIILjava/lang/String;I" 'jm_configureOutlined_6)

    
(defn jm_rgb_1 [p_value]
  (let [this nil l_value p_value l_first (volatile! nil) l_last (volatile! nil)](JR/method
        (if (JR/invoke l_value :jm_startsWith_1 "#")
            (do
            (JR/jreturn (java.lang.Integer/parseInt (JR/invoke l_value :jm_substring_1 1) 16))))
        (vreset! l_first (JR/invoke l_value :jm_indexOf_1 \;))
        (vreset! l_last (JR/invoke l_value :jm_lastIndexOf_1 \;))
        (if (or (<= @l_first 0) (== @l_first @l_last))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException l_value))))
        (bit-or (bit-or (JR/ishl (java.lang.Integer/parseInt (JR/invoke l_value :jm_substring_2 0 @l_first)) 16) (JR/ishl (java.lang.Integer/parseInt (JR/invoke l_value :jm_substring_2 (unchecked-int (unchecked-add @l_first 1)) @l_last)) 8)) (java.lang.Integer/parseInt (JR/invoke l_value :jm_substring_1 (unchecked-int (unchecked-add @l_last 1))))))))

    
(defn jm_paint_4 [this p_graphics p_layer p_x p_y]
  (let [ l_graphics p_graphics l_layer p_layer l_x p_x l_y p_y]
        (JR/invoke (GDRichText/jstatic_renderer) :jm_paint_5 this l_graphics l_layer l_x l_y)))
(JR/signature 'GDRichText :jm_paint_4 "Ljavax/microedition/lcdui/Graphics;Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_paint_4)


(ns GDRichText_Renderer)

(JR/register 'GDRichText_Renderer nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDRichText_Renderer)] (jinit_0 o) o))

        
(defn jm_paint_5 [this p_style p_graphics p_layer p_x p_y]
  (let [ l_style p_style l_graphics p_graphics l_layer p_layer l_x p_x l_y p_y]
            false))
(JR/signature 'GDRichText_Renderer :jm_paint_5 "Lorg/allbinary/game/layer/GDRichText;Ljavax/microedition/lcdui/Graphics;Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_paint_5)



