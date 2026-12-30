#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/lang/Integer.rkt")
(provide (all-defined-out))

; Per-emitter history in update frames, independent of render frequency. 
(define GDShadowClones%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDShadowClones")
    (field [f_owner JR.null])
    (field [f_clones JR.null])
    (field [f_history JR.null])
    (field [f_head 0])
    (define/public (jm_trim_1 _count)
    (let ([_clone JR.null])
      (let/ec jreturn
        (let/ec jbreak (let jloop () (when (> (JR.send (JR.get-field f_clones this) jm_size_0) _count)
                (let/ec jcontinue
            (set! _clone (JR.send (JR.get-field f_clones this) jm_remove_1 (JR.i32 (- (JR.send (JR.get-field f_clones this) jm_size_0) 1))))
            (JR.send (JR.get-field f_linkedGDGameLayerList (JR.get-field f_owner this)) jm_remove_1 _clone)
            (JR.send (JR.get-field f_linkedGDGameLayerList _clone) jm_remove_1 (JR.get-field f_owner this))
            (when (not (JR.send _clone jm_isDestroyed_0))
                (begin
                (JR.send _clone jm_setDestroyed_1 #t)))) (jloop)))))))
    (define/public (jm_expired_0)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_owner this) jm_isDestroyed_0))
            (begin
            (jreturn #f)))
        (JR.send this jm_trim_1 0)
        (jreturn #t))))
    (define/public (jm_animate_14 _state _factory _count _gap _start _end _targetScale _scaleX _scaleY _angle _animation _frame _horizontal _vertical)
    (let ([_source JR.null][_size JR.null][_initial JR.null][_i JR.null][_lastOpacity JR.null][_lastScale JR.null][_pose JR.null][_next JR.null][_clone JR.null][_anyType JR.null][_ratio JR.null])
      (let/ec jreturn
        (when (or (or (< _count 0) (< _gap 0)) (>= (JR.i64 (* (JR.castIntegral 'LONG _count) (max _gap 1))) (Integer.jstatic_MAX_VALUE)))
            (begin
            (raise (JR.newException "IllegalArgumentException" "Invalid shadow history size"))))
        (set! _source (JR.get-field f_gdObject (JR.get-field f_owner this)))
        (set! _size (JR.i32 (+ (JR.i32 (* _count _gap)) 1)))
        (when (not (= (JR.send (JR.get-field f_history this) jm_size_0) _size))
            (begin
            (JR.send (JR.get-field f_history this) jm_clear_0)
            (JR.set-field! f_head this 0)
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (set! _initial (GDShadowClones_Pose.jnew_0))
                (JR.send _initial jm_read_1 (JR.get-field f_owner this))
                (JR.send (JR.get-field f_history this) jm_add_1 _initial))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
        (JR.send (JR.send (JR.get-field f_history this) jm_get_1 (JR.get-field f_head this)) jm_read_1 (JR.get-field f_owner this))
        (JR.send this jm_trim_1 _count)
        (set! _lastOpacity (max _end (JR.fdiv (- _start _end) (JR.toDouble (JR.i32 (+ _count 1))))))
        (set! _lastScale (max _targetScale (JR.fdiv 1.0 (JR.toDouble (JR.i32 (+ _count 1))))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _count)
                (let/ec jcontinue
            (set! _pose (JR.send (JR.get-field f_history this) jm_get_1 (JR.irem (JR.i32 (- (JR.i32 (+ (JR.get-field f_head this) _size)) (JR.i32 (* (JR.i32 (+ _i 1)) _gap)))) _size)))
            (when (or (= (JR.send (JR.get-field f_clones this) jm_size_0) _i) (JR.send (JR.send (JR.get-field f_clones this) jm_get_1 _i) jm_isDestroyed_0))
                (begin
                (set! _next (JR.send _factory jm_create_4 _state (JR.get-field f_x _pose) (JR.get-field f_y _pose) (JR.get-field f_gdLayerName _source)))
                (if (= (JR.send (JR.get-field f_clones this) jm_size_0) _i)
                    (begin
                    (JR.send (JR.get-field f_clones this) jm_add_1 _next))
                    (begin
                    (JR.send (JR.get-field f_linkedGDGameLayerList (JR.get-field f_owner this)) jm_remove_1 (JR.send (JR.get-field f_clones this) jm_set_2 _i _next))))
                (JR.send (JR.get-field f_linkedGDGameLayerList (JR.get-field f_owner this)) jm_add_1 _next)
                (JR.send (JR.get-field f_linkedGDGameLayerList _next) jm_add_1 (JR.get-field f_owner this))
                (JR.set-field! f_zOrder (JR.get-field f_gdObject _next) (JR.i32 (- (JR.get-field f_zOrder _source) 1)))
                (JR.send _next jm_moveDXYZ_3 0 0 (JR.i32 (- (JR.get-field f_zOrder (JR.get-field f_gdObject _next)) (JR.send _next jm_getZP_0))))
                (JR.send _state jm_updateDepth_1 _next)))
            (set! _clone (JR.send (JR.get-field f_clones this) jm_get_1 _i))
            (set! _anyType (JR.get-field f_gdObject _clone))
            (set! _ratio (JR.fdiv (+ (JR.toDouble _i) 1.0) (JR.toDouble _count)))
            (JR.send _clone jm_setPosition_3 (JR.get-field f_x _pose) (JR.get-field f_y _pose) (JR.get-field f_zOrder _anyType))
            (JR.set-field! f_opacity _anyType (JR.f32 (* (JR.get-field f_opacity _source) (+ (* _start (- 1.0 _ratio)) (* _lastOpacity _ratio)))))
            (JR.set-field! f_scaleX _anyType (GDShadowClones.jm_scale_5 (JR.get-field f_scaleX _pose) _lastScale _ratio _scaleX _horizontal))
            (JR.set-field! f_scaleY _anyType (GDShadowClones.jm_scale_5 (JR.get-field f_scaleY _pose) _lastScale _ratio _scaleY _vertical))
            (when _angle
                (begin
                (JR.send _anyType jm_setAngle_2 (JR.get-field f_angle _pose) _clone)))
            (when (and _animation (JR.send _anyType jm_setAnimationByIndex_1 (JR.get-field f_animation _pose)))
                (begin
                (JR.send _clone jm_resetAnimation_0)))
            (when _frame
                (begin
                (JR.send _clone jm_pauseAnimation_0)
                (JR.send _clone jm_changeFrame_1 (JR.get-field f_frame _pose))))
            (JR.send _clone jm_updateGDObject_1 0))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.set-field! f_head this (JR.irem (JR.i32 (+ (JR.get-field f_head this) 1)) _size)))))))
(define (GDShadowClones.jclassValue) GDShadowClones%)
(JR.registerType "GDShadowClones" GDShadowClones%)

(define (GDShadowClones.jinit_1 this _owner)
    
    (set-field! f_clones this (ArrayList.jnew_0))
    (set-field! f_history this (ArrayList.jnew_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_owner this _owner))))
(define (GDShadowClones.jnew_1 _owner)
  (define this (new GDShadowClones% [jclass "GDShadowClones"]))
  (GDShadowClones.jinit_1 this _owner)
  this)

(define (GDShadowClones.jm_scale_5 _value _end _ratio _copyScale _copyFlip)
    (let ([_magnitude JR.null])
      (let/ec jreturn
        (set! _magnitude (if (not (= _end 1.0)) (+ (* (abs _value) (- 1.0 _ratio)) (* _end _ratio)) (if _copyScale (abs _value) 1)))
        (jreturn (JR.f32 (if (and _copyFlip (< _value 0.0)) (- _magnitude) _magnitude))))))

(define GDShadowClones_Pose%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDShadowClones_Pose")
    (field [f_x 0])
    (field [f_y 0])
    (field [f_angle 0])
    (field [f_scaleX 0.0])
    (field [f_scaleY 0.0])
    (field [f_animation 0])
    (field [f_frame 0])
    (define/public (jm_read_1 _owner)
    (let ([_anyType JR.null])
      (let/ec jreturn
            (set! _anyType (JR.get-field f_gdObject _owner))
            (JR.set-field! f_x this (JR.send _anyType jm_X_0))
            (JR.set-field! f_y this (JR.send _anyType jm_Y_0))
            (JR.set-field! f_angle this (JR.castIntegral 'SHORT (JR.send _anyType jm_Angle_0)))
            (JR.set-field! f_scaleX this (JR.get-field f_scaleX _anyType))
            (JR.set-field! f_scaleY this (JR.get-field f_scaleY _anyType))
            (JR.set-field! f_animation this (JR.get-field f_animation _anyType))
            (JR.set-field! f_frame this (JR.send (JR.send _owner jm_getIndexedAnimationInterface_0) jm_getFrame_0)))))))
(define (GDShadowClones_Pose.jclassValue) GDShadowClones_Pose%)
(JR.registerType "GDShadowClones_Pose" GDShadowClones_Pose%)

(define (GDShadowClones_Pose.jinit_0 this)
        
        
        
        
        
        
        
  (void))
(define (GDShadowClones_Pose.jnew_0)
  (define this (new GDShadowClones_Pose% [jclass "GDShadowClones_Pose"]))
  (GDShadowClones_Pose.jinit_0 this)
  this)




