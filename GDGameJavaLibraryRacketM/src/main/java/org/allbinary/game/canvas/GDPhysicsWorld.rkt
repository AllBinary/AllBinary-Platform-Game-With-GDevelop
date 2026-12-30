#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/IdentityHashMap.rkt"
  "../../../../java/util/Iterator.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/jbox2d/collision/shapes/CircleShape.rkt" (CircleShape.jnew_0)])
(lazy-require ["../../../../org/jbox2d/collision/shapes/PolygonShape.rkt" (PolygonShape.jnew_0)])
(lazy-require ["../../../../org/jbox2d/common/Vec2.rkt" (Vec2.jnew_0 Vec2.jm_cross_2 Vec2.jm_of_2)])
(lazy-require ["../../../../org/jbox2d/dynamics/BodyDef.rkt" (BodyDef.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/BodyType.rkt" (BodyType.jstatic_KINEMATIC BodyType.jstatic_DYNAMIC BodyType.jstatic_STATIC)])
(lazy-require ["../../../../org/jbox2d/dynamics/FixtureDef.rkt" (FixtureDef.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/World.rkt" (World.jm_withPool_2)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/FrictionJointDef.rkt" (FrictionJointDef.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/GearJointDef.rkt" (GearJointDef.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/PrismaticJoint.rkt" (PrismaticJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/RevoluteJoint.rkt" (RevoluteJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/WheelJoint.rkt" (WheelJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/MouseJoint.rkt" (MouseJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/MouseJointDef.rkt" (MouseJointDef.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/RevoluteJointDef.rkt" (RevoluteJointDef.jnew_0)])
(lazy-require ["./GDPhysicsPool.rkt" (GDPhysicsPool.jnew_0)])
(lazy-require ["./GDInstructionState.rkt" (GDInstructionState.jstatic_NO_PHYSICS_POINTER)])
(lazy-require ["./GDPhysicsContacts.rkt" (GDPhysicsContacts.jnew_0)])
(lazy-require ["./GDPhysicsJoints.rkt" (GDPhysicsJoints.jm_create_5 GDPhysicsJoints.jm_enabled_1)])
(lazy-require ["./GDPhysicsJointSettings.rkt" (GDPhysicsJointSettings.jm_read_5 GDPhysicsJointSettings.jm_update_4)])
(provide (all-defined-out))

; One Box2D world per active scene. Only layouts with Physics2 request this class. 
(define GDPhysicsWorld%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPhysicsWorld")
    (field [f_pool JR.null])
    (field [f_world JR.null])
    (field [f_fixed JR.null])
    (field [f_bodies JR.null])
    (field [f_contactQueries JR.null])
    (field [f_joints JR.null])
    (field [f_cameraTargets JR.null])
    (field [f_templates JR.null])
    (field [f_sequence 0])
    (field [f_scale 0.0])
    (field [f_rate 0.0])
    (field [f_frame 0])
    (field [f_drives JR.null])
    (field [f_inverseStep 0.0])
    (define/public (jm_followCamera_2 _name _layer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_cameraTargets this) jm_put_2 _name _layer))))
    (define/public (jm_timeScale_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rate this)))))
    (define/public (jm_timeScale_1 _rate)
    (let ()
      (let/ec jreturn
        (when (>= _rate 0.0)
            (begin
            (JR.set-field! f_rate this _rate))))))
    (define/public (jm_gravity_2 _x _y)
    (let ([_entry JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_world this) jm_setGravity_1 (Vec2.jm_of_2 (JR.f32 _x) (JR.f32 _y)))
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_bodies this) jm_values_0) (lambda (_entry)
                (let/ec jcontinue
            (JR.send (JR.get-field f_body _entry) jm_setAwake_1 #t))))))))
    (define/public (jm_ready_0)
    (let ()
      (let/ec jreturn
        (jreturn (> (JR.get-field f_frame this) 0)))))
    (define/public (jm_restorePlacement_1 _layer)
    (let ([_entry JR.null][_anyType JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer))
            (begin
            (jreturn (void))))
        (set! _entry (JR.send (JR.get-field f_bodies this) jm_get_1 _layer))
        (set! _anyType (JR.get-field f_gdObject _layer))
        (JR.set-field! f_x _entry (JR.send _anyType jm_X_0))
        (JR.set-field! f_y _entry (JR.send _anyType jm_Y_0))
        (JR.set-field! f_angle _entry (JR.send _anyType jm_Angle_0))
        (JR.send (JR.get-field f_body _entry) jm_setTransform_2 (JR.send this jm_center_1 _anyType) (JR.f32 (toRadians (JR.get-field f_angle _entry))))
        (JR.send (JR.get-field f_body _entry) jm_setLinearVelocity_1 (Vec2.jnew_0))
        (JR.send (JR.get-field f_body _entry) jm_setAngularVelocity_1 0)
        (JR.send (JR.get-field f_body _entry) jm_setAwake_1 #t))))
    (define/public (jm_begin_3 _scale _gravityX _gravityY)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_cameraTargets this) jm_clear_0)
        (when (= (JR.get-field f_frame this) 0)
            (begin
            (JR.set-field! f_scale this (if (> _scale 0.0) (JR.f32 _scale) (JR.f32 100)))
            (JR.send (JR.get-field f_world this) jm_setGravity_1 (Vec2.jm_of_2 (JR.f32 _gravityX) (JR.f32 _gravityY)))
            (JR.send (JR.get-field f_world this) jm_setAutoClearForces_1 #f)))
        (JR.update! (JR.get-field f_frame this) jold (JR.i32 (+ jold 1))))))
    (define/public (jm_bind_24 _layers _name _bodyType _shape _width _height _offsetX _offsetY _density _friction _restitution _gravityScale _linearDamping _angularDamping _fixedRotation _bullet _canSleep _category _mask _draggable _button _force _frequency _damping)
    (let ([_config JR.null][_layer JR.null][_entry JR.null][_anyType JR.null][_i JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_templates this) jm_containsKey_1 _name))
            (begin
            (set! _config (GDPhysicsWorld_Config.jnew_0))
            (JR.set-field! f_type (JR.get-field f_body _config) (if (equal? "Static" _bodyType) (BodyType.jstatic_STATIC) (if (equal? "Kinematic" _bodyType) (BodyType.jstatic_KINEMATIC) (BodyType.jstatic_DYNAMIC))))
            (JR.set-field! f_bullet (JR.get-field f_body _config) _bullet)
            (JR.set-field! f_fixedRotation (JR.get-field f_body _config) _fixedRotation)
            (JR.set-field! f_allowSleep (JR.get-field f_body _config) _canSleep)
            (JR.set-field! f_gravityScale (JR.get-field f_body _config) (JR.f32 _gravityScale))
            (JR.set-field! f_linearDamping (JR.get-field f_body _config) (JR.f32 _linearDamping))
            (JR.set-field! f_angularDamping (JR.get-field f_body _config) (JR.f32 _angularDamping))
            (JR.set-field! f_categoryBits (JR.get-field f_filter (JR.get-field f_fixture _config)) _category)
            (JR.set-field! f_maskBits (JR.get-field f_filter (JR.get-field f_fixture _config)) _mask)
            (JR.set-field! f_density (JR.get-field f_fixture _config) (JR.f32 (max 0 _density)))
            (JR.set-field! f_friction (JR.get-field f_fixture _config) (JR.f32 (max 0 _friction)))
            (JR.set-field! f_restitution (JR.get-field f_fixture _config) (JR.f32 (max 0 _restitution)))
            (JR.set-field! f_circle _config (equal? "Circle" _shape))
            (JR.set-field! f_width _config _width)
            (JR.set-field! f_height _config _height)
            (JR.set-field! f_offsetX _config _offsetX)
            (JR.set-field! f_offsetY _config _offsetY)
            (JR.set-field! f_draggable _config _draggable)
            (JR.set-field! f_button _config _button)
            (JR.set-field! f_force _config _force)
            (JR.set-field! f_frequency _config _frequency)
            (JR.set-field! f_damping _config _damping)
            (JR.send (JR.get-field f_templates this) jm_put_2 _name _config)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (when (JR.send _layer jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _entry (JR.send this jm_attach_2 _layer _name))
            (set! _anyType (JR.get-field f_gdObject _layer))
            (JR.set-field! f_seen _entry (JR.get-field f_frame this))
            (when (or (or (not (= (JR.get-field f_x _entry) (JR.send _anyType jm_X_0))) (not (= (JR.get-field f_y _entry) (JR.send _anyType jm_Y_0)))) (not (= (JR.get-field f_angle _entry) (JR.send _anyType jm_Angle_0))))
                (begin
                (JR.send (JR.get-field f_body _entry) jm_setTransform_2 (JR.send this jm_center_1 _anyType) (JR.f32 (toRadians (JR.send _anyType jm_Angle_0))))
                (JR.send (JR.get-field f_body _entry) jm_setAwake_1 #t))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_configureActivation_2 _anyType _behavior)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_activationName (JR.send (JR.get-field f_templates this) jm_get_1 _anyType) _behavior))))
    (define/public (jm_anchor_4 _anyType _point _x _y)
    (let ()
      (let/ec jreturn
        (when (= (JR.get-field f_frame this) 1)
            (begin
            (JR.send (JR.get-field f_anchors (JR.send (JR.get-field f_templates this) jm_get_1 _anyType)) jm_put_2 _point (Vec2.jm_of_2 (JR.f32 _x) (JR.f32 _y))))))))
    (define/public (jm_hasAnchor_2 _layer _name)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer) (or (or (JR.send (JR.get-field f_anchors (JR.get-field f_config (JR.send (JR.get-field f_bodies this) jm_get_1 _layer))) jm_containsKey_1 _name) (JR.equalsIgnoreCase "Centre" _name)) (JR.equalsIgnoreCase "Center" _name)))))))
    (define/public (jm_anchorValue_3 _layer _name _horizontal)
    (let ([_entry JR.null][_anyType JR.null][_point JR.null][_local JR.null][_worldPoint JR.null])
      (let/ec jreturn
        (set! _entry (JR.send (JR.get-field f_bodies this) jm_get_1 _layer))
        (set! _anyType (JR.get-field f_gdObject _layer))
        (when (not (JR.send (JR.get-field f_anchors (JR.get-field f_config _entry)) jm_containsKey_1 _name))
            (begin
            (jreturn (JR.toDouble (if _horizontal (JR.send _anyType jm_CenterX_0) (JR.send _anyType jm_CenterY_0))))))
        (set! _point (JR.send (JR.get-field f_anchors (JR.get-field f_config _entry)) jm_get_1 _name))
        (set! _local (JR.send this jm_point_2 (- (* (JR.get-field f_x _point) (abs (JR.get-field f_scaleX _anyType))) (* (JR.toDouble (JR.get-field f_width _anyType)) 0.5)) (- (* (JR.get-field f_y _point) (abs (JR.get-field f_scaleY _anyType))) (* (JR.toDouble (JR.get-field f_height _anyType)) 0.5))))
        (set! _worldPoint (JR.send (JR.get-field f_body _entry) jm_getWorldPoint_1 _local))
        (jreturn (JR.f32 (* (JR.get-field f_scale this) (if _horizontal (JR.get-field f_x _worldPoint) (JR.get-field f_y _worldPoint))))))))
    (define/public (jm_point_2 _x _y)
    (let ()
      (let/ec jreturn
        (jreturn (Vec2.jm_of_2 (JR.f32 (JR.fdiv _x (JR.get-field f_scale this))) (JR.f32 (JR.fdiv _y (JR.get-field f_scale this))))))))
    (define/public (jm_center_1 _anyType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_point_2 (+ (JR.toDouble (JR.send _anyType jm_X_0)) (* (JR.toDouble (JR.get-field f_width _anyType)) 0.5)) (+ (JR.toDouble (JR.send _anyType jm_Y_0)) (* (JR.toDouble (JR.get-field f_height _anyType)) 0.5)))))))
    (define/public (jm_attach_2 _layer _name)
    (let ([_config JR.null][_anyType JR.null][_body JR.null][_rectangle JR.null][_w JR.null][_h JR.null][_circle JR.null][_radius JR.null][_entry JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer)
            (begin
            (jreturn (JR.send (JR.get-field f_bodies this) jm_get_1 _layer))))
        (set! _config (JR.send (JR.get-field f_templates this) jm_get_1 _name))
        (when (JR.null? _config)
            (begin
            (raise (JR.newException "IllegalStateException" (JR.concat "Missing Physics2 definition " _name)))))
        (set! _anyType (JR.get-field f_gdObject _layer))
        (JR.send (JR.get-field f_position (JR.get-field f_body _config)) jm_set_1 (JR.send this jm_center_1 _anyType))
        (JR.set-field! f_angle (JR.get-field f_body _config) (JR.f32 (toRadians (JR.send _anyType jm_Angle_0))))
        (set! _body (JR.send (JR.get-field f_world this) jm_createBody_1 (JR.get-field f_body _config)))
        (if (JR.get-field f_circle _config)
            (begin
            (set! _circle (CircleShape.jnew_0))
            (JR.send (JR.get-field f_m_p _circle) jm_set_1 (JR.send this jm_point_2 (JR.get-field f_offsetX _config) (JR.get-field f_offsetY _config)))
            (set! _radius (if (> (JR.get-field f_width _config) 0) (JR.get-field f_width _config) (* (JR.toDouble (JR.i32 (+ (JR.get-field f_width _anyType) (JR.get-field f_height _anyType)))) 0.25)))
            (JR.set-field! f_m_radius _circle (JR.f32 (JR.fdiv (max 0.1 _radius) (JR.get-field f_scale this))))
            (JR.set-field! f_shape (JR.get-field f_fixture _config) _circle))
            (begin
            (set! _rectangle (PolygonShape.jnew_0))
            (set! _w (if (> (JR.get-field f_width _config) 0) (JR.get-field f_width _config) (JR.toDouble (JR.get-field f_width _anyType))))
            (set! _h (if (> (JR.get-field f_height _config) 0) (JR.get-field f_height _config) (JR.toDouble (JR.get-field f_height _anyType))))
            (JR.send _rectangle jm_setAsOrientedBox_4 (JR.f32 (JR.fdiv (* (max 0.1 _w) 0.5) (JR.get-field f_scale this))) (JR.f32 (JR.fdiv (* (max 0.1 _h) 0.5) (JR.get-field f_scale this))) (JR.send this jm_point_2 (JR.get-field f_offsetX _config) (JR.get-field f_offsetY _config)) 0)
            (JR.set-field! f_shape (JR.get-field f_fixture _config) _rectangle)))
        (JR.send _body jm_createFixture_1 (JR.get-field f_fixture _config))
        (set! _entry (GDPhysicsWorld_Entry.jnew_3 _body _config _anyType))
        (JR.set-field! f_seen _entry (JR.get-field f_frame this))
        (JR.send (JR.get-field f_bodies this) jm_put_2 _layer _entry)
        (jreturn _entry))))
    (define/public (jm_connect_4 _type _first _second _data)
    (let ([_a JR.null][_b JR.null][_link JR.null][_drive JR.null][_handle JR.null])
      (let/ec jreturn
        (when (eq? _first _second)
            (begin
            (jreturn 0)))
        (set! _a (JR.send this jm_body_1 _first))
        (set! _b (JR.send this jm_body_1 _second))
        (when (equal? _type "Physics2::AddMotorJoint")
            (begin
            (set! _link (FrictionJointDef.jnew_0))
            (JR.set-field! f_bodyA _link _a)
            (JR.set-field! f_bodyB _link _b)
            (JR.set-field! f_collideConnected _link (GDPhysicsJoints.jm_enabled_1 (JR.send _data jm_p_1 9)))
            (set! _drive (GDPhysicsWorld_Drive.jnew_2 _data (JR.get-field f_scale this)))
            (set! _handle (JR.send (JR.get-field f_world this) jm_createJoint_1 _link))
            (JR.send (JR.get-field f_drives this) jm_put_2 _handle _drive)
            (jreturn (JR.send this jm_add_1 _handle))))
        (jreturn (JR.send this jm_add_1 (JR.send (JR.get-field f_world this) jm_createJoint_1 (GDPhysicsJoints.jm_create_5 _type _a _b _data (JR.get-field f_scale this))))))))
    (define/public (jm_gear_1 _data)
    (let ([_first JR.null][_second JR.null][_gear JR.null])
      (let/ec jreturn
        (set! _first (JR.send (JR.get-field f_joints this) jm_get_1 (JR.castIntegral 'INT (JR.send _data jm_n_1 2))))
        (set! _second (JR.send (JR.get-field f_joints this) jm_get_1 (JR.castIntegral 'INT (JR.send _data jm_n_1 3))))
        (when (or (or (eq? _first _second) (not (or (is-a? _first (RevoluteJoint.jclassValue)) (is-a? _first (PrismaticJoint.jclassValue))))) (not (or (is-a? _second (RevoluteJoint.jclassValue)) (is-a? _second (PrismaticJoint.jclassValue)))))
            (begin
            (jreturn 0)))
        (set! _gear (GearJointDef.jnew_0))
        (JR.set-field! f_joint1 _gear _first)
        (JR.set-field! f_joint2 _gear _second)
        (JR.set-field! f_bodyA _gear (JR.send _first jm_getBodyB_0))
        (JR.set-field! f_bodyB _gear (JR.send _second jm_getBodyB_0))
        (JR.set-field! f_ratio _gear (if (= (JR.valueCall (JR.send _data jm_p_1 4) 'jm_length_0) 0) (JR.f32 1) (JR.f32 (JR.send _data jm_n_1 4))))
        (JR.set-field! f_collideConnected _gear (GDPhysicsJoints.jm_enabled_1 (JR.send _data jm_p_1 5)))
        (jreturn (JR.send this jm_add_1 (JR.send (JR.get-field f_world this) jm_createJoint_1 _gear))))))
    (define/public (jm_sleeping_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer) (not (JR.send (JR.send this jm_body_1 _layer) jm_isAwake_0)))))))
    (define/public (jm_firstJointBody_2 _layer _id)
    (let ()
      (let/ec jreturn
        (jreturn (and (and (JR.send (JR.get-field f_joints this) jm_containsKey_1 _id) (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer)) (eq? (JR.send (JR.send (JR.get-field f_joints this) jm_get_1 _id) jm_getBodyA_0) (JR.send this jm_body_1 _layer)))))))
    (define/public (jm_changeGravityY_1 _data)
    (let ()
      (let/ec jreturn
        (JR.send this jm_gravity_2 (JR.get-field f_x (JR.send (JR.get-field f_world this) jm_getGravity_0)) (JR.send _data jm_speedValue_2 (JR.get-field f_y (JR.send (JR.get-field f_world this) jm_getGravity_0)) 2)))))
    (define/public (jm_jointValue_2 _property _id)
    (let ([_joint JR.null][_drive JR.null])
      (let/ec jreturn
        (set! _joint (JR.send (JR.get-field f_joints this) jm_get_1 _id))
        (when (JR.send (JR.get-field f_drives this) jm_containsKey_1 _joint)
            (begin
            (set! _drive (JR.send (JR.get-field f_drives this) jm_get_1 _joint))
            (when (equal? "MotorJointOffsetX" _property)
                (begin
                (jreturn (JR.f32 (* (JR.get-field f_x (JR.get-field f_offset _drive)) (JR.get-field f_scale this))))))
            (when (equal? "MotorJointOffsetY" _property)
                (begin
                (jreturn (JR.f32 (* (JR.get-field f_y (JR.get-field f_offset _drive)) (JR.get-field f_scale this))))))
            (when (equal? "MotorJointAngularOffset" _property)
                (begin
                (jreturn (toDegrees (JR.get-field f_angle _drive)))))
            (when (equal? "MotorJointMaxForce" _property)
                (begin
                (jreturn (JR.get-field f_force _drive))))
            (when (equal? "MotorJointMaxTorque" _property)
                (begin
                (jreturn (JR.get-field f_torque _drive))))
            (when (equal? "MotorJointCorrectionFactor" _property)
                (begin
                (jreturn (JR.get-field f_correction _drive))))
            (jreturn 0.0)))
        (jreturn (GDPhysicsJointSettings.jm_read_5 (JR.get-field f_joints this) _joint _property (JR.get-field f_scale this) (JR.get-field f_inverseStep this))))))
    (define/public (jm_adjustJoint_2 _type _data)
    (let ([_id JR.null][_joint JR.null][_property JR.null][_drive JR.null][_value JR.null][_lower JR.null][_upper JR.null][_enabled JR.null])
      (let/ec jreturn
        (set! _id (JR.castIntegral 'INT (JR.send _data jm_n_1 2)))
        (when (not (JR.send (JR.get-field f_joints this) jm_containsKey_1 _id))
            (begin
            (jreturn (void))))
        (set! _joint (JR.send (JR.get-field f_joints this) jm_get_1 _id))
        (set! _property (JR.substring _type (string-length "Physics2::")))
        (JR.send (JR.send _joint jm_getBodyA_0) jm_setAwake_1 #t)
        (JR.send (JR.send _joint jm_getBodyB_0) jm_setAwake_1 #t)
        (if (JR.startsWith _property "Enable")
            (begin
            (set! _enabled (GDPhysicsJoints.jm_enabled_1 (JR.send _data jm_p_1 3)))
            (if (is-a? _joint (RevoluteJoint.jclassValue))
                (begin
                (if (equal? _property "EnableRevoluteJointLimits")
                    (begin
                    (JR.send _joint jm_enableLimit_1 _enabled))
                    (when (equal? _property "EnableRevoluteJointMotor")
                    (begin
                    (JR.send _joint jm_enableMotor_1 _enabled)))))
                (if (is-a? _joint (PrismaticJoint.jclassValue))
                (begin
                (if (equal? _property "EnablePrismaticJointLimits")
                    (begin
                    (JR.send _joint jm_enableLimit_1 _enabled))
                    (when (equal? _property "EnablePrismaticJointMotor")
                    (begin
                    (JR.send _joint jm_enableMotor_1 _enabled)))))
                (when (and (is-a? _joint (WheelJoint.jclassValue)) (equal? _property "EnableWheelJointMotor"))
                (begin
                (JR.send _joint jm_enableMotor_1 _enabled))))))
            (if (and (equal? _property "RevoluteJointLimits") (is-a? _joint (RevoluteJoint.jclassValue)))
            (begin
            (set! _lower (JR.f32 (toRadians (JR.send _data jm_n_1 3))))
            (set! _upper (JR.f32 (toRadians (JR.send _data jm_n_1 4))))
            (when (<= _lower _upper)
                (begin
                (JR.send _joint jm_setLimits_2 _lower _upper))))
            (if (and (equal? _property "PrismaticJointLimits") (is-a? _joint (PrismaticJoint.jclassValue)))
            (begin
            (set! _lower (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 3)) (JR.get-field f_scale this))))
            (set! _upper (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 4)) (JR.get-field f_scale this))))
            (when (<= _lower _upper)
                (begin
                (JR.send _joint jm_setLimits_2 _lower _upper))))
            (if (JR.send (JR.get-field f_drives this) jm_containsKey_1 _joint)
            (begin
            (set! _drive (JR.send (JR.get-field f_drives this) jm_get_1 _joint))
            (if (equal? _property "MotorJointOffset")
                (begin
                (JR.send (JR.get-field f_offset _drive) jm_setXY_2 (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 3)) (JR.get-field f_scale this))) (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 4)) (JR.get-field f_scale this)))))
                (begin
                (set! _value (JR.f32 (JR.send _data jm_speedValue_2 (JR.send this jm_jointValue_2 _property _id) 3)))
                (if (and (equal? _property "MotorJointMaxForce") (>= _value 0.0))
                    (begin
                    (JR.set-field! f_force _drive _value))
                    (if (and (equal? _property "MotorJointMaxTorque") (>= _value 0.0))
                    (begin
                    (JR.set-field! f_torque _drive _value))
                    (if (and (and (equal? _property "MotorJointCorrectionFactor") (>= _value 0.0)) (<= _value 1.0))
                    (begin
                    (JR.set-field! f_correction _drive _value))
                    (when (equal? _property "MotorJointAngularOffset")
                    (begin
                    (JR.set-field! f_angle _drive (JR.f32 (toRadians _value)))))))))))
            (begin
            (GDPhysicsJointSettings.jm_update_4 _joint _property (JR.send _data jm_speedValue_2 (JR.send this jm_jointValue_2 _property _id) 3) (JR.get-field f_scale this))))))))))
    (define/public (jm_add_1 _joint)
    (let ([_id JR.null])
      (let/ec jreturn
        (set! _id (JR.update! (JR.get-field f_sequence this) jold (JR.i32 (+ jold 1))))
        (JR.send (JR.get-field f_joints this) jm_put_2 _id _joint)
        (JR.send (JR.send _joint jm_getBodyB_0) jm_setAwake_1 #t)
        (jreturn _id))))
    (define/public (jm_mouse_6 _layer _x _y _force _frequency _damping)
    (let ([_joint JR.null])
      (let/ec jreturn
        (set! _joint (MouseJointDef.jnew_0))
        (JR.set-field! f_bodyA _joint (JR.get-field f_fixed this))
        (JR.set-field! f_bodyB _joint (JR.get-field f_body (JR.send this jm_attach_2 _layer (JR.get-field f_name (JR.get-field f_gdObject _layer)))))
        (JR.send (JR.get-field f_target _joint) jm_set_1 (JR.send this jm_point_2 _x _y))
        (JR.set-field! f_maxForce _joint (JR.f32 (max 0 _force)))
        (JR.set-field! f_frequencyHz _joint (if (> _frequency 0.0) (JR.f32 _frequency) (JR.f32 1)))
        (JR.set-field! f_dampingRatio _joint (JR.f32 (max 0 _damping)))
        (jreturn (JR.send this jm_add_1 (JR.send (JR.get-field f_world this) jm_createJoint_1 _joint))))))
    (define/public (jm_target_3 _id _x _y)
    (let ()
      (let/ec jreturn
        (when (is-a? (JR.send (JR.get-field f_joints this) jm_get_1 _id) (MouseJoint.jclassValue))
            (begin
            (JR.send (JR.send (JR.get-field f_joints this) jm_get_1 _id) jm_setTarget_1 (JR.send this jm_point_2 _x _y)))))))
    (define/public (jm_remove_1 _id)
    (let ([_joint JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_joints this) jm_containsKey_1 _id)
            (begin
            (set! _joint (JR.send (JR.get-field f_joints this) jm_remove_1 _id))
            (JR.send (JR.get-field f_drives this) jm_remove_1 _joint)
            (JR.send (JR.get-field f_world this) jm_destroyJoint_1 _joint))))))
    (define/public (jm_pivot_10 _layer _x _y _limit _reference _lower _upper _motor _speed _torque)
    (let ([_joint JR.null])
      (let/ec jreturn
        (set! _joint (RevoluteJointDef.jnew_0))
        (JR.send _joint jm_initialize_3 (JR.get-field f_fixed this) (JR.get-field f_body (JR.send this jm_attach_2 _layer (JR.get-field f_name (JR.get-field f_gdObject _layer)))) (JR.send this jm_point_2 _x _y))
        (JR.set-field! f_referenceAngle _joint (JR.f32 (toRadians _reference)))
        (JR.set-field! f_enableLimit _joint _limit)
        (JR.set-field! f_lowerAngle _joint (JR.f32 (toRadians _lower)))
        (JR.set-field! f_upperAngle _joint (JR.f32 (toRadians _upper)))
        (JR.set-field! f_enableMotor _joint _motor)
        (JR.set-field! f_motorSpeed _joint (JR.f32 (toRadians _speed)))
        (JR.set-field! f_maxMotorTorque _joint (JR.f32 _torque))
        (jreturn (JR.send this jm_add_1 (JR.send (JR.get-field f_world this) jm_createJoint_1 _joint))))))
    (define/public (jm_reactionForce_1 _id)
    (let ([_force JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_joints this) jm_containsKey_1 _id))
            (begin
            (jreturn 0.0)))
        (set! _force (Vec2.jnew_0))
        (JR.send (JR.send (JR.get-field f_joints this) jm_get_1 _id) jm_getReactionForce_2 60 _force)
        (jreturn (JR.toDouble (JR.valueCall _force 'jm_length_0))))))
    (define/public (jm_body_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_body (JR.send this jm_attach_2 _layer (JR.get-field f_name (JR.get-field f_gdObject _layer))))))))
    (define/public (jm_stationary_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (eq? (JR.send (JR.send this jm_body_1 _layer) jm_getType_0) (BodyType.jstatic_STATIC))))))
    (define/public (jm_stationaryMode_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_body_1 _layer) jm_setType_1 (BodyType.jstatic_STATIC)))))
    (define/public (jm_fixedRotation_2 _layer _fixed)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (when (not (eq? (JR.send _body jm_isFixedRotation_0) _fixed))
            (begin
            (when _fixed
                (begin
                (JR.send _body jm_setAngularVelocity_1 0)))
            (JR.send _body jm_setFixedRotation_1 _fixed)
            (JR.send _body jm_setAwake_1 #t))))))
    (define/public (jm_resizeCircle_2 _layer _diameter)
    (let ([_entry JR.null][_circle JR.null])
      (let/ec jreturn
        (set! _entry (JR.send (JR.get-field f_bodies this) jm_get_1 _layer))
        (when (or (JR.null? _entry) (not (JR.get-field f_circle (JR.get-field f_config _entry))))
            (begin
            (jreturn (void))))
        (set! _circle (CircleShape.jnew_0))
        (JR.send (JR.get-field f_m_p _circle) jm_set_1 (JR.send this jm_point_2 (JR.get-field f_offsetX (JR.get-field f_config _entry)) (JR.get-field f_offsetY (JR.get-field f_config _entry))))
        (JR.set-field! f_m_radius _circle (JR.f32 (JR.fdiv (max 0.1 (* (JR.toDouble _diameter) 0.5)) (JR.get-field f_scale this))))
        (JR.set-field! f_shape (JR.get-field f_fixture (JR.get-field f_config _entry)) _circle)
        (JR.send (JR.get-field f_body _entry) jm_destroyFixture_1 (JR.send (JR.get-field f_body _entry) jm_getFixtureList_0))
        (JR.send (JR.get-field f_body _entry) jm_createFixture_1 (JR.get-field f_fixture (JR.get-field f_config _entry)))
        (JR.send (JR.get-field f_body _entry) jm_setTransform_2 (JR.send this jm_center_1 (JR.get-field f_gdObject _layer)) (JR.send (JR.get-field f_body _entry) jm_getAngle_0)))))
    (define/public (jm_velocity_2 _layer _velocityX)
    (let ([_v JR.null])
      (let/ec jreturn
        (set! _v (JR.send (JR.send this jm_body_1 _layer) jm_getLinearVelocity_0))
        (jreturn (JR.f32 (* (if _velocityX (JR.get-field f_x _v) (JR.get-field f_y _v)) (JR.get-field f_scale this)))))))
    (define/public (jm_velocity_3 _layer _x _y)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (JR.send _body jm_setLinearVelocity_1 (JR.send this jm_point_2 _x _y))
        (JR.send _body jm_setAwake_1 #t))))
    (define/public (jm_damping_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send this jm_body_1 _layer) jm_getLinearDamping_0)))))
    (define/public (jm_damping_2 _layer _value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_body_1 _layer) jm_setLinearDamping_1 (JR.f32 (max 0 _value))))))
    (define/public (jm_torque_2 _layer _value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_body_1 _layer) jm_applyTorque_1 (JR.f32 _value)))))
    (define/public (jm_dragging_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer) (> (JR.get-field f_dragId (JR.send (JR.get-field f_bodies this) jm_get_1 _layer)) 0))))))
    (define/public (jm_release_1 _layer)
    (let ([_entry JR.null])
      (let/ec jreturn
        (when (JR.send this jm_dragging_1 _layer)
            (begin
            (set! _entry (JR.send (JR.get-field f_bodies this) jm_get_1 _layer))
            (JR.send this jm_remove_1 (JR.get-field f_dragId _entry))
            (JR.set-field! f_dragId _entry 0))))))
    (define/public (jm_dragButton_2 _layer _name)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer)
            (begin
            (JR.set-field! f_button (JR.get-field f_config (JR.send (JR.get-field f_bodies this) jm_get_1 _layer)) _name))))))
    (define/public (jm_dragSetting_3 _layer _property _value)
    (let ([_config JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer))
            (begin
            (jreturn (void))))
        (set! _config (JR.get-field f_config (JR.send (JR.get-field f_bodies this) jm_get_1 _layer)))
        (when (equal? "SetMaxForce" _property)
            (begin
            (JR.set-field! f_force _config _value)))
        (when (equal? "SetFrequency" _property)
            (begin
            (JR.set-field! f_frequency _config _value)))
        (when (equal? "SetDamping" _property)
            (begin
            (JR.set-field! f_damping _config _value))))))
    (define/public (jm_mass_1 _layer)
    (let ([_body JR.null])
      (let/ec jreturn
        (when (and (not (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer)) (not (JR.send (JR.get-field f_templates this) jm_containsKey_1 (JR.get-field f_name (JR.get-field f_gdObject _layer)))))
            (begin
            (jreturn 0.0)))
        (set! _body (JR.send this jm_body_1 _layer))
        (JR.send _body jm_setAwake_1 #t)
        (jreturn (JR.send _body jm_getMass_0)))))
    (define/public (jm_massCenter_2 _layer _horizontal)
    (let ([_center JR.null])
      (let/ec jreturn
        (when (and (not (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer)) (not (JR.send (JR.get-field f_templates this) jm_containsKey_1 (JR.get-field f_name (JR.get-field f_gdObject _layer)))))
            (begin
            (jreturn (JR.toDouble (if _horizontal (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0))))))
        (set! _center (JR.send (JR.send this jm_body_1 _layer) jm_getWorldCenter_0))
        (jreturn (JR.f32 (* (if _horizontal (JR.get-field f_x _center) (JR.get-field f_y _center)) (JR.get-field f_scale this)))))))
    (define/public (jm_impulseToward_6 _layer _magnitude _x _y _px _py)
    (let ([_position JR.null][_angle JR.null])
      (let/ec jreturn
        (set! _position (JR.send (JR.send this jm_body_1 _layer) jm_getPosition_0))
        (set! _angle (atan2 (- (JR.fdiv _y (JR.get-field f_scale this)) (JR.get-field f_y _position)) (- (JR.fdiv _x (JR.get-field f_scale this)) (JR.get-field f_x _position))))
        (JR.send this jm_impulseAt_5 _layer (* _magnitude (cos _angle)) (* _magnitude (sin _angle)) _px _py))))
    (define/public (jm_impulseAt_5 _layer _x _y _px _py)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_body_1 _layer) jm_applyLinearImpulse_2 (Vec2.jm_of_2 (JR.f32 _x) (JR.f32 _y)) (JR.send this jm_point_2 _px _py)))))
    (define/public (jm_forceAt_5 _layer _x _y _px _py)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_body_1 _layer) jm_applyForce_2 (Vec2.jm_of_2 (JR.f32 _x) (JR.f32 _y)) (JR.send this jm_point_2 _px _py)))))
    (define/public (jm_dynamic_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_body (JR.send this jm_attach_2 _layer (JR.get-field f_name (JR.get-field f_gdObject _layer)))) jm_setType_1 (BodyType.jstatic_DYNAMIC)))))
    (define/public (jm_force_6 _layer _strength _x _y _px _py)
    (let ([_body JR.null][_direction JR.null])
      (let/ec jreturn
        (set! _body (JR.get-field f_body (JR.send this jm_attach_2 _layer (JR.get-field f_name (JR.get-field f_gdObject _layer)))))
        (set! _direction (JR.send (JR.send this jm_point_2 _x _y) jm_sub_1 (JR.send _body jm_getPosition_0)))
        (when (> (JR.send _direction jm_normalize_0) 0.0)
            (begin
            (JR.send _body jm_applyForce_2 (JR.send _direction jm_mulLocal_1 (JR.f32 _strength)) (JR.send this jm_point_2 _px _py)))))))
    (define/public (jm_touching_3 jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "GDGameLayer") (JR.namedInstance? jp2 "ArrayList") (boolean? jp3))
         ((lambda (_layer _others _started)
    (let ([_other JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach _others (lambda (_other)
                (let/ec jcontinue
            (when (JR.send this jm_touching_3 _layer _other _started)
                (begin
                (jreturn #t)))))))
        (jreturn #f)))) jp1 jp2 jp3)]
        [else
         ((lambda (_layer _other _started)
    (let ([_entry JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer))
            (begin
            (jreturn #f)))
        (set! _entry (JR.send (JR.get-field f_bodies this) jm_get_1 _layer))
        (when (not (JR.get-field f_trackingContacts _entry))
            (begin
            (JR.set-field! f_trackingContacts _entry #t)
            (JR.send (JR.get-field f_contacts _entry) jm_sample_1 (JR.get-field f_body _entry))))
        (jreturn (and (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _other) (JR.send (JR.get-field f_contacts _entry) jm_touching_2 (JR.get-field f_body (JR.send (JR.get-field f_bodies this) jm_get_1 _other)) _started)))))) jp1 jp2 jp3)]))
    (define/public (jm_step_2 _state _elapsed)
    (let ([_it JR.null][_layer JR.null][_entry JR.null][_anyType JR.null][_moved JR.null][_position JR.null][_joints JR.null][_joint JR.null][_config JR.null][_active JR.null][_seconds JR.null][_steps JR.null][_frameIndex JR.null][_target JR.null][_focus JR.null][_util JR.null][_camera JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_contactQueries this) jm_clear_0)
        (set! _it (JR.send (JR.send (JR.get-field f_bodies this) jm_keySet_0) jm_iterator_0))
        (let/ec jbreak (let jloop () (when (JR.send _it jm_hasNext_0)
                (let/ec jcontinue
            (set! _layer (JR.send _it jm_next_0))
            (set! _entry (JR.send (JR.get-field f_bodies this) jm_get_1 _layer))
            (when (and (= (JR.get-field f_seen _entry) (JR.get-field f_frame this)) (not (JR.send _layer jm_isDestroyed_0)))
                (begin
                (set! _anyType (JR.get-field f_gdObject _layer))
                (set! _moved (and (or (not (= (JR.get-field f_x _entry) (JR.send _anyType jm_X_0))) (not (= (JR.get-field f_y _entry) (JR.send _anyType jm_Y_0)))) (> (JR.send (JR.get-field f_eventForces _state) jm_speed_1 _layer) 0.0)))
                (when (or _moved (not (= (JR.get-field f_angle _entry) (JR.send _anyType jm_Angle_0))))
                    (begin
                    (set! _position (if _moved (JR.send this jm_center_1 _anyType) (JR.send (JR.get-field f_body _entry) jm_getPosition_0)))
                    (JR.send (JR.get-field f_body _entry) jm_setTransform_2 _position (JR.f32 (toRadians (JR.send _anyType jm_Angle_0))))
                    (JR.send (JR.get-field f_body _entry) jm_setAwake_1 #t)))))
            (when (or (not (= (JR.get-field f_seen _entry) (JR.get-field f_frame this))) (JR.send _layer jm_isDestroyed_0))
                (begin
                (set! _joints (JR.send (JR.send (JR.get-field f_joints this) jm_values_0) jm_iterator_0))
                (let/ec jbreak (let jloop () (when (JR.send _joints jm_hasNext_0)
                        (let/ec jcontinue
                    (set! _joint (JR.send _joints jm_next_0))
                    (when (or (eq? (JR.send _joint jm_getBodyB_0) (JR.get-field f_body _entry)) (eq? (JR.send _joint jm_getBodyA_0) (JR.get-field f_body _entry)))
                        (begin
                        (JR.send (JR.get-field f_drives this) jm_remove_1 _joint)
                        (JR.send _joints jm_remove_0)))) (jloop))))
                (JR.send (JR.get-field f_world this) jm_destroyBody_1 (JR.get-field f_body _entry))
                (JR.send _it jm_remove_0)
                (jcontinue (void))))
            (set! _config (JR.get-field f_config _entry))
            (when (> (JR.valueCall (JR.get-field f_activationName _config) 'jm_length_0) 0)
                (begin
                (set! _active (JR.send _state jm_enabled_2 _layer (JR.get-field f_activationName _config)))
                (when (not (eq? (JR.send (JR.get-field f_body _entry) jm_isActive_0) _active))
                    (begin
                    (when _active
                        (begin
                        (JR.send (JR.get-field f_body _entry) jm_setTransform_2 (JR.send this jm_center_1 (JR.get-field f_gdObject _layer)) (JR.f32 (toRadians (JR.send (JR.get-field f_gdObject _layer) jm_Angle_0))))
                        (JR.send (JR.get-field f_body _entry) jm_setAwake_1 #t)))
                    (JR.send (JR.get-field f_body _entry) jm_setActive_1 _active)))
                (when (not _active)
                    (begin
                    (when (> (JR.get-field f_dragId _entry) 0)
                        (begin
                        (JR.send this jm_remove_1 (JR.get-field f_dragId _entry))
                        (JR.set-field! f_dragId _entry 0)))
                    (JR.send (JR.get-field f_contacts _entry) jm_begin_1 (JR.get-field f_body _entry))
                    (jcontinue (void))))))
            (when (JR.get-field f_trackingContacts _entry)
                (begin
                (JR.send (JR.get-field f_contactQueries this) jm_add_1 _entry)))
            (when (not (JR.get-field f_draggable _config))
                (begin
                (jcontinue (void))))
            (when (and (and (= (JR.get-field f_dragId _entry) 0) (JR.get-field f_touchStarted _state)) (JR.send _state jm_pointerDown_1 (JR.get-field f_button _config)))
                (begin
                (JR.set-field! f_dragPointer _entry (JR.send _state jm_physicsPress_1 _layer))
                (when (not (= (JR.get-field f_dragPointer _entry) (GDInstructionState.jstatic_NO_PHYSICS_POINTER)))
                    (begin
                    (JR.set-field! f_dragId _entry (JR.send this jm_mouse_6 _layer (JR.send _state jm_physicsPointer_4 _layer (JR.get-field f_dragPointer _entry) #t #t) (JR.send _state jm_physicsPointer_4 _layer (JR.get-field f_dragPointer _entry) #t #f) (JR.get-field f_force _config) (JR.get-field f_frequency _config) (JR.get-field f_damping _config)))))))
            (when (> (JR.get-field f_dragId _entry) 0)
                (begin
                (if (and (JR.send _state jm_pointerDown_1 (JR.get-field f_button _config)) (JR.send _state jm_physicsHeld_1 (JR.get-field f_dragPointer _entry)))
                    (begin
                    (JR.send this jm_target_3 (JR.get-field f_dragId _entry) (JR.send _state jm_physicsPointer_4 _layer (JR.get-field f_dragPointer _entry) #f #t) (JR.send _state jm_physicsPointer_4 _layer (JR.get-field f_dragPointer _entry) #f #f)))
                    (begin
                    (JR.send this jm_remove_1 (JR.get-field f_dragId _entry))
                    (JR.set-field! f_dragId _entry 0)))))) (jloop))))
        (when (<= _elapsed 0)
            (begin
            (jreturn (void))))
        (when (= (JR.get-field f_rate this) 0.0)
            (begin
            (JR.send (JR.get-field f_world this) jm_clearForces_0)
            (jreturn (void))))
        (set! _seconds (JR.f32 (JR.idiv (* (min 100 _elapsed) (JR.get-field f_rate this)) 1000)))
        (let/ec jbreak (JR.forEach (JR.get-field f_contactQueries this) (lambda (_entry)
                (let/ec jcontinue
            (JR.send (JR.get-field f_contacts _entry) jm_begin_1 (JR.get-field f_body _entry))))))
        (set! _steps (min 60 (max 1 (JR.castIntegral 'INT (ceil (JR.f32 (* _seconds 60.0)))))))
        (begin
            (set! _frameIndex 0)
            (let/ec jbreak (let jloop () (when (< _frameIndex _steps)
                (let/ec jcontinue
            (when (not (JR.send (JR.get-field f_drives this) jm_isEmpty_0))
                (begin
                (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_drives this) jm_keySet_0) (lambda (_joint)
                        (let/ec jcontinue
                    (JR.send (JR.send (JR.get-field f_drives this) jm_get_1 _joint) jm_step_2 _joint (JR.f32 (JR.fdiv _seconds (JR.f32 _steps))))))))))
            (when (> _seconds 0.0)
                (begin
                (JR.set-field! f_inverseStep this (JR.f32 (JR.fdiv (JR.f32 _steps) _seconds)))))
            (JR.send (JR.get-field f_pool this) jm_step_4 (JR.get-field f_world this) (JR.f32 (JR.fdiv _seconds (JR.f32 _steps))) 8 4)
            (let/ec jbreak (JR.forEach (JR.get-field f_contactQueries this) (lambda (_entry)
                    (let/ec jcontinue
                (JR.send (JR.get-field f_contacts _entry) jm_sample_1 (JR.get-field f_body _entry)))))))
                (set! _frameIndex (JR.i32 (+ _frameIndex 1))) (jloop)))))
        (JR.send (JR.get-field f_world this) jm_clearForces_0)
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_bodies this) jm_keySet_0) (lambda (_layer)
                (let/ec jcontinue
            (set! _entry (JR.send (JR.get-field f_bodies this) jm_get_1 _layer))
            (when (or (not (JR.send (JR.get-field f_body _entry) jm_isActive_0)) (eq? (JR.send (JR.get-field f_body _entry) jm_getType_0) (BodyType.jstatic_STATIC)))
                (begin
                (jcontinue (void))))
            (set! _anyType (JR.get-field f_gdObject _layer))
            (set! _position (JR.send (JR.get-field f_body _entry) jm_getPosition_0))
            (JR.set-field! f_x _entry (JR.round JR.d2i (JR.f32 (- (JR.f32 (* (JR.get-field f_x _position) (JR.get-field f_scale this))) (JR.f32 (* (JR.f32 (JR.get-field f_width _anyType)) (JR.f32 0.5)))))))
            (JR.set-field! f_y _entry (JR.round JR.d2i (JR.f32 (- (JR.f32 (* (JR.get-field f_y _position) (JR.get-field f_scale this))) (JR.f32 (* (JR.f32 (JR.get-field f_height _anyType)) (JR.f32 0.5)))))))
            (JR.set-field! f_angle _entry (JR.castIntegral 'SHORT (JR.round JR.d2l (JR.frem (toDegrees (JR.send (JR.get-field f_body _entry) jm_getAngle_0)) 360.0))))
            (JR.send _layer jm_setPosition_3 (JR.get-field f_x _entry) (JR.get-field f_y _entry) (JR.send _layer jm_getZP_0))
            (when (not (= (JR.get-field f_angle _entry) (JR.send _anyType jm_Angle_0)))
                (begin
                (JR.send _anyType jm_setAngle_2 (JR.get-field f_angle _entry) _layer)))
            (JR.send _layer jm_updateGDObject_1 _elapsed)
            (JR.set-field! f_angle _entry (JR.send _anyType jm_Angle_0))))))
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_cameraTargets this) jm_keySet_0) (lambda (_camera)
                (let/ec jcontinue
            (set! _target (JR.send (JR.get-field f_cameraTargets this) jm_get_1 _camera))
            (when (and (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _target) (not (JR.send _target jm_isDestroyed_0)))
                (begin
                (set! _focus (JR.get-field f_gdObject _target))
                (set! _util (GDUtil.jm_getInstance_0))
                (JR.send _state jm_centerWorldView_3 _camera (JR.i32 (- (JR.i32 (+ (JR.send _focus jm_X_0) (JR.idiv (JR.get-field f_width _focus) 2))) (JR.idiv (JR.send _util jm_SceneWindowWidth_0) 2))) (JR.i32 (- (JR.i32 (+ (JR.send _focus jm_Y_0) (JR.idiv (JR.get-field f_height _focus) 2))) (JR.idiv (JR.send _util jm_SceneWindowHeight_0) 2))))))))))
        (JR.send (JR.get-field f_cameraTargets this) jm_clear_0))))))
(define (GDPhysicsWorld.jclassValue) GDPhysicsWorld%)
(JR.registerType "GDPhysicsWorld" GDPhysicsWorld%)

(define (GDPhysicsWorld.jinit_0 this)
    (set-field! f_pool this (GDPhysicsPool.jnew_0))
    (set-field! f_world this (World.jm_withPool_2 (Vec2.jm_of_2 0 (JR.f32 9.8)) (JR.get-field f_pool this)))
    (set-field! f_fixed this (JR.send (JR.get-field f_world this) jm_createBody_1 (BodyDef.jnew_0)))
    (set-field! f_bodies this (IdentityHashMap.jnew_0))
    (set-field! f_contactQueries this (ArrayList.jnew_0))
    (set-field! f_joints this (HashMap.jnew_0))
    (set-field! f_cameraTargets this (HashMap.jnew_0))
    (set-field! f_templates this (HashMap.jnew_0))
    
    (set-field! f_scale this 100.0)
    (set-field! f_rate this 1.0)
    
    (set-field! f_drives this (IdentityHashMap.jnew_0))
    (set-field! f_inverseStep this 60.0)
  (void))
(define (GDPhysicsWorld.jnew_0)
  (define this (new GDPhysicsWorld% [jclass "GDPhysicsWorld"]))
  (GDPhysicsWorld.jinit_0 this)
  this)

(define GDPhysicsWorld_Config%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPhysicsWorld_Config")
    (field [f_activationName JR.null])
    (field [f_body JR.null])
    (field [f_fixture JR.null])
    (field [f_anchors JR.null])
    (field [f_circle #f])
    (field [f_width 0.0])
    (field [f_height 0.0])
    (field [f_offsetX 0.0])
    (field [f_offsetY 0.0])
    (field [f_draggable #f])
    (field [f_button JR.null])
    (field [f_force 0.0])
    (field [f_frequency 0.0])
    (field [f_damping 0.0])))
(define (GDPhysicsWorld_Config.jclassValue) GDPhysicsWorld_Config%)
(JR.registerType "GDPhysicsWorld_Config" GDPhysicsWorld_Config%)

(define (GDPhysicsWorld_Config.jinit_0 this)
        (set-field! f_activationName this "")
        (set-field! f_body this (BodyDef.jnew_0))
        (set-field! f_fixture this (FixtureDef.jnew_0))
        (set-field! f_anchors this (HashMap.jnew_0))
        
        
        
        
        
        
        (set-field! f_button this "Left")
        
        
        
  (void))
(define (GDPhysicsWorld_Config.jnew_0)
  (define this (new GDPhysicsWorld_Config% [jclass "GDPhysicsWorld_Config"]))
  (GDPhysicsWorld_Config.jinit_0 this)
  this)


(define GDPhysicsWorld_Entry%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPhysicsWorld_Entry")
    (field [f_body JR.null])
    (field [f_config JR.null])
    (field [f_x 0])
    (field [f_y 0])
    (field [f_angle 0])
    (field [f_seen 0])
    (field [f_dragId 0])
    (field [f_dragPointer 0])
    (field [f_trackingContacts #f])
    (field [f_contacts JR.null])))
(define (GDPhysicsWorld_Entry.jclassValue) GDPhysicsWorld_Entry%)
(JR.registerType "GDPhysicsWorld_Entry" GDPhysicsWorld_Entry%)

(define (GDPhysicsWorld_Entry.jinit_3 this _body _config _anyType)
        
        
        
        
        
        
        
        (set-field! f_dragPointer this (GDInstructionState.jstatic_NO_PHYSICS_POINTER))
        
        (set-field! f_contacts this (GDPhysicsContacts.jnew_0))
    (let ()
      (let/ec jreturn
            (JR.set-field! f_body this _body)
            (JR.set-field! f_config this _config)
            (JR.set-field! f_x this (JR.send _anyType jm_X_0))
            (JR.set-field! f_y this (JR.send _anyType jm_Y_0))
            (JR.set-field! f_angle this (JR.send _anyType jm_Angle_0)))))
(define (GDPhysicsWorld_Entry.jnew_3 _body _config _anyType)
  (define this (new GDPhysicsWorld_Entry% [jclass "GDPhysicsWorld_Entry"]))
  (GDPhysicsWorld_Entry.jinit_3 this _body _config _anyType)
  this)


; collision filtering, while a bounded impulse follows the requested relative pose.
(define GDPhysicsWorld_Drive%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPhysicsWorld_Drive")
    (field [f_offset JR.null])
    (field [f_angle 0.0])
    (field [f_force 0.0])
    (field [f_torque 0.0])
    (field [f_correction 0.0])
    (define/public (jm_step_2 _joint _dt)
    (let ([_a JR.null][_b JR.null][_target JR.null][_error JR.null][_desired JR.null][_speed JR.null][_arm JR.null][_inverse JR.null][_impulse JR.null][_angularInverse JR.null][_delta JR.null][_required JR.null])
      (let/ec jreturn
            (set! _a (JR.send _joint jm_getBodyA_0))
            (set! _b (JR.send _joint jm_getBodyB_0))
            (set! _target (JR.send _a jm_getWorldPoint_1 (JR.get-field f_offset this)))
            (set! _error (JR.send _target jm_sub_1 (JR.send _b jm_getPosition_0)))
            (set! _desired (JR.send (JR.send (JR.send _error jm_mulLocal_1 (JR.f32 (JR.fdiv (JR.get-field f_correction this) _dt))) jm_addLocal_1 (JR.send _a jm_getLinearVelocityFromWorldPoint_1 _target)) jm_subLocal_1 (JR.send _b jm_getLinearVelocity_0)))
            (set! _speed (JR.send _desired jm_normalize_0))
            (set! _arm (Vec2.jm_cross_2 (JR.send _target jm_sub_1 (JR.send _a jm_getWorldCenter_0)) _desired))
            (set! _inverse (JR.f32 (+ (JR.f32 (+ (JR.get-field f_m_invMass _a) (JR.get-field f_m_invMass _b))) (JR.f32 (* (JR.f32 (* _arm _arm)) (JR.get-field f_m_invI _a))))))
            (when (and (> _inverse 0.0) (> _speed 0.0))
                (begin
                (set! _impulse (JR.send _desired jm_mulLocal_1 (min (* (JR.get-field f_force this) _dt) (JR.f32 (JR.fdiv _speed _inverse)))))
                (JR.send _b jm_applyLinearImpulse_2 _impulse (JR.send _b jm_getWorldCenter_0))
                (JR.send _a jm_applyLinearImpulse_2 (JR.send _impulse jm_negate_0) _target)))
            (set! _angularInverse (JR.f32 (+ (JR.get-field f_m_invI _a) (JR.get-field f_m_invI _b))))
            (when (> _angularInverse 0.0)
                (begin
                (set! _delta (- (+ (JR.send _a jm_getAngle_0) (JR.get-field f_angle this)) (JR.send _b jm_getAngle_0)))
                (set! _required (JR.f32 (JR.fdiv (JR.f32 (- (JR.f32 (+ (JR.f32 (JR.fdiv (JR.f32 (* _delta (JR.get-field f_correction this))) _dt)) (JR.send _a jm_getAngularVelocity_0))) (JR.send _b jm_getAngularVelocity_0))) _angularInverse)))
                (set! _impulse (max (JR.f32 (* (- (JR.get-field f_torque this)) _dt)) (min (JR.f32 (* (JR.get-field f_torque this) _dt)) _required)))
                (JR.send _b jm_applyAngularImpulse_1 _impulse)
                (JR.send _a jm_applyAngularImpulse_1 (JR.i32 (- _impulse))))))))))
(define (GDPhysicsWorld_Drive.jclassValue) GDPhysicsWorld_Drive%)
(JR.registerType "GDPhysicsWorld_Drive" GDPhysicsWorld_Drive%)

(define (GDPhysicsWorld_Drive.jinit_2 this _data _scale)
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_offset this (Vec2.jm_of_2 (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 3)) _scale)) (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 4)) _scale))))
            (JR.set-field! f_angle this (JR.f32 (toRadians (JR.send _data jm_n_1 5))))
            (JR.set-field! f_force this (JR.f32 (max 0 (JR.send _data jm_n_1 6))))
            (JR.set-field! f_torque this (JR.f32 (max 0 (JR.send _data jm_n_1 7))))
            (JR.set-field! f_correction this (if (= (JR.valueCall (JR.send _data jm_p_1 8) 'jm_length_0) 0) (JR.f32 0.3) (JR.f32 (max 0 (min 1 (JR.send _data jm_n_1 8)))))))))
(define (GDPhysicsWorld_Drive.jnew_2 _data _scale)
  (define this (new GDPhysicsWorld_Drive% [jclass "GDPhysicsWorld_Drive"]))
  (GDPhysicsWorld_Drive.jinit_2 this _data _scale)
  this)




