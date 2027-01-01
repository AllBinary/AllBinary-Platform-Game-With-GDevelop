;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Integrates one flock per object collection. All steering uses the same pre-step positions. 
(ns GDFlock)

(JR/register 'GDFlock nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :flock nil)
  (JR/fdefault this :stepped nil)
  (JR/fdefault this :birds nil)
    (JR/fset this :flock (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :stepped (JR/jvm-new java.util.IdentityHashMap))
    (JR/fset this :birds (JR/anew "Object" 1 0))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDFlock)] (jinit_0 o) o))

    
(defn jm_bird_1 [this p_layer]
  (let [ l_layer p_layer l_bird (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :flock) :jm_containsKey_1 l_layer))
            (do
            (vreset! l_bird (GDFlock_Bird/jnew_0))
            (JR/fset @l_bird :x (JR/invoke l_layer :jm_getXP_0))
            (JR/fset @l_bird :y (JR/invoke l_layer :jm_getYP_0))
            (JR/invoke (JR/fget this :flock) :jm_put_2 l_layer @l_bird)))
        (JR/invoke (JR/fget this :flock) :jm_get_1 l_layer)))
(JR/signature 'GDFlock :jm_bird_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_bird_1)

    
(defn jm_set_3 [this p_layer p_key p_value]
  (let [ l_layer p_layer l_key p_key l_value p_value l_bird (volatile! nil)]
        (vreset! l_bird (GDFlock/jm_bird_1 this l_layer))
        (JR/fset @l_bird :changed (bit-or (JR/fget @l_bird :changed) (GDFlock/jm_settingMask_1 l_key)))
        (GDFlock/jm_apply_3 @l_bird l_key l_value)))
(JR/signature 'GDFlock :jm_set_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;D" 'jm_set_3)

    
(defn jm_settingMask_1 [p_key]
  (let [this nil l_key p_key](JR/method
        (let [jswitch l_key]
            (cond
            (or (JR/case-eq jswitch "MaxSpeed")) (do
                (JR/jreturn 1))
            (or (JR/case-eq jswitch "MaxAcceleration")) (do
                (JR/jreturn 2))
            (or (JR/case-eq jswitch "AlignmentWeight")) (do
                (JR/jreturn 4))
            (or (JR/case-eq jswitch "SeparationWeight")) (do
                (JR/jreturn 8))
            (or (JR/case-eq jswitch "CohesionWeight")) (do
                (JR/jreturn 16))
            (or (JR/case-eq jswitch "AlignmentRadius")) (do
                (JR/jreturn 32))
            (or (JR/case-eq jswitch "SeparationRadius")) (do
                (JR/jreturn 64))
            (or (JR/case-eq jswitch "CohesionRadius")) (do
                (JR/jreturn 128))
            :else (do
                (JR/jreturn 0)))))))

    
(defn jm_needsConfiguration_1 [this p_layer]
  (let [ l_layer p_layer]
        (not (JR/fget (GDFlock/jm_bird_1 this l_layer) :configured))))
(JR/signature 'GDFlock :jm_needsConfiguration_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_needsConfiguration_1)

    
(defn jm_initial_3 [this p_layer p_key p_value]
  (let [ l_layer p_layer l_key p_key l_value p_value l_bird (volatile! nil)]
        (vreset! l_bird (GDFlock/jm_bird_1 this l_layer))
        (if (JR/eq (bit-and (JR/fget @l_bird :changed) (GDFlock/jm_settingMask_1 l_key)) 0)
            (do
            (GDFlock/jm_apply_3 @l_bird l_key l_value)))))
(JR/signature 'GDFlock :jm_initial_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;D" 'jm_initial_3)

    
(defn jm_apply_3 [p_bird p_key p_value]
  (let [this nil l_bird p_bird l_key p_key l_value p_value]
        (let [jswitch l_key]
            (cond
            (or (JR/case-eq jswitch "MaxSpeed")) (do
                (JR/fset l_bird :speed (max 0 l_value))
                nil)
            (or (JR/case-eq jswitch "MaxAcceleration")) (do
                (JR/fset l_bird :acceleration (max 0 l_value))
                nil)
            (or (JR/case-eq jswitch "AlignmentWeight")) (do
                (JR/fset l_bird :alignment l_value)
                nil)
            (or (JR/case-eq jswitch "SeparationWeight")) (do
                (JR/fset l_bird :separation l_value)
                nil)
            (or (JR/case-eq jswitch "CohesionWeight")) (do
                (JR/fset l_bird :cohesion l_value)
                nil)
            (or (JR/case-eq jswitch "AlignmentRadius")) (do
                (JR/fset l_bird :alignmentRadius (max 0 l_value))
                nil)
            (or (JR/case-eq jswitch "SeparationRadius")) (do
                (JR/fset l_bird :separationRadius (max 0 l_value))
                nil)
            (or (JR/case-eq jswitch "CohesionRadius")) (do
                (JR/fset l_bird :cohesionRadius (max 0 l_value))
                nil)))))

    
(defn jm_seek_3 [this p_layer p_target p_weight]
  (let [ l_layer p_layer l_target p_target l_weight p_weight]
        (GDFlock/jm_seek_4 this l_layer (JR/invoke (JR/fget l_target :gdObject) :jm_CenterX_0) (JR/invoke (JR/fget l_target :gdObject) :jm_CenterY_0) l_weight)))
(JR/signature 'GDFlock :jm_seek_3 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_seek_3)

    
(defn jm_seek_4 [this p_layer p_x p_y p_weight]
  (let [ l_layer p_layer l_x p_x l_y p_y l_weight p_weight]
        (JR/invoke (GDFlock/jm_bird_1 this l_layer) :jm_point_3 (- l_x (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterX_0)))) (- l_y (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterY_0)))) l_weight)))
