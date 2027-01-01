# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GDCameraProjection
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_install nil)
(var jm_prepareSprite nil)
(var jm_beginOpacity nil)
(var jm_endOpacity nil)
(var jm_textBackdrop nil)
(var jm_labelButtons nil)
(var jm_beginLighting nil)
(var jm_finishLighting nil)
(var jm_publishFrame nil)
(var jm_readFrame nil)
(var jm_clipViewport nil)
(var jm_restoreViewport nil)
(var jm_viewport nil)
(var jm_supportsSliderRotation nil)
(var jm_rotateSlider nil)
(var jm_supportsWidthScale nil)
(var jm_scaleWidth nil)
(var jm_reflect nil)
(var jm_transform nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDCameraProjection" :jname "org.allbinary.game.layer.GDCameraProjection"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_install (fn jm_install [_projection]
        (set jcell_instance _projection)))
    
(set jm_prepareSprite (fn jm_prepareSprite [this _animation]
    nil))
    
(set jm_beginOpacity (fn jm_beginOpacity [this _graphics _fraction]
        1.0))
    
(set jm_endOpacity (fn jm_endOpacity [this _graphics _previous]
    nil))
    
(set jm_textBackdrop (fn jm_textBackdrop [this _layer _resource]
    nil))
    
(set jm_labelButtons (fn jm_labelButtons [this _buttons]
    nil))
    
(set jm_beginLighting (fn jm_beginLighting [this _graphics]
        _graphics))
    
(set jm_finishLighting (fn jm_finishLighting [this _screen _scene]
    nil))
    
(set jm_publishFrame (fn jm_publishFrame [this _scene]
    nil))
    
(set jm_readFrame (fn jm_readFrame [this _graphics _pixels _width _height]
        false))
    
(set jm_clipViewport (fn jm_clipViewport [this _graphics _x _y _width _height]
        (JR/invoke _graphics :jm_clipRect _x _y _width _height)
        0))
    
(set jm_restoreViewport (fn jm_restoreViewport [this _graphics _saved _x _y _width _height]
        (JR/invoke _graphics :jm_setClip _x _y _width _height)))
    
(set jm_viewport (fn jm_viewport [this _graphics _x _y _scaleX _scaleY]
        false))
    
(set jm_supportsSliderRotation (fn jm_supportsSliderRotation [this]
        false))
    
(set jm_rotateSlider (fn jm_rotateSlider [this _graphics _zoom _angle _centerX _centerY]
    nil))
    
(set jm_supportsWidthScale (fn jm_supportsWidthScale [this]
        false))
    
(set jm_scaleWidth (fn jm_scaleWidth [this _graphics _widthScale _originX]
        _graphics))
    
(set jm_reflect (fn jm_reflect [this _graphics _zoom _y _height]
        (JR/invoke this :jm_transform _graphics _zoom)))
    
(set jm_transform (fn jm_transform [this _graphics _zoom]
    nil))

(set jproto @{:java-type "GDCameraProjection" :java-interfaces [] :jm_prepareSprite jm_prepareSprite :types_jm_prepareSprite_1 ["Any" "IndexedAnimation" ]  :jm_prepareSprite_1 jm_prepareSprite :jm_beginOpacity jm_beginOpacity :types_jm_beginOpacity_2 ["Any" "Graphics" "FLOAT" ]  :jm_beginOpacity_2 jm_beginOpacity :jm_endOpacity jm_endOpacity :types_jm_endOpacity_2 ["Any" "Graphics" "FLOAT" ]  :jm_endOpacity_2 jm_endOpacity :jm_textBackdrop jm_textBackdrop :types_jm_textBackdrop_2 ["Any" "GDGameLayer" "String" ]  :jm_textBackdrop_2 jm_textBackdrop :jm_labelButtons jm_labelButtons :types_jm_labelButtons_1 ["Any" "BasicArrayList" ]  :jm_labelButtons_1 jm_labelButtons :jm_beginLighting jm_beginLighting :types_jm_beginLighting_1 ["Any" "Graphics" ]  :jm_beginLighting_1 jm_beginLighting :jm_finishLighting jm_finishLighting :types_jm_finishLighting_2 ["Any" "Graphics" "Graphics" ]  :jm_finishLighting_2 jm_finishLighting :jm_publishFrame jm_publishFrame :types_jm_publishFrame_1 ["Any" "Graphics" ]  :jm_publishFrame_1 jm_publishFrame :jm_readFrame jm_readFrame :types_jm_readFrame_4 ["Any" "Graphics" "[I" "INT" "INT" ]  :jm_readFrame_4 jm_readFrame :jm_clipViewport jm_clipViewport :types_jm_clipViewport_5 ["Any" "Graphics" "INT" "INT" "INT" "INT" ]  :jm_clipViewport_5 jm_clipViewport :jm_restoreViewport jm_restoreViewport :types_jm_restoreViewport_6 ["Any" "Graphics" "INT" "INT" "INT" "INT" "INT" ]  :jm_restoreViewport_6 jm_restoreViewport :jm_viewport jm_viewport :types_jm_viewport_5 ["Any" "Graphics" "INT" "INT" "FLOAT" "FLOAT" ]  :jm_viewport_5 jm_viewport :jm_supportsSliderRotation jm_supportsSliderRotation :jm_supportsSliderRotation_0 jm_supportsSliderRotation :jm_rotateSlider jm_rotateSlider :types_jm_rotateSlider_5 ["Any" "Graphics" "DOUBLE" "INT" "INT" "INT" ]  :jm_rotateSlider_5 jm_rotateSlider :jm_supportsWidthScale jm_supportsWidthScale :jm_supportsWidthScale_0 jm_supportsWidthScale :jm_scaleWidth jm_scaleWidth :types_jm_scaleWidth_3 ["Any" "Graphics" "FLOAT" "INT" ]  :jm_scaleWidth_3 jm_scaleWidth :jm_reflect jm_reflect :types_jm_reflect_4 ["Any" "Graphics" "DOUBLE" "INT" "INT" ]  :jm_reflect_4 jm_reflect :jm_transform jm_transform :types_jm_transform_2 ["Any" "Graphics" "DOUBLE" ]  :jm_transform_2 jm_transform})


