// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class JSONPersistance

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__getrecordid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_client] = jargs
    jr.call_static("JSONPersistance", "recordName_1", [jr.call_super("BasicPersitance", this, "getRecordId_1", [l_client])])
}

fn c1_m5__recordname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_full_name] = jargs
    jr.method(fn() {
            case jr.truth(jr.le(jr.call(l_full_name, "length_0", []), jr.JInt(32))) {
            True -> {
            jr.ret(l_full_name)
            Nil
        }
            False -> Nil
        }
            let l_suffix = jr.call_static("Integer", "toHexString_1", [jr.call(l_full_name, "hashCode_0", [])])
            jr.ret(jr.concat(jr.concat(jr.call(l_full_name, "substring_2", [jr.JInt(0), jr.sub(jr.JInt(31), jr.call(l_suffix, "length_0", []))]), jr.JStr("_")), l_suffix))
        jr.JNull
    })
}

fn c1_m6__loadall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_abe_client_information] = jargs
        jr.call(this, "loadAll_2", [l_abe_client_information, jr.JInt(1)])
    jr.JNull
}

fn c1_m7__loadall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_abe_client_information, l_size] = jargs
    let l_size = jr.as_i(l_size)
        let l_record_store = jr.call_static("RecordStore", "openRecordStore_2", [jr.call(this, "getRecordId_1", [l_abe_client_information]), jr.JBool(True)])
        let l_record_enum = jr.call(l_record_store, "enumerateRecords_3", [jr.get_static("NullRecordFilter", "NULL_RECORD_FILTER"), jr.get_static("NullRecordComparator", "NULL_RECORD_COMPARATOR"), jr.JBool(True)])
        jr.call(jr.get_inherited(this, "JSONPersistance", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(jr.get_inherited(this, "JSONPersistance", "persistanceStrings"), "NUMBER_OF_RECORDS")]), "appendint_1", [jr.call(l_record_enum, "numRecords_0", [])]), "toString_0", []), this, jr.get_field(jr.get_inherited(this, "JSONPersistance", "persistanceStrings"), "LOAD_ALL")])
        let l_small_integer_singleton_factory = jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", [])
        let l_string_buffer = jr.new("StringMaker", [])
        let l_byte_array_input_stream = jr.cell(jr.JNull)
        let l_input_stream = jr.cell(jr.JNull)
        let l_value = jr.cell(jr.JNull)
        let l_id = jr.cell(jr.as_i(jr.JInt(0)))
        jr.while_simple(fn() { jr.call(l_record_enum, "hasNextElement_0", []) }, fn() {
            jr.set(l_id, jr.as_i(jr.call(l_record_enum, "nextRecordId_0", [])))
            jr.call(l_string_buffer, "delete_2", [jr.JInt(0), jr.call(l_string_buffer, "length_0", [])])
            jr.call(jr.get_inherited(this, "JSONPersistance", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(l_string_buffer, "append_1", [jr.get_static("JSONPersistance", "JSON_")]), "append_1", [jr.get_field(jr.get_inherited(this, "JSONPersistance", "persistanceStrings"), "LOADING_ID")]), "appendint_1", [jr.get(l_id)]), "toString_0", []), this, jr.get_field(jr.get_inherited(this, "JSONPersistance", "persistanceStrings"), "LOAD_ALL")])
            jr.set(l_byte_array_input_stream, jr.new("ByteArrayInputStream", [jr.call(jr.get_field(this, "tsUtil"), "getRecord_2", [l_record_store, jr.get(l_id)])]))
            jr.set(l_input_stream, jr.new("DataInputStream", [jr.get(l_byte_array_input_stream)]))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_value, jr.call(jr.get(l_input_stream), "readUTF_0", []))
                jr.call(jr.get_inherited(this, "JSONPersistance", "logUtil"), "putF_3", [jr.get(l_value), this, jr.get_field(jr.get_inherited(this, "JSONPersistance", "persistanceStrings"), "LOAD_ALL")])
                jr.call(jr.get_inherited(this, "JSONPersistance", "valueList"), "add_1", [jr.get(l_value)])
                Nil
            })
                Nil
            }
            jr.call(jr.get_inherited(this, "JSONPersistance", "idList"), "add_1", [jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.get(l_id)])])
            Nil
        })
        jr.call(l_record_store, "closeRecordStore_0", [])
    jr.JNull
}

