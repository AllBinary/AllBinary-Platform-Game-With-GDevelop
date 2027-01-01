;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Converts the JointConnector extension's marker sprites into Physics2 constraints. 
(ns GDJointConnector)

(JR/register 'GDJointConnector nil '[])

(def jsv_ID (atom nil))
(def jsv_WELD_FREQUENCY (atom 0.0))
(def jsv_WELD_DAMPING (atom 0.0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_ID [] (JR/ensure-init jclinit-state jclinit) @jsv_ID)
(defn jstatic_set_ID [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_ID v))
(defn jstatic_WELD_FREQUENCY [] (JR/ensure-init jclinit-state jclinit) @jsv_WELD_FREQUENCY)
(defn jstatic_set_WELD_FREQUENCY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_WELD_FREQUENCY v))
(defn jstatic_WELD_DAMPING [] (JR/ensure-init jclinit-state jclinit) @jsv_WELD_DAMPING)
(defn jstatic_set_WELD_DAMPING [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_WELD_DAMPING v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_ID "JointID")
    (reset! jsv_WELD_FREQUENCY 30.0)
    (reset! jsv_WELD_DAMPING 1.0)
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :joint 0)
  (JR/fdefault this :distance 0.0)
  (JR/fdefault this :frequency 0.0)
  (JR/fdefault this :damping 0.0)
  (JR/fdefault this :breakingForce 0.0)
  (JR/fdefault this :motor false)
  (JR/fdefault this :speed 0.0)
  (JR/fdefault this :torque 0.0)
  (JR/fdefault this :limits false)
  (JR/fdefault this :lower 0.0)
  (JR/fdefault this :upper 0.0)
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDJointConnector)] (jinit_0 o) o))

    
(defn jm_configure_10 [this p_distance p_frequency p_damping p_breakingForce p_motor p_speed p_torque p_limits p_lower p_upper]
  (let [ l_distance p_distance l_frequency p_frequency l_damping p_damping l_breakingForce p_breakingForce l_motor p_motor l_speed p_speed l_torque p_torque l_limits p_limits l_lower p_lower l_upper p_upper]
        (JR/fset this :distance l_distance)
        (JR/fset this :frequency l_frequency)
        (JR/fset this :damping l_damping)
        (JR/fset this :breakingForce l_breakingForce)
        (JR/fset this :motor l_motor)
        (JR/fset this :speed l_speed)
        (JR/fset this :torque l_torque)
        (JR/fset this :limits l_limits)
        (JR/fset this :lower l_lower)
        (JR/fset this :upper l_upper)))
(JR/signature 'GDJointConnector :jm_configure_10 "DDDDZDDZDD" 'jm_configure_10)

    
(defn jm_contains_2 [p_area p_point]
  (let [this nil l_area p_area l_point p_point l_angle (volatile! nil) l_cos (volatile! nil) l_sin (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil)]
        (vreset! l_angle (java.lang.Math/toRadians (double (JR/invoke l_area :jm_Angle_0))))
        (vreset! l_cos (java.lang.Math/cos (double @l_angle)))
        (vreset! l_sin (java.lang.Math/sin (double @l_angle)))
        (vreset! l_dx (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke l_point :jm_CenterX_0) (JR/invoke l_area :jm_CenterX_0))))))
        (vreset! l_dy (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke l_point :jm_CenterY_0) (JR/invoke l_area :jm_CenterY_0))))))
        (and (<= (abs (JR/add (* @l_dx @l_cos) (* @l_dy @l_sin))) (* (double (JR/c2i (JR/fget l_area :width))) 0.5)) (<= (abs (- (* @l_dy @l_cos) (* @l_dx @l_sin))) (* (double (JR/c2i (JR/fget l_area :height))) 0.5)))))

    
(defn jm_number_1 [p_value]
  (let [this nil l_value p_value]
        (JR/s l_value)))

    
