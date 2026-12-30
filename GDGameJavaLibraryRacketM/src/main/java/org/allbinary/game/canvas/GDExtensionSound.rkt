#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/media/audio/CompositeSound.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/media/audio/CompositeSound.rkt"))

; Literal audio referenced only by extension events has no scene-specific factory. 
(define GDExtensionSound%
  (class CompositeSound%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDExtensionSound")))
(define (GDExtensionSound.jclassValue) GDExtensionSound%)
(JR.registerType "GDExtensionSound" GDExtensionSound%)

(JR.registerClass! GDExtensionSound% CompositeSound% #f)

(define (GDExtensionSound.jinit_1 this _fileName)
  (CompositeSound.jinit_1 this (JR.concat "resource:/wav/" _fileName))
    (let ()
      (let/ec jreturn
        (void))))
(define (GDExtensionSound.jnew_1 _fileName)
  (JR.clinitChain CompositeSound%)
  (define this (new GDExtensionSound% [jclass "GDExtensionSound"]))
  (GDExtensionSound.jinit_1 this _fileName)
  this)



