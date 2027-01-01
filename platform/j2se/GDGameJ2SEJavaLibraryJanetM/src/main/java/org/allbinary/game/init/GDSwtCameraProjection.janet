# Generated Code Do Not Modify
# package org.allbinary.game.init

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Graphics/jstatic_RIGHT [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_RIGHT" args))
(defn- Graphics/jstatic_HCENTER [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_HCENTER" args))
(defn- Graphics/jstatic_BOTTOM [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_BOTTOM" args))
(defn- Graphics/jstatic_VCENTER [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_VCENTER" args))
(import ../../../../org/allbinary/game/layer/GDCameraProjection :as GDCameraProjection)
(defn- GDUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- Transform/jnew_1 [& args] (JR/call jfile "../../../../org/eclipse/swt/graphics/Transform" "jnew_1" args))
(defn- Display/jm_getDefault [& args] (JR/call jfile "../../../../org/eclipse/swt/widgets/Display" "jm_getDefault" args))
(import ../../../../org/microemu/device/swt/SwtDisplayGraphics :as SwtDisplayGraphics)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)

# Java class GDSwtCameraProjection
(var jproto nil)
(var jnew_0 nil)
(var jm_readFrame nil)
(var jm_viewport nil)
(var jm_supportsSliderRotation nil)
(var jm_rotateSlider nil)
(var jm_supportsWidthScale nil)
(var jm_scaleWidth nil)
(var jm_reflect nil)
(var jm_transform nil)
(JR/aliasClass (curenv) "GDSwtCameraProjection/")
(var WidthGraphics/jproto nil)
(var WidthGraphics/jnew_3 nil)
(var WidthGraphics/jm_drawImage nil)

# Java member class WidthGraphics
(def- jenv_WidthGraphics (make-env (curenv)))
(each jform '[
# Java class WidthGraphics
(var jproto nil)
(var jnew_3 nil)
(var jm_drawImage nil)

        
(set jnew_3 (fn jnew_3 [_graphics _scale _origin]
    (var this (JR/constructorTable @{:jclass "WidthGraphics" :jname "org.allbinary.game.init.WidthGraphics" :f_scale 0.0 :f_origin 0} jproto))
            (JR/initReceiver this SwtDisplayGraphics/jproto SwtDisplayGraphics/jnew_2 (_graphics :f_g) (JR/invoke _graphics :jm_getImage))
        
        
            (set (this :f_scale) _scale)
            (set (this :f_origin) _origin)
    this))
        
(set jm_drawImage (fn jm_drawImage [this _image _x _y _anchor]
            (var _sourceWidth (JR/invoke _image :jm_getWidth))
            (var _height (JR/invoke _image :jm_getHeight))
            (var _width (JR/javaRound (* _sourceWidth (this :f_scale)) true))
            (if (<= _width 0)
                (do
                (break)))
            (var _left (JR/i32 (+ (this :f_origin) (JR/javaRound (* (JR/i32 (- _x (this :f_origin))) (this :f_scale)) true))))
            (var _dx (if (not= (JR/bitAnd _anchor (Graphics/jstatic_RIGHT)) 0) _width (if (not= (JR/bitAnd _anchor (Graphics/jstatic_HCENTER)) 0) (JR/idiv _width 2) 0)))
            (var _dy (if (not= (JR/bitAnd _anchor (Graphics/jstatic_BOTTOM)) 0) _height (if (not= (JR/bitAnd _anchor (Graphics/jstatic_VCENTER)) 0) (JR/idiv _height 2) 0)))
            (JR/invoke (this :f_g) :jm_drawImage (JR/invoke _image :jm_getImage) 0 0 _sourceWidth _height (JR/i32 (- _left _dx)) (JR/i32 (- _y _dy)) _width _height)))

(set jproto (table/setproto @{:java-type "WidthGraphics" :java-interfaces [] :jm_drawImage jm_drawImage :types_jm_drawImage_4 ["Any" "Image" "INT" "INT" "INT" ]  :jm_drawImage_4 jm_drawImage} SwtDisplayGraphics/jproto))

] (eval jform jenv_WidthGraphics))
(JR/mergeClass (curenv) jenv_WidthGraphics "WidthGraphics/")

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSwtCameraProjection" :jname "org.allbinary.game.init.GDSwtCameraProjection"} jproto))
    (JR/initReceiver this GDCameraProjection/jproto GDCameraProjection/jnew_0)
    this))

    
(set jm_readFrame (fn jm_readFrame [this _graphics _pixels _width _height]
    (label jreturn
        (if (not (JR/instanceOf _graphics "SwtDisplayGraphics"))
            (do
            (return jreturn false)))
        (var _display _graphics)
        (if (not (JR/instanceOf (JR/invoke _display :jm_getImage) "SwtMutableImage"))
            (do
            (return jreturn false)))
        (var _image (JR/invoke _display :jm_getImage))
        (if (or (< (JR/invoke _image :jm_getWidth) _width) (< (JR/invoke _image :jm_getHeight) _height))
            (do
            (return jreturn false)))
        (var _data (JR/invoke (JR/invoke _image :jm_getImage) :jm_getImageData))
        (if (not ((_data :f_palette) :f_isDirect))
            (do
            (return jreturn false)))
        (do
            (var _y 0)
            (while (< (let [jv _y] jv) _height)
                (do
            (JR/invoke _data :jm_getPixels 0 _y _width _pixels (JR/imul _y _width)))
                (do (set _y (JR/i32 (+ _y 1))))))
        (var _red ((_data :f_palette) :f_redMask))
        (var _green ((_data :f_palette) :f_greenMask))
        (var _blue ((_data :f_palette) :f_blueMask))
        (if (or (or (not= _red 0xff0000) (not= _green 0xff00)) (not= _blue 0xff))
            (do
            (var _r (Integer/jm_numberOfTrailingZeros _red))
            (var _g (Integer/jm_numberOfTrailingZeros _green))
            (var _b (Integer/jm_numberOfTrailingZeros _blue))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (JR/imul _width _height))
                    (do
                (var _pixel (_pixels _i))
                (set (_pixels _i) (JR/bitOr (JR/bitOr (JR/i32 (blshift (JR/urshift (JR/bitAnd _pixel _red) _r) 16)) (JR/i32 (blshift (JR/urshift (JR/bitAnd _pixel _green) _g) 8))) (JR/urshift (JR/bitAnd _pixel _blue) _b))))
                    (do (set _i (JR/i32 (+ _i 1))))))))
        (return jreturn true))))
    
