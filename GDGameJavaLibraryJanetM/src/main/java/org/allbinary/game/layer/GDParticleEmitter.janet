# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../java/util/Random :as Random)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)
(defn- GDWorldImage/jm_load [& args] (JR/call jfile "./GDWorldImage" "jm_load" args))

# Software particles in scene coordinates. Active particles occupy the start of the array. 
# Java class GDParticleEmitter
(var jproto nil)
(var jnew_22 nil)
(var jm_configureRendering nil)
(var jm_size nil)
(var jm_emit nil)
(var jm_step nil)
(var jm_channel nil)
(var jm_blend nil)
(var jm_paint nil)
(JR/aliasClass (curenv) "GDParticleEmitter/")
(var Particle/jproto nil)
(var Particle/jnew_0 nil)

# Java member class Particle
(def- jenv_Particle (make-env (curenv)))
(each jform '[
# Java class Particle
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Particle" :jname "org.allbinary.game.layer.Particle" :f_x 0.0 :f_y 0.0 :f_vx 0.0 :f_vy 0.0 :f_age 0.0 :f_life 0.0 :f_spin 0.0 :f_bearing 0.0} jproto))
        
        
        
        
        
        
        
        
    this))


(set jproto @{:java-type "Particle" :java-interfaces [] })

] (eval jform jenv_Particle))
(JR/mergeClass (curenv) jenv_Particle "Particle/")

    
(set jnew_22 (fn jnew_22 [_capacity _tank _flow _autoDestroy _radius _fromAngle _toAngle _minForce _maxForce _minLife _maxLife _gravityX _gravityY _start _end _additive _line _width _height _initialSize _finalSize _resource]
    (var this (JR/constructorTable @{:jclass "GDParticleEmitter" :jname "org.allbinary.game.layer.GDParticleEmitter" :f_particles nil :f_random nil :f_count 0 :f_remaining 0 :f_credit 0.0 :f_flow 0.0 :f_autoDestroy false :f_radius 0.0 :f_angle 0.0 :f_arc 0.0 :f_force 0.0 :f_forceRange 0.0 :f_lifetime 0.0 :f_lifeRange 0.0 :f_gravityX 0.0 :f_gravityY 0.0 :f_start nil :f_end nil :f_additive false :f_line false :f_width 0.0 :f_height 0.0 :f_initialSize 0.0 :f_sizeChange 0.0 :f_texture nil :f_textureWidth 0 :f_textureHeight 0 :f_pixels nil :f_disk false :f_minSpin 0.0 :f_spinRange 0.0} jproto))
    
    (put this :f_random (Random/jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (put this :f_texture @[(JR/i32 (- 1))])
    (put this :f_textureWidth 1)
    (put this :f_textureHeight 1)
    (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    
        (set (this :f_particles) (array/new-filled (max 1 _capacity) nil))
        (set (this :f_flow) _flow)
        (set (this :f_autoDestroy) _autoDestroy)
        (set (this :f_radius) _radius)
        (set (this :f_angle) _fromAngle)
        (set (this :f_arc) (- _toAngle _fromAngle))
        (set (this :f_force) _minForce)
        (set (this :f_forceRange) (- _maxForce _minForce))
        (set (this :f_lifetime) _minLife)
        (set (this :f_lifeRange) (- _maxLife _minLife))
        (set (this :f_gravityX) _gravityX)
        (set (this :f_gravityY) _gravityY)
        (set (this :f_start) _start)
        (set (this :f_end) _end)
        (set (this :f_additive) _additive)
        (set (this :f_line) _line)
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_initialSize) (* _initialSize 0.01))
        (set (this :f_sizeChange) (* (- _finalSize _initialSize) 0.01))
        (if (and (not _line) (not (= _resource "")))
            (do
            (var _image (GDWorldImage/jm_load _resource))
            (set (this :f_textureWidth) (JR/invoke _image :jm_getWidth))
            (set (this :f_textureHeight) (JR/invoke _image :jm_getHeight))
            (set (this :f_texture) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_textureWidth) (this :f_textureHeight)) 0)))
            (JR/invoke _image :jm_getRGB (this :f_texture) 0 (this :f_textureWidth) 0 0 (this :f_textureWidth) (this :f_textureHeight))))
        (set (this :f_remaining) _tank)
    this))
    
