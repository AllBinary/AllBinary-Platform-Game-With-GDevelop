;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
(ns GDEventForces)

(JR/register 'GDEventForces nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :motions nil)
    (JR/fset this :motions (JR/jvm-new java.util.WeakHashMap))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDEventForces)] (jinit_0 o) o))

    
(defn jm_setVelocity_3 [this p_layer p_x p_y]
  (let [ l_layer p_layer l_x p_x l_y p_y l_motion (volatile! nil)]
        (vreset! l_motion (GDEventForces_Motion/jnew_0))
        (JR/fset @l_motion :vx l_x)
        (JR/fset @l_motion :vy l_y)
        (JR/invoke (JR/fget this :motions) :jm_put_2 (JR/fget l_layer :gdObject) @l_motion)))
(JR/signature 'GDEventForces :jm_setVelocity_3 "Lorg/allbinary/game/layer/GDGameLayer;DD" 'jm_setVelocity_3)

    
(defn jm_add_3 [this p_layer p_degrees p_speed]
  (let [ l_layer p_layer l_degrees p_degrees l_speed p_speed l_motion (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :motions) :jm_containsKey_1 (JR/fget l_layer :gdObject)))
            (do
            (JR/invoke (JR/fget this :motions) :jm_put_2 (JR/fget l_layer :gdObject) (GDEventForces_Motion/jnew_0))))
        (vreset! l_motion (JR/invoke (JR/fget this :motions) :jm_get_1 (JR/fget l_layer :gdObject)))
        (JR/fset @l_motion :vx (JR/add (JR/fget @l_motion :vx) (* (java.lang.Math/cos (double (java.lang.Math/toRadians (double l_degrees)))) l_speed)))
        (JR/fset @l_motion :vy (JR/add (JR/fget @l_motion :vy) (* (java.lang.Math/sin (double (java.lang.Math/toRadians (double l_degrees)))) l_speed)))))
(JR/signature 'GDEventForces :jm_add_3 "Lorg/allbinary/game/layer/GDGameLayer;DD" 'jm_add_3)

    
(defn jm_speed_1 [this p_layer]
  (let [ l_layer p_layer l_motion (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :motions) :jm_containsKey_1 (JR/fget l_layer :gdObject)))
            (do
            (JR/jreturn 0.0)))
        (vreset! l_motion (JR/invoke (JR/fget this :motions) :jm_get_1 (JR/fget l_layer :gdObject)))
        (java.lang.Math/hypot (double (JR/fget @l_motion :vx)) (double (JR/fget @l_motion :vy))))))
(JR/signature 'GDEventForces :jm_speed_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_speed_1)

    
(defn jm_angle_1 [this p_layer]
  (let [ l_layer p_layer l_motion (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :motions) :jm_containsKey_1 (JR/fget l_layer :gdObject)))
            (do
            (JR/jreturn (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_ForceAngle_0))))))
        (vreset! l_motion (JR/invoke (JR/fget this :motions) :jm_get_1 (JR/fget l_layer :gdObject)))
        (rem (JR/add 360.0 (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (JR/fget @l_motion :vy)) (double (JR/fget @l_motion :vx)))))) 360.0))))
(JR/signature 'GDEventForces :jm_angle_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_angle_1)

    
(defn jm_reflectNormal_3 [this p_layer p_nx p_ny]
  (let [ l_layer p_layer l_nx p_nx l_ny p_ny l_motion (volatile! nil) l_dot (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :motions) :jm_containsKey_1 (JR/fget l_layer :gdObject)))
            (do
            (JR/jreturn)))
        (vreset! l_motion (JR/invoke (JR/fget this :motions) :jm_get_1 (JR/fget l_layer :gdObject)))
        (vreset! l_dot (JR/add (* (JR/fget @l_motion :vx) l_nx) (* (JR/fget @l_motion :vy) l_ny)))
        (if (>= @l_dot 0.0)
            (do
            (JR/jreturn)))
        (JR/fset @l_motion :vx (- (JR/fget @l_motion :vx) (* (* 2.0 @l_dot) l_nx)))
        (JR/fset @l_motion :vy (- (JR/fget @l_motion :vy) (* (* 2.0 @l_dot) l_ny)))
        (JR/fset @l_motion :xFraction 0)
        (JR/fset @l_motion :yFraction 0))))
(JR/signature 'GDEventForces :jm_reflectNormal_3 "Lorg/allbinary/game/layer/GDGameLayer;DD" 'jm_reflectNormal_3)

    
(defn jm_reflect_3 [this p_layer p_horizontal p_sign]
  (let [ l_layer p_layer l_horizontal p_horizontal l_sign p_sign l_motion (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :motions) :jm_containsKey_1 (JR/fget l_layer :gdObject)))
            (do
            (JR/jreturn)))
        (vreset! l_motion (JR/invoke (JR/fget this :motions) :jm_get_1 (JR/fget l_layer :gdObject)))
        (if l_horizontal
            (do
            (JR/fset @l_motion :vx (* l_sign (abs (JR/fget @l_motion :vx))))
            (JR/fset @l_motion :xFraction 0))
            (do
            (JR/fset @l_motion :vy (* l_sign (abs (JR/fget @l_motion :vy))))
            (JR/fset @l_motion :yFraction 0))))))