(set jm_viewport (fn jm_viewport [this _graphics _x _y _scaleX _scaleY]
    (label jreturn
        (if (not (JR/instanceOf _graphics "SwtDisplayGraphics"))
            (do
            (return jreturn false)))
        (var _transform (Transform/jnew_1 (Display/jm_getDefault)))
        (defer (do
            (JR/invoke _transform :jm_dispose))
            (try
            (do
            (JR/invoke _transform :jm_setElements _scaleX 0 0 _scaleY _x _y)
            (JR/invoke (_graphics :f_g) :jm_setTransform _transform))
            ([jerror jfiber] (propagate jerror jfiber))))
        (return jreturn true))))
    
(set jm_supportsSliderRotation (fn jm_supportsSliderRotation [this]
        true))
    
(set jm_rotateSlider (fn jm_rotateSlider [this _graphics _zoom _angle _centerX _centerY]
    (label jreturn
        (if (not (JR/instanceOf _graphics "SwtDisplayGraphics"))
            (do
            (return jreturn)))
        (var _matrix (Transform/jnew_1 (Display/jm_getDefault)))
        (defer (do
            (JR/invoke _matrix :jm_dispose))
            (try
            (do
            (var _swt _graphics)
            (var _util (GDUtil/jm_getInstance))
            (var _scale (JR/f32 _zoom))
            (JR/invoke _matrix :jm_setElements _scale 0 0 _scale (/ (* (JR/invoke _util :jm_SceneWindowWidth) (- 1 _scale)) 2) (/ (* (JR/invoke _util :jm_SceneWindowHeight) (- 1 _scale)) 2))
            (JR/invoke _matrix :jm_translate _centerX _centerY)
            (JR/invoke _matrix :jm_rotate _angle)
            (JR/invoke _matrix :jm_translate (JR/i32 (- _centerX)) (JR/i32 (- _centerY)))
            (JR/invoke (_swt :f_g) :jm_setTransform _matrix))
            ([jerror jfiber] (propagate jerror jfiber)))))))
    
