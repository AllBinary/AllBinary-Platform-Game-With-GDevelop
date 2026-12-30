-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDExtensionObjectList

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createGrid_10 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_rows : JV := (JR.asI (JR.arg jargs 1))
    let mut l_columns : JV := (JR.asI (JR.arg jargs 2))
    let mut l_x : JV := (JR.asD (JR.arg jargs 3))
    let mut l_y : JV := (JR.asD (JR.arg jargs 4))
    let mut l_rowSpacing : JV := (JR.asD (JR.arg jargs 5))
    let mut l_columnSpacing : JV := (JR.asD (JR.arg jargs 6))
    let mut l_batch : JV := (JR.arg jargs 7)
    let mut l_layer : JV := (JR.arg jargs 8)
    let mut l_depth : JV := (JR.asI (JR.arg jargs 9))
    let mut l_stepX : JV := (JR.asD (<- JR.add (JR.toD (<- JR.getField this "width")) l_columnSpacing))
    let mut l_stepY : JV := (JR.asD (<- JR.add (JR.toD (<- JR.getField this "height")) l_rowSpacing))
    let mut l_creation : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_row : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_row l_rows)) then break
            if true then
                let mut l_column : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_column l_columns)) then break
                    let mut l_item : JV := (<- JR.call this "create_4" #[l_state, (JR.toI ((<- JR.add l_x (<- JR.mul (JR.toD l_column) l_stepX)))), (JR.toI ((<- JR.add l_y (<- JR.mul (JR.toD l_row) l_stepY)))), l_layer])
                    let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[(<- JR.getField l_item "gdObject"), (JV.str "RowID"), (<- JR.add l_row (JV.int 1))])
                    let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[(<- JR.getField l_item "gdObject"), (JV.str "ColumnID"), (<- JR.add l_column (JV.int 1))])
                    let jtemp1 : JV := (JR.inc l_creation)
                    l_creation := jtemp1
                    let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[(<- JR.getField l_item "gdObject"), (JV.str "CreationID"), jtemp1])
                    let _ := (<- JR.call (<- JR.getField l_state "variables") "set_3" #[(<- JR.getField l_item "gdObject"), (JV.str "BatchID"), l_batch])
                    if JR.truth (<- JR.ne l_depth (JV.int 0)) then
                        JR.setField (<- JR.getField l_item "gdObject") "zOrder" (JR.asI (<- JR.add (<- JR.getField (<- JR.getField l_item "gdObject") "placementDepthBase") l_depth))
                        let _ := (<- JR.call l_item "moveDXYZ_3" #[(JV.int 0), (JV.int 0), (<- JR.sub (<- JR.getField (<- JR.getField l_item "gdObject") "zOrder") (<- JR.call l_item "getZP_0" #[]))])
                        let _ := (<- JR.call l_state "updateDepth_1" #[l_item])
                        pure ()
                    l_column := (JR.inc l_column)
                    pure ()
                pure ()
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    pure JV.null


def m_fill_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_target : JV := (JR.arg jargs 1)
    let mut l_rowSpacing : JV := (JR.asD (JR.arg jargs 2))
    let mut l_columnSpacing : JV := (JR.asD (JR.arg jargs 3))
    let mut l_layer : JV := (JR.arg jargs 4)
    let mut l_depth : JV := (JR.asI (JR.arg jargs 5))
    let mut l_stepX : JV := (JR.asD (<- JR.add (JR.toD (<- JR.getField this "width")) l_columnSpacing))
    let mut l_stepY : JV := (JR.asD (<- JR.add (JR.toD (<- JR.getField this "height")) l_rowSpacing))
    if JR.truth (<- JR.cor (<- JR.le l_stepX (JV.double 0.0)) (do pure (<- JR.le l_stepY (JV.double 0.0)))) then
        return JV.null
    let mut l_columns : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.div (JR.toD (<- JR.getField l_target "width")) l_stepX)])))
    let mut l_rows : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "floor_1" #[(<- JR.div (JR.toD (<- JR.getField l_target "height")) l_stepY)])))
    if true then
        let mut l_row : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_row l_rows)) then break
            if true then
                let mut l_column : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_column l_columns)) then break
                    let mut l_item : JV := (<- JR.call this "create_4" #[l_state, (<- JR.add (<- JR.call l_target "X_0" #[]) (JR.toI ((<- JR.mul (JR.toD l_column) l_stepX)))), (<- JR.add (<- JR.call l_target "Y_0" #[]) (JR.toI ((<- JR.mul (JR.toD l_row) l_stepY)))), l_layer])
                    JR.setField (<- JR.getField l_item "gdObject") "zOrder" (JR.asI (<- JR.add (<- JR.getField (<- JR.getField l_item "gdObject") "placementDepthBase") l_depth))
                    let _ := (<- JR.call l_item "moveDXYZ_3" #[(JV.int 0), (JV.int 0), (<- JR.sub (<- JR.getField (<- JR.getField l_item "gdObject") "zOrder") (<- JR.call l_item "getZP_0" #[]))])
                    let _ := (<- JR.call l_state "updateDepth_1" #[l_item])
                    l_column := (JR.inc l_column)
                    pure ()
                pure ()
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    pure JV.null


def m_create_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_layer : JV := (JR.arg jargs 3)
    return (<- JR.call this "createSized_7" #[l_state, l_x, l_y, l_layer, (<- JR.getField this "width"), (<- JR.getField this "height"), (<- JR.getStatic "GDObject" "NO_SHARED_FRAME")])


def m_createSized_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_layer : JV := (JR.arg jargs 3)
    let mut l_width : JV := (JR.asI (JR.arg jargs 4))
    let mut l_height : JV := (JR.asI (JR.arg jargs 5))
    let mut l_frame : JV := (JR.arg jargs 6)
    let mut l_anyType : JV := (<- JR.call (<- JR.getField this "objects") "get_3" #[l_width, l_height, (<- JR.getField this "name")])
    JR.setField l_anyType "sharedFrame" l_frame
    let _ := (<- JR.call l_anyType "set_4" #[(JV.str ""), l_x, l_y, (<- JR.call l_state "creationDepth_1" #[l_layer])])
    JR.setField l_anyType "gdLayerName" l_layer
    JR.setField l_anyType "placementDepthBase" (JR.asI (<- JR.call l_state "layerDepthOffset_1" #[l_layer]))
    let jtemp2 : JV := (<- JR.getField this "sequence")
    JR.setField this "sequence" (JR.inc jtemp2)
    let mut l_instance : JV := (<- JR.call (<- JR.getField this "layers") "create_6" #[(<- JR.getField this "layout"), (<- JR.concat (<- JR.concat (<- JR.getField this "name") (JV.str "_extension_")) jtemp2), l_anyType, (<- JR.getField this "scale"), (<- JR.getField this "scale"), (<- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
    let _ := (<- JR.call l_instance "setAllBinaryGameLayerManager_1" #[(<- JR.getField l_state "layerManager")])
    let _ := (<- JR.call l_instance "updateGDObject_1" #[(JV.int 0)])
    let _ := (<- JR.call (<- JR.getField this "instances") "add_1" #[l_instance])
    let _ := (<- JR.call (<- JR.getField l_state "layerManager") "insert_1" #[l_instance])
    return l_instance


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layout : JV := (JR.asI (JR.arg jargs 0))
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_objects : JV := (JR.arg jargs 2)
    let mut l_layers : JV := (JR.arg jargs 3)
    let mut l_instances : JV := (JR.arg jargs 4)
    let mut l_width : JV := (JR.asI (JR.arg jargs 5))
    let mut l_height : JV := (JR.asI (JR.arg jargs 6))
    let mut l_scale : JV := (JR.asF (JR.arg jargs 7))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "layout" (JR.asI l_layout)
    JR.setField this "name" l_name
    JR.setField this "objects" l_objects
    JR.setField this "layers" l_layers
    JR.setField this "instances" l_instances
    JR.setField this "width" (JR.asI l_width)
    JR.setField this "height" (JR.asI l_height)
    JR.setField this "scale" (JR.asF l_scale)
    JR.setField this "sequence" (JR.asI (<- JR.call l_instances "size_0" #[]))
    pure this

initialize JR.registerClass {
    name := "GDExtensionObjectList",
    javaName := "org.allbinary.game.canvas.GDExtensionObjectList",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("layout", (JV.int 0)), ("name", JV.null), ("objects", JV.null), ("layers", JV.null), ("width", (JV.int 0)), ("height", (JV.int 0)), ("scale", (JV.float 0.0)), ("instances", JV.null), ("sequence", (JV.int 0))],
    statics := #[],
    methods := #[
        ("createGrid_10", #["GDInstructionState", "int", "int", "double", "double", "double", "double", "String", "String", "int"], false, m_createGrid_10), 
        ("fill_6", #["GDInstructionState", "GDObject", "double", "double", "String", "int"], false, m_fill_6), 
        ("create_4", #["GDInstructionState", "int", "int", "String"], false, m_create_4), 
        ("createSized_7", #["GDInstructionState", "int", "int", "String", "int", "int", "GDWorldImageArr"], false, m_createSized_7), 
        ("jinit_8", #["int", "String", "GDObjectFactory", "GDGameLayerFactory", "BasicArrayList", "int", "int", "float"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDExtensionObjectList


