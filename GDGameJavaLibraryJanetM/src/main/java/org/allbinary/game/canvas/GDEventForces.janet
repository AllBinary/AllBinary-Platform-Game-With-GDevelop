# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/WeakHashMap :as WeakHashMap)
(import ../../../../java/lang/Math :as Math)

# Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
# Java class GDEventForces
(var jproto nil)
(var jnew_0 nil)
(var jm_setVelocity nil)
(var jm_add nil)
(var jm_speed nil)
(var jm_angle nil)
(var jm_reflectNormal nil)
(var jm_reflect nil)
(var jm_stop nil)
(var jm_impulse nil)
(var jm_component nil)
(var jm_impulseXY_4 nil)
(var jm_impulseXY_5 nil)
(var jm_moveBy nil)
(var jm_rotate nil)
(var jm_advance nil)
(var jm_step nil)
(var jm_reset nil)
(JR/aliasClass (curenv) "GDEventForces/")
(var Motion/jproto nil)
(var Motion/jnew_0 nil)

# Java member class Motion
(def- jenv_Motion (make-env (curenv)))
(each jform '[
# Java class Motion
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Motion" :jname "org.allbinary.game.canvas.Motion" :f_vx 0.0 :f_vy 0.0 :f_xFraction 0.0 :f_yFraction 0.0 :f_angleFraction 0.0 :f_impulseFrame 0 :f_frameX 0.0 :f_frameY 0.0} jproto))
        
        
        
        
        
        (put this :f_impulseFrame (JR/i32 (- 1)))
        
        
    this))


(set jproto @{:java-type "Motion" :java-interfaces [] })

] (eval jform jenv_Motion))
(JR/mergeClass (curenv) jenv_Motion "Motion/")

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDEventForces" :jname "org.allbinary.game.canvas.GDEventForces" :f_motions nil} jproto))
    (put this :f_motions (WeakHashMap/jnew_0))
    this))

    
(set jm_setVelocity (fn jm_setVelocity [this _layer _x _y]
        (var _motion (Motion/jnew_0))
        (set (_motion :f_vx) _x)
        (set (_motion :f_vy) _y)
        (JR/invoke (this :f_motions) :jm_put (_layer :f_gdObject) _motion)))
    
(set jm_add (fn jm_add [this _layer _degrees _speed]
        (if (not (JR/invoke (this :f_motions) :jm_containsKey (_layer :f_gdObject)))
            (do
            (JR/invoke (this :f_motions) :jm_put (_layer :f_gdObject) (Motion/jnew_0))))
        (var _motion (JR/invoke (this :f_motions) :jm_get (_layer :f_gdObject)))
        (set (_motion :f_vx) (+ (_motion :f_vx) (* (math/cos (* _degrees (/ math/pi 180))) _speed)))
        (set (_motion :f_vy) (+ (_motion :f_vy) (* (math/sin (* _degrees (/ math/pi 180))) _speed)))))
    
(set jm_speed (fn jm_speed [this _layer]
        (if (not (JR/invoke (this :f_motions) :jm_containsKey (_layer :f_gdObject)))
            (do
            (break 0)))
        (var _motion (JR/invoke (this :f_motions) :jm_get (_layer :f_gdObject)))
        (break (JR/math_hypot (_motion :f_vx) (_motion :f_vy)))))
    
(set jm_angle (fn jm_angle [this _layer]
        (if (not (JR/invoke (this :f_motions) :jm_containsKey (_layer :f_gdObject)))
            (do
            (break (JR/invoke (_layer :f_gdObject) :jm_ForceAngle))))
        (var _motion (JR/invoke (this :f_motions) :jm_get (_layer :f_gdObject)))
        (break (% (+ 360 (* (math/atan2 (_motion :f_vy) (_motion :f_vx)) (/ 180 math/pi))) 360))))
    
(set jm_reflectNormal (fn jm_reflectNormal [this _layer _nx _ny]
        (if (not (JR/invoke (this :f_motions) :jm_containsKey (_layer :f_gdObject)))
            (do
            (break)))
        (var _motion (JR/invoke (this :f_motions) :jm_get (_layer :f_gdObject)))
        (var _dot (+ (* (_motion :f_vx) _nx) (* (_motion :f_vy) _ny)))
        (if (>= _dot 0)
            (do
            (break)))
        (set (_motion :f_vx) (- (_motion :f_vx) (* (* 2 _dot) _nx)))
        (set (_motion :f_vy) (- (_motion :f_vy) (* (* 2 _dot) _ny)))
        (set (_motion :f_xFraction) 0)
        (set (_motion :f_yFraction) 0)))
    
