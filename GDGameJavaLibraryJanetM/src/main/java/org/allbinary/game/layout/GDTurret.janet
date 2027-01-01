# Generated Code Do Not Modify
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/Math :as Math)

# Per-instance aiming and post-event movement from the Turret behavior. 
# Java class GDTurret
(var jproto nil)
(var jnew_7 nil)
(var jm_degrees nil)
(var jm_limit nil)
(var jm_target nil)
(var jm_angle nil)
(var jm_moving nil)
(var jm_moveClockwise nil)
(var jm_moveCounterClockwise nil)
(var jm_moveToward nil)
(var jm_aimToward nil)
(var jm_aim nil)
(var jm_step nil)

    
(set jnew_7 (fn jnew_7 [_name _minimum _maximum _speedMax _acceleration _deceleration _rotate]
    (var this (JR/constructorTable @{:jclass "GDTurret" :jname "org.allbinary.game.layout.GDTurret" :f_name nil :f_minimum 0.0 :f_maximum 0.0 :f_speedMax 0.0 :f_acceleration 0.0 :f_deceleration 0.0 :f_rotate false :f_origin 0.0 :f_angle 0.0 :f_speed 0.0 :f_clockwise false :f_counterClockwise false :f_moved false} jproto))
    
    
    
    
    
    
    
    
    
    
    
    
    
        (set (this :f_name) _name)
        (set (this :f_minimum) _minimum)
        (set (this :f_maximum) _maximum)
        (set (this :f_speedMax) _speedMax)
        (set (this :f_acceleration) _acceleration)
        (set (this :f_deceleration) _deceleration)
        (set (this :f_rotate) _rotate)
        (set (this :f_angle) (JR/invoke this :jm_limit (/ (+ _minimum _maximum) 2)))
        (set (this :f_origin) (- (/ (+ _minimum _maximum) 2) 180))
    this))
    
(set jm_degrees (fn jm_degrees [_value]
        (- _value (* 360 (math/floor (/ _value 360))))))
    
(set jm_limit (fn jm_limit [this _value]
        (if (= (this :f_minimum) (this :f_maximum))
            (do
            (break (jm_degrees _value))))
        (if (< (this :f_minimum) (this :f_maximum))
            (do
            (break (max (this :f_minimum) (min (this :f_maximum) _value)))))
        (break _value)))
    
(set jm_target (fn jm_target [this _anyType _x _y]
        (var _direction (* (math/atan2 (- _y (JR/invoke _anyType :jm_Y)) (- _x (JR/invoke _anyType :jm_X))) (/ 180 math/pi)))
        (JR/add (this :f_origin) (jm_degrees (- _direction (this :f_origin))) false)))
    
(set jm_angle (fn jm_angle [this]
        (this :f_angle)))
    
(set jm_moving (fn jm_moving [this]
        (this :f_moved)))
    
(set jm_moveClockwise (fn jm_moveClockwise [this]
        (set (this :f_clockwise) true)))
    
(set jm_moveCounterClockwise (fn jm_moveCounterClockwise [this]
        (set (this :f_counterClockwise) true)))
    
(set jm_moveToward (fn jm_moveToward [this _anyType _x _y _margin]
        (var _target (JR/invoke this :jm_target _anyType _x _y))
        (if (< (this :f_minimum) (this :f_maximum))
            (do
            (if (> (this :f_angle) (+ _target _margin))
                (do
                (JR/invoke this :jm_moveCounterClockwise)))
            (if (< (this :f_angle) (- _target _margin))
                (do
                (JR/invoke this :jm_moveClockwise))))
            (if (= (this :f_minimum) (this :f_maximum))
            (do
            (if (< (jm_degrees (- (+ 180 _target) (this :f_angle))) (- 180 _margin))
                (do
                (JR/invoke this :jm_moveCounterClockwise)))
            (if (< (jm_degrees (- (+ 180 (this :f_angle)) _target)) (- 180 _margin))
                (do
                (JR/invoke this :jm_moveClockwise))))))))
    
(set jm_aimToward (fn jm_aimToward [this _layer _x _y]
        (JR/invoke this :jm_aim _layer (JR/invoke this :jm_target (_layer :f_gdObject) _x _y))))
    
(set jm_aim (fn jm_aim [this _layer _value]
        (set (this :f_angle) (JR/invoke this :jm_limit _value))
        (if (this :f_rotate)
            (do
            (JR/invoke (_layer :f_gdObject) :jm_setAngle (JR/i16 (JR/d2i (this :f_angle))) _layer)))))
    
(set jm_step (fn jm_step [this _layer _elapsedMillis]
        (var _seconds (/ (JR/l2d _elapsedMillis) 1000.0))
        (if (= (this :f_clockwise) (this :f_counterClockwise))
            (do
            (if (> (this :f_speed) 0)
                (do
                (set (this :f_speed) (max 0 (- (this :f_speed) (* (this :f_deceleration) _seconds)))))
                (if (< (this :f_speed) 0)
                (do
                (set (this :f_speed) (min 0 (+ (this :f_speed) (* (this :f_deceleration) _seconds))))))))
            (do
            (set (this :f_speed) (+ (this :f_speed) (* (if (this :f_clockwise) (this :f_acceleration) (- (this :f_acceleration))) _seconds)))
            (set (this :f_speed) (max (- (this :f_speedMax)) (min (this :f_speedMax) (this :f_speed))))))
        (JR/invoke this :jm_aim _layer (+ (this :f_angle) (* (this :f_speed) _seconds)))
        (set (this :f_moved) (not= (this :f_speed) 0))
        (set (this :f_clockwise) false)
        (set (this :f_counterClockwise) false)))

(set jproto @{:java-type "GDTurret" :java-interfaces [] :jm_limit jm_limit :jm_limit_1 jm_limit :jm_target jm_target :types_jm_target_3 ["Any" "GDObject" "DOUBLE" "DOUBLE" ]  :jm_target_3 jm_target :jm_angle jm_angle :jm_angle_0 jm_angle :jm_moving jm_moving :jm_moving_0 jm_moving :jm_moveClockwise jm_moveClockwise :jm_moveClockwise_0 jm_moveClockwise :jm_moveCounterClockwise jm_moveCounterClockwise :jm_moveCounterClockwise_0 jm_moveCounterClockwise :jm_moveToward jm_moveToward :types_jm_moveToward_4 ["Any" "GDObject" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_moveToward_4 jm_moveToward :jm_aimToward jm_aimToward :types_jm_aimToward_3 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" ]  :jm_aimToward_3 jm_aimToward :jm_aim jm_aim :types_jm_aim_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_aim_2 jm_aim :jm_step jm_step :types_jm_step_2 ["Any" "GDGameLayer" "LONG" ]  :jm_step_2 jm_step})


