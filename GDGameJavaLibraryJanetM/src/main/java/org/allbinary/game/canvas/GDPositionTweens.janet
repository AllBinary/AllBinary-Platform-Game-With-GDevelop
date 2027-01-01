# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/HashSet :as HashSet)
(import ../../../../java/util/WeakHashMap :as WeakHashMap)
(import ../../../../java/lang/Math :as Math)

# Updates position relative to the layer's current position, including camera scrolling. 
# Java class GDPositionTweens
(var jproto nil)
(var jnew_0 nil)
(var jm_eased nil)
(var jm_startCamera nil)
(var jm_startSceneVariable nil)
(var jm_startVariable nil)
(var jm_stop nil)
(var jm_clear nil)
(var jm_finished nil)
(var jm_complete nil)
(var jm_progress_3 nil)
(var jm_playing nil)
(var jm_start nil)
(var jm_startSize nil)
(var jm_startOpacity nil)
(var jm_startScale nil)
(var jm_startAngle nil)
(var jm_startPosition nil)
(var jm_schedule nil)
(var jm_update_1 nil)
(JR/aliasClass (curenv) "GDPositionTweens/")
(var CameraTransition/jproto nil)
(var CameraTransition/jnew_7 nil)
(var CameraTransition/jm_update_1 nil)
(var SceneTransition/jproto nil)
(var SceneTransition/jnew_8 nil)
(var SceneTransition/jm_update_1 nil)
(var Transition/jproto nil)
(var Transition/jnew_8 nil)
(var Transition/jm_progress_1 nil)
(var Transition/jm_update_1 nil)
(var Transition/jm_apply_1 nil)
(var VariableTransition/jproto nil)
(var VariableTransition/jnew_9 nil)
(var VariableTransition/jm_apply_1 nil)

# Java member class CameraTransition
(def- jenv_CameraTransition (make-env (curenv)))
(each jform '[
# Java class CameraTransition
(var jproto nil)
(var jnew_7 nil)
(var jm_update_1 nil)

        
(set jnew_7 (fn jnew_7 [_state _name _layer _x _y _easing _duration]
    (var this (JR/constructorTable @{:jclass "CameraTransition" :jname "org.allbinary.game.canvas.CameraTransition" :f_state nil :f_name nil :f_layer nil :f_easing nil :f_fromX 0 :f_fromY 0 :f_toX 0.0 :f_toY 0.0 :f_start 0 :f_duration 0} jproto))
        
        
        
        
        
        
        
        
        
        
            (set (this :f_state) _state)
            (set (this :f_name) _name)
            (set (this :f_layer) _layer)
            (set (this :f_easing) _easing)
            (set (this :f_fromX) (JR/invoke _state :jm_cameraLeft _layer))
            (set (this :f_fromY) (JR/invoke _state :jm_cameraTop _layer))
            (set (this :f_toX) _x)
            (set (this :f_toY) _y)
            (set (this :f_start) (JR/invoke _state :jm_sceneTime))
            (set (this :f_duration) _duration)
    this))
        
(set jm_update_1 (fn jm_update_1 [this _now]
            (var _t (if (JR/lle (this :f_duration) 0) 1 (max 0 (min 1 (/ (JR/l2d (JR/lsub _now (this :f_start))) (JR/l2d (this :f_duration)))))))
            (var _progress (if (>= _t 1) 1 (GDPositionTweens/jm_eased _t (this :f_easing))))
            (JR/invoke (this :f_state) :jm_centerWorldView (this :f_layer) (JR/l2i (JR/javaRound (+ (this :f_fromX) (* (- (this :f_toX) (this :f_fromX)) _progress)) false)) (JR/l2i (JR/javaRound (+ (this :f_fromY) (* (- (this :f_toY) (this :f_fromY)) _progress)) false)))
            (>= _t 1)))

(set jproto @{:java-type "CameraTransition" :java-interfaces [] :jm_update_1 jm_update_1})

] (eval jform jenv_CameraTransition))
(JR/mergeClass (curenv) jenv_CameraTransition "CameraTransition/")

