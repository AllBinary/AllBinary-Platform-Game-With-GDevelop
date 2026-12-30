#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GameInputProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GameInputProcessor.rkt"))

(define GDRGameInputProcessor%
  (class GameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.GDRGameInputProcessor")
    (field [f_releasedGameInputProcessor JR.null])
    (define/override (jm_processReleasedEvent_2 _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn (void))))))
(define (GDRGameInputProcessor.jclassValue) GDRGameInputProcessor%)
(JR.registerType "GDRGameInputProcessor" GDRGameInputProcessor%)

(JR.registerClass! GDRGameInputProcessor% GameInputProcessor% #f)

(define (GDRGameInputProcessor.jinit_0 this)
  (GameInputProcessor.jinit_0 this)
    (set-field! f_releasedGameInputProcessor this (GameInputProcessor.jm_getInstance_0))
  (void))
(define (GDRGameInputProcessor.jnew_0)
  (JR.clinitChain GameInputProcessor%)
  (define this (new GDRGameInputProcessor% [jclass "GDRGameInputProcessor"]))
  (GDRGameInputProcessor.jinit_0 this)
  this)



