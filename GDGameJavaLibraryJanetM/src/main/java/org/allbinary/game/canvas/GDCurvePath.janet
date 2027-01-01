# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/HashMap :as HashMap)
(import ../../../../java/util/WeakHashMap :as WeakHashMap)
(import ../../../../java/lang/Character :as Character)
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Math :as Math)

# Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
# Java class GDCurvePath
(var jproto nil)
(var jnew_0 nil)
(var jm_create nil)
(var jm_endpoint nil)
(var jm_scale nil)
(var jm_assign nil)
(var jm_position nil)
(var jm_accelerate nil)
(var jm_speed nil)
(var jm_angle nil)
(var jm_step nil)
(JR/aliasClass (curenv) "GDCurvePath/")
(var Track/jproto nil)
(var Track/jnew_0 nil)
(var Track/jm_add nil)
(var Track/jm_cubic nil)
(var Track/jm_parse nil)
(var Motion/jproto nil)
(var Motion/jnew_3 nil)

# Java member class Track
(def- jenv_Track (make-env (curenv)))
(each jform '[
# Java class Track
(var jproto nil)
(var jnew_0 nil)
(var jm_add nil)
(var jm_cubic nil)
(var jm_parse nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Track" :jname "org.allbinary.game.canvas.Track" :f_points nil :f_length 0.0 :f_x 0.0 :f_y 0.0 :f_cx 0.0 :f_cy 0.0} jproto))
        (put this :f_points (ArrayList/jnew_0))
        
        
        
        
        
    this))

        
(set jm_add (fn jm_add [this _x _y]
            (if (not (JR/invoke (this :f_points) :jm_isEmpty))
                (do
                (set (this :f_length) (+ (this :f_length) (JR/math_hypot (- _x (this :f_x)) (- _y (this :f_y)))))))
            (set (this :f_x) _x)
            (set (this :f_y) _y)
            (JR/invoke (this :f_points) :jm_add @[_x _y (this :f_length)])))
        
(set jm_cubic (fn jm_cubic [this _a _b _c _d _e _f]
            (var _startX (this :f_x))
            (var _startY (this :f_y))
            (do
                (var _i 1)
                (while (<= (let [jv _i] jv) 48)
                    (do
                (var _t (/ _i 48.0))
                (var _u (- 1 _t))
                (JR/invoke this :jm_add (+ (+ (+ (* (* (* _u _u) _u) _startX) (* (* (* (* 3 _u) _u) _t) _a)) (* (* (* (* 3 _u) _t) _t) _c)) (* (* (* _t _t) _t) _e)) (+ (+ (+ (* (* (* _u _u) _u) _startY) (* (* (* (* 3 _u) _u) _t) _b)) (* (* (* (* 3 _u) _t) _t) _d)) (* (* (* _t _t) _t) _f))))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (set (this :f_cx) _c)
            (set (this :f_cy) _d)))
        
(set jm_parse (fn jm_parse [this _svg]
            (var _index 0)
            (var _mode (get "M" 0))
            (var _values (JR/tagArray "D" (array/new-filled 6 0.0)))
            (var _count 0)
            (do
                (while (< _index (length _svg))
                    (while true
                (var _first (get _svg _index))
                (if (or (Character/jm_isWhitespace _first) (= _first (get "," 0)))
                    (do
                    (set _index (JR/i32 (+ _index 1)))
                    (break)))
                (if (Character/jm_isLetter _first)
                    (do
                    (set _mode _first)
                    (set _index (JR/i32 (+ _index 1)))
                    (if (or (= _mode (get "z" 0)) (= _mode (get "Z" 0)))
                        (do
                        (JR/invoke this :jm_add ((JR/invoke (this :f_points) :jm_get 0) 0) ((JR/invoke (this :f_points) :jm_get 0) 1))))
                    (break)))
                (var _start _index)
                (if (or (= _first (get "-" 0)) (= _first (get "+" 0)))
                    (do
                    (set _index (JR/i32 (+ _index 1)))))
                (do
                    (while (and (< _index (length _svg)) (Character/jm_isDigit (get _svg _index)))
                        (do
                    (set _index (JR/i32 (+ _index 1))))))
                (if (and (< _index (length _svg)) (= (get _svg _index) (get "." 0)))
                    (do
                    (set _index (JR/i32 (+ _index 1)))
                    (do
                        (while (and (< _index (length _svg)) (Character/jm_isDigit (get _svg _index)))
                            (do
                        (set _index (JR/i32 (+ _index 1))))))))
                (var _base (if (Character/jm_isLowerCase _mode) (if (= (% _count 2) 0) (this :f_x) (this :f_y)) 0))
                (set (_values (do (def jold _count) (set _count (JR/i32 (+ _count 1))) jold)) (+ _base (Double/jm_parseDouble (JR/substring _svg _start _index))))
                (do (def jswitch (Character/jm_toUpperCase _mode))
                    (cond
                        (or (= jswitch (get "M" 0)) (= jswitch (get "L" 0))) (do
                        (if (= _count 2)
                            (do
                            (JR/invoke this :jm_add (_values 0) (_values 1))
                            (set _count 0)))
                        nil)
                        (or (= jswitch (get "C" 0))) (do
                        (if (= _count 6)
                            (do
                            (JR/invoke this :jm_cubic (_values 0) (_values 1) (_values 2) (_values 3) (_values 4) (_values 5))
                            (set _count 0)))
                        nil)
                        (or (= jswitch (get "S" 0))) (do
                        (if (= _count 4)
                            (do
                            (JR/invoke this :jm_cubic (- (* 2 (this :f_x)) (this :f_cx)) (- (* 2 (this :f_y)) (this :f_cy)) (_values 0) (_values 1) (_values 2) (_values 3))
                            (set _count 0)))
                        nil)
                        (do
                        (error (JR/newException "IllegalArgumentException" (string "Unsupported SVG command " (JR/charString _mode))))))) (break))))
            (if (or (not= _count 0) (= (this :f_length) 0))
                (do
                (error (JR/newException "IllegalArgumentException" "Incomplete SVG path"))))))

(set jproto @{:java-type "Track" :java-interfaces [] :jm_add jm_add :jm_add_2 jm_add :jm_cubic jm_cubic :jm_cubic_6 jm_cubic :jm_parse jm_parse :types_jm_parse_1 ["Any" "String" ]  :jm_parse_1 jm_parse})

] (eval jform jenv_Track))
(JR/mergeClass (curenv) jenv_Track "Track/")

