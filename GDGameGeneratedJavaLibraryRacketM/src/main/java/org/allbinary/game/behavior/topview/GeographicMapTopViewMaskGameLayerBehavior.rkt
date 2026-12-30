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
;; package org.allbinary.game.behavior.topview

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./GeographicMapTopViewLayerBehavior.rkt")
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.rkt" (MultiGeographicMapBehavior.jnew_0)])
(lazy-require ["../../../../../org/allbinary/game/physics/acceleration/GravityUtil.rkt" (GravityUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./GeographicMapTopViewLayerBehavior.rkt"))

(define GeographicMapTopViewMaskGameLayerBehavior%
  (class GeographicMapTopViewLayerBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior")
    (field [f_logUtil JR.null])
    (field [f_gravityUtil JR.null])
    (field [f_geographicMapBehavior JR.null])
    (field [f_unsafeGeographicMapCellPositionList JR.null])
    (field [f_unsafePossibleGeographicMapCellPositionList JR.null])
    (field [f_autoStepBlocks #f])
    (define/override (jm_gravity_4 _velocityProperties _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
    (let ([_hasSolidBlock JR.null])
      (let/ec jreturn
        (when (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (JR.send (JR.get-field f_geographicMapBehavior this) jm_getCellTypeAt_3 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
            (set! _hasSolidBlock (JR.send this jm_hasSolidBlock_2 _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if (not _hasSolidBlock)
                (begin
                (JR.send (JR.get-field f_gravityUtil this) jm_process_2 _velocityProperties (JR.get-field f_GAME_GRAVITY_VELOCITY (JR.get-field f_gravityUtil this)))
                (JR.send _velocityProperties jm_limitXYToForwardAndReverseMaxVelocity_0)
                (JR.send this jm_gravity_0))
                (begin
                (void))))))))
    (define/public (jm_get_5 _geographicMapInterfaceArray _geographicMapCellPositionList _layer _x _y)
    (let ([_customGameLayer JR.null][_frame JR.null][_maskRectangle JR.null][_maskPoint JR.null][_viewPosition JR.null][_viewX JR.null][_viewY JR.null][_xCellPosition JR.null][_yCellPosition JR.null][_x2CellPosition JR.null][_y2CellPosition JR.null])
      (let/ec jreturn
        (set! _customGameLayer _layer)
        (set! _frame (JR.send (JR.send _customGameLayer jm_getIndexedAnimationInterface_0) jm_getFrame_0))
        (set! _maskRectangle (vector-ref (vector-ref (JR.get-field f_rectangleArrayOfArrays _customGameLayer) (JR.get-field f_animation (JR.get-field f_gdObject _customGameLayer))) _frame))
        (set! _maskPoint (JR.send _maskRectangle jm_getPoint_0))
        (set! _viewPosition (JR.send _customGameLayer jm_getViewPosition_0))
        (set! _viewX (JR.send _viewPosition jm_getX_0))
        (set! _viewY (JR.send _viewPosition jm_getY_0))
        (set! _xCellPosition (JR.i32 (+ (JR.i32 (+ _viewX (JR.send _maskPoint jm_getX_0))) (JR.i32 (- _x)))))
        (set! _yCellPosition (JR.i32 (+ (JR.i32 (+ _viewY (JR.send _maskPoint jm_getY_0))) (JR.i32 (- _y)))))
        (set! _x2CellPosition (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ _viewX (JR.send _maskPoint jm_getX_0))) (JR.i32 (- _x)))) (JR.send _maskRectangle jm_getWidth_0))))
        (set! _y2CellPosition (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ _viewY (JR.send _maskPoint jm_getY_0))) (JR.i32 (- _y)))) (JR.send _maskRectangle jm_getHeight_0))))
        (jreturn (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getCellPositionAtNoThrow_5 _xCellPosition _yCellPosition _x2CellPosition _y2CellPosition _geographicMapCellPositionList)))))
    (define/public (jm_getLeftPosition_2 _geographicMapInterfaceArray _layer)
    (let ([_customGameLayer JR.null][_frame JR.null][_maskRectangle JR.null][_maskPoint JR.null][_viewPosition JR.null][_viewX JR.null][_viewY JR.null][_xCellPosition JR.null][_yCellPosition JR.null])
      (let/ec jreturn
        (set! _customGameLayer _layer)
        (set! _frame (JR.send (JR.send _customGameLayer jm_getIndexedAnimationInterface_0) jm_getFrame_0))
        (set! _maskRectangle (vector-ref (vector-ref (JR.get-field f_rectangleArrayOfArrays _customGameLayer) (JR.get-field f_animation (JR.get-field f_gdObject _customGameLayer))) _frame))
        (set! _maskPoint (JR.send _maskRectangle jm_getPoint_0))
        (set! _viewPosition (JR.send _customGameLayer jm_getViewPosition_0))
        (set! _viewX (JR.send _viewPosition jm_getX_0))
        (set! _viewY (JR.send _viewPosition jm_getY_0))
        (set! _xCellPosition (JR.i32 (+ _viewX (JR.send _maskPoint jm_getX_0))))
        (set! _yCellPosition (JR.i32 (+ (JR.i32 (+ _viewY (JR.send _maskPoint jm_getY_0))) (JR.send _maskRectangle jm_getHeight_0))))
        (jreturn (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getCellPositionAtXYNoThrow_2 _xCellPosition _yCellPosition)))))
    (define/public (jm_getRightPosition_2 _geographicMapInterfaceArray _layer)
    (let ([_customGameLayer JR.null][_frame JR.null][_maskRectangle JR.null][_maskPoint JR.null][_viewPosition JR.null][_viewX JR.null][_viewY JR.null][_xCellPosition JR.null][_yCellPosition JR.null])
      (let/ec jreturn
        (set! _customGameLayer _layer)
        (set! _frame (JR.send (JR.send _customGameLayer jm_getIndexedAnimationInterface_0) jm_getFrame_0))
        (set! _maskRectangle (vector-ref (vector-ref (JR.get-field f_rectangleArrayOfArrays _customGameLayer) (JR.get-field f_animation (JR.get-field f_gdObject _customGameLayer))) _frame))
        (set! _maskPoint (JR.send _maskRectangle jm_getPoint_0))
        (set! _viewPosition (JR.send _customGameLayer jm_getViewPosition_0))
        (set! _viewX (JR.send _viewPosition jm_getX_0))
        (set! _viewY (JR.send _viewPosition jm_getY_0))
        (set! _xCellPosition (JR.i32 (+ (JR.i32 (+ _viewX (JR.send _maskPoint jm_getX_0))) (JR.send _maskRectangle jm_getWidth_0))))
        (set! _yCellPosition (JR.i32 (+ (JR.i32 (+ _viewY (JR.send _maskPoint jm_getY_0))) (JR.send _maskRectangle jm_getHeight_0))))
        (jreturn (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getCellPositionAtXYNoThrow_2 _xCellPosition _yCellPosition)))))
    (define/override (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y)
    (let ([_geographicMapCellPositionList JR.null][_geographicMapCellPosition JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionList (JR.get-field f_unsafeGeographicMapCellPositionList this))
        (JR.send this jm_get_5 _geographicMapInterfaceArray _geographicMapCellPositionList _layer _x _y)
        (set! _geographicMapCellPosition (JR.send this jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPositionList _velocityProperties _layer))
        (if (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (begin
            (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (void)))
        (jreturn _geographicMapCellPosition))))
    (define/override (jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPositionList _velocityProperties _layer)
    (let ([_size JR.null][_possibleStepGeographicMapCellPosition JR.null][_tiledLayer JR.null][_hasSolidBlock JR.null][_hasOffMap JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_unsafePossibleGeographicMapCellPositionList this) jm_clear_0)
        (if (> (JR.send _geographicMapCellPositionList jm_size_0) 0)
            (begin
            (set! _size (JR.send _geographicMapCellPositionList jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _possibleStepGeographicMapCellPosition (JR.send _geographicMapCellPositionList jm_get_1 _index))
                (set! _tiledLayer (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getAllBinaryTiledLayer_0))
                (when (and (and (and (> (JR.send _possibleStepGeographicMapCellPosition jm_getColumn_0) 0) (> (JR.send _possibleStepGeographicMapCellPosition jm_getRow_0) 0)) (< (JR.send _possibleStepGeographicMapCellPosition jm_getColumn_0) (JR.send _tiledLayer jm_getColumns_0))) (< (JR.send _possibleStepGeographicMapCellPosition jm_getRow_0) (JR.send _tiledLayer jm_getRows_0)))
                    (begin
                    (JR.send (JR.get-field f_geographicMapBehavior this) jm_getCellTypeAt_3 _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
                    (set! _hasSolidBlock (JR.send this jm_hasSolidBlock_2 _geographicMapInterfaceArray _geographicMapCellTypeArray))
                    (set! _hasOffMap (JR.send this jm_isOffMap_2 _geographicMapInterfaceArray _geographicMapCellTypeArray))
                    (if (or _hasSolidBlock _hasOffMap)
                        (begin
                        (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        (begin
                        (JR.send (JR.get-field f_unsafePossibleGeographicMapCellPositionList this) jm_add_1 _possibleStepGeographicMapCellPosition))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (when (> (JR.send (JR.get-field f_unsafePossibleGeographicMapCellPositionList this) jm_size_0) 0)
                (begin
                (jreturn (JR.send (JR.get-field f_unsafePossibleGeographicMapCellPositionList this) jm_get_1 0)))))
            (begin
            (void)))
        (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
    (define/override (jm_moveAndLand_7 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y)
    (let ([_topViewCharacterInterface JR.null])
      (let/ec jreturn
        (if (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (set! _topViewCharacterInterface _layer)
            (JR.send _topViewCharacterInterface jm_terrainMove_4 _geographicMapInterfaceArray _geographicMapCellTypeArray _x _y))
            (begin
            (void))))))
    (define/override (jm_move_6 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y)
    (let ([_geographicMapCellPosition JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (JR.send this jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y))
        (JR.send this jm_moveAndLand_7 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y)
        (if (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))
    (define/override (jm_left_4 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer)
    (let ([_geographicMapCellPosition JR.null][_possibleStepGeographicMapCellPosition JR.null][_hasSolidBlock JR.null][_topViewCharacterInterface JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (JR.send this jm_getLeftPosition_2 _geographicMapInterfaceArray _layer))
        (when (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (set! _possibleStepGeographicMapCellPosition (JR.send (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getGeographicMapCellPositionFactory_0) jm_getAt_2 (JR.send _geographicMapCellPosition jm_getColumn_0) (JR.i32 (- (JR.send _geographicMapCellPosition jm_getRow_0) 1))))
            (JR.send (JR.get-field f_geographicMapBehavior this) jm_getCellTypeAt_3 _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
            (set! _hasSolidBlock (JR.send this jm_hasSolidBlock_2 _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (set! _topViewCharacterInterface _layer)
            (if _hasSolidBlock
                (begin
                (if (JR.get-field f_autoStepBlocks this)
                    (begin
                    (JR.send _topViewCharacterInterface jm_leftp_0))
                    (begin
                    (JR.send (JR.send _velocityProperties jm_getVelocityXBasicDecimalP_0) jm_setint_1 0))))
                (begin
                (JR.send _topViewCharacterInterface jm_leftp_0))))))))
    (define/override (jm_right_4 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer)
    (let ([_geographicMapCellPosition JR.null][_possibleStepGeographicMapCellPosition JR.null][_hasSolidBlock JR.null][_topViewCharacterInterface JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (JR.send this jm_getRightPosition_2 _geographicMapInterfaceArray _layer))
        (when (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (set! _possibleStepGeographicMapCellPosition (JR.send (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getGeographicMapCellPositionFactory_0) jm_getAt_2 (JR.send _geographicMapCellPosition jm_getColumn_0) (JR.i32 (- (JR.send _geographicMapCellPosition jm_getRow_0) 1))))
            (JR.send (JR.get-field f_geographicMapBehavior this) jm_getCellTypeAt_3 _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
            (set! _hasSolidBlock (JR.send this jm_hasSolidBlock_2 _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (set! _topViewCharacterInterface _layer)
            (if _hasSolidBlock
                (begin
                (if (JR.get-field f_autoStepBlocks this)
                    (begin
                    (JR.send _topViewCharacterInterface jm_rightp_0))
                    (begin
                    (JR.send (JR.send _velocityProperties jm_getVelocityXBasicDecimalP_0) jm_setint_1 0))))
                (begin
                (JR.send _topViewCharacterInterface jm_rightp_0))))))))))
(define (GeographicMapTopViewMaskGameLayerBehavior.jclassValue) GeographicMapTopViewMaskGameLayerBehavior%)
(JR.registerType "GeographicMapTopViewMaskGameLayerBehavior" GeographicMapTopViewMaskGameLayerBehavior%)

(JR.registerClass! GeographicMapTopViewMaskGameLayerBehavior% GeographicMapTopViewLayerBehavior% #f)

(define (GeographicMapTopViewMaskGameLayerBehavior.jinit_3 this _maxGravityActionIndex _autoStepBlocks _offsetY)
  (GeographicMapTopViewLayerBehavior.jinit_1 this _maxGravityActionIndex)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_gravityUtil this (GravityUtil.jm_getInstance_0))
    (set-field! f_geographicMapBehavior this (MultiGeographicMapBehavior.jnew_0))
    (set-field! f_unsafeGeographicMapCellPositionList this (BasicArrayListD.jnew_0))
    (set-field! f_unsafePossibleGeographicMapCellPositionList this (BasicArrayListD.jnew_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_autoStepBlocks this _autoStepBlocks))))
(define (GeographicMapTopViewMaskGameLayerBehavior.jnew_3 _maxGravityActionIndex _autoStepBlocks _offsetY)
  (JR.clinitChain GeographicMapTopViewLayerBehavior%)
  (define this (new GeographicMapTopViewMaskGameLayerBehavior% [jclass "GeographicMapTopViewMaskGameLayerBehavior"]))
  (GeographicMapTopViewMaskGameLayerBehavior.jinit_3 this _maxGravityActionIndex _autoStepBlocks _offsetY)
  this)



