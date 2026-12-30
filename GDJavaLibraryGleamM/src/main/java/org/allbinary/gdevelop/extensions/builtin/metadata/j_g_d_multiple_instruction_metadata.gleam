// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDMultipleInstructionMetadata

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__addparameter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_label, l_optional_object_type, l_parameter_is_optional] = jargs
        jr.call(jr.get_field(this, "expression"), "addParameter_4", [l_type, l_label, l_optional_object_type, l_parameter_is_optional])
        jr.call(jr.get_field(this, "conditionInstructionMetadata"), "addParameter_4", [l_type, l_label, l_optional_object_type, l_parameter_is_optional])
        jr.call(jr.get_field(this, "actionInstructionMetadata"), "addParameter_4", [l_type, l_label, l_optional_object_type, l_parameter_is_optional])
    this
}

fn c1_m6__usestandardparameters(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
        jr.call(jr.get_field(this, "conditionInstructionMetadata"), "useStandardRelationalOperatorParameters_1", [l_type])
        jr.call(jr.get_field(this, "actionInstructionMetadata"), "useStandardOperatorParameters_1", [l_type])
    this
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_expression, l_condition_instruction_metadata, l_action_instruction_metadata] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "expression", l_expression)
        jr.set_field(this, "conditionInstructionMetadata", l_condition_instruction_metadata)
        jr.set_field(this, "actionInstructionMetadata", l_action_instruction_metadata)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDMultipleInstructionMetadata",
        "org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata",
        "Object",
        [],
        False,
        [#("expression", jr.JNull), #("conditionInstructionMetadata", jr.JNull), #("actionInstructionMetadata", jr.JNull)],
        [],
        [
            jr.Method("addParameter_4", ["String", "String", "String", "boolean"], False, c1_m5__addparameter), 
            jr.Method("useStandardParameters_1", ["String"], False, c1_m6__usestandardparameters), 
            jr.Method("jinit_3", ["GDExpressionMetadata", "GDInstructionMetadata", "GDInstructionMetadata"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