# Java member class SceneTransition
(def- jenv_SceneTransition (make-env (curenv)))
(each jform '[
# Java class SceneTransition
(var jproto nil)
(var jnew_8 nil)
(var jm_update_1 nil)

        
(set jnew_8 (fn jnew_8 [_scene _variables _name _path _target _easing _start _duration]
    (var this (JR/constructorTable @{:jclass "SceneTransition" :jname "org.allbinary.game.canvas.SceneTransition" :f_scene nil :f_variables nil :f_name nil :f_path nil :f_easing nil :f_initial 0.0 :f_target 0.0 :f_start 0 :f_duration 0} jproto))
        
        
        
        
        
        
        
        
        
            (set (this :f_scene) _scene)
            (set (this :f_variables) _variables)
            (set (this :f_name) _name)
            (set (this :f_path) _path)
            (set (this :f_target) _target)
            (set (this :f_easing) _easing)
            (set (this :f_start) _start)
            (set (this :f_duration) _duration)
            (var _value (JR/invoke _variables :jm_get _scene _path))
            (set (this :f_initial) (if (JR/instanceOf _value "Number") (JR/invoke _value :jm_doubleValue) 0))
    this))
        
(set jm_update_1 (fn jm_update_1 [this _now]
            (var _t (if (JR/lle (this :f_duration) 0) 1 (min 1 (max 0 (/ (JR/l2d (JR/lsub _now (this :f_start))) (JR/l2d (this :f_duration)))))))
            (var _value (if (>= _t 1) (this :f_target) (JR/add (this :f_initial) (* (- (this :f_target) (this :f_initial)) (GDPositionTweens/jm_eased _t (this :f_easing))) false)))
            (JR/invoke (this :f_variables) :jm_set (this :f_scene) (this :f_path) _value)
            (>= _t 1)))

(set jproto @{:java-type "SceneTransition" :java-interfaces [] :jm_update_1 jm_update_1})

] (eval jform jenv_SceneTransition))
(JR/mergeClass (curenv) jenv_SceneTransition "SceneTransition/")

