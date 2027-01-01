;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Fixed-step ground and air motion on a Tiled polygon profile. 
(ns GDHedgehogMotion)

(JR/register 'GDHedgehogMotion nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :bodies nil)
    (JR/fset this :bodies (JR/jvm-new java.util.IdentityHashMap))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDHedgehogMotion)] (jinit_0 o) o))

    
(defn jm_body_1 [this p_layer]
  (let [ l_layer p_layer]
        (if (not (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget this :bodies) :jm_put_2 l_layer (GDHedgehogMotion_Body/jnew_1 l_layer))))
        (JR/invoke (JR/fget this :bodies) :jm_get_1 l_layer)))
(JR/signature 'GDHedgehogMotion :jm_body_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_body_1)

    
(defn jm_reset_0 [this]
  (let []
        (JR/invoke (JR/fget this :bodies) :jm_clear_0)))

    
(defn jm_control_2 [this p_layer p_control]
  (let [ l_layer p_layer l_control p_control l_body (volatile! nil)]
        (vreset! l_body (GDHedgehogMotion/jm_body_1 this l_layer))
        (if (JR/sequals "Left" l_control)
            (do
            (JR/fset @l_body :left true))
            (if (JR/sequals "Right" l_control)
            (do
            (JR/fset @l_body :right true))
            (if (JR/sequals "Jump" l_control)
            (do
            (JR/fset @l_body :jump true)))))))
(JR/signature 'GDHedgehogMotion :jm_control_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_control_2)

    
(defn jm_approach_3 [p_value p_target p_change]
  (let [this nil l_value p_value l_target p_target l_change p_change]
        (if (< l_value l_target) (min l_target (JR/add l_value l_change)) (max l_target (- l_value l_change)))))

    
(defn jm_step_17 [this p_layer p_state p_profile p_milliseconds p_name p_controls p_gravity p_jump p_maxSpeed p_fallLimit p_acceleration p_airAcceleration p_friction p_braking p_jumpReducer p_originToFoot p_sensor]
  (let [ l_layer p_layer l_state p_state l_profile p_profile l_milliseconds p_milliseconds l_name p_name l_controls p_controls l_gravity p_gravity l_jump p_jump l_maxSpeed p_maxSpeed l_fallLimit p_fallLimit l_acceleration p_acceleration l_airAcceleration p_airAcceleration l_friction p_friction l_braking p_braking l_jumpReducer p_jumpReducer l_originToFoot p_originToFoot l_sensor p_sensor l_body (volatile! nil) l_anyType (volatile! nil) l_foot (volatile! nil) l_direction (volatile! nil) l_steps (volatile! nil) l_dt (volatile! nil) l_bottom (volatile! nil) l_rate (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_snap (volatile! nil) l_surface (volatile! nil) l_i (volatile! nil) l_prefix (volatile! nil)]
        (vreset! l_body (GDHedgehogMotion/jm_body_1 this l_layer))
        (vreset! l_anyType (JR/fget l_layer :gdObject))
        (vreset! l_foot (double (JR/c2i (JR/fget @l_anyType :height))))
        (if l_controls
            (do
            (JR/fset @l_body :left (or (JR/fget @l_body :left) (JR/invoke l_state :jm_held_1 "Left")))
            (JR/fset @l_body :right (or (JR/fget @l_body :right) (JR/invoke l_state :jm_held_1 "Right")))
            (JR/fset @l_body :jump (or (JR/fget @l_body :jump) (JR/invoke l_state :jm_held_1 "Space")))))
        (if (or (not (JR/eq (java.lang.Math/round (double (JR/fget @l_body :x))) (JR/invoke l_layer :jm_getXP_0))) (not (JR/eq (java.lang.Math/round (double (JR/fget @l_body :y))) (JR/invoke l_layer :jm_getYP_0))))
            (do
            (JR/fset @l_body :x (JR/invoke l_layer :jm_getXP_0))
            (JR/fset @l_body :y (JR/invoke l_layer :jm_getYP_0))
            (JR/fset @l_body :grounded false)))
        (if (not (JR/fget @l_body :placed))
            (do
            (JR/fset @l_body :y (- (JR/fget @l_body :y) (- @l_foot l_originToFoot)))
            (JR/fset @l_body :placed true)))
        (vreset! l_direction (unchecked-int (unchecked-subtract (if (JR/fget @l_body :right) 1 0) (if (JR/fget @l_body :left) 1 0))))
        (if (and (and (not (JR/fget @l_body :jump)) (JR/fget @l_body :previousJump)) (< (JR/fget @l_body :vy) (* (- l_jump) l_jumpReducer)))
            (do
            (JR/fset @l_body :vy (* (- l_jump) l_jumpReducer))))
        (vreset! l_steps (max 1 (JR/d2i (java.lang.Math/ceil (double (/ (double (min 100 l_milliseconds)) 8.0))))))
        (vreset! l_dt (JR/div (* (min 100 l_milliseconds) 0.001) @l_steps))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i @l_steps) (do (JR/vinc l_i 1 :int false))
            (vreset! l_bottom (JR/add (JR/fget @l_body :y) @l_foot))
            (vreset! l_rate (if (JR/fget @l_body :grounded) (if (== @l_direction 0) l_friction (if (< (* (JR/fget @l_body :vx) @l_direction) 0) l_braking l_acceleration)) l_airAcceleration))
            (if (or (not (== @l_direction 0)) (JR/fget @l_body :grounded))
                (do
                (JR/fset @l_body :vx (GDHedgehogMotion/jm_approach_3 (JR/fget @l_body :vx) (* (double (JR/c2i @l_direction)) l_maxSpeed) (* @l_rate @l_dt)))))
            (if (and (and (JR/fget @l_body :grounded) (JR/fget @l_body :jump)) (not (JR/fget @l_body :previousJump)))
                (do
                (JR/fset @l_body :vy (- l_jump))
                (JR/fset @l_body :grounded false)))
            (vreset! l_dx (* (JR/fget @l_body :vx) @l_dt))
            (JR/fset @l_body :x (JR/add (JR/fget @l_body :x) @l_dx))
            (JR/fset @l_body :vy (min l_fallLimit (JR/add (JR/fget @l_body :vy) (* l_gravity @l_dt))))
            (vreset! l_dy (* (JR/fget @l_body :vy) @l_dt))
            (vreset! l_snap (if (JR/fget @l_body :grounded) (max 3 (JR/add (abs @l_dx) 1)) 1))
            (vreset! l_surface (JR/invoke l_profile :jm_support_4 (JR/add (JR/fget @l_body :x) l_sensor) @l_bottom @l_snap (max @l_snap @l_dy)))
            (if (and (>= (JR/fget @l_body :vy) 0) (java.lang.Double/isFinite @l_surface))
                (do
                (JR/fset @l_body :y (- @l_surface @l_foot))
                (JR/fset @l_body :vy 0)
                (JR/fset @l_body :grounded true))
                (do
                (JR/fset @l_body :grounded false)
                (JR/fset @l_body :y (JR/add (JR/fget @l_body :y) @l_dy))))))
        (JR/invoke @l_anyType :jm_setX_1 (JR/i32 (java.lang.Math/round (double (JR/fget @l_body :x)))))
        (JR/invoke @l_anyType :jm_setY_1 (JR/i32 (java.lang.Math/round (double (JR/fget @l_body :y)))))
        (JR/invoke l_layer :jm_updatePosition_0)
        (vreset! l_prefix (str (JR/s (str (JR/s "__behavior.") (JR/s l_name))) (JR/s ".")))
        (JR/invoke (JR/fget l_state :variables) :jm_set_3 @l_anyType (str (JR/s @l_prefix) (JR/s "GroundSpeed")) (JR/fget @l_body :vx))
        (JR/invoke (JR/fget l_state :variables) :jm_set_3 @l_anyType (str (JR/s @l_prefix) (JR/s "SpeedX")) (JR/fget @l_body :vx))
        (JR/invoke (JR/fget l_state :variables) :jm_set_3 @l_anyType (str (JR/s @l_prefix) (JR/s "SpeedY")) (JR/fget @l_body :vy))
        (JR/invoke (JR/fget l_state :variables) :jm_set_3 @l_anyType (str (JR/s @l_prefix) (JR/s "IsOnFloor")) (JR/fget @l_body :grounded))
        (JR/invoke (JR/fget l_state :variables) :jm_set_3 @l_anyType (str (JR/s @l_prefix) (JR/s "IsJumping")) (and (not (JR/fget @l_body :grounded)) (< (JR/fget @l_body :vy) 0)))
        (JR/invoke (JR/fget l_state :variables) :jm_set_3 @l_anyType (str (JR/s @l_prefix) (JR/s "IsLeftKeyPressed")) (JR/fget @l_body :left))
        (JR/invoke (JR/fget l_state :variables) :jm_set_3 @l_anyType (str (JR/s @l_prefix) (JR/s "IsRightKeyPressed")) (JR/fget @l_body :right))
        (JR/fset @l_body :previousJump (JR/fget @l_body :jump))
        (JR/fset @l_body :left false)
        (JR/fset @l_body :right false)
        (JR/fset @l_body :jump false)))
