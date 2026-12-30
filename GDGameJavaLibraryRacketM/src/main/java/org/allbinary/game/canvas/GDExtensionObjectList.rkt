#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/game/layout/GDObject.rkt" (GDObject.jstatic_NO_SHARED_FRAME)])
(provide (all-defined-out))

; Creation bindings for an object-list parameter, including when the live list is empty. 
(define GDExtensionObjectList%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDExtensionObjectList")
    (field [f_layout 0])
    (field [f_name JR.null])
    (field [f_objects JR.null])
    (field [f_layers JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_scale 0.0])
    (field [f_instances JR.null])
    (field [f_sequence 0])
    (define/public (jm_createGrid_10 _state _rows _columns _x _y _rowSpacing _columnSpacing _batch _layer _depth)
    (let ([_stepX JR.null][_stepY JR.null][_creation JR.null][_item JR.null][_column JR.null][_row JR.null])
      (let/ec jreturn
        (set! _stepX (+ (JR.toDouble (JR.get-field f_width this)) _columnSpacing))
        (set! _stepY (+ (JR.toDouble (JR.get-field f_height this)) _rowSpacing))
        (set! _creation 0)
        (begin
            (set! _row 0)
            (let/ec jbreak (let jloop () (when (< _row _rows)
                (let/ec jcontinue
            (begin
                (set! _column 0)
                (let/ec jbreak (let jloop () (when (< _column _columns)
                    (let/ec jcontinue
                (set! _item (JR.send this jm_create_4 _state (JR.castIntegral 'INT (+ _x (* (JR.toDouble _column) _stepX))) (JR.castIntegral 'INT (+ _y (* (JR.toDouble _row) _stepY))) _layer))
                (JR.send (JR.get-field f_variables _state) jm_set_3 (JR.get-field f_gdObject _item) "RowID" (JR.i32 (+ _row 1)))
                (JR.send (JR.get-field f_variables _state) jm_set_3 (JR.get-field f_gdObject _item) "ColumnID" (JR.i32 (+ _column 1)))
                (JR.send (JR.get-field f_variables _state) jm_set_3 (JR.get-field f_gdObject _item) "CreationID" (let ([jvalue (JR.i32 (+ _creation 1))]) (set! _creation jvalue) jvalue))
                (JR.send (JR.get-field f_variables _state) jm_set_3 (JR.get-field f_gdObject _item) "BatchID" _batch)
                (when (not (= _depth 0))
                    (begin
                    (JR.set-field! f_zOrder (JR.get-field f_gdObject _item) (JR.i32 (+ (JR.get-field f_placementDepthBase (JR.get-field f_gdObject _item)) _depth)))
                    (JR.send _item jm_moveDXYZ_3 0 0 (JR.i32 (- (JR.get-field f_zOrder (JR.get-field f_gdObject _item)) (JR.send _item jm_getZP_0))))
                    (JR.send _state jm_updateDepth_1 _item))))
                    (set! _column (JR.i32 (+ _column 1))) (jloop))))))
                (set! _row (JR.i32 (+ _row 1))) (jloop))))))))
    (define/public (jm_fill_6 _state _target _rowSpacing _columnSpacing _layer _depth)
    (let ([_stepX JR.null][_stepY JR.null][_columns JR.null][_rows JR.null][_item JR.null][_column JR.null][_row JR.null])
      (let/ec jreturn
        (set! _stepX (+ (JR.toDouble (JR.get-field f_width this)) _columnSpacing))
        (set! _stepY (+ (JR.toDouble (JR.get-field f_height this)) _rowSpacing))
        (when (or (<= _stepX 0.0) (<= _stepY 0.0))
            (begin
            (jreturn (void))))
        (set! _columns (JR.castIntegral 'INT (floor (JR.fdiv (JR.toDouble (JR.get-field f_width _target)) _stepX))))
        (set! _rows (JR.castIntegral 'INT (floor (JR.fdiv (JR.toDouble (JR.get-field f_height _target)) _stepY))))
        (begin
            (set! _row 0)
            (let/ec jbreak (let jloop () (when (< _row _rows)
                (let/ec jcontinue
            (begin
                (set! _column 0)
                (let/ec jbreak (let jloop () (when (< _column _columns)
                    (let/ec jcontinue
                (set! _item (JR.send this jm_create_4 _state (JR.i32 (+ (JR.send _target jm_X_0) (JR.castIntegral 'INT (* (JR.toDouble _column) _stepX)))) (JR.i32 (+ (JR.send _target jm_Y_0) (JR.castIntegral 'INT (* (JR.toDouble _row) _stepY)))) _layer))
                (JR.set-field! f_zOrder (JR.get-field f_gdObject _item) (JR.i32 (+ (JR.get-field f_placementDepthBase (JR.get-field f_gdObject _item)) _depth)))
                (JR.send _item jm_moveDXYZ_3 0 0 (JR.i32 (- (JR.get-field f_zOrder (JR.get-field f_gdObject _item)) (JR.send _item jm_getZP_0))))
                (JR.send _state jm_updateDepth_1 _item))
                    (set! _column (JR.i32 (+ _column 1))) (jloop))))))
                (set! _row (JR.i32 (+ _row 1))) (jloop))))))))
    (define/public (jm_create_4 _state _x _y _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_createSized_7 _state _x _y _layer (JR.get-field f_width this) (JR.get-field f_height this) (GDObject.jstatic_NO_SHARED_FRAME))))))
    (define/public (jm_createSized_7 _state _x _y _layer _width _height _frame)
    (let ([_anyType JR.null][_instance JR.null])
      (let/ec jreturn
        (set! _anyType (JR.send (JR.get-field f_objects this) jm_get_3 _width _height (JR.get-field f_name this)))
        (JR.set-field! f_sharedFrame _anyType _frame)
        (JR.send _anyType jm_set_4 "" _x _y (JR.send _state jm_creationDepth_1 _layer))
        (JR.set-field! f_gdLayerName _anyType _layer)
        (JR.set-field! f_placementDepthBase _anyType (JR.send _state jm_layerDepthOffset_1 _layer))
        (set! _instance (JR.send (JR.get-field f_layers this) jm_create_6 (JR.get-field f_layout this) (JR.concat (JR.concat (JR.get-field f_name this) "_extension_") (JR.str (JR.update-post! (JR.get-field f_sequence this) jold (JR.i32 (+ jold 1))))) _anyType (JR.get-field f_scale this) (JR.get-field f_scale this) (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
        (JR.send _instance jm_setAllBinaryGameLayerManager_1 (JR.get-field f_layerManager _state))
        (JR.send _instance jm_updateGDObject_1 0)
        (JR.send (JR.get-field f_instances this) jm_add_1 _instance)
        (JR.send (JR.get-field f_layerManager _state) jm_insert_1 _instance)
        (jreturn _instance))))))
(define (GDExtensionObjectList.jclassValue) GDExtensionObjectList%)
(JR.registerType "GDExtensionObjectList" GDExtensionObjectList%)

(define (GDExtensionObjectList.jinit_8 this _layout _name _objects _layers _instances _width _height _scale)
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_layout this _layout)
        (JR.set-field! f_name this _name)
        (JR.set-field! f_objects this _objects)
        (JR.set-field! f_layers this _layers)
        (JR.set-field! f_instances this _instances)
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_scale this _scale)
        (JR.set-field! f_sequence this (JR.send _instances jm_size_0)))))
(define (GDExtensionObjectList.jnew_8 _layout _name _objects _layers _instances _width _height _scale)
  (define this (new GDExtensionObjectList% [jclass "GDExtensionObjectList"]))
  (GDExtensionObjectList.jinit_8 this _layout _name _objects _layers _instances _width _height _scale)
  this)



