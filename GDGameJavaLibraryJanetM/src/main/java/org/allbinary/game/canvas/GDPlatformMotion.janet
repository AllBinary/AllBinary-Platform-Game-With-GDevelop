# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/IdentityHashMap :as IdentityHashMap)
(import ../../../../java/util/WeakHashMap :as WeakHashMap)
(defn- GDMutableGrid/jstatic_EMPTY [& args] (JR/call jfile "../../../../org/allbinary/game/layer/GDMutableGrid" "jstatic_EMPTY" args))
(defn- GDMarchingField/jstatic_EMPTY [& args] (JR/call jfile "../../../../org/allbinary/game/layer/GDMarchingField" "jstatic_EMPTY" args))
(import ../../../../java/lang/Math :as Math)
(defn- GDPlatformerTrajectory/jm_speedForHeight [& args] (JR/call jfile "./GDPlatformerTrajectory" "jm_speedForHeight" args))
(defn- GDPlatformerTrajectory/jm_peakTime [& args] (JR/call jfile "./GDPlatformerTrajectory" "jm_peakTime" args))
(defn- GDPlatformerTrajectory/jm_crossingTime [& args] (JR/call jfile "./GDPlatformerTrajectory" "jm_crossingTime" args))
(defn- GDPlatformerTrajectory/jm_jumpY [& args] (JR/call jfile "./GDPlatformerTrajectory" "jm_jumpY" args))

# Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
# Java class GDPlatformMotion
(var jproto nil)
(var jcell_WHOLE_OBJECT :jnone)
(var jstatic_WHOLE_OBJECT nil)
(var jsetstatic_WHOLE_OBJECT nil)
(var jnew_0 nil)
(var jm_body nil)
(var jm_reset nil)
(var jm_beginFrame nil)
(var jm_addLadders_1 nil)
(var jm_addLadders_2 nil)
(var jm_addJumpThroughTiles nil)
(var jm_onLadder nil)
(var jm_nearLadder nil)
(var jm_addSurfaces_1 nil)
(var jm_contains nil)
(var jm_addSurfaces_2 nil)
(var jm_falling nil)
(var jm_grounded nil)
(var jm_markFootOrigin nil)
(var jm_canJump nil)
(var jm_allowJump nil)
(var jm_jumpSpeed_1 nil)
(var jm_configureEvaluator nil)
(var jm_gravity_1 nil)
(var jm_maxFall_1 nil)
(var jm_sustain_1 nil)
(var jm_gravity_2 nil)
(var jm_maxFall_2 nil)
(var jm_sustain_2 nil)
(var jm_jumpHeight nil)
(var jm_drawJump nil)
(var jm_evaluateJump nil)
(var jm_jumpSpeed_2 nil)
(var jm_coyoteTime nil)
(var jm_canCoyoteJump nil)
(var jm_jumping nil)
(var jm_hasBodies nil)
(var jm_usesLayerBounds nil)
(var jm_horizontalSpeed nil)
(var jm_moving nil)
(var jm_movingEvenALittle nil)
(var jm_setMaximumSpeed nil)
(var jm_maximumSpeed nil)
(var jm_ignoreControls nil)
(var jm_jumpThrough nil)
(var jm_active nil)
(var jm_configureDive nil)
(var jm_configureDash nil)
(var jm_dash nil)
(var jm_dive nil)
(var jm_setJumpSustain nil)
(var jm_mapControls nil)
(var jm_remappedControls nil)
(var jm_defaultControls nil)
(var jm_touchControls nil)
(var jm_control nil)
(var jm_step nil)
(JR/aliasClass (curenv) "GDPlatformMotion/")
(var Body/jproto nil)
(var Body/jnew_0 nil)

# Java member class Body
(def- jenv_Body (make-env (curenv)))
(each jform '[
# Java class Body
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Body" :jname "org.allbinary.game.canvas.Body" :f_controls nil :f_vx 0.0 :f_vy 0.0 :f_remainderX 0.0 :f_remainderY 0.0 :f_grounded false :f_footOrigin false :f_graceMillis 0 :f_remainingMillis 0 :f_initialStep false :f_paused false :f_canJump false :f_jump false :f_jumpHeld false :f_touchJumpHeld false :f_jumpSpeed 0.0 :f_customJumpSpeed false :f_evaluator false :f_customSustain false :f_gravity 0.0 :f_maxFall 0.0 :f_customGravity false :f_customMaxFall false :f_flightTime 0.0 :f_flightSpeed 0.0 :f_flightSustain 0.0 :f_sustainLeft 0.0 :f_sustainDuration 0.0 :f_diving false :f_requestDive false :f_dashHeld false :f_dashing false :f_dashReady false :f_facing 0 :f_dashTime 0.0 :f_dashInitial 0.0 :f_dashAcceleration 0.0 :f_dashMax 0.0 :f_dashGravity 0.0 :f_minDuration 0.0 :f_maxDuration 0.0 :f_diveSpeed 0.0 :f_diveGravity 0.0 :f_diveLimit 0.0 :f_move 0 :f_speedLimit 0.0 :f_maxSpeed 0.0 :f_ignoreControls false :f_jumpThrough false :f_climbing false :f_grabLadder false :f_climb 0} jproto))
        (put this :f_controls (array/new-filled 0 nil))
        
        
        
        
        
        
        (put this :f_graceMillis (JR/i32 (- 1)))
        
        (put this :f_initialStep true)
        
        (put this :f_canJump true)
        
        
        
        
        
        
        
        (put this :f_gravity 1000)
        (put this :f_maxFall 700)
        
        
        
        
        
        
        
        
        
        
        
        (put this :f_dashReady true)
        (put this :f_facing 1)
        
        
        
        
        
        
        
        
        
        
        
        (put this :f_speedLimit (JR/i32 (- 1)))
        
        
        
        
        
        
    this))


(set jproto @{:java-type "Body" :java-interfaces [] })

] (eval jform jenv_Body))
(JR/mergeClass (curenv) jenv_Body "Body/")

