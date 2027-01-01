# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/IdentityHashMap :as IdentityHashMap)
(import ../../../../java/util/WeakHashMap :as WeakHashMap)
(import ../../../../java/lang/Long :as Long)
(import ../../../../java/lang/Math :as Math)

# Integrates one flock per object collection. All steering uses the same pre-step positions. 
# Java class GDFlock
(var jproto nil)
(var jnew_0 nil)
(var jm_bird nil)
(var jm_set nil)
(var jm_settingMask nil)
(var jm_needsConfiguration nil)
(var jm_initial nil)
(var jm_apply nil)
(var jm_seek_3 nil)
(var jm_seek_4 nil)
(var jm_avoid nil)
(var jm_step nil)
(var jm_remove nil)
(var jm_clear nil)
(JR/aliasClass (curenv) "GDFlock/")
(var Bird/jproto nil)
(var Bird/jnew_0 nil)
(var Bird/jm_point nil)
(var Bird/jm_steer nil)
(var Bird/jm_move nil)

# Java member class Bird
(def- jenv_Bird (make-env (curenv)))
(each jform '[
# Java class Bird
(var jproto nil)
(var jnew_0 nil)
(var jm_point nil)
(var jm_steer nil)
(var jm_move nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Bird" :jname "org.allbinary.game.canvas.Bird" :f_x 0.0 :f_y 0.0 :f_vx 0.0 :f_vy 0.0 :f_ax 0.0 :f_ay 0.0 :f_requestX 0.0 :f_requestY 0.0 :f_speed 0.0 :f_acceleration 0.0 :f_cohesion 0.0 :f_separation 0.0 :f_alignment 0.0 :f_cohesionRadius 0.0 :f_separationRadius 0.0 :f_alignmentRadius 0.0 :f_rotate false :f_configured false :f_changed 0} jproto))
        
        
        
        
        
        
        
        
        (put this :f_speed 360)
        (put this :f_acceleration 360)
        (put this :f_cohesion 1)
        (put this :f_separation 10)
        (put this :f_alignment 1)
        (put this :f_cohesionRadius 64)
        (put this :f_separationRadius 32)
        (put this :f_alignmentRadius 48)
        (put this :f_rotate true)
        
        
    this))

        
(set jm_point (fn jm_point [this _dx _dy _weight]
            (var _length (JR/math_hypot _dx _dy))
            (if (> _length 0)
                (do
                (set (this :f_requestX) (+ (this :f_requestX) (/ (* _weight _dx) _length)))
                (set (this :f_requestY) (+ (this :f_requestY) (/ (* _weight _dy) _length)))))))
        
(set jm_steer (fn jm_steer [this _neighbors _size]
            (var _separateX 0)
            (var _separateY 0)
            (var _alignX 0)
            (var _alignY 0)
            (var _gatherX 0)
            (var _gatherY 0)
            (var _close (* (this :f_separationRadius) (this :f_separationRadius)))
            (var _parallel (* (this :f_alignmentRadius) (this :f_alignmentRadius)))
            (var _gather (* (this :f_cohesionRadius) (this :f_cohesionRadius)))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) _size)
                    (while true
                (var _other (_neighbors _i))
                (if (= _other this)
                    (do
                    (break)))
                (var _dx (- (_other :f_x) (this :f_x)))
                (var _dy (- (_other :f_y) (this :f_y)))
                (var _distance (+ (* _dx _dx) (* _dy _dy)))
                (if (and (< _distance _close) (> _distance 0))
                    (do
                    (set _separateX (- _separateX (/ _dx _distance)))
                    (set _separateY (- _separateY (/ _dy _distance)))))
                (if (< _distance _parallel)
                    (do
                    (set _alignX (+ _alignX (_other :f_vx)))
                    (set _alignY (+ _alignY (_other :f_vy)))))
                (if (< _distance _gather)
                    (do
                    (set _gatherX (+ _gatherX _dx))
                    (set _gatherY (+ _gatherY _dy)))) (break))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (JR/invoke this :jm_point _separateX _separateY (this :f_separation))
            (JR/invoke this :jm_point _alignX _alignY (this :f_alignment))
            (JR/invoke this :jm_point _gatherX _gatherY (this :f_cohesion))
            (var _desired (JR/math_hypot (this :f_requestX) (this :f_requestY)))
            (var _factor (if (> _desired 0) (/ (this :f_speed) _desired) 0))
            (set (this :f_ax) (- (* (this :f_requestX) _factor) (this :f_vx)))
            (set (this :f_ay) (- (* (this :f_requestY) _factor) (this :f_vy)))
            (var _length (JR/math_hypot (this :f_ax) (this :f_ay)))
            (if (> _length (this :f_acceleration))
                (do
                (set (this :f_ax) (* (this :f_ax) (/ (this :f_acceleration) _length)))
                (set (this :f_ay) (* (this :f_ay) (/ (this :f_acceleration) _length)))))
            (set (this :f_requestX) 0)
            (set (this :f_requestY) 0)))
        