(set jm_supportsWidthScale (fn jm_supportsWidthScale [this]
        true))
    
(set jm_scaleWidth (fn jm_scaleWidth [this _graphics _widthScale _originX]
        (if (not (JR/instanceOf _graphics "SwtDisplayGraphics"))
            (do
            (break _graphics)))
        (break (WidthGraphics/jnew_3 _graphics _widthScale _originX))))
    
(set jm_reflect (fn jm_reflect [this _graphics _zoom _y _height]
    (label jreturn
        (if (not (JR/instanceOf _graphics "SwtDisplayGraphics"))
            (do
            (return jreturn)))
        (var _matrix (Transform/jnew_1 (Display/jm_getDefault)))
        (defer (do
            (JR/invoke _matrix :jm_dispose))
            (try
            (do
            (var _util (GDUtil/jm_getInstance))
            (var _scale (JR/f32 _zoom))
            (JR/invoke _matrix :jm_setElements _scale 0 0 (- _scale) (/ (* (JR/invoke _util :jm_SceneWindowWidth) (- 1 _scale)) 2) (+ (/ (* (JR/invoke _util :jm_SceneWindowHeight) (- 1 _scale)) 2) (* (JR/i32 (+ (JR/i32 (* 2 _y)) _height)) _scale)))
            (JR/invoke (_graphics :f_g) :jm_setTransform _matrix))
            ([jerror jfiber] (propagate jerror jfiber)))))))
    
(set jm_transform (fn jm_transform [this _graphics _zoom]
    (label jreturn
        (if (not (JR/instanceOf _graphics "SwtDisplayGraphics"))
            (do
            (return jreturn)))
        (var _matrix (Transform/jnew_1 (Display/jm_getDefault)))
        (defer (do
            (JR/invoke _matrix :jm_dispose))
            (try
            (do
            (var _util (GDUtil/jm_getInstance))
            (var _scale (JR/f32 _zoom))
            (JR/invoke _matrix :jm_setElements _scale 0 0 _scale (/ (* (JR/invoke _util :jm_SceneWindowWidth) (- 1 _scale)) 2) (/ (* (JR/invoke _util :jm_SceneWindowHeight) (- 1 _scale)) 2))
            (JR/invoke (_graphics :f_g) :jm_setTransform _matrix))
            ([jerror jfiber] (propagate jerror jfiber)))))))

(set jproto (table/setproto @{:java-type "GDSwtCameraProjection" :java-interfaces [] :jm_readFrame jm_readFrame :types_jm_readFrame_4 ["Any" "Graphics" "[I" "INT" "INT" ]  :jm_readFrame_4 jm_readFrame :jm_viewport jm_viewport :types_jm_viewport_5 ["Any" "Graphics" "INT" "INT" "FLOAT" "FLOAT" ]  :jm_viewport_5 jm_viewport :jm_supportsSliderRotation jm_supportsSliderRotation :jm_supportsSliderRotation_0 jm_supportsSliderRotation :jm_rotateSlider jm_rotateSlider :types_jm_rotateSlider_5 ["Any" "Graphics" "DOUBLE" "INT" "INT" "INT" ]  :jm_rotateSlider_5 jm_rotateSlider :jm_supportsWidthScale jm_supportsWidthScale :jm_supportsWidthScale_0 jm_supportsWidthScale :jm_scaleWidth jm_scaleWidth :types_jm_scaleWidth_3 ["Any" "Graphics" "FLOAT" "INT" ]  :jm_scaleWidth_3 jm_scaleWidth :jm_reflect jm_reflect :types_jm_reflect_4 ["Any" "Graphics" "DOUBLE" "INT" "INT" ]  :jm_reflect_4 jm_reflect :jm_transform jm_transform :types_jm_transform_2 ["Any" "Graphics" "DOUBLE" ]  :jm_transform_2 jm_transform} GDCameraProjection/jproto))