(set jm_reflect (fn jm_reflect [this _layer _horizontal _sign]
        (if (not (JR/invoke (this :f_motions) :jm_containsKey (_layer :f_gdObject)))
            (do
            (break)))
        (var _motion (JR/invoke (this :f_motions) :jm_get (_layer :f_gdObject)))
        (if _horizontal
            (do
            (set (_motion :f_vx) (* _sign (math/abs (_motion :f_vx))))
            (set (_motion :f_xFraction) 0))
            (do
            (set (_motion :f_vy) (* _sign (math/abs (_motion :f_vy))))
            (set (_motion :f_yFraction) 0)))))
    
(set jm_stop (fn jm_stop [this _layer]
        (JR/invoke (this :f_motions) :jm_remove (_layer :f_gdObject))
        (JR/invoke _layer :jm_StopForce)))
    
(set jm_impulse (fn jm_impulse [this _layer _degrees _speed _elapsed]
        (if (or (JR/lle _elapsed 0) (JR/invoke _layer :jm_isDestroyed))
            (do
            (break)))
        (if (not (JR/invoke (this :f_motions) :jm_containsKey (_layer :f_gdObject)))
            (do
            (JR/invoke (this :f_motions) :jm_put (_layer :f_gdObject) (Motion/jnew_0))))
        (var _motion (JR/invoke (this :f_motions) :jm_get (_layer :f_gdObject)))
        (var _distance (/ (* _speed (JR/l2d _elapsed)) 1000.0))
        (JR/invoke this :jm_advance _layer _motion (* (math/cos (* _degrees (/ math/pi 180))) _distance) (* (math/sin (* _degrees (/ math/pi 180))) _distance) _elapsed)))
    
(set jm_component (fn jm_component [this _layer _horizontal _frame]
        (var _motion (JR/invoke (this :f_motions) :jm_get (_layer :f_gdObject)))
        (if (nil? _motion)
            (do
            (break 0)))
        (var _base (if _horizontal (_motion :f_vx) (_motion :f_vy)))
        (if (not= (_motion :f_impulseFrame) _frame)
            (do
            (break _base)))
        (break (+ _base (if _horizontal (_motion :f_frameX) (_motion :f_frameY))))))
    
(set jm_impulseXY_4 (fn jm_impulseXY_4 [this _layer _vx _vy _elapsed]
        (JR/invoke this :jm_moveBy _layer (/ (* _vx (JR/l2d _elapsed)) 1000.0) (/ (* _vy (JR/l2d _elapsed)) 1000.0) _elapsed)))
    
(set jm_impulseXY_5 (fn jm_impulseXY_5 [this _layer _vx _vy _elapsed _frame]
        (JR/invoke this :jm_impulseXY _layer _vx _vy _elapsed)
        (var _motion (JR/invoke (this :f_motions) :jm_get (_layer :f_gdObject)))
        (if (not= (_motion :f_impulseFrame) _frame)
            (do
            (set (_motion :f_frameX) 0)
            (set (_motion :f_frameY) 0)
            (set (_motion :f_impulseFrame) _frame)))
        (set (_motion :f_frameX) (+ (_motion :f_frameX) _vx))
        (set (_motion :f_frameY) (+ (_motion :f_frameY) _vy))))
    
(set jm_moveBy (fn jm_moveBy [this _layer _dx _dy _elapsed]
        (if (not (JR/invoke (this :f_motions) :jm_containsKey (_layer :f_gdObject)))
            (do
            (JR/invoke (this :f_motions) :jm_put (_layer :f_gdObject) (Motion/jnew_0))))
        (JR/invoke this :jm_advance _layer (JR/invoke (this :f_motions) :jm_get (_layer :f_gdObject)) _dx _dy _elapsed)))
    
(set jm_rotate (fn jm_rotate [this _layer _degrees]
        (if (not (JR/invoke (this :f_motions) :jm_containsKey (_layer :f_gdObject)))
            (do
            (JR/invoke (this :f_motions) :jm_put (_layer :f_gdObject) (Motion/jnew_0))))
        (var _motion (JR/invoke (this :f_motions) :jm_get (_layer :f_gdObject)))
        (set (_motion :f_angleFraction) (+ (_motion :f_angleFraction) _degrees))
        (var _turn (JR/l2i (JR/javaRound (_motion :f_angleFraction) false)))
        (set (_motion :f_angleFraction) (- (_motion :f_angleFraction) _turn))
        (if (not= _turn 0)
            (do
            (JR/invoke (_layer :f_gdObject) :jm_setAngle (JR/i16 (JR/i32 (+ (JR/invoke (_layer :f_gdObject) :jm_Angle) _turn))) _layer)))))
    
(set jm_advance (fn jm_advance [this _layer _motion _x _y _elapsed]
        (set (_motion :f_xFraction) (+ (_motion :f_xFraction) _x))
        (set (_motion :f_yFraction) (+ (_motion :f_yFraction) _y))
        (var _dx (JR/l2i (JR/javaRound (_motion :f_xFraction) false)))
        (var _dy (JR/l2i (JR/javaRound (_motion :f_yFraction) false)))
        (set (_motion :f_xFraction) (- (_motion :f_xFraction) _dx))
        (set (_motion :f_yFraction) (- (_motion :f_yFraction) _dy))
        (JR/invoke _layer :jm_setPosition (JR/i32 (+ (JR/invoke _layer :jm_getXP) _dx)) (JR/i32 (+ (JR/invoke _layer :jm_getYP) _dy)) (JR/invoke _layer :jm_getZP))
        (JR/invoke _layer :jm_updateGDObject _elapsed)))
    
(set jm_step (fn jm_step [this _layers _elapsed]
    (label jreturn
        (if (JR/lle _elapsed 0)
            (do
            (return jreturn)))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _layers :jm_size))
                (while true
            (var _layer (JR/invoke _layers :jm_get _i))
            (if (or (not (JR/invoke (this :f_motions) :jm_containsKey (_layer :f_gdObject))) (JR/invoke _layer :jm_isDestroyed))
                (do
                (break)))
            (var _motion (JR/invoke (this :f_motions) :jm_get (_layer :f_gdObject)))
            (JR/invoke this :jm_advance _layer _motion (/ (* (_motion :f_vx) (JR/l2d _elapsed)) 1000.0) (/ (* (_motion :f_vy) (JR/l2d _elapsed)) 1000.0) _elapsed) (break))
                (do (set _i (JR/i32 (+ _i 1)))))))))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_motions) :jm_clear)))

(set jproto @{:java-type "GDEventForces" :java-interfaces [] :jm_setVelocity jm_setVelocity :types_jm_setVelocity_3 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" ]  :jm_setVelocity_3 jm_setVelocity :jm_add jm_add :types_jm_add_3 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" ]  :jm_add_3 jm_add :jm_speed jm_speed :types_jm_speed_1 ["Any" "GDGameLayer" ]  :jm_speed_1 jm_speed :jm_angle jm_angle :types_jm_angle_1 ["Any" "GDGameLayer" ]  :jm_angle_1 jm_angle :jm_reflectNormal jm_reflectNormal :types_jm_reflectNormal_3 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" ]  :jm_reflectNormal_3 jm_reflectNormal :jm_reflect jm_reflect :types_jm_reflect_3 ["Any" "GDGameLayer" "BOOLEAN" "INT" ]  :jm_reflect_3 jm_reflect :jm_stop jm_stop :types_jm_stop_1 ["Any" "GDGameLayer" ]  :jm_stop_1 jm_stop :jm_impulse jm_impulse :types_jm_impulse_4 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "LONG" ]  :jm_impulse_4 jm_impulse :jm_component jm_component :types_jm_component_3 ["Any" "GDGameLayer" "BOOLEAN" "LONG" ]  :jm_component_3 jm_component :jm_impulseXY_4 jm_impulseXY_4 :types_jm_impulseXY_4 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "LONG" ]  :jm_impulseXY_5 jm_impulseXY_5 :types_jm_impulseXY_5 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "LONG" "LONG" ]  :jm_moveBy jm_moveBy :types_jm_moveBy_4 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "LONG" ]  :jm_moveBy_4 jm_moveBy :jm_rotate jm_rotate :types_jm_rotate_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_rotate_2 jm_rotate :jm_advance jm_advance :types_jm_advance_5 ["Any" "GDGameLayer" "Motion" "DOUBLE" "DOUBLE" "LONG" ]  :jm_advance_5 jm_advance :jm_step jm_step :types_jm_step_2 ["Any" "BasicArrayList" "LONG" ]  :jm_step_2 jm_step :jm_reset jm_reset :jm_reset_0 jm_reset})


