#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/Arrays.rkt")
(lazy-require ["./GDCameraProjection.rkt" (GDCameraProjection.jm_getInstance_0)])
(lazy-require ["./GDWorldImage.rkt" (GDWorldImage.jm_load_1)])
(provide (all-defined-out))

; Additive colored lights with a polar depth buffer for polygon shadows. 
(define GDLightMap%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDLightMap")
    (field [f_lights JR.null])
    (field [f_obstacles JR.null])
    (field [f_pixels JR.null])
    (field [f_colors JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_ambient 0])
    (field [f_ready #f])
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ready this #f)
        (JR.send (JR.get-field f_lights this) jm_clear_0)
        (JR.send (JR.get-field f_obstacles this) jm_clear_0)
        (JR.set-field! f_width this 0))))
    (define/public (jm_initialized_0)
    (let ()
      (let/ec jreturn
        (jreturn (> (JR.get-field f_width this) 0)))))
    (define/public (jm_begin_5 _width _height _red _green _blue)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_ambient this (bitwise-ior (bitwise-ior (JR.i32 (arithmetic-shift _red (bitwise-and 16 31))) (JR.i32 (arithmetic-shift _green (bitwise-and 8 31)))) _blue))
        (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))
        (JR.set-field! f_colors this (JR.newTypedArray #\I 0 (JR.i32 (* _width _height)))))))
    (define/public (jm_addLight_6 _layers _radius _red _green _blue _texture)
    (let ([_layer JR.null][_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (when (JR.send (JR.get-field f_lights this) jm_isEmpty_0)
                (begin
                (JR.set-field! f_lightMap _layer this)))
            (JR.send (JR.get-field f_lights this) jm_add_1 (GDLightMap_Light.jnew_6 _layer _radius _red _green _blue _texture)))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_addObstacle_4 _layers _width _height _points)
    (let ([_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (JR.send (JR.get-field f_obstacles this) jm_add_1 (GDLightMap_Obstacle.jnew_4 (JR.send _layers jm_get_1 _i) _width _height _points)))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_finish_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ready this #t))))
    (define/public (jm_paint_1 _graphics)
    (let ([_obstacle JR.null][_radius JR.null][_cx JR.null][_cy JR.null][_angle JR.null][_cos JR.null][_sin JR.null][_right JR.null][_bottom JR.null][_left JR.null][_dy JR.null][_index JR.null][_sample JR.null][_dx JR.null][_rgb JR.null][_u JR.null][_v JR.null][_old JR.null][_x JR.null][_y JR.null][_light JR.null][_pixel JR.null][_color JR.null])
      (let/ec jreturn
        (when (or (or (not (JR.get-field f_ready this)) (eq? (JR.get-field f_width this) 0)) (not (JR.send (GDCameraProjection.jm_getInstance_0) jm_readFrame_4 _graphics (JR.get-field f_pixels this) (JR.get-field f_width this) (JR.get-field f_height this))))
            (begin
            (jreturn (void))))
        (Arrays.jm_fill_2 (JR.get-field f_colors this) (JR.get-field f_ambient this))
        (let/ec jbreak (JR.forEach (JR.get-field f_obstacles this) (lambda (_obstacle)
                (let/ec jcontinue
            (JR.send _obstacle jm_update_0)))))
        (let/ec jbreak (JR.forEach (JR.get-field f_lights this) (lambda (_light)
                (let/ec jcontinue
            (when (or (not (JR.send (JR.get-field f_layer _light) jm_isVisible_0)) (not (JR.get-field f_sceneLayerVisible (JR.get-field f_layer _light))))
                (begin
                (jcontinue (void))))
            (set! _radius (JR.get-field f_radius _light))
            (Arrays.jm_fill_2 (JR.get-field f_reach _light) (JR.i32 (* _radius _radius)))
            (let/ec jbreak (JR.forEach (JR.get-field f_obstacles this) (lambda (_obstacle)
                    (let/ec jcontinue
                (when (and (JR.send (JR.get-field f_layer _obstacle) jm_isVisible_0) (JR.get-field f_sceneLayerVisible (JR.get-field f_layer _obstacle)))
                    (begin
                    (JR.send _light jm_shadow_1 (JR.get-field f_world _obstacle))))))))
            (set! _cx (JR.send (JR.get-field f_layer _light) jm_getXP_0))
            (set! _cy (JR.send (JR.get-field f_layer _light) jm_getYP_0))
            (set! _angle (if (JR.get-field f_textured _light) (JR.send (JR.get-field f_gdObject (JR.get-field f_layer _light)) jm_Angle_0) 0))
            (set! _cos (cos (toRadians _angle)))
            (set! _sin (sin (toRadians _angle)))
            (set! _right (min (JR.i32 (+ _cx _radius)) (JR.get-field f_width this)))
            (set! _bottom (min (JR.i32 (+ _cy _radius)) (JR.get-field f_height this)))
            (set! _left (max 0 (JR.i32 (- _cx _radius))))
            (begin
                (set! _y (max 0 (JR.i32 (- _cy _radius))))
                (let/ec jbreak (let jloop () (when (< _y _bottom)
                    (let/ec jcontinue
                (set! _dy (JR.i32 (- _y _cy)))
                (set! _index (JR.i32 (+ (JR.i32 (* _y (JR.get-field f_width this))) _left)))
                (set! _sample (JR.i32 (+ (JR.i32 (- (JR.i32 (+ (JR.i32 (* (JR.i32 (* (JR.i32 (+ _dy _radius)) _radius)) 2)) _left)) _cx)) _radius)))
                (begin
                    (set! _x _left)
                    (let/ec jbreak (let jloop () (when (< _x _right)
                        (let/ec jcontinue
                    (set! _dx (JR.i32 (- _x _cx)))
                    (set! _rgb 0)
                    (if (= _angle 0)
                        (begin
                        (set! _rgb (vector-ref (JR.get-field f_tint _light) _sample)))
                        (begin
                        (set! _u (JR.i32 (+ _radius (JR.castIntegral 'INT (JR.round JR.d2l (+ (* (JR.toDouble _dx) _cos) (* (JR.toDouble _dy) _sin)))))))
                        (set! _v (JR.i32 (+ _radius (JR.castIntegral 'INT (JR.round JR.d2l (- (* (JR.toDouble _dy) _cos) (* (JR.toDouble _dx) _sin)))))))
                        (when (or (or (or (< _u 0) (< _v 0)) (>= _u (JR.i32 (* _radius 2)))) (>= _v (JR.i32 (* _radius 2))))
                            (begin
                            (jcontinue (void))))
                        (set! _rgb (vector-ref (JR.get-field f_tint _light) (JR.i32 (+ (JR.i32 (* (JR.i32 (* _v _radius)) 2)) _u))))))
                    (when (or (= _rgb 0) (> (JR.i32 (+ (JR.i32 (* _dx _dx)) (JR.i32 (* _dy _dy)))) (vector-ref (JR.get-field f_reach _light) (vector-ref (JR.get-field f_ray _light) _sample))))
                        (begin
                        (jcontinue (void))))
                    (set! _old (vector-ref (JR.get-field f_colors this) _index))
                    (vector-set! (JR.get-field f_colors this) _index (JR.bitor (JR.bitor (JR.i32 (arithmetic-shift (min 255 (JR.i32 (+ (arithmetic-shift _old (- (bitwise-and 16 31))) (arithmetic-shift _rgb (- (bitwise-and 16 31)))))) (bitwise-and 16 31))) (JR.i32 (arithmetic-shift (min 255 (JR.i32 (+ (bitwise-and (arithmetic-shift _old (- (bitwise-and 8 31))) 255) (bitwise-and (arithmetic-shift _rgb (- (bitwise-and 8 31))) 255)))) (bitwise-and 8 31)))) (min 255 (JR.i32 (+ (bitwise-and _old 255) (bitwise-and _rgb 255)))))))
                        (set! _x (JR.i32 (+ _x 1)))
                        (set! _index (JR.i32 (+ _index 1)))
                        (set! _sample (JR.i32 (+ _sample 1))) (jloop))))))
                    (set! _y (JR.i32 (+ _y 1))) (jloop)))))))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.get-field f_pixels this)))
                (let/ec jcontinue
            (set! _pixel (vector-ref (JR.get-field f_pixels this) _index))
            (set! _color (vector-ref (JR.get-field f_colors this) _index))
            (vector-set! (JR.get-field f_pixels this) _index (bitwise-ior (bitwise-ior (bitwise-ior (JR.i32 #xff000000) (JR.i32 (arithmetic-shift (JR.idiv (JR.i32 (* (bitwise-and (arithmetic-shift _pixel (- (bitwise-and 16 31))) 255) (arithmetic-shift _color (- (bitwise-and 16 31))))) 255) (bitwise-and 16 31)))) (JR.i32 (arithmetic-shift (JR.idiv (JR.i32 (* (bitwise-and (arithmetic-shift _pixel (- (bitwise-and 8 31))) 255) (bitwise-and (arithmetic-shift _color (- (bitwise-and 8 31))) 255))) 255) (bitwise-and 8 31)))) (JR.idiv (JR.i32 (* (bitwise-and _pixel 255) (bitwise-and _color 255))) 255))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) 0 (JR.get-field f_width this) 0 0 (JR.get-field f_width this) (JR.get-field f_height this) #f))))))
(define (GDLightMap.jclassValue) GDLightMap%)
(JR.registerType "GDLightMap" GDLightMap%)

(define GDLightMap.jcell_NONE 'jnone)
(define (GDLightMap.jstatic_NONE)
  (when (eq? GDLightMap.jcell_NONE 'jnone) (set! GDLightMap.jcell_NONE (GDLightMap.jnew_0)))
  GDLightMap.jcell_NONE)
(define (GDLightMap.jsetstatic_NONE value) (set! GDLightMap.jcell_NONE value))

(define GDLightMap.jcell_RAYS 'jnone)
(define (GDLightMap.jstatic_RAYS)
  (when (eq? GDLightMap.jcell_RAYS 'jnone) (set! GDLightMap.jcell_RAYS 1024))
  GDLightMap.jcell_RAYS)
(define (GDLightMap.jsetstatic_RAYS value) (set! GDLightMap.jcell_RAYS value))

(define GDLightMap.jcell_ANGLE 'jnone)
(define (GDLightMap.jstatic_ANGLE)
  (when (eq? GDLightMap.jcell_ANGLE 'jnone) (set! GDLightMap.jcell_ANGLE (JR.fdiv (* 2.0 (Math.jstatic_PI)) (JR.toDouble (GDLightMap.jstatic_RAYS)))))
  GDLightMap.jcell_ANGLE)
(define (GDLightMap.jsetstatic_ANGLE value) (set! GDLightMap.jcell_ANGLE value))

(define (GDLightMap.jinit_0 this)
    (set-field! f_lights this (ArrayList.jnew_0))
    (set-field! f_obstacles this (ArrayList.jnew_0))
    (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
    (set-field! f_colors this (JR.newTypedArray #\I 0 0))
    
    
    
    
  (void))
(define (GDLightMap.jnew_0)
  (define this (new GDLightMap% [jclass "GDLightMap"]))
  (GDLightMap.jinit_0 this)
  this)

(define GDLightMap_Light%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDLightMap_Light")
    (field [f_layer JR.null])
    (field [f_textured #f])
    (field [f_radius 0])
    (field [f_tint JR.null])
    (field [f_ray JR.null])
    (field [f_reach JR.null])
    (field [f_dx JR.null])
    (field [f_dy JR.null])
    (define/public (jm_shadow_1 _points)
    (let ([_x JR.null][_y JR.null][_j JR.null][_ax JR.null][_ay JR.null][_ex JR.null][_ey JR.null][_cross JR.null][_determinant JR.null][_distance JR.null][_position JR.null][_rayIndex JR.null][_i JR.null])
      (let/ec jreturn
            (set! _x (JR.send (JR.get-field f_layer this) jm_getXP_0))
            (set! _y (JR.send (JR.get-field f_layer this) jm_getYP_0))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.length _points))
                    (let/ec jcontinue
                (set! _j (JR.irem (JR.i32 (+ _i 2)) (JR.length _points)))
                (set! _ax (- (vector-ref _points _i) (JR.toDouble _x)))
                (set! _ay (- (vector-ref _points (JR.i32 (+ _i 1))) (JR.toDouble _y)))
                (set! _ex (- (vector-ref _points _j) (vector-ref _points _i)))
                (set! _ey (- (vector-ref _points (JR.i32 (+ _j 1))) (vector-ref _points (JR.i32 (+ _i 1)))))
                (set! _cross (- (* _ax _ey) (* _ay _ex)))
                (begin
                    (set! _rayIndex 0)
                    (let/ec jbreak (let jloop () (when (< _rayIndex (GDLightMap.jstatic_RAYS))
                        (let/ec jcontinue
                    (set! _determinant (- (* (vector-ref (JR.get-field f_dx this) _rayIndex) _ey) (* (vector-ref (JR.get-field f_dy this) _rayIndex) _ex)))
                    (when (< (abs _determinant) 0.000001)
                        (begin
                        (jcontinue (void))))
                    (set! _distance (JR.fdiv _cross _determinant))
                    (when (or (< _distance 0.0) (>= (* _distance _distance) (vector-ref (JR.get-field f_reach this) _rayIndex)))
                        (begin
                        (jcontinue (void))))
                    (set! _position (JR.fdiv (- (* _ax (vector-ref (JR.get-field f_dy this) _rayIndex)) (* _ay (vector-ref (JR.get-field f_dx this) _rayIndex))) _determinant))
                    (when (and (>= _position 0.0) (<= _position 1.0))
                        (begin
                        (vector-set! (JR.get-field f_reach this) _rayIndex (* _distance _distance)))))
                        (set! _rayIndex (JR.i32 (+ _rayIndex 1))) (jloop))))))
                    (set! _i (JR.i32 (+ _i 2))) (jloop))))))))))
(define (GDLightMap_Light.jclassValue) GDLightMap_Light%)
(JR.registerType "GDLightMap_Light" GDLightMap_Light%)

(define (GDLightMap_Light.jinit_6 this _layer _radius _red _green _blue _texture)
        
        
        
        
        
        (set-field! f_reach this (JR.newTypedArray #\D 0.0 (GDLightMap.jstatic_RAYS)))
        (set-field! f_dx this (JR.newTypedArray #\D 0.0 (GDLightMap.jstatic_RAYS)))
        (set-field! f_dy this (JR.newTypedArray #\D 0.0 (GDLightMap.jstatic_RAYS)))
    (let ([_side JR.null][_width JR.null][_height JR.null][_source JR.null][_image JR.null][_i JR.null][_index JR.null][_distance JR.null][_angle JR.null][_pixel JR.null][_strength JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
            (JR.set-field! f_layer this _layer)
            (JR.set-field! f_textured this (not (= (string-length _texture) 0)))
            (JR.set-field! f_radius this _radius)
            (set! _side (JR.i32 (* _radius 2)))
            (JR.set-field! f_tint this (JR.newTypedArray #\I 0 (JR.i32 (* _side _side))))
            (JR.set-field! f_ray this (JR.newTypedArray #\S 0 (JR.i32 (* _side _side))))
            (set! _width 1)
            (set! _height 1)
            (set! _source (JR.typedArray #\I (vector (JR.i32 (- 1)))))
            (when (not (= (string-length _texture) 0))
                (begin
                (set! _image (GDWorldImage.jm_load_1 _texture))
                (set! _width (JR.send _image jm_getWidth_0))
                (set! _height (JR.send _image jm_getHeight_0))
                (set! _source (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))
                (JR.send _image jm_getRGB_7 _source 0 _width 0 0 _width _height)))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (GDLightMap.jstatic_RAYS))
                    (let/ec jcontinue
                (vector-set! (JR.get-field f_dx this) _i (cos (* (JR.toDouble _i) (GDLightMap.jstatic_ANGLE))))
                (vector-set! (JR.get-field f_dy this) _i (sin (* (JR.toDouble _i) (GDLightMap.jstatic_ANGLE)))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (begin
                (set! _y 0)
                (let/ec jbreak (let jloop () (when (< _y _side)
                    (let/ec jcontinue
                (begin
                    (set! _x 0)
                    (let/ec jbreak (let jloop () (when (< _x _side)
                        (let/ec jcontinue
                    (set! _index (JR.i32 (+ (JR.i32 (* _y _side)) _x)))
                    (set! _distance (hypot (JR.i32 (- _x _radius)) (JR.i32 (- _y _radius))))
                    (when (>= _distance (JR.toDouble _radius))
                        (begin
                        (jcontinue (void))))
                    (set! _angle (atan2 (JR.i32 (- _y _radius)) (JR.i32 (- _x _radius))))
                    (vector-set! (JR.get-field f_ray this) _index (JR.castIntegral 'SHORT (bitwise-and (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv _angle (GDLightMap.jstatic_ANGLE)))) (JR.i32 (- (GDLightMap.jstatic_RAYS) 1)))))
                    (set! _pixel (vector-ref _source (JR.i32 (+ (JR.i32 (* (JR.idiv (JR.i32 (* _y _height)) _side) _width)) (JR.idiv (JR.i32 (* _x _width)) _side)))))
                    (set! _strength (/ (* (* (- 1.0 (JR.fdiv _distance (JR.toDouble _radius))) (JR.toDouble (JR.urshift _pixel 24))) (JR.toDouble (bitwise-and _pixel 255))) 65025.0))
                    (vector-set! (JR.get-field f_tint this) _index (bitwise-ior (bitwise-ior (JR.i32 (arithmetic-shift (JR.castIntegral 'INT (* (JR.toDouble _red) _strength)) (bitwise-and 16 31))) (JR.i32 (arithmetic-shift (JR.castIntegral 'INT (* (JR.toDouble _green) _strength)) (bitwise-and 8 31)))) (JR.castIntegral 'INT (* (JR.toDouble _blue) _strength)))))
                        (set! _x (JR.i32 (+ _x 1))) (jloop))))))
                    (set! _y (JR.i32 (+ _y 1))) (jloop))))))))
(define (GDLightMap_Light.jnew_6 _layer _radius _red _green _blue _texture)
  (define this (new GDLightMap_Light% [jclass "GDLightMap_Light"]))
  (GDLightMap_Light.jinit_6 this _layer _radius _red _green _blue _texture)
  this)


(define GDLightMap_Obstacle%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDLightMap_Obstacle")
    (field [f_layer JR.null])
    (field [f_vertices JR.null])
    (field [f_world JR.null])
    (field [f_width 0.0])
    (field [f_height 0.0])
    (define/public (jm_update_0)
    (let ([_angle JR.null][_cos JR.null][_sin JR.null][_w JR.null][_h JR.null][_x JR.null][_y JR.null][_i JR.null])
      (let/ec jreturn
            (set! _angle (toRadians (JR.send (JR.get-field f_gdObject (JR.get-field f_layer this)) jm_Angle_0)))
            (set! _cos (cos _angle))
            (set! _sin (sin _angle))
            (set! _w (JR.get-field f_width (JR.get-field f_gdObject (JR.get-field f_layer this))))
            (set! _h (JR.get-field f_height (JR.get-field f_gdObject (JR.get-field f_layer this))))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_vertices this)))
                    (let/ec jcontinue
                (set! _x (JR.i32 (* (- (JR.fdiv (vector-ref (JR.get-field f_vertices this) _i) (JR.get-field f_width this)) 0.5) _w)))
                (set! _y (JR.i32 (* (- (JR.fdiv (vector-ref (JR.get-field f_vertices this) (JR.i32 (+ _i 1))) (JR.get-field f_height this)) 0.5) _h)))
                (vector-set! (JR.get-field f_world this) _i (- (+ (+ (JR.toDouble (JR.send (JR.get-field f_layer this) jm_getXP_0)) (* (JR.toDouble _w) 0.5)) (* _cos _x)) (* _sin _y)))
                (vector-set! (JR.get-field f_world this) (JR.i32 (+ _i 1)) (+ (+ (+ (JR.toDouble (JR.send (JR.get-field f_layer this) jm_getYP_0)) (* (JR.toDouble _h) 0.5)) (* _sin _x)) (* _cos _y))))
                    (set! _i (JR.i32 (+ _i 2))) (jloop))))))))))
(define (GDLightMap_Obstacle.jclassValue) GDLightMap_Obstacle%)
(JR.registerType "GDLightMap_Obstacle" GDLightMap_Obstacle%)

(define (GDLightMap_Obstacle.jinit_4 this _layer _width _height _vertices)
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_layer this _layer)
            (JR.set-field! f_width this _width)
            (JR.set-field! f_height this _height)
            (JR.set-field! f_vertices this _vertices)
            (JR.set-field! f_world this (JR.newTypedArray #\D 0.0 (JR.length _vertices))))))
(define (GDLightMap_Obstacle.jnew_4 _layer _width _height _vertices)
  (define this (new GDLightMap_Obstacle% [jclass "GDLightMap_Obstacle"]))
  (GDLightMap_Obstacle.jinit_4 this _layer _width _height _vertices)
  this)