(set jm_move (fn jm_move [this _layer _seconds]
            (var _oldX (this :f_vx))
            (var _oldY (this :f_vy))
            (set (this :f_vx) (+ (this :f_vx) (* (this :f_ax) _seconds)))
            (set (this :f_vy) (+ (this :f_vy) (* (this :f_ay) _seconds)))
            (var _length (JR/math_hypot (this :f_vx) (this :f_vy)))
            (if (> _length (this :f_speed))
                (do
                (set (this :f_vx) (* (this :f_vx) (/ (this :f_speed) _length)))
                (set (this :f_vy) (* (this :f_vy) (/ (this :f_speed) _length)))))
            (set (this :f_x) (+ (this :f_x) (* (* (+ _oldX (this :f_vx)) _seconds) 0.5)))
            (set (this :f_y) (+ (this :f_y) (* (* (+ _oldY (this :f_vy)) _seconds) 0.5)))
            (var _anyType (_layer :f_gdObject))
            (JR/invoke _anyType :jm_setX (JR/l2i (JR/javaRound (this :f_x) false)))
            (JR/invoke _anyType :jm_setY (JR/l2i (JR/javaRound (this :f_y) false)))
            (if (and (this :f_rotate) (> _length 0))
                (do
                (var _heading (JR/i16 (JR/math_floorMod (JR/l2i (JR/javaRound (* (math/atan2 (this :f_vy) (this :f_vx)) (/ 180 math/pi)) false)) 360)))
                (if (> (length (_layer :f_worldImage)) 0)
                    (do
                    (JR/invoke _anyType :jm_setAngle _heading))
                    (do
                    (JR/invoke _anyType :jm_setAngle _heading _layer)))))
            (JR/invoke _layer :jm_updatePosition)))

(set jproto @{:java-type "Bird" :java-interfaces [] :jm_point jm_point :jm_point_3 jm_point :jm_steer jm_steer :jm_steer_2 jm_steer :jm_move jm_move :types_jm_move_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_move_2 jm_move})

] (eval jform jenv_Bird))
(JR/mergeClass (curenv) jenv_Bird "Bird/")

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDFlock" :jname "org.allbinary.game.canvas.GDFlock" :f_flock nil :f_stepped nil :f_birds nil} jproto))
    (put this :f_flock (WeakHashMap/jnew_0))
    (put this :f_stepped (IdentityHashMap/jnew_0))
    (put this :f_birds (array/new-filled 0 nil))
    this))

    
(set jm_bird (fn jm_bird [this _layer]
        (if (not (JR/invoke (this :f_flock) :jm_containsKey _layer))
            (do
            (var _bird (Bird/jnew_0))
            (set (_bird :f_x) (JR/invoke _layer :jm_getXP))
            (set (_bird :f_y) (JR/invoke _layer :jm_getYP))
            (JR/invoke (this :f_flock) :jm_put _layer _bird)))
        (JR/invoke (this :f_flock) :jm_get _layer)))
    