(JR/signature 'GDHedgehogMotion :jm_step_17 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/canvas/GDHedgehogMotion$Profile;JLjava/lang/String;ZDDDDDDDDDDD" 'jm_step_17)


(ns GDHedgehogMotion_Body)

(JR/register 'GDHedgehogMotion_Body nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :x 0.0)
  (JR/fdefault this :y 0.0)
  (JR/fdefault this :vx 0.0)
  (JR/fdefault this :vy 0.0)
  (JR/fdefault this :grounded false)
  (JR/fdefault this :placed false)
  (JR/fdefault this :left false)
  (JR/fdefault this :right false)
  (JR/fdefault this :jump false)
  (JR/fdefault this :previousJump false)
  this)

        
(defn jinit_1 [this p_layer]
  (let [ l_layer p_layer]
    nil (jinitfields this)
            (JR/fset this :x (double (JR/c2i (JR/invoke l_layer :jm_getXP_0))))
            (JR/fset this :y (double (JR/c2i (JR/invoke l_layer :jm_getYP_0)))))
  this)

(defn jnew_1 [p_layer ]
  (let [o (JR/alloc 'GDHedgehogMotion_Body)] (jinit_1 o p_layer) o))


(ns GDHedgehogMotion_Profile)

(JR/register 'GDHedgehogMotion_Profile nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :edges nil)
        (JR/fset this :edges (JR/jvm-new java.util.ArrayList))
  this)

        
(defn jinit_1 [this p_encoded]
  (let [ l_encoded p_encoded l_index (volatile! nil) l_edge (volatile! nil) l_end (volatile! nil) l_i (volatile! nil)]
    nil (jinitfields this)
            (vreset! l_index 0)
            (JR/jwhile false false (< @l_index (JR/slength l_encoded))
                (vreset! l_edge (JR/anew "INT" 1 4))
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i (JR/alen @l_edge)) (do (JR/vinc l_i 1 :int false))
                    (vreset! l_end (JR/invoke l_encoded :jm_indexOf_2 \, @l_index))
                    (JR/aset* @l_edge @l_i (java.lang.Integer/parseInt (JR/invoke l_encoded :jm_substring_2 @l_index @l_end)))
                    (vreset! l_index (unchecked-int (unchecked-add @l_end 1)))))
                (JR/invoke (JR/fget this :edges) :jm_add_1 @l_edge)))
  this)

(defn jnew_1 [p_encoded ]
  (let [o (JR/alloc 'GDHedgehogMotion_Profile)] (jinit_1 o p_encoded) o))

        
(defn jm_support_4 [this p_x p_bottom p_above p_below]
  (let [ l_x p_x l_bottom p_bottom l_above p_above l_below p_below l_nearest (volatile! nil) l_edge (volatile! nil) l_y (volatile! nil) l_i (volatile! nil)]
            (vreset! l_nearest java.lang.Double/POSITIVE_INFINITY)
            (do (vreset! l_i 0)
                (JR/jfor false true (< @l_i (JR/invoke (JR/fget this :edges) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_edge (JR/invoke (JR/fget this :edges) :jm_get_1 @l_i))
                (if (or (< l_x (double (JR/c2i (JR/aget* @l_edge 0)))) (>= l_x (double (JR/c2i (JR/aget* @l_edge 2)))))
                    (do
                    (JR/jcontinue)))
                (vreset! l_y (JR/add (double (JR/c2i (JR/aget* @l_edge 1))) (/ (double (* (- l_x (double (JR/c2i (JR/aget* @l_edge 0)))) (double (JR/c2i (unchecked-int (unchecked-subtract (JR/aget* @l_edge 3) (JR/aget* @l_edge 1))))))) (double (JR/c2i (unchecked-int (unchecked-subtract (JR/aget* @l_edge 2) (JR/aget* @l_edge 0))))))))
                (if (and (<= (- l_bottom l_above) @l_y) (<= @l_y (JR/add l_bottom l_below)))
                    (do
                    (vreset! l_nearest (min @l_nearest @l_y))))))
            @l_nearest))
(JR/signature 'GDHedgehogMotion_Profile :jm_support_4 "DDDD" 'jm_support_4)



