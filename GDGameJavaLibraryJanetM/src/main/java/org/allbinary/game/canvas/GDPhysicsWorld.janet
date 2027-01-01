# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/HashMap :as HashMap)
(import ../../../../java/util/IdentityHashMap :as IdentityHashMap)
(import ../../../../java/util/Iterator :as Iterator)
(defn- GDUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- CircleShape/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/collision/shapes/CircleShape" "jnew_0" args))
(defn- PolygonShape/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/collision/shapes/PolygonShape" "jnew_0" args))
(defn- Vec2/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/common/Vec2" "jnew_0" args))
(defn- Vec2/jm_cross [& args] (JR/call jfile "../../../../org/jbox2d/common/Vec2" "jm_cross" args))
(defn- Vec2/jm_of [& args] (JR/call jfile "../../../../org/jbox2d/common/Vec2" "jm_of" args))
(defn- BodyDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/BodyDef" "jnew_0" args))
(defn- BodyType/jstatic_KINEMATIC [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/BodyType" "jstatic_KINEMATIC" args))
(defn- BodyType/jstatic_DYNAMIC [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/BodyType" "jstatic_DYNAMIC" args))
(defn- BodyType/jstatic_STATIC [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/BodyType" "jstatic_STATIC" args))
(defn- FixtureDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/FixtureDef" "jnew_0" args))
(defn- World/jm_withPool [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/World" "jm_withPool" args))
(defn- FrictionJointDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/joints/FrictionJointDef" "jnew_0" args))
(defn- GearJointDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/joints/GearJointDef" "jnew_0" args))
(defn- MouseJointDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/joints/MouseJointDef" "jnew_0" args))
(defn- RevoluteJointDef/jnew_0 [& args] (JR/call jfile "../../../../org/jbox2d/dynamics/joints/RevoluteJointDef" "jnew_0" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)
(defn- GDPhysicsPool/jnew_0 [& args] (JR/call jfile "./GDPhysicsPool" "jnew_0" args))
(defn- GDInstructionState/jstatic_NO_PHYSICS_POINTER [& args] (JR/call jfile "./GDInstructionState" "jstatic_NO_PHYSICS_POINTER" args))
(defn- GDPhysicsContacts/jnew_0 [& args] (JR/call jfile "./GDPhysicsContacts" "jnew_0" args))
(defn- GDPhysicsJoints/jm_create [& args] (JR/call jfile "./GDPhysicsJoints" "jm_create" args))
(defn- GDPhysicsJoints/jm_enabled [& args] (JR/call jfile "./GDPhysicsJoints" "jm_enabled" args))
(defn- GDPhysicsJointSettings/jm_read [& args] (JR/call jfile "./GDPhysicsJointSettings" "jm_read" args))
(defn- GDPhysicsJointSettings/jm_update [& args] (JR/call jfile "./GDPhysicsJointSettings" "jm_update" args))

# One Box2D world per active scene. Only layouts with Physics2 request this class. 
# Java class GDPhysicsWorld
(var jproto nil)
(var jnew_0 nil)
(var jm_followCamera nil)
(var jm_timeScale_0 nil)
(var jm_timeScale_1 nil)
(var jm_gravity nil)
(var jm_ready nil)
(var jm_restorePlacement nil)
(var jm_begin nil)
(var jm_bind nil)
(var jm_configureActivation nil)
(var jm_anchor nil)
(var jm_hasAnchor nil)
(var jm_anchorValue nil)
(var jm_point nil)
(var jm_center nil)
(var jm_attach nil)
(var jm_connect nil)
(var jm_gear nil)
(var jm_sleeping nil)
(var jm_firstJointBody nil)
(var jm_changeGravityY nil)
(var jm_jointValue nil)
(var jm_adjustJoint nil)
(var jm_add nil)
(var jm_mouse nil)
(var jm_target nil)
(var jm_remove nil)
(var jm_pivot nil)
(var jm_reactionForce nil)
(var jm_body nil)
(var jm_stationary nil)
(var jm_stationaryMode nil)
(var jm_fixedRotation nil)
(var jm_resizeCircle nil)
(var jm_velocity_2 nil)
(var jm_velocity_3 nil)
(var jm_damping_1 nil)
(var jm_damping_2 nil)
(var jm_torque nil)
(var jm_dragging nil)
(var jm_release nil)
(var jm_dragButton nil)
(var jm_dragSetting nil)
(var jm_mass nil)
(var jm_massCenter nil)
(var jm_impulseToward nil)
(var jm_impulseAt nil)
(var jm_forceAt nil)
(var jm_dynamic nil)
(var jm_force nil)
(var jm_touching_3 nil)
(var jm_touching_3 nil)
(var jm_step_2 nil)
(JR/aliasClass (curenv) "GDPhysicsWorld/")
(var Config/jproto nil)
(var Config/jnew_0 nil)
(var Entry/jproto nil)
(var Entry/jnew_3 nil)
(var Drive/jproto nil)
(var Drive/jnew_2 nil)
(var Drive/jm_step_2 nil)

# Java member class Config
(def- jenv_Config (make-env (curenv)))
(each jform '[
# Java class Config
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Config" :jname "org.allbinary.game.canvas.Config" :f_activationName nil :f_body nil :f_fixture nil :f_anchors nil :f_circle false :f_width 0.0 :f_height 0.0 :f_offsetX 0.0 :f_offsetY 0.0 :f_draggable false :f_button nil :f_force 0.0 :f_frequency 0.0 :f_damping 0.0} jproto))
        (put this :f_activationName "")
        (put this :f_body (BodyDef/jnew_0))
        (put this :f_fixture (FixtureDef/jnew_0))
        (put this :f_anchors (HashMap/jnew_0))
        
        
        
        
        
        
        (put this :f_button "Left")
        
        
        
    this))


(set jproto @{:java-type "Config" :java-interfaces [] })

] (eval jform jenv_Config))
(JR/mergeClass (curenv) jenv_Config "Config/")

# Java member class Entry
(def- jenv_Entry (make-env (curenv)))
(each jform '[
# Java class Entry
(var jproto nil)
(var jnew_3 nil)

        
(set jnew_3 (fn jnew_3 [_body _config _anyType]
    (var this (JR/constructorTable @{:jclass "Entry" :jname "org.allbinary.game.canvas.Entry" :f_body nil :f_config nil :f_x 0 :f_y 0 :f_angle 0 :f_seen 0 :f_dragId 0 :f_dragPointer 0 :f_trackingContacts false :f_contacts nil} jproto))
        
        
        
        
        
        
        
        (put this :f_dragPointer (GDInstructionState/jstatic_NO_PHYSICS_POINTER))
        
        (put this :f_contacts (GDPhysicsContacts/jnew_0))
            (set (this :f_body) _body)
            (set (this :f_config) _config)
            (set (this :f_x) (JR/invoke _anyType :jm_X))
            (set (this :f_y) (JR/invoke _anyType :jm_Y))
            (set (this :f_angle) (JR/invoke _anyType :jm_Angle))
    this))

(set jproto @{:java-type "Entry" :java-interfaces [] })

] (eval jform jenv_Entry))
(JR/mergeClass (curenv) jenv_Entry "Entry/")

# Java member class Drive
(def- jenv_Drive (make-env (curenv)))
(each jform '[
# collision filtering, while a bounded impulse follows the requested relative pose.
# Java class Drive
(var jproto nil)
(var jnew_2 nil)
(var jm_step_2 nil)

        
(set jnew_2 (fn jnew_2 [_data _scale]
    (var this (JR/constructorTable @{:jclass "Drive" :jname "org.allbinary.game.canvas.Drive" :f_offset nil :f_angle 0.0 :f_force 0.0 :f_torque 0.0 :f_correction 0.0} jproto))
        
        
        
        
        
            (set (this :f_offset) (Vec2/jm_of (/ (JR/f32 (JR/invoke _data :jm_n 3)) _scale) (/ (JR/f32 (JR/invoke _data :jm_n 4)) _scale)))
            (set (this :f_angle) (JR/f32 (* (JR/invoke _data :jm_n 5) (/ math/pi 180))))
            (set (this :f_force) (JR/f32 (max 0 (JR/invoke _data :jm_n 6))))
            (set (this :f_torque) (JR/f32 (max 0 (JR/invoke _data :jm_n 7))))
            (set (this :f_correction) (if (= (JR/invoke (JR/invoke _data :jm_p 8) :jm_length) 0) 0.3 (JR/f32 (max 0 (min 1 (JR/invoke _data :jm_n 8))))))
    this))
        
(set jm_step_2 (fn jm_step_2 [this _joint _dt]
            (var _a (JR/invoke _joint :jm_getBodyA))
            (var _b (JR/invoke _joint :jm_getBodyB))
            (var _target (JR/invoke _a :jm_getWorldPoint (this :f_offset)))
            (var _error (JR/invoke _target :jm_sub (JR/invoke _b :jm_getPosition)))
            (var _desired (JR/invoke (JR/invoke (JR/invoke _error :jm_mulLocal (/ (this :f_correction) _dt)) :jm_addLocal (JR/invoke _a :jm_getLinearVelocityFromWorldPoint _target)) :jm_subLocal (JR/invoke _b :jm_getLinearVelocity)))
            (var _speed (JR/invoke _desired :jm_normalize))
            (var _arm (Vec2/jm_cross (JR/invoke _target :jm_sub (JR/invoke _a :jm_getWorldCenter)) _desired))
            (var _inverse (+ (+ (_a :f_m_invMass) (_b :f_m_invMass)) (* (* _arm _arm) (_a :f_m_invI))))
            (if (and (> _inverse 0) (> _speed 0))
                (do
                (var _impulse (JR/invoke _desired :jm_mulLocal (min (* (this :f_force) _dt) (/ _speed _inverse))))
                (JR/invoke _b :jm_applyLinearImpulse _impulse (JR/invoke _b :jm_getWorldCenter))
                (JR/invoke _a :jm_applyLinearImpulse (JR/invoke _impulse :jm_negate) _target)))
            (var _angularInverse (+ (_a :f_m_invI) (_b :f_m_invI)))
            (if (> _angularInverse 0)
                (do
                (var _delta (- (JR/add (JR/invoke _a :jm_getAngle) (this :f_angle) false) (JR/invoke _b :jm_getAngle)))
                (var _required (/ (- (+ (/ (* _delta (this :f_correction)) _dt) (JR/invoke _a :jm_getAngularVelocity)) (JR/invoke _b :jm_getAngularVelocity)) _angularInverse))
                (var _impulse (max (* (- (this :f_torque)) _dt) (min (* (this :f_torque) _dt) _required)))
                (JR/invoke _b :jm_applyAngularImpulse _impulse)
                (JR/invoke _a :jm_applyAngularImpulse (JR/i32 (- _impulse)))))))

(set jproto @{:java-type "Drive" :java-interfaces [] :jm_step_2 jm_step_2 :types_jm_step_2 ["Any" "Joint" "FLOAT" ] })

] (eval jform jenv_Drive))
(JR/mergeClass (curenv) jenv_Drive "Drive/")

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPhysicsWorld" :jname "org.allbinary.game.canvas.GDPhysicsWorld" :f_pool nil :f_world nil :f_fixed nil :f_bodies nil :f_contactQueries nil :f_joints nil :f_cameraTargets nil :f_templates nil :f_sequence 0 :f_scale 0.0 :f_rate 0.0 :f_frame 0 :f_drives nil :f_inverseStep 0.0} jproto))
    (put this :f_pool (GDPhysicsPool/jnew_0))
    (put this :f_world (World/jm_withPool (Vec2/jm_of 0 9.8) (this :f_pool)))
    (put this :f_fixed (JR/invoke (this :f_world) :jm_createBody (BodyDef/jnew_0)))
    (put this :f_bodies (IdentityHashMap/jnew_0))
    (put this :f_contactQueries (ArrayList/jnew_0))
    (put this :f_joints (HashMap/jnew_0))
    (put this :f_cameraTargets (HashMap/jnew_0))
    (put this :f_templates (HashMap/jnew_0))
    
    (put this :f_scale 100)
    (put this :f_rate 1)
    
    (put this :f_drives (IdentityHashMap/jnew_0))
    (put this :f_inverseStep 60)
    this))

    
(set jm_followCamera (fn jm_followCamera [this _name _layer]
        (JR/invoke (this :f_cameraTargets) :jm_put _name _layer)))
    
(set jm_timeScale_0 (fn jm_timeScale_0 [this]
        (this :f_rate)))
    
(set jm_timeScale_1 (fn jm_timeScale_1 [this _rate]
        (if (>= _rate 0)
            (do
            (set (this :f_rate) _rate)))))
    
(set jm_gravity (fn jm_gravity [this _x _y]
        (JR/invoke (this :f_world) :jm_setGravity (Vec2/jm_of (JR/f32 _x) (JR/f32 _y)))
        (do (def jeach (JR/iterableValues (JR/invoke (this :f_bodies) :jm_values))) (var jindex 0)
            (while (< jindex (length jeach)) (var _entry (jeach jindex)) (++ jindex)
                (do
            (JR/invoke (_entry :f_body) :jm_setAwake true))))))
    
(set jm_ready (fn jm_ready [this]
        (> (this :f_frame) 0)))
    
(set jm_restorePlacement (fn jm_restorePlacement [this _layer]
        (if (not (JR/invoke (this :f_bodies) :jm_containsKey _layer))
            (do
            (break)))
        (var _entry (JR/invoke (this :f_bodies) :jm_get _layer))
        (var _anyType (_layer :f_gdObject))
        (set (_entry :f_x) (JR/invoke _anyType :jm_X))
        (set (_entry :f_y) (JR/invoke _anyType :jm_Y))
        (set (_entry :f_angle) (JR/invoke _anyType :jm_Angle))
        (JR/invoke (_entry :f_body) :jm_setTransform (JR/invoke this :jm_center _anyType) (JR/f32 (* (_entry :f_angle) (/ math/pi 180))))
        (JR/invoke (_entry :f_body) :jm_setLinearVelocity (Vec2/jnew_0))
        (JR/invoke (_entry :f_body) :jm_setAngularVelocity 0)
        (JR/invoke (_entry :f_body) :jm_setAwake true)))
    
(set jm_begin (fn jm_begin [this _scale _gravityX _gravityY]
        (JR/invoke (this :f_cameraTargets) :jm_clear)
        (if (= (this :f_frame) 0)
            (do
            (set (this :f_scale) (if (> _scale 0) (JR/f32 _scale) 100))
            (JR/invoke (this :f_world) :jm_setGravity (Vec2/jm_of (JR/f32 _gravityX) (JR/f32 _gravityY)))
            (JR/invoke (this :f_world) :jm_setAutoClearForces false)))
        (set (this :f_frame) (JR/i32 (+ (this :f_frame) 1)))))
    
(set jm_bind (fn jm_bind [this _layers _name _bodyType _shape _width _height _offsetX _offsetY _density _friction _restitution _gravityScale _linearDamping _angularDamping _fixedRotation _bullet _canSleep _category _mask _draggable _button _force _frequency _damping]
        (if (not (JR/invoke (this :f_templates) :jm_containsKey _name))
            (do
            (var _config (Config/jnew_0))
            (set ((_config :f_body) :f_type) (if (= "Static" _bodyType) (BodyType/jstatic_STATIC) (if (= "Kinematic" _bodyType) (BodyType/jstatic_KINEMATIC) (BodyType/jstatic_DYNAMIC))))
            (set ((_config :f_body) :f_bullet) _bullet)
            (set ((_config :f_body) :f_fixedRotation) _fixedRotation)
            (set ((_config :f_body) :f_allowSleep) _canSleep)
            (set ((_config :f_body) :f_gravityScale) (JR/f32 _gravityScale))
            (set ((_config :f_body) :f_linearDamping) (JR/f32 _linearDamping))
            (set ((_config :f_body) :f_angularDamping) (JR/f32 _angularDamping))
            (set (((_config :f_fixture) :f_filter) :f_categoryBits) _category)
            (set (((_config :f_fixture) :f_filter) :f_maskBits) _mask)
            (set ((_config :f_fixture) :f_density) (JR/f32 (max 0 _density)))
            (set ((_config :f_fixture) :f_friction) (JR/f32 (max 0 _friction)))
            (set ((_config :f_fixture) :f_restitution) (JR/f32 (max 0 _restitution)))
            (set (_config :f_circle) (= "Circle" _shape))
            (set (_config :f_width) _width)
            (set (_config :f_height) _height)
            (set (_config :f_offsetX) _offsetX)
            (set (_config :f_offsetY) _offsetY)
            (set (_config :f_draggable) _draggable)
            (set (_config :f_button) _button)
            (set (_config :f_force) _force)
            (set (_config :f_frequency) _frequency)
            (set (_config :f_damping) _damping)
            (JR/invoke (this :f_templates) :jm_put _name _config)))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _layers :jm_size))
                (while true
            (var _layer (JR/invoke _layers :jm_get _i))
            (if (JR/invoke _layer :jm_isDestroyed)
                (do
                (break)))
            (var _entry (JR/invoke this :jm_attach _layer _name))
            (var _anyType (_layer :f_gdObject))
            (set (_entry :f_seen) (this :f_frame))
            (if (or (or (not= (_entry :f_x) (JR/invoke _anyType :jm_X)) (not= (_entry :f_y) (JR/invoke _anyType :jm_Y))) (not= (_entry :f_angle) (JR/invoke _anyType :jm_Angle)))
                (do
                (JR/invoke (_entry :f_body) :jm_setTransform (JR/invoke this :jm_center _anyType) (JR/f32 (* (JR/invoke _anyType :jm_Angle) (/ math/pi 180))))
                (JR/invoke (_entry :f_body) :jm_setAwake true))) (break))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_configureActivation (fn jm_configureActivation [this _anyType _behavior]
        (set ((JR/invoke (this :f_templates) :jm_get _anyType) :f_activationName) _behavior)))
    
(set jm_anchor (fn jm_anchor [this _anyType _point _x _y]
        (if (= (this :f_frame) 1)
            (do
            (JR/invoke ((JR/invoke (this :f_templates) :jm_get _anyType) :f_anchors) :jm_put _point (Vec2/jm_of (JR/f32 _x) (JR/f32 _y)))))))
    
(set jm_hasAnchor (fn jm_hasAnchor [this _layer _name]
        (and (JR/invoke (this :f_bodies) :jm_containsKey _layer) (or (or (JR/invoke (((JR/invoke (this :f_bodies) :jm_get _layer) :f_config) :f_anchors) :jm_containsKey _name) (JR/equalsIgnoreCase "Centre" _name)) (JR/equalsIgnoreCase "Center" _name)))))
    
(set jm_anchorValue (fn jm_anchorValue [this _layer _name _horizontal]
        (var _entry (JR/invoke (this :f_bodies) :jm_get _layer))
        (var _anyType (_layer :f_gdObject))
        (if (not (JR/invoke ((_entry :f_config) :f_anchors) :jm_containsKey _name))
            (do
            (break (if _horizontal (JR/invoke _anyType :jm_CenterX) (JR/invoke _anyType :jm_CenterY)))))
        (var _point (JR/invoke ((_entry :f_config) :f_anchors) :jm_get _name))
        (var _local (JR/invoke this :jm_point (- (* (_point :f_x) (math/abs (_anyType :f_scaleX))) (* (_anyType :f_width) 0.5)) (- (* (_point :f_y) (math/abs (_anyType :f_scaleY))) (* (_anyType :f_height) 0.5))))
        (var _worldPoint (JR/invoke (_entry :f_body) :jm_getWorldPoint _local))
        (break (* (this :f_scale) (if _horizontal (_worldPoint :f_x) (_worldPoint :f_y))))))
    
(set jm_point (fn jm_point [this _x _y]
        (Vec2/jm_of (JR/f32 (/ _x (this :f_scale))) (JR/f32 (/ _y (this :f_scale))))))
    
(set jm_center (fn jm_center [this _anyType]
        (JR/invoke this :jm_point (+ (JR/invoke _anyType :jm_X) (* (_anyType :f_width) 0.5)) (+ (JR/invoke _anyType :jm_Y) (* (_anyType :f_height) 0.5)))))
    
(set jm_attach (fn jm_attach [this _layer _name]
        (if (JR/invoke (this :f_bodies) :jm_containsKey _layer)
            (do
            (break (JR/invoke (this :f_bodies) :jm_get _layer))))
        (var _config (JR/invoke (this :f_templates) :jm_get _name))
        (if (nil? _config)
            (do
            (error (JR/newException "IllegalStateException" (string "Missing Physics2 definition " (JR/str _name))))))
        (var _anyType (_layer :f_gdObject))
        (JR/invoke ((_config :f_body) :f_position) :jm_set (JR/invoke this :jm_center _anyType))
        (set ((_config :f_body) :f_angle) (JR/f32 (* (JR/invoke _anyType :jm_Angle) (/ math/pi 180))))
        (var _body (JR/invoke (this :f_world) :jm_createBody (_config :f_body)))
        (if (_config :f_circle)
            (do
            (var _circle (CircleShape/jnew_0))
            (JR/invoke (_circle :f_m_p) :jm_set (JR/invoke this :jm_point (_config :f_offsetX) (_config :f_offsetY)))
            (var _radius (if (> (_config :f_width) 0) (_config :f_width) (* (JR/i32 (+ (_anyType :f_width) (_anyType :f_height))) 0.25)))
            (set (_circle :f_m_radius) (JR/f32 (/ (max 0.1 _radius) (this :f_scale))))
            (set ((_config :f_fixture) :f_shape) _circle))
            (do
            (var _rectangle (PolygonShape/jnew_0))
            (var _w (if (> (_config :f_width) 0) (_config :f_width) (_anyType :f_width)))
            (var _h (if (> (_config :f_height) 0) (_config :f_height) (_anyType :f_height)))
            (JR/invoke _rectangle :jm_setAsOrientedBox (JR/f32 (/ (* (max 0.1 _w) 0.5) (this :f_scale))) (JR/f32 (/ (* (max 0.1 _h) 0.5) (this :f_scale))) (JR/invoke this :jm_point (_config :f_offsetX) (_config :f_offsetY)) 0)
            (set ((_config :f_fixture) :f_shape) _rectangle)))
        (JR/invoke _body :jm_createFixture (_config :f_fixture))
        (var _entry (Entry/jnew_3 _body _config _anyType))
        (set (_entry :f_seen) (this :f_frame))
        (JR/invoke (this :f_bodies) :jm_put _layer _entry)
        (break _entry)))
    
(set jm_connect (fn jm_connect [this _type _first _second _data]
        (if (= _first _second)
            (do
            (break 0)))
        (var _a (JR/invoke this :jm_body _first))
        (var _b (JR/invoke this :jm_body _second))
        (if (= _type "Physics2::AddMotorJoint")
            (do
            (var _link (FrictionJointDef/jnew_0))
            (set (_link :f_bodyA) _a)
            (set (_link :f_bodyB) _b)
            (set (_link :f_collideConnected) (GDPhysicsJoints/jm_enabled (JR/invoke _data :jm_p 9)))
            (var _drive (Drive/jnew_2 _data (this :f_scale)))
            (var _handle (JR/invoke (this :f_world) :jm_createJoint _link))
            (JR/invoke (this :f_drives) :jm_put _handle _drive)
            (break (JR/invoke this :jm_add _handle))))
        (break (JR/invoke this :jm_add (JR/invoke (this :f_world) :jm_createJoint (GDPhysicsJoints/jm_create _type _a _b _data (this :f_scale)))))))
    
(set jm_gear (fn jm_gear [this _data]
        (var _first (JR/invoke (this :f_joints) :jm_get (JR/d2i (JR/invoke _data :jm_n 2))))
        (var _second (JR/invoke (this :f_joints) :jm_get (JR/d2i (JR/invoke _data :jm_n 3))))
        (if (or (or (= _first _second) (not (or (JR/instanceOf _first "RevoluteJoint") (JR/instanceOf _first "PrismaticJoint")))) (not (or (JR/instanceOf _second "RevoluteJoint") (JR/instanceOf _second "PrismaticJoint"))))
            (do
            (break 0)))
        (var _gear (GearJointDef/jnew_0))
        (set (_gear :f_joint1) _first)
        (set (_gear :f_joint2) _second)
        (set (_gear :f_bodyA) (JR/invoke _first :jm_getBodyB))
        (set (_gear :f_bodyB) (JR/invoke _second :jm_getBodyB))
        (set (_gear :f_ratio) (if (= (JR/invoke (JR/invoke _data :jm_p 4) :jm_length) 0) 1 (JR/f32 (JR/invoke _data :jm_n 4))))
        (set (_gear :f_collideConnected) (GDPhysicsJoints/jm_enabled (JR/invoke _data :jm_p 5)))
        (break (JR/invoke this :jm_add (JR/invoke (this :f_world) :jm_createJoint _gear)))))
    
(set jm_sleeping (fn jm_sleeping [this _layer]
        (and (JR/invoke (this :f_bodies) :jm_containsKey _layer) (not (JR/invoke (JR/invoke this :jm_body _layer) :jm_isAwake)))))
    
(set jm_firstJointBody (fn jm_firstJointBody [this _layer _id]
        (and (and (JR/invoke (this :f_joints) :jm_containsKey _id) (JR/invoke (this :f_bodies) :jm_containsKey _layer)) (= (JR/invoke (JR/invoke (this :f_joints) :jm_get _id) :jm_getBodyA) (JR/invoke this :jm_body _layer)))))
    
(set jm_changeGravityY (fn jm_changeGravityY [this _data]
        (JR/invoke this :jm_gravity ((JR/invoke (this :f_world) :jm_getGravity) :f_x) (JR/invoke _data :jm_speedValue ((JR/invoke (this :f_world) :jm_getGravity) :f_y) 2))))
    
(set jm_jointValue (fn jm_jointValue [this _property _id]
        (var _joint (JR/invoke (this :f_joints) :jm_get _id))
        (if (JR/invoke (this :f_drives) :jm_containsKey _joint)
            (do
            (var _drive (JR/invoke (this :f_drives) :jm_get _joint))
            (if (= "MotorJointOffsetX" _property)
                (do
                (break (* ((_drive :f_offset) :f_x) (this :f_scale)))))
            (if (= "MotorJointOffsetY" _property)
                (do
                (break (* ((_drive :f_offset) :f_y) (this :f_scale)))))
            (if (= "MotorJointAngularOffset" _property)
                (do
                (break (* (_drive :f_angle) (/ 180 math/pi)))))
            (if (= "MotorJointMaxForce" _property)
                (do
                (break (_drive :f_force))))
            (if (= "MotorJointMaxTorque" _property)
                (do
                (break (_drive :f_torque))))
            (if (= "MotorJointCorrectionFactor" _property)
                (do
                (break (_drive :f_correction))))
            (break 0)))
        (break (GDPhysicsJointSettings/jm_read (this :f_joints) _joint _property (this :f_scale) (this :f_inverseStep)))))
    
(set jm_adjustJoint (fn jm_adjustJoint [this _type _data]
        (var _id (JR/d2i (JR/invoke _data :jm_n 2)))
        (if (not (JR/invoke (this :f_joints) :jm_containsKey _id))
            (do
            (break)))
        (var _joint (JR/invoke (this :f_joints) :jm_get _id))
        (var _property (JR/substring _type (length "Physics2::")))
        (JR/invoke (JR/invoke _joint :jm_getBodyA) :jm_setAwake true)
        (JR/invoke (JR/invoke _joint :jm_getBodyB) :jm_setAwake true)
        (if (JR/startsWith _property "Enable")
            (do
            (var _enabled (GDPhysicsJoints/jm_enabled (JR/invoke _data :jm_p 3)))
            (if (JR/instanceOf _joint "RevoluteJoint")
                (do
                (if (= _property "EnableRevoluteJointLimits")
                    (do
                    (JR/invoke _joint :jm_enableLimit _enabled))
                    (if (= _property "EnableRevoluteJointMotor")
                    (do
                    (JR/invoke _joint :jm_enableMotor _enabled)))))
                (if (JR/instanceOf _joint "PrismaticJoint")
                (do
                (if (= _property "EnablePrismaticJointLimits")
                    (do
                    (JR/invoke _joint :jm_enableLimit _enabled))
                    (if (= _property "EnablePrismaticJointMotor")
                    (do
                    (JR/invoke _joint :jm_enableMotor _enabled)))))
                (if (and (JR/instanceOf _joint "WheelJoint") (= _property "EnableWheelJointMotor"))
                (do
                (JR/invoke _joint :jm_enableMotor _enabled))))))
            (if (and (= _property "RevoluteJointLimits") (JR/instanceOf _joint "RevoluteJoint"))
            (do
            (var _lower (JR/f32 (* (JR/invoke _data :jm_n 3) (/ math/pi 180))))
            (var _upper (JR/f32 (* (JR/invoke _data :jm_n 4) (/ math/pi 180))))
            (if (<= _lower _upper)
                (do
                (JR/invoke _joint :jm_setLimits _lower _upper))))
            (if (and (= _property "PrismaticJointLimits") (JR/instanceOf _joint "PrismaticJoint"))
            (do
            (var _lower (/ (JR/f32 (JR/invoke _data :jm_n 3)) (this :f_scale)))
            (var _upper (/ (JR/f32 (JR/invoke _data :jm_n 4)) (this :f_scale)))
            (if (<= _lower _upper)
                (do
                (JR/invoke _joint :jm_setLimits _lower _upper))))
            (if (JR/invoke (this :f_drives) :jm_containsKey _joint)
            (do
            (var _drive (JR/invoke (this :f_drives) :jm_get _joint))
            (if (= _property "MotorJointOffset")
                (do
                (JR/invoke (_drive :f_offset) :jm_setXY (/ (JR/f32 (JR/invoke _data :jm_n 3)) (this :f_scale)) (/ (JR/f32 (JR/invoke _data :jm_n 4)) (this :f_scale))))
                (do
                (var _value (JR/f32 (JR/invoke _data :jm_speedValue (JR/invoke this :jm_jointValue _property _id) 3)))
                (if (and (= _property "MotorJointMaxForce") (>= _value 0))
                    (do
                    (set (_drive :f_force) _value))
                    (if (and (= _property "MotorJointMaxTorque") (>= _value 0))
                    (do
                    (set (_drive :f_torque) _value))
                    (if (and (and (= _property "MotorJointCorrectionFactor") (>= _value 0)) (<= _value 1))
                    (do
                    (set (_drive :f_correction) _value))
                    (if (= _property "MotorJointAngularOffset")
                    (do
                    (set (_drive :f_angle) (JR/f32 (* _value (/ math/pi 180))))))))))))
            (do
            (GDPhysicsJointSettings/jm_update _joint _property (JR/invoke _data :jm_speedValue (JR/invoke this :jm_jointValue _property _id) 3) (this :f_scale)))))))))
    
(set jm_add (fn jm_add [this _joint]
        (var _id (set (this :f_sequence) (JR/i32 (+ (this :f_sequence) 1))))
        (JR/invoke (this :f_joints) :jm_put _id _joint)
        (JR/invoke (JR/invoke _joint :jm_getBodyB) :jm_setAwake true)
        _id))
    
(set jm_mouse (fn jm_mouse [this _layer _x _y _force _frequency _damping]
        (var _joint (MouseJointDef/jnew_0))
        (set (_joint :f_bodyA) (this :f_fixed))
        (set (_joint :f_bodyB) ((JR/invoke this :jm_attach _layer ((_layer :f_gdObject) :f_name)) :f_body))
        (JR/invoke (_joint :f_target) :jm_set (JR/invoke this :jm_point _x _y))
        (set (_joint :f_maxForce) (JR/f32 (max 0 _force)))
        (set (_joint :f_frequencyHz) (if (> _frequency 0) (JR/f32 _frequency) 1))
        (set (_joint :f_dampingRatio) (JR/f32 (max 0 _damping)))
        (JR/invoke this :jm_add (JR/invoke (this :f_world) :jm_createJoint _joint))))
    
(set jm_target (fn jm_target [this _id _x _y]
        (if (JR/instanceOf (JR/invoke (this :f_joints) :jm_get _id) "MouseJoint")
            (do
            (JR/invoke (JR/invoke (this :f_joints) :jm_get _id) :jm_setTarget (JR/invoke this :jm_point _x _y))))))
    
(set jm_remove (fn jm_remove [this _id]
        (if (JR/invoke (this :f_joints) :jm_containsKey _id)
            (do
            (var _joint (JR/invoke (this :f_joints) :jm_remove _id))
            (JR/invoke (this :f_drives) :jm_remove _joint)
            (JR/invoke (this :f_world) :jm_destroyJoint _joint)))))
    
(set jm_pivot (fn jm_pivot [this _layer _x _y _limit _reference _lower _upper _motor _speed _torque]
        (var _joint (RevoluteJointDef/jnew_0))
        (JR/invoke _joint :jm_initialize (this :f_fixed) ((JR/invoke this :jm_attach _layer ((_layer :f_gdObject) :f_name)) :f_body) (JR/invoke this :jm_point _x _y))
        (set (_joint :f_referenceAngle) (JR/f32 (* _reference (/ math/pi 180))))
        (set (_joint :f_enableLimit) _limit)
        (set (_joint :f_lowerAngle) (JR/f32 (* _lower (/ math/pi 180))))
        (set (_joint :f_upperAngle) (JR/f32 (* _upper (/ math/pi 180))))
        (set (_joint :f_enableMotor) _motor)
        (set (_joint :f_motorSpeed) (JR/f32 (* _speed (/ math/pi 180))))
        (set (_joint :f_maxMotorTorque) (JR/f32 _torque))
        (JR/invoke this :jm_add (JR/invoke (this :f_world) :jm_createJoint _joint))))
    
(set jm_reactionForce (fn jm_reactionForce [this _id]
        (if (not (JR/invoke (this :f_joints) :jm_containsKey _id))
            (do
            (break 0)))
        (var _force (Vec2/jnew_0))
        (JR/invoke (JR/invoke (this :f_joints) :jm_get _id) :jm_getReactionForce 60 _force)
        (break (JR/invoke _force :jm_length))))
    
(set jm_body (fn jm_body [this _layer]
        ((JR/invoke this :jm_attach _layer ((_layer :f_gdObject) :f_name)) :f_body)))
    
(set jm_stationary (fn jm_stationary [this _layer]
        (= (JR/invoke (JR/invoke this :jm_body _layer) :jm_getType) (BodyType/jstatic_STATIC))))
    
(set jm_stationaryMode (fn jm_stationaryMode [this _layer]
        (JR/invoke (JR/invoke this :jm_body _layer) :jm_setType (BodyType/jstatic_STATIC))))
    
(set jm_fixedRotation (fn jm_fixedRotation [this _layer _fixed]
        (var _body (JR/invoke this :jm_body _layer))
        (if (not= (JR/invoke _body :jm_isFixedRotation) _fixed)
            (do
            (if _fixed
                (do
                (JR/invoke _body :jm_setAngularVelocity 0)))
            (JR/invoke _body :jm_setFixedRotation _fixed)
            (JR/invoke _body :jm_setAwake true)))))
    
(set jm_resizeCircle (fn jm_resizeCircle [this _layer _diameter]
        (var _entry (JR/invoke (this :f_bodies) :jm_get _layer))
        (if (or (nil? _entry) (not ((_entry :f_config) :f_circle)))
            (do
            (break)))
        (var _circle (CircleShape/jnew_0))
        (JR/invoke (_circle :f_m_p) :jm_set (JR/invoke this :jm_point ((_entry :f_config) :f_offsetX) ((_entry :f_config) :f_offsetY)))
        (set (_circle :f_m_radius) (JR/f32 (/ (max 0.1 (* _diameter 0.5)) (this :f_scale))))
        (set (((_entry :f_config) :f_fixture) :f_shape) _circle)
        (JR/invoke (_entry :f_body) :jm_destroyFixture (JR/invoke (_entry :f_body) :jm_getFixtureList))
        (JR/invoke (_entry :f_body) :jm_createFixture ((_entry :f_config) :f_fixture))
        (JR/invoke (_entry :f_body) :jm_setTransform (JR/invoke this :jm_center (_layer :f_gdObject)) (JR/invoke (_entry :f_body) :jm_getAngle))))
    
(set jm_velocity_2 (fn jm_velocity_2 [this _layer _velocityX]
        (var _v (JR/invoke (JR/invoke this :jm_body _layer) :jm_getLinearVelocity))
        (* (if _velocityX (_v :f_x) (_v :f_y)) (this :f_scale))))
    
(set jm_velocity_3 (fn jm_velocity_3 [this _layer _x _y]
        (var _body (JR/invoke this :jm_body _layer))
        (JR/invoke _body :jm_setLinearVelocity (JR/invoke this :jm_point _x _y))
        (JR/invoke _body :jm_setAwake true)))
    
(set jm_damping_1 (fn jm_damping_1 [this _layer]
        (JR/invoke (JR/invoke this :jm_body _layer) :jm_getLinearDamping)))
    
(set jm_damping_2 (fn jm_damping_2 [this _layer _value]
        (JR/invoke (JR/invoke this :jm_body _layer) :jm_setLinearDamping (JR/f32 (max 0 _value)))))
    
(set jm_torque (fn jm_torque [this _layer _value]
        (JR/invoke (JR/invoke this :jm_body _layer) :jm_applyTorque (JR/f32 _value))))
    
(set jm_dragging (fn jm_dragging [this _layer]
        (and (JR/invoke (this :f_bodies) :jm_containsKey _layer) (> ((JR/invoke (this :f_bodies) :jm_get _layer) :f_dragId) 0))))
    
(set jm_release (fn jm_release [this _layer]
        (if (JR/invoke this :jm_dragging _layer)
            (do
            (var _entry (JR/invoke (this :f_bodies) :jm_get _layer))
            (JR/invoke this :jm_remove (_entry :f_dragId))
            (set (_entry :f_dragId) 0)))))
    
(set jm_dragButton (fn jm_dragButton [this _layer _name]
        (if (JR/invoke (this :f_bodies) :jm_containsKey _layer)
            (do
            (set (((JR/invoke (this :f_bodies) :jm_get _layer) :f_config) :f_button) _name)))))
    
(set jm_dragSetting (fn jm_dragSetting [this _layer _property _value]
        (if (not (JR/invoke (this :f_bodies) :jm_containsKey _layer))
            (do
            (break)))
        (var _config ((JR/invoke (this :f_bodies) :jm_get _layer) :f_config))
        (if (= "SetMaxForce" _property)
            (do
            (set (_config :f_force) _value)))
        (if (= "SetFrequency" _property)
            (do
            (set (_config :f_frequency) _value)))
        (if (= "SetDamping" _property)
            (do
            (set (_config :f_damping) _value)))))
    
(set jm_mass (fn jm_mass [this _layer]
        (if (and (not (JR/invoke (this :f_bodies) :jm_containsKey _layer)) (not (JR/invoke (this :f_templates) :jm_containsKey ((_layer :f_gdObject) :f_name))))
            (do
            (break 0)))
        (var _body (JR/invoke this :jm_body _layer))
        (JR/invoke _body :jm_setAwake true)
        (break (JR/invoke _body :jm_getMass))))
    
(set jm_massCenter (fn jm_massCenter [this _layer _horizontal]
        (if (and (not (JR/invoke (this :f_bodies) :jm_containsKey _layer)) (not (JR/invoke (this :f_templates) :jm_containsKey ((_layer :f_gdObject) :f_name))))
            (do
            (break (if _horizontal (JR/invoke (_layer :f_gdObject) :jm_CenterX) (JR/invoke (_layer :f_gdObject) :jm_CenterY)))))
        (var _center (JR/invoke (JR/invoke this :jm_body _layer) :jm_getWorldCenter))
        (break (* (if _horizontal (_center :f_x) (_center :f_y)) (this :f_scale)))))
    
(set jm_impulseToward (fn jm_impulseToward [this _layer _magnitude _x _y _px _py]
        (var _position (JR/invoke (JR/invoke this :jm_body _layer) :jm_getPosition))
        (var _angle (math/atan2 (- (/ _y (this :f_scale)) (_position :f_y)) (- (/ _x (this :f_scale)) (_position :f_x))))
        (JR/invoke this :jm_impulseAt _layer (* _magnitude (math/cos _angle)) (* _magnitude (math/sin _angle)) _px _py)))
    
(set jm_impulseAt (fn jm_impulseAt [this _layer _x _y _px _py]
        (JR/invoke (JR/invoke this :jm_body _layer) :jm_applyLinearImpulse (Vec2/jm_of (JR/f32 _x) (JR/f32 _y)) (JR/invoke this :jm_point _px _py))))
    
(set jm_forceAt (fn jm_forceAt [this _layer _x _y _px _py]
        (JR/invoke (JR/invoke this :jm_body _layer) :jm_applyForce (Vec2/jm_of (JR/f32 _x) (JR/f32 _y)) (JR/invoke this :jm_point _px _py))))
    
(set jm_dynamic (fn jm_dynamic [this _layer]
        (JR/invoke ((JR/invoke this :jm_attach _layer ((_layer :f_gdObject) :f_name)) :f_body) :jm_setType (BodyType/jstatic_DYNAMIC))))
    
(set jm_force (fn jm_force [this _layer _strength _x _y _px _py]
        (var _body ((JR/invoke this :jm_attach _layer ((_layer :f_gdObject) :f_name)) :f_body))
        (var _direction (JR/invoke (JR/invoke this :jm_point _x _y) :jm_sub (JR/invoke _body :jm_getPosition)))
        (if (> (JR/invoke _direction :jm_normalize) 0)
            (do
            (JR/invoke _body :jm_applyForce (JR/invoke _direction :jm_mulLocal (JR/f32 _strength)) (JR/invoke this :jm_point _px _py))))))
    
(set jm_touching_3 (JR/overload jm_touching_3 ["Any" "GDGameLayer" "ArrayList" "BOOLEAN" ] (fn  [this _layer _others _started]
    (label jreturn
        (do (def jeach (JR/iterableValues _others)) (var jindex 0)
            (while (< jindex (length jeach)) (var _other (jeach jindex)) (++ jindex)
                (do
            (if (JR/invoke this :jm_touching _layer _other _started)
                (do
                (return jreturn true))))))
        (return jreturn false)))))
    
(set jm_touching_3 (JR/overload jm_touching_3 ["Any" "GDGameLayer" "GDGameLayer" "BOOLEAN" ] (fn  [this _layer _other _started]
        (if (not (JR/invoke (this :f_bodies) :jm_containsKey _layer))
            (do
            (break false)))
        (var _entry (JR/invoke (this :f_bodies) :jm_get _layer))
        (if (not (_entry :f_trackingContacts))
            (do
            (set (_entry :f_trackingContacts) true)
            (JR/invoke (_entry :f_contacts) :jm_sample (_entry :f_body))))
        (break (and (JR/invoke (this :f_bodies) :jm_containsKey _other) (JR/invoke (_entry :f_contacts) :jm_touching ((JR/invoke (this :f_bodies) :jm_get _other) :f_body) _started))))))
    
(set jm_step_2 (fn jm_step_2 [this _state _elapsed]
    (label jreturn
        (JR/invoke (this :f_contactQueries) :jm_clear)
        (var _it (JR/invoke (JR/invoke (this :f_bodies) :jm_keySet) :jm_iterator))
        (do
            (while (JR/invoke _it :jm_hasNext)
                (while true
            (var _layer (JR/invoke _it :jm_next))
            (var _entry (JR/invoke (this :f_bodies) :jm_get _layer))
            (if (and (= (_entry :f_seen) (this :f_frame)) (not (JR/invoke _layer :jm_isDestroyed)))
                (do
                (var _anyType (_layer :f_gdObject))
                (var _moved (and (or (not= (_entry :f_x) (JR/invoke _anyType :jm_X)) (not= (_entry :f_y) (JR/invoke _anyType :jm_Y))) (> (JR/invoke (_state :f_eventForces) :jm_speed _layer) 0)))
                (if (or _moved (not= (_entry :f_angle) (JR/invoke _anyType :jm_Angle)))
                    (do
                    (var _position (if _moved (JR/invoke this :jm_center _anyType) (JR/invoke (_entry :f_body) :jm_getPosition)))
                    (JR/invoke (_entry :f_body) :jm_setTransform _position (JR/f32 (* (JR/invoke _anyType :jm_Angle) (/ math/pi 180))))
                    (JR/invoke (_entry :f_body) :jm_setAwake true)))))
            (if (or (not= (_entry :f_seen) (this :f_frame)) (JR/invoke _layer :jm_isDestroyed))
                (do
                (var _joints (JR/invoke (JR/invoke (this :f_joints) :jm_values) :jm_iterator))
                (do
                    (while (JR/invoke _joints :jm_hasNext)
                        (do
                    (var _joint (JR/invoke _joints :jm_next))
                    (if (or (= (JR/invoke _joint :jm_getBodyB) (_entry :f_body)) (= (JR/invoke _joint :jm_getBodyA) (_entry :f_body)))
                        (do
                        (JR/invoke (this :f_drives) :jm_remove _joint)
                        (JR/invoke _joints :jm_remove))))))
                (JR/invoke (this :f_world) :jm_destroyBody (_entry :f_body))
                (JR/invoke _it :jm_remove)
                (break)))
            (var _config (_entry :f_config))
            (if (> (JR/invoke (_config :f_activationName) :jm_length) 0)
                (do
                (var _active (JR/invoke _state :jm_enabled _layer (_config :f_activationName)))
                (if (not= (JR/invoke (_entry :f_body) :jm_isActive) _active)
                    (do
                    (if _active
                        (do
                        (JR/invoke (_entry :f_body) :jm_setTransform (JR/invoke this :jm_center (_layer :f_gdObject)) (JR/f32 (* (JR/invoke (_layer :f_gdObject) :jm_Angle) (/ math/pi 180))))
                        (JR/invoke (_entry :f_body) :jm_setAwake true)))
                    (JR/invoke (_entry :f_body) :jm_setActive _active)))
                (if (not _active)
                    (do
                    (if (> (_entry :f_dragId) 0)
                        (do
                        (JR/invoke this :jm_remove (_entry :f_dragId))
                        (set (_entry :f_dragId) 0)))
                    (JR/invoke (_entry :f_contacts) :jm_begin (_entry :f_body))
                    (break)))))
            (if (_entry :f_trackingContacts)
                (do
                (JR/invoke (this :f_contactQueries) :jm_add _entry)))
            (if (not (_config :f_draggable))
                (do
                (break)))
            (if (and (and (= (_entry :f_dragId) 0) (_state :f_touchStarted)) (JR/invoke _state :jm_pointerDown (_config :f_button)))
                (do
                (set (_entry :f_dragPointer) (JR/invoke _state :jm_physicsPress _layer))
                (if (not= (_entry :f_dragPointer) (GDInstructionState/jstatic_NO_PHYSICS_POINTER))
                    (do
                    (set (_entry :f_dragId) (JR/invoke this :jm_mouse _layer (JR/invoke _state :jm_physicsPointer _layer (_entry :f_dragPointer) true true) (JR/invoke _state :jm_physicsPointer _layer (_entry :f_dragPointer) true false) (_config :f_force) (_config :f_frequency) (_config :f_damping)))))))
            (if (> (_entry :f_dragId) 0)
                (do
                (if (and (JR/invoke _state :jm_pointerDown (_config :f_button)) (JR/invoke _state :jm_physicsHeld (_entry :f_dragPointer)))
                    (do
                    (JR/invoke this :jm_target (_entry :f_dragId) (JR/invoke _state :jm_physicsPointer _layer (_entry :f_dragPointer) false true) (JR/invoke _state :jm_physicsPointer _layer (_entry :f_dragPointer) false false)))
                    (do
                    (JR/invoke this :jm_remove (_entry :f_dragId))
                    (set (_entry :f_dragId) 0))))) (break))))
        (if (JR/lle _elapsed 0)
            (do
            (return jreturn)))
        (if (= (this :f_rate) 0)
            (do
            (JR/invoke (this :f_world) :jm_clearForces)
            (return jreturn)))
        (var _seconds (JR/f32 (/ (* (JR/l2d (min 100 _elapsed)) (this :f_rate)) 1000)))
        (do (def jeach (JR/iterableValues (this :f_contactQueries))) (var jindex 0)
            (while (< jindex (length jeach)) (var _entry (jeach jindex)) (++ jindex)
                (do
            (JR/invoke (_entry :f_contacts) :jm_begin (_entry :f_body)))))
        (var _steps (min 60 (max 1 (JR/d2i (math/ceil (* _seconds 60))))))
        (do
            (var _frameIndex 0)
            (while (< (let [jv _frameIndex] jv) _steps)
                (do
            (if (not (JR/invoke (this :f_drives) :jm_isEmpty))
                (do
                (do (def jeach (JR/iterableValues (JR/invoke (this :f_drives) :jm_keySet))) (var jindex 0)
                    (while (< jindex (length jeach)) (var _joint (jeach jindex)) (++ jindex)
                        (do
                    (JR/invoke (JR/invoke (this :f_drives) :jm_get _joint) :jm_step _joint (/ _seconds _steps)))))))
            (if (> _seconds 0)
                (do
                (set (this :f_inverseStep) (/ _steps _seconds))))
            (JR/invoke (this :f_pool) :jm_step (this :f_world) (/ _seconds _steps) 8 4)
            (do (def jeach (JR/iterableValues (this :f_contactQueries))) (var jindex 0)
                (while (< jindex (length jeach)) (var _entry (jeach jindex)) (++ jindex)
                    (do
                (JR/invoke (_entry :f_contacts) :jm_sample (_entry :f_body))))))
                (do (set _frameIndex (JR/i32 (+ _frameIndex 1))))))
        (JR/invoke (this :f_world) :jm_clearForces)
        (do (def jeach (JR/iterableValues (JR/invoke (this :f_bodies) :jm_keySet))) (var jindex 0)
            (while (< jindex (length jeach)) (var _layer (jeach jindex)) (++ jindex)
                (while true
            (var _entry (JR/invoke (this :f_bodies) :jm_get _layer))
            (if (or (not (JR/invoke (_entry :f_body) :jm_isActive)) (= (JR/invoke (_entry :f_body) :jm_getType) (BodyType/jstatic_STATIC)))
                (do
                (break)))
            (var _anyType (_layer :f_gdObject))
            (var _position (JR/invoke (_entry :f_body) :jm_getPosition))
            (set (_entry :f_x) (JR/javaRound (- (* (_position :f_x) (this :f_scale)) (* (_anyType :f_width) 0.5)) true))
            (set (_entry :f_y) (JR/javaRound (- (* (_position :f_y) (this :f_scale)) (* (_anyType :f_height) 0.5)) true))
            (set (_entry :f_angle) (JR/i16 (JR/l2i (JR/javaRound (% (* (JR/invoke (_entry :f_body) :jm_getAngle) (/ 180 math/pi)) 360) false))))
            (JR/invoke _layer :jm_setPosition (_entry :f_x) (_entry :f_y) (JR/invoke _layer :jm_getZP))
            (if (not= (_entry :f_angle) (JR/invoke _anyType :jm_Angle))
                (do
                (JR/invoke _anyType :jm_setAngle (_entry :f_angle) _layer)))
            (JR/invoke _layer :jm_updateGDObject _elapsed)
            (set (_entry :f_angle) (JR/invoke _anyType :jm_Angle)) (break))))
        (do (def jeach (JR/iterableValues (JR/invoke (this :f_cameraTargets) :jm_keySet))) (var jindex 0)
            (while (< jindex (length jeach)) (var _camera (jeach jindex)) (++ jindex)
                (do
            (var _target (JR/invoke (this :f_cameraTargets) :jm_get _camera))
            (if (and (JR/invoke (this :f_bodies) :jm_containsKey _target) (not (JR/invoke _target :jm_isDestroyed)))
                (do
                (var _focus (_target :f_gdObject))
                (var _util (GDUtil/jm_getInstance))
                (JR/invoke _state :jm_centerWorldView _camera (JR/i32 (- (JR/i32 (+ (JR/invoke _focus :jm_X) (JR/idiv (_focus :f_width) 2))) (JR/idiv (JR/invoke _util :jm_SceneWindowWidth) 2))) (JR/i32 (- (JR/i32 (+ (JR/invoke _focus :jm_Y) (JR/idiv (_focus :f_height) 2))) (JR/idiv (JR/invoke _util :jm_SceneWindowHeight) 2)))))))))
        (JR/invoke (this :f_cameraTargets) :jm_clear))))

(set jproto @{:java-type "GDPhysicsWorld" :java-interfaces [] :jm_followCamera jm_followCamera :types_jm_followCamera_2 ["Any" "String" "GDGameLayer" ]  :jm_followCamera_2 jm_followCamera :jm_timeScale_0 jm_timeScale_0 :jm_timeScale_1 jm_timeScale_1 :jm_gravity jm_gravity :jm_gravity_2 jm_gravity :jm_ready jm_ready :jm_ready_0 jm_ready :jm_restorePlacement jm_restorePlacement :types_jm_restorePlacement_1 ["Any" "GDGameLayer" ]  :jm_restorePlacement_1 jm_restorePlacement :jm_begin jm_begin :jm_begin_3 jm_begin :jm_bind jm_bind :types_jm_bind_24 ["Any" "BasicArrayList" "String" "String" "String" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "BOOLEAN" "BOOLEAN" "BOOLEAN" "INT" "INT" "BOOLEAN" "String" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_bind_24 jm_bind :jm_configureActivation jm_configureActivation :types_jm_configureActivation_2 ["Any" "String" "String" ]  :jm_configureActivation_2 jm_configureActivation :jm_anchor jm_anchor :types_jm_anchor_4 ["Any" "String" "String" "DOUBLE" "DOUBLE" ]  :jm_anchor_4 jm_anchor :jm_hasAnchor jm_hasAnchor :types_jm_hasAnchor_2 ["Any" "GDGameLayer" "String" ]  :jm_hasAnchor_2 jm_hasAnchor :jm_anchorValue jm_anchorValue :types_jm_anchorValue_3 ["Any" "GDGameLayer" "String" "BOOLEAN" ]  :jm_anchorValue_3 jm_anchorValue :jm_point jm_point :jm_point_2 jm_point :jm_center jm_center :types_jm_center_1 ["Any" "GDObject" ]  :jm_center_1 jm_center :jm_attach jm_attach :types_jm_attach_2 ["Any" "GDGameLayer" "String" ]  :jm_attach_2 jm_attach :jm_connect jm_connect :types_jm_connect_4 ["Any" "String" "GDGameLayer" "GDGameLayer" "GDInstruction" ]  :jm_connect_4 jm_connect :jm_gear jm_gear :types_jm_gear_1 ["Any" "GDInstruction" ]  :jm_gear_1 jm_gear :jm_sleeping jm_sleeping :types_jm_sleeping_1 ["Any" "GDGameLayer" ]  :jm_sleeping_1 jm_sleeping :jm_firstJointBody jm_firstJointBody :types_jm_firstJointBody_2 ["Any" "GDGameLayer" "INT" ]  :jm_firstJointBody_2 jm_firstJointBody :jm_changeGravityY jm_changeGravityY :types_jm_changeGravityY_1 ["Any" "GDInstruction" ]  :jm_changeGravityY_1 jm_changeGravityY :jm_jointValue jm_jointValue :types_jm_jointValue_2 ["Any" "String" "INT" ]  :jm_jointValue_2 jm_jointValue :jm_adjustJoint jm_adjustJoint :types_jm_adjustJoint_2 ["Any" "String" "GDInstruction" ]  :jm_adjustJoint_2 jm_adjustJoint :jm_add jm_add :types_jm_add_1 ["Any" "Joint" ]  :jm_add_1 jm_add :jm_mouse jm_mouse :types_jm_mouse_6 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_mouse_6 jm_mouse :jm_target jm_target :jm_target_3 jm_target :jm_remove jm_remove :jm_remove_1 jm_remove :jm_pivot jm_pivot :types_jm_pivot_10 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "BOOLEAN" "DOUBLE" "DOUBLE" "DOUBLE" "BOOLEAN" "DOUBLE" "DOUBLE" ]  :jm_pivot_10 jm_pivot :jm_reactionForce jm_reactionForce :jm_reactionForce_1 jm_reactionForce :jm_body jm_body :types_jm_body_1 ["Any" "GDGameLayer" ]  :jm_body_1 jm_body :jm_stationary jm_stationary :types_jm_stationary_1 ["Any" "GDGameLayer" ]  :jm_stationary_1 jm_stationary :jm_stationaryMode jm_stationaryMode :types_jm_stationaryMode_1 ["Any" "GDGameLayer" ]  :jm_stationaryMode_1 jm_stationaryMode :jm_fixedRotation jm_fixedRotation :types_jm_fixedRotation_2 ["Any" "GDGameLayer" "BOOLEAN" ]  :jm_fixedRotation_2 jm_fixedRotation :jm_resizeCircle jm_resizeCircle :types_jm_resizeCircle_2 ["Any" "GDGameLayer" "INT" ]  :jm_resizeCircle_2 jm_resizeCircle :jm_velocity_2 jm_velocity_2 :types_jm_velocity_2 ["Any" "GDGameLayer" "BOOLEAN" ]  :jm_velocity_3 jm_velocity_3 :types_jm_velocity_3 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" ]  :jm_damping_1 jm_damping_1 :types_jm_damping_1 ["Any" "GDGameLayer" ]  :jm_damping_2 jm_damping_2 :types_jm_damping_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_torque jm_torque :types_jm_torque_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_torque_2 jm_torque :jm_dragging jm_dragging :types_jm_dragging_1 ["Any" "GDGameLayer" ]  :jm_dragging_1 jm_dragging :jm_release jm_release :types_jm_release_1 ["Any" "GDGameLayer" ]  :jm_release_1 jm_release :jm_dragButton jm_dragButton :types_jm_dragButton_2 ["Any" "GDGameLayer" "String" ]  :jm_dragButton_2 jm_dragButton :jm_dragSetting jm_dragSetting :types_jm_dragSetting_3 ["Any" "GDGameLayer" "String" "DOUBLE" ]  :jm_dragSetting_3 jm_dragSetting :jm_mass jm_mass :types_jm_mass_1 ["Any" "GDGameLayer" ]  :jm_mass_1 jm_mass :jm_massCenter jm_massCenter :types_jm_massCenter_2 ["Any" "GDGameLayer" "BOOLEAN" ]  :jm_massCenter_2 jm_massCenter :jm_impulseToward jm_impulseToward :types_jm_impulseToward_6 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_impulseToward_6 jm_impulseToward :jm_impulseAt jm_impulseAt :types_jm_impulseAt_5 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_impulseAt_5 jm_impulseAt :jm_forceAt jm_forceAt :types_jm_forceAt_5 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_forceAt_5 jm_forceAt :jm_dynamic jm_dynamic :types_jm_dynamic_1 ["Any" "GDGameLayer" ]  :jm_dynamic_1 jm_dynamic :jm_force jm_force :types_jm_force_6 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_force_6 jm_force :jm_touching_3 jm_touching_3 :jm_touching_3 jm_touching_3 :jm_step_2 jm_step_2 :types_jm_step_2 ["Any" "GDInstructionState" "LONG" ] })