# Java member class Transition
(def- jenv_Transition (make-env (curenv)))
(each jform '[
# Java class Transition
(var jproto nil)
(var jnew_8 nil)
(var jm_progress_1 nil)
(var jm_update_1 nil)
(var jm_apply_1 nil)

        
(set jnew_8 (fn jnew_8 [_layer _name _horizontal _target _easing _start _duration _destroy]
    (var this (JR/constructorTable @{:jclass "Transition" :jname "org.allbinary.game.canvas.Transition" :f_layer nil :f_owner nil :f_name nil :f_horizontal false :f_distance 0.0 :f_angular false :f_resizing false :f_scaling false :f_initialScaleX 0.0 :f_initialScaleY 0.0 :f_initialSize 0 :f_alpha false :f_initialOpacity 0.0 :f_initialAngle 0 :f_easing nil :f_start 0 :f_duration 0 :f_destroy false :f_advanced 0 :f_otherDistance 0.0 :f_otherAdvanced 0} jproto))
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
            (set (this :f_layer) _layer)
            (set (this :f_owner) (_layer :f_gdObject))
            (set (this :f_name) _name)
            (set (this :f_horizontal) _horizontal)
            (set (this :f_distance) (- _target (if _horizontal (JR/invoke _layer :jm_getXP) (JR/invoke _layer :jm_getYP))))
            (set (this :f_easing) _easing)
            (set (this :f_start) _start)
            (set (this :f_duration) _duration)
            (set (this :f_destroy) _destroy)
    this))
        
(set jm_progress_1 (fn jm_progress_1 [this _now]
            (if (JR/lle (this :f_duration) 0) 1.0 (max 0 (min 1 (/ (JR/l2d (JR/lsub _now (this :f_start))) (JR/l2d (this :f_duration))))))))
        
(set jm_update_1 (fn jm_update_1 [this _now]
            (if (or (not= ((this :f_layer) :f_gdObject) (this :f_owner)) (JR/invoke (this :f_layer) :jm_isDestroyed))
                (do
                (break true)))
            (var _t (JR/invoke this :jm_progress _now))
            (JR/invoke this :jm_apply (GDPositionTweens/jm_eased _t (this :f_easing)))
            (if (and (>= _t 1) (this :f_destroy))
                (do
                (JR/invoke (this :f_layer) :jm_setDestroyed true)))
            (break (>= _t 1))))
        
(set jm_apply_1 (fn jm_apply_1 [this _progress]
            (var _amount (JR/l2i (JR/javaRound (* (this :f_distance) _progress) false)))
            (var _delta (JR/i32 (- _amount (this :f_advanced))))
            (set (this :f_advanced) _amount)
            (var _otherAmount (JR/l2i (JR/javaRound (* (this :f_otherDistance) _progress) false)))
            (var _otherDelta (JR/i32 (- _otherAmount (this :f_otherAdvanced))))
            (set (this :f_otherAdvanced) _otherAmount)
            (if (this :f_scaling)
                (do
                (set ((this :f_owner) :f_scaleX) (JR/f32 (+ (this :f_initialScaleX) (* (this :f_distance) _progress))))
                (set ((this :f_owner) :f_scaleY) (JR/f32 (+ (this :f_initialScaleY) (* (this :f_otherDistance) _progress))))
                (JR/invoke (this :f_layer) :jm_updateGDObject 0))
                (if (this :f_resizing)
                (do
                (var _dimension (max 0 (JR/i32 (+ (this :f_initialSize) _amount))))
                (JR/invoke ((this :f_layer) :f_gdObject) :jm_updateSize (if (this :f_horizontal) _dimension (((this :f_layer) :f_gdObject) :f_width)) (if (this :f_horizontal) (((this :f_layer) :f_gdObject) :f_height) _dimension))
                (JR/invoke (this :f_layer) :jm_updateSize))
                (if (this :f_alpha)
                (do
                (set (((this :f_layer) :f_gdObject) :f_opacity) (JR/f32 (+ (this :f_initialOpacity) (* (this :f_distance) _progress))))
                (JR/invoke (this :f_layer) :jm_updateGDObject 0))
                (if (this :f_angular)
                (do
                (if (not= _delta 0)
                    (do
                    (JR/invoke ((this :f_layer) :f_gdObject) :jm_setAngle (JR/i16 (JR/i32 (+ (this :f_initialAngle) _amount))) (this :f_layer)))))
                (if (or (not= _delta 0) (not= _otherDelta 0))
                (do
                (JR/invoke (this :f_layer) :jm_setPosition (JR/i32 (+ (JR/invoke (this :f_layer) :jm_getXP) (if (this :f_horizontal) _delta _otherDelta))) (JR/i32 (+ (JR/invoke (this :f_layer) :jm_getYP) (if (this :f_horizontal) _otherDelta _delta))) (JR/invoke (this :f_layer) :jm_getZP))
                (JR/invoke (this :f_layer) :jm_updateGDObject 0)))))))))

(set jproto @{:java-type "Transition" :java-interfaces [] :jm_progress_1 jm_progress_1 :jm_update_1 jm_update_1 :jm_apply_1 jm_apply_1})

] (eval jform jenv_Transition))
(JR/mergeClass (curenv) jenv_Transition "Transition/")

# Java member class VariableTransition
(def- jenv_VariableTransition (make-env (curenv)))
(each jform '[
# Java class VariableTransition
(var jproto nil)
(var jnew_9 nil)
(var jm_apply_1 nil)

        
(set jnew_9 (fn jnew_9 [_layer _name _path _variables _target _easing _start _duration _destroy]
    (var this (JR/constructorTable @{:jclass "VariableTransition" :jname "org.allbinary.game.canvas.VariableTransition" :f_variables nil :f_path nil :f_initial 0.0 :f_target 0.0} jproto))
            (JR/initReceiver this Transition/jproto Transition/jnew_8 _layer _name true (JR/invoke _layer :jm_getXP) _easing _start _duration _destroy)
        
        
        
        
            (set (this :f_variables) _variables)
            (set (this :f_path) _path)
            (set (this :f_target) _target)
            (var _value (JR/invoke _variables :jm_get (this :f_owner) _path))
            (set (this :f_initial) (if (JR/instanceOf _value "Number") (JR/invoke _value :jm_doubleValue) 0.0))
    this))
        
(set jm_apply_1 (fn jm_apply_1 [this _progress]
            (JR/invoke (this :f_variables) :jm_set (this :f_owner) (this :f_path) (if (= _progress 1.0) (this :f_target) (+ (this :f_initial) (* (- (this :f_target) (this :f_initial)) _progress))))))

(set jproto (table/setproto @{:java-type "VariableTransition" :java-interfaces [] :jm_apply_1 jm_apply_1} Transition/jproto))

] (eval jform jenv_VariableTransition))
(JR/mergeClass (curenv) jenv_VariableTransition "VariableTransition/")

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPositionTweens" :jname "org.allbinary.game.canvas.GDPositionTweens" :f_lockObject nil :f_active nil :f_sceneTransitions nil :f_cameraTransitions nil :f_completed nil} jproto))
    (put this :f_lockObject (JR/newJObject "Object"))
    (put this :f_active (ArrayList/jnew_0))
    (put this :f_sceneTransitions (ArrayList/jnew_0))
    (put this :f_cameraTransitions (ArrayList/jnew_0))
    (put this :f_completed (WeakHashMap/jnew_0))
    this))

    