(set jstatic_WHOLE_OBJECT (fn jstatic_WHOLE_OBJECT []
  (when (= jcell_WHOLE_OBJECT :jnone) (set jcell_WHOLE_OBJECT (JR/tagArray "I" (array/new-filled 0 0))))
  jcell_WHOLE_OBJECT))
(set jsetstatic_WHOLE_OBJECT (fn jsetstatic_WHOLE_OBJECT [value] (set jcell_WHOLE_OBJECT value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPlatformMotion" :jname "org.allbinary.game.canvas.GDPlatformMotion" :f_bodies nil :f_bounds nil :f_surfaces nil :f_ladders nil} jproto))
    (put this :f_bodies (WeakHashMap/jnew_0))
    (put this :f_bounds (IdentityHashMap/jnew_0))
    (put this :f_surfaces (ArrayList/jnew_0))
    (put this :f_ladders (ArrayList/jnew_0))
    this))

    
(set jm_body (fn jm_body [this _layer]
        (if (not (JR/invoke (this :f_bodies) :jm_containsKey _layer))
            (do
            (JR/invoke (this :f_bodies) :jm_put _layer (Body/jnew_0))))
        (JR/invoke (this :f_bodies) :jm_get _layer)))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_surfaces) :jm_clear)
        (JR/invoke (this :f_ladders) :jm_clear)
        (JR/invoke (this :f_bodies) :jm_clear)
        (JR/invoke (this :f_bounds) :jm_clear)))
    
(set jm_beginFrame (fn jm_beginFrame [this]
        (JR/invoke (this :f_surfaces) :jm_clear)
        (JR/invoke (this :f_ladders) :jm_clear)))
    
(set jm_addLadders_1 (fn jm_addLadders_1 [this _platforms]
        (JR/invoke (this :f_ladders) :jm_add _platforms)))
    
(set jm_addLadders_2 (fn jm_addLadders_2 [this _platforms _rectangles]
        (JR/invoke this :jm_addLadders _platforms)
        (JR/invoke (this :f_bounds) :jm_put _platforms _rectangles)))
    
(set jm_addJumpThroughTiles (fn jm_addJumpThroughTiles [this _platforms _rectangles]
        (JR/invoke this :jm_addSurfaces _platforms _rectangles)
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _platforms :jm_size))
                (do
            (JR/invoke this :jm_jumpThrough (JR/invoke _platforms :jm_get _i) true))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_onLadder (fn jm_onLadder [this _layer]
        ((JR/invoke this :jm_body _layer) :f_climbing)))
    
(set jm_nearLadder (fn jm_nearLadder [this _layer]
    (label jreturn
        (var _mid (JR/i32 (+ (JR/invoke _layer :jm_getXP) (JR/idiv ((_layer :f_gdObject) :f_width) 2))))
        (do (def jeach (JR/iterableValues (this :f_ladders))) (var jindex 0)
            (while (< jindex (length jeach)) (var _list (jeach jindex)) (++ jindex)
                (do
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (JR/invoke _list :jm_size))
                    (while true
                (var _ladder (JR/invoke _list :jm_get _i))
                (if (JR/invoke _ladder :jm_isDestroyed)
                    (do
                    (break)))
                (if (JR/invoke (this :f_bounds) :jm_containsKey _list)
                    (do
                    (var _rectangles (JR/invoke (this :f_bounds) :jm_get _list))
                    (do
                        (var _r 0)
                        (while (< (let [jv _r] jv) (length _rectangles))
                            (do
                        (var _left (JR/i32 (+ (JR/invoke _ladder :jm_getXP) (_rectangles _r))))
                        (var _top (JR/i32 (+ (JR/invoke _ladder :jm_getYP) (_rectangles (JR/i32 (+ _r 1))))))
                        (if (and (and (and (>= _mid _left) (< _mid (JR/i32 (+ _left (_rectangles (JR/i32 (+ _r 2))))))) (> (JR/invoke _layer :jm_getY2) _top)) (< (JR/invoke _layer :jm_getYP) (JR/i32 (+ _top (_rectangles (JR/i32 (+ _r 3)))))))
                            (do
                            (return jreturn true))))
                            (do (set _r (JR/i32 (+ _r 4))))))
                    (break)))
                (if (and (and (and (>= _mid (JR/invoke _ladder :jm_getXP)) (< _mid (JR/invoke _ladder :jm_getX2))) (> (JR/invoke _layer :jm_getY2) (JR/invoke _ladder :jm_getYP))) (< (JR/invoke _layer :jm_getYP) (JR/invoke _ladder :jm_getY2)))
                    (do
                    (return jreturn true))) (break))
                    (do (set _i (JR/i32 (+ _i 1)))))))))
        (return jreturn false))))
    
(set jm_addSurfaces_1 (fn jm_addSurfaces_1 [this _platforms]
        (JR/invoke (this :f_surfaces) :jm_add _platforms)))
    
(set jm_contains (fn jm_contains [this _target _x _y]
    (label jreturn
        (do (def jeach (JR/iterableValues (JR/invoke (this :f_bounds) :jm_keySet))) (var jindex 0)
            (while (< jindex (length jeach)) (var _list (jeach jindex)) (++ jindex)
                (while true
            (if (not (JR/invoke _list :jm_contains _target))
                (do
                (break)))
            (var _rectangles (JR/invoke (this :f_bounds) :jm_get _list))
            (do
                (var _r 0)
                (while (< (let [jv _r] jv) (length _rectangles))
                    (do
                (var _left (JR/i32 (+ (JR/invoke _target :jm_getXP) (_rectangles _r))))
                (var _top (JR/i32 (+ (JR/invoke _target :jm_getYP) (_rectangles (JR/i32 (+ _r 1))))))
                (if (and (and (and (>= _x _left) (< _x (JR/i32 (+ _left (_rectangles (JR/i32 (+ _r 2))))))) (>= _y _top)) (< _y (JR/i32 (+ _top (_rectangles (JR/i32 (+ _r 3)))))))
                    (do
                    (return jreturn true))))
                    (do (set _r (JR/i32 (+ _r 4))))))
            (return jreturn false) (break))))
        (return jreturn (and (and (and (>= _x (JR/invoke _target :jm_getXP)) (< _x (JR/invoke _target :jm_getX2))) (>= _y (JR/invoke _target :jm_getYP))) (< _y (JR/invoke _target :jm_getY2)))))))
    
(set jm_addSurfaces_2 (fn jm_addSurfaces_2 [this _platforms _rectangles]
        (JR/invoke this :jm_addSurfaces _platforms)
        (JR/invoke (this :f_bounds) :jm_put _platforms _rectangles)))
    
(set jm_falling (fn jm_falling [this _layer]
        (> ((JR/invoke this :jm_body _layer) :f_vy) 0)))
    
(set jm_grounded (fn jm_grounded [this _layer]
        ((JR/invoke this :jm_body _layer) :f_grounded)))
    
(set jm_markFootOrigin (fn jm_markFootOrigin [this _layer]
        (set ((JR/invoke this :jm_body _layer) :f_footOrigin) true)))
    
(set jm_canJump (fn jm_canJump [this _layer]
        (var _body (JR/invoke this :jm_body _layer))
        (and (not (_body :f_paused)) (or (_body :f_canJump) (JR/lgt (_body :f_remainingMillis) 0)))))
    
(set jm_allowJump (fn jm_allowJump [this _layer]
        (set ((JR/invoke this :jm_body _layer) :f_canJump) true)))
    
(set jm_jumpSpeed_1 (fn jm_jumpSpeed_1 [this _layer]
        ((JR/invoke this :jm_body _layer) :f_jumpSpeed)))
    
(set jm_configureEvaluator (fn jm_configureEvaluator [this _characters _gravity _maxFall _maxSpeed _sustain _height]
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) (JR/invoke _characters :jm_size))
                (while true
            (var _layer (JR/invoke _characters :jm_get _index))
            (var _body (JR/invoke this :jm_body _layer))
            (if (_body :f_evaluator)
                (do
                (break)))
            (set (_body :f_evaluator) true)
            (set (_body :f_gravity) _gravity)
            (set (_body :f_maxFall) _maxFall)
            (set (_body :f_maxSpeed) _maxSpeed)
            (JR/invoke this :jm_setJumpSustain _layer _sustain)
            (JR/invoke this :jm_jumpHeight _layer _height) (break))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_gravity_1 (fn jm_gravity_1 [this _layer]
        ((JR/invoke this :jm_body _layer) :f_gravity)))
    
(set jm_maxFall_1 (fn jm_maxFall_1 [this _layer]
        ((JR/invoke this :jm_body _layer) :f_maxFall)))
    
(set jm_sustain_1 (fn jm_sustain_1 [this _layer]
        ((JR/invoke this :jm_body _layer) :f_sustainDuration)))
    
(set jm_gravity_2 (fn jm_gravity_2 [this _layer _value]
        (var _body (JR/invoke this :jm_body _layer))
        (set (_body :f_gravity) (max 0 _value))
        (set (_body :f_customGravity) true)))
    
(set jm_maxFall_2 (fn jm_maxFall_2 [this _layer _value]
        (var _body (JR/invoke this :jm_body _layer))
        (set (_body :f_maxFall) (max 0 _value))
        (set (_body :f_customMaxFall) true)))
    
(set jm_sustain_2 (fn jm_sustain_2 [this _layer _value]
        (var _body (JR/invoke this :jm_body _layer))
        (set (_body :f_sustainDuration) (max 0 _value))
        (set (_body :f_customSustain) true)))
    
(set jm_jumpHeight (fn jm_jumpHeight [this _layer _height]
        (var _body (JR/invoke this :jm_body _layer))
        (JR/invoke this :jm_jumpSpeed _layer (GDPlatformerTrajectory/jm_speedForHeight _height (_body :f_sustainDuration) (_body :f_gravity) (_body :f_maxFall)))))
    
(set jm_drawJump (fn jm_drawJump [this _layer _painter]
        (var _body (JR/invoke this :jm_body _layer))
        (var _frequency 30)
        (var _samples (JR/i32 (* 3 _frequency)))
        (var _x (JR/tagArray "I" (array/new-filled _samples 0)))
        (var _held (JR/tagArray "I" (array/new-filled _samples 0)))
        (var _released (JR/tagArray "I" (array/new-filled _samples 0)))
        (var _speed (JR/invoke this :jm_maximumSpeed _layer))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _samples)
                (do
            (var _time (/ _index _frequency))
            (set (_x _index) (JR/l2i (JR/javaRound (* _speed _time) false)))
            (set (_held _index) (JR/l2i (JR/javaRound (GDPlatformerTrajectory/jm_jumpY _time (_body :f_sustainDuration) (_body :f_jumpSpeed) (_body :f_gravity) (_body :f_maxFall)) false)))
            (set (_released _index) (JR/l2i (JR/javaRound (GDPlatformerTrajectory/jm_jumpY _time 0 (_body :f_jumpSpeed) (_body :f_gravity) (_body :f_maxFall)) false))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _painter :jm_drawBand _x _held _released)))
    
(set jm_evaluateJump (fn jm_evaluateJump [this _layer _property _value _sustain]
        (var _body (JR/invoke this :jm_body _layer))
        (var _speed (_body :f_jumpSpeed))
        (if (= _property "JumpY")
            (do
            (break (GDPlatformerTrajectory/jm_jumpY _value _sustain _speed (_body :f_gravity) (_body :f_maxFall)))))
        (if (or (= _property "JumpPeakTime") (= _property "JumpPeakY"))
            (do
            (var _peak (GDPlatformerTrajectory/jm_peakTime _sustain _speed (_body :f_gravity) (_body :f_maxFall)))
            (break (if (= _property "JumpPeakTime") _peak (GDPlatformerTrajectory/jm_jumpY _peak _sustain _speed (_body :f_gravity) (_body :f_maxFall))))))
        (break (GDPlatformerTrajectory/jm_crossingTime _value (= _property "JumpDownTime") _sustain _speed (_body :f_gravity) (_body :f_maxFall)))))
    
(set jm_jumpSpeed_2 (fn jm_jumpSpeed_2 [this _layer _value]
        (var _body (JR/invoke this :jm_body _layer))
        (set (_body :f_jumpSpeed) (max 0 _value))
        (set (_body :f_customJumpSpeed) true)))
    
(set jm_coyoteTime (fn jm_coyoteTime [this _layer _seconds]
        (var _body (JR/invoke this :jm_body _layer))
        (if (_body :f_initialStep)
            (do
            (set (_body :f_canJump) false)))
        (set (_body :f_graceMillis) (max 0 (JR/javaRound (* _seconds 1000) false)))))
    
(set jm_canCoyoteJump (fn jm_canCoyoteJump [this _layer]
        (> ((JR/invoke this :jm_body _layer) :f_remainingMillis) 0)))
    
(set jm_jumping (fn jm_jumping [this _layer]
        (and (not (JR/invoke this :jm_onLadder _layer)) (< ((JR/invoke this :jm_body _layer) :f_vy) 0))))
    
(set jm_hasBodies (fn jm_hasBodies [this]
        (not (JR/invoke (this :f_bodies) :jm_isEmpty))))
    
(set jm_usesLayerBounds (fn jm_usesLayerBounds [this _layer]
        (and (JR/invoke (this :f_bodies) :jm_containsKey _layer) (> ((JR/invoke this :jm_body _layer) :f_maxSpeed) 0))))
    
(set jm_horizontalSpeed (fn jm_horizontalSpeed [this _layer]
        ((JR/invoke this :jm_body _layer) :f_vx)))
    
(set jm_moving (fn jm_moving [this _layer]
        (var _body (JR/invoke this :jm_body _layer))
        (or (or (not= (_body :f_vx) 0) (not= (_body :f_vy) 0)) (not= (_body :f_move) 0))))
    
(set jm_movingEvenALittle (fn jm_movingEvenALittle [this _layer]
        (var _body (JR/invoke this :jm_body _layer))
        (or (not= (_body :f_vx) 0) (not= (_body :f_vy) 0))))
    
(set jm_setMaximumSpeed (fn jm_setMaximumSpeed [this _layer _value]
        (set ((JR/invoke this :jm_body _layer) :f_speedLimit) (max 0 _value))))
    
(set jm_maximumSpeed (fn jm_maximumSpeed [this _layer]
        (var _body (JR/invoke this :jm_body _layer))
        (if (>= (_body :f_speedLimit) 0) (_body :f_speedLimit) (_body :f_maxSpeed))))
    
(set jm_ignoreControls (fn jm_ignoreControls [this _layer _ignore]
        (set ((JR/invoke this :jm_body _layer) :f_ignoreControls) _ignore)))
    
(set jm_jumpThrough (fn jm_jumpThrough [this _layer _jumpThrough]
        (set ((JR/invoke this :jm_body _layer) :f_jumpThrough) _jumpThrough)))
    
(set jm_active (fn jm_active [this _layer _active]
        (set ((JR/invoke this :jm_body _layer) :f_paused) (not _active))))
    
(set jm_configureDive (fn jm_configureDive [this _layer _speed _gravity _limit]
        (var _body (JR/invoke this :jm_body _layer))
        (set (_body :f_diveSpeed) _speed)
        (set (_body :f_diveGravity) _gravity)
        (set (_body :f_diveLimit) _limit)))
    
(set jm_configureDash (fn jm_configureDash [this _layer _initial _acceleration _maximum _gravity _minimumTime _maximumTime]
        (var _body (JR/invoke this :jm_body _layer))
        (set (_body :f_dashInitial) _initial)
        (set (_body :f_dashAcceleration) _acceleration)
        (set (_body :f_dashMax) _maximum)
        (set (_body :f_dashGravity) _gravity)
        (set (_body :f_minDuration) _minimumTime)
        (set (_body :f_maxDuration) _maximumTime)))
    
(set jm_dash (fn jm_dash [this _layer]
        (set ((JR/invoke this :jm_body _layer) :f_dashHeld) true)))
    
(set jm_dive (fn jm_dive [this _layer]
        (var _body (JR/invoke this :jm_body _layer))
        (if (and (and (and (not (_body :f_paused)) (not (_body :f_grounded))) (not (_body :f_diving))) (not= (_body :f_vy) 0))
            (do
            (set (_body :f_requestDive) true)))))
    
(set jm_setJumpSustain (fn jm_setJumpSustain [this _layer _seconds]
        (var _body (JR/invoke this :jm_body _layer))
        (if (not (_body :f_customSustain))
            (do
            (set (_body :f_sustainDuration) (max 0 _seconds))))))
    
(set jm_mapControls (fn jm_mapControls [this _layer _up _left _down _right _jump]
        (set ((JR/invoke this :jm_body _layer) :f_controls) @[_up _left _down _right _jump])))
    
(set jm_remappedControls (fn jm_remappedControls [this _layer _state _defaults]
        (var _body (JR/invoke this :jm_body _layer))
        (if (= (length (_body :f_controls)) 0)
            (do
            (if _defaults
                (do
                (JR/invoke this :jm_defaultControls _layer _state)))
            (break)))
        (if (or (_body :f_ignoreControls) (_body :f_paused))
            (do
            (break)))
        (if (JR/invoke _state :jm_held ((_body :f_controls) 0))
            (do
            (JR/invoke this :jm_control _layer "Up")))
        (if (JR/invoke _state :jm_held ((_body :f_controls) 1))
            (do
            (JR/invoke this :jm_control _layer "Left")))
        (if (JR/invoke _state :jm_held ((_body :f_controls) 2))
            (do
            (JR/invoke this :jm_control _layer "Down")))
        (if (JR/invoke _state :jm_held ((_body :f_controls) 3))
            (do
            (JR/invoke this :jm_control _layer "Right")))
        (set (_body :f_jumpHeld) (JR/invoke _state :jm_held ((_body :f_controls) 4)))
        (if (JR/invoke _state :jm_justPressed ((_body :f_controls) 4))
            (do
            (JR/invoke this :jm_control _layer "Jump")))))
    
