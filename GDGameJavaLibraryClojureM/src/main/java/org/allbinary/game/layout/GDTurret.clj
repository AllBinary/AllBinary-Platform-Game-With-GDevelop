;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

;; Per-instance aiming and post-event movement from the Turret behavior. 
(ns GDTurret)

(JR/register 'GDTurret nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :name nil)
  (JR/fdefault this :minimum 0.0)
  (JR/fdefault this :maximum 0.0)
  (JR/fdefault this :speedMax 0.0)
  (JR/fdefault this :acceleration 0.0)
  (JR/fdefault this :deceleration 0.0)
  (JR/fdefault this :rotate false)
  (JR/fdefault this :origin 0.0)
  (JR/fdefault this :angle 0.0)
  (JR/fdefault this :speed 0.0)
  (JR/fdefault this :clockwise false)
  (JR/fdefault this :counterClockwise false)
  (JR/fdefault this :moved false)
  this)

    
(defn jinit_7 [this p_name p_minimum p_maximum p_speedMax p_acceleration p_deceleration p_rotate]
  (let [ l_name p_name l_minimum p_minimum l_maximum p_maximum l_speedMax p_speedMax l_acceleration p_acceleration l_deceleration p_deceleration l_rotate p_rotate]
    nil (jinitfields this)
        (JR/fset this :name l_name)
        (JR/fset this :minimum l_minimum)
        (JR/fset this :maximum l_maximum)
        (JR/fset this :speedMax l_speedMax)
        (JR/fset this :acceleration l_acceleration)
        (JR/fset this :deceleration l_deceleration)
        (JR/fset this :rotate l_rotate)
        (JR/fset this :angle (GDTurret/jm_limit_1 this (/ (double (JR/add l_minimum l_maximum)) 2.0)))
        (JR/fset this :origin (- (/ (double (JR/add l_minimum l_maximum)) 2.0) 180.0)))
  this)