(set jm_eased (fn jm_eased [_t _easing]
        (var _progress 0.0)
        (if (or (= "swingFrom" _easing) (= "easeInBack" _easing))
            (do
            (set _progress (* (* _t _t) (- (* 2.70158 _t) 1.70158))))
            (if (or (= "swingTo" _easing) (= "easeOutBack" _easing))
            (do
            (var _u (- _t 1))
            (set _progress (+ (* (* _u _u) (+ (* 2.70158 _u) 1.70158)) 1)))
            (if (= "bouncePast" _easing)
            (do
            (var _center (if (< _t (/ 1 2.75)) 0 (if (< _t (/ 2 2.75)) 1.5 (if (< _t (/ 2.5 2.75)) 2.25 2.625))))
            (var _distance (- (* 2.75 _t) _center))
            (set _progress (if (= _center 0) (* _distance _distance) (- (if (= _center 1.5) 1.25 (if (= _center 2.25) 1.0625 1.015625)) (* _distance _distance)))))
            (if (= "easeOutQuad" _easing)
            (do
            (set _progress (* _t (- 2 _t))))
            (if (= "easeInOutQuad" _easing)
            (do
            (set _progress (if (< _t 0.5) (* (* 2 _t) _t) (- 1 (* (* 2 (- 1 _t)) (- 1 _t))))))
            (if (= "easeInOutCubic" _easing)
            (do
            (set _progress (if (< _t 0.5) (* (* (* 4 _t) _t) _t) (- 1 (* (* (* 4 (- 1 _t)) (- 1 _t)) (- 1 _t))))))
            (if (= "easeInOutSine" _easing)
            (do
            (set _progress (/ (- 1 (math/cos (* _t (Math/jstatic_PI)))) 2)))
            (if (= "easeOutSine" _easing)
            (do
            (set _progress (math/sin (/ (* _t (Math/jstatic_PI)) 2))))
            (if (= "easeOutExpo" _easing)
            (do
            (set _progress (if (>= _t 1) 1 (- 1 (math/pow 2 (* (JR/i32 (- 10)) _t))))))
            (if (= "easeOutCubic" _easing)
            (do
            (var _inverse (- 1 _t))
            (set _progress (- 1 (* (* _inverse _inverse) _inverse))))
            (if (= "easeInCirc" _easing)
            (do
            (set _progress (- 1 (math/sqrt (max 0 (- 1 (* _t _t)))))))
            (if (= "easeInCubic" _easing)
            (do
            (set _progress (* (* _t _t) _t)))
            (do
            (set _progress _t))))))))))))))
        _progress))
    
(set jm_startCamera (fn jm_startCamera [this _state _name _layer _x _y _easing _duration]
        (do
            (do
                (var _i (JR/i32 (- (JR/invoke (this :f_cameraTransitions) :jm_size) 1)))
                (while (>= (let [jv _i] jv) 0)
                    (do
                (var _prior (JR/invoke (this :f_cameraTransitions) :jm_get _i))
                (if (or (= (_prior :f_name) _name) (= (_prior :f_layer) _layer))
                    (do
                    (JR/invoke (this :f_cameraTransitions) :jm_remove _i))))
                    (do (set _i (JR/i32 (- _i 1))))))
            (var _camera (CameraTransition/jnew_7 _state _name _layer _x _y _easing _duration))
            (if (not (JR/invoke _camera :jm_update (_camera :f_start)))
                (do
                (JR/invoke (this :f_cameraTransitions) :jm_add _camera))))))
    