(set jm_defaultControls (fn jm_defaultControls [this _layer _state]
        (var _body (JR/invoke this :jm_body _layer))
        (if (or (_body :f_ignoreControls) (_body :f_paused))
            (do
            (break)))
        (if (not (JR/invoke (this :f_ladders) :jm_isEmpty))
            (do
            (if (JR/invoke _state :jm_held "Up")
                (do
                (JR/invoke this :jm_control _layer "Up")))
            (if (JR/invoke _state :jm_held "Down")
                (do
                (JR/invoke this :jm_control _layer "Down")))))
        (if (JR/invoke _state :jm_held "Left")
            (do
            (JR/invoke this :jm_control _layer "Left")))
        (if (JR/invoke _state :jm_held "Right")
            (do
            (JR/invoke this :jm_control _layer "Right")))
        (set (_body :f_jumpHeld) (or (or (JR/invoke _state :jm_held "Space") (JR/invoke _state :jm_held "Up")) (JR/invoke _state :jm_held "LShift")))
        (if (or (or (JR/invoke _state :jm_justPressed "Space") (JR/invoke _state :jm_justPressed "Up")) (JR/invoke _state :jm_justPressed "LShift"))
            (do
            (JR/invoke this :jm_control _layer "Jump")))))
    
(set jm_touchControls (fn jm_touchControls [this _layer _state _mapper _sticks _buttons]
    (label jreturn
        (var _body (JR/invoke this :jm_body _layer))
        (if (or (_body :f_paused) (not (JR/invoke _state :jm_enabled _layer _mapper)))
            (do
            (set (_body :f_touchJumpHeld) false)
            (return jreturn)))
        (do
            (var _i 0)
            (var jbreak false)
            (while (and (not jbreak) (< (let [jv _i] jv) (JR/invoke _sticks :jm_size)))
                (while true
            (var _stick (JR/invoke _sticks :jm_get _i))
            (if (<= (JR/invoke _state :jm_joystick _stick false) 0.2)
                (do
                (break)))
            (var _direction (JR/invoke _state :jm_joystick _stick true))
            (var _angle (math/abs _direction))
            (if (< _angle 67.5)
                (do
                (JR/invoke this :jm_control _layer "Right")))
            (if (> _angle 112.5)
                (do
                (JR/invoke this :jm_control _layer "Left")))
            (if (and (and (not (JR/invoke (this :f_ladders) :jm_isEmpty)) (> _angle 22.5)) (< _angle 157.5))
                (do
                (JR/invoke this :jm_control _layer (if (< _direction 0) "Up" "Down"))))
            (do (set jbreak true) (break)) (break))
                (unless jbreak (set _i (JR/i32 (+ _i 1))))))
        (var _pressed (JR/invoke _state :jm_pressingAny _buttons))
        (if (and _pressed (not (_body :f_touchJumpHeld)))
            (do
            (JR/invoke this :jm_control _layer "Jump")))
        (set (_body :f_touchJumpHeld) _pressed)
        (set (_body :f_jumpHeld) (JR/bitOr (_body :f_jumpHeld) _pressed)))))
    
(set jm_control (fn jm_control [this _layer _command]
        (var _body (JR/invoke this :jm_body _layer))
        (if (JR/equalsIgnoreCase "Jump" _command)
            (do
            (set (_body :f_jump) true)
            (set (_body :f_jumpHeld) true)))
        (if (JR/equalsIgnoreCase "Ladder" _command)
            (do
            (set (_body :f_grabLadder) true)))
        (if (JR/equalsIgnoreCase "Up" _command)
            (do
            (set (_body :f_climb) (JR/i32 (- 1)))))
        (if (JR/equalsIgnoreCase "Down" _command)
            (do
            (set (_body :f_climb) 1)))
        (if (JR/equalsIgnoreCase "Right" _command)
            (do
            (set (_body :f_move) (JR/i32 (+ (_body :f_move) 1)))))
        (if (JR/equalsIgnoreCase "Left" _command)
            (do
            (set (_body :f_move) (JR/i32 (- (_body :f_move) 1)))))))
    
