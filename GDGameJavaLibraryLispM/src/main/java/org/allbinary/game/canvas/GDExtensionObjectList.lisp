;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Creation bindings for an object-list parameter, including when the live list is empty. 
(defclass GDExtensionObjectList (JObject)
  ((f_layout :initform 0)
   (f_name :initform nil)
   (f_objects :initform nil)
   (f_layers :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_scale :initform 0.0f0)
   (f_instances :initform nil)
   (f_sequence :initform 0)))

    
(defun GDExtensionObjectList.jnew_8 (_layout _name _objects _layers _instances _width _height _scale)
  (declare (ignorable _layout _name _objects _layers _instances _width _height _scale))
  (let ((this (make-instance 'GDExtensionObjectList)))
    (GDExtensionObjectList.jinit_8 this _layout _name _objects _layers _instances _width _height _scale)
    this))

(defun GDExtensionObjectList.jinit_8 (this _layout _name _objects _layers _instances _width _height _scale)
  (declare (ignorable this _layout _name _objects _layers _instances _width _height _scale))
    
    
    
    
    
    
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_layout) _layout)
        (setf (JR.lexicalField this 'f_name) _name)
        (setf (JR.lexicalField this 'f_objects) _objects)
        (setf (JR.lexicalField this 'f_layers) _layers)
        (setf (JR.lexicalField this 'f_instances) _instances)
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)
        (setf (JR.lexicalField this 'f_scale) _scale)
        (setf (JR.lexicalField this 'f_sequence) (jm_size_0 _instances))))
  this)

    
(unless (fboundp 'jm_createGrid_10) (defgeneric jm_createGrid_10 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10)))
(defmethod jm_createGrid_10 ((this GDExtensionObjectList) _state _rows _columns _x _y _rowSpacing _columnSpacing _batch _layer _depth)
  (declare (ignorable this _state _rows _columns _x _y _rowSpacing _columnSpacing _batch _layer _depth))
  (let (_stepX _stepY _creation _item _column _row)
  (declare (ignorable _stepX _stepY _creation _item _column _row))
    (block jreturn
        (setf _stepX (+ (coerce (JR.lexicalField this 'f_width) 'double-float) _columnSpacing))
        (setf _stepY (+ (coerce (JR.lexicalField this 'f_height) 'double-float) _rowSpacing))
        (setf _creation 0)
        (progn
            (setf _row 0)
            (block jbreak (loop while (< _row _rows) do
                (block jcontinue
            (progn
                (setf _column 0)
                (block jbreak (loop while (< _column _columns) do
                    (block jcontinue
                (setf _item (jm_create_4 this _state (JR.i32 (+ _x (* (coerce _column 'double-float) _stepX))) (JR.i32 (+ _y (* (coerce _row 'double-float) _stepY))) _layer))
                (jm_set_3 (slot-value _state 'f_variables) (slot-value _item 'f_gdObject) "RowID" (JR.i32 (+ _row 1)))
                (jm_set_3 (slot-value _state 'f_variables) (slot-value _item 'f_gdObject) "ColumnID" (JR.i32 (+ _column 1)))
                (jm_set_3 (slot-value _state 'f_variables) (slot-value _item 'f_gdObject) "CreationID" (setf _creation (JR.i32 (+ _creation 1))))
                (jm_set_3 (slot-value _state 'f_variables) (slot-value _item 'f_gdObject) "BatchID" _batch)
                (if (/= _depth 0)
                    (progn
                    (setf (slot-value (slot-value _item 'f_gdObject) 'f_zOrder) (JR.i32 (+ (slot-value (slot-value _item 'f_gdObject) 'f_placementDepthBase) _depth)))
                    (jm_moveDXYZ_3 _item 0 0 (JR.i32 (- (slot-value (slot-value _item 'f_gdObject) 'f_zOrder) (jm_getZP_0 _item))))
                    (jm_updateDepth_1 _state _item))))
                    (setf _column (JR.i32 (+ _column 1)))))))
                (setf _row (JR.i32 (+ _row 1)))))))))

    
(unless (fboundp 'jm_fill_6) (defgeneric jm_fill_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_fill_6 ((this GDExtensionObjectList) _state _target _rowSpacing _columnSpacing _layer _depth)
  (declare (ignorable this _state _target _rowSpacing _columnSpacing _layer _depth))
  (let (_stepX _stepY _columns _rows _item _column _row)
  (declare (ignorable _stepX _stepY _columns _rows _item _column _row))
    (block jreturn
        (setf _stepX (+ (coerce (JR.lexicalField this 'f_width) 'double-float) _columnSpacing))
        (setf _stepY (+ (coerce (JR.lexicalField this 'f_height) 'double-float) _rowSpacing))
        (if (or (<= _stepX 0.0d0) (<= _stepY 0.0d0))
            (progn
            (return-from jreturn)))
        (setf _columns (JR.i32 (ffloor (/ (coerce (slot-value _target 'f_width) 'double-float) _stepX))))
        (setf _rows (JR.i32 (ffloor (/ (coerce (slot-value _target 'f_height) 'double-float) _stepY))))
        (progn
            (setf _row 0)
            (block jbreak (loop while (< _row _rows) do
                (block jcontinue
            (progn
                (setf _column 0)
                (block jbreak (loop while (< _column _columns) do
                    (block jcontinue
                (setf _item (jm_create_4 this _state (JR.i32 (+ (jm_X_0 _target) (JR.i32 (* (coerce _column 'double-float) _stepX)))) (JR.i32 (+ (jm_Y_0 _target) (JR.i32 (* (coerce _row 'double-float) _stepY)))) _layer))
                (setf (slot-value (slot-value _item 'f_gdObject) 'f_zOrder) (JR.i32 (+ (slot-value (slot-value _item 'f_gdObject) 'f_placementDepthBase) _depth)))
                (jm_moveDXYZ_3 _item 0 0 (JR.i32 (- (slot-value (slot-value _item 'f_gdObject) 'f_zOrder) (jm_getZP_0 _item))))
                (jm_updateDepth_1 _state _item))
                    (setf _column (JR.i32 (+ _column 1)))))))
                (setf _row (JR.i32 (+ _row 1)))))))))

    
(unless (fboundp 'jm_create_4) (defgeneric jm_create_4 (this p1 p2 p3 p4)))
(defmethod jm_create_4 ((this GDExtensionObjectList) _state _x _y _layer)
  (declare (ignorable this _state _x _y _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_createSized_7 this _state _x _y _layer (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) (GDObject.jstatic_NO_SHARED_FRAME))))))

    
(unless (fboundp 'jm_createSized_7) (defgeneric jm_createSized_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_createSized_7 ((this GDExtensionObjectList) _state _x _y _layer _width _height _frame)
  (declare (ignorable this _state _x _y _layer _width _height _frame))
  (let (_anyType _instance)
  (declare (ignorable _anyType _instance))
    (block jreturn
        (setf _anyType (jm_get_3 (JR.lexicalField this 'f_objects) _width _height (JR.lexicalField this 'f_name)))
        (setf (slot-value _anyType 'f_sharedFrame) _frame)
        (jm_set_4 _anyType "" _x _y (jm_creationDepth_1 _state _layer))
        (setf (slot-value _anyType 'f_gdLayerName) _layer)
        (setf (slot-value _anyType 'f_placementDepthBase) (jm_layerDepthOffset_1 _state _layer))
        (setf _instance (jm_create_6 (JR.lexicalField this 'f_layers) (JR.lexicalField this 'f_layout) (JR.concat (JR.concat (JR.lexicalField this 'f_name) "_extension_") (JR.str (prog1 (JR.lexicalField this 'f_sequence) (setf (JR.lexicalField this 'f_sequence) (JR.i32 (+ (JR.lexicalField this 'f_sequence) 1)))))) _anyType (JR.lexicalField this 'f_scale) (JR.lexicalField this 'f_scale) (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
        (jm_setAllBinaryGameLayerManager_1 _instance (slot-value _state 'f_layerManager))
        (jm_updateGDObject_1 _instance 0)
        (jm_add_1 (JR.lexicalField this 'f_instances) _instance)
        (jm_insert_1 (slot-value _state 'f_layerManager) _instance)
        (return-from jreturn _instance))))


(JR.classPackage "GDExtensionObjectList" "org.allbinary.game.canvas")