(set jm_startSceneVariable (fn jm_startSceneVariable [this _scene _variables _name _path _target _easing _start _duration]
        (do
            (do
                (var _index (JR/i32 (- (JR/invoke (this :f_sceneTransitions) :jm_size) 1)))
                (while (>= (let [jv _index] jv) 0)
                    (do
                (if (= ((JR/invoke (this :f_sceneTransitions) :jm_get _index) :f_name) _name)
                    (do
                    (JR/invoke (this :f_sceneTransitions) :jm_remove _index))))
                    (do (set _index (JR/i32 (- _index 1))))))
            (var _transition (SceneTransition/jnew_8 _scene _variables _name _path _target _easing _start _duration))
            (if (not (JR/invoke _transition :jm_update _start))
                (do
                (JR/invoke (this :f_sceneTransitions) :jm_add _transition))))))
    
(set jm_startVariable (fn jm_startVariable [this _layer _name _path _variables _target _easing _start _duration _destroy]
        (JR/invoke this :jm_schedule (VariableTransition/jnew_9 _layer _name _path _variables _target _easing _start _duration _destroy))))
    
(set jm_stop (fn jm_stop [this _layer _name _finish]
        (do
            (do
                (var _index (JR/i32 (- (JR/invoke (this :f_active) :jm_size) 1)))
                (while (>= (let [jv _index] jv) 0)
                    (do
                (var _item (JR/invoke (this :f_active) :jm_get _index))
                (if (and (= (_item :f_layer) _layer) (= (_item :f_name) _name))
                    (do
                    (JR/invoke (this :f_active) :jm_remove _index)
                    (if (and _finish (JR/invoke _item :jm_update (JR/ladd (_item :f_start) (_item :f_duration))))
                        (do
                        (JR/invoke this :jm_complete _item))))))
                    (do (set _index (JR/i32 (- _index 1)))))))))
    
(set jm_clear (fn jm_clear [this]
        (do
            (JR/invoke (this :f_active) :jm_clear)
            (JR/invoke (this :f_sceneTransitions) :jm_clear)
            (JR/invoke (this :f_cameraTransitions) :jm_clear)
            (JR/invoke (this :f_completed) :jm_clear))))
    
(set jm_finished (fn jm_finished [this _layer _name]
    (label jreturn
        (do
            (return jreturn (and (JR/invoke (this :f_completed) :jm_containsKey (_layer :f_gdObject)) (JR/invoke (JR/invoke (this :f_completed) :jm_get (_layer :f_gdObject)) :jm_contains _name)))))))
    
(set jm_complete (fn jm_complete [this _transition]
        (if (or (not= ((_transition :f_layer) :f_gdObject) (_transition :f_owner)) (JR/invoke (_transition :f_layer) :jm_isDestroyed))
            (do
            (JR/invoke (this :f_completed) :jm_remove (_transition :f_owner))
            (break)))
        (if (not (JR/invoke (this :f_completed) :jm_containsKey ((_transition :f_layer) :f_gdObject)))
            (do
            (JR/invoke (this :f_completed) :jm_put ((_transition :f_layer) :f_gdObject) (HashSet/jnew_0))))
        (JR/invoke (JR/invoke (this :f_completed) :jm_get ((_transition :f_layer) :f_gdObject)) :jm_add (_transition :f_name))))
    
(set jm_progress_3 (fn jm_progress_3 [this _layer _name _now]
    (label jreturn
        (do
            (do (def jeach (JR/iterableValues (this :f_active))) (var jindex 0)
                (while (< jindex (length jeach)) (var _item (jeach jindex)) (++ jindex)
                    (do
                (if (and (and (= (_item :f_layer) _layer) (= (_item :f_owner) (_layer :f_gdObject))) (= (_item :f_name) _name))
                    (do
                    (return jreturn (JR/invoke _item :jm_progress _now)))))))
            (return jreturn (if (JR/invoke this :jm_finished _layer _name) 1.0 0.0))))))
    
(set jm_playing (fn jm_playing [this _layer _name]
    (label jreturn
        (do
            (do (def jeach (JR/iterableValues (this :f_active))) (var jindex 0)
                (while (< jindex (length jeach)) (var _item (jeach jindex)) (++ jindex)
                    (do
                (if (and (and (= (_item :f_layer) _layer) (= (_item :f_owner) (_layer :f_gdObject))) (= (_item :f_name) _name))
                    (do
                    (return jreturn true))))))
            (return jreturn false)))))
    
(set jm_start (fn jm_start [this _layer _name _horizontal _target _easing _now _duration _destroy]
        (JR/invoke this :jm_schedule (Transition/jnew_8 _layer _name _horizontal _target _easing _now _duration _destroy))))
    
