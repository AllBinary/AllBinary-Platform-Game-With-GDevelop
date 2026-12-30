// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDExtensionObjectList

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m11__creategrid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_rows, l_columns, l_x, l_y, l_row_spacing, l_column_spacing, l_batch, l_layer, l_depth] = jargs
    let l_rows = jr.as_i(l_rows)
    let l_columns = jr.as_i(l_columns)
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_row_spacing = jr.as_d(l_row_spacing)
    let l_column_spacing = jr.as_d(l_column_spacing)
    let l_depth = jr.as_i(l_depth)
        let l_step_x = jr.as_d(jr.add(jr.to_d(jr.get_field(this, "width")), l_column_spacing))
        let l_step_y = jr.as_d(jr.add(jr.to_d(jr.get_field(this, "height")), l_row_spacing))
        let l_creation = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_row = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_row), l_rows) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
            {
                let l_column = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_column), l_columns) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
                let l_item = jr.call(this, "create_4", [l_state, jr.to_i(jr.add(l_x, jr.mul(jr.to_d(jr.get(l_column)), l_step_x))), jr.to_i(jr.add(l_y, jr.mul(jr.to_d(jr.get(l_row)), l_step_y))), l_layer])
                jr.call(jr.get_field(l_state, "variables"), "set_3", [jr.get_field(l_item, "gdObject"), jr.JStr("RowID"), jr.add(jr.get(l_row), jr.JInt(1))])
                jr.call(jr.get_field(l_state, "variables"), "set_3", [jr.get_field(l_item, "gdObject"), jr.JStr("ColumnID"), jr.add(jr.get(l_column), jr.JInt(1))])
                jr.call(jr.get_field(l_state, "variables"), "set_3", [jr.get_field(l_item, "gdObject"), jr.JStr("CreationID"), jr.incr(fn() { jr.get(l_creation) }, fn(jv) { jr.set(l_creation, jv) }, 1, False)])
                jr.call(jr.get_field(l_state, "variables"), "set_3", [jr.get_field(l_item, "gdObject"), jr.JStr("BatchID"), l_batch])
                case jr.truth(jr.ne(l_depth, jr.JInt(0))) {
                    True -> {
                    jr.set_field(jr.get_field(l_item, "gdObject"), "zOrder", jr.as_i(jr.add(jr.get_field(jr.get_field(l_item, "gdObject"), "placementDepthBase"), l_depth)))
                    jr.call(l_item, "moveDXYZ_3", [jr.JInt(0), jr.JInt(0), jr.sub(jr.get_field(jr.get_field(l_item, "gdObject"), "zOrder"), jr.call(l_item, "getZP_0", []))])
                    jr.call(l_state, "updateDepth_1", [l_item])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m12__fill(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_target, l_row_spacing, l_column_spacing, l_layer, l_depth] = jargs
    let l_row_spacing = jr.as_d(l_row_spacing)
    let l_column_spacing = jr.as_d(l_column_spacing)
    let l_depth = jr.as_i(l_depth)
    jr.method(fn() {
            let l_step_x = jr.as_d(jr.add(jr.to_d(jr.get_field(this, "width")), l_column_spacing))
            let l_step_y = jr.as_d(jr.add(jr.to_d(jr.get_field(this, "height")), l_row_spacing))
            case jr.truth(case jr.truth(jr.le(l_step_x, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.le(l_step_y, jr.JDouble(0.0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_columns = jr.as_i(jr.to_i(jr.call_static("Math", "floor_1", [jr.div(jr.to_d(jr.get_field(l_target, "width")), l_step_x)])))
            let l_rows = jr.as_i(jr.to_i(jr.call_static("Math", "floor_1", [jr.div(jr.to_d(jr.get_field(l_target, "height")), l_step_y)])))
            {
            let l_row = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_row), l_rows) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
            {
                let l_column = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_column), l_columns) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
                let l_item = jr.call(this, "create_4", [l_state, jr.add(jr.call(l_target, "X_0", []), jr.to_i(jr.mul(jr.to_d(jr.get(l_column)), l_step_x))), jr.add(jr.call(l_target, "Y_0", []), jr.to_i(jr.mul(jr.to_d(jr.get(l_row)), l_step_y))), l_layer])
                jr.set_field(jr.get_field(l_item, "gdObject"), "zOrder", jr.as_i(jr.add(jr.get_field(jr.get_field(l_item, "gdObject"), "placementDepthBase"), l_depth)))
                jr.call(l_item, "moveDXYZ_3", [jr.JInt(0), jr.JInt(0), jr.sub(jr.get_field(jr.get_field(l_item, "gdObject"), "zOrder"), jr.call(l_item, "getZP_0", []))])
                jr.call(l_state, "updateDepth_1", [l_item])
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_m13__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_x, l_y, l_layer] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.call(this, "createSized_7", [l_state, l_x, l_y, l_layer, jr.get_field(this, "width"), jr.get_field(this, "height"), jr.get_static("GDObject", "NO_SHARED_FRAME")])
}

fn c1_m14__createsized(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_x, l_y, l_layer, l_width, l_height, l_frame] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        let l_any_type = jr.call(jr.get_field(this, "objects"), "get_3", [l_width, l_height, jr.get_field(this, "name")])
        jr.set_field(l_any_type, "sharedFrame", l_frame)
        jr.call(l_any_type, "set_4", [jr.JStr(""), l_x, l_y, jr.call(l_state, "creationDepth_1", [l_layer])])
        jr.set_field(l_any_type, "gdLayerName", l_layer)
        jr.set_field(l_any_type, "placementDepthBase", jr.as_i(jr.call(l_state, "layerDepthOffset_1", [l_layer])))
        let l_instance = jr.call(jr.get_field(this, "layers"), "create_6", [jr.get_field(this, "layout"), jr.concat(jr.concat(jr.get_field(this, "name"), jr.JStr("_extension_")), jr.incr(fn() { jr.get_field(this, "sequence") }, fn(jv) { jr.set_field(this, "sequence", jv) }, 1, True)), l_any_type, jr.get_field(this, "scale"), jr.get_field(this, "scale"), jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
        jr.call(l_instance, "setAllBinaryGameLayerManager_1", [jr.get_field(l_state, "layerManager")])
        jr.call(l_instance, "updateGDObject_1", [jr.JInt(0)])
        jr.call(jr.get_field(this, "instances"), "add_1", [l_instance])
        jr.call(jr.get_field(l_state, "layerManager"), "insert_1", [l_instance])
    l_instance
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layout, l_name, l_objects, l_layers, l_instances, l_width, l_height, l_scale] = jargs
    let l_layout = jr.as_i(l_layout)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_scale = jr.as_f(l_scale)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "layout", jr.as_i(l_layout))
        jr.set_field(this, "name", l_name)
        jr.set_field(this, "objects", l_objects)
        jr.set_field(this, "layers", l_layers)
        jr.set_field(this, "instances", l_instances)
        jr.set_field(this, "width", jr.as_i(l_width))
        jr.set_field(this, "height", jr.as_i(l_height))
        jr.set_field(this, "scale", jr.as_f(l_scale))
        jr.set_field(this, "sequence", jr.as_i(jr.call(l_instances, "size_0", [])))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDExtensionObjectList",
        "org.allbinary.game.canvas.GDExtensionObjectList",
        "Object",
        [],
        False,
        [#("layout", jr.JInt(0)), #("name", jr.JNull), #("objects", jr.JNull), #("layers", jr.JNull), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("scale", jr.JFloat(0.0)), #("instances", jr.JNull), #("sequence", jr.JInt(0))],
        [],
        [
            jr.Method("createGrid_10", ["GDInstructionState", "int", "int", "double", "double", "double", "double", "String", "String", "int"], False, c1_m11__creategrid), 
            jr.Method("fill_6", ["GDInstructionState", "GDObject", "double", "double", "String", "int"], False, c1_m12__fill), 
            jr.Method("create_4", ["GDInstructionState", "int", "int", "String"], False, c1_m13__create), 
            jr.Method("createSized_7", ["GDInstructionState", "int", "int", "String", "int", "int", "GDWorldImageArr"], False, c1_m14__createsized), 
            jr.Method("jinit_8", ["int", "String", "GDObjectFactory", "GDGameLayerFactory", "BasicArrayList", "int", "int", "float"], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

