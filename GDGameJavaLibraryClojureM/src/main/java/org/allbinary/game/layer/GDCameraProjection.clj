;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(ns GDCameraProjection)

(JR/register 'GDCameraProjection nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDCameraProjection/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDCameraProjection)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDCameraProjection/jstatic_instance)))

    
(defn jm_install_1 [p_projection]
  (let [this nil l_projection p_projection]
        (GDCameraProjection/jstatic_set_instance l_projection)))

    
(defn jm_prepareSprite_1 [this p_animation]
  (let [ l_animation p_animation]
        nil))
(JR/signature 'GDCameraProjection :jm_prepareSprite_1 "Lorg/allbinary/animation/IndexedAnimation;" 'jm_prepareSprite_1)

    
(defn jm_beginOpacity_2 [this p_graphics p_fraction]
  (let [ l_graphics p_graphics l_fraction p_fraction]
        1.0))
(JR/signature 'GDCameraProjection :jm_beginOpacity_2 "Ljavax/microedition/lcdui/Graphics;F" 'jm_beginOpacity_2)

    
(defn jm_endOpacity_2 [this p_graphics p_previous]
  (let [ l_graphics p_graphics l_previous p_previous]
        nil))
(JR/signature 'GDCameraProjection :jm_endOpacity_2 "Ljavax/microedition/lcdui/Graphics;F" 'jm_endOpacity_2)

    
(defn jm_textBackdrop_2 [this p_layer p_resource]
  (let [ l_layer p_layer l_resource p_resource]
        nil))
(JR/signature 'GDCameraProjection :jm_textBackdrop_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_textBackdrop_2)

    
(defn jm_labelButtons_1 [this p_buttons]
  (let [ l_buttons p_buttons]
        nil))
(JR/signature 'GDCameraProjection :jm_labelButtons_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_labelButtons_1)

    
(defn jm_beginLighting_1 [this p_graphics]
  (let [ l_graphics p_graphics]
        l_graphics))
(JR/signature 'GDCameraProjection :jm_beginLighting_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_beginLighting_1)

    
(defn jm_finishLighting_2 [this p_screen p_scene]
  (let [ l_screen p_screen l_scene p_scene]
        nil))
(JR/signature 'GDCameraProjection :jm_finishLighting_2 "Ljavax/microedition/lcdui/Graphics;Ljavax/microedition/lcdui/Graphics;" 'jm_finishLighting_2)

    
(defn jm_publishFrame_1 [this p_scene]
  (let [ l_scene p_scene]
        nil))
(JR/signature 'GDCameraProjection :jm_publishFrame_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_publishFrame_1)

    
(defn jm_readFrame_4 [this p_graphics p_pixels p_width p_height]
  (let [ l_graphics p_graphics l_pixels p_pixels l_width p_width l_height p_height]
        false))
(JR/signature 'GDCameraProjection :jm_readFrame_4 "Ljavax/microedition/lcdui/Graphics;[III" 'jm_readFrame_4)

    
(defn jm_clipViewport_5 [this p_graphics p_x p_y p_width p_height]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_width p_width l_height p_height]
        (JR/invoke l_graphics :jm_clipRect_4 l_x l_y l_width l_height)
        0))
(JR/signature 'GDCameraProjection :jm_clipViewport_5 "Ljavax/microedition/lcdui/Graphics;IIII" 'jm_clipViewport_5)

    
(defn jm_restoreViewport_6 [this p_graphics p_saved p_x p_y p_width p_height]
  (let [ l_graphics p_graphics l_saved p_saved l_x p_x l_y p_y l_width p_width l_height p_height]
        (JR/invoke l_graphics :jm_setClip_4 l_x l_y l_width l_height)))
(JR/signature 'GDCameraProjection :jm_restoreViewport_6 "Ljavax/microedition/lcdui/Graphics;IIIII" 'jm_restoreViewport_6)

    
(defn jm_viewport_5 [this p_graphics p_x p_y p_scaleX p_scaleY]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_scaleX p_scaleX l_scaleY p_scaleY]
        false))
(JR/signature 'GDCameraProjection :jm_viewport_5 "Ljavax/microedition/lcdui/Graphics;IIFF" 'jm_viewport_5)

    
(defn jm_supportsSliderRotation_0 [this]
  (let []
        false))

    
(defn jm_rotateSlider_5 [this p_graphics p_zoom p_angle p_centerX p_centerY]
  (let [ l_graphics p_graphics l_zoom p_zoom l_angle p_angle l_centerX p_centerX l_centerY p_centerY]
        nil))
(JR/signature 'GDCameraProjection :jm_rotateSlider_5 "Ljavax/microedition/lcdui/Graphics;DIII" 'jm_rotateSlider_5)

    
(defn jm_supportsWidthScale_0 [this]
  (let []
        false))

    
(defn jm_scaleWidth_3 [this p_graphics p_widthScale p_originX]
  (let [ l_graphics p_graphics l_widthScale p_widthScale l_originX p_originX]
        l_graphics))
(JR/signature 'GDCameraProjection :jm_scaleWidth_3 "Ljavax/microedition/lcdui/Graphics;FI" 'jm_scaleWidth_3)

    
(defn jm_reflect_4 [this p_graphics p_zoom p_y p_height]
  (let [ l_graphics p_graphics l_zoom p_zoom l_y p_y l_height p_height]
        (JR/invoke this :jm_transform_2 l_graphics l_zoom)))
(JR/signature 'GDCameraProjection :jm_reflect_4 "Ljavax/microedition/lcdui/Graphics;DII" 'jm_reflect_4)

    
(defn jm_transform_2 [this p_graphics p_zoom]
  (let [ l_graphics p_graphics l_zoom p_zoom]
        nil))
(JR/signature 'GDCameraProjection :jm_transform_2 "Ljavax/microedition/lcdui/Graphics;D" 'jm_transform_2)