# Java member class Motion
(def- jenv_Motion (make-env (curenv)))
(each jform '[
# Java class Motion
(var jproto nil)
(var jnew_3 nil)

        
(set jnew_3 (fn jnew_3 [_track _layer _repeat]
    (var this (JR/constructorTable @{:jclass "Motion" :jname "org.allbinary.game.canvas.Motion" :f_track nil :f_x 0.0 :f_y 0.0 :f_repeat false :f_speed 0.0 :f_target 0.0 :f_acceleration 0.0 :f_offset 0.0 :f_angle 0.0} jproto))
        
        
        
        
        
        
        
        
        
            (set (this :f_track) _track)
            (set (this :f_x) (JR/i32 (- (JR/invoke _layer :jm_getXP) ((JR/invoke (_track :f_points) :jm_get 0) 0))))
            (set (this :f_y) (JR/i32 (- (JR/invoke _layer :jm_getYP) ((JR/invoke (_track :f_points) :jm_get 0) 1))))
            (set (this :f_repeat) _repeat)
    this))

(set jproto @{:java-type "Motion" :java-interfaces [] })

] (eval jform jenv_Motion))
(JR/mergeClass (curenv) jenv_Motion "Motion/")

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDCurvePath" :jname "org.allbinary.game.canvas.GDCurvePath" :f_paths nil :f_motions nil} jproto))
    (put this :f_paths (HashMap/jnew_0))
    (put this :f_motions (WeakHashMap/jnew_0))
    this))

    
(set jm_create (fn jm_create [this _name _svg]
        (var _track (Track/jnew_0))
        (JR/invoke _track :jm_parse _svg)
        (JR/invoke (this :f_paths) :jm_put _name _track)))
    
(set jm_endpoint (fn jm_endpoint [this _name _horizontal]
        (if (not (JR/invoke (this :f_paths) :jm_containsKey _name))
            (do
            (break 0)))
        (var _track (JR/invoke (this :f_paths) :jm_get _name))
        (break (if _horizontal (_track :f_x) (_track :f_y)))))
    
(set jm_scale (fn jm_scale [this _name _x _y]
        (var _result (Track/jnew_0))
        (do (def jeach (JR/iterableValues ((JR/invoke (this :f_paths) :jm_get _name) :f_points))) (var jindex 0)
            (while (< jindex (length jeach)) (var _point (jeach jindex)) (++ jindex)
                (do
            (JR/invoke _result :jm_add (* _x (_point 0)) (* _y (_point 1))))))
        (JR/invoke (this :f_paths) :jm_put _name _result)))
    
(set jm_assign (fn jm_assign [this _owner _name _repeat]
        (JR/invoke (this :f_motions) :jm_put _owner (Motion/jnew_3 (JR/invoke (this :f_paths) :jm_get _name) _owner _repeat))))
    
(set jm_position (fn jm_position [this _owner _offset]
        (if (JR/invoke (this :f_motions) :jm_containsKey _owner)
            (do
            (set ((JR/invoke (this :f_motions) :jm_get _owner) :f_offset) _offset)))))
    
