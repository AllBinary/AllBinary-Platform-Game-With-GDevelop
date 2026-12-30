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
;; package org.allbinary.game.configuration

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/init/InitInterface.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/GameConfigurationCentral.rkt" (GameConfigurationCentral.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/GameConfigurationSingleton.rkt" (GameConfigurationSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.rkt" (GameFeatureChoiceGroups.jm_getMultipleInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GameFeatureFactory.rkt" (GameFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/SensorFeatureFactory.rkt" (SensorFeatureFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/init/InitInterface.rkt"))

(define GDGameGameFeatures%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.GDGameGameFeatures")
    (field [f_GRAPHICS_OPTIONS JR.null])
    (define/public (jm_init_0)
    (let ([_sensorFeatureFactory JR.null][_gameFeatureFactory JR.null][_gameConfigurationSingleton JR.null][_gameConfigurationCentral JR.null][_multipleList JR.null])
      (let/ec jreturn
        (set! _sensorFeatureFactory (SensorFeatureFactory.jm_getInstance_0))
        (set! _gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
        (set! _gameConfigurationSingleton (GameConfigurationSingleton.jm_getInstance_0))
        (set! _gameConfigurationCentral (GameConfigurationCentral.jm_getInstance_0))
        (JR.send _gameConfigurationSingleton jm_add_1 (JR.get-field f_VIBRATION _gameConfigurationCentral))
        (JR.send _gameConfigurationSingleton jm_add_1 (JR.get-field f_ORIENTATION _gameConfigurationCentral))
        (JR.send _gameConfigurationSingleton jm_add_1 (JR.get-field f_SPEED _gameConfigurationCentral))
        (set! _multipleList (BasicArrayListD.jnew_0))
        (JR.send _multipleList jm_add_1 (JR.get-field f_SOUND _gameFeatureFactory))
        (JR.send _multipleList jm_add_1 (JR.get-field f_SCREEN_SHAKE _gameFeatureFactory))
        (JR.send (GameFeatureChoiceGroups.jm_getMultipleInstance_0) jm_add_2 (JR.get-field f_GRAPHICS_OPTIONS this) _multipleList))))))
(define (GDGameGameFeatures.jclassValue) GDGameGameFeatures%)
(JR.registerType "GDGameGameFeatures" GDGameGameFeatures%)

(define (GDGameGameFeatures.jinit_0 this)
    (set-field! f_GRAPHICS_OPTIONS this "Graphics Options")
    (let ()
      (let/ec jreturn (void))))
(define (GDGameGameFeatures.jnew_0)
  (define this (new GDGameGameFeatures% [jclass "GDGameGameFeatures"]))
  (GDGameGameFeatures.jinit_0 this)
  this)