(set jm_set (fn jm_set [this _layer _key _value]
        (var _bird (JR/invoke this :jm_bird _layer))
        (set (_bird :f_changed) (JR/bitOr (_bird :f_changed) (jm_settingMask _key)))
        (jm_apply _bird _key _value)))
    
(set jm_settingMask (fn jm_settingMask [_key]
    (label jreturn
        (do (def jswitch _key)
            (cond
                (or (= jswitch "MaxSpeed")) (do
                (return jreturn 1))
                (or (= jswitch "MaxAcceleration")) (do
                (return jreturn 2))
                (or (= jswitch "AlignmentWeight")) (do
                (return jreturn 4))
                (or (= jswitch "SeparationWeight")) (do
                (return jreturn 8))
                (or (= jswitch "CohesionWeight")) (do
                (return jreturn 16))
                (or (= jswitch "AlignmentRadius")) (do
                (return jreturn 32))
                (or (= jswitch "SeparationRadius")) (do
                (return jreturn 64))
                (or (= jswitch "CohesionRadius")) (do
                (return jreturn 128))
                (do
                (return jreturn 0)))))))
    
(set jm_needsConfiguration (fn jm_needsConfiguration [this _layer]
        (not ((JR/invoke this :jm_bird _layer) :f_configured))))
    
(set jm_initial (fn jm_initial [this _layer _key _value]
        (var _bird (JR/invoke this :jm_bird _layer))
        (if (= (JR/bitAnd (_bird :f_changed) (jm_settingMask _key)) 0)
            (do
            (jm_apply _bird _key _value)))))
    
(set jm_apply (fn jm_apply [_bird _key _value]
        (do (def jswitch _key)
            (cond
                (or (= jswitch "MaxSpeed")) (do
                (set (_bird :f_speed) (max 0 _value))
                nil)
                (or (= jswitch "MaxAcceleration")) (do
                (set (_bird :f_acceleration) (max 0 _value))
                nil)
                (or (= jswitch "AlignmentWeight")) (do
                (set (_bird :f_alignment) _value)
                nil)
                (or (= jswitch "SeparationWeight")) (do
                (set (_bird :f_separation) _value)
                nil)
                (or (= jswitch "CohesionWeight")) (do
                (set (_bird :f_cohesion) _value)
                nil)
                (or (= jswitch "AlignmentRadius")) (do
                (set (_bird :f_alignmentRadius) (max 0 _value))
                nil)
                (or (= jswitch "SeparationRadius")) (do
                (set (_bird :f_separationRadius) (max 0 _value))
                nil)
                (or (= jswitch "CohesionRadius")) (do
                (set (_bird :f_cohesionRadius) (max 0 _value))
                nil)))))
    
(set jm_seek_3 (fn jm_seek_3 [this _layer _target _weight]
        (JR/invoke this :jm_seek _layer (JR/invoke (_target :f_gdObject) :jm_CenterX) (JR/invoke (_target :f_gdObject) :jm_CenterY) _weight)))
    
(set jm_seek_4 (fn jm_seek_4 [this _layer _x _y _weight]
        (JR/invoke (JR/invoke this :jm_bird _layer) :jm_point (- _x (JR/invoke (_layer :f_gdObject) :jm_CenterX)) (- _y (JR/invoke (_layer :f_gdObject) :jm_CenterY)) _weight)))
    
(set jm_avoid (fn jm_avoid [this _layer _x _y _radius _weight]
        (var _bird (JR/invoke this :jm_bird _layer))
        (var _speed (JR/math_hypot (_bird :f_vx) (_bird :f_vy)))
        (if (or (= _speed 0) (<= _radius 0))
            (do
            (break)))
        (var _dx (- _x (JR/invoke (_layer :f_gdObject) :jm_CenterX)))
        (var _dy (- _y (JR/invoke (_layer :f_gdObject) :jm_CenterY)))
        (var _distance (/ (- (* (_bird :f_vy) _dx) (* (_bird :f_vx) _dy)) _speed))
        (if (and (> _distance 0) (< _distance _radius))
            (do
            (JR/invoke _bird :jm_point (- _dy) _dx _weight))
            (if (and (< _distance 0) (> _distance (- _radius)))
            (do
            (JR/invoke _bird :jm_point _dy (- _dx) _weight))))))
    
