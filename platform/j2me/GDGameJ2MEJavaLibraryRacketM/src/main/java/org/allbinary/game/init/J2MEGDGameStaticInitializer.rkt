#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.game.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GDGameStaticInitializer.rkt")
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/GDGameGameFeatures.rkt" (GDGameGameFeatures.jnew_0)])
(provide (all-defined-out))

(define J2MEGDGameStaticInitializer%
  (class GDGameStaticInitializer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.init.J2MEGDGameStaticInitializer")
    (field [f_platformGameInitialized #f])
    (define/override (jm_initKey_1 _portion)
    (let ()
      (let/ec jreturn
        (super jm_initKey_1 _portion))))
    (define/override (jm_init_3 _abeClientInformation _commandListener _level)
    (let ()
      (let/ec jreturn
        (super jm_init_3 _abeClientInformation _commandListener _level)
        (when (JR.send this jm_isPlatformGameInitialized_0)
            (begin
            (jreturn (void))))
        (JR.send this jm_setPlatformGameInitialized_1 #t)
        (JR.send (ProgressCanvasFactory.jm_getInstance_0) jm_addNormalPortion_2 50 "Game Options")
        (JR.send (GDGameGameFeatures.jnew_0) jm_init_0))))
    (define/public (jm_setPlatformGameInitialized_1 _platformGameInitialized)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_platformGameInitialized this _platformGameInitialized))))
    (define/public (jm_isPlatformGameInitialized_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_platformGameInitialized this)))))))
(define (J2MEGDGameStaticInitializer.jclassValue) J2MEGDGameStaticInitializer%)
(JR.registerType "J2MEGDGameStaticInitializer" J2MEGDGameStaticInitializer%)

(JR.registerClass! J2MEGDGameStaticInitializer% GDGameStaticInitializer% #f)

(define (J2MEGDGameStaticInitializer.jinit_2 this _resourceInitializationArray _portion)
  (GDGameStaticInitializer.jinit_2 this _resourceInitializationArray _portion)
    
    (let ()
      (let/ec jreturn
        (void))))
(define (J2MEGDGameStaticInitializer.jnew_2 _resourceInitializationArray _portion)
  (JR.clinitChain GDGameStaticInitializer%)
  (define this (new J2MEGDGameStaticInitializer% [jclass "J2MEGDGameStaticInitializer"]))
  (J2MEGDGameStaticInitializer.jinit_2 this _resourceInitializationArray _portion)
  this)



