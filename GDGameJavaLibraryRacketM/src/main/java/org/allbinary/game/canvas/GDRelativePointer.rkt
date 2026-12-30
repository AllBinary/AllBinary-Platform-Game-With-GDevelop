#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

; Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
(define GDRelativePointer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDRelativePointer")
    (field [f_active #f])
    (field [f_contact #f])
    (field [f_releaseWithContact #f])
    (field [f_contactId 0])
    (field [f_x 0])
    (field [f_y 0])
    (field [f_sampled #f])
    (field [f_dx 0.0])
    (field [f_dy 0.0])
    (field [f_touchSpeed 0.0])
    (define/public (jm_active_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_active this)))))
    (define/public (jm_request_2 _mouseX _mouseY)
    (let ()
      (let/ec jreturn
        (when (JR.get-field f_active this)
            (begin
            (jreturn (void))))
        (JR.set-field! f_active this #t)
        (JR.set-field! f_releaseWithContact this (JR.get-field f_contact this))
        (when (not (JR.get-field f_contact this))
            (begin
            (JR.set-field! f_x this _mouseX)
            (JR.set-field! f_y this _mouseY)))
        (JR.set-field! f_sampled this #t)
        (JR.set-field! f_dx this 0.0)
        (JR.set-field! f_dy this 0.0))))
    (define/public (jm_exit_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_active this #f)
        (JR.set-field! f_releaseWithContact this #f)
        (JR.set-field! f_dx this 0.0)
        (JR.set-field! f_dy this 0.0))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_exit_0)
        (JR.set-field! f_contact this #f)
        (JR.set-field! f_sampled this #f)
        (JR.set-field! f_touchSpeed this (GDRelativePointer.jstatic_DEFAULT_TOUCH_SPEED)))))
    (define/public (jm_pressed_2 _id _point)
    (let ()
      (let/ec jreturn
        (when (and (JR.get-field f_contact this) (not (= (JR.get-field f_contactId this) _id)))
            (begin
            (jreturn (void))))
        (JR.set-field! f_contact this #t)
        (JR.set-field! f_contactId this _id)
        (JR.set-field! f_x this (JR.send _point jm_getX_0))
        (JR.set-field! f_y this (JR.send _point jm_getY_0))
        (JR.set-field! f_sampled this #t))))
    (define/public (jm_moved_3 _id _point _ended)
    (let ()
      (let/ec jreturn
        (when (or (not (JR.get-field f_contact this)) (not (= _id (JR.get-field f_contactId this))))
            (begin
            (jreturn (void))))
        (when (JR.get-field f_active this)
            (begin
            (JR.update! (JR.get-field f_dx this) jold (+ jold (* (JR.toDouble (JR.i32 (- (JR.send _point jm_getX_0) (JR.get-field f_x this)))) (JR.get-field f_touchSpeed this))))
            (JR.update! (JR.get-field f_dy this) jold (+ jold (* (JR.toDouble (JR.i32 (- (JR.send _point jm_getY_0) (JR.get-field f_y this)))) (JR.get-field f_touchSpeed this))))))
        (JR.set-field! f_x this (JR.send _point jm_getX_0))
        (JR.set-field! f_y this (JR.send _point jm_getY_0))
        (JR.set-field! f_sampled this #t)
        (when _ended
            (begin
            (JR.set-field! f_contact this #f)
            (when (JR.get-field f_releaseWithContact this)
                (begin
                (JR.send this jm_exit_0))))))))
    (define/public (jm_hover_2 _mouseX _mouseY)
    (let ()
      (let/ec jreturn
        (when (or (or (not (JR.get-field f_active this)) (JR.get-field f_contact this)) (JR.get-field f_sampled this))
            (begin
            (jreturn (void))))
        (JR.update! (JR.get-field f_dx this) jold (+ jold (JR.toDouble (JR.i32 (- _mouseX (JR.get-field f_x this))))))
        (JR.update! (JR.get-field f_dy this) jold (+ jold (JR.toDouble (JR.i32 (- _mouseY (JR.get-field f_y this))))))
        (JR.set-field! f_x this _mouseX)
        (JR.set-field! f_y this _mouseY)
        (JR.set-field! f_sampled this #t))))
    (define/public (jm_finishFrame_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_sampled this #f)
        (JR.set-field! f_dx this 0.0)
        (JR.set-field! f_dy this 0.0))))))
(define (GDRelativePointer.jclassValue) GDRelativePointer%)
(JR.registerType "GDRelativePointer" GDRelativePointer%)

(define GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED 'jnone)
(define (GDRelativePointer.jstatic_DEFAULT_TOUCH_SPEED)
  (when (eq? GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED 'jnone) (set! GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED 2.0))
  GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED)
(define (GDRelativePointer.jsetstatic_DEFAULT_TOUCH_SPEED value) (set! GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED value))

(define (GDRelativePointer.jinit_0 this)
    
    
    
    
    
    
    
    
    
    (set-field! f_touchSpeed this (GDRelativePointer.jstatic_DEFAULT_TOUCH_SPEED))
  (void))
(define (GDRelativePointer.jnew_0)
  (define this (new GDRelativePointer% [jclass "GDRelativePointer"]))
  (GDRelativePointer.jinit_0 this)
  this)



