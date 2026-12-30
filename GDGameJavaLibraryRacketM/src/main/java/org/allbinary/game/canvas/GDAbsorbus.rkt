#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt")
(provide (all-defined-out))

; Native implementation of the supplied Absorbus event functions. 
(define GDAbsorbus%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDAbsorbus")))
(define (GDAbsorbus.jclassValue) GDAbsorbus%)
(JR.registerType "GDAbsorbus" GDAbsorbus%)

(define GDAbsorbus.jcell_REFERENCE_DIAMETER 'jnone)
(define (GDAbsorbus.jstatic_REFERENCE_DIAMETER)
  (when (eq? GDAbsorbus.jcell_REFERENCE_DIAMETER 'jnone) (set! GDAbsorbus.jcell_REFERENCE_DIAMETER (JR.f32 124.0)))
  GDAbsorbus.jcell_REFERENCE_DIAMETER)
(define (GDAbsorbus.jsetstatic_REFERENCE_DIAMETER value) (set! GDAbsorbus.jcell_REFERENCE_DIAMETER value))

(define (GDAbsorbus.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GDAbsorbus.jnew_0)
  (define this (new GDAbsorbus% [jclass "GDAbsorbus"]))
  (GDAbsorbus.jinit_0 this)
  this)

(define (GDAbsorbus.jm_selected_4 _candidates _picked _slot _newest)
    (let ([_candidate JR.null])
      (let/ec jreturn
        (when (and (and (>= _slot 0) (< _slot (JR.length _picked))) (JR.send _candidates jm_contains_1 (vector-ref _picked _slot)))
            (begin
            (jreturn (vector-ref _picked _slot))))
        (let/ec jbreak (JR.forEach _picked (lambda (_candidate)
                (let/ec jcontinue
            (when (and (not (JR.null? _candidate)) (JR.send _candidates jm_contains_1 _candidate))
                (begin
                (jreturn _candidate)))))))
        (jreturn (JR.send _candidates jm_get_1 (if _newest (JR.i32 (- (JR.send _candidates jm_size_0) 1)) 0))))))

(define (GDAbsorbus.jm_execute_5 _data _action _picked _sourceSlot _targetSlot)
    (let ([_place JR.null][_remove JR.null][_sources JR.null][_targets JR.null][_first JR.null][_attached JR.null][_image JR.null][_second JR.null][_scale JR.null][_physics JR.null][_dx JR.null][_dy JR.null][_vx JR.null][_vy JR.null][_otherX JR.null][_otherY JR.null][_diameter JR.null][_other JR.null][_reduced JR.null][_original JR.null][_transferred JR.null][_total JR.null])
      (let/ec jreturn
        (set! _place (equal? _action "Absorbus::PlaceImage"))
        (set! _remove (equal? _action "Absorbus::RemoveWithImage"))
        (set! _sources (ArrayList.jnew_0))
        (set! _targets (ArrayList.jnew_0))
        (JR.send _data jm_collect_2 (JR.send _data jm_p_1 1) _sources)
        (JR.send _data jm_collect_2 (JR.send _data jm_p_1 (if (or _place _remove) 2 3)) _targets)
        (when (or (JR.send _sources jm_isEmpty_0) (JR.send _targets jm_isEmpty_0))
            (begin
            (jreturn #f)))
        (set! _first (GDAbsorbus.jm_selected_4 _sources _picked _sourceSlot _place))
        (when (JR.send _first jm_isDestroyed_0)
            (begin
            (jreturn #f)))
        (when _remove
            (begin
            (set! _attached #f)
            (let/ec jbreak (JR.forEach _targets (lambda (_image)
                    (let/ec jcontinue
                (when (and (not (JR.send _image jm_isDestroyed_0)) (JR.send (JR.get-field f_state _data) jm_attached_2 _image _first))
                    (begin
                    (JR.send _image jm_setDestroyed_1 #t)
                    (set! _attached #t)))))))
            (when _attached
                (begin
                (JR.send _first jm_setDestroyed_1 #t)))
            (jreturn _attached)))
        (set! _second (GDAbsorbus.jm_selected_4 _targets _picked _targetSlot _place))
        (when (or (eq? _second _first) (JR.send _second jm_isDestroyed_0))
            (begin
            (jreturn #f)))
        (when _place
            (begin
            (set! _scale (JR.f32 (JR.fdiv (JR.get-field f_width (JR.get-field f_gdObject _first)) (GDAbsorbus.jstatic_REFERENCE_DIAMETER))))
            (JR.set-field! f_scaleX (JR.get-field f_gdObject _second) _scale)
            (JR.set-field! f_scaleY (JR.get-field f_gdObject _second) _scale)
            (JR.send _second jm_setScalable_0)
            (GDAbsorbus.jm_center_3 _second (JR.send (JR.get-field f_gdObject _first) jm_CenterX_0) (JR.send (JR.get-field f_gdObject _first) jm_CenterY_0))
            (jreturn #t)))
        (set! _physics (JR.send (JR.get-field f_state _data) jm_physics_0))
        (when (not (JR.send _physics jm_ready_0))
            (begin
            (jreturn #f)))
        (set! _dx (JR.toDouble (JR.i32 (- (JR.send (JR.get-field f_gdObject _second) jm_CenterX_0) (JR.send (JR.get-field f_gdObject _first) jm_CenterX_0)))))
        (set! _dy (JR.toDouble (JR.i32 (- (JR.send (JR.get-field f_gdObject _second) jm_CenterY_0) (JR.send (JR.get-field f_gdObject _first) jm_CenterY_0)))))
        (set! _vx (JR.send _physics jm_velocity_2 _first #t))
        (set! _vy (JR.send _physics jm_velocity_2 _first #f))
        (set! _otherX (JR.send _physics jm_velocity_2 _second #t))
        (set! _otherY (JR.send _physics jm_velocity_2 _second #f))
        (when (equal? _action "Absorbus::AreGoingNearer")
            (begin
            (jreturn (> (+ (* _dx (- _vx _otherX)) (* _dy (- _vy _otherY))) 0.0))))
        (set! _diameter (JR.get-field f_width (JR.get-field f_gdObject _first)))
        (set! _other (JR.get-field f_width (JR.get-field f_gdObject _second)))
        (set! _reduced (max 0 (- (* 2.0 (hypot _dx _dy)) _diameter)))
        (when (or (>= _reduced _other) (<= _diameter 0.0))
            (begin
            (jreturn #f)))
        (set! _original (* _diameter _diameter))
        (set! _transferred (- (* _other _other) (* _reduced _reduced)))
        (set! _total (+ _original _transferred))
        (GDAbsorbus.jm_resize_3 _physics _first (JR.castIntegral 'INT (JR.round JR.d2l (sqrt _total))))
        (GDAbsorbus.jm_resize_3 _physics _second (JR.castIntegral 'INT (JR.round JR.d2l _reduced)))
        (JR.send _physics jm_velocity_3 _first (JR.fdiv (+ (* _vx _original) (* _otherX _transferred)) _total) (JR.fdiv (+ (* _vy _original) (* _otherY _transferred)) _total))
        (jreturn #t))))

(define (GDAbsorbus.jm_center_3 _layer _x _y)
    (let ()
      (let/ec jreturn
        (JR.send _layer jm_setPosition_3 (JR.i32 (- (JR.i32 (+ (JR.send _layer jm_getXP_0) _x)) (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0))) (JR.i32 (- (JR.i32 (+ (JR.send _layer jm_getYP_0) _y)) (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0))) (JR.send _layer jm_getZP_0))
        (JR.send _layer jm_updateGDObject_1 0))))

(define (GDAbsorbus.jm_resize_3 _physics _layer _size)
    (let ([_anyType JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _anyType (JR.get-field f_gdObject _layer))
        (set! _x (JR.send _anyType jm_CenterX_0))
        (set! _y (JR.send _anyType jm_CenterY_0))
        (JR.update! (JR.get-field f_scaleX _anyType) jold (JR.f32 (* jold (JR.fdiv (JR.f32 _size) (max 1 (JR.get-field f_width _anyType))))))
        (JR.update! (JR.get-field f_scaleY _anyType) jold (JR.f32 (* jold (JR.fdiv (JR.f32 _size) (max 1 (JR.get-field f_height _anyType))))))
        (JR.send _anyType jm_updateSize_2 _size _size)
        (JR.send _layer jm_updateSize_0)
        (JR.send _layer jm_setScalable_0)
        (GDAbsorbus.jm_center_3 _layer _x _y)
        (JR.send _physics jm_resizeCircle_2 _layer _size))))



