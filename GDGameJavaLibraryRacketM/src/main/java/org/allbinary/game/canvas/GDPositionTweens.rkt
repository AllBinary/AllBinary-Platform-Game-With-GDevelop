#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/HashSet.rkt"
  "../../../../java/util/WeakHashMap.rkt")
(provide (all-defined-out))

; Updates position relative to the layer's current position, including camera scrolling. 
(define GDPositionTweens%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPositionTweens")
    (field [f_lockObject JR.null])
    (field [f_active JR.null])
    (field [f_sceneTransitions JR.null])
    (field [f_cameraTransitions JR.null])
    (field [f_completed JR.null])
    (define/public (jm_startCamera_7 _state _name _layer _x _y _easing _duration)
    (let ([_prior JR.null][_i JR.null][_camera JR.null])
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_lockObject this) (lambda () (void)
            (begin
                (set! _i (JR.i32 (- (JR.send (JR.get-field f_cameraTransitions this) jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _i 0)
                    (let/ec jcontinue
                (set! _prior (JR.send (JR.get-field f_cameraTransitions this) jm_get_1 _i))
                (when (or (JR.equals (JR.get-field f_name _prior) _name) (JR.equals (JR.get-field f_layer _prior) _layer))
                    (begin
                    (JR.send (JR.get-field f_cameraTransitions this) jm_remove_1 _i))))
                    (set! _i (JR.i32 (- _i 1))) (jloop)))))
            (set! _camera (GDPositionTweens_CameraTransition.jnew_7 _state _name _layer _x _y _easing _duration))
            (when (not (JR.send _camera jm_update_1 (JR.get-field f_start _camera)))
                (begin
                (JR.send (JR.get-field f_cameraTransitions this) jm_add_1 _camera))))))))
    (define/public (jm_startSceneVariable_8 _scene _variables _name _path _target _easing _start _duration)
    (let ([_index JR.null][_transition JR.null])
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_lockObject this) (lambda () (void)
            (begin
                (set! _index (JR.i32 (- (JR.send (JR.get-field f_sceneTransitions this) jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (when (JR.equals (JR.get-field f_name (JR.send (JR.get-field f_sceneTransitions this) jm_get_1 _index)) _name)
                    (begin
                    (JR.send (JR.get-field f_sceneTransitions this) jm_remove_1 _index))))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))
            (set! _transition (GDPositionTweens_SceneTransition.jnew_8 _scene _variables _name _path _target _easing _start _duration))
            (when (not (JR.send _transition jm_update_1 _start))
                (begin
                (JR.send (JR.get-field f_sceneTransitions this) jm_add_1 _transition))))))))
    (define/public (jm_startVariable_9 _layer _name _path _variables _target _easing _start _duration _destroy)
    (let ()
      (let/ec jreturn
        (JR.send this jm_schedule_1 (GDPositionTweens_VariableTransition.jnew_9 _layer _name _path _variables _target _easing _start _duration _destroy)))))
    (define/public (jm_stop_3 _layer _name _finish)
    (let ([_item JR.null][_index JR.null])
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_lockObject this) (lambda () (void)
            (begin
                (set! _index (JR.i32 (- (JR.send (JR.get-field f_active this) jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _item (JR.send (JR.get-field f_active this) jm_get_1 _index))
                (when (and (eq? (JR.get-field f_layer _item) _layer) (JR.equals (JR.get-field f_name _item) _name))
                    (begin
                    (JR.send (JR.get-field f_active this) jm_remove_1 _index)
                    (when (and _finish (JR.send _item jm_update_1 (JR.i64 (+ (JR.get-field f_start _item) (JR.get-field f_duration _item)))))
                        (begin
                        (JR.send this jm_complete_1 _item))))))
                    (set! _index (JR.i32 (- _index 1))) (jloop))))))))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_lockObject this) (lambda () (void)
            (JR.send (JR.get-field f_active this) jm_clear_0)
            (JR.send (JR.get-field f_sceneTransitions this) jm_clear_0)
            (JR.send (JR.get-field f_cameraTransitions this) jm_clear_0)
            (JR.send (JR.get-field f_completed this) jm_clear_0))))))
    (define/public (jm_finished_2 _layer _name)
    (let ()
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_lockObject this) (lambda () (void)
            (jreturn (and (JR.send (JR.get-field f_completed this) jm_containsKey_1 (JR.get-field f_gdObject _layer)) (JR.send (JR.send (JR.get-field f_completed this) jm_get_1 (JR.get-field f_gdObject _layer)) jm_contains_1 _name))))))))
    (define/public (jm_complete_1 _transition)
    (let ()
      (let/ec jreturn
        (when (or (not (eq? (JR.get-field f_gdObject (JR.get-field f_layer _transition)) (JR.get-field f_owner _transition))) (JR.send (JR.get-field f_layer _transition) jm_isDestroyed_0))
            (begin
            (JR.send (JR.get-field f_completed this) jm_remove_1 (JR.get-field f_owner _transition))
            (jreturn (void))))
        (when (not (JR.send (JR.get-field f_completed this) jm_containsKey_1 (JR.get-field f_gdObject (JR.get-field f_layer _transition))))
            (begin
            (JR.send (JR.get-field f_completed this) jm_put_2 (JR.get-field f_gdObject (JR.get-field f_layer _transition)) (HashSet.jnew_0))))
        (JR.send (JR.send (JR.get-field f_completed this) jm_get_1 (JR.get-field f_gdObject (JR.get-field f_layer _transition))) jm_add_1 (JR.get-field f_name _transition)))))
    (define/public (jm_progress_3 _layer _name _now)
    (let ([_item JR.null])
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_lockObject this) (lambda () (void)
            (let/ec jbreak (JR.forEach (JR.get-field f_active this) (lambda (_item)
                    (let/ec jcontinue
                (when (and (and (eq? (JR.get-field f_layer _item) _layer) (eq? (JR.get-field f_owner _item) (JR.get-field f_gdObject _layer))) (JR.equals (JR.get-field f_name _item) _name))
                    (begin
                    (jreturn (JR.send _item jm_progress_1 _now))))))))
            (jreturn (if (JR.send this jm_finished_2 _layer _name) 1.0 0.0)))))))
    (define/public (jm_playing_2 _layer _name)
    (let ([_item JR.null])
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_lockObject this) (lambda () (void)
            (let/ec jbreak (JR.forEach (JR.get-field f_active this) (lambda (_item)
                    (let/ec jcontinue
                (when (and (and (eq? (JR.get-field f_layer _item) _layer) (eq? (JR.get-field f_owner _item) (JR.get-field f_gdObject _layer))) (JR.equals (JR.get-field f_name _item) _name))
                    (begin
                    (jreturn #t)))))))
            (jreturn #f))))))
    (define/public (jm_start_8 _layer _name _horizontal _target _easing _now _duration _destroy)
    (let ()
      (let/ec jreturn
        (JR.send this jm_schedule_1 (GDPositionTweens_Transition.jnew_8 _layer _name _horizontal _target _easing _now _duration _destroy)))))
    (define/public (jm_startSize_8 _layer _name _width _target _easing _now _duration _destroy)
    (let ([_item JR.null])
      (let/ec jreturn
        (set! _item (GDPositionTweens_Transition.jnew_8 _layer _name _width _target _easing _now _duration _destroy))
        (JR.set-field! f_resizing _item #t)
        (JR.set-field! f_initialSize _item (if _width (JR.get-field f_width (JR.get-field f_gdObject _layer)) (JR.get-field f_height (JR.get-field f_gdObject _layer))))
        (JR.set-field! f_distance _item (- _target (JR.get-field f_initialSize _item)))
        (JR.send this jm_schedule_1 _item))))
    (define/public (jm_startOpacity_7 _layer _name _target _easing _now _duration _destroy)
    (let ([_transition JR.null])
      (let/ec jreturn
        (set! _transition (GDPositionTweens_Transition.jnew_8 _layer _name #t (JR.send _layer jm_getXP_0) _easing _now _duration _destroy))
        (JR.set-field! f_alpha _transition #t)
        (JR.set-field! f_initialOpacity _transition (JR.get-field f_opacity (JR.get-field f_gdObject _layer)))
        (JR.set-field! f_distance _transition (- (max 0 (min 255 _target)) (JR.get-field f_initialOpacity _transition)))
        (JR.send this jm_schedule_1 _transition))))
    (define/public (jm_startScale_8 _layer _name _x _y _easing _now _duration _destroy)
    (let ([_transition JR.null])
      (let/ec jreturn
        (set! _transition (GDPositionTweens_Transition.jnew_8 _layer _name #t (JR.send _layer jm_getXP_0) _easing _now _duration _destroy))
        (JR.set-field! f_scaling _transition #t)
        (JR.set-field! f_initialScaleX _transition (JR.get-field f_scaleX (JR.get-field f_gdObject _layer)))
        (JR.set-field! f_initialScaleY _transition (JR.get-field f_scaleY (JR.get-field f_gdObject _layer)))
        (JR.set-field! f_distance _transition (- _x (JR.get-field f_initialScaleX _transition)))
        (JR.set-field! f_otherDistance _transition (- _y (JR.get-field f_initialScaleY _transition)))
        (JR.send _layer jm_setScalable_0)
        (JR.send this jm_schedule_1 _transition))))
    (define/public (jm_startAngle_7 _layer _name _target _easing _now _duration _destroy)
    (let ([_transition JR.null])
      (let/ec jreturn
        (set! _transition (GDPositionTweens_Transition.jnew_8 _layer _name #t (JR.send _layer jm_getXP_0) _easing _now _duration _destroy))
        (JR.set-field! f_angular _transition #t)
        (JR.set-field! f_initialAngle _transition (JR.send (JR.get-field f_gdObject _layer) jm_Angle_0))
        (JR.set-field! f_distance _transition (- _target (JR.get-field f_initialAngle _transition)))
        (JR.send this jm_schedule_1 _transition))))
    (define/public (jm_startPosition_8 _layer _name _x _y _easing _now _duration _destroy)
    (let ([_transition JR.null])
      (let/ec jreturn
        (set! _transition (GDPositionTweens_Transition.jnew_8 _layer _name #t _x _easing _now _duration _destroy))
        (JR.set-field! f_otherDistance _transition (- _y (JR.toDouble (JR.send _layer jm_getYP_0))))
        (JR.send this jm_schedule_1 _transition))))
    (define/public (jm_schedule_1 _next)
    (let ([_item JR.null][_index JR.null])
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_lockObject this) (lambda () (void)
            (begin
                (set! _index (JR.i32 (- (JR.send (JR.get-field f_active this) jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _item (JR.send (JR.get-field f_active this) jm_get_1 _index))
                (when (and (eq? (JR.get-field f_layer _item) (JR.get-field f_layer _next)) (JR.equals (JR.get-field f_name _item) (JR.get-field f_name _next)))
                    (begin
                    (JR.send (JR.get-field f_active this) jm_remove_1 _index))))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))
            (when (JR.send (JR.get-field f_completed this) jm_containsKey_1 (JR.get-field f_gdObject (JR.get-field f_layer _next)))
                (begin
                (JR.send (JR.send (JR.get-field f_completed this) jm_get_1 (JR.get-field f_gdObject (JR.get-field f_layer _next))) jm_remove_1 (JR.get-field f_name _next))))
            (if (JR.send _next jm_update_1 (JR.get-field f_start _next))
                (begin
                (JR.send this jm_complete_1 _next))
                (begin
                (JR.send (JR.get-field f_active this) jm_add_1 _next))))))))
    (define/public (jm_update_1 _now)
    (let ([_index JR.null][_transition JR.null])
      (let/ec jreturn
        (JR.synchronized (JR.get-field f_lockObject this) (lambda () (void)
            (begin
                (set! _index (JR.i32 (- (JR.send (JR.get-field f_cameraTransitions this) jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (when (JR.send (JR.send (JR.get-field f_cameraTransitions this) jm_get_1 _index) jm_update_1 _now)
                    (begin
                    (JR.send (JR.get-field f_cameraTransitions this) jm_remove_1 _index))))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))
            (begin
                (set! _index (JR.i32 (- (JR.send (JR.get-field f_sceneTransitions this) jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (when (JR.send (JR.send (JR.get-field f_sceneTransitions this) jm_get_1 _index) jm_update_1 _now)
                    (begin
                    (JR.send (JR.get-field f_sceneTransitions this) jm_remove_1 _index))))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))
            (begin
                (set! _index (JR.i32 (- (JR.send (JR.get-field f_active this) jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _transition (JR.send (JR.get-field f_active this) jm_get_1 _index))
                (when (JR.send _transition jm_update_1 _now)
                    (begin
                    (JR.send (JR.get-field f_active this) jm_remove_1 _index)
                    (JR.send this jm_complete_1 _transition))))
                    (set! _index (JR.i32 (- _index 1))) (jloop))))))))))))
(define (GDPositionTweens.jclassValue) GDPositionTweens%)
(JR.registerType "GDPositionTweens" GDPositionTweens%)

(define (GDPositionTweens.jinit_0 this)
    (set-field! f_lockObject this (JR.newJObject "Object"))
    (set-field! f_active this (ArrayList.jnew_0))
    (set-field! f_sceneTransitions this (ArrayList.jnew_0))
    (set-field! f_cameraTransitions this (ArrayList.jnew_0))
    (set-field! f_completed this (WeakHashMap.jnew_0))
  (void))
(define (GDPositionTweens.jnew_0)
  (define this (new GDPositionTweens% [jclass "GDPositionTweens"]))
  (GDPositionTweens.jinit_0 this)
  this)

(define (GDPositionTweens.jm_eased_2 _t _easing)
    (let ([_progress JR.null][_inverse JR.null][_center JR.null][_distance JR.null][_u JR.null])
      (let/ec jreturn
        (set! _progress 0.0)
        (if (or (equal? "swingFrom" _easing) (equal? "easeInBack" _easing))
            (begin
            (set! _progress (* (* _t _t) (- (* 2.70158 _t) 1.70158))))
            (if (or (equal? "swingTo" _easing) (equal? "easeOutBack" _easing))
            (begin
            (set! _u (- _t 1.0))
            (set! _progress (+ (* (* _u _u) (+ (* 2.70158 _u) 1.70158)) 1.0)))
            (if (equal? "bouncePast" _easing)
            (begin
            (set! _center (if (< _t (/ 1.0 2.75)) (JR.toDouble 0) (if (< _t (/ 2.0 2.75)) 1.5 (if (< _t (/ 2.5 2.75)) 2.25 2.625))))
            (set! _distance (- (* 2.75 _t) _center))
            (set! _progress (if (= _center 0.0) (* _distance _distance) (- (if (= _center 1.5) 1.25 (if (= _center 2.25) 1.0625 1.015625)) (* _distance _distance)))))
            (if (equal? "easeOutQuad" _easing)
            (begin
            (set! _progress (* _t (- 2.0 _t))))
            (if (equal? "easeInOutQuad" _easing)
            (begin
            (set! _progress (if (< _t 0.5) (* (* 2.0 _t) _t) (- 1.0 (* (* 2.0 (- 1.0 _t)) (- 1.0 _t))))))
            (if (equal? "easeInOutCubic" _easing)
            (begin
            (set! _progress (if (< _t 0.5) (* (* (* 4.0 _t) _t) _t) (- 1.0 (* (* (* 4.0 (- 1.0 _t)) (- 1.0 _t)) (- 1.0 _t))))))
            (if (equal? "easeInOutSine" _easing)
            (begin
            (set! _progress (/ (- 1.0 (cos (* _t (Math.jstatic_PI)))) 2.0)))
            (if (equal? "easeOutSine" _easing)
            (begin
            (set! _progress (sin (/ (* _t (Math.jstatic_PI)) 2.0))))
            (if (equal? "easeOutExpo" _easing)
            (begin
            (set! _progress (if (>= _t 1.0) (JR.toDouble 1) (- 1.0 (pow 2 (* (JR.toDouble (JR.i32 (- 10))) _t))))))
            (if (equal? "easeOutCubic" _easing)
            (begin
            (set! _inverse (- 1.0 _t))
            (set! _progress (- 1.0 (* (* _inverse _inverse) _inverse))))
            (if (equal? "easeInCirc" _easing)
            (begin
            (set! _progress (- 1.0 (sqrt (max 0 (- 1.0 (* _t _t)))))))
            (if (equal? "easeInCubic" _easing)
            (begin
            (set! _progress (* (* _t _t) _t)))
            (begin
            (set! _progress _t))))))))))))))
        (jreturn _progress))))

(define GDPositionTweens_CameraTransition%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPositionTweens_CameraTransition")
    (field [f_state JR.null])
    (field [f_name JR.null])
    (field [f_layer JR.null])
    (field [f_easing JR.null])
    (field [f_fromX 0])
    (field [f_fromY 0])
    (field [f_toX 0.0])
    (field [f_toY 0.0])
    (field [f_start 0])
    (field [f_duration 0])
    (define/public (jm_update_1 _now)
    (let ([_t JR.null][_progress JR.null])
      (let/ec jreturn
            (set! _t (if (<= (JR.get-field f_duration this) 0) 1 (max 0 (min 1 (JR.fdiv (JR.toDouble (JR.i64 (- _now (JR.get-field f_start this)))) (JR.toDouble (JR.get-field f_duration this)))))))
            (set! _progress (if (>= _t 1.0) 1 (GDPositionTweens.jm_eased_2 _t (JR.get-field f_easing this))))
            (JR.send (JR.get-field f_state this) jm_centerWorldView_3 (JR.get-field f_layer this) (JR.castIntegral 'INT (JR.round JR.d2l (+ (JR.toDouble (JR.get-field f_fromX this)) (* (- (JR.get-field f_toX this) (JR.toDouble (JR.get-field f_fromX this))) _progress)))) (JR.castIntegral 'INT (JR.round JR.d2l (+ (JR.toDouble (JR.get-field f_fromY this)) (* (- (JR.get-field f_toY this) (JR.toDouble (JR.get-field f_fromY this))) _progress)))))
            (jreturn (>= _t 1.0)))))))
(define (GDPositionTweens_CameraTransition.jclassValue) GDPositionTweens_CameraTransition%)
(JR.registerType "GDPositionTweens_CameraTransition" GDPositionTweens_CameraTransition%)

(define (GDPositionTweens_CameraTransition.jinit_7 this _state _name _layer _x _y _easing _duration)
        
        
        
        
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_state this _state)
            (JR.set-field! f_name this _name)
            (JR.set-field! f_layer this _layer)
            (JR.set-field! f_easing this _easing)
            (JR.set-field! f_fromX this (JR.send _state jm_cameraLeft_1 _layer))
            (JR.set-field! f_fromY this (JR.send _state jm_cameraTop_1 _layer))
            (JR.set-field! f_toX this _x)
            (JR.set-field! f_toY this _y)
            (JR.set-field! f_start this (JR.send _state jm_sceneTime_0))
            (JR.set-field! f_duration this _duration))))
(define (GDPositionTweens_CameraTransition.jnew_7 _state _name _layer _x _y _easing _duration)
  (define this (new GDPositionTweens_CameraTransition% [jclass "GDPositionTweens_CameraTransition"]))
  (GDPositionTweens_CameraTransition.jinit_7 this _state _name _layer _x _y _easing _duration)
  this)


(define GDPositionTweens_SceneTransition%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPositionTweens_SceneTransition")
    (field [f_scene JR.null])
    (field [f_variables JR.null])
    (field [f_name JR.null])
    (field [f_path JR.null])
    (field [f_easing JR.null])
    (field [f_initial 0.0])
    (field [f_target 0.0])
    (field [f_start 0])
    (field [f_duration 0])
    (define/public (jm_update_1 _now)
    (let ([_t JR.null][_value JR.null])
      (let/ec jreturn
            (set! _t (if (<= (JR.get-field f_duration this) 0) 1 (min 1 (max 0 (JR.fdiv (JR.toDouble (JR.i64 (- _now (JR.get-field f_start this)))) (JR.toDouble (JR.get-field f_duration this)))))))
            (set! _value (if (>= _t 1.0) (JR.get-field f_target this) (+ (JR.get-field f_initial this) (* (- (JR.get-field f_target this) (JR.get-field f_initial this)) (GDPositionTweens.jm_eased_2 _t (JR.get-field f_easing this))))))
            (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_scene this) (JR.get-field f_path this) _value)
            (jreturn (>= _t 1.0)))))))
(define (GDPositionTweens_SceneTransition.jclassValue) GDPositionTweens_SceneTransition%)
(JR.registerType "GDPositionTweens_SceneTransition" GDPositionTweens_SceneTransition%)

(define (GDPositionTweens_SceneTransition.jinit_8 this _scene _variables _name _path _target _easing _start _duration)
        
        
        
        
        
        
        
        
        
    (let ([_value JR.null])
      (let/ec jreturn
            (JR.set-field! f_scene this _scene)
            (JR.set-field! f_variables this _variables)
            (JR.set-field! f_name this _name)
            (JR.set-field! f_path this _path)
            (JR.set-field! f_target this _target)
            (JR.set-field! f_easing this _easing)
            (JR.set-field! f_start this _start)
            (JR.set-field! f_duration this _duration)
            (set! _value (JR.send _variables jm_get_2 _scene _path))
            (JR.set-field! f_initial this (if (real? _value) (JR.toDouble _value) 0)))))
(define (GDPositionTweens_SceneTransition.jnew_8 _scene _variables _name _path _target _easing _start _duration)
  (define this (new GDPositionTweens_SceneTransition% [jclass "GDPositionTweens_SceneTransition"]))
  (GDPositionTweens_SceneTransition.jinit_8 this _scene _variables _name _path _target _easing _start _duration)
  this)


(define GDPositionTweens_Transition%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPositionTweens_Transition")
    (field [f_layer JR.null])
    (field [f_owner JR.null])
    (field [f_name JR.null])
    (field [f_horizontal #f])
    (field [f_distance 0.0])
    (field [f_angular #f])
    (field [f_resizing #f])
    (field [f_scaling #f])
    (field [f_initialScaleX 0.0])
    (field [f_initialScaleY 0.0])
    (field [f_initialSize 0])
    (field [f_alpha #f])
    (field [f_initialOpacity 0.0])
    (field [f_initialAngle 0])
    (field [f_easing JR.null])
    (field [f_start 0])
    (field [f_duration 0])
    (field [f_destroy #f])
    (field [f_advanced 0])
    (field [f_otherDistance 0.0])
    (field [f_otherAdvanced 0])
    (define/public (jm_progress_1 _now)
    (let ()
      (let/ec jreturn
            (jreturn (if (<= (JR.get-field f_duration this) 0) 1.0 (max 0 (min 1 (JR.fdiv (JR.toDouble (JR.i64 (- _now (JR.get-field f_start this)))) (JR.toDouble (JR.get-field f_duration this))))))))))
    (define/public (jm_update_1 _now)
    (let ([_t JR.null])
      (let/ec jreturn
            (when (or (not (eq? (JR.get-field f_gdObject (JR.get-field f_layer this)) (JR.get-field f_owner this))) (JR.send (JR.get-field f_layer this) jm_isDestroyed_0))
                (begin
                (jreturn #t)))
            (set! _t (JR.send this jm_progress_1 _now))
            (JR.send this jm_apply_1 (GDPositionTweens.jm_eased_2 _t (JR.get-field f_easing this)))
            (when (and (>= _t 1.0) (JR.get-field f_destroy this))
                (begin
                (JR.send (JR.get-field f_layer this) jm_setDestroyed_1 #t)))
            (jreturn (>= _t 1.0)))))
    (define/public (jm_apply_1 _progress)
    (let ([_amount JR.null][_delta JR.null][_otherAmount JR.null][_otherDelta JR.null][_dimension JR.null])
      (let/ec jreturn
            (set! _amount (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.get-field f_distance this) _progress))))
            (set! _delta (JR.i32 (- _amount (JR.get-field f_advanced this))))
            (JR.set-field! f_advanced this _amount)
            (set! _otherAmount (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.get-field f_otherDistance this) _progress))))
            (set! _otherDelta (JR.i32 (- _otherAmount (JR.get-field f_otherAdvanced this))))
            (JR.set-field! f_otherAdvanced this _otherAmount)
            (if (JR.get-field f_scaling this)
                (begin
                (JR.set-field! f_scaleX (JR.get-field f_owner this) (JR.f32 (+ (JR.get-field f_initialScaleX this) (* (JR.get-field f_distance this) _progress))))
                (JR.set-field! f_scaleY (JR.get-field f_owner this) (JR.f32 (+ (JR.get-field f_initialScaleY this) (* (JR.get-field f_otherDistance this) _progress))))
                (JR.send (JR.get-field f_layer this) jm_updateGDObject_1 0))
                (if (JR.get-field f_resizing this)
                (begin
                (set! _dimension (max 0 (JR.i32 (+ (JR.get-field f_initialSize this) _amount))))
                (JR.send (JR.get-field f_gdObject (JR.get-field f_layer this)) jm_updateSize_2 (if (JR.get-field f_horizontal this) _dimension (JR.get-field f_width (JR.get-field f_gdObject (JR.get-field f_layer this)))) (if (JR.get-field f_horizontal this) (JR.get-field f_height (JR.get-field f_gdObject (JR.get-field f_layer this))) _dimension))
                (JR.send (JR.get-field f_layer this) jm_updateSize_0))
                (if (JR.get-field f_alpha this)
                (begin
                (JR.set-field! f_opacity (JR.get-field f_gdObject (JR.get-field f_layer this)) (JR.f32 (+ (JR.get-field f_initialOpacity this) (* (JR.get-field f_distance this) _progress))))
                (JR.send (JR.get-field f_layer this) jm_updateGDObject_1 0))
                (if (JR.get-field f_angular this)
                (begin
                (when (not (= _delta 0))
                    (begin
                    (JR.send (JR.get-field f_gdObject (JR.get-field f_layer this)) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.i32 (+ (JR.get-field f_initialAngle this) _amount))) (JR.get-field f_layer this)))))
                (when (or (not (= _delta 0)) (not (= _otherDelta 0)))
                (begin
                (JR.send (JR.get-field f_layer this) jm_setPosition_3 (JR.i32 (+ (JR.send (JR.get-field f_layer this) jm_getXP_0) (if (JR.get-field f_horizontal this) _delta _otherDelta))) (JR.i32 (+ (JR.send (JR.get-field f_layer this) jm_getYP_0) (if (JR.get-field f_horizontal this) _otherDelta _delta))) (JR.send (JR.get-field f_layer this) jm_getZP_0))
                (JR.send (JR.get-field f_layer this) jm_updateGDObject_1 0))))))))))))
(define (GDPositionTweens_Transition.jclassValue) GDPositionTweens_Transition%)
(JR.registerType "GDPositionTweens_Transition" GDPositionTweens_Transition%)

(define (GDPositionTweens_Transition.jinit_8 this _layer _name _horizontal _target _easing _start _duration _destroy)
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_layer this _layer)
            (JR.set-field! f_owner this (JR.get-field f_gdObject _layer))
            (JR.set-field! f_name this _name)
            (JR.set-field! f_horizontal this _horizontal)
            (JR.set-field! f_distance this (- _target (JR.toDouble (if _horizontal (JR.send _layer jm_getXP_0) (JR.send _layer jm_getYP_0)))))
            (JR.set-field! f_easing this _easing)
            (JR.set-field! f_start this _start)
            (JR.set-field! f_duration this _duration)
            (JR.set-field! f_destroy this _destroy))))
(define (GDPositionTweens_Transition.jnew_8 _layer _name _horizontal _target _easing _start _duration _destroy)
  (define this (new GDPositionTweens_Transition% [jclass "GDPositionTweens_Transition"]))
  (GDPositionTweens_Transition.jinit_8 this _layer _name _horizontal _target _easing _start _duration _destroy)
  this)


(define GDPositionTweens_VariableTransition%
  (class GDPositionTweens_Transition%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPositionTweens_VariableTransition")
    (field [f_variables JR.null])
    (field [f_path JR.null])
    (field [f_initial 0.0])
    (field [f_target 0.0])
    (define/override (jm_apply_1 _progress)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_owner this) (JR.get-field f_path this) (if (= _progress 1.0) (JR.get-field f_target this) (+ (JR.get-field f_initial this) (* (- (JR.get-field f_target this) (JR.get-field f_initial this)) _progress)))))))))
(define (GDPositionTweens_VariableTransition.jclassValue) GDPositionTweens_VariableTransition%)
(JR.registerType "GDPositionTweens_VariableTransition" GDPositionTweens_VariableTransition%)

(JR.registerClass! GDPositionTweens_VariableTransition% GDPositionTweens_Transition% #f)

(define (GDPositionTweens_VariableTransition.jinit_9 this _layer _name _path _variables _target _easing _start _duration _destroy)
  (GDPositionTweens_Transition.jinit_8 this _layer _name #t (JR.send _layer jm_getXP_0) _easing _start _duration _destroy)
        
        
        
        
    (let ([_value JR.null])
      (let/ec jreturn
            (void)
            (JR.set-field! f_variables this _variables)
            (JR.set-field! f_path this _path)
            (JR.set-field! f_target this _target)
            (set! _value (JR.send _variables jm_get_2 (JR.get-field f_owner this) _path))
            (JR.set-field! f_initial this (if (real? _value) (JR.toDouble _value) 0.0)))))
(define (GDPositionTweens_VariableTransition.jnew_9 _layer _name _path _variables _target _easing _start _duration _destroy)
  (JR.clinitChain GDPositionTweens_Transition%)
  (define this (new GDPositionTweens_VariableTransition% [jclass "GDPositionTweens_VariableTransition"]))
  (GDPositionTweens_VariableTransition.jinit_9 this _layer _name _path _variables _target _easing _start _duration _destroy)
  this)