(set jm_step (fn jm_step [this _layer _elapsed _gravity _maxFall _jump _maxSpeed _acceleration _deceleration]
    (label jreturn
        (if (or (JR/lle _elapsed 0) (JR/invoke _layer :jm_isDestroyed))
            (do
            (return jreturn)))
        (var _body (JR/invoke this :jm_body _layer))
        (if (not (_body :f_customJumpSpeed))
            (do
            (set (_body :f_jumpSpeed) _jump)))
        (if (not (_body :f_customGravity))
            (do
            (set (_body :f_gravity) _gravity)))
        (if (not (_body :f_customMaxFall))
            (do
            (set (_body :f_maxFall) _maxFall)))
        (if (_body :f_paused)
            (do
            (return jreturn)))
        (set (_body :f_maxSpeed) _maxSpeed)
        (var _limit (JR/invoke this :jm_maximumSpeed _layer))
        (var _seconds (/ (JR/l2d (min _elapsed 100)) 1000.0))
        (if (JR/lgt (_body :f_remainingMillis) 0)
            (do
            (set (_body :f_remainingMillis) (max 0 (JR/lsub (_body :f_remainingMillis) _elapsed)))))
        (var _ladder (and (and (not (JR/invoke (this :f_ladders) :jm_isEmpty)) (or (or (_body :f_climbing) (_body :f_grabLadder)) (not= (_body :f_climb) 0))) (JR/invoke this :jm_nearLadder _layer)))
        (set (_body :f_climbing) (and _ladder (or (not (_body :f_jump)) (not= (_body :f_climb) 0))))
        (set (_body :f_grabLadder) false)
        (if (_body :f_climbing)
            (do
            (set (_body :f_jump) false)
            (set (_body :f_canJump) true)
            (set (_body :f_sustainLeft) 0)))
        (var _takingOff (and (or (_body :f_canJump) (JR/lgt (_body :f_remainingMillis) 0)) (_body :f_jump)))
        (if _takingOff
            (do
            (set (_body :f_remainingMillis) 0)
            (set (_body :f_vy) (- (_body :f_jumpSpeed)))
            (if (_body :f_evaluator)
                (do
                (set (_body :f_flightTime) 0)
                (set (_body :f_flightSpeed) (_body :f_jumpSpeed))
                (set (_body :f_flightSustain) (_body :f_sustainDuration))))
            (set (_body :f_sustainLeft) (_body :f_sustainDuration))
            (set (_body :f_canJump) false)))
        (set (_body :f_jump) false)
        (if (and (not (_body :f_dashing)) (not= (_body :f_move) 0))
            (do
            (set (_body :f_facing) (if (< (_body :f_move) 0) (JR/i32 (- 1)) 1))))
        (if (and (and (_body :f_dashHeld) (_body :f_dashReady)) (> (_body :f_maxDuration) 0))
            (do
            (set (_body :f_dashReady) false)
            (set (_body :f_dashing) true)
            (set (_body :f_dashTime) 0)
            (set (_body :f_vx) (* (_body :f_facing) (_body :f_dashInitial)))
            (set (_body :f_vy) 0)
            (set (_body :f_remainderY) 0)))
        (if (and (_body :f_dashing) (or (or (_body :f_requestDive) (>= (_body :f_dashTime) (_body :f_maxDuration))) (and (not (_body :f_dashHeld)) (>= (_body :f_dashTime) (_body :f_minDuration)))))
            (do
            (set (_body :f_dashing) false)))
        (if (and (and (not (_body :f_dashHeld)) (_body :f_grounded)) (not (_body :f_dashing)))
            (do
            (set (_body :f_dashReady) true)))
        (set (_body :f_dashHeld) false)
        (if (_body :f_dashing)
            (do
            (set (_body :f_dashTime) (+ (_body :f_dashTime) _seconds))
            (set (_body :f_vx) (* (_body :f_facing) (min (_body :f_dashMax) (+ (math/abs (_body :f_vx)) (* (_body :f_dashAcceleration) _seconds))))))
            (if (not= (_body :f_move) 0)
            (do
            (set (_body :f_vx) (max (- _limit) (min _limit (JR/add (_body :f_vx) (* (* (cmp (_body :f_move) 0) _acceleration) _seconds) false)))))
            (do
            (set (_body :f_vx) (* (cmp (_body :f_vx) 0) (max 0 (- (math/abs (_body :f_vx)) (* _deceleration _seconds))))))))
        (set (_body :f_move) 0)
        (if (and (_body :f_requestDive) (> (_body :f_diveLimit) 0))
            (do
            (set (_body :f_diving) true)
            (set (_body :f_remainingMillis) 0)
            (set (_body :f_canJump) false)
            (set (_body :f_vy) (_body :f_diveSpeed))
            (set (_body :f_remainderY) 0)))
        (set (_body :f_requestDive) false)
        (if (and (not (_body :f_jumpHeld)) (_body :f_evaluator))
            (do
            (set (_body :f_flightSustain) (min (_body :f_flightTime) (_body :f_flightSustain)))))
        (if (or (or (or (not (_body :f_jumpHeld)) (>= (_body :f_vy) 0)) (_body :f_dashing)) (_body :f_diving))
            (do
            (set (_body :f_sustainLeft) 0)))
        (set (_body :f_jumpHeld) false)
        (var _sustained (min _seconds (_body :f_sustainLeft)))
        (set (_body :f_sustainLeft) (- (_body :f_sustainLeft) _sustained))
        (set (_body :f_remainderX) (+ (_body :f_remainderX) (* (_body :f_vx) _seconds)))
        (if (and (and (and (and (_body :f_evaluator) (> (_body :f_flightSpeed) 0)) (not (_body :f_diving))) (not (_body :f_dashing))) (not (_body :f_climbing)))
            (do
            (var _before (GDPlatformerTrajectory/jm_jumpY (_body :f_flightTime) (_body :f_flightSustain) (_body :f_flightSpeed) (_body :f_gravity) (_body :f_maxFall)))
            (set (_body :f_flightTime) (+ (_body :f_flightTime) _seconds))
            (var _after (GDPlatformerTrajectory/jm_jumpY (_body :f_flightTime) (_body :f_flightSustain) (_body :f_flightSpeed) (_body :f_gravity) (_body :f_maxFall)))
            (set (_body :f_vy) (/ (- _after _before) _seconds))
            (set (_body :f_remainderY) (+ (_body :f_remainderY) (- _after _before))))
            (do
            (set (_body :f_flightSpeed) 0)
            (set (_body :f_vy) (if (_body :f_diving) (min (_body :f_diveLimit) (+ (_body :f_vy) (* (_body :f_diveGravity) _seconds))) (min (_body :f_maxFall) (+ (_body :f_vy) (* (if (_body :f_dashing) (_body :f_dashGravity) (_body :f_gravity)) (- _seconds _sustained))))))
            (if (_body :f_climbing)
                (do
                (set (_body :f_vy) (* (_body :f_climb) _limit))))
            (set (_body :f_remainderY) (+ (_body :f_remainderY) (* (_body :f_vy) _seconds)))))
        (set (_body :f_climb) 0)
        (var _dx (JR/d2i (_body :f_remainderX)))
        (var _dy (JR/d2i (_body :f_remainderY)))
        (set (_body :f_remainderX) (- (_body :f_remainderX) _dx))
        (set (_body :f_remainderY) (- (_body :f_remainderY) _dy))
        (var _x (JR/i32 (+ (JR/invoke _layer :jm_getXP) _dx)))
        (var _y (JR/i32 (+ (JR/invoke _layer :jm_getYP) _dy)))
        (var _height (JR/i32 (- (JR/invoke _layer :jm_getY2) (JR/invoke _layer :jm_getYP))))
        (var _wasGrounded (_body :f_grounded))
        (set (_body :f_grounded) false)
        (do (def jeach (JR/iterableValues (this :f_surfaces))) (var jindex 0)
            (while (< jindex (length jeach)) (var _platforms (jeach jindex)) (++ jindex)
                (do
            (var _fixed (JR/invoke (this :f_bounds) :jm_getOrDefault _platforms (jstatic_WHOLE_OBJECT)))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (JR/invoke _platforms :jm_size))
                    (while true
                (var _platform (JR/invoke _platforms :jm_get _i))
                (if (or (= _platform _layer) (JR/invoke _platform :jm_isDestroyed))
                    (do
                    (break)))
                (var _field (not= (_platform :f_field) (GDMarchingField/jstatic_EMPTY)))
                (var _grid (not= (_platform :f_grid) (GDMutableGrid/jstatic_EMPTY)))
                (var _rectangles (if _field (JR/invoke (_platform :f_field) :jm_hitboxes) (if _grid ((_platform :f_grid) :f_bounds) _fixed)))
                (var _whole (= (length _rectangles) 0))
                (if (and (or _field _grid) _whole)
                    (do
                    (break)))
                (do
                    (var _r 0)
                    (while (< (let [jv _r] jv) (max 4 (length _rectangles)))
                        (while true
                    (var _left (JR/i32 (+ (if _field 0 (JR/invoke _platform :jm_getXP)) (if _whole 0 (_rectangles _r)))))
                    (var _right (if _whole (JR/invoke _platform :jm_getX2) (JR/i32 (+ _left (_rectangles (JR/i32 (+ _r 2)))))))
                    (if (or (>= _x _right) (<= (JR/i32 (+ (JR/invoke _layer :jm_getX2) _dx)) _left))
                        (do
                        (break)))
                    (var _top (JR/i32 (+ (if _field 0 (JR/invoke _platform :jm_getYP)) (if _whole 0 (_rectangles (JR/i32 (+ _r 1)))))))
                    (var _bottom (if _whole (JR/invoke _platform :jm_getY2) (JR/i32 (+ _top (_rectangles (JR/i32 (+ _r 3)))))))
                    (var _footAtTop (and (and (_body :f_initialStep) (_body :f_footOrigin)) (= (JR/invoke _layer :jm_getYP) _top)))
                    (var _startsOnFloor (and (and (and (or (_body :f_initialStep) _grid) (not ((JR/invoke this :jm_body _platform) :f_jumpThrough))) (or _footAtTop (<= (JR/i32 (+ (JR/invoke _layer :jm_getYP) (JR/idiv _height 2))) _top))) (> (JR/invoke _layer :jm_getY2) _top)))
                    (if (and (and (>= (_body :f_vy) 0) (or (<= (JR/invoke _layer :jm_getY2) _top) _startsOnFloor)) (>= (JR/i32 (+ _y _height)) _top))
                        (do
                        (set _y (JR/i32 (- _top _height)))
                        (set (_body :f_flightSpeed) 0)
                        (set (_body :f_grounded) true)
                        (set (_body :f_diving) false)
                        (set (_body :f_canJump) true)
                        (set (_body :f_vy) 0)
                        (set (_body :f_remainderY) 0))
                        (if (and (and (and (not ((JR/invoke this :jm_body _platform) :f_jumpThrough)) (< (_body :f_vy) 0)) (>= (JR/invoke _layer :jm_getYP) _bottom)) (<= _y _bottom))
                        (do
                        (set _y _bottom)
                        (set (_body :f_flightSpeed) 0)
                        (set (_body :f_vy) 0)
                        (set (_body :f_remainderY) 0)))) (break))
                        (do (set _r (JR/i32 (+ _r 4)))))) (break))
                    (do (set _i (JR/i32 (+ _i 1)))))))))
        (if (_body :f_grounded)
            (do
            (set (_body :f_remainingMillis) 0))
            (if (and (and _wasGrounded (not _takingOff)) (JR/lge (_body :f_graceMillis) 0))
            (do
            (set (_body :f_canJump) false)
            (set (_body :f_remainingMillis) (_body :f_graceMillis)))))
        (set (_body :f_initialStep) false)
        (JR/invoke _layer :jm_setPosition _x _y (JR/invoke _layer :jm_getZP))
        (JR/invoke _layer :jm_updateGDObject _elapsed))))

