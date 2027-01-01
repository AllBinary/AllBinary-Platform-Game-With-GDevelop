;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; One Box2D world per active scene. Only layouts with Physics2 request this class. 
(ns GDPhysicsWorld)

(JR/register 'GDPhysicsWorld nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :pool nil)
  (JR/fdefault this :world nil)
  (JR/fdefault this :fixed nil)
  (JR/fdefault this :bodies nil)
  (JR/fdefault this :contactQueries nil)
  (JR/fdefault this :joints nil)
  (JR/fdefault this :cameraTargets nil)
  (JR/fdefault this :templates nil)
  (JR/fdefault this :sequence 0)
  (JR/fdefault this :scale 0.0)
  (JR/fdefault this :rate 0.0)
  (JR/fdefault this :frame 0)
  (JR/fdefault this :drives nil)
  (JR/fdefault this :inverseStep 0.0)
    (JR/fset this :pool (GDPhysicsPool/jnew_0))
    (JR/fset this :world (JR/scall 'World :jm_withPool_2 (JR/scall 'Vec2 :jm_of_2 0 9.8) (JR/fget this :pool)))
    (JR/fset this :fixed (JR/invoke (JR/fget this :world) :jm_createBody_1 (BodyDef/jnew_0)))
    (JR/fset this :bodies (JR/jvm-new java.util.IdentityHashMap))
    (JR/fset this :contactQueries (JR/jvm-new java.util.ArrayList))
    (JR/fset this :joints (JR/jvm-new java.util.HashMap))
    (JR/fset this :cameraTargets (JR/jvm-new java.util.HashMap))
    (JR/fset this :templates (JR/jvm-new java.util.HashMap))
    (JR/fset this :scale 100.0)
    (JR/fset this :rate 1.0)
    (JR/fset this :drives (JR/jvm-new java.util.IdentityHashMap))
    (JR/fset this :inverseStep 60.0)
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPhysicsWorld)] (jinit_0 o) o))

    
(defn jm_followCamera_2 [this p_name p_layer]
  (let [ l_name p_name l_layer p_layer]
        (JR/invoke (JR/fget this :cameraTargets) :jm_put_2 l_name l_layer)))
(JR/signature 'GDPhysicsWorld :jm_followCamera_2 "Ljava/lang/String;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_followCamera_2)

    
(defn jm_timeScale_0 [this]
  (let []
        (JR/fget this :rate)))

    
(defn jm_timeScale_1 [this p_rate]
  (let [ l_rate p_rate]
        (if (>= l_rate 0.0)
            (do
            (JR/fset this :rate l_rate)))))
(JR/signature 'GDPhysicsWorld :jm_timeScale_1 "D" 'jm_timeScale_1)

    
(defn jm_gravity_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_ (volatile! nil) l_entry (volatile! nil)]
        (JR/invoke (JR/fget this :world) :jm_setGravity_1 (JR/scall 'Vec2 :jm_of_2 (JR/f32 l_x) (JR/f32 l_y)))
        (let [jfe_N102343 (JR/invoke (JR/fget this :bodies) :jm_values_0) jfi_N102343 (volatile! 0)]
            (JR/jfor false false (< @jfi_N102343 (JR/alen jfe_N102343)) (vswap! jfi_N102343 inc) (vreset! l_entry (JR/aget* jfe_N102343 @jfi_N102343))
            (JR/invoke (JR/fget @l_entry :body) :jm_setAwake_1 true)))))
(JR/signature 'GDPhysicsWorld :jm_gravity_2 "DD" 'jm_gravity_2)

    
(defn jm_ready_0 [this]
  (let []
        (> (JR/fget this :frame) 0)))

    
(defn jm_restorePlacement_1 [this p_layer]
  (let [ l_layer p_layer l_entry (volatile! nil) l_anyType (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer))
            (do
            (JR/jreturn)))
        (vreset! l_entry (JR/invoke (JR/fget this :bodies) :jm_get_1 l_layer))
        (vreset! l_anyType (JR/fget l_layer :gdObject))
        (JR/fset @l_entry :x (JR/invoke @l_anyType :jm_X_0))
        (JR/fset @l_entry :y (JR/invoke @l_anyType :jm_Y_0))
        (JR/fset @l_entry :angle (JR/invoke @l_anyType :jm_Angle_0))
        (JR/invoke (JR/fget @l_entry :body) :jm_setTransform_2 (GDPhysicsWorld/jm_center_1 this @l_anyType) (JR/f32 (java.lang.Math/toRadians (double (JR/fget @l_entry :angle)))))
        (JR/invoke (JR/fget @l_entry :body) :jm_setLinearVelocity_1 (Vec2/jnew_0))
        (JR/invoke (JR/fget @l_entry :body) :jm_setAngularVelocity_1 0)
        (JR/invoke (JR/fget @l_entry :body) :jm_setAwake_1 true))))