(set jm_startSize (fn jm_startSize [this _layer _name _width _target _easing _now _duration _destroy]
        (var _item (Transition/jnew_8 _layer _name _width _target _easing _now _duration _destroy))
        (set (_item :f_resizing) true)
        (set (_item :f_initialSize) (if _width ((_layer :f_gdObject) :f_width) ((_layer :f_gdObject) :f_height)))
        (set (_item :f_distance) (- _target (_item :f_initialSize)))
        (JR/invoke this :jm_schedule _item)))
    
(set jm_startOpacity (fn jm_startOpacity [this _layer _name _target _easing _now _duration _destroy]
        (var _transition (Transition/jnew_8 _layer _name true (JR/invoke _layer :jm_getXP) _easing _now _duration _destroy))
        (set (_transition :f_alpha) true)
        (set (_transition :f_initialOpacity) ((_layer :f_gdObject) :f_opacity))
        (set (_transition :f_distance) (- (max 0 (min 255 _target)) (_transition :f_initialOpacity)))
        (JR/invoke this :jm_schedule _transition)))
    
(set jm_startScale (fn jm_startScale [this _layer _name _x _y _easing _now _duration _destroy]
        (var _transition (Transition/jnew_8 _layer _name true (JR/invoke _layer :jm_getXP) _easing _now _duration _destroy))
        (set (_transition :f_scaling) true)
        (set (_transition :f_initialScaleX) ((_layer :f_gdObject) :f_scaleX))
        (set (_transition :f_initialScaleY) ((_layer :f_gdObject) :f_scaleY))
        (set (_transition :f_distance) (- _x (_transition :f_initialScaleX)))
        (set (_transition :f_otherDistance) (- _y (_transition :f_initialScaleY)))
        (JR/invoke _layer :jm_setScalable)
        (JR/invoke this :jm_schedule _transition)))
    
(set jm_startAngle (fn jm_startAngle [this _layer _name _target _easing _now _duration _destroy]
        (var _transition (Transition/jnew_8 _layer _name true (JR/invoke _layer :jm_getXP) _easing _now _duration _destroy))
        (set (_transition :f_angular) true)
        (set (_transition :f_initialAngle) (JR/invoke (_layer :f_gdObject) :jm_Angle))
        (set (_transition :f_distance) (- _target (_transition :f_initialAngle)))
        (JR/invoke this :jm_schedule _transition)))
    
(set jm_startPosition (fn jm_startPosition [this _layer _name _x _y _easing _now _duration _destroy]
        (var _transition (Transition/jnew_8 _layer _name true _x _easing _now _duration _destroy))
        (set (_transition :f_otherDistance) (- _y (JR/invoke _layer :jm_getYP)))
        (JR/invoke this :jm_schedule _transition)))
    
(set jm_schedule (fn jm_schedule [this _next]
        (do
            (do
                (var _index (JR/i32 (- (JR/invoke (this :f_active) :jm_size) 1)))
                (while (>= (let [jv _index] jv) 0)
                    (do
                (var _item (JR/invoke (this :f_active) :jm_get _index))
                (if (and (= (_item :f_layer) (_next :f_layer)) (= (_item :f_name) (_next :f_name)))
                    (do
                    (JR/invoke (this :f_active) :jm_remove _index))))
                    (do (set _index (JR/i32 (- _index 1))))))
            (if (JR/invoke (this :f_completed) :jm_containsKey ((_next :f_layer) :f_gdObject))
                (do
                (JR/invoke (JR/invoke (this :f_completed) :jm_get ((_next :f_layer) :f_gdObject)) :jm_remove (_next :f_name))))
            (if (JR/invoke _next :jm_update (_next :f_start))
                (do
                (JR/invoke this :jm_complete _next))
                (do
                (JR/invoke (this :f_active) :jm_add _next))))))
    
