# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)

# Text properties used by BBText and label-effect events. 
# Java class GDRichText
(var jproto nil)
(var jcell_NONE :jnone)
(var jstatic_NONE nil)
(var jsetstatic_NONE nil)
(var jcell_renderer :jnone)
(var jstatic_renderer nil)
(var jsetstatic_renderer nil)
(var jnew_0 nil)
(var jm_install nil)
(var jm_refreshDimensions nil)
(var jm_configure nil)
(var jm_configureOutlined nil)
(var jm_rgb nil)
(var jm_paint_4 nil)
(JR/aliasClass (curenv) "GDRichText/")
(var Renderer/jproto nil)
(var Renderer/jnew_0 nil)
(var Renderer/jm_paint_5 nil)

# Java member class Renderer
(def- jenv_Renderer (make-env (curenv)))
(each jform '[
# Java class Renderer
(var jproto nil)
(var jnew_0 nil)
(var jm_paint_5 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Renderer" :jname "org.allbinary.game.layer.Renderer"} jproto))
    this))

        
(set jm_paint_5 (fn jm_paint_5 [this _style _graphics _layer _x _y]
            false))

(set jproto @{:java-type "Renderer" :java-interfaces [] :jm_paint_5 jm_paint_5 :types_jm_paint_5 ["Any" "GDRichText" "Graphics" "GDGameLayer" "INT" "INT" ] })

] (eval jform jenv_Renderer))
(JR/mergeClass (curenv) jenv_Renderer "Renderer/")

(set jstatic_NONE (fn jstatic_NONE []
  (when (= jcell_NONE :jnone) (set jcell_NONE (jnew_0)))
  jcell_NONE))
(set jsetstatic_NONE (fn jsetstatic_NONE [value] (set jcell_NONE value)))

(set jstatic_renderer (fn jstatic_renderer []
  (when (= jcell_renderer :jnone) (set jcell_renderer (Renderer/jnew_0)))
  jcell_renderer))
(set jsetstatic_renderer (fn jsetstatic_renderer [value] (set jcell_renderer value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDRichText" :jname "org.allbinary.game.layer.GDRichText" :f_markup false :f_family nil :f_align nil :f_size 0 :f_fontScale 0.0 :f_fontPixels 0.0 :f_naturalWrap 0.0 :f_wrap 0 :f_color 0 :f_outline 0 :f_outlineWidth 0 :f_shadow false :f_shadowColor 0 :f_distance 0 :f_direction 0.0 :f_drawnLines 0 :f_drawnStyles 0} jproto))
    
    (put this :f_family "Arial")
    (put this :f_align "left")
    (put this :f_size 24)
    (put this :f_fontScale 1)
    (put this :f_fontPixels 24)
    
    
    (put this :f_color 0xffffff)
    
    
    
    
    
    
    
    
    this))

    
(set jm_install (fn jm_install [_renderer]
        (set jcell_renderer _renderer)))
    
(set jm_refreshDimensions (fn jm_refreshDimensions [this]
        (set (this :f_size) (max 1 (JR/l2i (JR/javaRound (* (this :f_fontPixels) (this :f_fontScale)) false))))
        (set (this :f_wrap) (max 0 (JR/l2i (JR/javaRound (* (this :f_naturalWrap) (this :f_fontScale)) false))))))
    
(set jm_configure (fn jm_configure [this _font _alignment _fontSize _color _width]
        (set (this :f_markup) true)
        (set (this :f_family) _font)
        (set (this :f_align) _alignment)
        (set (this :f_size) _fontSize)
        (set (this :f_fontPixels) _fontSize)
        (set (this :f_naturalWrap) _width)
        (set (this :f_color) _color)
        (set (this :f_wrap) _width)))
    
(set jm_configureOutlined (fn jm_configureOutlined [this _alignment _fontSize _color _width _strokeColor _strokeWidth]
        (JR/invoke this :jm_configure (this :f_family) _alignment _fontSize _color _width)
        (set (this :f_markup) false)
        (set (this :f_outline) (jm_rgb _strokeColor))
        (set (this :f_outlineWidth) _strokeWidth)))
    
(set jm_rgb (fn jm_rgb [_value]
        (if (JR/startsWith _value "#")
            (do
            (break (Integer/jm_parseInt (JR/substring _value 1) 16))))
        (var _first (JR/indexOf _value (get ";" 0)))
        (var _last (JR/lastIndexOf _value (get ";" 0)))
        (if (or (<= _first 0) (= _first _last))
            (do
            (error (JR/newException "IllegalArgumentException" _value))))
        (break (JR/bitOr (JR/bitOr (JR/i32 (blshift (Integer/jm_parseInt (JR/substring _value 0 _first)) 16)) (JR/i32 (blshift (Integer/jm_parseInt (JR/substring _value (JR/i32 (+ _first 1)) _last)) 8))) (Integer/jm_parseInt (JR/substring _value (JR/i32 (+ _last 1))))))))
    
(set jm_paint_4 (fn jm_paint_4 [this _graphics _layer _x _y]
        (JR/invoke (jstatic_renderer) :jm_paint this _graphics _layer _x _y)))

(set jproto @{:java-type "GDRichText" :java-interfaces [] :jm_refreshDimensions jm_refreshDimensions :jm_refreshDimensions_0 jm_refreshDimensions :jm_configure jm_configure :types_jm_configure_5 ["Any" "String" "String" "INT" "INT" "INT" ]  :jm_configure_5 jm_configure :jm_configureOutlined jm_configureOutlined :types_jm_configureOutlined_6 ["Any" "String" "INT" "INT" "INT" "String" "INT" ]  :jm_configureOutlined_6 jm_configureOutlined :jm_paint_4 jm_paint_4 :types_jm_paint_4 ["Any" "Graphics" "GDGameLayer" "INT" "INT" ] })


