#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/HashSet.rkt")
(provide (all-defined-out))

; Tracks the drag preview independently of the committed selection. 
(define GDRtsSelection%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDRtsSelection")
    (field [f_selected JR.null])
    (field [f_preview JR.null])
    (field [f_startX 0])
    (field [f_startY 0])
    (field [f_dragging #f])
    (field [f_additive #f])
    (field [f_subtractive #f])
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_selected this) jm_clear_0)
        (JR.send (JR.get-field f_preview this) jm_clear_0)
        (JR.set-field! f_dragging this #f))))
    (define/public (jm_contains_2 _unit _pending)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (if _pending (JR.get-field f_preview this) (JR.get-field f_selected this)) jm_contains_1 _unit)))))
    (define/public (jm_update_9 _state _units _painter _x _y _button _add _subtract _color)
    (let ([_pressed JR.null][_left JR.null][_right JR.null][_top JR.null][_bottom JR.null][_box JR.null][_anyType JR.null][_centerX JR.null][_centerY JR.null][_contains JR.null][_unit JR.null])
      (let/ec jreturn
        (JR.send (JR.send _painter jm_control_0) jm_beginFrame_0)
        (set! _pressed (JR.send _state jm_pointerDown_1 _button))
        (when (and _pressed (not (JR.get-field f_dragging this)))
            (begin
            (JR.set-field! f_dragging this #t)
            (JR.set-field! f_startX this _x)
            (JR.set-field! f_startY this _y)
            (JR.set-field! f_additive this (JR.send _state jm_held_1 _add))
            (JR.set-field! f_subtractive this (JR.send _state jm_held_1 _subtract))
            (when (and (not (JR.get-field f_additive this)) (not (JR.get-field f_subtractive this)))
                (begin
                (JR.send (JR.get-field f_selected this) jm_clear_0)))))
        (when (not (JR.get-field f_dragging this))
            (begin
            (jreturn (void))))
        (set! _left (min (JR.get-field f_startX this) _x))
        (set! _right (max (JR.get-field f_startX this) _x))
        (set! _top (min (JR.get-field f_startY this) _y))
        (set! _bottom (max (JR.get-field f_startY this) _y))
        (set! _box (and (not (= _left _right)) (not (= _top _bottom))))
        (when (and _pressed _box)
            (begin
            (JR.send (JR.send _painter jm_control_0) jm_rectangle_5 _left _top _right _bottom _color)))
        (JR.send (JR.get-field f_preview this) jm_clear_0)
        (let/ec jbreak (JR.forEach _units (lambda (_unit)
                (let/ec jcontinue
            (when (JR.send _unit jm_isDestroyed_0)
                (begin
                (JR.send (JR.get-field f_selected this) jm_remove_1 _unit)
                (jcontinue (void))))
            (set! _anyType (JR.get-field f_gdObject _unit))
            (set! _centerX (JR.i32 (- (JR.send _anyType jm_CenterX_0) (JR.send _unit jm_spriteOriginX_0))))
            (set! _centerY (JR.i32 (- (JR.send _anyType jm_CenterY_0) (JR.send _unit jm_spriteOriginY_0))))
            (set! _contains (if _box (and (and (and (>= _centerX _left) (<= _centerX _right)) (>= _centerY _top)) (<= _centerY _bottom)) (JR.send _unit jm_pathContains_2 _x _y)))
            (when _contains
                (begin
                (JR.send (JR.get-field f_preview this) jm_add_1 _unit)))))))
        (when (not _pressed)
            (begin
            (if (JR.get-field f_subtractive this)
                (begin
                (JR.send (JR.get-field f_selected this) jm_removeAll_1 (JR.get-field f_preview this)))
                (begin
                (JR.send (JR.get-field f_selected this) jm_addAll_1 (JR.get-field f_preview this))))
            (JR.send (JR.get-field f_preview this) jm_clear_0)
            (JR.set-field! f_dragging this #f))))))))
(define (GDRtsSelection.jclassValue) GDRtsSelection%)
(JR.registerType "GDRtsSelection" GDRtsSelection%)

(define (GDRtsSelection.jinit_0 this)
    (set-field! f_selected this (HashSet.jnew_0))
    (set-field! f_preview this (HashSet.jnew_0))
    
    
    
    
    
  (void))
(define (GDRtsSelection.jnew_0)
  (define this (new GDRtsSelection% [jclass "GDRtsSelection"]))
  (GDRtsSelection.jinit_0 this)
  this)