(JR/signature 'GDEventForces :jm_reflect_3 "Lorg/allbinary/game/layer/GDGameLayer;ZI" 'jm_reflect_3)

    
(defn jm_stop_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :motions) :jm_remove_1 (JR/fget l_layer :gdObject))
        (JR/invoke l_layer :jm_StopForce_0)))
(JR/signature 'GDEventForces :jm_stop_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_stop_1)

    
(defn jm_impulse_4 [this p_layer p_degrees p_speed p_elapsed]
  (let [ l_layer p_layer l_degrees p_degrees l_speed p_speed l_elapsed p_elapsed l_motion (volatile! nil) l_distance (volatile! nil)](JR/method
        (if (or (<= l_elapsed 0) (JR/invoke l_layer :jm_isDestroyed_0))
            (do
            (JR/jreturn)))
        (if (not (JR/invoke (JR/fget this :motions) :jm_containsKey_1 (JR/fget l_layer :gdObject)))
            (do
            (JR/invoke (JR/fget this :motions) :jm_put_2 (JR/fget l_layer :gdObject) (GDEventForces_Motion/jnew_0))))
        (vreset! l_motion (JR/invoke (JR/fget this :motions) :jm_get_1 (JR/fget l_layer :gdObject)))
        (vreset! l_distance (/ (double (* l_speed (double (JR/c2i l_elapsed)))) 1000.0))
        (GDEventForces/jm_advance_5 this l_layer @l_motion (* (java.lang.Math/cos (double (java.lang.Math/toRadians (double l_degrees)))) @l_distance) (* (java.lang.Math/sin (double (java.lang.Math/toRadians (double l_degrees)))) @l_distance) l_elapsed))))
(JR/signature 'GDEventForces :jm_impulse_4 "Lorg/allbinary/game/layer/GDGameLayer;DDJ" 'jm_impulse_4)

    
(defn jm_component_3 [this p_layer p_horizontal p_frame]
  (let [ l_layer p_layer l_horizontal p_horizontal l_frame p_frame l_motion (volatile! nil) l_base (volatile! nil)](JR/method
        (vreset! l_motion (JR/invoke (JR/fget this :motions) :jm_get_1 (JR/fget l_layer :gdObject)))
        (if (nil? @l_motion)
            (do
            (JR/jreturn 0.0)))
        (vreset! l_base (if l_horizontal (JR/fget @l_motion :vx) (JR/fget @l_motion :vy)))
        (if (not (== (JR/fget @l_motion :impulseFrame) l_frame))
            (do
            (JR/jreturn @l_base)))
        (JR/add @l_base (if l_horizontal (JR/fget @l_motion :frameX) (JR/fget @l_motion :frameY))))))
(JR/signature 'GDEventForces :jm_component_3 "Lorg/allbinary/game/layer/GDGameLayer;ZJ" 'jm_component_3)

    
(defn jm_impulseXY_4 [this p_layer p_vx p_vy p_elapsed]
  (let [ l_layer p_layer l_vx p_vx l_vy p_vy l_elapsed p_elapsed]
        (GDEventForces/jm_moveBy_4 this l_layer (/ (double (* l_vx (double (JR/c2i l_elapsed)))) 1000.0) (/ (double (* l_vy (double (JR/c2i l_elapsed)))) 1000.0) l_elapsed)))
(JR/signature 'GDEventForces :jm_impulseXY_4 "Lorg/allbinary/game/layer/GDGameLayer;DDJ" 'jm_impulseXY_4)

    
(defn jm_impulseXY_5 [this p_layer p_vx p_vy p_elapsed p_frame]
  (let [ l_layer p_layer l_vx p_vx l_vy p_vy l_elapsed p_elapsed l_frame p_frame l_motion (volatile! nil)]
        (GDEventForces/jm_impulseXY_4 this l_layer l_vx l_vy l_elapsed)
        (vreset! l_motion (JR/invoke (JR/fget this :motions) :jm_get_1 (JR/fget l_layer :gdObject)))
        (if (not (== (JR/fget @l_motion :impulseFrame) l_frame))
            (do
            (JR/fset @l_motion :frameX 0)
            (JR/fset @l_motion :frameY 0)
            (JR/fset @l_motion :impulseFrame l_frame)))
        (JR/fset @l_motion :frameX (JR/add (JR/fget @l_motion :frameX) l_vx))
        (JR/fset @l_motion :frameY (JR/add (JR/fget @l_motion :frameY) l_vy))))
(JR/signature 'GDEventForces :jm_impulseXY_5 "Lorg/allbinary/game/layer/GDGameLayer;DDJJ" 'jm_impulseXY_5)

    
(defn jm_moveBy_4 [this p_layer p_dx p_dy p_elapsed]
  (let [ l_layer p_layer l_dx p_dx l_dy p_dy l_elapsed p_elapsed]
        (if (not (JR/invoke (JR/fget this :motions) :jm_containsKey_1 (JR/fget l_layer :gdObject)))
            (do
            (JR/invoke (JR/fget this :motions) :jm_put_2 (JR/fget l_layer :gdObject) (GDEventForces_Motion/jnew_0))))
        (GDEventForces/jm_advance_5 this l_layer (JR/invoke (JR/fget this :motions) :jm_get_1 (JR/fget l_layer :gdObject)) l_dx l_dy l_elapsed)))
(JR/signature 'GDEventForces :jm_moveBy_4 "Lorg/allbinary/game/layer/GDGameLayer;DDJ" 'jm_moveBy_4)

    
(defn jm_rotate_2 [this p_layer p_degrees]
  (let [ l_layer p_layer l_degrees p_degrees l_motion (volatile! nil) l_turn (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :motions) :jm_containsKey_1 (JR/fget l_layer :gdObject)))
            (do
            (JR/invoke (JR/fget this :motions) :jm_put_2 (JR/fget l_layer :gdObject) (GDEventForces_Motion/jnew_0))))
        (vreset! l_motion (JR/invoke (JR/fget this :motions) :jm_get_1 (JR/fget l_layer :gdObject)))
        (JR/fset @l_motion :angleFraction (JR/add (JR/fget @l_motion :angleFraction) l_degrees))
        (vreset! l_turn (JR/i32 (java.lang.Math/round (double (JR/fget @l_motion :angleFraction)))))
        (JR/fset @l_motion :angleFraction (- (JR/fget @l_motion :angleFraction) @l_turn))
        (if (not (== @l_turn 0))
            (do
            (JR/invoke (JR/fget l_layer :gdObject) :jm_setAngle_2 (JR/i16 (unchecked-int (unchecked-add (JR/invoke (JR/fget l_layer :gdObject) :jm_Angle_0) @l_turn))) l_layer)))))