(set jm_step (fn jm_step [this _layers _frame _elapsed _rotate]
    (label jreturn
        (if (and (JR/invoke (this :f_stepped) :jm_containsKey _layers) (= (JR/invoke (this :f_stepped) :jm_get _layers) _frame))
            (do
            (return jreturn)))
        (JR/invoke (this :f_stepped) :jm_put _layers _frame)
        (var _size (JR/invoke _layers :jm_size))
        (if (< (length (this :f_birds)) _size)
            (do
            (set (this :f_birds) (array/new-filled _size nil))))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) _size)
                (do
            (var _layer (JR/invoke _layers :jm_get _i))
            (var _bird (JR/invoke this :jm_bird _layer))
            (if (not= (JR/invoke _layer :jm_getXP) (JR/javaRound (_bird :f_x) false))
                (do
                (set (_bird :f_x) (JR/invoke _layer :jm_getXP))))
            (if (not= (JR/invoke _layer :jm_getYP) (JR/javaRound (_bird :f_y) false))
                (do
                (set (_bird :f_y) (JR/invoke _layer :jm_getYP))))
            (set (_bird :f_rotate) _rotate)
            (set (_bird :f_configured) true)
            (set ((this :f_birds) _i) _bird))
                (do (set _i (JR/i32 (+ _i 1))))))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) _size)
                (do
            (JR/invoke ((this :f_birds) _i) :jm_steer (this :f_birds) _size))
                (do (set _i (JR/i32 (+ _i 1))))))
        (var _seconds (* (JR/l2d (max 0 _elapsed)) 0.001))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) _size)
                (do
            (JR/invoke ((this :f_birds) _i) :jm_move (JR/invoke _layers :jm_get _i) _seconds))
                (do (set _i (JR/i32 (+ _i 1)))))))))
    
(set jm_remove (fn jm_remove [this _layer]
        (JR/invoke (this :f_flock) :jm_remove _layer)))
    
(set jm_clear (fn jm_clear [this]
        (JR/invoke (this :f_flock) :jm_clear)
        (JR/invoke (this :f_stepped) :jm_clear)
        (set (this :f_birds) (array/new-filled 0 nil))))

(set jproto @{:java-type "GDFlock" :java-interfaces [] :jm_bird jm_bird :types_jm_bird_1 ["Any" "GDGameLayer" ]  :jm_bird_1 jm_bird :jm_set jm_set :types_jm_set_3 ["Any" "GDGameLayer" "String" "DOUBLE" ]  :jm_set_3 jm_set :jm_needsConfiguration jm_needsConfiguration :types_jm_needsConfiguration_1 ["Any" "GDGameLayer" ]  :jm_needsConfiguration_1 jm_needsConfiguration :jm_initial jm_initial :types_jm_initial_3 ["Any" "GDGameLayer" "String" "DOUBLE" ]  :jm_initial_3 jm_initial :jm_seek_3 jm_seek_3 :types_jm_seek_3 ["Any" "GDGameLayer" "GDGameLayer" "DOUBLE" ]  :jm_seek_4 jm_seek_4 :types_jm_seek_4 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_avoid jm_avoid :types_jm_avoid_5 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_avoid_5 jm_avoid :jm_step jm_step :types_jm_step_4 ["Any" "BasicArrayList" "LONG" "LONG" "BOOLEAN" ]  :jm_step_4 jm_step :jm_remove jm_remove :types_jm_remove_1 ["Any" "GDGameLayer" ]  :jm_remove_1 jm_remove :jm_clear jm_clear :jm_clear_0 jm_clear})