(JR/signature 'GDFlock :jm_seek_4 "Lorg/allbinary/game/layer/GDGameLayer;DDD" 'jm_seek_4)

    
(defn jm_avoid_5 [this p_layer p_x p_y p_radius p_weight]
  (let [ l_layer p_layer l_x p_x l_y p_y l_radius p_radius l_weight p_weight l_bird (volatile! nil) l_speed (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_distance (volatile! nil)](JR/method
        (vreset! l_bird (GDFlock/jm_bird_1 this l_layer))
        (vreset! l_speed (java.lang.Math/hypot (double (JR/fget @l_bird :vx)) (double (JR/fget @l_bird :vy))))
        (if (or (== @l_speed 0.0) (<= l_radius 0.0))
            (do
            (JR/jreturn)))
        (vreset! l_dx (- l_x (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterX_0)))))
        (vreset! l_dy (- l_y (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterY_0)))))
        (vreset! l_distance (/ (double (- (* (JR/fget @l_bird :vy) @l_dx) (* (JR/fget @l_bird :vx) @l_dy))) @l_speed))
        (if (and (> @l_distance 0.0) (< @l_distance l_radius))
            (do
            (JR/invoke @l_bird :jm_point_3 (- @l_dy) @l_dx l_weight))
            (if (and (< @l_distance 0.0) (> @l_distance (- l_radius)))
            (do
            (JR/invoke @l_bird :jm_point_3 @l_dy (- @l_dx) l_weight)))))))
(JR/signature 'GDFlock :jm_avoid_5 "Lorg/allbinary/game/layer/GDGameLayer;DDDD" 'jm_avoid_5)

    
(defn jm_step_4 [this p_layers p_frame p_elapsed p_rotate]
  (let [ l_layers p_layers l_frame p_frame l_elapsed p_elapsed l_rotate p_rotate l_size (volatile! nil) l_layer (volatile! nil) l_bird (volatile! nil) l_i (volatile! nil) l_seconds (volatile! nil)](JR/method
        (if (and (JR/invoke (JR/fget this :stepped) :jm_containsKey_1 l_layers) (== (JR/invoke (JR/fget this :stepped) :jm_get_1 l_layers) l_frame))
            (do
            (JR/jreturn)))
        (JR/invoke (JR/fget this :stepped) :jm_put_2 l_layers l_frame)
        (vreset! l_size (JR/invoke l_layers :jm_size_0))
        (if (< (JR/alen (JR/fget this :birds)) @l_size)
            (do
            (JR/fset this :birds (JR/anew "Object" 1 @l_size))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i @l_size) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_i))
            (vreset! l_bird (GDFlock/jm_bird_1 this @l_layer))
            (if (not (JR/eq (JR/invoke @l_layer :jm_getXP_0) (java.lang.Math/round (double (JR/fget @l_bird :x)))))
                (do
                (JR/fset @l_bird :x (JR/invoke @l_layer :jm_getXP_0))))
            (if (not (JR/eq (JR/invoke @l_layer :jm_getYP_0) (java.lang.Math/round (double (JR/fget @l_bird :y)))))
                (do
                (JR/fset @l_bird :y (JR/invoke @l_layer :jm_getYP_0))))
            (JR/fset @l_bird :rotate l_rotate)
            (JR/fset @l_bird :configured true)
            (JR/aset* (JR/fget this :birds) @l_i @l_bird)))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i @l_size) (do (JR/vinc l_i 1 :int false))
            (JR/invoke (JR/aget* (JR/fget this :birds) @l_i) :jm_steer_2 (JR/fget this :birds) @l_size)))
        (vreset! l_seconds (* (max 0 l_elapsed) 0.001))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i @l_size) (do (JR/vinc l_i 1 :int false))
            (JR/invoke (JR/aget* (JR/fget this :birds) @l_i) :jm_move_2 (JR/invoke l_layers :jm_get_1 @l_i) @l_seconds))))))
