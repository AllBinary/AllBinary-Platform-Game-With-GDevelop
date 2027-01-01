;; Generated Code Do Not Modify
;; package org.allbinary.game.init

(ns GDSwtCameraProjection)

(JR/register 'GDSwtCameraProjection 'GDCameraProjection '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDCameraProjection/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDSwtCameraProjection)] (jinit_0 o) o))

    
(defn jm_readFrame_4 [this p_graphics p_pixels p_width p_height]
  (let [ l_graphics p_graphics l_pixels p_pixels l_width p_width l_height p_height l_display (volatile! nil) l_image (volatile! nil) l_data (volatile! nil) l_y (volatile! nil) l_red (volatile! nil) l_green (volatile! nil) l_blue (volatile! nil) l_r (volatile! nil) l_g (volatile! nil) l_b (volatile! nil) l_pixel (volatile! nil) l_i (volatile! nil)](JR/method
        (if (not (JR/instance-of l_graphics 'SwtDisplayGraphics))
            (do
            (JR/jreturn false)))
        (vreset! l_display l_graphics)
        (if (not (JR/instance-of (JR/invoke @l_display :jm_getImage_0) 'SwtMutableImage))
            (do
            (JR/jreturn false)))
        (vreset! l_image (JR/invoke @l_display :jm_getImage_0))
        (if (or (< (JR/invoke @l_image :jm_getWidth_0) l_width) (< (JR/invoke @l_image :jm_getHeight_0) l_height))
            (do
            (JR/jreturn false)))
        (vreset! l_data (JR/invoke (JR/invoke @l_image :jm_getImage_0) :jm_getImageData_0))
        (if (not (JR/fget (JR/fget @l_data :palette) :isDirect))
            (do
            (JR/jreturn false)))
        (do (vreset! l_y 0)
            (JR/jfor false false (< @l_y l_height) (do (JR/vinc l_y 1 :int false))
            (JR/invoke @l_data :jm_getPixels_5 0 @l_y l_width l_pixels (unchecked-int (unchecked-multiply @l_y l_width)))))
        (vreset! l_red (JR/fget (JR/fget @l_data :palette) :redMask))
        (vreset! l_green (JR/fget (JR/fget @l_data :palette) :greenMask))
        (vreset! l_blue (JR/fget (JR/fget @l_data :palette) :blueMask))
        (if (or (or (not (== @l_red (unchecked-int 0xff0000))) (not (== @l_green (unchecked-int 0xff00)))) (not (== @l_blue (unchecked-int 0xff))))
            (do
            (vreset! l_r (java.lang.Integer/numberOfTrailingZeros @l_red))
            (vreset! l_g (java.lang.Integer/numberOfTrailingZeros @l_green))
            (vreset! l_b (java.lang.Integer/numberOfTrailingZeros @l_blue))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (unchecked-int (unchecked-multiply l_width l_height))) (do (JR/vinc l_i 1 :int false))
                (vreset! l_pixel (JR/aget* l_pixels @l_i))
                (JR/aset* l_pixels @l_i (bit-or (bit-or (JR/ishl (JR/urshift (bit-and @l_pixel @l_red) @l_r) 16) (JR/ishl (JR/urshift (bit-and @l_pixel @l_green) @l_g) 8)) (JR/urshift (bit-and @l_pixel @l_blue) @l_b)))))))
        true)))
(JR/signature 'GDSwtCameraProjection :jm_readFrame_4 "Ljavax/microedition/lcdui/Graphics;[III" 'jm_readFrame_4)

    
(defn jm_viewport_5 [this p_graphics p_x p_y p_scaleX p_scaleY]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_scaleX p_scaleX l_scaleY p_scaleY l_transform (volatile! nil)](JR/method
        (if (not (JR/instance-of l_graphics 'SwtDisplayGraphics))
            (do
            (JR/jreturn false)))
        (vreset! l_transform (Transform/jnew_1 (JR/scall 'Display :jm_getDefault_0)))
        (try (do
            (JR/invoke @l_transform :jm_setElements_6 l_scaleX 0 0 l_scaleY l_x l_y)
            (JR/invoke (JR/fget l_graphics :g) :jm_setTransform_1 @l_transform))
            (finally
            (JR/invoke @l_transform :jm_dispose_0)))
        true)))
(JR/signature 'GDSwtCameraProjection :jm_viewport_5 "Ljavax/microedition/lcdui/Graphics;IIFF" 'jm_viewport_5)

    
(defn jm_supportsSliderRotation_0 [this]
  (let []
        true))

    
(defn jm_rotateSlider_5 [this p_graphics p_zoom p_angle p_centerX p_centerY]
  (let [ l_graphics p_graphics l_zoom p_zoom l_angle p_angle l_centerX p_centerX l_centerY p_centerY l_matrix (volatile! nil) l_swt (volatile! nil) l_util (volatile! nil) l_scale (volatile! nil)](JR/method
        (if (not (JR/instance-of l_graphics 'SwtDisplayGraphics))
            (do
            (JR/jreturn)))
        (vreset! l_matrix (Transform/jnew_1 (JR/scall 'Display :jm_getDefault_0)))
        (try (do
            (vreset! l_swt l_graphics)
            (vreset! l_util (JR/scall 'GDUtil :jm_getInstance_0))
            (vreset! l_scale (JR/f32 l_zoom))
            (JR/invoke @l_matrix :jm_setElements_6 @l_scale 0 0 @l_scale (/ (double (* (JR/f32 (JR/invoke @l_util :jm_SceneWindowWidth_0)) (- 1.0 @l_scale))) 2.0) (/ (double (* (JR/f32 (JR/invoke @l_util :jm_SceneWindowHeight_0)) (- 1.0 @l_scale))) 2.0))
            (JR/invoke @l_matrix :jm_translate_2 l_centerX l_centerY)
            (JR/invoke @l_matrix :jm_rotate_1 l_angle)
            (JR/invoke @l_matrix :jm_translate_2 (unchecked-int (unchecked-negate (JR/c2i l_centerX))) (unchecked-int (unchecked-negate (JR/c2i l_centerY))))
            (JR/invoke (JR/fget @l_swt :g) :jm_setTransform_1 @l_matrix))
            (finally
            (JR/invoke @l_matrix :jm_dispose_0))))))
(JR/signature 'GDSwtCameraProjection :jm_rotateSlider_5 "Ljavax/microedition/lcdui/Graphics;DIII" 'jm_rotateSlider_5)

    
(defn jm_supportsWidthScale_0 [this]
  (let []
        true))

    
(defn jm_scaleWidth_3 [this p_graphics p_widthScale p_originX]
  (let [ l_graphics p_graphics l_widthScale p_widthScale l_originX p_originX](JR/method
        (if (not (JR/instance-of l_graphics 'SwtDisplayGraphics))
            (do
            (JR/jreturn l_graphics)))
        (GDSwtCameraProjection_WidthGraphics/jnew_3 l_graphics l_widthScale l_originX))))
(JR/signature 'GDSwtCameraProjection :jm_scaleWidth_3 "Ljavax/microedition/lcdui/Graphics;FI" 'jm_scaleWidth_3)

    
(defn jm_reflect_4 [this p_graphics p_zoom p_y p_height]
  (let [ l_graphics p_graphics l_zoom p_zoom l_y p_y l_height p_height l_matrix (volatile! nil) l_util (volatile! nil) l_scale (volatile! nil)](JR/method
        (if (not (JR/instance-of l_graphics 'SwtDisplayGraphics))
            (do
            (JR/jreturn)))
        (vreset! l_matrix (Transform/jnew_1 (JR/scall 'Display :jm_getDefault_0)))
        (try (do
            (vreset! l_util (JR/scall 'GDUtil :jm_getInstance_0))
            (vreset! l_scale (JR/f32 l_zoom))
            (JR/invoke @l_matrix :jm_setElements_6 @l_scale 0 0 (- @l_scale) (/ (double (* (JR/f32 (JR/invoke @l_util :jm_SceneWindowWidth_0)) (- 1.0 @l_scale))) 2.0) (JR/add (/ (double (* (JR/f32 (JR/invoke @l_util :jm_SceneWindowHeight_0)) (- 1.0 @l_scale))) 2.0) (* (JR/f32 (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply 2 l_y)) l_height))) @l_scale)))
            (JR/invoke (JR/fget l_graphics :g) :jm_setTransform_1 @l_matrix))
            (finally
            (JR/invoke @l_matrix :jm_dispose_0))))))
(JR/signature 'GDSwtCameraProjection :jm_reflect_4 "Ljavax/microedition/lcdui/Graphics;DII" 'jm_reflect_4)

    
(defn jm_transform_2 [this p_graphics p_zoom]
  (let [ l_graphics p_graphics l_zoom p_zoom l_matrix (volatile! nil) l_util (volatile! nil) l_scale (volatile! nil)](JR/method
        (if (not (JR/instance-of l_graphics 'SwtDisplayGraphics))
            (do
            (JR/jreturn)))
        (vreset! l_matrix (Transform/jnew_1 (JR/scall 'Display :jm_getDefault_0)))
        (try (do
            (vreset! l_util (JR/scall 'GDUtil :jm_getInstance_0))
            (vreset! l_scale (JR/f32 l_zoom))
            (JR/invoke @l_matrix :jm_setElements_6 @l_scale 0 0 @l_scale (/ (double (* (JR/f32 (JR/invoke @l_util :jm_SceneWindowWidth_0)) (- 1.0 @l_scale))) 2.0) (/ (double (* (JR/f32 (JR/invoke @l_util :jm_SceneWindowHeight_0)) (- 1.0 @l_scale))) 2.0))
            (JR/invoke (JR/fget l_graphics :g) :jm_setTransform_1 @l_matrix))
            (finally
            (JR/invoke @l_matrix :jm_dispose_0))))))
(JR/signature 'GDSwtCameraProjection :jm_transform_2 "Ljavax/microedition/lcdui/Graphics;D" 'jm_transform_2)


(ns GDSwtCameraProjection_WidthGraphics)

(JR/register 'GDSwtCameraProjection_WidthGraphics 'SwtDisplayGraphics '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :scale 0.0)
  (JR/fdefault this :origin 0)
  this)

        
(defn jinit_3 [this p_graphics p_scale p_origin]
  (let [ l_graphics p_graphics l_scale p_scale l_origin p_origin]
            (SwtDisplayGraphics/jinit_2 this (JR/fget l_graphics :g) (JR/invoke l_graphics :jm_getImage_0)) (jinitfields this)
            (JR/fset this :scale l_scale)
            (JR/fset this :origin l_origin))
  this)

(defn jnew_3 [p_graphics p_scale p_origin ]
  (let [o (JR/alloc 'GDSwtCameraProjection_WidthGraphics)] (jinit_3 o p_graphics p_scale p_origin) o))

        
(defn jm_drawImage_4 [this p_image p_x p_y p_anchor]
  (let [ l_image p_image l_x p_x l_y p_y l_anchor p_anchor l_sourceWidth (volatile! nil) l_height (volatile! nil) l_width (volatile! nil) l_left (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil)](JR/method
            (vreset! l_sourceWidth (JR/invoke l_image :jm_getWidth_0))
            (vreset! l_height (JR/invoke l_image :jm_getHeight_0))
            (vreset! l_width (java.lang.Math/round (double (* (JR/f32 @l_sourceWidth) (JR/fget this :scale)))))
            (if (<= @l_width 0)
                (do
                (JR/jreturn)))
            (vreset! l_left (JR/add (JR/fget this :origin) (java.lang.Math/round (double (* (JR/f32 (unchecked-int (unchecked-subtract l_x (JR/fget this :origin)))) (JR/fget this :scale))))))
            (vreset! l_dx (if (not (== (bit-and l_anchor (JR/sget 'Graphics "RIGHT")) 0)) @l_width (if (not (== (bit-and l_anchor (JR/sget 'Graphics "HCENTER")) 0)) (JR/idiv @l_width 2) 0)))
            (vreset! l_dy (if (not (== (bit-and l_anchor (JR/sget 'Graphics "BOTTOM")) 0)) @l_height (if (not (== (bit-and l_anchor (JR/sget 'Graphics "VCENTER")) 0)) (JR/idiv @l_height 2) 0)))
            (JR/invoke (JR/fget this :g) :jm_drawImage_9 (JR/invoke l_image :jm_getImage_0) 0 0 @l_sourceWidth @l_height (unchecked-int (unchecked-subtract @l_left @l_dx)) (unchecked-int (unchecked-subtract l_y @l_dy)) @l_width @l_height))))
(JR/signature 'GDSwtCameraProjection_WidthGraphics :jm_drawImage_4 "Ljavax/microedition/lcdui/Image;III" 'jm_drawImage_4)



