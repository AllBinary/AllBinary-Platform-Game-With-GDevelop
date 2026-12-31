;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; One Box2D world per active scene. Only layouts with Physics2 request this class. 
(defclass GDPhysicsWorld (JObject)
  ((f_pool :initform nil)
   (f_world :initform nil)
   (f_fixed :initform nil)
   (f_bodies :initform nil)
   (f_contactQueries :initform nil)
   (f_joints :initform nil)
   (f_cameraTargets :initform nil)
   (f_templates :initform nil)
   (f_sequence :initform 0)
   (f_scale :initform 0.0f0)
   (f_rate :initform 0.0d0)
   (f_frame :initform 0)
   (f_drives :initform nil)
   (f_inverseStep :initform 0.0f0)))

(defclass GDPhysicsWorld_Config (JObject)
  ((f_activationName :initform nil)
   (f_body :initform nil)
   (f_fixture :initform nil)
   (f_anchors :initform nil)
   (f_circle :initform nil)
   (f_width :initform 0.0d0)
   (f_height :initform 0.0d0)
   (f_offsetX :initform 0.0d0)
   (f_offsetY :initform 0.0d0)
   (f_draggable :initform nil)
   (f_button :initform nil)
   (f_force :initform 0.0d0)
   (f_frequency :initform 0.0d0)
   (f_damping :initform 0.0d0)))

