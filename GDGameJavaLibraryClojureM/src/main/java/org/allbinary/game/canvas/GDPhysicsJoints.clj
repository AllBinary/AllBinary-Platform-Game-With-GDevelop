;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Build a constraint from the two independent world-space anchors supplied by Physics2. 
(ns GDPhysicsJoints)

(JR/register 'GDPhysicsJoints nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDPhysicsJoints)] (jinit_0 o) o))

    
(defn jm_enabled_1 [p_value]
  (let [this nil l_value p_value]
        (or (or (JR/invoke "yes" :jm_equalsIgnoreCase_1 l_value) (JR/sequals "1" l_value)) (java.lang.Boolean/parseBoolean l_value))))

    
(defn jm_angle_1 [p_degrees]
  (let [this nil l_degrees p_degrees]
        (JR/f32 (java.lang.Math/toRadians (double l_degrees)))))

    
(defn jm_axis_2 [p_owner p_degrees]
  (let [this nil l_owner p_owner l_degrees p_degrees l_angle (volatile! nil)]
        (vreset! l_angle (- (java.lang.Math/toRadians (double l_degrees)) (double (JR/c2i (JR/invoke l_owner :jm_getAngle_0)))))
        (JR/scall 'Vec2 :jm_of_2 (JR/f32 (java.lang.Math/cos (double @l_angle))) (JR/f32 (java.lang.Math/sin (double @l_angle))))))

    
(defn jm_position_3 [p_action p_index p_scale]
  (let [this nil l_action p_action l_index p_index l_scale p_scale]
        (JR/scall 'Vec2 :jm_of_2 (/ (double (JR/f32 (JR/invoke l_action :jm_n_1 l_index))) l_scale) (/ (double (JR/f32 (JR/invoke l_action :jm_n_1 (unchecked-int (unchecked-add l_index 1))))) l_scale))))

    
(defn jm_create_5 [p_type p_a p_b p_data p_scale]
  (let [this nil l_type p_type l_a p_a l_b p_b l_data p_data l_scale p_scale l_first (volatile! nil) l_second (volatile! nil) l_localA (volatile! nil) l_localB (volatile! nil) l_result (volatile! nil) l_friction (volatile! nil) l_rope (volatile! nil) l_weld (volatile! nil) l_wheel (volatile! nil) l_pulley (volatile! nil) l_ratio (volatile! nil) l_slider (volatile! nil) l_pivot (volatile! nil) l_distance (volatile! nil)]
        (vreset! l_first (GDPhysicsJoints/jm_position_3 l_data 2 l_scale))
        (vreset! l_second (GDPhysicsJoints/jm_position_3 l_data 5 l_scale))
        (vreset! l_localA (JR/invoke l_a :jm_getLocalPoint_1 @l_first))
        (vreset! l_localB (JR/invoke l_b :jm_getLocalPoint_1 @l_second))
        (vreset! l_result nil)
        (if (JR/sequals "Physics2::AddDistanceJoint" l_type)
            (do
            (vreset! l_distance (DistanceJointDef/jnew_0))
            (JR/invoke @l_distance :jm_initialize_4 l_a l_b @l_first @l_second)
            (if (> (JR/invoke l_data :jm_n_1 7) 0.0)
                (do
                (JR/fset @l_distance :length (JR/d2i (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 7))) l_scale)))))
            (JR/fset @l_distance :frequencyHz (JR/f32 (max 0 (JR/invoke l_data :jm_n_1 8))))
            (JR/fset @l_distance :dampingRatio (if (== (JR/invoke (JR/invoke l_data :jm_p_1 9) :jm_length_0) 0) 1 (JR/f32 (max 0 (JR/invoke l_data :jm_n_1 9)))))
            (vreset! l_result @l_distance))
            (if (JR/sequals "Physics2::AddRevoluteJointBetweenTwoBodies" l_type)
            (do
            (vreset! l_pivot (RevoluteJointDef/jnew_0))
            (JR/invoke (JR/fget @l_pivot :localAnchorA) :jm_set_1 @l_localA)
            (JR/invoke (JR/fget @l_pivot :localAnchorB) :jm_set_1 @l_localB)
            (JR/fset @l_pivot :enableLimit (GDPhysicsJoints/jm_enabled_1 (JR/invoke l_data :jm_p_1 7)))
            (JR/fset @l_pivot :referenceAngle (GDPhysicsJoints/jm_angle_1 (JR/invoke l_data :jm_n_1 8)))
            (JR/fset @l_pivot :lowerAngle (GDPhysicsJoints/jm_angle_1 (JR/invoke l_data :jm_n_1 9)))
            (JR/fset @l_pivot :upperAngle (GDPhysicsJoints/jm_angle_1 (JR/invoke l_data :jm_n_1 10)))
            (JR/fset @l_pivot :enableMotor (GDPhysicsJoints/jm_enabled_1 (JR/invoke l_data :jm_p_1 11)))
            (JR/fset @l_pivot :motorSpeed (GDPhysicsJoints/jm_angle_1 (JR/invoke l_data :jm_n_1 12)))
            (JR/fset @l_pivot :maxMotorTorque (JR/f32 (max 0 (JR/invoke l_data :jm_n_1 13))))
            (vreset! l_result @l_pivot))
            (if (JR/sequals "Physics2::AddPrismaticJoint" l_type)
            (do
            (vreset! l_slider (PrismaticJointDef/jnew_0))
            (JR/invoke (JR/fget @l_slider :localAnchorA) :jm_set_1 @l_localA)
            (JR/invoke (JR/fget @l_slider :localAnchorB) :jm_set_1 @l_localB)
            (JR/invoke (JR/fget @l_slider :localAxisA) :jm_set_1 (GDPhysicsJoints/jm_axis_2 l_a (JR/invoke l_data :jm_n_1 7)))
            (JR/fset @l_slider :referenceAngle (GDPhysicsJoints/jm_angle_1 (JR/invoke l_data :jm_n_1 8)))
            (JR/fset @l_slider :enableLimit (GDPhysicsJoints/jm_enabled_1 (JR/invoke l_data :jm_p_1 9)))
            (JR/fset @l_slider :lowerTranslation (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 10))) l_scale))
            (JR/fset @l_slider :upperTranslation (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 11))) l_scale))
            (JR/fset @l_slider :enableMotor (GDPhysicsJoints/jm_enabled_1 (JR/invoke l_data :jm_p_1 12)))
            (JR/fset @l_slider :motorSpeed (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 13))) l_scale))
            (JR/fset @l_slider :maxMotorForce (JR/f32 (max 0 (JR/invoke l_data :jm_n_1 14))))
            (vreset! l_result @l_slider))
            (if (JR/sequals "Physics2::AddPulleyJoint" l_type)
            (do
            (vreset! l_pulley (PulleyJointDef/jnew_0))
            (vreset! l_ratio (JR/f32 (JR/invoke l_data :jm_n_1 13)))
            (JR/invoke @l_pulley :jm_initialize_7 l_a l_b (GDPhysicsJoints/jm_position_3 l_data 7 l_scale) (GDPhysicsJoints/jm_position_3 l_data 9 l_scale) @l_first @l_second (if (> @l_ratio 0.0) @l_ratio 1))
            (if (> (JR/invoke l_data :jm_n_1 11) 0.0)
                (do
                (JR/fset @l_pulley :lengthA (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 11))) l_scale))))
            (if (> (JR/invoke l_data :jm_n_1 12) 0.0)
                (do
                (JR/fset @l_pulley :lengthB (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 12))) l_scale))))
            (vreset! l_result @l_pulley))
            (if (JR/sequals "Physics2::AddWheelJoint" l_type)
            (do
            (vreset! l_wheel (WheelJointDef/jnew_0))
            (JR/invoke (JR/fget @l_wheel :localAnchorA) :jm_set_1 @l_localA)
            (JR/invoke (JR/fget @l_wheel :localAnchorB) :jm_set_1 @l_localB)
            (JR/invoke (JR/fget @l_wheel :localAxisA) :jm_set_1 (GDPhysicsJoints/jm_axis_2 l_a (JR/invoke l_data :jm_n_1 7)))
            (JR/fset @l_wheel :frequencyHz (if (> (JR/invoke l_data :jm_n_1 8) 0.0) (JR/f32 (JR/invoke l_data :jm_n_1 8)) 1))
            (JR/fset @l_wheel :dampingRatio (JR/f32 (max 0 (JR/invoke l_data :jm_n_1 9))))
            (JR/fset @l_wheel :enableMotor (GDPhysicsJoints/jm_enabled_1 (JR/invoke l_data :jm_p_1 10)))
            (JR/fset @l_wheel :motorSpeed (GDPhysicsJoints/jm_angle_1 (JR/invoke l_data :jm_n_1 11)))
            (JR/fset @l_wheel :maxMotorTorque (JR/f32 (max 0 (JR/invoke l_data :jm_n_1 12))))
            (vreset! l_result @l_wheel))
            (if (JR/sequals "Physics2::AddWeldJoint" l_type)
            (do
            (vreset! l_weld (WeldJointDef/jnew_0))
            (JR/invoke (JR/fget @l_weld :localAnchorA) :jm_set_1 @l_localA)
            (JR/invoke (JR/fget @l_weld :localAnchorB) :jm_set_1 @l_localB)
            (JR/fset @l_weld :referenceAngle (GDPhysicsJoints/jm_angle_1 (JR/invoke l_data :jm_n_1 7)))
            (JR/fset @l_weld :frequencyHz (if (> (JR/invoke l_data :jm_n_1 8) 0.0) (JR/f32 (JR/invoke l_data :jm_n_1 8)) 1))
            (JR/fset @l_weld :dampingRatio (JR/f32 (max 0 (JR/invoke l_data :jm_n_1 9))))
            (vreset! l_result @l_weld))
            (if (JR/sequals "Physics2::AddRopeJoint" l_type)
            (do
            (vreset! l_rope (RopeJointDef/jnew_0))
            (JR/invoke (JR/fget @l_rope :localAnchorA) :jm_set_1 @l_localA)
            (JR/invoke (JR/fget @l_rope :localAnchorB) :jm_set_1 @l_localB)
            (JR/fset @l_rope :maxLength (if (> (JR/invoke l_data :jm_n_1 7) 0.0) (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 7))) l_scale) (JR/invoke (JR/invoke @l_second :jm_sub_1 @l_first) :jm_length_0)))
            (vreset! l_result @l_rope))
            (if (JR/sequals "Physics2::AddFrictionJoint" l_type)
            (do
            (vreset! l_friction (FrictionJointDef/jnew_0))
            (JR/invoke (JR/fget @l_friction :localAnchorA) :jm_set_1 @l_localA)
            (JR/invoke (JR/fget @l_friction :localAnchorB) :jm_set_1 @l_localB)
            (JR/fset @l_friction :maxForce (JR/f32 (max 0 (JR/invoke l_data :jm_n_1 7))))
            (JR/fset @l_friction :maxTorque (JR/f32 (max 0 (JR/invoke l_data :jm_n_1 8))))
            (vreset! l_result @l_friction))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException l_type)))))))))))
        (JR/fset @l_result :bodyA l_a)
        (JR/fset @l_result :bodyB l_b)
        (JR/fset @l_result :collideConnected (GDPhysicsJoints/jm_enabled_1 (JR/invoke l_data :jm_p_1 (unchecked-int (unchecked-subtract (JR/invoke l_data :jm_parameterCount_0) 2)))))
        @l_result))



