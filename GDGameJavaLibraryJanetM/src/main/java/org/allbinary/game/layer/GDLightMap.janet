# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../java/lang/Math :as Math)
(defn- GDCameraProjection/jm_getInstance [& args] (JR/call jfile "./GDCameraProjection" "jm_getInstance" args))
(defn- GDWorldImage/jm_load [& args] (JR/call jfile "./GDWorldImage" "jm_load" args))

# Additive colored lights with a polar depth buffer for polygon shadows. 
# Java class GDLightMap
(var jproto nil)
(var jcell_NONE :jnone)
(var jstatic_NONE nil)
(var jsetstatic_NONE nil)
(var jcell_RAYS :jnone)
(var jstatic_RAYS nil)
(var jsetstatic_RAYS nil)
(var jcell_ANGLE :jnone)
(var jstatic_ANGLE nil)
(var jsetstatic_ANGLE nil)
(var jnew_0 nil)
(var jm_reset nil)
(var jm_initialized nil)
(var jm_begin nil)
(var jm_addLight nil)
(var jm_addObstacle nil)
(var jm_finish nil)
(var jm_paint nil)
(JR/aliasClass (curenv) "GDLightMap/")
(var Light/jproto nil)
(var Light/jnew_6 nil)
(var Light/jm_shadow nil)
(var Obstacle/jproto nil)
(var Obstacle/jnew_4 nil)
(var Obstacle/jm_update nil)

# Java member class Light
(def- jenv_Light (make-env (curenv)))
(each jform '[
# Java class Light
(var jproto nil)
(var jnew_6 nil)
(var jm_shadow nil)

        
(set jnew_6 (fn jnew_6 [_layer _radius _red _green _blue _texture]
    (var this (JR/constructorTable @{:jclass "Light" :jname "org.allbinary.game.layer.Light" :f_layer nil :f_textured false :f_radius 0 :f_tint nil :f_ray nil :f_reach nil :f_dx nil :f_dy nil} jproto))
        
        
        
        
        
        (put this :f_reach (JR/tagArray "D" (array/new-filled (GDLightMap/jstatic_RAYS) 0.0)))
        (put this :f_dx (JR/tagArray "D" (array/new-filled (GDLightMap/jstatic_RAYS) 0.0)))
        (put this :f_dy (JR/tagArray "D" (array/new-filled (GDLightMap/jstatic_RAYS) 0.0)))
            (set (this :f_layer) _layer)
            (set (this :f_textured) (not (= _texture "")))
            (set (this :f_radius) _radius)
            (var _side (JR/i32 (* _radius 2)))
            (set (this :f_tint) (JR/tagArray "I" (array/new-filled (JR/imul _side _side) 0)))
            (set (this :f_ray) (JR/tagArray "S" (array/new-filled (JR/imul _side _side) 0)))
            (var _width 1)
            (var _height 1)
            (var _source @[(JR/i32 (- 1))])
            (if (not (= _texture ""))
                (do
                (var _image (GDWorldImage/jm_load _texture))
                (set _width (JR/invoke _image :jm_getWidth))
                (set _height (JR/invoke _image :jm_getHeight))
                (set _source (JR/tagArray "I" (array/new-filled (JR/imul _width _height) 0)))
                (JR/invoke _image :jm_getRGB _source 0 _width 0 0 _width _height)))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (GDLightMap/jstatic_RAYS))
                    (do
                (set ((this :f_dx) _i) (math/cos (* _i (GDLightMap/jstatic_ANGLE))))
                (set ((this :f_dy) _i) (math/sin (* _i (GDLightMap/jstatic_ANGLE)))))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (do
                (var _y 0)
                (while (< (let [jv _y] jv) _side)
                    (do
                (do
                    (var _x 0)
                    (while (< (let [jv _x] jv) _side)
                        (while true
                    (var _index (JR/i32 (+ (JR/imul _y _side) _x)))
                    (var _distance (JR/math_hypot (JR/i32 (- _x _radius)) (JR/i32 (- _y _radius))))
                    (if (>= _distance _radius)
                        (do
                        (break)))
                    (var _angle (math/atan2 (JR/i32 (- _y _radius)) (JR/i32 (- _x _radius))))
                    (set ((this :f_ray) _index) (JR/i16 (JR/bitAnd (JR/l2i (JR/javaRound (/ _angle (GDLightMap/jstatic_ANGLE)) false)) (JR/i32 (- (GDLightMap/jstatic_RAYS) 1)))))
                    (var _pixel (_source (JR/i32 (+ (JR/imul (JR/idiv (JR/imul _y _height) _side) _width) (JR/idiv (JR/imul _x _width) _side)))))
                    (var _strength (/ (* (* (- 1 (/ _distance _radius)) (JR/urshift _pixel 24)) (JR/bitAnd _pixel 255)) 65025.0))
                    (set ((this :f_tint) _index) (JR/bitOr (JR/bitOr (JR/i32 (blshift (JR/d2i (* _red _strength)) 16)) (JR/i32 (blshift (JR/d2i (* _green _strength)) 8))) (JR/d2i (* _blue _strength)))) (break))
                        (do (set _x (JR/i32 (+ _x 1)))))))
                    (do (set _y (JR/i32 (+ _y 1))))))
    this))
        
