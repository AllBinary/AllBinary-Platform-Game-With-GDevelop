#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/IdentityHashMap.rkt"
  "../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))

; Preserve contacts that begin and end between two GDevelop event passes. 
(define GDPhysicsContacts%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPhysicsContacts")
    (field [f_previous JR.null])
    (field [f_current JR.null])
    (define/public (jm_begin_1 _body)
    (let ([_edge JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_previous this) jm_clear_0)
        (begin
            (set! _edge (JR.send _body jm_getContactList_0))
            (let/ec jbreak (let jloop () (when (not (JR.null? _edge))
                (let/ec jcontinue
            (when (JR.send (JR.get-field f_contact _edge) jm_isTouching_0)
                (begin
                (JR.send (JR.get-field f_previous this) jm_put_2 (JR.get-field f_other _edge) #t))))
                (set! _edge (JR.get-field f_next _edge)) (jloop)))))
        (JR.send (JR.get-field f_current this) jm_clear_0))))
    (define/public (jm_sample_1 _body)
    (let ([_edge JR.null])
      (let/ec jreturn
        (begin
            (set! _edge (JR.send _body jm_getContactList_0))
            (let/ec jbreak (let jloop () (when (not (JR.null? _edge))
                (let/ec jcontinue
            (when (JR.send (JR.get-field f_contact _edge) jm_isTouching_0)
                (begin
                (JR.send (JR.get-field f_current this) jm_put_2 (JR.get-field f_other _edge) #t))))
                (set! _edge (JR.get-field f_next _edge)) (jloop))))))))
    (define/public (jm_touching_2 _other _started)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send (JR.get-field f_current this) jm_containsKey_1 _other) (or (not _started) (not (JR.send (JR.get-field f_previous this) jm_containsKey_1 _other))))))))))
(define (GDPhysicsContacts.jclassValue) GDPhysicsContacts%)
(JR.registerType "GDPhysicsContacts" GDPhysicsContacts%)

(define (GDPhysicsContacts.jinit_0 this)
    (set-field! f_previous this (IdentityHashMap.jnew_0))
    (set-field! f_current this (IdentityHashMap.jnew_0))
  (void))
(define (GDPhysicsContacts.jnew_0)
  (define this (new GDPhysicsContacts% [jclass "GDPhysicsContacts"]))
  (GDPhysicsContacts.jinit_0 this)
  this)



