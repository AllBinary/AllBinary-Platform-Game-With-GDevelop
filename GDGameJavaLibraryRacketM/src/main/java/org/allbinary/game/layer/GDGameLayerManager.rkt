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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.rkt"
  "./AllBinaryGameLayerManager.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap.rkt" (BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType.rkt" (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.rkt" (GeographicMapEventHandler.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryGameLayerManager.rkt"))
(provide (all-from-out "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.rkt"))

(define GDGameLayerManager%
  (class AllBinaryGameLayerManager%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDGameLayerManager")
    (field [f_geographicMapInterfaceArray JR.null])
    (field [f_geographicMapCellTypeArray JR.null])
    (field [f_layout 0])
    (define/override (jm_remove_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (when (JR.null? _layerInterface)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Remove: null" this "remove")
            (jreturn (void))))
        (super jm_remove_1 _layerInterface))))
    (define/public (jm_getGeographicMapInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_geographicMapInterfaceArray this)))))
    (define/public (jm_setGeographicMapInterface_1 _geographicMapInterfaceArray)
    (let ([_commonStrings JR.null][_geographicMapEventHandler JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_START _commonStrings) (JR.str this)) this (JR.get-field f_PROCESS _commonStrings))
        (JR.set-field! f_geographicMapInterfaceArray this _geographicMapInterfaceArray)
        (JR.set-field! f_geographicMapCellTypeArray this (JR.newArray JR.null (JR.length (JR.get-field f_geographicMapInterfaceArray this))))
        (set! _geographicMapEventHandler (GeographicMapEventHandler.jm_getInstance_0))
        (JR.send _geographicMapEventHandler jm_fireEvent_0)
        (JR.send _geographicMapEventHandler jm_removeAllListeners_0))))
    (define/public (jm_geographicMapCellTypeArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_geographicMapCellTypeArray this)))))))
(define (GDGameLayerManager.jclassValue) GDGameLayerManager%)
(JR.registerType "GDGameLayerManager" GDGameLayerManager%)

(JR.registerClass! GDGameLayerManager% AllBinaryGameLayerManager% #f)

(define GDGameLayerManager.jcell_MAX_LEVEL 'jnone)
(define (GDGameLayerManager.jstatic_MAX_LEVEL)
  (JR.clinitChain AllBinaryGameLayerManager%)
  (when (eq? GDGameLayerManager.jcell_MAX_LEVEL 'jnone) (set! GDGameLayerManager.jcell_MAX_LEVEL 7))
  GDGameLayerManager.jcell_MAX_LEVEL)
(define (GDGameLayerManager.jsetstatic_MAX_LEVEL value)
  (JR.clinitChain AllBinaryGameLayerManager%) (set! GDGameLayerManager.jcell_MAX_LEVEL value))

(define (GDGameLayerManager.jinit_3 this _backgroundBasicColor _foregroundBasicColor _gameInfo)
  (AllBinaryGameLayerManager.jinit_3 this _backgroundBasicColor _foregroundBasicColor _gameInfo)
    (set-field! f_geographicMapInterfaceArray this (BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY))
    (set-field! f_geographicMapCellTypeArray this (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY))
    (set-field! f_layout this 0)
    (let ()
      (let/ec jreturn
        (void))))
(define (GDGameLayerManager.jnew_3 _backgroundBasicColor _foregroundBasicColor _gameInfo)
  (JR.clinitChain AllBinaryGameLayerManager%)
  (define this (new GDGameLayerManager% [jclass "GDGameLayerManager"]))
  (GDGameLayerManager.jinit_3 this _backgroundBasicColor _foregroundBasicColor _gameInfo)
  this)