(set jm_shadow (fn jm_shadow [this _points]
            (var _x (JR/invoke (this :f_layer) :jm_getXP))
            (var _y (JR/invoke (this :f_layer) :jm_getYP))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (length _points))
                    (do
                (var _j (JR/irem (JR/i32 (+ _i 2)) (length _points)))
                (var _ax (- (_points _i) _x))
                (var _ay (- (_points (JR/i32 (+ _i 1))) _y))
                (var _ex (- (_points _j) (_points _i)))
                (var _ey (- (_points (JR/i32 (+ _j 1))) (_points (JR/i32 (+ _i 1)))))
                (var _cross (- (* _ax _ey) (* _ay _ex)))
                (do
                    (var _rayIndex 0)
                    (while (< (let [jv _rayIndex] jv) (GDLightMap/jstatic_RAYS))
                        (while true
                    (var _determinant (- (* ((this :f_dx) _rayIndex) _ey) (* ((this :f_dy) _rayIndex) _ex)))
                    (if (< (math/abs _determinant) 0.000001)
                        (do
                        (break)))
                    (var _distance (/ _cross _determinant))
                    (if (or (< _distance 0) (>= (* _distance _distance) ((this :f_reach) _rayIndex)))
                        (do
                        (break)))
                    (var _position (/ (- (* _ax ((this :f_dy) _rayIndex)) (* _ay ((this :f_dx) _rayIndex))) _determinant))
                    (if (and (>= _position 0) (<= _position 1))
                        (do
                        (set ((this :f_reach) _rayIndex) (* _distance _distance)))) (break))
                        (do (set _rayIndex (JR/i32 (+ _rayIndex 1)))))))
                    (do (set _i (JR/i32 (+ _i 2))))))))

(set jproto @{:java-type "Light" :java-interfaces [] :jm_shadow jm_shadow :jm_shadow_1 jm_shadow})

] (eval jform jenv_Light))
(JR/mergeClass (curenv) jenv_Light "Light/")

# Java member class Obstacle
(def- jenv_Obstacle (make-env (curenv)))
(each jform '[
# Java class Obstacle
(var jproto nil)
(var jnew_4 nil)
(var jm_update nil)

        
(set jnew_4 (fn jnew_4 [_layer _width _height _vertices]
    (var this (JR/constructorTable @{:jclass "Obstacle" :jname "org.allbinary.game.layer.Obstacle" :f_layer nil :f_vertices nil :f_world nil :f_width 0.0 :f_height 0.0} jproto))
        
        
        
        
        
            (set (this :f_layer) _layer)
            (set (this :f_width) _width)
            (set (this :f_height) _height)
            (set (this :f_vertices) _vertices)
            (set (this :f_world) (JR/tagArray "D" (array/new-filled (length _vertices) 0.0)))
    this))
        
(set jm_update (fn jm_update [this]
            (var _angle (* (JR/invoke ((this :f_layer) :f_gdObject) :jm_Angle) (/ math/pi 180)))
            (var _cos (math/cos _angle))
            (var _sin (math/sin _angle))
            (var _w (((this :f_layer) :f_gdObject) :f_width))
            (var _h (((this :f_layer) :f_gdObject) :f_height))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (length (this :f_vertices)))
                    (do
                (var _x (JR/i32 (* (- (/ ((this :f_vertices) _i) (this :f_width)) 0.5) _w)))
                (var _y (JR/i32 (* (- (/ ((this :f_vertices) (JR/i32 (+ _i 1))) (this :f_height)) 0.5) _h)))
                (set ((this :f_world) _i) (- (+ (+ (JR/invoke (this :f_layer) :jm_getXP) (* _w 0.5)) (* _cos _x)) (* _sin _y)))
                (set ((this :f_world) (JR/i32 (+ _i 1))) (+ (+ (+ (JR/invoke (this :f_layer) :jm_getYP) (* _h 0.5)) (* _sin _x)) (* _cos _y))))
                    (do (set _i (JR/i32 (+ _i 2))))))))

(set jproto @{:java-type "Obstacle" :java-interfaces [] :jm_update jm_update :jm_update_0 jm_update})

] (eval jform jenv_Obstacle))
(JR/mergeClass (curenv) jenv_Obstacle "Obstacle/")