(JR/signature 'GDEventForces :jm_rotate_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_rotate_2)

    
(defn jm_advance_5 [this p_layer p_motion p_x p_y p_elapsed]
  (let [ l_layer p_layer l_motion p_motion l_x p_x l_y p_y l_elapsed p_elapsed l_dx (volatile! nil) l_dy (volatile! nil)]
        (JR/fset l_motion :xFraction (JR/add (JR/fget l_motion :xFraction) l_x))
        (JR/fset l_motion :yFraction (JR/add (JR/fget l_motion :yFraction) l_y))
        (vreset! l_dx (JR/i32 (java.lang.Math/round (double (JR/fget l_motion :xFraction)))))
        (vreset! l_dy (JR/i32 (java.lang.Math/round (double (JR/fget l_motion :yFraction)))))
        (JR/fset l_motion :xFraction (- (JR/fget l_motion :xFraction) @l_dx))
        (JR/fset l_motion :yFraction (- (JR/fget l_motion :yFraction) @l_dy))
        (JR/invoke l_layer :jm_setPosition_3 (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getXP_0) @l_dx)) (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getYP_0) @l_dy)) (JR/invoke l_layer :jm_getZP_0))
        (JR/invoke l_layer :jm_updateGDObject_1 l_elapsed)))
(JR/signature 'GDEventForces :jm_advance_5 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDEventForces$Motion;DDJ" 'jm_advance_5)

    
(defn jm_step_2 [this p_layers p_elapsed]
  (let [ l_layers p_layers l_elapsed p_elapsed l_layer (volatile! nil) l_motion (volatile! nil) l_i (volatile! nil)](JR/method
        (if (<= l_elapsed 0)
            (do
            (JR/jreturn)))
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/invoke l_layers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_i))
            (if (or (not (JR/invoke (JR/fget this :motions) :jm_containsKey_1 (JR/fget @l_layer :gdObject))) (JR/invoke @l_layer :jm_isDestroyed_0))
                (do
                (JR/jcontinue)))
            (vreset! l_motion (JR/invoke (JR/fget this :motions) :jm_get_1 (JR/fget @l_layer :gdObject)))
            (GDEventForces/jm_advance_5 this @l_layer @l_motion (/ (double (unchecked-multiply (JR/fget @l_motion :vx) l_elapsed)) 1000.0) (/ (double (unchecked-multiply (JR/fget @l_motion :vy) l_elapsed)) 1000.0) l_elapsed))))))
(JR/signature 'GDEventForces :jm_step_2 "Lorg/allbinary/util/BasicArrayList;J" 'jm_step_2)

    
(defn jm_reset_0 [this]
  (let []
        (JR/invoke (JR/fget this :motions) :jm_clear_0)))


(ns GDEventForces_Motion)

(JR/register 'GDEventForces_Motion nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :vx 0.0)
  (JR/fdefault this :vy 0.0)
  (JR/fdefault this :xFraction 0.0)
  (JR/fdefault this :yFraction 0.0)
  (JR/fdefault this :angleFraction 0.0)
  (JR/fdefault this :impulseFrame 0)
  (JR/fdefault this :frameX 0.0)
  (JR/fdefault this :frameY 0.0)
        (JR/fset this :impulseFrame (unchecked-int (unchecked-negate (JR/c2i 1))))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDEventForces_Motion)] (jinit_0 o) o))



