# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/IdentityHashMap :as IdentityHashMap)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Math :as Math)

# Fixed-step ground and air motion on a Tiled polygon profile. 
# Java class GDHedgehogMotion
(var jproto nil)
(var jnew_0 nil)
(var jm_body nil)
(var jm_reset nil)
(var jm_control nil)
(var jm_approach nil)
(var jm_step nil)
(JR/aliasClass (curenv) "GDHedgehogMotion/")
(var Body/jproto nil)
(var Body/jnew_1 nil)
(var Profile/jproto nil)
(var Profile/jnew_1 nil)
(var Profile/jm_support nil)

# Java member class Body
(def- jenv_Body (make-env (curenv)))
(each jform '[
# Java class Body
(var jproto nil)
(var jnew_1 nil)

        
(set jnew_1 (fn jnew_1 [_layer]
    (var this (JR/constructorTable @{:jclass "Body" :jname "org.allbinary.game.canvas.Body" :f_x 0.0 :f_y 0.0 :f_vx 0.0 :f_vy 0.0 :f_grounded false :f_placed false :f_left false :f_right false :f_jump false :f_previousJump false} jproto))
        
        
        
        
        
        
        
        
        
        
            (set (this :f_x) (JR/invoke _layer :jm_getXP))
            (set (this :f_y) (JR/invoke _layer :jm_getYP))
    this))

(set jproto @{:java-type "Body" :java-interfaces [] })

] (eval jform jenv_Body))
(JR/mergeClass (curenv) jenv_Body "Body/")

# Java member class Profile
(def- jenv_Profile (make-env (curenv)))
(each jform '[
# Java class Profile
(var jproto nil)
(var jnew_1 nil)
(var jm_support nil)

        
(set jnew_1 (fn jnew_1 [_encoded]
    (var this (JR/constructorTable @{:jclass "Profile" :jname "org.allbinary.game.canvas.Profile" :f_edges nil} jproto))
        (put this :f_edges (ArrayList/jnew_0))
            (var _index 0)
            (do
                (while (< _index (length _encoded))
                    (do
                (var _edge (JR/tagArray "I" (array/new-filled 4 0)))
                (do
                    (var _i 0)
                    (while (< (let [jv _i] jv) (length _edge))
                        (do
                    (var _end (JR/indexOf _encoded (get "," 0) _index))
                    (set (_edge _i) (Integer/jm_parseInt (JR/substring _encoded _index _end)))
                    (set _index (JR/i32 (+ _end 1))))
                        (do (set _i (JR/i32 (+ _i 1))))))
                (JR/invoke (this :f_edges) :jm_add _edge))))
    this))
        
(set jm_support (fn jm_support [this _x _bottom _above _below]
            (var _nearest (Double/jstatic_POSITIVE_INFINITY))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (JR/invoke (this :f_edges) :jm_size))
                    (while true
                (var _edge (JR/invoke (this :f_edges) :jm_get _i))
                (if (or (< _x (_edge 0)) (>= _x (_edge 2)))
                    (do
                    (break)))
                (var _y (+ (_edge 1) (/ (* (- _x (_edge 0)) (JR/i32 (- (_edge 3) (_edge 1)))) (JR/i32 (- (_edge 2) (_edge 0))))))
                (if (and (<= (- _bottom _above) _y) (<= _y (+ _bottom _below)))
                    (do
                    (set _nearest (min _nearest _y)))) (break))
                    (do (set _i (JR/i32 (+ _i 1))))))
            _nearest))

(set jproto @{:java-type "Profile" :java-interfaces [] :jm_support jm_support :jm_support_4 jm_support})

] (eval jform jenv_Profile))
(JR/mergeClass (curenv) jenv_Profile "Profile/")

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDHedgehogMotion" :jname "org.allbinary.game.canvas.GDHedgehogMotion" :f_bodies nil} jproto))
    (put this :f_bodies (IdentityHashMap/jnew_0))
    this))

    
(set jm_body (fn jm_body [this _layer]
        (if (not (JR/invoke (this :f_bodies) :jm_containsKey _layer))
            (do
            (JR/invoke (this :f_bodies) :jm_put _layer (Body/jnew_1 _layer))))
        (JR/invoke (this :f_bodies) :jm_get _layer)))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_bodies) :jm_clear)))
    
(set jm_control (fn jm_control [this _layer _control]
        (var _body (JR/invoke this :jm_body _layer))
        (if (= "Left" _control)
            (do
            (set (_body :f_left) true))
            (if (= "Right" _control)
            (do
            (set (_body :f_right) true))
            (if (= "Jump" _control)
            (do
            (set (_body :f_jump) true)))))))
    
(set jm_approach (fn jm_approach [_value _target _change]
        (if (< _value _target) (min _target (+ _value _change)) (max _target (- _value _change)))))
    
