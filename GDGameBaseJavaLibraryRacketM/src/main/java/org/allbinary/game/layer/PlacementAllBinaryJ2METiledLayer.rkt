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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt"
  "./AllBinaryJ2METiledLayer.rkt")
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryJ2METiledLayer.rkt"))

(define PlacementAllBinaryJ2METiledLayer%
  (class AllBinaryJ2METiledLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer")
    (field [f_colorArray JR.null])
    (define/override (jm_setPosition_3 _x _y _z)
    (let ()
      (let/ec jreturn
        (super jm_setPosition_3 _x _y _z))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paint_1 _graphics))))
    (define/public (jm_paintPlacementDebug_1 _graphics)
    (let ()
      (let/ec jreturn (void))))))
(define (PlacementAllBinaryJ2METiledLayer.jclassValue) PlacementAllBinaryJ2METiledLayer%)
(JR.registerType "PlacementAllBinaryJ2METiledLayer" PlacementAllBinaryJ2METiledLayer%)

(JR.registerClass! PlacementAllBinaryJ2METiledLayer% AllBinaryJ2METiledLayer% #f)

(define (PlacementAllBinaryJ2METiledLayer.jinit_4 this _dataId _tiledLayer _i_Map2DArray _debugColor)
  (AllBinaryJ2METiledLayer.jinit_4 this _dataId _tiledLayer _i_Map2DArray _debugColor)
    (set-field! f_colorArray this (JR.typedArray #\I (vector (JR.valueCall (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0) (JR.valueCall (JR.get-field f_GREEN (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0) (JR.valueCall (JR.get-field f_YELLOW (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0) (JR.valueCall (JR.get-field f_BLUE (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0))))
    (let ()
      (let/ec jreturn
        (void))))
(define (PlacementAllBinaryJ2METiledLayer.jnew_4 _dataId _tiledLayer _i_Map2DArray _debugColor)
  (JR.clinitChain AllBinaryJ2METiledLayer%)
  (define this (new PlacementAllBinaryJ2METiledLayer% [jclass "PlacementAllBinaryJ2METiledLayer"]))
  (PlacementAllBinaryJ2METiledLayer.jinit_4 this _dataId _tiledLayer _i_Map2DArray _debugColor)
  this)