(defn jnew_7 [p_name p_minimum p_maximum p_speedMax p_acceleration p_deceleration p_rotate ]
  (let [o (JR/alloc 'GDTurret)] (jinit_7 o p_name p_minimum p_maximum p_speedMax p_acceleration p_deceleration p_rotate) o))

    
(defn jm_degrees_1 [p_value]
  (let [this nil l_value p_value]
        (- l_value (* 360.0 (java.lang.Math/floor (double (/ (double l_value) 360.0)))))))

    
(defn jm_limit_1 [this p_value]
  (let [ l_value p_value](JR/method
        (if (== (JR/fget this :minimum) (JR/fget this :maximum))
            (do
            (JR/jreturn (GDTurret/jm_degrees_1 l_value))))
        (if (< (JR/fget this :minimum) (JR/fget this :maximum))
            (do
            (JR/jreturn (max (JR/fget this :minimum) (min (JR/fget this :maximum) l_value)))))
        l_value)))
(JR/signature 'GDTurret :jm_limit_1 "D" 'jm_limit_1)

    
(defn jm_target_3 [this p_anyType p_x p_y]
  (let [ l_anyType p_anyType l_x p_x l_y p_y l_direction (volatile! nil)]
        (vreset! l_direction (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (- l_y (double (JR/c2i (JR/invoke l_anyType :jm_Y_0))))) (double (- l_x (double (JR/c2i (JR/invoke l_anyType :jm_X_0)))))))))
        (JR/add (JR/fget this :origin) (GDTurret/jm_degrees_1 (- @l_direction (JR/fget this :origin))))))
(JR/signature 'GDTurret :jm_target_3 "Lorg/allbinary/game/layout/GDObject;DD" 'jm_target_3)

    
(defn jm_angle_0 [this]
  (let []
        (JR/fget this :angle)))

    
(defn jm_moving_0 [this]
  (let []
        (JR/fget this :moved)))

    
(defn jm_moveClockwise_0 [this]
  (let []
        (JR/fset this :clockwise true)))

    
(defn jm_moveCounterClockwise_0 [this]
  (let []
        (JR/fset this :counterClockwise true)))

    
(defn jm_moveToward_4 [this p_anyType p_x p_y p_margin]
  (let [ l_anyType p_anyType l_x p_x l_y p_y l_margin p_margin l_target (volatile! nil)]
        (vreset! l_target (GDTurret/jm_target_3 this l_anyType l_x l_y))
        (if (< (JR/fget this :minimum) (JR/fget this :maximum))
            (do
            (if (> (JR/fget this :angle) (JR/add @l_target l_margin))
                (do
                (GDTurret/jm_moveCounterClockwise_0 this)))
            (if (< (JR/fget this :angle) (- @l_target l_margin))
                (do
                (GDTurret/jm_moveClockwise_0 this))))
            (if (== (JR/fget this :minimum) (JR/fget this :maximum))
            (do
            (if (< (GDTurret/jm_degrees_1 (- (JR/add 180.0 @l_target) (JR/fget this :angle))) (- 180.0 l_margin))
                (do
                (GDTurret/jm_moveCounterClockwise_0 this)))
            (if (< (GDTurret/jm_degrees_1 (- (JR/add 180.0 (JR/fget this :angle)) @l_target)) (- 180.0 l_margin))
                (do
                (GDTurret/jm_moveClockwise_0 this))))))))
(JR/signature 'GDTurret :jm_moveToward_4 "Lorg/allbinary/game/layout/GDObject;DDD" 'jm_moveToward_4)

    
(defn jm_aimToward_3 [this p_layer p_x p_y]
  (let [ l_layer p_layer l_x p_x l_y p_y]
        (GDTurret/jm_aim_2 this l_layer (GDTurret/jm_target_3 this (JR/fget l_layer :gdObject) l_x l_y))))
(JR/signature 'GDTurret :jm_aimToward_3 "Lorg/allbinary/game/layer/GDGameLayer;DD" 'jm_aimToward_3)

    
(defn jm_aim_2 [this p_layer p_value]
  (let [ l_layer p_layer l_value p_value]
        (JR/fset this :angle (GDTurret/jm_limit_1 this l_value))
        (if (JR/fget this :rotate)
            (do
            (JR/invoke (JR/fget l_layer :gdObject) :jm_setAngle_2 (JR/i16 (JR/d2i (JR/fget this :angle))) l_layer)))))
(JR/signature 'GDTurret :jm_aim_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_aim_2)

    
(defn jm_step_2 [this p_layer p_elapsedMillis]
  (let [ l_layer p_layer l_elapsedMillis p_elapsedMillis l_seconds (volatile! nil)]
        (vreset! l_seconds (/ (double (double (JR/c2i l_elapsedMillis))) 1000.0))
        (if (= (JR/fget this :clockwise) (JR/fget this :counterClockwise))
            (do
            (if (> (JR/fget this :speed) 0.0)
                (do
                (JR/fset this :speed (max 0 (- (JR/fget this :speed) (* (JR/fget this :deceleration) @l_seconds)))))
                (if (< (JR/fget this :speed) 0.0)
                (do
                (JR/fset this :speed (min 0 (JR/add (JR/fget this :speed) (* (JR/fget this :deceleration) @l_seconds))))))))
            (do
            (JR/fset this :speed (JR/add (JR/fget this :speed) (* (if (JR/fget this :clockwise) (JR/fget this :acceleration) (- (JR/fget this :acceleration))) @l_seconds)))
            (JR/fset this :speed (max (- (JR/fget this :speedMax)) (min (JR/fget this :speedMax) (JR/fget this :speed))))))
        (GDTurret/jm_aim_2 this l_layer (JR/add (JR/fget this :angle) (* (JR/fget this :speed) @l_seconds)))
        (JR/fset this :moved (not (== (JR/fget this :speed) 0.0)))
        (JR/fset this :clockwise false)
        (JR/fset this :counterClockwise false)))
(JR/signature 'GDTurret :jm_step_2 "Lorg/allbinary/game/layer/GDGameLayer;J" 'jm_step_2)