(set jstatic_NONE (fn jstatic_NONE []
  (when (= jcell_NONE :jnone) (set jcell_NONE (jnew_0)))
  jcell_NONE))
(set jsetstatic_NONE (fn jsetstatic_NONE [value] (set jcell_NONE value)))

(set jstatic_RAYS (fn jstatic_RAYS []
  (when (= jcell_RAYS :jnone) (set jcell_RAYS 1024))
  jcell_RAYS))
(set jsetstatic_RAYS (fn jsetstatic_RAYS [value] (set jcell_RAYS value)))

(set jstatic_ANGLE (fn jstatic_ANGLE []
  (when (= jcell_ANGLE :jnone) (set jcell_ANGLE (/ (* 2 (Math/jstatic_PI)) (jstatic_RAYS))))
  jcell_ANGLE))
(set jsetstatic_ANGLE (fn jsetstatic_ANGLE [value] (set jcell_ANGLE value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDLightMap" :jname "org.allbinary.game.layer.GDLightMap" :f_lights nil :f_obstacles nil :f_pixels nil :f_colors nil :f_width 0 :f_height 0 :f_ambient 0 :f_ready false} jproto))
    (put this :f_lights (ArrayList/jnew_0))
    (put this :f_obstacles (ArrayList/jnew_0))
    (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_colors (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    
    
    this))

    
(set jm_reset (fn jm_reset [this]
        (set (this :f_ready) false)
        (JR/invoke (this :f_lights) :jm_clear)
        (JR/invoke (this :f_obstacles) :jm_clear)
        (set (this :f_width) 0)))
    
(set jm_initialized (fn jm_initialized [this]
        (> (this :f_width) 0)))
    
(set jm_begin (fn jm_begin [this _width _height _red _green _blue]
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_ambient) (JR/bitOr (JR/bitOr (JR/i32 (blshift _red 16)) (JR/i32 (blshift _green 8))) _blue))
        (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (JR/imul _width _height) 0)))
        (set (this :f_colors) (JR/tagArray "I" (array/new-filled (JR/imul _width _height) 0)))))
    
(set jm_addLight (fn jm_addLight [this _layers _radius _red _green _blue _texture]
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _layers :jm_size))
                (do
            (var _layer (JR/invoke _layers :jm_get _i))
            (if (JR/invoke (this :f_lights) :jm_isEmpty)
                (do
                (set (_layer :f_lightMap) this)))
            (JR/invoke (this :f_lights) :jm_add (Light/jnew_6 _layer _radius _red _green _blue _texture)))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_addObstacle (fn jm_addObstacle [this _layers _width _height _points]
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _layers :jm_size))
                (do
            (JR/invoke (this :f_obstacles) :jm_add (Obstacle/jnew_4 (JR/invoke _layers :jm_get _i) _width _height _points)))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_finish (fn jm_finish [this]
        (set (this :f_ready) true)))
    
