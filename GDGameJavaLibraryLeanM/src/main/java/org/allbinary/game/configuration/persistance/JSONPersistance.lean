-- Generated Code Do Not Modify
-- package org.allbinary.game.configuration.persistance
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_JSONPersistance

def jfields (this : JV) : JM JV := do
    JR.setField this "tsUtil" (<- JR.callStatic "TsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getRecordId_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_client : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "JSONPersistance" "recordName_1" #[(<- JR.callSuper "BasicPersitance" this "getRecordId_1" #[l_client])])


def m_recordName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fullName : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.le (<- JR.call l_fullName "length_0" #[]) (JV.int 32)) then
        return l_fullName
    let mut l_suffix : JV := (<- JR.callStatic "Integer" "toHexString_1" #[(<- JR.call l_fullName "hashCode_0" #[])])
    return (<- JR.concat (<- JR.concat (<- JR.call l_fullName "substring_2" #[(JV.int 0), (<- JR.sub (JV.int 31) (<- JR.call l_suffix "length_0" #[]))]) (JV.str "_")) l_suffix)


def m_loadAll_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "loadAll_2" #[l_abeClientInformation, (JV.int 1)])
    pure JV.null


def m_loadAll_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (JR.arg jargs 1))
    let mut l_recordStore : JV := (<- JR.callStatic "RecordStore" "openRecordStore_2" #[(<- JR.call this "getRecordId_1" #[l_abeClientInformation]), (JV.bool true)])
    let mut l_recordEnum : JV := (<- JR.call l_recordStore "enumerateRecords_3" #[(<- JR.getStatic "NullRecordFilter" "NULL_RECORD_FILTER"), (<- JR.getStatic "NullRecordComparator" "NULL_RECORD_COMPARATOR"), (JV.bool true)])
    let _ := (<- JR.call (<- JR.getInherited this "JSONPersistance" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.getInherited this "JSONPersistance" "persistanceStrings") "NUMBER_OF_RECORDS")]) "appendint_1" #[(<- JR.call l_recordEnum "numRecords_0" #[])]) "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "JSONPersistance" "persistanceStrings") "LOAD_ALL")])
    let mut l_smallIntegerSingletonFactory : JV := (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_byteArrayInputStream : JV := JV.null
    let mut l_inputStream : JV := JV.null
    let mut l_value : JV := JV.null
    let mut l_id : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (<- JR.call l_recordEnum "hasNextElement_0" #[])) then break
        l_id := (JR.asI (<- JR.call l_recordEnum "nextRecordId_0" #[]))
        let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
        let _ := (<- JR.call (<- JR.getInherited this "JSONPersistance" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "JSONPersistance" "JSON_")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "JSONPersistance" "persistanceStrings") "LOADING_ID")]) "appendint_1" #[l_id]) "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "JSONPersistance" "persistanceStrings") "LOAD_ALL")])
        l_byteArrayInputStream := (<- JR.new "ByteArrayInputStream" #[(<- JR.call (<- JR.getField this "tsUtil") "getRecord_2" #[l_recordStore, l_id])])
        l_inputStream := (<- JR.new "DataInputStream" #[l_byteArrayInputStream])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_value := (<- JR.call l_inputStream "readUTF_0" #[])
                let _ := (<- JR.call (<- JR.getInherited this "JSONPersistance" "logUtil") "putF_3" #[l_value, this, (<- JR.getField (<- JR.getInherited this "JSONPersistance" "persistanceStrings") "LOAD_ALL")])
                let _ := (<- JR.call (<- JR.getInherited this "JSONPersistance" "valueList") "add_1" #[l_value])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.getInherited this "JSONPersistance" "idList") "add_1" #[(<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[l_id])])
        pure ()
    let _ := (<- JR.call l_recordStore "closeRecordStore_0" #[])
    pure JV.null


def m_save_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_stringAsJSON : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getInherited this "JSONPersistance" "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getStatic "JSONPersistance" "JSON_")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "JSONPersistance" "persistanceStrings") "SAVING")]) "append_1" #[l_stringAsJSON]) "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "JSONPersistance" "commonStrings") "SAVE")])
    let mut l_recordStore : JV := (<- JR.callStatic "RecordStore" "openRecordStore_2" #[(<- JR.call this "getRecordId_1" #[l_abeClientInformation]), (JV.bool true)])
    let mut l_byteArrayOutputStream : JV := (<- JR.new "ByteArrayOutputStream" #[])
    let mut l_outputStream : JV := (<- JR.new "DataOutputStream" #[l_byteArrayOutputStream])
    let _ := (<- JR.call l_outputStream "writeUTF_1" #[l_stringAsJSON])
    let mut l_savedGameBytes : JV := (<- JR.call l_byteArrayOutputStream "toByteArray_0" #[])
    try
        let mut l_records : JV := (<- JR.call l_recordStore "enumerateRecords_3" #[(<- JR.getStatic "NullRecordFilter" "NULL_RECORD_FILTER"), (<- JR.getStatic "NullRecordComparator" "NULL_RECORD_COMPARATOR"), (JV.bool false)])
        try
            if JR.truth (<- JR.call l_records "hasNextElement_0" #[]) then
                let _ := (<- JR.call l_recordStore "setRecord_4" #[(<- JR.call l_records "nextRecordId_0" #[]), l_savedGameBytes, (JV.int 0), (<- JR.alen l_savedGameBytes)])
                pure ()
            else
                let _ := (<- JR.call l_recordStore "addRecord_3" #[l_savedGameBytes, (JV.int 0), (<- JR.alen l_savedGameBytes)])
                pure ()
            pure ()
        finally
            let _ := (<- JR.call l_records "destroy_0" #[])
            pure ()
        pure ()
    finally
        let _ := (<- JR.call l_recordStore "closeRecordStore_0" #[])
        pure ()
    pure JV.null


def m_getJSONAsString_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getInherited this "JSONPersistance" "valueList") "size_0" #[]) (JV.int 0)) then
        return (<- JR.call (<- JR.getInherited this "JSONPersistance" "valueList") "get_1" #[(JV.int 0)])
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_recordId : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicPersitance" this #[l_recordId]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "JSONPersistance",
    javaName := "org.allbinary.game.configuration.persistance.JSONPersistance",
    super := "BasicPersitance",
    interfaces := #[],
    isInterface := false,
    fields := #[("tsUtil", JV.null)],
    statics := #[("JSON_", (JV.str "JSON "))],
    methods := #[
        ("getRecordId_1", #["AbeClientInformationInterface"], false, m_getRecordId_1), 
        ("recordName_1", #["String"], true, m_recordName_1), 
        ("loadAll_1", #["AbeClientInformationInterface"], false, m_loadAll_1), 
        ("loadAll_2", #["AbeClientInformationInterface", "int"], false, m_loadAll_2), 
        ("save_2", #["AbeClientInformationInterface", "String"], false, m_save_2), 
        ("getJSONAsString_0", #[], false, m_getJSONAsString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_JSONPersistance