(set jm_configureRendering (fn jm_configureRendering [this _disk _minSpin _maxSpin]
        (set (this :f_disk) _disk)
        (set (this :f_minSpin) (* _minSpin (/ math/pi 180)))
        (set (this :f_spinRange) (* (- _maxSpin _minSpin) (/ math/pi 180)))))
    
(set jm_size (fn jm_size [this]
        (this :f_count)))
    
(set jm_emit (fn jm_emit [this]
        (if (nil? ((this :f_particles) (this :f_count)))
            (do
            (set ((this :f_particles) (this :f_count)) (Particle/jnew_0))))
        (var _particle ((this :f_particles) (do (def jold (this :f_count)) (set (this :f_count) (JR/i32 (+ (this :f_count) 1))) jold)))
        (var _direction (* (+ (this :f_angle) (* (this :f_arc) (JR/invoke (this :f_random) :jm_nextDouble))) (/ math/pi 180)))
        (var _speed (+ (this :f_force) (* (this :f_forceRange) (JR/invoke (this :f_random) :jm_nextDouble))))
        (var _distance (* (this :f_radius) (math/sqrt (JR/invoke (this :f_random) :jm_nextDouble))))
        (var _bearing (* (* (JR/invoke (this :f_random) :jm_nextDouble) 2) (Math/jstatic_PI)))
        (set (_particle :f_x) (* _distance (math/cos _bearing)))
        (set (_particle :f_y) (* _distance (math/sin _bearing)))
        (set (_particle :f_vx) (* _speed (math/cos _direction)))
        (set (_particle :f_vy) (* _speed (math/sin _direction)))
        (set (_particle :f_age) 0)
        (set (_particle :f_spin) (+ (this :f_minSpin) (* (this :f_spinRange) (JR/invoke (this :f_random) :jm_nextDouble))))
        (set (_particle :f_bearing) _direction)
        (set (_particle :f_life) (max 0.001 (+ (this :f_lifetime) (* (this :f_lifeRange) (JR/invoke (this :f_random) :jm_nextDouble)))))
        (if (> (this :f_remaining) 0)
            (do
            (set (this :f_remaining) (JR/i32 (- (this :f_remaining) 1)))))))
    
(set jm_step (fn jm_step [this _elapsed]
        (var _seconds (* (JR/l2d _elapsed) 0.001))
        (do
            (var _i (JR/i32 (- (this :f_count) 1)))
            (while (>= (let [jv _i] jv) 0)
                (while true
            (var _particle ((this :f_particles) _i))
            (set (_particle :f_age) (+ (_particle :f_age) _seconds))
            (if (>= (_particle :f_age) (_particle :f_life))
                (do
                (set ((this :f_particles) _i) ((this :f_particles) (set (this :f_count) (JR/i32 (- (this :f_count) 1)))))
                (set ((this :f_particles) (this :f_count)) _particle)
                (break)))
            (set (_particle :f_x) (+ (_particle :f_x) (* (+ (_particle :f_vx) (* (* (this :f_gravityX) _seconds) 0.5)) _seconds)))
            (set (_particle :f_y) (+ (_particle :f_y) (* (+ (_particle :f_vy) (* (* (this :f_gravityY) _seconds) 0.5)) _seconds)))
            (set (_particle :f_vx) (+ (_particle :f_vx) (* (this :f_gravityX) _seconds)))
            (set (_particle :f_vy) (+ (_particle :f_vy) (* (this :f_gravityY) _seconds))) (break))
                (do (set _i (JR/i32 (- _i 1))))))
        (set (this :f_credit) (+ (this :f_credit) (if (< (this :f_flow) 0) (length (this :f_particles)) (* (this :f_flow) _seconds))))
        (var _requested (JR/d2i (this :f_credit)))
        (set (this :f_credit) (- (this :f_credit) _requested))
        (do
            (var _i 0)
            (while (and (and (< (let [jv _i] jv) _requested) (not= (this :f_remaining) 0)) (< (this :f_count) (length (this :f_particles))))
                (do
            (JR/invoke this :jm_emit))
                (do (set _i (JR/i32 (+ _i 1))))))
        (and (and (this :f_autoDestroy) (= (this :f_remaining) 0)) (= (this :f_count) 0))))
    