(defn jm_create_6 [this p_data p_operation p_marker p_first p_second p_commonAnchor]
  (let [ l_data p_data l_operation p_operation l_marker p_marker l_first p_first l_second p_second l_commonAnchor p_commonAnchor l_a (volatile! nil) l_b (volatile! nil) l_x1 (volatile! nil) l_y1 (volatile! nil) l_x2 (volatile! nil) l_y2 (volatile! nil) l_angle (volatile! nil) l_args (volatile! nil) l_type (volatile! nil) l_action (volatile! nil)](JR/method
        (vreset! l_a (if l_commonAnchor (JR/fget l_marker :gdObject) (JR/fget l_first :gdObject)))
        (vreset! l_b (if l_commonAnchor (JR/fget l_marker :gdObject) (JR/fget l_second :gdObject)))
        (vreset! l_x1 (JR/s (JR/invoke @l_a :jm_CenterX_0)))
        (vreset! l_y1 (JR/s (JR/invoke @l_a :jm_CenterY_0)))
        (vreset! l_x2 (JR/s (JR/invoke @l_b :jm_CenterX_0)))
        (vreset! l_y2 (JR/s (JR/invoke @l_b :jm_CenterY_0)))
        (vreset! l_angle (JR/s (unchecked-int (unchecked-subtract (JR/invoke (JR/fget l_second :gdObject) :jm_Angle_0) (JR/invoke (JR/fget l_first :gdObject) :jm_Angle_0)))))
        (vreset! l_args nil)
        (vreset! l_type nil)
        (let [jswitch l_operation]
            (cond
            (or (JR/case-eq jswitch "CreateRevoluteJoints")) (do
                (vreset! l_type "Physics2::AddRevoluteJointBetweenTwoBodies")
                (vreset! l_args (JR/afrom "String" 1 ["" "" @l_x1 @l_y1 "" @l_x2 @l_y2 (JR/s (JR/fget this :limits)) @l_angle (GDJointConnector/jm_number_1 (JR/fget this :lower)) (GDJointConnector/jm_number_1 (JR/fget this :upper)) (JR/s (JR/fget this :motor)) (GDJointConnector/jm_number_1 (JR/fget this :speed)) (GDJointConnector/jm_number_1 (JR/fget this :torque)) "no" ""]))
                nil)
            (or (JR/case-eq jswitch "CreateWeldJoints")) (do
                (vreset! l_type "Physics2::AddWeldJoint")
                (vreset! l_args (JR/afrom "String" 1 ["" "" @l_x1 @l_y1 "" @l_x2 @l_y2 @l_angle (GDJointConnector/jm_number_1 (GDJointConnector/jstatic_WELD_FREQUENCY)) (GDJointConnector/jm_number_1 (GDJointConnector/jstatic_WELD_DAMPING)) "no" ""]))
                nil)
            (or (JR/case-eq jswitch "CreateDistanceJoints")) (do
                (vreset! l_type "Physics2::AddDistanceJoint")
                (vreset! l_args (JR/afrom "String" 1 ["" "" @l_x1 @l_y1 "" @l_x2 @l_y2 (GDJointConnector/jm_number_1 (JR/fget this :distance)) (GDJointConnector/jm_number_1 (JR/fget this :frequency)) (GDJointConnector/jm_number_1 (JR/fget this :damping)) "no" ""]))
                nil)
            (or (JR/case-eq jswitch "CreateRopeJoints")) (do
                (vreset! l_type "Physics2::AddRopeJoint")
                (vreset! l_args (JR/afrom "String" 1 ["" "" @l_x1 @l_y1 "" @l_x2 @l_y2 (GDJointConnector/jm_number_1 (JR/fget this :distance)) "no" ""]))
                nil)
            :else (do
                (JR/jreturn 0))))
        (vreset! l_action (GDInstruction/jnew_6 (JR/fget l_data :scene) (JR/fget l_data :game) (JR/anew "Object" 1 0) @l_type false @l_args))
        (JR/invoke (JR/invoke (JR/fget l_data :state) :jm_physics_0) :jm_connect_4 @l_type l_first l_second @l_action))))