(defun GDPhysicsWorld_Config.jnew_0 ()
  (let ((this (make-instance 'GDPhysicsWorld_Config)))
    (JR.rememberOuter this)
    (GDPhysicsWorld_Config.jinit_0 this)
    this))

(defun GDPhysicsWorld_Config.jinit_0 (this)
        (setf (slot-value this 'f_activationName) "")
        (setf (slot-value this 'f_body) (BodyDef.jnew_0))
        (setf (slot-value this 'f_fixture) (FixtureDef.jnew_0))
        (setf (slot-value this 'f_anchors) (HashMap.jnew_0))
        
        
        
        
        
        
        (setf (slot-value this 'f_button) "Left")
        
        
        
  this)


(defclass GDPhysicsWorld_Entry (JObject)
  ((f_body :initform nil)
   (f_config :initform nil)
   (f_x :initform 0)
   (f_y :initform 0)
   (f_angle :initform 0)
   (f_seen :initform 0)
   (f_dragId :initform 0)
   (f_dragPointer :initform 0)
   (f_trackingContacts :initform nil)
   (f_contacts :initform nil)))

        
(defun GDPhysicsWorld_Entry.jnew_3 (_body _config _anyType)
  (declare (ignorable _body _config _anyType))
  (let ((this (make-instance 'GDPhysicsWorld_Entry)))
    (JR.rememberOuter this)
    (GDPhysicsWorld_Entry.jinit_3 this _body _config _anyType)
    this))

(defun GDPhysicsWorld_Entry.jinit_3 (this _body _config _anyType)
  (declare (ignorable this _body _config _anyType))
        
        
        
        
        
        
        
        (setf (slot-value this 'f_dragPointer) (GDInstructionState.jstatic_NO_PHYSICS_POINTER))
        
        (setf (slot-value this 'f_contacts) (GDPhysicsContacts.jnew_0))
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_body) _body)
            (setf (JR.lexicalField this 'f_config) _config)
            (setf (JR.lexicalField this 'f_x) (jm_X_0 _anyType))
            (setf (JR.lexicalField this 'f_y) (jm_Y_0 _anyType))
            (setf (JR.lexicalField this 'f_angle) (jm_Angle_0 _anyType))))
  this)


; collision filtering, while a bounded impulse follows the requested relative pose.
(defclass GDPhysicsWorld_Drive (JObject)
  ((f_offset :initform nil)
   (f_angle :initform 0.0f0)
   (f_force :initform 0.0f0)
   (f_torque :initform 0.0f0)
   (f_correction :initform 0.0f0)))

        
(defun GDPhysicsWorld_Drive.jnew_2 (_data _scale)
  (declare (ignorable _data _scale))
  (let ((this (make-instance 'GDPhysicsWorld_Drive)))
    (JR.rememberOuter this)
    (GDPhysicsWorld_Drive.jinit_2 this _data _scale)
    this))

(defun GDPhysicsWorld_Drive.jinit_2 (this _data _scale)
  (declare (ignorable this _data _scale))
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_offset) (Vec2.jm_of_2 (/ (coerce (jm_n_1 _data 3) 'single-float) _scale) (/ (coerce (jm_n_1 _data 4) 'single-float) _scale)))
            (setf (JR.lexicalField this 'f_angle) (coerce (JR.toRadians (jm_n_1 _data 5)) 'single-float))
            (setf (JR.lexicalField this 'f_force) (coerce (max 0 (jm_n_1 _data 6)) 'single-float))
            (setf (JR.lexicalField this 'f_torque) (coerce (max 0 (jm_n_1 _data 7)) 'single-float))
            (setf (JR.lexicalField this 'f_correction) (if (= (jm_length_0 (jm_p_1 _data 8)) 0) 0.3f0 (coerce (max 0 (min 1 (jm_n_1 _data 8))) 'single-float)))))
  this)

        
(unless (fboundp 'jm_step_2) (defgeneric jm_step_2 (this p1 p2)))
(defmethod jm_step_2 ((this GDPhysicsWorld_Drive) _joint _dt)
  (declare (ignorable this _joint _dt))
  (let (_a _b _target _error _desired _speed _arm _inverse _impulse _angularInverse _delta _required)
  (declare (ignorable _a _b _target _error _desired _speed _arm _inverse _impulse _angularInverse _delta _required))
    (block jreturn
            (setf _a (jm_getBodyA_0 _joint))
            (setf _b (jm_getBodyB_0 _joint))
            (setf _target (jm_getWorldPoint_1 _a (JR.lexicalField this 'f_offset)))
            (setf _error (jm_sub_1 _target (jm_getPosition_0 _b)))
            (setf _desired (jm_subLocal_1 (jm_addLocal_1 (jm_mulLocal_1 _error (/ (JR.lexicalField this 'f_correction) _dt)) (jm_getLinearVelocityFromWorldPoint_1 _a _target)) (jm_getLinearVelocity_0 _b)))
            (setf _speed (jm_normalize_0 _desired))
            (setf _arm (Vec2.jm_cross_2 (jm_sub_1 _target (jm_getWorldCenter_0 _a)) _desired))
            (setf _inverse (+ (+ (slot-value _a 'f_m_invMass) (slot-value _b 'f_m_invMass)) (* (* _arm _arm) (slot-value _a 'f_m_invI))))
            (if (and (> _inverse 0.0f0) (> _speed 0.0f0))
                (progn
                (setf _impulse (jm_mulLocal_1 _desired (min (* (JR.lexicalField this 'f_force) _dt) (/ _speed _inverse))))
                (jm_applyLinearImpulse_2 _b _impulse (jm_getWorldCenter_0 _b))
                (jm_applyLinearImpulse_2 _a (jm_negate_0 _impulse) _target)))
            (setf _angularInverse (+ (slot-value _a 'f_m_invI) (slot-value _b 'f_m_invI)))
            (if (> _angularInverse 0.0f0)
                (progn
                (setf _delta (- (+ (jm_getAngle_0 _a) (JR.lexicalField this 'f_angle)) (jm_getAngle_0 _b)))
                (setf _required (/ (- (+ (/ (* _delta (JR.lexicalField this 'f_correction)) _dt) (jm_getAngularVelocity_0 _a)) (jm_getAngularVelocity_0 _b)) _angularInverse))
                (setf _impulse (max (* (- (JR.lexicalField this 'f_torque)) _dt) (min (* (JR.lexicalField this 'f_torque) _dt) _required)))
                (jm_applyAngularImpulse_1 _b _impulse)
                (jm_applyAngularImpulse_1 _a (JR.i32 (- _impulse))))))))


(defun GDPhysicsWorld.jnew_0 ()
  (let ((this (make-instance 'GDPhysicsWorld)))
    (GDPhysicsWorld.jinit_0 this)
    this))

(defun GDPhysicsWorld.jinit_0 (this)
    (setf (slot-value this 'f_pool) (GDPhysicsPool.jnew_0))
    (setf (slot-value this 'f_world) (World.jm_withPool_2 (Vec2.jm_of_2 0 9.8f0) (JR.lexicalField this 'f_pool)))
    (setf (slot-value this 'f_fixed) (jm_createBody_1 (JR.lexicalField this 'f_world) (BodyDef.jnew_0)))
    (setf (slot-value this 'f_bodies) (IdentityHashMap.jnew_0))
    (setf (slot-value this 'f_contactQueries) (ArrayList.jnew_0))
    (setf (slot-value this 'f_joints) (HashMap.jnew_0))
    (setf (slot-value this 'f_cameraTargets) (HashMap.jnew_0))
    (setf (slot-value this 'f_templates) (HashMap.jnew_0))
    
    (setf (slot-value this 'f_scale) 100.0f0)
    (setf (slot-value this 'f_rate) 1.0d0)
    
    (setf (slot-value this 'f_drives) (IdentityHashMap.jnew_0))
    (setf (slot-value this 'f_inverseStep) 60.0f0)
  this)

    
(unless (fboundp 'jm_followCamera_2) (defgeneric jm_followCamera_2 (this p1 p2)))
(defmethod jm_followCamera_2 ((this GDPhysicsWorld) _name _layer)
  (declare (ignorable this _name _layer))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_cameraTargets) _name _layer))))

    
(unless (fboundp 'jm_timeScale_0) (defgeneric jm_timeScale_0 (this)))
(defmethod jm_timeScale_0 ((this GDPhysicsWorld))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_rate)))))

    
(unless (fboundp 'jm_timeScale_1) (defgeneric jm_timeScale_1 (this p1)))
(defmethod jm_timeScale_1 ((this GDPhysicsWorld) _rate)
  (declare (ignorable this _rate))
  (let ()
    (block jreturn
        (if (>= _rate 0.0d0)
            (progn
            (setf (JR.lexicalField this 'f_rate) _rate))))))

    
(unless (fboundp 'jm_gravity_2) (defgeneric jm_gravity_2 (this p1 p2)))
(defmethod jm_gravity_2 ((this GDPhysicsWorld) _x _y)
  (declare (ignorable this _x _y))
  (let (_entry)
  (declare (ignorable _entry))
    (block jreturn
        (jm_setGravity_1 (JR.lexicalField this 'f_world) (Vec2.jm_of_2 (coerce _x 'single-float) (coerce _y 'single-float)))
        (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_bodies))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_entry (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_setAwake_1 (slot-value _entry 'f_body) t)))))))))

    
(unless (fboundp 'jm_ready_0) (defgeneric jm_ready_0 (this)))
(defmethod jm_ready_0 ((this GDPhysicsWorld))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (> (JR.lexicalField this 'f_frame) 0)))))

    
(unless (fboundp 'jm_restorePlacement_1) (defgeneric jm_restorePlacement_1 (this p1)))
(defmethod jm_restorePlacement_1 ((this GDPhysicsWorld) _layer)
  (declare (ignorable this _layer))
  (let (_entry _anyType)
  (declare (ignorable _entry _anyType))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer))
            (progn
            (return-from jreturn)))
        (setf _entry (jm_get_1 (JR.lexicalField this 'f_bodies) _layer))
        (setf _anyType (slot-value _layer 'f_gdObject))
        (setf (slot-value _entry 'f_x) (jm_X_0 _anyType))
        (setf (slot-value _entry 'f_y) (jm_Y_0 _anyType))
        (setf (slot-value _entry 'f_angle) (jm_Angle_0 _anyType))
        (jm_setTransform_2 (slot-value _entry 'f_body) (jm_center_1 this _anyType) (coerce (JR.toRadians (slot-value _entry 'f_angle)) 'single-float))
        (jm_setLinearVelocity_1 (slot-value _entry 'f_body) (Vec2.jnew_0))
        (jm_setAngularVelocity_1 (slot-value _entry 'f_body) 0)
        (jm_setAwake_1 (slot-value _entry 'f_body) t))))

    
(unless (fboundp 'jm_begin_3) (defgeneric jm_begin_3 (this p1 p2 p3)))
(defmethod jm_begin_3 ((this GDPhysicsWorld) _scale _gravityX _gravityY)
  (declare (ignorable this _scale _gravityX _gravityY))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_cameraTargets))
        (if (= (JR.lexicalField this 'f_frame) 0)
            (progn
            (setf (JR.lexicalField this 'f_scale) (if (> _scale 0.0d0) (coerce _scale 'single-float) 100))
            (jm_setGravity_1 (JR.lexicalField this 'f_world) (Vec2.jm_of_2 (coerce _gravityX 'single-float) (coerce _gravityY 'single-float)))
            (jm_setAutoClearForces_1 (JR.lexicalField this 'f_world) nil)))
        (setf (JR.lexicalField this 'f_frame) (JR.i32 (+ (JR.lexicalField this 'f_frame) 1))))))

    
(unless (fboundp 'jm_bind_24) (defgeneric jm_bind_24 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24)))
(defmethod jm_bind_24 ((this GDPhysicsWorld) _layers _name _bodyType _shape _width _height _offsetX _offsetY _density _friction _restitution _gravityScale _linearDamping _angularDamping _fixedRotation _bullet _canSleep _category _mask _draggable _button _force _frequency _damping)
  (declare (ignorable this _layers _name _bodyType _shape _width _height _offsetX _offsetY _density _friction _restitution _gravityScale _linearDamping _angularDamping _fixedRotation _bullet _canSleep _category _mask _draggable _button _force _frequency _damping))
  (let (_config _layer _entry _anyType _i)
  (declare (ignorable _config _layer _entry _anyType _i))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_templates) _name))
            (progn
            (setf _config (let ((*JR.enclosingInstance* this)) (GDPhysicsWorld_Config.jnew_0)))
            (setf (slot-value (slot-value _config 'f_body) 'f_type) (if (equal "Static" _bodyType) (BodyType.jstatic_STATIC) (if (equal "Kinematic" _bodyType) (BodyType.jstatic_KINEMATIC) (BodyType.jstatic_DYNAMIC))))
            (setf (slot-value (slot-value _config 'f_body) 'f_bullet) _bullet)
            (setf (slot-value (slot-value _config 'f_body) 'f_fixedRotation) _fixedRotation)
            (setf (slot-value (slot-value _config 'f_body) 'f_allowSleep) _canSleep)
            (setf (slot-value (slot-value _config 'f_body) 'f_gravityScale) (coerce _gravityScale 'single-float))
            (setf (slot-value (slot-value _config 'f_body) 'f_linearDamping) (coerce _linearDamping 'single-float))
            (setf (slot-value (slot-value _config 'f_body) 'f_angularDamping) (coerce _angularDamping 'single-float))
            (setf (slot-value (slot-value (slot-value _config 'f_fixture) 'f_filter) 'f_categoryBits) _category)
            (setf (slot-value (slot-value (slot-value _config 'f_fixture) 'f_filter) 'f_maskBits) _mask)
            (setf (slot-value (slot-value _config 'f_fixture) 'f_density) (coerce (max 0 _density) 'single-float))
            (setf (slot-value (slot-value _config 'f_fixture) 'f_friction) (coerce (max 0 _friction) 'single-float))
            (setf (slot-value (slot-value _config 'f_fixture) 'f_restitution) (coerce (max 0 _restitution) 'single-float))
            (setf (slot-value _config 'f_circle) (equal "Circle" _shape))
            (setf (slot-value _config 'f_width) _width)
            (setf (slot-value _config 'f_height) _height)
            (setf (slot-value _config 'f_offsetX) _offsetX)
            (setf (slot-value _config 'f_offsetY) _offsetY)
            (setf (slot-value _config 'f_draggable) _draggable)
            (setf (slot-value _config 'f_button) _button)
            (setf (slot-value _config 'f_force) _force)
            (setf (slot-value _config 'f_frequency) _frequency)
            (setf (slot-value _config 'f_damping) _damping)
            (jm_put_2 (JR.lexicalField this 'f_templates) _name _config)))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _layers)) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (if (jm_isDestroyed_0 _layer)
                (progn
                (return-from jcontinue)))
            (setf _entry (jm_attach_2 this _layer _name))
            (setf _anyType (slot-value _layer 'f_gdObject))
            (setf (slot-value _entry 'f_seen) (JR.lexicalField this 'f_frame))
            (if (or (or (not (eq (slot-value _entry 'f_x) (jm_X_0 _anyType))) (not (eq (slot-value _entry 'f_y) (jm_Y_0 _anyType)))) (not (eq (slot-value _entry 'f_angle) (jm_Angle_0 _anyType))))
                (progn
                (jm_setTransform_2 (slot-value _entry 'f_body) (jm_center_1 this _anyType) (coerce (JR.toRadians (jm_Angle_0 _anyType)) 'single-float))
                (jm_setAwake_1 (slot-value _entry 'f_body) t))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_configureActivation_2) (defgeneric jm_configureActivation_2 (this p1 p2)))
(defmethod jm_configureActivation_2 ((this GDPhysicsWorld) _anyType _behavior)
  (declare (ignorable this _anyType _behavior))
  (let ()
    (block jreturn
        (setf (slot-value (jm_get_1 (JR.lexicalField this 'f_templates) _anyType) 'f_activationName) _behavior))))

    
(unless (fboundp 'jm_anchor_4) (defgeneric jm_anchor_4 (this p1 p2 p3 p4)))
(defmethod jm_anchor_4 ((this GDPhysicsWorld) _anyType _point _x _y)
  (declare (ignorable this _anyType _point _x _y))
  (let ()
    (block jreturn
        (if (= (JR.lexicalField this 'f_frame) 1)
            (progn
            (jm_put_2 (slot-value (jm_get_1 (JR.lexicalField this 'f_templates) _anyType) 'f_anchors) _point (Vec2.jm_of_2 (coerce _x 'single-float) (coerce _y 'single-float))))))))

    
(unless (fboundp 'jm_hasAnchor_2) (defgeneric jm_hasAnchor_2 (this p1 p2)))
(defmethod jm_hasAnchor_2 ((this GDPhysicsWorld) _layer _name)
  (declare (ignorable this _layer _name))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer) (or (or (jm_containsKey_1 (slot-value (slot-value (jm_get_1 (JR.lexicalField this 'f_bodies) _layer) 'f_config) 'f_anchors) _name) (JR.equalsIgnoreCase "Centre" _name)) (JR.equalsIgnoreCase "Center" _name)))))))

    
(unless (fboundp 'jm_anchorValue_3) (defgeneric jm_anchorValue_3 (this p1 p2 p3)))
(defmethod jm_anchorValue_3 ((this GDPhysicsWorld) _layer _name _horizontal)
  (declare (ignorable this _layer _name _horizontal))
  (let (_entry _anyType _point _local _worldPoint)
  (declare (ignorable _entry _anyType _point _local _worldPoint))
    (block jreturn
        (setf _entry (jm_get_1 (JR.lexicalField this 'f_bodies) _layer))
        (setf _anyType (slot-value _layer 'f_gdObject))
        (if (not (jm_containsKey_1 (slot-value (slot-value _entry 'f_config) 'f_anchors) _name))
            (progn
            (return-from jreturn (coerce (if _horizontal (jm_CenterX_0 _anyType) (jm_CenterY_0 _anyType)) 'double-float))))
        (setf _point (jm_get_1 (slot-value (slot-value _entry 'f_config) 'f_anchors) _name))
        (setf _local (jm_point_2 this (- (* (slot-value _point 'f_x) (abs (slot-value _anyType 'f_scaleX))) (* (coerce (slot-value _anyType 'f_width) 'double-float) 0.5d0)) (- (* (slot-value _point 'f_y) (abs (slot-value _anyType 'f_scaleY))) (* (coerce (slot-value _anyType 'f_height) 'double-float) 0.5d0))))
        (setf _worldPoint (jm_getWorldPoint_1 (slot-value _entry 'f_body) _local))
        (return-from jreturn (coerce (* (JR.lexicalField this 'f_scale) (if _horizontal (slot-value _worldPoint 'f_x) (slot-value _worldPoint 'f_y))) 'double-float)))))

    
(unless (fboundp 'jm_point_2) (defgeneric jm_point_2 (this p1 p2)))
(defmethod jm_point_2 ((this GDPhysicsWorld) _x _y)
  (declare (ignorable this _x _y))
  (let ()
    (block jreturn
        (return-from jreturn (Vec2.jm_of_2 (coerce (/ _x (coerce (JR.lexicalField this 'f_scale) 'double-float)) 'single-float) (coerce (/ _y (coerce (JR.lexicalField this 'f_scale) 'double-float)) 'single-float))))))

    
(unless (fboundp 'jm_center_1) (defgeneric jm_center_1 (this p1)))
(defmethod jm_center_1 ((this GDPhysicsWorld) _anyType)
  (declare (ignorable this _anyType))
  (let ()
    (block jreturn
        (return-from jreturn (jm_point_2 this (+ (coerce (jm_X_0 _anyType) 'double-float) (* (coerce (slot-value _anyType 'f_width) 'double-float) 0.5d0)) (+ (coerce (jm_Y_0 _anyType) 'double-float) (* (coerce (slot-value _anyType 'f_height) 'double-float) 0.5d0)))))))

    
(unless (fboundp 'jm_attach_2) (defgeneric jm_attach_2 (this p1 p2)))
(defmethod jm_attach_2 ((this GDPhysicsWorld) _layer _name)
  (declare (ignorable this _layer _name))
  (let (_config _anyType _body _rectangle _w _h _circle _radius _entry)
  (declare (ignorable _config _anyType _body _rectangle _w _h _circle _radius _entry))
    (block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer)
            (progn
            (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_bodies) _layer))))
        (setf _config (jm_get_1 (JR.lexicalField this 'f_templates) _name))
        (if (null _config)
            (progn
            (JR.throw (JR.newException "IllegalStateException" (JR.concat "Missing Physics2 definition " _name)))))
        (setf _anyType (slot-value _layer 'f_gdObject))
        (jm_set_1 (slot-value (slot-value _config 'f_body) 'f_position) (jm_center_1 this _anyType))
        (setf (slot-value (slot-value _config 'f_body) 'f_angle) (coerce (JR.toRadians (jm_Angle_0 _anyType)) 'single-float))
        (setf _body (jm_createBody_1 (JR.lexicalField this 'f_world) (slot-value _config 'f_body)))
        (if (slot-value _config 'f_circle)
            (progn
            (setf _circle (CircleShape.jnew_0))
            (jm_set_1 (slot-value _circle 'f_m_p) (jm_point_2 this (slot-value _config 'f_offsetX) (slot-value _config 'f_offsetY)))
            (setf _radius (if (> (slot-value _config 'f_width) 0) (slot-value _config 'f_width) (* (coerce (JR.i32 (+ (slot-value _anyType 'f_width) (slot-value _anyType 'f_height))) 'double-float) 0.25d0)))
            (setf (slot-value _circle 'f_m_radius) (coerce (/ (max 0.1d0 _radius) (JR.lexicalField this 'f_scale)) 'single-float))
            (setf (slot-value (slot-value _config 'f_fixture) 'f_shape) _circle))
            (progn
            (setf _rectangle (PolygonShape.jnew_0))
            (setf _w (if (> (slot-value _config 'f_width) 0) (slot-value _config 'f_width) (slot-value _anyType 'f_width)))
            (setf _h (if (> (slot-value _config 'f_height) 0) (slot-value _config 'f_height) (slot-value _anyType 'f_height)))
            (jm_setAsOrientedBox_4 _rectangle (coerce (/ (* (max 0.1d0 _w) 0.5d0) (JR.lexicalField this 'f_scale)) 'single-float) (coerce (/ (* (max 0.1d0 _h) 0.5d0) (JR.lexicalField this 'f_scale)) 'single-float) (jm_point_2 this (slot-value _config 'f_offsetX) (slot-value _config 'f_offsetY)) 0)
            (setf (slot-value (slot-value _config 'f_fixture) 'f_shape) _rectangle)))
        (jm_createFixture_1 _body (slot-value _config 'f_fixture))
        (setf _entry (let ((*JR.enclosingInstance* this)) (GDPhysicsWorld_Entry.jnew_3 _body _config _anyType)))
        (setf (slot-value _entry 'f_seen) (JR.lexicalField this 'f_frame))
        (jm_put_2 (JR.lexicalField this 'f_bodies) _layer _entry)
        (return-from jreturn _entry))))

    
(unless (fboundp 'jm_connect_4) (defgeneric jm_connect_4 (this p1 p2 p3 p4)))
(defmethod jm_connect_4 ((this GDPhysicsWorld) _type _first _second _data)
  (declare (ignorable this _type _first _second _data))
  (let (_a _b _link _drive _handle)
  (declare (ignorable _a _b _link _drive _handle))
    (block jreturn
        (if (eq _first _second)
            (progn
            (return-from jreturn 0)))
        (setf _a (jm_body_1 this _first))
        (setf _b (jm_body_1 this _second))
        (if (equal _type "Physics2::AddMotorJoint")
            (progn
            (setf _link (FrictionJointDef.jnew_0))
            (setf (slot-value _link 'f_bodyA) _a)
            (setf (slot-value _link 'f_bodyB) _b)
            (setf (slot-value _link 'f_collideConnected) (GDPhysicsJoints.jm_enabled_1 (jm_p_1 _data 9)))
            (setf _drive (let ((*JR.enclosingInstance* this)) (GDPhysicsWorld_Drive.jnew_2 _data (JR.lexicalField this 'f_scale))))
            (setf _handle (jm_createJoint_1 (JR.lexicalField this 'f_world) _link))
            (jm_put_2 (JR.lexicalField this 'f_drives) _handle _drive)
            (return-from jreturn (jm_add_1 this _handle))))
        (return-from jreturn (jm_add_1 this (jm_createJoint_1 (JR.lexicalField this 'f_world) (GDPhysicsJoints.jm_create_5 _type _a _b _data (JR.lexicalField this 'f_scale))))))))

    
(unless (fboundp 'jm_gear_1) (defgeneric jm_gear_1 (this p1)))
(defmethod jm_gear_1 ((this GDPhysicsWorld) _data)
  (declare (ignorable this _data))
  (let (_first _second _gear)
  (declare (ignorable _first _second _gear))
    (block jreturn
        (setf _first (jm_get_1 (JR.lexicalField this 'f_joints) (JR.i32 (jm_n_1 _data 2))))
        (setf _second (jm_get_1 (JR.lexicalField this 'f_joints) (JR.i32 (jm_n_1 _data 3))))
        (if (or (or (eq _first _second) (not (or (typep _first 'RevoluteJoint) (typep _first 'PrismaticJoint)))) (not (or (typep _second 'RevoluteJoint) (typep _second 'PrismaticJoint))))
            (progn
            (return-from jreturn 0)))
        (setf _gear (GearJointDef.jnew_0))
        (setf (slot-value _gear 'f_joint1) _first)
        (setf (slot-value _gear 'f_joint2) _second)
        (setf (slot-value _gear 'f_bodyA) (jm_getBodyB_0 _first))
        (setf (slot-value _gear 'f_bodyB) (jm_getBodyB_0 _second))
        (setf (slot-value _gear 'f_ratio) (if (= (jm_length_0 (jm_p_1 _data 4)) 0) 1 (coerce (jm_n_1 _data 4) 'single-float)))
        (setf (slot-value _gear 'f_collideConnected) (GDPhysicsJoints.jm_enabled_1 (jm_p_1 _data 5)))
        (return-from jreturn (jm_add_1 this (jm_createJoint_1 (JR.lexicalField this 'f_world) _gear))))))

    
(unless (fboundp 'jm_sleeping_1) (defgeneric jm_sleeping_1 (this p1)))
(defmethod jm_sleeping_1 ((this GDPhysicsWorld) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer) (not (jm_isAwake_0 (jm_body_1 this _layer))))))))

    
(unless (fboundp 'jm_firstJointBody_2) (defgeneric jm_firstJointBody_2 (this p1 p2)))
(defmethod jm_firstJointBody_2 ((this GDPhysicsWorld) _layer _id)
  (declare (ignorable this _layer _id))
  (let ()
    (block jreturn
        (return-from jreturn (and (and (jm_containsKey_1 (JR.lexicalField this 'f_joints) _id) (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer)) (eq (jm_getBodyA_0 (jm_get_1 (JR.lexicalField this 'f_joints) _id)) (jm_body_1 this _layer)))))))

    
(unless (fboundp 'jm_changeGravityY_1) (defgeneric jm_changeGravityY_1 (this p1)))
(defmethod jm_changeGravityY_1 ((this GDPhysicsWorld) _data)
  (declare (ignorable this _data))
  (let ()
    (block jreturn
        (jm_gravity_2 this (slot-value (jm_getGravity_0 (JR.lexicalField this 'f_world)) 'f_x) (jm_speedValue_2 _data (slot-value (jm_getGravity_0 (JR.lexicalField this 'f_world)) 'f_y) 2)))))

    
(unless (fboundp 'jm_jointValue_2) (defgeneric jm_jointValue_2 (this p1 p2)))
(defmethod jm_jointValue_2 ((this GDPhysicsWorld) _property _id)
  (declare (ignorable this _property _id))
  (let (_joint _drive)
  (declare (ignorable _joint _drive))
    (block jreturn
        (setf _joint (jm_get_1 (JR.lexicalField this 'f_joints) _id))
        (if (jm_containsKey_1 (JR.lexicalField this 'f_drives) _joint)
            (progn
            (setf _drive (jm_get_1 (JR.lexicalField this 'f_drives) _joint))
            (if (equal "MotorJointOffsetX" _property)
                (progn
                (return-from jreturn (* (slot-value (slot-value _drive 'f_offset) 'f_x) (JR.lexicalField this 'f_scale)))))
            (if (equal "MotorJointOffsetY" _property)
                (progn
                (return-from jreturn (* (slot-value (slot-value _drive 'f_offset) 'f_y) (JR.lexicalField this 'f_scale)))))
            (if (equal "MotorJointAngularOffset" _property)
                (progn
                (return-from jreturn (JR.toDegrees (slot-value _drive 'f_angle)))))
            (if (equal "MotorJointMaxForce" _property)
                (progn
                (return-from jreturn (slot-value _drive 'f_force))))
            (if (equal "MotorJointMaxTorque" _property)
                (progn
                (return-from jreturn (slot-value _drive 'f_torque))))
            (if (equal "MotorJointCorrectionFactor" _property)
                (progn
                (return-from jreturn (slot-value _drive 'f_correction))))
            (return-from jreturn 0.0d0)))
        (return-from jreturn (GDPhysicsJointSettings.jm_read_5 (JR.lexicalField this 'f_joints) _joint _property (JR.lexicalField this 'f_scale) (JR.lexicalField this 'f_inverseStep))))))

    
(unless (fboundp 'jm_adjustJoint_2) (defgeneric jm_adjustJoint_2 (this p1 p2)))
(defmethod jm_adjustJoint_2 ((this GDPhysicsWorld) _type _data)
  (declare (ignorable this _type _data))
  (let (_id _joint _property _drive _value _lower _upper _enabled)
  (declare (ignorable _id _joint _property _drive _value _lower _upper _enabled))
    (block jreturn
        (setf _id (JR.i32 (jm_n_1 _data 2)))
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_joints) _id))
            (progn
            (return-from jreturn)))
        (setf _joint (jm_get_1 (JR.lexicalField this 'f_joints) _id))
        (setf _property (JR.substring _type (length "Physics2::")))
        (jm_setAwake_1 (jm_getBodyA_0 _joint) t)
        (jm_setAwake_1 (jm_getBodyB_0 _joint) t)
        (if (JR.startsWith _property "Enable")
            (progn
            (setf _enabled (GDPhysicsJoints.jm_enabled_1 (jm_p_1 _data 3)))
            (if (typep _joint 'RevoluteJoint)
                (progn
                (if (equal _property "EnableRevoluteJointLimits")
                    (progn
                    (jm_enableLimit_1 _joint _enabled))
                    (if (equal _property "EnableRevoluteJointMotor")
                    (progn
                    (jm_enableMotor_1 _joint _enabled)))))
                (if (typep _joint 'PrismaticJoint)
                (progn
                (if (equal _property "EnablePrismaticJointLimits")
                    (progn
                    (jm_enableLimit_1 _joint _enabled))
                    (if (equal _property "EnablePrismaticJointMotor")
                    (progn
                    (jm_enableMotor_1 _joint _enabled)))))
                (if (and (typep _joint 'WheelJoint) (equal _property "EnableWheelJointMotor"))
                (progn
                (jm_enableMotor_1 _joint _enabled))))))
            (if (and (equal _property "RevoluteJointLimits") (typep _joint 'RevoluteJoint))
            (progn
            (setf _lower (coerce (JR.toRadians (jm_n_1 _data 3)) 'single-float))
            (setf _upper (coerce (JR.toRadians (jm_n_1 _data 4)) 'single-float))
            (if (<= _lower _upper)
                (progn
                (jm_setLimits_2 _joint _lower _upper))))
            (if (and (equal _property "PrismaticJointLimits") (typep _joint 'PrismaticJoint))
            (progn
            (setf _lower (/ (coerce (jm_n_1 _data 3) 'single-float) (JR.lexicalField this 'f_scale)))
            (setf _upper (/ (coerce (jm_n_1 _data 4) 'single-float) (JR.lexicalField this 'f_scale)))
            (if (<= _lower _upper)
                (progn
                (jm_setLimits_2 _joint _lower _upper))))
            (if (jm_containsKey_1 (JR.lexicalField this 'f_drives) _joint)
            (progn
            (setf _drive (jm_get_1 (JR.lexicalField this 'f_drives) _joint))
            (if (equal _property "MotorJointOffset")
                (progn
                (jm_setXY_2 (slot-value _drive 'f_offset) (/ (coerce (jm_n_1 _data 3) 'single-float) (JR.lexicalField this 'f_scale)) (/ (coerce (jm_n_1 _data 4) 'single-float) (JR.lexicalField this 'f_scale))))
                (progn
                (setf _value (coerce (jm_speedValue_2 _data (jm_jointValue_2 this _property _id) 3) 'single-float))
                (if (and (equal _property "MotorJointMaxForce") (>= _value 0.0f0))
                    (progn
                    (setf (slot-value _drive 'f_force) _value))
                    (if (and (equal _property "MotorJointMaxTorque") (>= _value 0.0f0))
                    (progn
                    (setf (slot-value _drive 'f_torque) _value))
                    (if (and (and (equal _property "MotorJointCorrectionFactor") (>= _value 0.0f0)) (<= _value 1.0f0))
                    (progn
                    (setf (slot-value _drive 'f_correction) _value))
                    (if (equal _property "MotorJointAngularOffset")
                    (progn
                    (setf (slot-value _drive 'f_angle) (coerce (JR.toRadians _value) 'single-float))))))))))
            (progn
            (GDPhysicsJointSettings.jm_update_4 _joint _property (jm_speedValue_2 _data (jm_jointValue_2 this _property _id) 3) (JR.lexicalField this 'f_scale))))))))))

    
(unless (fboundp 'jm_add_1) (defgeneric jm_add_1 (this p1)))
(defmethod jm_add_1 ((this GDPhysicsWorld) _joint)
  (declare (ignorable this _joint))
  (let (_id)
  (declare (ignorable _id))
    (block jreturn
        (setf _id (setf (JR.lexicalField this 'f_sequence) (JR.i32 (+ (JR.lexicalField this 'f_sequence) 1))))
        (jm_put_2 (JR.lexicalField this 'f_joints) _id _joint)
        (jm_setAwake_1 (jm_getBodyB_0 _joint) t)
        (return-from jreturn _id))))

    
(unless (fboundp 'jm_mouse_6) (defgeneric jm_mouse_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_mouse_6 ((this GDPhysicsWorld) _layer _x _y _force _frequency _damping)
  (declare (ignorable this _layer _x _y _force _frequency _damping))
  (let (_joint)
  (declare (ignorable _joint))
    (block jreturn
        (setf _joint (MouseJointDef.jnew_0))
        (setf (slot-value _joint 'f_bodyA) (JR.lexicalField this 'f_fixed))
        (setf (slot-value _joint 'f_bodyB) (slot-value (jm_attach_2 this _layer (slot-value (slot-value _layer 'f_gdObject) 'f_name)) 'f_body))
        (jm_set_1 (slot-value _joint 'f_target) (jm_point_2 this _x _y))
        (setf (slot-value _joint 'f_maxForce) (coerce (max 0 _force) 'single-float))
        (setf (slot-value _joint 'f_frequencyHz) (if (> _frequency 0.0d0) (coerce _frequency 'single-float) 1))
        (setf (slot-value _joint 'f_dampingRatio) (coerce (max 0 _damping) 'single-float))
        (return-from jreturn (jm_add_1 this (jm_createJoint_1 (JR.lexicalField this 'f_world) _joint))))))

    
(unless (fboundp 'jm_target_3) (defgeneric jm_target_3 (this p1 p2 p3)))
(defmethod jm_target_3 ((this GDPhysicsWorld) _id _x _y)
  (declare (ignorable this _id _x _y))
  (let ()
    (block jreturn
        (if (typep (jm_get_1 (JR.lexicalField this 'f_joints) _id) 'MouseJoint)
            (progn
            (jm_setTarget_1 (jm_get_1 (JR.lexicalField this 'f_joints) _id) (jm_point_2 this _x _y)))))))

    
(unless (fboundp 'jm_remove_1) (defgeneric jm_remove_1 (this p1)))
(defmethod jm_remove_1 ((this GDPhysicsWorld) _id)
  (declare (ignorable this _id))
  (let (_joint)
  (declare (ignorable _joint))
    (block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_joints) _id)
            (progn
            (setf _joint (jm_remove_1 (JR.lexicalField this 'f_joints) _id))
            (jm_remove_1 (JR.lexicalField this 'f_drives) _joint)
            (jm_destroyJoint_1 (JR.lexicalField this 'f_world) _joint))))))

    
(unless (fboundp 'jm_pivot_10) (defgeneric jm_pivot_10 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10)))
(defmethod jm_pivot_10 ((this GDPhysicsWorld) _layer _x _y _limit _reference _lower _upper _motor _speed _torque)
  (declare (ignorable this _layer _x _y _limit _reference _lower _upper _motor _speed _torque))
  (let (_joint)
  (declare (ignorable _joint))
    (block jreturn
        (setf _joint (RevoluteJointDef.jnew_0))
        (jm_initialize_3 _joint (JR.lexicalField this 'f_fixed) (slot-value (jm_attach_2 this _layer (slot-value (slot-value _layer 'f_gdObject) 'f_name)) 'f_body) (jm_point_2 this _x _y))
        (setf (slot-value _joint 'f_referenceAngle) (coerce (JR.toRadians _reference) 'single-float))
        (setf (slot-value _joint 'f_enableLimit) _limit)
        (setf (slot-value _joint 'f_lowerAngle) (coerce (JR.toRadians _lower) 'single-float))
        (setf (slot-value _joint 'f_upperAngle) (coerce (JR.toRadians _upper) 'single-float))
        (setf (slot-value _joint 'f_enableMotor) _motor)
        (setf (slot-value _joint 'f_motorSpeed) (coerce (JR.toRadians _speed) 'single-float))
        (setf (slot-value _joint 'f_maxMotorTorque) (coerce _torque 'single-float))
        (return-from jreturn (jm_add_1 this (jm_createJoint_1 (JR.lexicalField this 'f_world) _joint))))))

    
(unless (fboundp 'jm_reactionForce_1) (defgeneric jm_reactionForce_1 (this p1)))
(defmethod jm_reactionForce_1 ((this GDPhysicsWorld) _id)
  (declare (ignorable this _id))
  (let (_force)
  (declare (ignorable _force))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_joints) _id))
            (progn
            (return-from jreturn 0.0d0)))
        (setf _force (Vec2.jnew_0))
        (jm_getReactionForce_2 (jm_get_1 (JR.lexicalField this 'f_joints) _id) 60 _force)
        (return-from jreturn (coerce (jm_length_0 _force) 'double-float)))))

    
(unless (fboundp 'jm_body_1) (defgeneric jm_body_1 (this p1)))
(defmethod jm_body_1 ((this GDPhysicsWorld) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_attach_2 this _layer (slot-value (slot-value _layer 'f_gdObject) 'f_name)) 'f_body)))))

    
(unless (fboundp 'jm_stationary_1) (defgeneric jm_stationary_1 (this p1)))
(defmethod jm_stationary_1 ((this GDPhysicsWorld) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (eq (jm_getType_0 (jm_body_1 this _layer)) (BodyType.jstatic_STATIC))))))

    
(unless (fboundp 'jm_stationaryMode_1) (defgeneric jm_stationaryMode_1 (this p1)))
(defmethod jm_stationaryMode_1 ((this GDPhysicsWorld) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (jm_setType_1 (jm_body_1 this _layer) (BodyType.jstatic_STATIC)))))

    
(unless (fboundp 'jm_fixedRotation_2) (defgeneric jm_fixedRotation_2 (this p1 p2)))
(defmethod jm_fixedRotation_2 ((this GDPhysicsWorld) _layer _fixed)
  (declare (ignorable this _layer _fixed))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (if (not (eq (jm_isFixedRotation_0 _body) _fixed))
            (progn
            (if _fixed
                (progn
                (jm_setAngularVelocity_1 _body 0)))
            (jm_setFixedRotation_1 _body _fixed)
            (jm_setAwake_1 _body t))))))

    
(unless (fboundp 'jm_resizeCircle_2) (defgeneric jm_resizeCircle_2 (this p1 p2)))
(defmethod jm_resizeCircle_2 ((this GDPhysicsWorld) _layer _diameter)
  (declare (ignorable this _layer _diameter))
  (let (_entry _circle)
  (declare (ignorable _entry _circle))
    (block jreturn
        (setf _entry (jm_get_1 (JR.lexicalField this 'f_bodies) _layer))
        (if (or (null _entry) (not (slot-value (slot-value _entry 'f_config) 'f_circle)))
            (progn
            (return-from jreturn)))
        (setf _circle (CircleShape.jnew_0))
        (jm_set_1 (slot-value _circle 'f_m_p) (jm_point_2 this (slot-value (slot-value _entry 'f_config) 'f_offsetX) (slot-value (slot-value _entry 'f_config) 'f_offsetY)))
        (setf (slot-value _circle 'f_m_radius) (coerce (/ (max 0.1d0 (* (coerce _diameter 'double-float) 0.5d0)) (JR.lexicalField this 'f_scale)) 'single-float))
        (setf (slot-value (slot-value (slot-value _entry 'f_config) 'f_fixture) 'f_shape) _circle)
        (jm_destroyFixture_1 (slot-value _entry 'f_body) (jm_getFixtureList_0 (slot-value _entry 'f_body)))
        (jm_createFixture_1 (slot-value _entry 'f_body) (slot-value (slot-value _entry 'f_config) 'f_fixture))
        (jm_setTransform_2 (slot-value _entry 'f_body) (jm_center_1 this (slot-value _layer 'f_gdObject)) (jm_getAngle_0 (slot-value _entry 'f_body))))))

    
(unless (fboundp 'jm_velocity_2) (defgeneric jm_velocity_2 (this p1 p2)))
(defmethod jm_velocity_2 ((this GDPhysicsWorld) _layer _velocityX)
  (declare (ignorable this _layer _velocityX))
  (let (_v)
  (declare (ignorable _v))
    (block jreturn
        (setf _v (jm_getLinearVelocity_0 (jm_body_1 this _layer)))
        (return-from jreturn (coerce (* (if _velocityX (slot-value _v 'f_x) (slot-value _v 'f_y)) (JR.lexicalField this 'f_scale)) 'double-float)))))

    
(unless (fboundp 'jm_velocity_3) (defgeneric jm_velocity_3 (this p1 p2 p3)))
(defmethod jm_velocity_3 ((this GDPhysicsWorld) _layer _x _y)
  (declare (ignorable this _layer _x _y))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (jm_setLinearVelocity_1 _body (jm_point_2 this _x _y))
        (jm_setAwake_1 _body t))))

    
(unless (fboundp 'jm_damping_1) (defgeneric jm_damping_1 (this p1)))
(defmethod jm_damping_1 ((this GDPhysicsWorld) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (coerce (jm_getLinearDamping_0 (jm_body_1 this _layer)) 'double-float)))))

    
(unless (fboundp 'jm_damping_2) (defgeneric jm_damping_2 (this p1 p2)))
(defmethod jm_damping_2 ((this GDPhysicsWorld) _layer _value)
  (declare (ignorable this _layer _value))
  (let ()
    (block jreturn
        (jm_setLinearDamping_1 (jm_body_1 this _layer) (coerce (max 0 _value) 'single-float)))))

    
(unless (fboundp 'jm_torque_2) (defgeneric jm_torque_2 (this p1 p2)))
(defmethod jm_torque_2 ((this GDPhysicsWorld) _layer _value)
  (declare (ignorable this _layer _value))
  (let ()
    (block jreturn
        (jm_applyTorque_1 (jm_body_1 this _layer) (coerce _value 'single-float)))))

    
(unless (fboundp 'jm_dragging_1) (defgeneric jm_dragging_1 (this p1)))
(defmethod jm_dragging_1 ((this GDPhysicsWorld) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer) (> (slot-value (jm_get_1 (JR.lexicalField this 'f_bodies) _layer) 'f_dragId) 0))))))

    
(unless (fboundp 'jm_release_1) (defgeneric jm_release_1 (this p1)))
(defmethod jm_release_1 ((this GDPhysicsWorld) _layer)
  (declare (ignorable this _layer))
  (let (_entry)
  (declare (ignorable _entry))
    (block jreturn
        (if (jm_dragging_1 this _layer)
            (progn
            (setf _entry (jm_get_1 (JR.lexicalField this 'f_bodies) _layer))
            (jm_remove_1 this (slot-value _entry 'f_dragId))
            (setf (slot-value _entry 'f_dragId) 0))))))

    
(unless (fboundp 'jm_dragButton_2) (defgeneric jm_dragButton_2 (this p1 p2)))
(defmethod jm_dragButton_2 ((this GDPhysicsWorld) _layer _name)
  (declare (ignorable this _layer _name))
  (let ()
    (block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer)
            (progn
            (setf (slot-value (slot-value (jm_get_1 (JR.lexicalField this 'f_bodies) _layer) 'f_config) 'f_button) _name))))))

    
(unless (fboundp 'jm_dragSetting_3) (defgeneric jm_dragSetting_3 (this p1 p2 p3)))
(defmethod jm_dragSetting_3 ((this GDPhysicsWorld) _layer _property _value)
  (declare (ignorable this _layer _property _value))
  (let (_config)
  (declare (ignorable _config))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer))
            (progn
            (return-from jreturn)))
        (setf _config (slot-value (jm_get_1 (JR.lexicalField this 'f_bodies) _layer) 'f_config))
        (if (equal "SetMaxForce" _property)
            (progn
            (setf (slot-value _config 'f_force) _value)))
        (if (equal "SetFrequency" _property)
            (progn
            (setf (slot-value _config 'f_frequency) _value)))
        (if (equal "SetDamping" _property)
            (progn
            (setf (slot-value _config 'f_damping) _value))))))

    
(unless (fboundp 'jm_mass_1) (defgeneric jm_mass_1 (this p1)))
(defmethod jm_mass_1 ((this GDPhysicsWorld) _layer)
  (declare (ignorable this _layer))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (if (and (not (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer)) (not (jm_containsKey_1 (JR.lexicalField this 'f_templates) (slot-value (slot-value _layer 'f_gdObject) 'f_name))))
            (progn
            (return-from jreturn 0.0d0)))
        (setf _body (jm_body_1 this _layer))
        (jm_setAwake_1 _body t)
        (return-from jreturn (coerce (jm_getMass_0 _body) 'double-float)))))

    
(unless (fboundp 'jm_massCenter_2) (defgeneric jm_massCenter_2 (this p1 p2)))
(defmethod jm_massCenter_2 ((this GDPhysicsWorld) _layer _horizontal)
  (declare (ignorable this _layer _horizontal))
  (let (_center)
  (declare (ignorable _center))
    (block jreturn
        (if (and (not (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer)) (not (jm_containsKey_1 (JR.lexicalField this 'f_templates) (slot-value (slot-value _layer 'f_gdObject) 'f_name))))
            (progn
            (return-from jreturn (coerce (if _horizontal (jm_CenterX_0 (slot-value _layer 'f_gdObject)) (jm_CenterY_0 (slot-value _layer 'f_gdObject))) 'double-float))))
        (setf _center (jm_getWorldCenter_0 (jm_body_1 this _layer)))
        (return-from jreturn (coerce (* (if _horizontal (slot-value _center 'f_x) (slot-value _center 'f_y)) (JR.lexicalField this 'f_scale)) 'double-float)))))

    
(unless (fboundp 'jm_impulseToward_6) (defgeneric jm_impulseToward_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_impulseToward_6 ((this GDPhysicsWorld) _layer _magnitude _x _y _px _py)
  (declare (ignorable this _layer _magnitude _x _y _px _py))
  (let (_position _angle)
  (declare (ignorable _position _angle))
    (block jreturn
        (setf _position (jm_getPosition_0 (jm_body_1 this _layer)))
        (setf _angle (atan (- (/ _y (coerce (JR.lexicalField this 'f_scale) 'double-float)) (coerce (slot-value _position 'f_y) 'double-float)) (- (/ _x (coerce (JR.lexicalField this 'f_scale) 'double-float)) (coerce (slot-value _position 'f_x) 'double-float))))
        (jm_impulseAt_5 this _layer (* _magnitude (cos _angle)) (* _magnitude (sin _angle)) _px _py))))

    
(unless (fboundp 'jm_impulseAt_5) (defgeneric jm_impulseAt_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_impulseAt_5 ((this GDPhysicsWorld) _layer _x _y _px _py)
  (declare (ignorable this _layer _x _y _px _py))
  (let ()
    (block jreturn
        (jm_applyLinearImpulse_2 (jm_body_1 this _layer) (Vec2.jm_of_2 (coerce _x 'single-float) (coerce _y 'single-float)) (jm_point_2 this _px _py)))))

    
(unless (fboundp 'jm_forceAt_5) (defgeneric jm_forceAt_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_forceAt_5 ((this GDPhysicsWorld) _layer _x _y _px _py)
  (declare (ignorable this _layer _x _y _px _py))
  (let ()
    (block jreturn
        (jm_applyForce_2 (jm_body_1 this _layer) (Vec2.jm_of_2 (coerce _x 'single-float) (coerce _y 'single-float)) (jm_point_2 this _px _py)))))

    
(unless (fboundp 'jm_dynamic_1) (defgeneric jm_dynamic_1 (this p1)))
(defmethod jm_dynamic_1 ((this GDPhysicsWorld) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (jm_setType_1 (slot-value (jm_attach_2 this _layer (slot-value (slot-value _layer 'f_gdObject) 'f_name)) 'f_body) (BodyType.jstatic_DYNAMIC)))))

    
(unless (fboundp 'jm_force_6) (defgeneric jm_force_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_force_6 ((this GDPhysicsWorld) _layer _strength _x _y _px _py)
  (declare (ignorable this _layer _strength _x _y _px _py))
  (let (_body _direction)
  (declare (ignorable _body _direction))
    (block jreturn
        (setf _body (slot-value (jm_attach_2 this _layer (slot-value (slot-value _layer 'f_gdObject) 'f_name)) 'f_body))
        (setf _direction (jm_sub_1 (jm_point_2 this _x _y) (jm_getPosition_0 _body)))
        (if (> (jm_normalize_0 _direction) 0.0f0)
            (progn
            (jm_applyForce_2 _body (jm_mulLocal_1 _direction (coerce _strength 'single-float)) (jm_point_2 this _px _py)))))))

    
(JR.defmethod jm_touching_3 ((this GDPhysicsWorld) _layer _others _started)
  (JR.overload (list
    (list (lambda ( _layer _others _started) 
  (let (_other)
  (declare (ignorable _other))
    (block jreturn
        (let* ((jitems _others) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_other (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_touching_3 this _layer _other _started)
                (progn
                (return-from jreturn t))))))))
        (return-from jreturn nil)))) (list "L:GDGameLayer" "L:ArrayList" "Z"))
    (list (lambda ( _layer _other _started) 
  (let (_entry)
  (declare (ignorable _entry))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer))
            (progn
            (return-from jreturn nil)))
        (setf _entry (jm_get_1 (JR.lexicalField this 'f_bodies) _layer))
        (if (not (slot-value _entry 'f_trackingContacts))
            (progn
            (setf (slot-value _entry 'f_trackingContacts) t)
            (jm_sample_1 (slot-value _entry 'f_contacts) (slot-value _entry 'f_body))))
        (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _other) (jm_touching_2 (slot-value _entry 'f_contacts) (slot-value (jm_get_1 (JR.lexicalField this 'f_bodies) _other) 'f_body) _started)))))) (list "L:GDGameLayer" "L:GDGameLayer" "Z"))) _layer _others _started))

    
    
(unless (fboundp 'jm_step_2) (defgeneric jm_step_2 (this p1 p2)))
(defmethod jm_step_2 ((this GDPhysicsWorld) _state _elapsed)
  (declare (ignorable this _state _elapsed))
  (let (_it _layer _entry _anyType _moved _position _joints _joint _config _active _seconds _steps _frameIndex _target _focus _util _camera)
  (declare (ignorable _it _layer _entry _anyType _moved _position _joints _joint _config _active _seconds _steps _frameIndex _target _focus _util _camera))
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_contactQueries))
        (setf _it (jm_iterator_0 (jm_keySet_0 (JR.lexicalField this 'f_bodies))))
        (block jbreak (loop while (jm_hasNext_0 _it) do
                (block jcontinue
            (setf _layer (jm_next_0 _it))
            (setf _entry (jm_get_1 (JR.lexicalField this 'f_bodies) _layer))
            (if (and (eq (slot-value _entry 'f_seen) (JR.lexicalField this 'f_frame)) (not (jm_isDestroyed_0 _layer)))
                (progn
                (setf _anyType (slot-value _layer 'f_gdObject))
                (setf _moved (and (or (not (eq (slot-value _entry 'f_x) (jm_X_0 _anyType))) (not (eq (slot-value _entry 'f_y) (jm_Y_0 _anyType)))) (> (jm_speed_1 (slot-value _state 'f_eventForces) _layer) 0.0d0)))
                (if (or _moved (not (eq (slot-value _entry 'f_angle) (jm_Angle_0 _anyType))))
                    (progn
                    (setf _position (if _moved (jm_center_1 this _anyType) (jm_getPosition_0 (slot-value _entry 'f_body))))
                    (jm_setTransform_2 (slot-value _entry 'f_body) _position (coerce (JR.toRadians (jm_Angle_0 _anyType)) 'single-float))
                    (jm_setAwake_1 (slot-value _entry 'f_body) t)))))
            (if (or (not (eq (slot-value _entry 'f_seen) (JR.lexicalField this 'f_frame))) (jm_isDestroyed_0 _layer))
                (progn
                (setf _joints (jm_iterator_0 (jm_values_0 (JR.lexicalField this 'f_joints))))
                (block jbreak (loop while (jm_hasNext_0 _joints) do
                        (block jcontinue
                    (setf _joint (jm_next_0 _joints))
                    (if (or (eq (jm_getBodyB_0 _joint) (slot-value _entry 'f_body)) (eq (jm_getBodyA_0 _joint) (slot-value _entry 'f_body)))
                        (progn
                        (jm_remove_1 (JR.lexicalField this 'f_drives) _joint)
                        (jm_remove_0 _joints))))))
                (jm_destroyBody_1 (JR.lexicalField this 'f_world) (slot-value _entry 'f_body))
                (jm_remove_0 _it)
                (return-from jcontinue)))
            (setf _config (slot-value _entry 'f_config))
            (if (> (jm_length_0 (slot-value _config 'f_activationName)) 0)
                (progn
                (setf _active (jm_enabled_2 _state _layer (slot-value _config 'f_activationName)))
                (if (not (eq (jm_isActive_0 (slot-value _entry 'f_body)) _active))
                    (progn
                    (if _active
                        (progn
                        (jm_setTransform_2 (slot-value _entry 'f_body) (jm_center_1 this (slot-value _layer 'f_gdObject)) (coerce (JR.toRadians (jm_Angle_0 (slot-value _layer 'f_gdObject))) 'single-float))
                        (jm_setAwake_1 (slot-value _entry 'f_body) t)))
                    (jm_setActive_1 (slot-value _entry 'f_body) _active)))
                (if (not _active)
                    (progn
                    (if (> (slot-value _entry 'f_dragId) 0)
                        (progn
                        (jm_remove_1 this (slot-value _entry 'f_dragId))
                        (setf (slot-value _entry 'f_dragId) 0)))
                    (jm_begin_1 (slot-value _entry 'f_contacts) (slot-value _entry 'f_body))
                    (return-from jcontinue)))))
            (if (slot-value _entry 'f_trackingContacts)
                (progn
                (jm_add_1 (JR.lexicalField this 'f_contactQueries) _entry)))
            (if (not (slot-value _config 'f_draggable))
                (progn
                (return-from jcontinue)))
            (if (and (and (eq (slot-value _entry 'f_dragId) 0) (slot-value _state 'f_touchStarted)) (jm_pointerDown_1 _state (slot-value _config 'f_button)))
                (progn
                (setf (slot-value _entry 'f_dragPointer) (jm_physicsPress_1 _state _layer))
                (if (not (eq (slot-value _entry 'f_dragPointer) (GDInstructionState.jstatic_NO_PHYSICS_POINTER)))
                    (progn
                    (setf (slot-value _entry 'f_dragId) (jm_mouse_6 this _layer (jm_physicsPointer_4 _state _layer (slot-value _entry 'f_dragPointer) t t) (jm_physicsPointer_4 _state _layer (slot-value _entry 'f_dragPointer) t nil) (slot-value _config 'f_force) (slot-value _config 'f_frequency) (slot-value _config 'f_damping)))))))
            (if (> (slot-value _entry 'f_dragId) 0)
                (progn
                (if (and (jm_pointerDown_1 _state (slot-value _config 'f_button)) (jm_physicsHeld_1 _state (slot-value _entry 'f_dragPointer)))
                    (progn
                    (jm_target_3 this (slot-value _entry 'f_dragId) (jm_physicsPointer_4 _state _layer (slot-value _entry 'f_dragPointer) nil t) (jm_physicsPointer_4 _state _layer (slot-value _entry 'f_dragPointer) nil nil)))
                    (progn
                    (jm_remove_1 this (slot-value _entry 'f_dragId))
                    (setf (slot-value _entry 'f_dragId) 0))))))))
        (if (<= _elapsed 0)
            (progn
            (return-from jreturn)))
        (if (= (JR.lexicalField this 'f_rate) 0.0d0)
            (progn
            (jm_clearForces_0 (JR.lexicalField this 'f_world))
            (return-from jreturn)))
        (setf _seconds (coerce (JR.idiv (* (min 100 _elapsed) (JR.lexicalField this 'f_rate)) 1000) 'single-float))
        (let* ((jitems (JR.lexicalField this 'f_contactQueries)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_entry (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_begin_1 (slot-value _entry 'f_contacts) (slot-value _entry 'f_body)))))))
        (setf _steps (min 60 (max 1 (JR.i32 (fceiling (* _seconds 60.0f0))))))
        (progn
            (setf _frameIndex 0)
            (block jbreak (loop while (< _frameIndex _steps) do
                (block jcontinue
            (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_drives)))
                (progn
                (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_drives))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_joint (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                        (block jcontinue
                    (jm_step_2 (jm_get_1 (JR.lexicalField this 'f_drives) _joint) _joint (/ _seconds (coerce _steps 'single-float))))))))))
            (if (> _seconds 0.0f0)
                (progn
                (setf (JR.lexicalField this 'f_inverseStep) (/ (coerce _steps 'single-float) _seconds))))
            (jm_step_4 (JR.lexicalField this 'f_pool) (JR.lexicalField this 'f_world) (/ _seconds (coerce _steps 'single-float)) 8 4)
            (let* ((jitems (JR.lexicalField this 'f_contactQueries)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_entry (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_sample_1 (slot-value _entry 'f_contacts) (slot-value _entry 'f_body))))))))
                (setf _frameIndex (JR.i32 (+ _frameIndex 1))))))
        (jm_clearForces_0 (JR.lexicalField this 'f_world))
        (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_bodies))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _entry (jm_get_1 (JR.lexicalField this 'f_bodies) _layer))
            (if (or (not (jm_isActive_0 (slot-value _entry 'f_body))) (eq (jm_getType_0 (slot-value _entry 'f_body)) (BodyType.jstatic_STATIC)))
                (progn
                (return-from jcontinue)))
            (setf _anyType (slot-value _layer 'f_gdObject))
            (setf _position (jm_getPosition_0 (slot-value _entry 'f_body)))
            (setf (slot-value _entry 'f_x) (JR.round (- (* (slot-value _position 'f_x) (JR.lexicalField this 'f_scale)) (* (coerce (slot-value _anyType 'f_width) 'single-float) 0.5f0))))
            (setf (slot-value _entry 'f_y) (JR.round (- (* (slot-value _position 'f_y) (JR.lexicalField this 'f_scale)) (* (coerce (slot-value _anyType 'f_height) 'single-float) 0.5f0))))
            (setf (slot-value _entry 'f_angle) (JR.i16 (JR.round (rem (JR.toDegrees (jm_getAngle_0 (slot-value _entry 'f_body))) 360.0d0))))
            (jm_setPosition_3 _layer (slot-value _entry 'f_x) (slot-value _entry 'f_y) (jm_getZP_0 _layer))
            (if (not (eq (slot-value _entry 'f_angle) (jm_Angle_0 _anyType)))
                (progn
                (jm_setAngle_2 _anyType (slot-value _entry 'f_angle) _layer)))
            (jm_updateGDObject_1 _layer _elapsed)
            (setf (slot-value _entry 'f_angle) (jm_Angle_0 _anyType)))))))
        (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_cameraTargets))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_camera (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _target (jm_get_1 (JR.lexicalField this 'f_cameraTargets) _camera))
            (if (and (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _target) (not (jm_isDestroyed_0 _target)))
                (progn
                (setf _focus (slot-value _target 'f_gdObject))
                (setf _util (GDUtil.jm_getInstance_0))
                (jm_centerWorldView_3 _state _camera (JR.i32 (- (JR.i32 (+ (jm_X_0 _focus) (JR.idiv (slot-value _focus 'f_width) 2))) (JR.idiv (jm_SceneWindowWidth_0 _util) 2))) (JR.i32 (- (JR.i32 (+ (jm_Y_0 _focus) (JR.idiv (slot-value _focus 'f_height) 2))) (JR.idiv (jm_SceneWindowHeight_0 _util) 2)))))))))))
        (jm_clear_0 (JR.lexicalField this 'f_cameraTargets)))))


(JR.classPackage "GDPhysicsWorld" "org.allbinary.game.canvas")