(set jm_paint (fn jm_paint [this _graphics]
    (label jreturn
        (if (or (or (not (this :f_ready)) (= (this :f_width) 0)) (not (JR/invoke (GDCameraProjection/jm_getInstance) :jm_readFrame _graphics (this :f_pixels) (this :f_width) (this :f_height))))
            (do
            (return jreturn)))
        (Arrays/jm_fill (this :f_colors) (this :f_ambient))
        (do (def jeach (JR/iterableValues (this :f_obstacles))) (var jindex 0)
            (while (< jindex (length jeach)) (var _obstacle (jeach jindex)) (++ jindex)
                (do
            (JR/invoke _obstacle :jm_update))))
        (do (def jeach (JR/iterableValues (this :f_lights))) (var jindex 0)
            (while (< jindex (length jeach)) (var _light (jeach jindex)) (++ jindex)
                (while true
            (if (or (not (JR/invoke (_light :f_layer) :jm_isVisible)) (not ((_light :f_layer) :f_sceneLayerVisible)))
                (do
                (break)))
            (var _radius (_light :f_radius))
            (Arrays/jm_fill (_light :f_reach) (JR/imul _radius _radius))
            (do (def jeach (JR/iterableValues (this :f_obstacles))) (var jindex 0)
                (while (< jindex (length jeach)) (var _obstacle (jeach jindex)) (++ jindex)
                    (do
                (if (and (JR/invoke (_obstacle :f_layer) :jm_isVisible) ((_obstacle :f_layer) :f_sceneLayerVisible))
                    (do
                    (JR/invoke _light :jm_shadow (_obstacle :f_world)))))))
            (var _cx (JR/invoke (_light :f_layer) :jm_getXP))
            (var _cy (JR/invoke (_light :f_layer) :jm_getYP))
            (var _angle (if (_light :f_textured) (JR/invoke ((_light :f_layer) :f_gdObject) :jm_Angle) 0))
            (var _cos (math/cos (* _angle (/ math/pi 180))))
            (var _sin (math/sin (* _angle (/ math/pi 180))))
            (var _right (min (JR/i32 (+ _cx _radius)) (this :f_width)))
            (var _bottom (min (JR/i32 (+ _cy _radius)) (this :f_height)))
            (var _left (max 0 (JR/i32 (- _cx _radius))))
            (do
                (var _y (max 0 (JR/i32 (- _cy _radius))))
                (while (< (let [jv _y] jv) _bottom)
                    (do
                (var _dy (JR/i32 (- _y _cy)))
                (var _index (JR/add (JR/i32 (* _y (this :f_width))) _left true))
                (var _sample (JR/i32 (+ (JR/i32 (- (JR/i32 (+ (JR/i32 (* (JR/imul (JR/i32 (+ _dy _radius)) _radius) 2)) _left)) _cx)) _radius)))
                (do
                    (var _x _left)
                    (while (< (let [jv _x] jv) _right)
                        (while true
                    (var _dx (JR/i32 (- _x _cx)))
                    (var _rgb 0)
                    (if (= _angle 0)
                        (do
                        (set _rgb ((_light :f_tint) _sample)))
                        (do
                        (var _u (JR/i32 (+ _radius (JR/l2i (JR/javaRound (+ (* _dx _cos) (* _dy _sin)) false)))))
                        (var _v (JR/i32 (+ _radius (JR/l2i (JR/javaRound (- (* _dy _cos) (* _dx _sin)) false)))))
                        (if (or (or (or (< _u 0) (< _v 0)) (>= _u (JR/i32 (* _radius 2)))) (>= _v (JR/i32 (* _radius 2))))
                            (do
                            (break)))
                        (set _rgb ((_light :f_tint) (JR/i32 (+ (JR/i32 (* (JR/imul _v _radius) 2)) _u))))))
                    (if (or (= _rgb 0) (> (JR/i32 (+ (JR/imul _dx _dx) (JR/imul _dy _dy))) ((_light :f_reach) ((_light :f_ray) _sample))))
                        (do
                        (break)))
                    (var _old ((this :f_colors) _index))
                    (set ((this :f_colors) _index) (JR/bitOr (JR/bitOr (JR/i32 (blshift (min 255 (JR/i32 (+ (brshift _old 16) (brshift _rgb 16)))) 16)) (JR/i32 (blshift (min 255 (JR/i32 (+ (JR/bitAnd (brshift _old 8) 255) (JR/bitAnd (brshift _rgb 8) 255)))) 8))) (min 255 (JR/i32 (+ (JR/bitAnd _old 255) (JR/bitAnd _rgb 255)))))) (break))
                        (do (set _x (JR/i32 (+ _x 1))) (set _index (JR/i32 (+ _index 1))) (set _sample (JR/i32 (+ _sample 1)))))))
                    (do (set _y (JR/i32 (+ _y 1)))))) (break))))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) (length (this :f_pixels)))
                (do
            (var _pixel ((this :f_pixels) _index))
            (var _color ((this :f_colors) _index))
            (set ((this :f_pixels) _index) (JR/bitOr (JR/bitOr (JR/bitOr (JR/i32 0xff000000) (JR/i32 (blshift (JR/idiv (JR/imul (JR/bitAnd (brshift _pixel 16) 255) (brshift _color 16)) 255) 16))) (JR/i32 (blshift (JR/idiv (JR/imul (JR/bitAnd (brshift _pixel 8) 255) (JR/bitAnd (brshift _color 8) 255)) 255) 8))) (JR/idiv (JR/imul (JR/bitAnd _pixel 255) (JR/bitAnd _color 255)) 255))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _graphics :jm_drawRGB (this :f_pixels) 0 (this :f_width) 0 0 (this :f_width) (this :f_height) false))))

(set jproto @{:java-type "GDLightMap" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_initialized jm_initialized :jm_initialized_0 jm_initialized :jm_begin jm_begin :jm_begin_5 jm_begin :jm_addLight jm_addLight :types_jm_addLight_6 ["Any" "BasicArrayList" "INT" "INT" "INT" "INT" "String" ]  :jm_addLight_6 jm_addLight :jm_addObstacle jm_addObstacle :types_jm_addObstacle_4 ["Any" "BasicArrayList" "DOUBLE" "DOUBLE" "[D" ]  :jm_addObstacle_4 jm_addObstacle :jm_finish jm_finish :jm_finish_0 jm_finish :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint})