(set jm_step (fn jm_step [this _layer _state _profile _milliseconds _name _controls _gravity _jump _maxSpeed _fallLimit _acceleration _airAcceleration _friction _braking _jumpReducer _originToFoot _sensor]
        (var _body (JR/invoke this :jm_body _layer))
        (var _anyType (_layer :f_gdObject))
        (var _foot (_anyType :f_height))
        (if _controls
            (do
            (set (_body :f_left) (JR/bitOr (_body :f_left) (JR/invoke _state :jm_held "Left")))
            (set (_body :f_right) (JR/bitOr (_body :f_right) (JR/invoke _state :jm_held "Right")))
            (set (_body :f_jump) (JR/bitOr (_body :f_jump) (JR/invoke _state :jm_held "Space")))))
        (if (or (not= (JR/javaRound (_body :f_x) false) (JR/invoke _layer :jm_getXP)) (not= (JR/javaRound (_body :f_y) false) (JR/invoke _layer :jm_getYP)))
            (do
            (set (_body :f_x) (JR/invoke _layer :jm_getXP))
            (set (_body :f_y) (JR/invoke _layer :jm_getYP))
            (set (_body :f_grounded) false)))
        (if (not (_body :f_placed))
            (do
            (set (_body :f_y) (- (_body :f_y) (- _foot _originToFoot)))
            (set (_body :f_placed) true)))
        (var _direction (JR/i32 (- (if (_body :f_right) 1 0) (if (_body :f_left) 1 0))))
        (if (and (and (not (_body :f_jump)) (_body :f_previousJump)) (< (_body :f_vy) (* (- _jump) _jumpReducer)))
            (do
            (set (_body :f_vy) (* (- _jump) _jumpReducer))))
        (var _steps (max 1 (JR/d2i (math/ceil (/ (JR/l2d (min 100 _milliseconds)) 8.0)))))
        (var _dt (/ (* (JR/l2d (min 100 _milliseconds)) 0.001) _steps))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) _steps)
                (do
            (var _bottom (+ (_body :f_y) _foot))
            (var _rate (if (_body :f_grounded) (if (= _direction 0) _friction (if (< (* (_body :f_vx) _direction) 0) _braking _acceleration)) _airAcceleration))
            (if (or (not= _direction 0) (_body :f_grounded))
                (do
                (set (_body :f_vx) (jm_approach (_body :f_vx) (* _direction _maxSpeed) (* _rate _dt)))))
            (if (and (and (_body :f_grounded) (_body :f_jump)) (not (_body :f_previousJump)))
                (do
                (set (_body :f_vy) (- _jump))
                (set (_body :f_grounded) false)))
            (var _dx (* (_body :f_vx) _dt))
            (set (_body :f_x) (+ (_body :f_x) _dx))
            (set (_body :f_vy) (min _fallLimit (+ (_body :f_vy) (* _gravity _dt))))
            (var _dy (* (_body :f_vy) _dt))
            (var _snap (if (_body :f_grounded) (max 3 (+ (math/abs _dx) 1)) 1))
            (var _surface (JR/invoke _profile :jm_support (+ (_body :f_x) _sensor) _bottom _snap (max _snap _dy)))
            (if (and (>= (_body :f_vy) 0) (Double/jm_isFinite _surface))
                (do
                (set (_body :f_y) (- _surface _foot))
                (set (_body :f_vy) 0)
                (set (_body :f_grounded) true))
                (do
                (set (_body :f_grounded) false)
                (set (_body :f_y) (+ (_body :f_y) _dy)))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (JR/invoke _anyType :jm_setX (JR/l2i (JR/javaRound (_body :f_x) false)))
        (JR/invoke _anyType :jm_setY (JR/l2i (JR/javaRound (_body :f_y) false)))
        (JR/invoke _layer :jm_updatePosition)
        (var _prefix (string (string "__behavior." (JR/str _name)) "."))
        (JR/invoke (_state :f_variables) :jm_set _anyType (string (JR/str _prefix) "GroundSpeed") (_body :f_vx))
        (JR/invoke (_state :f_variables) :jm_set _anyType (string (JR/str _prefix) "SpeedX") (_body :f_vx))
        (JR/invoke (_state :f_variables) :jm_set _anyType (string (JR/str _prefix) "SpeedY") (_body :f_vy))
        (JR/invoke (_state :f_variables) :jm_set _anyType (string (JR/str _prefix) "IsOnFloor") (_body :f_grounded))
        (JR/invoke (_state :f_variables) :jm_set _anyType (string (JR/str _prefix) "IsJumping") (and (not (_body :f_grounded)) (< (_body :f_vy) 0)))
        (JR/invoke (_state :f_variables) :jm_set _anyType (string (JR/str _prefix) "IsLeftKeyPressed") (_body :f_left))
        (JR/invoke (_state :f_variables) :jm_set _anyType (string (JR/str _prefix) "IsRightKeyPressed") (_body :f_right))
        (set (_body :f_previousJump) (_body :f_jump))
        (set (_body :f_left) false)
        (set (_body :f_right) false)
        (set (_body :f_jump) false)))

(set jproto @{:java-type "GDHedgehogMotion" :java-interfaces [] :jm_body jm_body :types_jm_body_1 ["Any" "GDGameLayer" ]  :jm_body_1 jm_body :jm_reset jm_reset :jm_reset_0 jm_reset :jm_control jm_control :types_jm_control_2 ["Any" "GDGameLayer" "String" ]  :jm_control_2 jm_control :jm_step jm_step :types_jm_step_17 ["Any" "GDGameLayer" "GDInstructionState" "Profile" "LONG" "String" "BOOLEAN" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_step_17 jm_step})


