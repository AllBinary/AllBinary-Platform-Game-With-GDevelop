# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDConditionWithGroupActions/jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS [& args] (JR/call jfile "../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions" "jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS" args))
(defn- GDObject/jstatic_NO_SHARED_FRAME [& args] (JR/call jfile "../../../../org/allbinary/game/layout/GDObject" "jstatic_NO_SHARED_FRAME" args))
(import ../../../../java/lang/Math :as Math)

# Creation bindings for an object-list parameter, including when the live list is empty. 
# Java class GDExtensionObjectList
(var jproto nil)
(var jnew_8 nil)
(var jm_createGrid nil)
(var jm_fill nil)
(var jm_create nil)
(var jm_createSized nil)

    
(set jnew_8 (fn jnew_8 [_layout _name _objects _layers _instances _width _height _scale]
    (var this (JR/constructorTable @{:jclass "GDExtensionObjectList" :jname "org.allbinary.game.canvas.GDExtensionObjectList" :f_layout 0 :f_name nil :f_objects nil :f_layers nil :f_width 0 :f_height 0 :f_scale 0.0 :f_instances nil :f_sequence 0} jproto))
    
    
    
    
    
    
    
    
    
        (set (this :f_layout) _layout)
        (set (this :f_name) _name)
        (set (this :f_objects) _objects)
        (set (this :f_layers) _layers)
        (set (this :f_instances) _instances)
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_scale) _scale)
        (set (this :f_sequence) (JR/invoke _instances :jm_size))
    this))
    
(set jm_createGrid (fn jm_createGrid [this _state _rows _columns _x _y _rowSpacing _columnSpacing _batch _layer _depth]
        (var _stepX (+ (this :f_width) _columnSpacing))
        (var _stepY (+ (this :f_height) _rowSpacing))
        (var _creation 0)
        (do
            (var _row 0)
            (while (< (let [jv _row] jv) _rows)
                (do
            (do
                (var _column 0)
                (while (< (let [jv _column] jv) _columns)
                    (do
                (var _item (JR/invoke this :jm_create _state (JR/d2i (+ _x (* _column _stepX))) (JR/d2i (+ _y (* _row _stepY))) _layer))
                (JR/invoke (_state :f_variables) :jm_set (_item :f_gdObject) "RowID" (JR/i32 (+ _row 1)))
                (JR/invoke (_state :f_variables) :jm_set (_item :f_gdObject) "ColumnID" (JR/i32 (+ _column 1)))
                (JR/invoke (_state :f_variables) :jm_set (_item :f_gdObject) "CreationID" (let [jv (set _creation (JR/i32 (+ _creation 1)))] jv))
                (JR/invoke (_state :f_variables) :jm_set (_item :f_gdObject) "BatchID" _batch)
                (if (not= _depth 0)
                    (do
                    (set ((_item :f_gdObject) :f_zOrder) (JR/i32 (+ ((_item :f_gdObject) :f_placementDepthBase) _depth)))
                    (JR/invoke _item :jm_moveDXYZ 0 0 (JR/i32 (- ((_item :f_gdObject) :f_zOrder) (JR/invoke _item :jm_getZP))))
                    (JR/invoke _state :jm_updateDepth _item))))
                    (do (set _column (JR/i32 (+ _column 1)))))))
                (do (set _row (JR/i32 (+ _row 1))))))))
    
(set jm_fill (fn jm_fill [this _state _target _rowSpacing _columnSpacing _layer _depth]
    (label jreturn
        (var _stepX (+ (this :f_width) _columnSpacing))
        (var _stepY (+ (this :f_height) _rowSpacing))
        (if (or (<= _stepX 0) (<= _stepY 0))
            (do
            (return jreturn)))
        (var _columns (JR/d2i (math/floor (/ (_target :f_width) _stepX))))
        (var _rows (JR/d2i (math/floor (/ (_target :f_height) _stepY))))
        (do
            (var _row 0)
            (while (< (let [jv _row] jv) _rows)
                (do
            (do
                (var _column 0)
                (while (< (let [jv _column] jv) _columns)
                    (do
                (var _item (JR/invoke this :jm_create _state (JR/i32 (+ (JR/invoke _target :jm_X) (JR/d2i (* _column _stepX)))) (JR/i32 (+ (JR/invoke _target :jm_Y) (JR/d2i (* _row _stepY)))) _layer))
                (set ((_item :f_gdObject) :f_zOrder) (JR/i32 (+ ((_item :f_gdObject) :f_placementDepthBase) _depth)))
                (JR/invoke _item :jm_moveDXYZ 0 0 (JR/i32 (- ((_item :f_gdObject) :f_zOrder) (JR/invoke _item :jm_getZP))))
                (JR/invoke _state :jm_updateDepth _item))
                    (do (set _column (JR/i32 (+ _column 1)))))))
                (do (set _row (JR/i32 (+ _row 1)))))))))
    
(set jm_create (fn jm_create [this _state _x _y _layer]
        (JR/invoke this :jm_createSized _state _x _y _layer (this :f_width) (this :f_height) (GDObject/jstatic_NO_SHARED_FRAME))))
    
(set jm_createSized (fn jm_createSized [this _state _x _y _layer _width _height _frame]
        (var _anyType (JR/invoke (this :f_objects) :jm_get _width _height (this :f_name)))
        (set (_anyType :f_sharedFrame) _frame)
        (JR/invoke _anyType :jm_set "" _x _y (JR/invoke _state :jm_creationDepth _layer))
        (set (_anyType :f_gdLayerName) _layer)
        (set (_anyType :f_placementDepthBase) (JR/invoke _state :jm_layerDepthOffset _layer))
        (var _instance (JR/invoke (this :f_layers) :jm_create (this :f_layout) (string (string (JR/str (this :f_name)) "_extension_") (JR/str (do (def jold (this :f_sequence)) (set (this :f_sequence) (JR/i32 (+ (this :f_sequence) 1))) jold))) _anyType (this :f_scale) (this :f_scale) (GDConditionWithGroupActions/jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
        (JR/invoke _instance :jm_setAllBinaryGameLayerManager (_state :f_layerManager))
        (JR/invoke _instance :jm_updateGDObject 0)
        (JR/invoke (this :f_instances) :jm_add _instance)
        (JR/invoke (_state :f_layerManager) :jm_insert _instance)
        _instance))

(set jproto @{:java-type "GDExtensionObjectList" :java-interfaces [] :jm_createGrid jm_createGrid :types_jm_createGrid_10 ["Any" "GDInstructionState" "INT" "INT" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "String" "String" "INT" ]  :jm_createGrid_10 jm_createGrid :jm_fill jm_fill :types_jm_fill_6 ["Any" "GDInstructionState" "GDObject" "DOUBLE" "DOUBLE" "String" "INT" ]  :jm_fill_6 jm_fill :jm_create jm_create :types_jm_create_4 ["Any" "GDInstructionState" "INT" "INT" "String" ]  :jm_create_4 jm_create :jm_createSized jm_createSized :types_jm_createSized_7 ["Any" "GDInstructionState" "INT" "INT" "String" "INT" "INT" "[GDWorldImage" ]  :jm_createSized_7 jm_createSized})