(set jm_channel (fn jm_channel [this _index _t]
        (max 0 (min 255 (JR/d2i (+ ((this :f_start) _index) (* (JR/i32 (- ((this :f_end) _index) ((this :f_start) _index))) _t)))))))
    
(set jm_blend (fn jm_blend [this _index _alpha _red _green _blue]
        (if (= _alpha 0)
            (do
            (break)))
        (var _previous ((this :f_pixels) _index))
        (var _weight (if (this :f_additive) 255 (JR/i32 (- 255 _alpha))))
        (var _a (min 255 (JR/i32 (+ _alpha (JR/idiv (JR/imul (JR/urshift _previous 24) _weight) 255)))))
        (var _r (min 255 (JR/idiv (JR/i32 (+ (JR/imul _red _alpha) (JR/imul (JR/bitAnd (JR/urshift _previous 16) 255) _weight))) 255)))
        (var _g (min 255 (JR/idiv (JR/i32 (+ (JR/imul _green _alpha) (JR/imul (JR/bitAnd (JR/urshift _previous 8) 255) _weight))) 255)))
        (var _b (min 255 (JR/idiv (JR/i32 (+ (JR/imul _blue _alpha) (JR/imul (JR/bitAnd _previous 255) _weight))) 255)))
        (set ((this :f_pixels) _index) (JR/bitOr (JR/bitOr (JR/bitOr (JR/i32 (blshift _a 24)) (JR/i32 (blshift _r 16))) (JR/i32 (blshift _g 8))) _b))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
    (label jreturn
        (if (= (this :f_count) 0)
            (do
            (return jreturn)))
        (var _left (Integer/jstatic_MAX_VALUE))
        (var _top (Integer/jstatic_MAX_VALUE))
        (var _right (Integer/jstatic_MIN_VALUE))
        (var _bottom (Integer/jstatic_MIN_VALUE))
        (var _pad (JR/i32 (+ 2 (JR/d2i (math/ceil (* (+ (this :f_width) (this :f_height)) (max (this :f_initialSize) (+ (this :f_initialSize) (this :f_sizeChange)))))))))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (this :f_count))
                (do
            (var _p ((this :f_particles) _i))
            (set _left (min _left (JR/i32 (- (JR/d2i (_p :f_x)) _pad))))
            (set _right (max _right (JR/i32 (+ (JR/d2i (_p :f_x)) _pad))))
            (set _top (min _top (JR/i32 (- (JR/d2i (_p :f_y)) _pad))))
            (set _bottom (max _bottom (JR/i32 (+ (JR/d2i (_p :f_y)) _pad)))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (set _left (max _left (JR/i32 (- (JR/invoke _graphics :jm_getClipX) _x))))
        (set _top (max _top (JR/i32 (- (JR/invoke _graphics :jm_getClipY) _y))))
        (set _right (min _right (JR/i32 (- (JR/i32 (+ (JR/invoke _graphics :jm_getClipX) (JR/invoke _graphics :jm_getClipWidth))) _x))))
        (set _bottom (min _bottom (JR/i32 (- (JR/i32 (+ (JR/invoke _graphics :jm_getClipY) (JR/invoke _graphics :jm_getClipHeight))) _y))))
        (var _stride (JR/i32 (- _right _left)))
        (var _rows (JR/i32 (- _bottom _top)))
        (if (or (<= _stride 0) (<= _rows 0))
            (do
            (return jreturn)))
        (var _length (JR/imul _stride _rows))
        (if (< (length (this :f_pixels)) _length)
            (do
            (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (JR/i32 (+ _length (JR/idiv _length 4))) 0)))))
        (Arrays/jm_fill (this :f_pixels) 0 _length 0)
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (this :f_count))
                (do
            (var _p ((this :f_particles) _i))
            (var _t (/ (_p :f_age) (_p :f_life)))
            (var _alpha (JR/invoke this :jm_channel 3 _t))
            (var _red (JR/invoke this :jm_channel 0 _t))
            (var _green (JR/invoke this :jm_channel 1 _t))
            (var _blue (JR/invoke this :jm_channel 2 _t))
            (var _scale (+ (this :f_initialSize) (* _t (this :f_sizeChange))))
            (var _w (max 1 (JR/l2i (JR/javaRound (* (this :f_width) _scale) false))))
            (var _h (max 1 (JR/l2i (JR/javaRound (* (this :f_height) _scale) false))))
            (var _cx (JR/i32 (- (JR/l2i (JR/javaRound (_p :f_x) false)) _left)))
            (var _cy (JR/i32 (- (JR/l2i (JR/javaRound (_p :f_y) false)) _top)))
            (if (this :f_disk)
                (do
                (do
                    (var _dy (max (JR/i32 (- _w)) (JR/i32 (- _cy))))
                    (while (<= (let [jv _dy] jv) (min _w (JR/i32 (- (JR/i32 (- _rows 1)) _cy))))
                        (do
                    (var _extent (JR/d2i (math/sqrt (- (* _w _w) (* _dy _dy)))))
                    (do
                        (var _dx (max (JR/i32 (- _extent)) (JR/i32 (- _cx))))
                        (while (<= (let [jv _dx] jv) (min _extent (JR/i32 (- (JR/i32 (- _stride 1)) _cx))))
                            (do
                        (JR/invoke this :jm_blend (+ (+ (* (+ _cy _dy) _stride) _cx) _dx) _alpha _red _green _blue))
                            (do (set _dx (+ _dx 1))))))
                        (do (set _dy (+ _dy 1))))))
                (if (this :f_line)
                (do
                (var _direction (if (and (= (_p :f_spin) 0) (or (not= (_p :f_vx) 0) (not= (_p :f_vy) 0))) (math/atan2 (_p :f_vy) (_p :f_vx)) (+ (_p :f_bearing) (* (_p :f_age) (_p :f_spin)))))
                (var _cos (math/cos _direction))
                (var _sin (math/sin _direction))
                (do
                    (var _j (JR/idiv (JR/i32 (- _w)) 2))
                    (while (< (let [jv _j] jv) (JR/i32 (- _w (JR/idiv _w 2))))
                        (do
                    (do
                        (var _k (JR/idiv (JR/i32 (- _h)) 2))
                        (while (< (let [jv _k] jv) (JR/i32 (- _h (JR/idiv _h 2))))
                            (do
                        (var _px (JR/i32 (+ _cx (JR/l2i (JR/javaRound (- (* _cos _j) (* _sin _k)) false)))))
                        (var _py (JR/i32 (+ _cy (JR/l2i (JR/javaRound (+ (* _sin _j) (* _cos _k)) false)))))
                        (if (and (and (and (>= _px 0) (>= _py 0)) (< _px _stride)) (< _py _rows))
                            (do
                            (JR/invoke this :jm_blend (JR/i32 (+ (JR/imul _py _stride) _px)) _alpha _red _green _blue))))
                            (do (set _k (JR/i32 (+ _k 1)))))))
                        (do (set _j (JR/i32 (+ _j 1)))))))
                (if (not= (_p :f_spin) 0)
                (do
                (var _cos (math/cos (* (_p :f_age) (_p :f_spin))))
                (var _sin (math/sin (* (_p :f_age) (_p :f_spin))))
                (var _radius (JR/d2i (math/ceil (/ (JR/math_hypot _w _h) 2))))
                (do
                    (var _py (max 0 (JR/i32 (- _cy _radius))))
                    (while (< (let [jv _py] jv) (min _rows (JR/i32 (+ _cy _radius))))
                        (do
                    (do
                        (var _px (max 0 (JR/i32 (- _cx _radius))))
                        (while (< (let [jv _px] jv) (min _stride (JR/i32 (+ _cx _radius))))
                            (while true
                        (var _dx (+ (JR/i32 (- _px _cx)) 0.5))
                        (var _dy (+ (JR/i32 (- _py _cy)) 0.5))
                        (var _sx (JR/d2i (math/floor (* (+ 0.5 (/ (+ (* _dx _cos) (* _dy _sin)) _w)) (this :f_textureWidth)))))
                        (var _sy (JR/d2i (math/floor (* (+ 0.5 (/ (- (* _dy _cos) (* _dx _sin)) _h)) (this :f_textureHeight)))))
                        (if (or (or (or (< _sx 0) (< _sy 0)) (>= _sx (this :f_textureWidth))) (>= _sy (this :f_textureHeight)))
                            (do
                            (break)))
                        (var _sample ((this :f_texture) (JR/i32 (+ (JR/imul _sy (this :f_textureWidth)) _sx))))
                        (JR/invoke this :jm_blend (JR/i32 (+ (JR/imul _py _stride) _px)) (JR/idiv (JR/imul _alpha (JR/urshift _sample 24)) 255) (JR/idiv (JR/imul _red (JR/bitAnd (JR/urshift _sample 16) 255)) 255) (JR/idiv (JR/imul _green (JR/bitAnd (JR/urshift _sample 8) 255)) 255) (JR/idiv (JR/imul _blue (JR/bitAnd _sample 255)) 255)) (break))
                            (do (set _px (JR/i32 (+ _px 1)))))))
                        (do (set _py (JR/i32 (+ _py 1)))))))
                (do
                (var _ox (JR/i32 (- _cx (JR/idiv _w 2))))
                (var _oy (JR/i32 (- _cy (JR/idiv _h 2))))
                (do
                    (var _py (max 0 _oy))
                    (while (< (let [jv _py] jv) (min _rows (JR/i32 (+ _oy _h))))
                        (do
                    (var _sy (JR/idiv (JR/imul (JR/i32 (- _py _oy)) (this :f_textureHeight)) _h))
                    (do
                        (var _px (max 0 _ox))
                        (while (< (let [jv _px] jv) (min _stride (JR/i32 (+ _ox _w))))
                            (do
                        (var _sample ((this :f_texture) (JR/i32 (+ (JR/imul _sy (this :f_textureWidth)) (JR/idiv (JR/imul (JR/i32 (- _px _ox)) (this :f_textureWidth)) _w)))))
                        (JR/invoke this :jm_blend (JR/i32 (+ (JR/imul _py _stride) _px)) (JR/idiv (JR/imul _alpha (JR/urshift _sample 24)) 255) (JR/idiv (JR/imul _red (JR/bitAnd (JR/urshift _sample 16) 255)) 255) (JR/idiv (JR/imul _green (JR/bitAnd (JR/urshift _sample 8) 255)) 255) (JR/idiv (JR/imul _blue (JR/bitAnd _sample 255)) 255)))
                            (do (set _px (JR/i32 (+ _px 1)))))))
                        (do (set _py (JR/i32 (+ _py 1)))))))))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) _length)
                (do
            (var _pixel ((this :f_pixels) _i))
            (var _alpha (JR/urshift _pixel 24))
            (if (and (> _alpha 0) (< _alpha 255))
                (do
                (set ((this :f_pixels) _i) (JR/bitOr (JR/bitOr (JR/bitOr (JR/i32 (blshift _alpha 24)) (JR/i32 (blshift (JR/idiv (JR/i32 (* (JR/bitAnd (JR/urshift _pixel 16) 255) 255)) _alpha) 16))) (JR/i32 (blshift (JR/idiv (JR/i32 (* (JR/bitAnd (JR/urshift _pixel 8) 255) 255)) _alpha) 8))) (JR/idiv (JR/i32 (* (JR/bitAnd _pixel 255) 255)) _alpha))))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (JR/invoke _graphics :jm_drawRGB (this :f_pixels) 0 _stride (JR/i32 (+ _x _left)) (JR/i32 (+ _y _top)) _stride _rows true))))

(set jproto @{:java-type "GDParticleEmitter" :java-interfaces [] :jm_configureRendering jm_configureRendering :jm_configureRendering_3 jm_configureRendering :jm_size jm_size :jm_size_0 jm_size :jm_emit jm_emit :jm_emit_0 jm_emit :jm_step jm_step :jm_step_1 jm_step :jm_channel jm_channel :jm_channel_2 jm_channel :jm_blend jm_blend :jm_blend_5 jm_blend :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