(set jproto @{:java-type "GDPlatformMotion" :java-interfaces [] :jm_body jm_body :types_jm_body_1 ["Any" "GDGameLayer" ]  :jm_body_1 jm_body :jm_reset jm_reset :jm_reset_0 jm_reset :jm_beginFrame jm_beginFrame :jm_beginFrame_0 jm_beginFrame :jm_addLadders_1 jm_addLadders_1 :types_jm_addLadders_1 ["Any" "BasicArrayList" ]  :jm_addLadders_2 jm_addLadders_2 :types_jm_addLadders_2 ["Any" "BasicArrayList" "[I" ]  :jm_addJumpThroughTiles jm_addJumpThroughTiles :types_jm_addJumpThroughTiles_2 ["Any" "BasicArrayList" "[I" ]  :jm_addJumpThroughTiles_2 jm_addJumpThroughTiles :jm_onLadder jm_onLadder :types_jm_onLadder_1 ["Any" "GDGameLayer" ]  :jm_onLadder_1 jm_onLadder :jm_nearLadder jm_nearLadder :types_jm_nearLadder_1 ["Any" "GDGameLayer" ]  :jm_nearLadder_1 jm_nearLadder :jm_addSurfaces_1 jm_addSurfaces_1 :types_jm_addSurfaces_1 ["Any" "BasicArrayList" ]  :jm_contains jm_contains :types_jm_contains_3 ["Any" "GDGameLayer" "INT" "INT" ]  :jm_contains_3 jm_contains :jm_addSurfaces_2 jm_addSurfaces_2 :types_jm_addSurfaces_2 ["Any" "BasicArrayList" "[I" ]  :jm_falling jm_falling :types_jm_falling_1 ["Any" "GDGameLayer" ]  :jm_falling_1 jm_falling :jm_grounded jm_grounded :types_jm_grounded_1 ["Any" "GDGameLayer" ]  :jm_grounded_1 jm_grounded :jm_markFootOrigin jm_markFootOrigin :types_jm_markFootOrigin_1 ["Any" "GDGameLayer" ]  :jm_markFootOrigin_1 jm_markFootOrigin :jm_canJump jm_canJump :types_jm_canJump_1 ["Any" "GDGameLayer" ]  :jm_canJump_1 jm_canJump :jm_allowJump jm_allowJump :types_jm_allowJump_1 ["Any" "GDGameLayer" ]  :jm_allowJump_1 jm_allowJump :jm_jumpSpeed_1 jm_jumpSpeed_1 :types_jm_jumpSpeed_1 ["Any" "GDGameLayer" ]  :jm_configureEvaluator jm_configureEvaluator :types_jm_configureEvaluator_6 ["Any" "BasicArrayList" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_configureEvaluator_6 jm_configureEvaluator :jm_gravity_1 jm_gravity_1 :types_jm_gravity_1 ["Any" "GDGameLayer" ]  :jm_maxFall_1 jm_maxFall_1 :types_jm_maxFall_1 ["Any" "GDGameLayer" ]  :jm_sustain_1 jm_sustain_1 :types_jm_sustain_1 ["Any" "GDGameLayer" ]  :jm_gravity_2 jm_gravity_2 :types_jm_gravity_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_maxFall_2 jm_maxFall_2 :types_jm_maxFall_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_sustain_2 jm_sustain_2 :types_jm_sustain_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_jumpHeight jm_jumpHeight :types_jm_jumpHeight_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_jumpHeight_2 jm_jumpHeight :jm_drawJump jm_drawJump :types_jm_drawJump_2 ["Any" "GDGameLayer" "GDPrimitiveDrawing" ]  :jm_drawJump_2 jm_drawJump :jm_evaluateJump jm_evaluateJump :types_jm_evaluateJump_4 ["Any" "GDGameLayer" "String" "DOUBLE" "DOUBLE" ]  :jm_evaluateJump_4 jm_evaluateJump :jm_jumpSpeed_2 jm_jumpSpeed_2 :types_jm_jumpSpeed_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_coyoteTime jm_coyoteTime :types_jm_coyoteTime_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_coyoteTime_2 jm_coyoteTime :jm_canCoyoteJump jm_canCoyoteJump :types_jm_canCoyoteJump_1 ["Any" "GDGameLayer" ]  :jm_canCoyoteJump_1 jm_canCoyoteJump :jm_jumping jm_jumping :types_jm_jumping_1 ["Any" "GDGameLayer" ]  :jm_jumping_1 jm_jumping :jm_hasBodies jm_hasBodies :jm_hasBodies_0 jm_hasBodies :jm_usesLayerBounds jm_usesLayerBounds :types_jm_usesLayerBounds_1 ["Any" "GDGameLayer" ]  :jm_usesLayerBounds_1 jm_usesLayerBounds :jm_horizontalSpeed jm_horizontalSpeed :types_jm_horizontalSpeed_1 ["Any" "GDGameLayer" ]  :jm_horizontalSpeed_1 jm_horizontalSpeed :jm_moving jm_moving :types_jm_moving_1 ["Any" "GDGameLayer" ]  :jm_moving_1 jm_moving :jm_movingEvenALittle jm_movingEvenALittle :types_jm_movingEvenALittle_1 ["Any" "GDGameLayer" ]  :jm_movingEvenALittle_1 jm_movingEvenALittle :jm_setMaximumSpeed jm_setMaximumSpeed :types_jm_setMaximumSpeed_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_setMaximumSpeed_2 jm_setMaximumSpeed :jm_maximumSpeed jm_maximumSpeed :types_jm_maximumSpeed_1 ["Any" "GDGameLayer" ]  :jm_maximumSpeed_1 jm_maximumSpeed :jm_ignoreControls jm_ignoreControls :types_jm_ignoreControls_2 ["Any" "GDGameLayer" "BOOLEAN" ]  :jm_ignoreControls_2 jm_ignoreControls :jm_jumpThrough jm_jumpThrough :types_jm_jumpThrough_2 ["Any" "GDGameLayer" "BOOLEAN" ]  :jm_jumpThrough_2 jm_jumpThrough :jm_active jm_active :types_jm_active_2 ["Any" "GDGameLayer" "BOOLEAN" ]  :jm_active_2 jm_active :jm_configureDive jm_configureDive :types_jm_configureDive_4 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_configureDive_4 jm_configureDive :jm_configureDash jm_configureDash :types_jm_configureDash_7 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_configureDash_7 jm_configureDash :jm_dash jm_dash :types_jm_dash_1 ["Any" "GDGameLayer" ]  :jm_dash_1 jm_dash :jm_dive jm_dive :types_jm_dive_1 ["Any" "GDGameLayer" ]  :jm_dive_1 jm_dive :jm_setJumpSustain jm_setJumpSustain :types_jm_setJumpSustain_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_setJumpSustain_2 jm_setJumpSustain :jm_mapControls jm_mapControls :types_jm_mapControls_6 ["Any" "GDGameLayer" "String" "String" "String" "String" "String" ]  :jm_mapControls_6 jm_mapControls :jm_remappedControls jm_remappedControls :types_jm_remappedControls_3 ["Any" "GDGameLayer" "GDInstructionState" "BOOLEAN" ]  :jm_remappedControls_3 jm_remappedControls :jm_defaultControls jm_defaultControls :types_jm_defaultControls_2 ["Any" "GDGameLayer" "GDInstructionState" ]  :jm_defaultControls_2 jm_defaultControls :jm_touchControls jm_touchControls :types_jm_touchControls_5 ["Any" "GDGameLayer" "GDInstructionState" "String" "BasicArrayList" "BasicArrayList" ]  :jm_touchControls_5 jm_touchControls :jm_control jm_control :types_jm_control_2 ["Any" "GDGameLayer" "String" ]  :jm_control_2 jm_control :jm_step jm_step :types_jm_step_8 ["Any" "GDGameLayer" "LONG" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_step_8 jm_step})