(JR/signature 'GDFlock :jm_step_4 "Lorg/allbinary/util/BasicArrayList;JJZ" 'jm_step_4)

    
(defn jm_remove_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :flock) :jm_remove_1 l_layer)))
(JR/signature 'GDFlock :jm_remove_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_remove_1)

    
(defn jm_clear_0 [this]
  (let []
        (JR/invoke (JR/fget this :flock) :jm_clear_0)
        (JR/invoke (JR/fget this :stepped) :jm_clear_0)
        (JR/fset this :birds (JR/anew "Object" 1 0))))


(ns GDFlock_Bird)

(JR/register 'GDFlock_Bird nil '[])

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
  (JR/fdefault this :ax 0.0)
  (JR/fdefault this :ay 0.0)
  (JR/fdefault this :requestX 0.0)
  (JR/fdefault this :requestY 0.0)
  (JR/fdefault this :speed 0.0)
  (JR/fdefault this :acceleration 0.0)
  (JR/fdefault this :cohesion 0.0)
  (JR/fdefault this :separation 0.0)
  (JR/fdefault this :alignment 0.0)
  (JR/fdefault this :cohesionRadius 0.0)
  (JR/fdefault this :separationRadius 0.0)
  (JR/fdefault this :alignmentRadius 0.0)
  (JR/fdefault this :rotate false)
  (JR/fdefault this :configured false)
  (JR/fdefault this :changed 0)
        (JR/fset this :speed 360.0)
        (JR/fset this :acceleration 360.0)
        (JR/fset this :cohesion 1.0)
        (JR/fset this :separation 10.0)
        (JR/fset this :alignment 1.0)
        (JR/fset this :cohesionRadius 64.0)
        (JR/fset this :separationRadius 32.0)
        (JR/fset this :alignmentRadius 48.0)
        (JR/fset this :rotate true)
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDFlock_Bird)] (jinit_0 o) o))

        
(defn jm_point_3 [this p_dx p_dy p_weight]
  (let [ l_dx p_dx l_dy p_dy l_weight p_weight l_length (volatile! nil)]
            (vreset! l_length (java.lang.Math/hypot (double l_dx) (double l_dy)))
            (if (> @l_length 0.0)
                (do
                (JR/fset this :requestX (JR/add (JR/fget this :requestX) (/ (double (* l_weight l_dx)) @l_length)))
                (JR/fset this :requestY (JR/add (JR/fget this :requestY) (/ (double (* l_weight l_dy)) @l_length)))))))