(JR/signature 'GDJointConnector :jm_create_6 "Lorg/allbinary/game/canvas/GDInstruction;Ljava/lang/String;Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_create_6)

    
(defn jm_connect_4 [this p_data p_operation p_marker p_bodies]
  (let [ l_data p_data l_operation p_operation l_marker p_marker l_bodies p_bodies l_common (volatile! nil) l_first (volatile! nil) l_ (volatile! nil) l_candidate (volatile! nil)](JR/method
        (if (or (not (== (JR/fget this :joint) 0)) (JR/invoke l_marker :jm_isDestroyed_0))
            (do
            (JR/jreturn)))
        (vreset! l_common (or (JR/sequals l_operation "CreateWeldJoints") (JR/sequals l_operation "CreateRevoluteJoints")))
        (vreset! l_first l_marker)
        (let [jfe_N90773 (JR/invoke l_bodies :jm_iterator_0)]
            (JR/jwhile true true (JR/invoke jfe_N90773 :jm_hasNext_0) (vreset! l_candidate (JR/invoke jfe_N90773 :jm_next_0))
            (if (or (or (JR/eq @l_candidate @l_first) (JR/eq @l_candidate l_marker)) (JR/invoke @l_candidate :jm_isDestroyed_0))
                (do
                (JR/jcontinue)))
            (if (not (if @l_common (GDJointConnector/jm_contains_2 (JR/fget @l_candidate :gdObject) (JR/fget l_marker :gdObject)) (GDJointConnector/jm_contains_2 (JR/fget l_marker :gdObject) (JR/fget @l_candidate :gdObject))))
                (do
                (JR/jcontinue)))
            (if (JR/eq @l_first l_marker)
                (do
                (vreset! l_first @l_candidate)
                (JR/scall 'GDInstruction :jm_link_2 @l_first l_marker))
                (do
                (JR/fset this :joint (GDJointConnector/jm_create_6 this l_data l_operation l_marker @l_first @l_candidate @l_common))
                (if (not (== (JR/fget this :joint) 0))
                    (do
                    (JR/scall 'GDInstruction :jm_link_2 @l_candidate l_marker)
                    (JR/invoke (JR/fget l_data :variables) :jm_set_3 (JR/fget l_marker :gdObject) (GDJointConnector/jstatic_ID) (JR/fget this :joint))))
                (JR/jbreak))))))))
(JR/signature 'GDJointConnector :jm_connect_4 "Lorg/allbinary/game/canvas/GDInstruction;Ljava/lang/String;Lorg/allbinary/game/layer/GDGameLayer;Ljava/util/ArrayList;" 'jm_connect_4)

    
(defn jm_update_2 [this p_data p_operation]
  (let [ l_data p_data l_operation p_operation](JR/method
        (let [jswitch l_operation]
            (cond
            (or (JR/case-eq jswitch "SetBreakingForce")) (do
                (JR/fset this :breakingForce (JR/invoke l_data :jm_n_1 2))
                nil)
            (or (JR/case-eq jswitch "SetEnableMotor") (JR/case-eq jswitch "SetMotorEnabled")) (do
                (JR/fset this :motor (JR/scall 'GDPhysicsJoints :jm_enabled_1 (JR/invoke l_data :jm_p_1 2)))
                nil)
            (or (JR/case-eq jswitch "SetMotorStrength")) (do
                (JR/fset this :torque (JR/invoke l_data :jm_n_1 2))
                nil)
            (or (JR/case-eq jswitch "SetMotorSpeed")) (do
                (JR/fset this :speed (JR/invoke l_data :jm_n_1 2))
                nil)
            (or (JR/case-eq jswitch "SetEnableAngleLimits")) (do
                (JR/fset this :limits (JR/scall 'GDPhysicsJoints :jm_enabled_1 (JR/invoke l_data :jm_p_1 2)))
                nil)
            (or (JR/case-eq jswitch "SetClockwiseAngleLimit")) (do
                (JR/fset this :upper (JR/invoke l_data :jm_n_1 2))
                nil)
            (or (JR/case-eq jswitch "SetCounterClockwiseAngleLimit")) (do
                (JR/fset this :lower (JR/invoke l_data :jm_n_1 2))
                nil)
            (or (JR/case-eq jswitch "SetFrequency")) (do
                (JR/fset this :frequency (JR/invoke l_data :jm_n_1 2))
                nil)
            (or (JR/case-eq jswitch "SetDampingRatio")) (do
                (JR/fset this :damping (JR/invoke l_data :jm_n_1 2))
                nil)
            (or (JR/case-eq jswitch "SetMaxDistance")) (do
                (JR/fset this :distance (JR/invoke l_data :jm_n_1 2))
                nil)
            (or (JR/case-eq jswitch "BreakJointIfNeeded")) (do
                (if (and (> (JR/fget this :joint) 0) (>= (JR/invoke (JR/invoke (JR/fget l_data :state) :jm_physics_0) :jm_reactionForce_1 (JR/fget this :joint)) (JR/fget this :breakingForce)))
                    (do
                    (JR/invoke (JR/invoke (JR/fget l_data :state) :jm_physics_0) :jm_remove_1 (JR/fget this :joint))
                    (JR/fset this :joint (unchecked-int (unchecked-negate (JR/c2i 1))))))
                nil)
            :else (do
                (JR/jreturn false))))
        true)))
(JR/signature 'GDJointConnector :jm_update_2 "Lorg/allbinary/game/canvas/GDInstruction;Ljava/lang/String;" 'jm_update_2)

    
(defn jm_execute_4 [p_data p_type p_picked p_index]
  (let [this nil l_data p_data l_type p_type l_picked p_picked l_index p_index l_operation (volatile! nil) l_bodies (volatile! nil) l_ (volatile! nil) l_marker (volatile! nil) l_ (volatile! nil) l_ (volatile! nil)](JR/method
        (vreset! l_operation (JR/invoke l_type :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke l_type :jm_lastIndexOf_1 "::") 2))))
        (if (JR/invoke @l_operation :jm_startsWith_1 "Create")
            (do
            (vreset! l_bodies (JR/jvm-new java.util.ArrayList))
            (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 1) @l_bodies)
            (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 3) (JR/fget l_data :selection))
            (let [jfe_N92809 (JR/invoke (JR/fget l_data :selection) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N92809 :jm_hasNext_0) (vreset! l_marker (JR/invoke jfe_N92809 :jm_next_0))
                (JR/invoke (JR/invoke (JR/fget l_data :state) :jm_jointConnector_1 @l_marker) :jm_connect_4 l_data @l_operation @l_marker @l_bodies)))
            (JR/jreturn true)))
        (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 0) (JR/fget l_data :selection))
        (if (>= l_index 0)
            (do
            (JR/jreturn (and (< l_index (JR/invoke (JR/fget l_data :selection) :jm_size_0)) (JR/invoke (JR/invoke (JR/fget l_data :state) :jm_jointConnector_1 (JR/invoke (JR/fget l_data :selection) :jm_get_1 l_index)) :jm_update_2 l_data @l_operation)))))
        (let [jfe_N93184 l_picked jfi_N93184 (volatile! 0)]
            (JR/jfor false false (< @jfi_N93184 (JR/alen jfe_N93184)) (vswap! jfi_N93184 inc) (vreset! l_marker (JR/aget* jfe_N93184 @jfi_N93184))
            (if (and (some? @l_marker) (JR/invoke (JR/fget l_data :selection) :jm_contains_1 @l_marker))
                (do
                (JR/jreturn (JR/invoke (JR/invoke (JR/fget l_data :state) :jm_jointConnector_1 @l_marker) :jm_update_2 l_data @l_operation))))))
        (let [jfe_N93366 (JR/invoke (JR/fget l_data :selection) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N93366 :jm_hasNext_0) (vreset! l_marker (JR/invoke jfe_N93366 :jm_next_0))
            (if (not (JR/invoke (JR/invoke (JR/fget l_data :state) :jm_jointConnector_1 @l_marker) :jm_update_2 l_data @l_operation))
                (do
                (JR/jreturn false)))))
        true)))