fn c1_m8__save(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_abe_client_information, l_string_as_j_s_o_n] = jargs
        jr.call(jr.get_inherited(this, "JSONPersistance", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_static("JSONPersistance", "JSON_")]), "append_1", [jr.get_field(jr.get_inherited(this, "JSONPersistance", "persistanceStrings"), "SAVING")]), "append_1", [l_string_as_j_s_o_n]), "toString_0", []), this, jr.get_field(jr.get_inherited(this, "JSONPersistance", "commonStrings"), "SAVE")])
        let l_record_store = jr.call_static("RecordStore", "openRecordStore_2", [jr.call(this, "getRecordId_1", [l_abe_client_information]), jr.JBool(True)])
        let l_byte_array_output_stream = jr.new("ByteArrayOutputStream", [])
        let l_output_stream = jr.new("DataOutputStream", [l_byte_array_output_stream])
        jr.call(l_output_stream, "writeUTF_1", [l_string_as_j_s_o_n])
        let l_saved_game_bytes = jr.call(l_byte_array_output_stream, "toByteArray_0", [])
        jr.try_catch(fn() {
            let l_records = jr.call(l_record_store, "enumerateRecords_3", [jr.get_static("NullRecordFilter", "NULL_RECORD_FILTER"), jr.get_static("NullRecordComparator", "NULL_RECORD_COMPARATOR"), jr.JBool(False)])
            jr.try_catch(fn() {
                case jr.truth(jr.call(l_records, "hasNextElement_0", [])) {
                    True -> {
                    jr.call(l_record_store, "setRecord_4", [jr.call(l_records, "nextRecordId_0", []), l_saved_game_bytes, jr.JInt(0), jr.alen(l_saved_game_bytes)])
                    Nil
                }
                    False -> {
                    jr.call(l_record_store, "addRecord_3", [l_saved_game_bytes, jr.JInt(0), jr.alen(l_saved_game_bytes)])
                    Nil
                }
                }
                Nil
            }, [], fn() {
                jr.call(l_records, "destroy_0", [])
                Nil
            })
            Nil
        }, [], fn() {
            jr.call(l_record_store, "closeRecordStore_0", [])
            Nil
        })
    jr.JNull
}

fn c1_m9__getjsonasstring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.gt(jr.call(jr.get_inherited(this, "JSONPersistance", "valueList"), "size_0", []), jr.JInt(0))) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "JSONPersistance", "valueList"), "get_1", [jr.JInt(0)]))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
        jr.JNull
    })
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_record_id] = jargs
        jr.super_init("BasicPersitance", this, [l_record_id])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "JSONPersistance",
        "org.allbinary.game.configuration.persistance.JSONPersistance",
        "BasicPersitance",
        [],
        False,
        [#("tsUtil", jr.JNull)],
        [#("JSON_", jr.JStr("JSON "))],
        [
            jr.Method("getRecordId_1", ["AbeClientInformationInterface"], False, c1_m4__getrecordid), 
            jr.Method("recordName_1", ["String"], True, c1_m5__recordname), 
            jr.Method("loadAll_1", ["AbeClientInformationInterface"], False, c1_m6__loadall), 
            jr.Method("loadAll_2", ["AbeClientInformationInterface", "int"], False, c1_m7__loadall), 
            jr.Method("save_2", ["AbeClientInformationInterface", "String"], False, c1_m8__save), 
            jr.Method("getJSONAsString_0", [], False, c1_m9__getjsonasstring), 
            jr.Method("jinit_1", ["String"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

