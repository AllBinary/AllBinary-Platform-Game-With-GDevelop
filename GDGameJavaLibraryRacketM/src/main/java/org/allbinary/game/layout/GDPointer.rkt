#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDPointer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDPointer")
    (field [f_visible #f])
    (field [f_latestButton 0])
    (define/public (jm_watchButtons_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_recordButton_1 _button)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_latestButton this _button))))
    (define/public (jm_latestButton_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_latestButton this)))))
    (define/public (jm_setVisible_1 _show)
    (let ()
      (let/ec jreturn
        (when (not (eq? (JR.get-field f_visible this) _show))
            (begin
            (JR.set-field! f_visible this _show)
            (JR.send this jm_updateCursor_1 _show))))))
    (define/public (jm_updateCursor_1 _show)
    (let ()
      (let/ec jreturn (void))))))
(define (GDPointer.jclassValue) GDPointer%)
(JR.registerType "GDPointer" GDPointer%)

(define GDPointer.jcell_instance 'jnone)
(define (GDPointer.jstatic_instance)
  (when (eq? GDPointer.jcell_instance 'jnone) (set! GDPointer.jcell_instance (GDPointer.jnew_0)))
  GDPointer.jcell_instance)
(define (GDPointer.jsetstatic_instance value) (set! GDPointer.jcell_instance value))

(define (GDPointer.jinit_0 this)
    (set-field! f_visible this #t)
    (set-field! f_latestButton this 1)
  (void))
(define (GDPointer.jnew_0)
  (define this (new GDPointer% [jclass "GDPointer"]))
  (GDPointer.jinit_0 this)
  this)

(define (GDPointer.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDPointer.jstatic_instance)))))

(define (GDPointer.jm_install_1 _pointer)
    (let ()
      (let/ec jreturn
        (set! GDPointer.jcell_instance _pointer))))