(set jm_update_1 (fn jm_update_1 [this _now]
        (do
            (do
                (var _index (JR/i32 (- (JR/invoke (this :f_cameraTransitions) :jm_size) 1)))
                (while (>= (let [jv _index] jv) 0)
                    (do
                (if (JR/invoke (JR/invoke (this :f_cameraTransitions) :jm_get _index) :jm_update _now)
                    (do
                    (JR/invoke (this :f_cameraTransitions) :jm_remove _index))))
                    (do (set _index (JR/i32 (- _index 1))))))
            (do
                (var _index (JR/i32 (- (JR/invoke (this :f_sceneTransitions) :jm_size) 1)))
                (while (>= (let [jv _index] jv) 0)
                    (do
                (if (JR/invoke (JR/invoke (this :f_sceneTransitions) :jm_get _index) :jm_update _now)
                    (do
                    (JR/invoke (this :f_sceneTransitions) :jm_remove _index))))
                    (do (set _index (JR/i32 (- _index 1))))))
            (do
                (var _index (JR/i32 (- (JR/invoke (this :f_active) :jm_size) 1)))
                (while (>= (let [jv _index] jv) 0)
                    (do
                (var _transition (JR/invoke (this :f_active) :jm_get _index))
                (if (JR/invoke _transition :jm_update _now)
                    (do
                    (JR/invoke (this :f_active) :jm_remove _index)
                    (JR/invoke this :jm_complete _transition))))
                    (do (set _index (JR/i32 (- _index 1)))))))))

(set jproto @{:java-type "GDPositionTweens" :java-interfaces [] :jm_startCamera jm_startCamera :types_jm_startCamera_7 ["Any" "GDInstructionState" "String" "String" "DOUBLE" "DOUBLE" "String" "LONG" ]  :jm_startCamera_7 jm_startCamera :jm_startSceneVariable jm_startSceneVariable :types_jm_startSceneVariable_8 ["Any" "GDSceneGlobals" "GDInstructionVariables" "String" "String" "DOUBLE" "String" "LONG" "LONG" ]  :jm_startSceneVariable_8 jm_startSceneVariable :jm_startVariable jm_startVariable :types_jm_startVariable_9 ["Any" "GDGameLayer" "String" "String" "GDInstructionVariables" "DOUBLE" "String" "LONG" "LONG" "BOOLEAN" ]  :jm_startVariable_9 jm_startVariable :jm_stop jm_stop :types_jm_stop_3 ["Any" "GDGameLayer" "String" "BOOLEAN" ]  :jm_stop_3 jm_stop :jm_clear jm_clear :jm_clear_0 jm_clear :jm_finished jm_finished :types_jm_finished_2 ["Any" "GDGameLayer" "String" ]  :jm_finished_2 jm_finished :jm_complete jm_complete :types_jm_complete_1 ["Any" "Transition" ]  :jm_complete_1 jm_complete :jm_progress_3 jm_progress_3 :types_jm_progress_3 ["Any" "GDGameLayer" "String" "LONG" ]  :jm_playing jm_playing :types_jm_playing_2 ["Any" "GDGameLayer" "String" ]  :jm_playing_2 jm_playing :jm_start jm_start :types_jm_start_8 ["Any" "GDGameLayer" "String" "BOOLEAN" "DOUBLE" "String" "LONG" "LONG" "BOOLEAN" ]  :jm_start_8 jm_start :jm_startSize jm_startSize :types_jm_startSize_8 ["Any" "GDGameLayer" "String" "BOOLEAN" "DOUBLE" "String" "LONG" "LONG" "BOOLEAN" ]  :jm_startSize_8 jm_startSize :jm_startOpacity jm_startOpacity :types_jm_startOpacity_7 ["Any" "GDGameLayer" "String" "DOUBLE" "String" "LONG" "LONG" "BOOLEAN" ]  :jm_startOpacity_7 jm_startOpacity :jm_startScale jm_startScale :types_jm_startScale_8 ["Any" "GDGameLayer" "String" "DOUBLE" "DOUBLE" "String" "LONG" "LONG" "BOOLEAN" ]  :jm_startScale_8 jm_startScale :jm_startAngle jm_startAngle :types_jm_startAngle_7 ["Any" "GDGameLayer" "String" "DOUBLE" "String" "LONG" "LONG" "BOOLEAN" ]  :jm_startAngle_7 jm_startAngle :jm_startPosition jm_startPosition :types_jm_startPosition_8 ["Any" "GDGameLayer" "String" "DOUBLE" "DOUBLE" "String" "LONG" "LONG" "BOOLEAN" ]  :jm_startPosition_8 jm_startPosition :jm_schedule jm_schedule :types_jm_schedule_1 ["Any" "Transition" ]  :jm_schedule_1 jm_schedule :jm_update_1 jm_update_1})