(set jm_accelerate (fn jm_accelerate [this _owner _target _amount]
        (if (not (JR/invoke (this :f_motions) :jm_containsKey _owner))
            (do
            (break)))
        (var _motion (JR/invoke (this :f_motions) :jm_get _owner))
        (set (_motion :f_target) _target)
        (set (_motion :f_acceleration) (math/abs _amount))))
    
(set jm_speed (fn jm_speed [this _owner]
        (if (JR/invoke (this :f_motions) :jm_containsKey _owner) ((JR/invoke (this :f_motions) :jm_get _owner) :f_speed) 0)))
    
(set jm_angle (fn jm_angle [this _owner]
        (if (JR/invoke (this :f_motions) :jm_containsKey _owner) ((JR/invoke (this :f_motions) :jm_get _owner) :f_angle) 0)))
    
(set jm_step (fn jm_step [this _layer _delta]
    (label jreturn
        (if (not (JR/invoke (this :f_motions) :jm_containsKey _layer))
            (do
            (return jreturn)))
        (var _motion (JR/invoke (this :f_motions) :jm_get _layer))
        (var _change (/ (* (_motion :f_acceleration) (JR/l2d _delta)) 1000.0))
        (set (_motion :f_speed) (+ (_motion :f_speed) (max (- _change) (min _change (- (_motion :f_target) (_motion :f_speed))))))
        (var _track (_motion :f_track))
        (set (_motion :f_offset) (+ (_motion :f_offset) (/ (* (_motion :f_speed) (JR/l2d _delta)) 1000.0)))
        (if (_motion :f_repeat)
            (do
            (set (_motion :f_offset) (- (_motion :f_offset) (* (math/floor (/ (_motion :f_offset) (_track :f_length))) (_track :f_length)))))
            (do
            (set (_motion :f_offset) (max 0 (min (_track :f_length) (_motion :f_offset))))))
        (var _high (JR/i32 (- (JR/invoke (_track :f_points) :jm_size) 1)))
        (var _low 0)
        (do
            (while (> (JR/i32 (- _high _low)) 1)
                (do
            (var _middle (JR/idiv (JR/i32 (+ _high _low)) 2))
            (if (< ((JR/invoke (_track :f_points) :jm_get _middle) 2) (_motion :f_offset))
                (do
                (set _low _middle))
                (do
                (set _high _middle))))))
        (var _a (JR/invoke (_track :f_points) :jm_get _low))
        (var _b (JR/invoke (_track :f_points) :jm_get _high))
        (var _t (/ (- (_motion :f_offset) (_a 2)) (max 0.000001 (- (_b 2) (_a 2)))))
        (set (_motion :f_angle) (+ (* (math/atan2 (- (_b 1) (_a 1)) (- (_b 0) (_a 0))) (/ 180 math/pi)) (if (< (_motion :f_speed) 0) 180 0)))
        (if (< (_motion :f_angle) 0)
            (do
            (set (_motion :f_angle) (+ (_motion :f_angle) 360))))
        (JR/invoke (_layer :f_gdObject) :jm_setX (JR/l2i (JR/javaRound (+ (+ (_motion :f_x) (_a 0)) (* (- (_b 0) (_a 0)) _t)) false)))
        (JR/invoke (_layer :f_gdObject) :jm_setY (JR/l2i (JR/javaRound (+ (+ (_motion :f_y) (_a 1)) (* (- (_b 1) (_a 1)) _t)) false)))
        (JR/invoke _layer :jm_updatePosition))))

(set jproto @{:java-type "GDCurvePath" :java-interfaces [] :jm_create jm_create :types_jm_create_2 ["Any" "String" "String" ]  :jm_create_2 jm_create :jm_endpoint jm_endpoint :types_jm_endpoint_2 ["Any" "String" "BOOLEAN" ]  :jm_endpoint_2 jm_endpoint :jm_scale jm_scale :types_jm_scale_3 ["Any" "String" "DOUBLE" "DOUBLE" ]  :jm_scale_3 jm_scale :jm_assign jm_assign :types_jm_assign_3 ["Any" "GDGameLayer" "String" "BOOLEAN" ]  :jm_assign_3 jm_assign :jm_position jm_position :types_jm_position_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_position_2 jm_position :jm_accelerate jm_accelerate :types_jm_accelerate_3 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" ]  :jm_accelerate_3 jm_accelerate :jm_speed jm_speed :types_jm_speed_1 ["Any" "GDGameLayer" ]  :jm_speed_1 jm_speed :jm_angle jm_angle :types_jm_angle_1 ["Any" "GDGameLayer" ]  :jm_angle_1 jm_angle :jm_step jm_step :types_jm_step_2 ["Any" "GDGameLayer" "LONG" ]  :jm_step_2 jm_step})