(JR/signature 'GDPhysicsWorld :jm_restorePlacement_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_restorePlacement_1)

    
(defn jm_begin_3 [this p_scale p_gravityX p_gravityY]
  (let [ l_scale p_scale l_gravityX p_gravityX l_gravityY p_gravityY]
        (JR/invoke (JR/fget this :cameraTargets) :jm_clear_0)
        (if (== (JR/fget this :frame) 0)
            (do
            (JR/fset this :scale (if (> l_scale 0.0) (JR/f32 l_scale) 100))
            (JR/invoke (JR/fget this :world) :jm_setGravity_1 (JR/scall 'Vec2 :jm_of_2 (JR/f32 l_gravityX) (JR/f32 l_gravityY)))
            (JR/invoke (JR/fget this :world) :jm_setAutoClearForces_1 false)))
        (JR/finc this :frame 1 :int false)))
(JR/signature 'GDPhysicsWorld :jm_begin_3 "DDD" 'jm_begin_3)

    
(defn jm_bind_24 [this p_layers p_name p_bodyType p_shape p_width p_height p_offsetX p_offsetY p_density p_friction p_restitution p_gravityScale p_linearDamping p_angularDamping p_fixedRotation p_bullet p_canSleep p_category & [p_mask p_draggable p_button p_force p_frequency p_damping]]
  (let [ l_layers p_layers l_name p_name l_bodyType p_bodyType l_shape p_shape l_width p_width l_height p_height l_offsetX p_offsetX l_offsetY p_offsetY l_density p_density l_friction p_friction l_restitution p_restitution l_gravityScale p_gravityScale l_linearDamping p_linearDamping l_angularDamping p_angularDamping l_fixedRotation p_fixedRotation l_bullet p_bullet l_canSleep p_canSleep l_category p_category l_mask p_mask l_draggable p_draggable l_button p_button l_force p_force l_frequency p_frequency l_damping p_damping l_config (volatile! nil) l_layer (volatile! nil) l_entry (volatile! nil) l_anyType (volatile! nil) l_i (volatile! nil)]
        (if (not (JR/invoke (JR/fget this :templates) :jm_containsKey_1 l_name))
            (do
            (vreset! l_config (GDPhysicsWorld_Config/jnew_0))
            (JR/fset (JR/fget @l_config :body) :type (if (JR/sequals "Static" l_bodyType) (JR/sget 'BodyType "STATIC") (if (JR/sequals "Kinematic" l_bodyType) (JR/sget 'BodyType "KINEMATIC") (JR/sget 'BodyType "DYNAMIC"))))
            (JR/fset (JR/fget @l_config :body) :bullet l_bullet)
            (JR/fset (JR/fget @l_config :body) :fixedRotation l_fixedRotation)
            (JR/fset (JR/fget @l_config :body) :allowSleep l_canSleep)
            (JR/fset (JR/fget @l_config :body) :gravityScale (JR/f32 l_gravityScale))
            (JR/fset (JR/fget @l_config :body) :linearDamping (JR/f32 l_linearDamping))
            (JR/fset (JR/fget @l_config :body) :angularDamping (JR/f32 l_angularDamping))
            (JR/fset (JR/fget (JR/fget @l_config :fixture) :filter) :categoryBits l_category)
            (JR/fset (JR/fget (JR/fget @l_config :fixture) :filter) :maskBits l_mask)
            (JR/fset (JR/fget @l_config :fixture) :density (JR/f32 (max 0 l_density)))
            (JR/fset (JR/fget @l_config :fixture) :friction (JR/f32 (max 0 l_friction)))
            (JR/fset (JR/fget @l_config :fixture) :restitution (JR/f32 (max 0 l_restitution)))
            (JR/fset @l_config :circle (JR/sequals "Circle" l_shape))
            (JR/fset @l_config :width l_width)
            (JR/fset @l_config :height l_height)
            (JR/fset @l_config :offsetX l_offsetX)
            (JR/fset @l_config :offsetY l_offsetY)
            (JR/fset @l_config :draggable l_draggable)
            (JR/fset @l_config :button l_button)
            (JR/fset @l_config :force l_force)
            (JR/fset @l_config :frequency l_frequency)
            (JR/fset @l_config :damping l_damping)
            (JR/invoke (JR/fget this :templates) :jm_put_2 l_name @l_config)))
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/invoke l_layers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_i))
            (if (JR/invoke @l_layer :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_entry (GDPhysicsWorld/jm_attach_2 this @l_layer l_name))
            (vreset! l_anyType (JR/fget @l_layer :gdObject))
            (JR/fset @l_entry :seen (JR/fget this :frame))
            (if (or (or (not (JR/eq (JR/fget @l_entry :x) (JR/invoke @l_anyType :jm_X_0))) (not (JR/eq (JR/fget @l_entry :y) (JR/invoke @l_anyType :jm_Y_0)))) (not (JR/eq (JR/fget @l_entry :angle) (JR/invoke @l_anyType :jm_Angle_0))))
                (do
                (JR/invoke (JR/fget @l_entry :body) :jm_setTransform_2 (GDPhysicsWorld/jm_center_1 this @l_anyType) (JR/f32 (java.lang.Math/toRadians (double (JR/invoke @l_anyType :jm_Angle_0)))))
                (JR/invoke (JR/fget @l_entry :body) :jm_setAwake_1 true)))))))
(JR/signature 'GDPhysicsWorld :jm_bind_24 "Lorg/allbinary/util/BasicArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDDDDDDDDZZZIIZLjava/lang/String;DDD" 'jm_bind_24)

    
(defn jm_configureActivation_2 [this p_anyType p_behavior]
  (let [ l_anyType p_anyType l_behavior p_behavior]
        (JR/fset (JR/invoke (JR/fget this :templates) :jm_get_1 l_anyType) :activationName l_behavior)))
(JR/signature 'GDPhysicsWorld :jm_configureActivation_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_configureActivation_2)

    
(defn jm_anchor_4 [this p_anyType p_point p_x p_y]
  (let [ l_anyType p_anyType l_point p_point l_x p_x l_y p_y]
        (if (== (JR/fget this :frame) 1)
            (do
            (JR/invoke (JR/fget (JR/invoke (JR/fget this :templates) :jm_get_1 l_anyType) :anchors) :jm_put_2 l_point (JR/scall 'Vec2 :jm_of_2 (JR/f32 l_x) (JR/f32 l_y)))))))
(JR/signature 'GDPhysicsWorld :jm_anchor_4 "Ljava/lang/String;Ljava/lang/String;DD" 'jm_anchor_4)

    
(defn jm_hasAnchor_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name]
        (and (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer) (or (or (JR/invoke (JR/fget (JR/fget (JR/invoke (JR/fget this :bodies) :jm_get_1 l_layer) :config) :anchors) :jm_containsKey_1 l_name) (JR/invoke "Centre" :jm_equalsIgnoreCase_1 l_name)) (JR/invoke "Center" :jm_equalsIgnoreCase_1 l_name)))))
(JR/signature 'GDPhysicsWorld :jm_hasAnchor_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_hasAnchor_2)

    
(defn jm_anchorValue_3 [this p_layer p_name p_horizontal]
  (let [ l_layer p_layer l_name p_name l_horizontal p_horizontal l_entry (volatile! nil) l_anyType (volatile! nil) l_point (volatile! nil) l_local (volatile! nil) l_worldPoint (volatile! nil)](JR/method
        (vreset! l_entry (JR/invoke (JR/fget this :bodies) :jm_get_1 l_layer))
        (vreset! l_anyType (JR/fget l_layer :gdObject))
        (if (not (JR/invoke (JR/fget (JR/fget @l_entry :config) :anchors) :jm_containsKey_1 l_name))
            (do
            (JR/jreturn (double (JR/c2i (if l_horizontal (JR/invoke @l_anyType :jm_CenterX_0) (JR/invoke @l_anyType :jm_CenterY_0)))))))
        (vreset! l_point (JR/invoke (JR/fget (JR/fget @l_entry :config) :anchors) :jm_get_1 l_name))
        (vreset! l_local (GDPhysicsWorld/jm_point_2 this (- (* (JR/fget @l_point :x) (abs (JR/fget @l_anyType :scaleX))) (* (double (JR/c2i (JR/fget @l_anyType :width))) 0.5)) (- (* (JR/fget @l_point :y) (abs (JR/fget @l_anyType :scaleY))) (* (double (JR/c2i (JR/fget @l_anyType :height))) 0.5))))
        (vreset! l_worldPoint (JR/invoke (JR/fget @l_entry :body) :jm_getWorldPoint_1 @l_local))
        (double (JR/c2i (* (JR/fget this :scale) (if l_horizontal (JR/fget @l_worldPoint :x) (JR/fget @l_worldPoint :y))))))))
(JR/signature 'GDPhysicsWorld :jm_anchorValue_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Z" 'jm_anchorValue_3)

    
(defn jm_point_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y]
        (JR/scall 'Vec2 :jm_of_2 (JR/f32 (/ (double l_x) (double (JR/c2i (JR/fget this :scale))))) (JR/f32 (/ (double l_y) (double (JR/c2i (JR/fget this :scale))))))))
(JR/signature 'GDPhysicsWorld :jm_point_2 "DD" 'jm_point_2)

    
(defn jm_center_1 [this p_anyType]
  (let [ l_anyType p_anyType]
        (GDPhysicsWorld/jm_point_2 this (JR/add (double (JR/c2i (JR/invoke l_anyType :jm_X_0))) (* (double (JR/c2i (JR/fget l_anyType :width))) 0.5)) (JR/add (double (JR/c2i (JR/invoke l_anyType :jm_Y_0))) (* (double (JR/c2i (JR/fget l_anyType :height))) 0.5)))))
(JR/signature 'GDPhysicsWorld :jm_center_1 "Lorg/allbinary/game/layout/GDObject;" 'jm_center_1)

    
(defn jm_attach_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name l_config (volatile! nil) l_anyType (volatile! nil) l_body (volatile! nil) l_rectangle (volatile! nil) l_w (volatile! nil) l_h (volatile! nil) l_circle (volatile! nil) l_radius (volatile! nil) l_entry (volatile! nil)](JR/method
        (if (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer)
            (do
            (JR/jreturn (JR/invoke (JR/fget this :bodies) :jm_get_1 l_layer))))
        (vreset! l_config (JR/invoke (JR/fget this :templates) :jm_get_1 l_name))
        (if (nil? @l_config)
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalStateException (str (JR/s "Missing Physics2 definition ") (JR/s l_name))))))
        (vreset! l_anyType (JR/fget l_layer :gdObject))
        (JR/invoke (JR/fget (JR/fget @l_config :body) :position) :jm_set_1 (GDPhysicsWorld/jm_center_1 this @l_anyType))
        (JR/fset (JR/fget @l_config :body) :angle (JR/f32 (java.lang.Math/toRadians (double (JR/invoke @l_anyType :jm_Angle_0)))))
        (vreset! l_body (JR/invoke (JR/fget this :world) :jm_createBody_1 (JR/fget @l_config :body)))
        (if (JR/fget @l_config :circle)
            (do
            (vreset! l_circle (CircleShape/jnew_0))
            (JR/invoke (JR/fget @l_circle :m_p) :jm_set_1 (GDPhysicsWorld/jm_point_2 this (JR/fget @l_config :offsetX) (JR/fget @l_config :offsetY)))
            (vreset! l_radius (if (> (JR/fget @l_config :width) 0) (JR/fget @l_config :width) (* (double (JR/c2i (unchecked-int (unchecked-add (JR/fget @l_anyType :width) (JR/fget @l_anyType :height))))) 0.25)))
            (JR/fset @l_circle :m_radius (JR/f32 (/ (double (max 0.1 @l_radius)) (JR/fget this :scale))))
            (JR/fset (JR/fget @l_config :fixture) :shape @l_circle))
            (do
            (vreset! l_rectangle (PolygonShape/jnew_0))
            (vreset! l_w (if (> (JR/fget @l_config :width) 0) (JR/fget @l_config :width) (JR/fget @l_anyType :width)))
            (vreset! l_h (if (> (JR/fget @l_config :height) 0) (JR/fget @l_config :height) (JR/fget @l_anyType :height)))
            (JR/invoke @l_rectangle :jm_setAsOrientedBox_4 (JR/f32 (/ (double (* (max 0.1 @l_w) 0.5)) (JR/fget this :scale))) (JR/f32 (/ (double (* (max 0.1 @l_h) 0.5)) (JR/fget this :scale))) (GDPhysicsWorld/jm_point_2 this (JR/fget @l_config :offsetX) (JR/fget @l_config :offsetY)) 0)
            (JR/fset (JR/fget @l_config :fixture) :shape @l_rectangle)))
        (JR/invoke @l_body :jm_createFixture_1 (JR/fget @l_config :fixture))
        (vreset! l_entry (GDPhysicsWorld_Entry/jnew_3 @l_body @l_config @l_anyType))
        (JR/fset @l_entry :seen (JR/fget this :frame))
        (JR/invoke (JR/fget this :bodies) :jm_put_2 l_layer @l_entry)
        @l_entry)))
(JR/signature 'GDPhysicsWorld :jm_attach_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_attach_2)

    
(defn jm_connect_4 [this p_type p_first p_second p_data]
  (let [ l_type p_type l_first p_first l_second p_second l_data p_data l_a (volatile! nil) l_b (volatile! nil) l_link (volatile! nil) l_drive (volatile! nil) l_handle (volatile! nil)](JR/method
        (if (JR/eq l_first l_second)
            (do
            (JR/jreturn 0)))
        (vreset! l_a (GDPhysicsWorld/jm_body_1 this l_first))
        (vreset! l_b (GDPhysicsWorld/jm_body_1 this l_second))
        (if (JR/sequals l_type "Physics2::AddMotorJoint")
            (do
            (vreset! l_link (FrictionJointDef/jnew_0))
            (JR/fset @l_link :bodyA @l_a)
            (JR/fset @l_link :bodyB @l_b)
            (JR/fset @l_link :collideConnected (JR/scall 'GDPhysicsJoints :jm_enabled_1 (JR/invoke l_data :jm_p_1 9)))
            (vreset! l_drive (GDPhysicsWorld_Drive/jnew_2 l_data (JR/fget this :scale)))
            (vreset! l_handle (JR/invoke (JR/fget this :world) :jm_createJoint_1 @l_link))
            (JR/invoke (JR/fget this :drives) :jm_put_2 @l_handle @l_drive)
            (JR/jreturn (GDPhysicsWorld/jm_add_1 this @l_handle))))
        (GDPhysicsWorld/jm_add_1 this (JR/invoke (JR/fget this :world) :jm_createJoint_1 (JR/scall 'GDPhysicsJoints :jm_create_5 l_type @l_a @l_b l_data (JR/fget this :scale)))))))
(JR/signature 'GDPhysicsWorld :jm_connect_4 "Ljava/lang/String;Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstruction;" 'jm_connect_4)

    
(defn jm_gear_1 [this p_data]
  (let [ l_data p_data l_first (volatile! nil) l_second (volatile! nil) l_gear (volatile! nil)](JR/method
        (vreset! l_first (JR/invoke (JR/fget this :joints) :jm_get_1 (JR/d2i (JR/invoke l_data :jm_n_1 2))))
        (vreset! l_second (JR/invoke (JR/fget this :joints) :jm_get_1 (JR/d2i (JR/invoke l_data :jm_n_1 3))))
        (if (or (or (JR/eq @l_first @l_second) (not (or (JR/instance-of @l_first 'RevoluteJoint) (JR/instance-of @l_first 'PrismaticJoint)))) (not (or (JR/instance-of @l_second 'RevoluteJoint) (JR/instance-of @l_second 'PrismaticJoint))))
            (do
            (JR/jreturn 0)))
        (vreset! l_gear (GearJointDef/jnew_0))
        (JR/fset @l_gear :joint1 @l_first)
        (JR/fset @l_gear :joint2 @l_second)
        (JR/fset @l_gear :bodyA (JR/invoke @l_first :jm_getBodyB_0))
        (JR/fset @l_gear :bodyB (JR/invoke @l_second :jm_getBodyB_0))
        (JR/fset @l_gear :ratio (if (== (JR/invoke (JR/invoke l_data :jm_p_1 4) :jm_length_0) 0) 1 (JR/f32 (JR/invoke l_data :jm_n_1 4))))
        (JR/fset @l_gear :collideConnected (JR/scall 'GDPhysicsJoints :jm_enabled_1 (JR/invoke l_data :jm_p_1 5)))
        (GDPhysicsWorld/jm_add_1 this (JR/invoke (JR/fget this :world) :jm_createJoint_1 @l_gear)))))
(JR/signature 'GDPhysicsWorld :jm_gear_1 "Lorg/allbinary/game/canvas/GDInstruction;" 'jm_gear_1)

    
(defn jm_sleeping_1 [this p_layer]
  (let [ l_layer p_layer]
        (and (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer) (not (JR/invoke (GDPhysicsWorld/jm_body_1 this l_layer) :jm_isAwake_0)))))
(JR/signature 'GDPhysicsWorld :jm_sleeping_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_sleeping_1)

    
(defn jm_firstJointBody_2 [this p_layer p_id]
  (let [ l_layer p_layer l_id p_id]
        (and (and (JR/invoke (JR/fget this :joints) :jm_containsKey_1 l_id) (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer)) (JR/eq (JR/invoke (JR/invoke (JR/fget this :joints) :jm_get_1 l_id) :jm_getBodyA_0) (GDPhysicsWorld/jm_body_1 this l_layer)))))
(JR/signature 'GDPhysicsWorld :jm_firstJointBody_2 "Lorg/allbinary/game/layer/GDGameLayer;I" 'jm_firstJointBody_2)

    
(defn jm_changeGravityY_1 [this p_data]
  (let [ l_data p_data]
        (GDPhysicsWorld/jm_gravity_2 this (JR/fget (JR/invoke (JR/fget this :world) :jm_getGravity_0) :x) (JR/invoke l_data :jm_speedValue_2 (JR/fget (JR/invoke (JR/fget this :world) :jm_getGravity_0) :y) 2))))
(JR/signature 'GDPhysicsWorld :jm_changeGravityY_1 "Lorg/allbinary/game/canvas/GDInstruction;" 'jm_changeGravityY_1)

    
(defn jm_jointValue_2 [this p_property p_id]
  (let [ l_property p_property l_id p_id l_joint (volatile! nil) l_drive (volatile! nil)](JR/method
        (vreset! l_joint (JR/invoke (JR/fget this :joints) :jm_get_1 l_id))
        (if (JR/invoke (JR/fget this :drives) :jm_containsKey_1 @l_joint)
            (do
            (vreset! l_drive (JR/invoke (JR/fget this :drives) :jm_get_1 @l_joint))
            (if (JR/sequals "MotorJointOffsetX" l_property)
                (do
                (JR/jreturn (* (JR/fget (JR/fget @l_drive :offset) :x) (JR/fget this :scale)))))
            (if (JR/sequals "MotorJointOffsetY" l_property)
                (do
                (JR/jreturn (* (JR/fget (JR/fget @l_drive :offset) :y) (JR/fget this :scale)))))
            (if (JR/sequals "MotorJointAngularOffset" l_property)
                (do
                (JR/jreturn (java.lang.Math/toDegrees (double (JR/fget @l_drive :angle))))))
            (if (JR/sequals "MotorJointMaxForce" l_property)
                (do
                (JR/jreturn (JR/fget @l_drive :force))))
            (if (JR/sequals "MotorJointMaxTorque" l_property)
                (do
                (JR/jreturn (JR/fget @l_drive :torque))))
            (if (JR/sequals "MotorJointCorrectionFactor" l_property)
                (do
                (JR/jreturn (JR/fget @l_drive :correction))))
            (JR/jreturn 0.0)))
        (JR/scall 'GDPhysicsJointSettings :jm_read_5 (JR/fget this :joints) @l_joint l_property (JR/fget this :scale) (JR/fget this :inverseStep)))))
(JR/signature 'GDPhysicsWorld :jm_jointValue_2 "Ljava/lang/String;I" 'jm_jointValue_2)

    
(defn jm_adjustJoint_2 [this p_type p_data]
  (let [ l_type p_type l_data p_data l_id (volatile! nil) l_joint (volatile! nil) l_property (volatile! nil) l_drive (volatile! nil) l_value (volatile! nil) l_lower (volatile! nil) l_upper (volatile! nil) l_enabled (volatile! nil)](JR/method
        (vreset! l_id (JR/d2i (JR/invoke l_data :jm_n_1 2)))
        (if (not (JR/invoke (JR/fget this :joints) :jm_containsKey_1 @l_id))
            (do
            (JR/jreturn)))
        (vreset! l_joint (JR/invoke (JR/fget this :joints) :jm_get_1 @l_id))
        (vreset! l_property (JR/invoke l_type :jm_substring_1 (JR/slength "Physics2::")))
        (JR/invoke (JR/invoke @l_joint :jm_getBodyA_0) :jm_setAwake_1 true)
        (JR/invoke (JR/invoke @l_joint :jm_getBodyB_0) :jm_setAwake_1 true)
        (if (JR/invoke @l_property :jm_startsWith_1 "Enable")
            (do
            (vreset! l_enabled (JR/scall 'GDPhysicsJoints :jm_enabled_1 (JR/invoke l_data :jm_p_1 3)))
            (if (JR/instance-of @l_joint 'RevoluteJoint)
                (do
                (if (JR/sequals @l_property "EnableRevoluteJointLimits")
                    (do
                    (JR/invoke @l_joint :jm_enableLimit_1 @l_enabled))
                    (if (JR/sequals @l_property "EnableRevoluteJointMotor")
                    (do
                    (JR/invoke @l_joint :jm_enableMotor_1 @l_enabled)))))
                (if (JR/instance-of @l_joint 'PrismaticJoint)
                (do
                (if (JR/sequals @l_property "EnablePrismaticJointLimits")
                    (do
                    (JR/invoke @l_joint :jm_enableLimit_1 @l_enabled))
                    (if (JR/sequals @l_property "EnablePrismaticJointMotor")
                    (do
                    (JR/invoke @l_joint :jm_enableMotor_1 @l_enabled)))))
                (if (and (JR/instance-of @l_joint 'WheelJoint) (JR/sequals @l_property "EnableWheelJointMotor"))
                (do
                (JR/invoke @l_joint :jm_enableMotor_1 @l_enabled))))))
            (if (and (JR/sequals @l_property "RevoluteJointLimits") (JR/instance-of @l_joint 'RevoluteJoint))
            (do
            (vreset! l_lower (JR/f32 (java.lang.Math/toRadians (double (JR/invoke l_data :jm_n_1 3)))))
            (vreset! l_upper (JR/f32 (java.lang.Math/toRadians (double (JR/invoke l_data :jm_n_1 4)))))
            (if (<= @l_lower @l_upper)
                (do
                (JR/invoke @l_joint :jm_setLimits_2 @l_lower @l_upper))))
            (if (and (JR/sequals @l_property "PrismaticJointLimits") (JR/instance-of @l_joint 'PrismaticJoint))
            (do
            (vreset! l_lower (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 3))) (JR/fget this :scale)))
            (vreset! l_upper (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 4))) (JR/fget this :scale)))
            (if (<= @l_lower @l_upper)
                (do
                (JR/invoke @l_joint :jm_setLimits_2 @l_lower @l_upper))))
            (if (JR/invoke (JR/fget this :drives) :jm_containsKey_1 @l_joint)
            (do
            (vreset! l_drive (JR/invoke (JR/fget this :drives) :jm_get_1 @l_joint))
            (if (JR/sequals @l_property "MotorJointOffset")
                (do
                (JR/invoke (JR/fget @l_drive :offset) :jm_setXY_2 (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 3))) (JR/fget this :scale)) (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 4))) (JR/fget this :scale))))
                (do
                (vreset! l_value (JR/f32 (JR/invoke l_data :jm_speedValue_2 (GDPhysicsWorld/jm_jointValue_2 this @l_property @l_id) 3)))
                (if (and (JR/sequals @l_property "MotorJointMaxForce") (>= @l_value 0.0))
                    (do
                    (JR/fset @l_drive :force @l_value))
                    (if (and (JR/sequals @l_property "MotorJointMaxTorque") (>= @l_value 0.0))
                    (do
                    (JR/fset @l_drive :torque @l_value))
                    (if (and (and (JR/sequals @l_property "MotorJointCorrectionFactor") (>= @l_value 0.0)) (<= @l_value 1.0))
                    (do
                    (JR/fset @l_drive :correction @l_value))
                    (if (JR/sequals @l_property "MotorJointAngularOffset")
                    (do
                    (JR/fset @l_drive :angle (JR/f32 (java.lang.Math/toRadians (double @l_value))))))))))))
            (do
            (JR/scall 'GDPhysicsJointSettings :jm_update_4 @l_joint @l_property (JR/invoke l_data :jm_speedValue_2 (GDPhysicsWorld/jm_jointValue_2 this @l_property @l_id) 3) (JR/fget this :scale))))))))))
(JR/signature 'GDPhysicsWorld :jm_adjustJoint_2 "Ljava/lang/String;Lorg/allbinary/game/canvas/GDInstruction;" 'jm_adjustJoint_2)

    
(defn jm_add_1 [this p_joint]
  (let [ l_joint p_joint l_id (volatile! nil)]
        (vreset! l_id (JR/finc this :sequence 1 :int false))
        (JR/invoke (JR/fget this :joints) :jm_put_2 @l_id l_joint)
        (JR/invoke (JR/invoke l_joint :jm_getBodyB_0) :jm_setAwake_1 true)
        @l_id))
(JR/signature 'GDPhysicsWorld :jm_add_1 "Lorg/jbox2d/dynamics/joints/Joint;" 'jm_add_1)

    
(defn jm_mouse_6 [this p_layer p_x p_y p_force p_frequency p_damping]
  (let [ l_layer p_layer l_x p_x l_y p_y l_force p_force l_frequency p_frequency l_damping p_damping l_joint (volatile! nil)]
        (vreset! l_joint (MouseJointDef/jnew_0))
        (JR/fset @l_joint :bodyA (JR/fget this :fixed))
        (JR/fset @l_joint :bodyB (JR/fget (GDPhysicsWorld/jm_attach_2 this l_layer (JR/fget (JR/fget l_layer :gdObject) :name)) :body))
        (JR/invoke (JR/fget @l_joint :target) :jm_set_1 (GDPhysicsWorld/jm_point_2 this l_x l_y))
        (JR/fset @l_joint :maxForce (JR/f32 (max 0 l_force)))
        (JR/fset @l_joint :frequencyHz (if (> l_frequency 0.0) (JR/f32 l_frequency) 1))
        (JR/fset @l_joint :dampingRatio (JR/f32 (max 0 l_damping)))
        (GDPhysicsWorld/jm_add_1 this (JR/invoke (JR/fget this :world) :jm_createJoint_1 @l_joint))))
(JR/signature 'GDPhysicsWorld :jm_mouse_6 "Lorg/allbinary/game/layer/GDGameLayer;DDDDD" 'jm_mouse_6)

    
(defn jm_target_3 [this p_id p_x p_y]
  (let [ l_id p_id l_x p_x l_y p_y]
        (if (JR/instance-of (JR/invoke (JR/fget this :joints) :jm_get_1 l_id) 'MouseJoint)
            (do
            (JR/invoke (JR/invoke (JR/fget this :joints) :jm_get_1 l_id) :jm_setTarget_1 (GDPhysicsWorld/jm_point_2 this l_x l_y))))))
(JR/signature 'GDPhysicsWorld :jm_target_3 "IDD" 'jm_target_3)

    
(defn jm_remove_1 [this p_id]
  (let [ l_id p_id l_joint (volatile! nil)]
        (if (JR/invoke (JR/fget this :joints) :jm_containsKey_1 l_id)
            (do
            (vreset! l_joint (JR/invoke (JR/fget this :joints) :jm_remove_1 l_id))
            (JR/invoke (JR/fget this :drives) :jm_remove_1 @l_joint)
            (JR/invoke (JR/fget this :world) :jm_destroyJoint_1 @l_joint)))))
(JR/signature 'GDPhysicsWorld :jm_remove_1 "I" 'jm_remove_1)

    
(defn jm_pivot_10 [this p_layer p_x p_y p_limit p_reference p_lower p_upper p_motor p_speed p_torque]
  (let [ l_layer p_layer l_x p_x l_y p_y l_limit p_limit l_reference p_reference l_lower p_lower l_upper p_upper l_motor p_motor l_speed p_speed l_torque p_torque l_joint (volatile! nil)]
        (vreset! l_joint (RevoluteJointDef/jnew_0))
        (JR/invoke @l_joint :jm_initialize_3 (JR/fget this :fixed) (JR/fget (GDPhysicsWorld/jm_attach_2 this l_layer (JR/fget (JR/fget l_layer :gdObject) :name)) :body) (GDPhysicsWorld/jm_point_2 this l_x l_y))
        (JR/fset @l_joint :referenceAngle (JR/f32 (java.lang.Math/toRadians (double l_reference))))
        (JR/fset @l_joint :enableLimit l_limit)
        (JR/fset @l_joint :lowerAngle (JR/f32 (java.lang.Math/toRadians (double l_lower))))
        (JR/fset @l_joint :upperAngle (JR/f32 (java.lang.Math/toRadians (double l_upper))))
        (JR/fset @l_joint :enableMotor l_motor)
        (JR/fset @l_joint :motorSpeed (JR/f32 (java.lang.Math/toRadians (double l_speed))))
        (JR/fset @l_joint :maxMotorTorque (JR/f32 l_torque))
        (GDPhysicsWorld/jm_add_1 this (JR/invoke (JR/fget this :world) :jm_createJoint_1 @l_joint))))
(JR/signature 'GDPhysicsWorld :jm_pivot_10 "Lorg/allbinary/game/layer/GDGameLayer;DDZDDDZDD" 'jm_pivot_10)

    
(defn jm_reactionForce_1 [this p_id]
  (let [ l_id p_id l_force (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :joints) :jm_containsKey_1 l_id))
            (do
            (JR/jreturn 0.0)))
        (vreset! l_force (Vec2/jnew_0))
        (JR/invoke (JR/invoke (JR/fget this :joints) :jm_get_1 l_id) :jm_getReactionForce_2 60 @l_force)
        (double (JR/c2i (JR/invoke @l_force :jm_length_0))))))
(JR/signature 'GDPhysicsWorld :jm_reactionForce_1 "I" 'jm_reactionForce_1)

    
(defn jm_body_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fget (GDPhysicsWorld/jm_attach_2 this l_layer (JR/fget (JR/fget l_layer :gdObject) :name)) :body)))
(JR/signature 'GDPhysicsWorld :jm_body_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_body_1)

    
(defn jm_stationary_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/eq (JR/invoke (GDPhysicsWorld/jm_body_1 this l_layer) :jm_getType_0) (JR/sget 'BodyType "STATIC"))))
(JR/signature 'GDPhysicsWorld :jm_stationary_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_stationary_1)

    
(defn jm_stationaryMode_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (GDPhysicsWorld/jm_body_1 this l_layer) :jm_setType_1 (JR/sget 'BodyType "STATIC"))))
(JR/signature 'GDPhysicsWorld :jm_stationaryMode_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_stationaryMode_1)

    
(defn jm_fixedRotation_2 [this p_layer p_fixed]
  (let [ l_layer p_layer l_fixed p_fixed l_body (volatile! nil)]
        (vreset! l_body (GDPhysicsWorld/jm_body_1 this l_layer))
        (if (not= (JR/invoke @l_body :jm_isFixedRotation_0) l_fixed)
            (do
            (if l_fixed
                (do
                (JR/invoke @l_body :jm_setAngularVelocity_1 0)))
            (JR/invoke @l_body :jm_setFixedRotation_1 l_fixed)
            (JR/invoke @l_body :jm_setAwake_1 true)))))
(JR/signature 'GDPhysicsWorld :jm_fixedRotation_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_fixedRotation_2)

    
(defn jm_resizeCircle_2 [this p_layer p_diameter]
  (let [ l_layer p_layer l_diameter p_diameter l_entry (volatile! nil) l_circle (volatile! nil)](JR/method
        (vreset! l_entry (JR/invoke (JR/fget this :bodies) :jm_get_1 l_layer))
        (if (or (nil? @l_entry) (not (JR/fget (JR/fget @l_entry :config) :circle)))
            (do
            (JR/jreturn)))
        (vreset! l_circle (CircleShape/jnew_0))
        (JR/invoke (JR/fget @l_circle :m_p) :jm_set_1 (GDPhysicsWorld/jm_point_2 this (JR/fget (JR/fget @l_entry :config) :offsetX) (JR/fget (JR/fget @l_entry :config) :offsetY)))
        (JR/fset @l_circle :m_radius (JR/f32 (/ (double (max 0.1 (* (double (JR/c2i l_diameter)) 0.5))) (JR/fget this :scale))))
        (JR/fset (JR/fget (JR/fget @l_entry :config) :fixture) :shape @l_circle)
        (JR/invoke (JR/fget @l_entry :body) :jm_destroyFixture_1 (JR/invoke (JR/fget @l_entry :body) :jm_getFixtureList_0))
        (JR/invoke (JR/fget @l_entry :body) :jm_createFixture_1 (JR/fget (JR/fget @l_entry :config) :fixture))
        (JR/invoke (JR/fget @l_entry :body) :jm_setTransform_2 (GDPhysicsWorld/jm_center_1 this (JR/fget l_layer :gdObject)) (JR/invoke (JR/fget @l_entry :body) :jm_getAngle_0)))))
(JR/signature 'GDPhysicsWorld :jm_resizeCircle_2 "Lorg/allbinary/game/layer/GDGameLayer;I" 'jm_resizeCircle_2)

    
(defn jm_velocity_2 [this p_layer p_velocityX]
  (let [ l_layer p_layer l_velocityX p_velocityX l_v (volatile! nil)]
        (vreset! l_v (JR/invoke (GDPhysicsWorld/jm_body_1 this l_layer) :jm_getLinearVelocity_0))
        (double (JR/c2i (* (if l_velocityX (JR/fget @l_v :x) (JR/fget @l_v :y)) (JR/fget this :scale))))))
(JR/signature 'GDPhysicsWorld :jm_velocity_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_velocity_2)

    
(defn jm_velocity_3 [this p_layer p_x p_y]
  (let [ l_layer p_layer l_x p_x l_y p_y l_body (volatile! nil)]
        (vreset! l_body (GDPhysicsWorld/jm_body_1 this l_layer))
        (JR/invoke @l_body :jm_setLinearVelocity_1 (GDPhysicsWorld/jm_point_2 this l_x l_y))
        (JR/invoke @l_body :jm_setAwake_1 true)))
(JR/signature 'GDPhysicsWorld :jm_velocity_3 "Lorg/allbinary/game/layer/GDGameLayer;DD" 'jm_velocity_3)

    
(defn jm_damping_1 [this p_layer]
  (let [ l_layer p_layer]
        (double (JR/c2i (JR/invoke (GDPhysicsWorld/jm_body_1 this l_layer) :jm_getLinearDamping_0)))))
(JR/signature 'GDPhysicsWorld :jm_damping_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_damping_1)

    
(defn jm_damping_2 [this p_layer p_value]
  (let [ l_layer p_layer l_value p_value]
        (JR/invoke (GDPhysicsWorld/jm_body_1 this l_layer) :jm_setLinearDamping_1 (JR/f32 (max 0 l_value)))))
(JR/signature 'GDPhysicsWorld :jm_damping_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_damping_2)

    
(defn jm_torque_2 [this p_layer p_value]
  (let [ l_layer p_layer l_value p_value]
        (JR/invoke (GDPhysicsWorld/jm_body_1 this l_layer) :jm_applyTorque_1 (JR/f32 l_value))))
(JR/signature 'GDPhysicsWorld :jm_torque_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_torque_2)

    
(defn jm_dragging_1 [this p_layer]
  (let [ l_layer p_layer]
        (and (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer) (> (JR/fget (JR/invoke (JR/fget this :bodies) :jm_get_1 l_layer) :dragId) 0))))
(JR/signature 'GDPhysicsWorld :jm_dragging_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_dragging_1)

    
(defn jm_release_1 [this p_layer]
  (let [ l_layer p_layer l_entry (volatile! nil)]
        (if (GDPhysicsWorld/jm_dragging_1 this l_layer)
            (do
            (vreset! l_entry (JR/invoke (JR/fget this :bodies) :jm_get_1 l_layer))
            (GDPhysicsWorld/jm_remove_1 this (JR/fget @l_entry :dragId))
            (JR/fset @l_entry :dragId 0)))))
(JR/signature 'GDPhysicsWorld :jm_release_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_release_1)

    
(defn jm_dragButton_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name]
        (if (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer)
            (do
            (JR/fset (JR/fget (JR/invoke (JR/fget this :bodies) :jm_get_1 l_layer) :config) :button l_name)))))
(JR/signature 'GDPhysicsWorld :jm_dragButton_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_dragButton_2)

    
(defn jm_dragSetting_3 [this p_layer p_property p_value]
  (let [ l_layer p_layer l_property p_property l_value p_value l_config (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer))
            (do
            (JR/jreturn)))
        (vreset! l_config (JR/fget (JR/invoke (JR/fget this :bodies) :jm_get_1 l_layer) :config))
        (if (JR/sequals "SetMaxForce" l_property)
            (do
            (JR/fset @l_config :force l_value)))
        (if (JR/sequals "SetFrequency" l_property)
            (do
            (JR/fset @l_config :frequency l_value)))
        (if (JR/sequals "SetDamping" l_property)
            (do
            (JR/fset @l_config :damping l_value))))))
(JR/signature 'GDPhysicsWorld :jm_dragSetting_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;D" 'jm_dragSetting_3)

    
(defn jm_mass_1 [this p_layer]
  (let [ l_layer p_layer l_body (volatile! nil)](JR/method
        (if (and (not (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer)) (not (JR/invoke (JR/fget this :templates) :jm_containsKey_1 (JR/fget (JR/fget l_layer :gdObject) :name))))
            (do
            (JR/jreturn 0.0)))
        (vreset! l_body (GDPhysicsWorld/jm_body_1 this l_layer))
        (JR/invoke @l_body :jm_setAwake_1 true)
        (double (JR/c2i (JR/invoke @l_body :jm_getMass_0))))))
(JR/signature 'GDPhysicsWorld :jm_mass_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_mass_1)

    
(defn jm_massCenter_2 [this p_layer p_horizontal]
  (let [ l_layer p_layer l_horizontal p_horizontal l_center (volatile! nil)](JR/method
        (if (and (not (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer)) (not (JR/invoke (JR/fget this :templates) :jm_containsKey_1 (JR/fget (JR/fget l_layer :gdObject) :name))))
            (do
            (JR/jreturn (double (JR/c2i (if l_horizontal (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterX_0) (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterY_0)))))))
        (vreset! l_center (JR/invoke (GDPhysicsWorld/jm_body_1 this l_layer) :jm_getWorldCenter_0))
        (double (JR/c2i (* (if l_horizontal (JR/fget @l_center :x) (JR/fget @l_center :y)) (JR/fget this :scale)))))))
(JR/signature 'GDPhysicsWorld :jm_massCenter_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_massCenter_2)

    
(defn jm_impulseToward_6 [this p_layer p_magnitude p_x p_y p_px p_py]
  (let [ l_layer p_layer l_magnitude p_magnitude l_x p_x l_y p_y l_px p_px l_py p_py l_position (volatile! nil) l_angle (volatile! nil)]
        (vreset! l_position (JR/invoke (GDPhysicsWorld/jm_body_1 this l_layer) :jm_getPosition_0))
        (vreset! l_angle (java.lang.Math/atan2 (double (- (/ (double l_y) (double (JR/c2i (JR/fget this :scale)))) (double (JR/c2i (JR/fget @l_position :y))))) (double (- (/ (double l_x) (double (JR/c2i (JR/fget this :scale)))) (double (JR/c2i (JR/fget @l_position :x)))))))
        (GDPhysicsWorld/jm_impulseAt_5 this l_layer (* l_magnitude (java.lang.Math/cos (double @l_angle))) (* l_magnitude (java.lang.Math/sin (double @l_angle))) l_px l_py)))
(JR/signature 'GDPhysicsWorld :jm_impulseToward_6 "Lorg/allbinary/game/layer/GDGameLayer;DDDDD" 'jm_impulseToward_6)

    
(defn jm_impulseAt_5 [this p_layer p_x p_y p_px p_py]
  (let [ l_layer p_layer l_x p_x l_y p_y l_px p_px l_py p_py]
        (JR/invoke (GDPhysicsWorld/jm_body_1 this l_layer) :jm_applyLinearImpulse_2 (JR/scall 'Vec2 :jm_of_2 (JR/f32 l_x) (JR/f32 l_y)) (GDPhysicsWorld/jm_point_2 this l_px l_py))))
(JR/signature 'GDPhysicsWorld :jm_impulseAt_5 "Lorg/allbinary/game/layer/GDGameLayer;DDDD" 'jm_impulseAt_5)

    
(defn jm_forceAt_5 [this p_layer p_x p_y p_px p_py]
  (let [ l_layer p_layer l_x p_x l_y p_y l_px p_px l_py p_py]
        (JR/invoke (GDPhysicsWorld/jm_body_1 this l_layer) :jm_applyForce_2 (JR/scall 'Vec2 :jm_of_2 (JR/f32 l_x) (JR/f32 l_y)) (GDPhysicsWorld/jm_point_2 this l_px l_py))))
(JR/signature 'GDPhysicsWorld :jm_forceAt_5 "Lorg/allbinary/game/layer/GDGameLayer;DDDD" 'jm_forceAt_5)

    
(defn jm_dynamic_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget (GDPhysicsWorld/jm_attach_2 this l_layer (JR/fget (JR/fget l_layer :gdObject) :name)) :body) :jm_setType_1 (JR/sget 'BodyType "DYNAMIC"))))
(JR/signature 'GDPhysicsWorld :jm_dynamic_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_dynamic_1)

    
(defn jm_force_6 [this p_layer p_strength p_x p_y p_px p_py]
  (let [ l_layer p_layer l_strength p_strength l_x p_x l_y p_y l_px p_px l_py p_py l_body (volatile! nil) l_direction (volatile! nil)]
        (vreset! l_body (JR/fget (GDPhysicsWorld/jm_attach_2 this l_layer (JR/fget (JR/fget l_layer :gdObject) :name)) :body))
        (vreset! l_direction (JR/invoke (GDPhysicsWorld/jm_point_2 this l_x l_y) :jm_sub_1 (JR/invoke @l_body :jm_getPosition_0)))
        (if (> (JR/invoke @l_direction :jm_normalize_0) 0.0)
            (do
            (JR/invoke @l_body :jm_applyForce_2 (JR/invoke @l_direction :jm_mulLocal_1 (JR/f32 l_strength)) (GDPhysicsWorld/jm_point_2 this l_px l_py))))))
(JR/signature 'GDPhysicsWorld :jm_force_6 "Lorg/allbinary/game/layer/GDGameLayer;DDDDD" 'jm_force_6)

    
(defn jm_touching_3_oLorg_allbinary_game_layer_GDGameLayer_Ljava_util_ArrayList_Z [this p_layer p_others p_started]
  (let [ l_layer p_layer l_others p_others l_started p_started l_ (volatile! nil) l_other (volatile! nil)](JR/method
        (let [jfe_N124878 (JR/invoke l_others :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N124878 :jm_hasNext_0) (vreset! l_other (JR/invoke jfe_N124878 :jm_next_0))
            (if (GDPhysicsWorld/jm_touching_3 this l_layer @l_other l_started)
                (do
                (JR/jreturn true)))))
        false)))
(JR/signature 'GDPhysicsWorld :jm_touching_3 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/util/ArrayList;Z" 'jm_touching_3_oLorg_allbinary_game_layer_GDGameLayer_Ljava_util_ArrayList_Z)

(declare jm_touching_3_oLorg_allbinary_game_layer_GDGameLayer_Ljava_util_ArrayList_Z jm_touching_3_oLorg_allbinary_game_layer_GDGameLayer_Lorg_allbinary_game_layer_GDGameLayer_Z)
(defn jm_touching_3 [& jargs]
  (JR/overload "jm_touching_3" [["Lorg/allbinary/game/layer/GDGameLayer;Ljava/util/ArrayList;Z" jm_touching_3_oLorg_allbinary_game_layer_GDGameLayer_Ljava_util_ArrayList_Z]["Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;Z" jm_touching_3_oLorg_allbinary_game_layer_GDGameLayer_Lorg_allbinary_game_layer_GDGameLayer_Z]] (rest jargs) jargs))

    
(defn jm_touching_3_oLorg_allbinary_game_layer_GDGameLayer_Lorg_allbinary_game_layer_GDGameLayer_Z [this p_layer p_other p_started]
  (let [ l_layer p_layer l_other p_other l_started p_started l_entry (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_layer))
            (do
            (JR/jreturn false)))
        (vreset! l_entry (JR/invoke (JR/fget this :bodies) :jm_get_1 l_layer))
        (if (not (JR/fget @l_entry :trackingContacts))
            (do
            (JR/fset @l_entry :trackingContacts true)
            (JR/invoke (JR/fget @l_entry :contacts) :jm_sample_1 (JR/fget @l_entry :body))))
        (and (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 l_other) (JR/invoke (JR/fget @l_entry :contacts) :jm_touching_2 (JR/fget (JR/invoke (JR/fget this :bodies) :jm_get_1 l_other) :body) l_started)))))
(JR/signature 'GDPhysicsWorld :jm_touching_3 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_touching_3_oLorg_allbinary_game_layer_GDGameLayer_Lorg_allbinary_game_layer_GDGameLayer_Z)

    
(defn jm_step_2 [this p_state p_elapsed]
  (let [ l_state p_state l_elapsed p_elapsed l_it (volatile! nil) l_layer (volatile! nil) l_entry (volatile! nil) l_anyType (volatile! nil) l_moved (volatile! nil) l_position (volatile! nil) l_joints (volatile! nil) l_joint (volatile! nil) l_config (volatile! nil) l_active (volatile! nil) l_seconds (volatile! nil) l_ (volatile! nil) l_steps (volatile! nil) l_ (volatile! nil) l_ (volatile! nil) l_frameIndex (volatile! nil) l_ (volatile! nil) l_target (volatile! nil) l_focus (volatile! nil) l_util (volatile! nil) l_ (volatile! nil) l_camera (volatile! nil)](JR/method
        (JR/invoke (JR/fget this :contactQueries) :jm_clear_0)
        (vreset! l_it (JR/invoke (JR/invoke (JR/fget this :bodies) :jm_keySet_0) :jm_iterator_0))
        (JR/jwhile false true (JR/invoke @l_it :jm_hasNext_0)
            (vreset! l_layer (JR/invoke @l_it :jm_next_0))
            (vreset! l_entry (JR/invoke (JR/fget this :bodies) :jm_get_1 @l_layer))
            (if (and (JR/eq (JR/fget @l_entry :seen) (JR/fget this :frame)) (not (JR/invoke @l_layer :jm_isDestroyed_0)))
                (do
                (vreset! l_anyType (JR/fget @l_layer :gdObject))
                (vreset! l_moved (and (or (not (JR/eq (JR/fget @l_entry :x) (JR/invoke @l_anyType :jm_X_0))) (not (JR/eq (JR/fget @l_entry :y) (JR/invoke @l_anyType :jm_Y_0)))) (> (JR/invoke (JR/fget l_state :eventForces) :jm_speed_1 @l_layer) 0.0)))
                (if (or @l_moved (not (JR/eq (JR/fget @l_entry :angle) (JR/invoke @l_anyType :jm_Angle_0))))
                    (do
                    (vreset! l_position (if @l_moved (GDPhysicsWorld/jm_center_1 this @l_anyType) (JR/invoke (JR/fget @l_entry :body) :jm_getPosition_0)))
                    (JR/invoke (JR/fget @l_entry :body) :jm_setTransform_2 @l_position (JR/f32 (java.lang.Math/toRadians (double (JR/invoke @l_anyType :jm_Angle_0)))))
                    (JR/invoke (JR/fget @l_entry :body) :jm_setAwake_1 true)))))
            (if (or (not (JR/eq (JR/fget @l_entry :seen) (JR/fget this :frame))) (JR/invoke @l_layer :jm_isDestroyed_0))
                (do
                (vreset! l_joints (JR/invoke (JR/invoke (JR/fget this :joints) :jm_values_0) :jm_iterator_0))
                (JR/jwhile false false (JR/invoke @l_joints :jm_hasNext_0)
                    (vreset! l_joint (JR/invoke @l_joints :jm_next_0))
                    (if (or (JR/eq (JR/invoke @l_joint :jm_getBodyB_0) (JR/fget @l_entry :body)) (JR/eq (JR/invoke @l_joint :jm_getBodyA_0) (JR/fget @l_entry :body)))
                        (do
                        (JR/invoke (JR/fget this :drives) :jm_remove_1 @l_joint)
                        (JR/invoke @l_joints :jm_remove_0))))
                (JR/invoke (JR/fget this :world) :jm_destroyBody_1 (JR/fget @l_entry :body))
                (JR/invoke @l_it :jm_remove_0)
                (JR/jcontinue)))
            (vreset! l_config (JR/fget @l_entry :config))
            (if (> (JR/invoke (JR/fget @l_config :activationName) :jm_length_0) 0)
                (do
                (vreset! l_active (JR/invoke l_state :jm_enabled_2 @l_layer (JR/fget @l_config :activationName)))
                (if (not= (JR/invoke (JR/fget @l_entry :body) :jm_isActive_0) @l_active)
                    (do
                    (if @l_active
                        (do
                        (JR/invoke (JR/fget @l_entry :body) :jm_setTransform_2 (GDPhysicsWorld/jm_center_1 this (JR/fget @l_layer :gdObject)) (JR/f32 (java.lang.Math/toRadians (double (JR/invoke (JR/fget @l_layer :gdObject) :jm_Angle_0)))))
                        (JR/invoke (JR/fget @l_entry :body) :jm_setAwake_1 true)))
                    (JR/invoke (JR/fget @l_entry :body) :jm_setActive_1 @l_active)))
                (if (not @l_active)
                    (do
                    (if (> (JR/fget @l_entry :dragId) 0)
                        (do
                        (GDPhysicsWorld/jm_remove_1 this (JR/fget @l_entry :dragId))
                        (JR/fset @l_entry :dragId 0)))
                    (JR/invoke (JR/fget @l_entry :contacts) :jm_begin_1 (JR/fget @l_entry :body))
                    (JR/jcontinue)))))
            (if (JR/fget @l_entry :trackingContacts)
                (do
                (JR/invoke (JR/fget this :contactQueries) :jm_add_1 @l_entry)))
            (if (not (JR/fget @l_config :draggable))
                (do
                (JR/jcontinue)))
            (if (and (and (JR/eq (JR/fget @l_entry :dragId) 0) (JR/fget l_state :touchStarted)) (JR/invoke l_state :jm_pointerDown_1 (JR/fget @l_config :button)))
                (do
                (JR/fset @l_entry :dragPointer (JR/invoke l_state :jm_physicsPress_1 @l_layer))
                (if (not (JR/eq (JR/fget @l_entry :dragPointer) (JR/sget 'GDInstructionState "NO_PHYSICS_POINTER")))
                    (do
                    (JR/fset @l_entry :dragId (GDPhysicsWorld/jm_mouse_6 this @l_layer (JR/invoke l_state :jm_physicsPointer_4 @l_layer (JR/fget @l_entry :dragPointer) true true) (JR/invoke l_state :jm_physicsPointer_4 @l_layer (JR/fget @l_entry :dragPointer) true false) (JR/fget @l_config :force) (JR/fget @l_config :frequency) (JR/fget @l_config :damping)))))))
            (if (> (JR/fget @l_entry :dragId) 0)
                (do
                (if (and (JR/invoke l_state :jm_pointerDown_1 (JR/fget @l_config :button)) (JR/invoke l_state :jm_physicsHeld_1 (JR/fget @l_entry :dragPointer)))
                    (do
                    (GDPhysicsWorld/jm_target_3 this (JR/fget @l_entry :dragId) (JR/invoke l_state :jm_physicsPointer_4 @l_layer (JR/fget @l_entry :dragPointer) false true) (JR/invoke l_state :jm_physicsPointer_4 @l_layer (JR/fget @l_entry :dragPointer) false false)))
                    (do
                    (GDPhysicsWorld/jm_remove_1 this (JR/fget @l_entry :dragId))
                    (JR/fset @l_entry :dragId 0))))))
        (if (<= l_elapsed 0)
            (do
            (JR/jreturn)))
        (if (== (JR/fget this :rate) 0.0)
            (do
            (JR/invoke (JR/fget this :world) :jm_clearForces_0)
            (JR/jreturn)))
        (vreset! l_seconds (JR/f32 (JR/div (* (min 100 l_elapsed) (JR/fget this :rate)) 1000)))
        (let [jfe_N128331 (JR/invoke (JR/fget this :contactQueries) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N128331 :jm_hasNext_0) (vreset! l_entry (JR/invoke jfe_N128331 :jm_next_0))
            (JR/invoke (JR/fget @l_entry :contacts) :jm_begin_1 (JR/fget @l_entry :body))))
        (vreset! l_steps (min 60 (max 1 (JR/d2i (java.lang.Math/ceil (double (* @l_seconds 60.0)))))))
        (do (vreset! l_frameIndex 0)
            (JR/jfor false false (< @l_frameIndex @l_steps) (do (JR/vinc l_frameIndex 1 :int false))
            (if (not (JR/invoke (JR/fget this :drives) :jm_isEmpty_0))
                (do
                (let [jfe_N128590 (JR/invoke (JR/invoke (JR/fget this :drives) :jm_keySet_0) :jm_iterator_0)]
                    (JR/jwhile false false (JR/invoke jfe_N128590 :jm_hasNext_0) (vreset! l_joint (JR/invoke jfe_N128590 :jm_next_0))
                    (JR/invoke (JR/invoke (JR/fget this :drives) :jm_get_1 @l_joint) :jm_step_2 @l_joint (/ (double @l_seconds) (JR/f32 @l_steps)))))))
            (if (> @l_seconds 0.0)
                (do
                (JR/fset this :inverseStep (/ (double (JR/f32 @l_steps)) @l_seconds))))
            (JR/invoke (JR/fget this :pool) :jm_step_4 (JR/fget this :world) (/ (double @l_seconds) (JR/f32 @l_steps)) 8 4)
            (let [jfe_N128862 (JR/invoke (JR/fget this :contactQueries) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N128862 :jm_hasNext_0) (vreset! l_entry (JR/invoke jfe_N128862 :jm_next_0))
                (JR/invoke (JR/fget @l_entry :contacts) :jm_sample_1 (JR/fget @l_entry :body))))))
        (JR/invoke (JR/fget this :world) :jm_clearForces_0)
        (let [jfe_N129050 (JR/invoke (JR/invoke (JR/fget this :bodies) :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N129050 :jm_hasNext_0) (vreset! l_layer (JR/invoke jfe_N129050 :jm_next_0))
            (vreset! l_entry (JR/invoke (JR/fget this :bodies) :jm_get_1 @l_layer))
            (if (or (not (JR/invoke (JR/fget @l_entry :body) :jm_isActive_0)) (JR/eq (JR/invoke (JR/fget @l_entry :body) :jm_getType_0) (JR/sget 'BodyType "STATIC")))
                (do
                (JR/jcontinue)))
            (vreset! l_anyType (JR/fget @l_layer :gdObject))
            (vreset! l_position (JR/invoke (JR/fget @l_entry :body) :jm_getPosition_0))
            (JR/fset @l_entry :x (java.lang.Math/round (double (- (* (JR/fget @l_position :x) (JR/fget this :scale)) (* (JR/f32 (JR/fget @l_anyType :width)) 0.5)))))
            (JR/fset @l_entry :y (java.lang.Math/round (double (- (* (JR/fget @l_position :y) (JR/fget this :scale)) (* (JR/f32 (JR/fget @l_anyType :height)) 0.5)))))
            (JR/fset @l_entry :angle (JR/i16 (java.lang.Math/round (double (rem (java.lang.Math/toDegrees (double (JR/invoke (JR/fget @l_entry :body) :jm_getAngle_0))) 360.0)))))
            (JR/invoke @l_layer :jm_setPosition_3 (JR/fget @l_entry :x) (JR/fget @l_entry :y) (JR/invoke @l_layer :jm_getZP_0))
            (if (not (JR/eq (JR/fget @l_entry :angle) (JR/invoke @l_anyType :jm_Angle_0)))
                (do
                (JR/invoke @l_anyType :jm_setAngle_2 (JR/fget @l_entry :angle) @l_layer)))
            (JR/invoke @l_layer :jm_updateGDObject_1 l_elapsed)
            (JR/fset @l_entry :angle (JR/invoke @l_anyType :jm_Angle_0))))
        (let [jfe_N129929 (JR/invoke (JR/invoke (JR/fget this :cameraTargets) :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N129929 :jm_hasNext_0) (vreset! l_camera (JR/invoke jfe_N129929 :jm_next_0))
            (vreset! l_target (JR/invoke (JR/fget this :cameraTargets) :jm_get_1 @l_camera))
            (if (and (JR/invoke (JR/fget this :bodies) :jm_containsKey_1 @l_target) (not (JR/invoke @l_target :jm_isDestroyed_0)))
                (do
                (vreset! l_focus (JR/fget @l_target :gdObject))
                (vreset! l_util (JR/scall 'GDUtil :jm_getInstance_0))
                (JR/invoke l_state :jm_centerWorldView_3 @l_camera (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke @l_focus :jm_X_0) (JR/idiv (JR/fget @l_focus :width) 2))) (JR/idiv (JR/invoke @l_util :jm_SceneWindowWidth_0) 2))) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke @l_focus :jm_Y_0) (JR/idiv (JR/fget @l_focus :height) 2))) (JR/idiv (JR/invoke @l_util :jm_SceneWindowHeight_0) 2))))))))
        (JR/invoke (JR/fget this :cameraTargets) :jm_clear_0))))
(JR/signature 'GDPhysicsWorld :jm_step_2 "Lorg/allbinary/game/canvas/GDInstructionState;J" 'jm_step_2)


(ns GDPhysicsWorld_Config)

(JR/register 'GDPhysicsWorld_Config nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :activationName nil)
  (JR/fdefault this :body nil)
  (JR/fdefault this :fixture nil)
  (JR/fdefault this :anchors nil)
  (JR/fdefault this :circle false)
  (JR/fdefault this :width 0.0)
  (JR/fdefault this :height 0.0)
  (JR/fdefault this :offsetX 0.0)
  (JR/fdefault this :offsetY 0.0)
  (JR/fdefault this :draggable false)
  (JR/fdefault this :button nil)
  (JR/fdefault this :force 0.0)
  (JR/fdefault this :frequency 0.0)
  (JR/fdefault this :damping 0.0)
        (JR/fset this :activationName "")
        (JR/fset this :body (BodyDef/jnew_0))
        (JR/fset this :fixture (FixtureDef/jnew_0))
        (JR/fset this :anchors (JR/jvm-new java.util.HashMap))
        (JR/fset this :button "Left")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPhysicsWorld_Config)] (jinit_0 o) o))


(ns GDPhysicsWorld_Entry)

(JR/register 'GDPhysicsWorld_Entry nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :body nil)
  (JR/fdefault this :config nil)
  (JR/fdefault this :x 0)
  (JR/fdefault this :y 0)
  (JR/fdefault this :angle 0)
  (JR/fdefault this :seen 0)
  (JR/fdefault this :dragId 0)
  (JR/fdefault this :dragPointer 0)
  (JR/fdefault this :trackingContacts false)
  (JR/fdefault this :contacts nil)
        (JR/fset this :dragPointer (JR/sget 'GDInstructionState "NO_PHYSICS_POINTER"))
        (JR/fset this :contacts (GDPhysicsContacts/jnew_0))
  this)

        
(defn jinit_3 [this p_body p_config p_anyType]
  (let [ l_body p_body l_config p_config l_anyType p_anyType]
    nil (jinitfields this)
            (JR/fset this :body l_body)
            (JR/fset this :config l_config)
            (JR/fset this :x (JR/invoke l_anyType :jm_X_0))
            (JR/fset this :y (JR/invoke l_anyType :jm_Y_0))
            (JR/fset this :angle (JR/invoke l_anyType :jm_Angle_0)))
  this)

(defn jnew_3 [p_body p_config p_anyType ]
  (let [o (JR/alloc 'GDPhysicsWorld_Entry)] (jinit_3 o p_body p_config p_anyType) o))


;; collision filtering, while a bounded impulse follows the requested relative pose.
(ns GDPhysicsWorld_Drive)

(JR/register 'GDPhysicsWorld_Drive nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :offset nil)
  (JR/fdefault this :angle 0.0)
  (JR/fdefault this :force 0.0)
  (JR/fdefault this :torque 0.0)
  (JR/fdefault this :correction 0.0)
  this)

        
(defn jinit_2 [this p_data p_scale]
  (let [ l_data p_data l_scale p_scale]
    nil (jinitfields this)
            (JR/fset this :offset (JR/scall 'Vec2 :jm_of_2 (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 3))) l_scale) (/ (double (JR/f32 (JR/invoke l_data :jm_n_1 4))) l_scale)))
            (JR/fset this :angle (JR/f32 (java.lang.Math/toRadians (double (JR/invoke l_data :jm_n_1 5)))))
            (JR/fset this :force (JR/f32 (max 0 (JR/invoke l_data :jm_n_1 6))))
            (JR/fset this :torque (JR/f32 (max 0 (JR/invoke l_data :jm_n_1 7))))
            (JR/fset this :correction (if (== (JR/invoke (JR/invoke l_data :jm_p_1 8) :jm_length_0) 0) 0.3 (JR/f32 (max 0 (min 1 (JR/invoke l_data :jm_n_1 8)))))))
  this)

(defn jnew_2 [p_data p_scale ]
  (let [o (JR/alloc 'GDPhysicsWorld_Drive)] (jinit_2 o p_data p_scale) o))

        
(defn jm_step_2 [this p_joint p_dt]
  (let [ l_joint p_joint l_dt p_dt l_a (volatile! nil) l_b (volatile! nil) l_target (volatile! nil) l_error (volatile! nil) l_desired (volatile! nil) l_speed (volatile! nil) l_arm (volatile! nil) l_inverse (volatile! nil) l_impulse (volatile! nil) l_angularInverse (volatile! nil) l_delta (volatile! nil) l_required (volatile! nil)]
            (vreset! l_a (JR/invoke l_joint :jm_getBodyA_0))
            (vreset! l_b (JR/invoke l_joint :jm_getBodyB_0))
            (vreset! l_target (JR/invoke @l_a :jm_getWorldPoint_1 (JR/fget this :offset)))
            (vreset! l_error (JR/invoke @l_target :jm_sub_1 (JR/invoke @l_b :jm_getPosition_0)))
            (vreset! l_desired (JR/invoke (JR/invoke (JR/invoke @l_error :jm_mulLocal_1 (/ (double (JR/fget this :correction)) l_dt)) :jm_addLocal_1 (JR/invoke @l_a :jm_getLinearVelocityFromWorldPoint_1 @l_target)) :jm_subLocal_1 (JR/invoke @l_b :jm_getLinearVelocity_0)))
            (vreset! l_speed (JR/invoke @l_desired :jm_normalize_0))
            (vreset! l_arm (JR/scall 'Vec2 :jm_cross_2 (JR/invoke @l_target :jm_sub_1 (JR/invoke @l_a :jm_getWorldCenter_0)) @l_desired))
            (vreset! l_inverse (JR/add (JR/add (JR/fget @l_a :m_invMass) (JR/fget @l_b :m_invMass)) (* (* @l_arm @l_arm) (JR/fget @l_a :m_invI))))
            (if (and (> @l_inverse 0.0) (> @l_speed 0.0))
                (do
                (vreset! l_impulse (JR/invoke @l_desired :jm_mulLocal_1 (min (* (JR/fget this :force) l_dt) (/ (double @l_speed) @l_inverse))))
                (JR/invoke @l_b :jm_applyLinearImpulse_2 @l_impulse (JR/invoke @l_b :jm_getWorldCenter_0))
                (JR/invoke @l_a :jm_applyLinearImpulse_2 (JR/invoke @l_impulse :jm_negate_0) @l_target)))
            (vreset! l_angularInverse (JR/add (JR/fget @l_a :m_invI) (JR/fget @l_b :m_invI)))
            (if (> @l_angularInverse 0.0)
                (do
                (vreset! l_delta (- (JR/add (JR/invoke @l_a :jm_getAngle_0) (JR/fget this :angle)) (JR/invoke @l_b :jm_getAngle_0)))
                (vreset! l_required (/ (double (- (JR/add (/ (double (* @l_delta (JR/fget this :correction))) l_dt) (JR/invoke @l_a :jm_getAngularVelocity_0)) (JR/invoke @l_b :jm_getAngularVelocity_0))) @l_angularInverse))
                (vreset! l_impulse (max (* (- (JR/fget this :torque)) l_dt) (min (* (JR/fget this :torque) l_dt) @l_required)))
                (JR/invoke @l_b :jm_applyAngularImpulse_1 @l_impulse)
                (JR/invoke @l_a :jm_applyAngularImpulse_1 (- @l_impulse))))))
(JR/signature 'GDPhysicsWorld_Drive :jm_step_2 "Lorg/jbox2d/dynamics/joints/Joint;F" 'jm_step_2)