(JR/signature 'GDFlock_Bird :jm_point_3 "DDD" 'jm_point_3)

        
(defn jm_steer_2 [this p_neighbors p_size]
  (let [ l_neighbors p_neighbors l_size p_size l_separateX (volatile! nil) l_separateY (volatile! nil) l_alignX (volatile! nil) l_alignY (volatile! nil) l_gatherX (volatile! nil) l_gatherY (volatile! nil) l_close (volatile! nil) l_parallel (volatile! nil) l_gather (volatile! nil) l_other (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_distance (volatile! nil) l_i (volatile! nil) l_desired (volatile! nil) l_factor (volatile! nil) l_length (volatile! nil)]
            (vreset! l_separateX 0.0)
            (vreset! l_separateY 0.0)
            (vreset! l_alignX 0.0)
            (vreset! l_alignY 0.0)
            (vreset! l_gatherX 0.0)
            (vreset! l_gatherY 0.0)
            (vreset! l_close (* (JR/fget this :separationRadius) (JR/fget this :separationRadius)))
            (vreset! l_parallel (* (JR/fget this :alignmentRadius) (JR/fget this :alignmentRadius)))
            (vreset! l_gather (* (JR/fget this :cohesionRadius) (JR/fget this :cohesionRadius)))
            (do (vreset! l_i 0)
                (JR/jfor false true (< @l_i l_size) (do (JR/vinc l_i 1 :int false))
                (vreset! l_other (JR/aget* l_neighbors @l_i))
                (if (JR/eq @l_other this)
                    (do
                    (JR/jcontinue)))
                (vreset! l_dx (- (JR/fget @l_other :x) (JR/fget this :x)))
                (vreset! l_dy (- (JR/fget @l_other :y) (JR/fget this :y)))
                (vreset! l_distance (JR/add (* @l_dx @l_dx) (* @l_dy @l_dy)))
                (if (and (< @l_distance @l_close) (> @l_distance 0.0))
                    (do
                    (vreset! l_separateX (- @l_separateX (/ (double @l_dx) @l_distance)))
                    (vreset! l_separateY (- @l_separateY (/ (double @l_dy) @l_distance)))))
                (if (< @l_distance @l_parallel)
                    (do
                    (vreset! l_alignX (JR/add @l_alignX (JR/fget @l_other :vx)))
                    (vreset! l_alignY (JR/add @l_alignY (JR/fget @l_other :vy)))))
                (if (< @l_distance @l_gather)
                    (do
                    (vreset! l_gatherX (JR/add @l_gatherX @l_dx))
                    (vreset! l_gatherY (JR/add @l_gatherY @l_dy))))))
            (GDFlock_Bird/jm_point_3 this @l_separateX @l_separateY (JR/fget this :separation))
            (GDFlock_Bird/jm_point_3 this @l_alignX @l_alignY (JR/fget this :alignment))
            (GDFlock_Bird/jm_point_3 this @l_gatherX @l_gatherY (JR/fget this :cohesion))
            (vreset! l_desired (java.lang.Math/hypot (double (JR/fget this :requestX)) (double (JR/fget this :requestY))))
            (vreset! l_factor (if (> @l_desired 0.0) (/ (double (JR/fget this :speed)) @l_desired) 0))
            (JR/fset this :ax (- (* (JR/fget this :requestX) @l_factor) (JR/fget this :vx)))
            (JR/fset this :ay (- (* (JR/fget this :requestY) @l_factor) (JR/fget this :vy)))
            (vreset! l_length (java.lang.Math/hypot (double (JR/fget this :ax)) (double (JR/fget this :ay))))
            (if (> @l_length (JR/fget this :acceleration))
                (do
                (JR/fset this :ax (* (JR/fget this :ax) (/ (double (JR/fget this :acceleration)) @l_length)))
                (JR/fset this :ay (* (JR/fget this :ay) (/ (double (JR/fget this :acceleration)) @l_length)))))
            (JR/fset this :requestX 0.0)
            (JR/fset this :requestY 0.0)))
(JR/signature 'GDFlock_Bird :jm_steer_2 "[Lorg/allbinary/game/canvas/GDFlock$Bird;I" 'jm_steer_2)

        
(defn jm_move_2 [this p_layer p_seconds]
  (let [ l_layer p_layer l_seconds p_seconds l_oldX (volatile! nil) l_oldY (volatile! nil) l_length (volatile! nil) l_anyType (volatile! nil) l_heading (volatile! nil)]
            (vreset! l_oldX (JR/fget this :vx))
            (vreset! l_oldY (JR/fget this :vy))
            (JR/fset this :vx (JR/add (JR/fget this :vx) (* (JR/fget this :ax) l_seconds)))
            (JR/fset this :vy (JR/add (JR/fget this :vy) (* (JR/fget this :ay) l_seconds)))
            (vreset! l_length (java.lang.Math/hypot (double (JR/fget this :vx)) (double (JR/fget this :vy))))
            (if (> @l_length (JR/fget this :speed))
                (do
                (JR/fset this :vx (* (JR/fget this :vx) (/ (double (JR/fget this :speed)) @l_length)))
                (JR/fset this :vy (* (JR/fget this :vy) (/ (double (JR/fget this :speed)) @l_length)))))
            (JR/fset this :x (JR/add (JR/fget this :x) (* (* (JR/add @l_oldX (JR/fget this :vx)) l_seconds) 0.5)))
            (JR/fset this :y (JR/add (JR/fget this :y) (* (* (JR/add @l_oldY (JR/fget this :vy)) l_seconds) 0.5)))
            (vreset! l_anyType (JR/fget l_layer :gdObject))
            (JR/invoke @l_anyType :jm_setX_1 (JR/i32 (java.lang.Math/round (double (JR/fget this :x)))))
            (JR/invoke @l_anyType :jm_setY_1 (JR/i32 (java.lang.Math/round (double (JR/fget this :y)))))
            (if (and (JR/fget this :rotate) (> @l_length 0.0))
                (do
                (vreset! l_heading (JR/i16 (java.lang.Math/floorMod (double (JR/i32 (java.lang.Math/round (double (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (JR/fget this :vy)) (double (JR/fget this :vx))))))))) (double 360))))
                (if (> (JR/alen (JR/fget l_layer :worldImage)) 0)
                    (do
                    (JR/invoke @l_anyType :jm_setAngle_1 @l_heading))
                    (do
                    (JR/invoke @l_anyType :jm_setAngle_2 @l_heading l_layer)))))
            (JR/invoke l_layer :jm_updatePosition_0)))
(JR/signature 'GDFlock_Bird :jm_move_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_move_2)



