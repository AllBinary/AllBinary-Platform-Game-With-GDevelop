;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Creation bindings for an object-list parameter, including when the live list is empty. 
(ns GDExtensionObjectList)

(JR/register 'GDExtensionObjectList nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :layout 0)
  (JR/fdefault this :name nil)
  (JR/fdefault this :objects nil)
  (JR/fdefault this :layers nil)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :scale 0.0)
  (JR/fdefault this :instances nil)
  (JR/fdefault this :sequence 0)
  this)

    
(defn jinit_8 [this p_layout p_name p_objects p_layers p_instances p_width p_height p_scale]
  (let [ l_layout p_layout l_name p_name l_objects p_objects l_layers p_layers l_instances p_instances l_width p_width l_height p_height l_scale p_scale]
    nil (jinitfields this)
        (JR/fset this :layout l_layout)
        (JR/fset this :name l_name)
        (JR/fset this :objects l_objects)
        (JR/fset this :layers l_layers)
        (JR/fset this :instances l_instances)
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :scale l_scale)
        (JR/fset this :sequence (JR/invoke l_instances :jm_size_0)))
  this)

(defn jnew_8 [p_layout p_name p_objects p_layers p_instances p_width p_height p_scale ]
  (let [o (JR/alloc 'GDExtensionObjectList)] (jinit_8 o p_layout p_name p_objects p_layers p_instances p_width p_height p_scale) o))

    
(defn jm_createGrid_10 [this p_state p_rows p_columns p_x p_y p_rowSpacing p_columnSpacing p_batch p_layer p_depth]
  (let [ l_state p_state l_rows p_rows l_columns p_columns l_x p_x l_y p_y l_rowSpacing p_rowSpacing l_columnSpacing p_columnSpacing l_batch p_batch l_layer p_layer l_depth p_depth l_stepX (volatile! nil) l_stepY (volatile! nil) l_creation (volatile! nil) l_item (volatile! nil) l_column (volatile! nil) l_row (volatile! nil)]
        (vreset! l_stepX (JR/add (double (JR/c2i (JR/fget this :width))) l_columnSpacing))
        (vreset! l_stepY (JR/add (double (JR/c2i (JR/fget this :height))) l_rowSpacing))
        (vreset! l_creation 0)
        (do (vreset! l_row 0)
            (JR/jfor false false (< @l_row l_rows) (do (JR/vinc l_row 1 :int false))
            (do (vreset! l_column 0)
                (JR/jfor false false (< @l_column l_columns) (do (JR/vinc l_column 1 :int false))
                (vreset! l_item (GDExtensionObjectList/jm_create_4 this l_state (JR/d2i (JR/add l_x (* (double (JR/c2i @l_column)) @l_stepX))) (JR/d2i (JR/add l_y (* (double (JR/c2i @l_row)) @l_stepY))) l_layer))
                (JR/invoke (JR/fget l_state :variables) :jm_set_3 (JR/fget @l_item :gdObject) "RowID" (unchecked-int (unchecked-add @l_row 1)))
                (JR/invoke (JR/fget l_state :variables) :jm_set_3 (JR/fget @l_item :gdObject) "ColumnID" (unchecked-int (unchecked-add @l_column 1)))
                (JR/invoke (JR/fget l_state :variables) :jm_set_3 (JR/fget @l_item :gdObject) "CreationID" (JR/vinc l_creation 1 :int false))
                (JR/invoke (JR/fget l_state :variables) :jm_set_3 (JR/fget @l_item :gdObject) "BatchID" l_batch)
                (if (not (== l_depth 0))
                    (do
                    (JR/fset (JR/fget @l_item :gdObject) :zOrder (unchecked-int (unchecked-add (JR/fget (JR/fget @l_item :gdObject) :placementDepthBase) l_depth)))
                    (JR/invoke @l_item :jm_moveDXYZ_3 0 0 (unchecked-int (unchecked-subtract (JR/fget (JR/fget @l_item :gdObject) :zOrder) (JR/invoke @l_item :jm_getZP_0))))
                    (JR/invoke l_state :jm_updateDepth_1 @l_item)))))))))
(JR/signature 'GDExtensionObjectList :jm_createGrid_10 "Lorg/allbinary/game/canvas/GDInstructionState;IIDDDDLjava/lang/String;Ljava/lang/String;I" 'jm_createGrid_10)

    
(defn jm_fill_6 [this p_state p_target p_rowSpacing p_columnSpacing p_layer p_depth]
  (let [ l_state p_state l_target p_target l_rowSpacing p_rowSpacing l_columnSpacing p_columnSpacing l_layer p_layer l_depth p_depth l_stepX (volatile! nil) l_stepY (volatile! nil) l_columns (volatile! nil) l_rows (volatile! nil) l_item (volatile! nil) l_column (volatile! nil) l_row (volatile! nil)](JR/method
        (vreset! l_stepX (JR/add (double (JR/c2i (JR/fget this :width))) l_columnSpacing))
        (vreset! l_stepY (JR/add (double (JR/c2i (JR/fget this :height))) l_rowSpacing))
        (if (or (<= @l_stepX 0.0) (<= @l_stepY 0.0))
            (do
            (JR/jreturn)))
        (vreset! l_columns (JR/d2i (java.lang.Math/floor (double (/ (double (double (JR/c2i (JR/fget l_target :width)))) @l_stepX)))))
        (vreset! l_rows (JR/d2i (java.lang.Math/floor (double (/ (double (double (JR/c2i (JR/fget l_target :height)))) @l_stepY)))))
        (do (vreset! l_row 0)
            (JR/jfor false false (< @l_row @l_rows) (do (JR/vinc l_row 1 :int false))
            (do (vreset! l_column 0)
                (JR/jfor false false (< @l_column @l_columns) (do (JR/vinc l_column 1 :int false))
                (vreset! l_item (GDExtensionObjectList/jm_create_4 this l_state (unchecked-int (unchecked-add (JR/invoke l_target :jm_X_0) (JR/d2i (* (double (JR/c2i @l_column)) @l_stepX)))) (unchecked-int (unchecked-add (JR/invoke l_target :jm_Y_0) (JR/d2i (* (double (JR/c2i @l_row)) @l_stepY)))) l_layer))
                (JR/fset (JR/fget @l_item :gdObject) :zOrder (unchecked-int (unchecked-add (JR/fget (JR/fget @l_item :gdObject) :placementDepthBase) l_depth)))
                (JR/invoke @l_item :jm_moveDXYZ_3 0 0 (unchecked-int (unchecked-subtract (JR/fget (JR/fget @l_item :gdObject) :zOrder) (JR/invoke @l_item :jm_getZP_0))))
                (JR/invoke l_state :jm_updateDepth_1 @l_item))))))))
(JR/signature 'GDExtensionObjectList :jm_fill_6 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/layout/GDObject;DDLjava/lang/String;I" 'jm_fill_6)

    
(defn jm_create_4 [this p_state p_x p_y p_layer]
  (let [ l_state p_state l_x p_x l_y p_y l_layer p_layer]
        (GDExtensionObjectList/jm_createSized_7 this l_state l_x l_y l_layer (JR/fget this :width) (JR/fget this :height) (JR/sget 'GDObject "NO_SHARED_FRAME"))))
(JR/signature 'GDExtensionObjectList :jm_create_4 "Lorg/allbinary/game/canvas/GDInstructionState;IILjava/lang/String;" 'jm_create_4)

    
(defn jm_createSized_7 [this p_state p_x p_y p_layer p_width p_height p_frame]
  (let [ l_state p_state l_x p_x l_y p_y l_layer p_layer l_width p_width l_height p_height l_frame p_frame l_anyType (volatile! nil) l_instance (volatile! nil)]
        (vreset! l_anyType (JR/invoke (JR/fget this :objects) :jm_get_3 l_width l_height (JR/fget this :name)))
        (JR/fset @l_anyType :sharedFrame l_frame)
        (JR/invoke @l_anyType :jm_set_4 "" l_x l_y (JR/invoke l_state :jm_creationDepth_1 l_layer))
        (JR/fset @l_anyType :gdLayerName l_layer)
        (JR/fset @l_anyType :placementDepthBase (JR/invoke l_state :jm_layerDepthOffset_1 l_layer))
        (vreset! l_instance (JR/invoke (JR/fget this :layers) :jm_create_6 (JR/fget this :layout) (str (JR/s (str (JR/s (JR/fget this :name)) (JR/s "_extension_"))) (JR/s (JR/finc this :sequence 1 :int true))) @l_anyType (JR/fget this :scale) (JR/fget this :scale) (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
        (JR/invoke @l_instance :jm_setAllBinaryGameLayerManager_1 (JR/fget l_state :layerManager))
        (JR/invoke @l_instance :jm_updateGDObject_1 0)
        (JR/invoke (JR/fget this :instances) :jm_add_1 @l_instance)
        (JR/invoke (JR/fget l_state :layerManager) :jm_insert_1 @l_instance)
        @l_instance))
(JR/signature 'GDExtensionObjectList :jm_createSized_7 "Lorg/allbinary/game/canvas/GDInstructionState;IILjava/lang/String;II[Lorg/allbinary/game/layer/GDWorldImage;" 'jm_createSized_7)



