/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.configuration.persistance
// jimport java.io.ByteArrayInputStream
// jimport java.io.ByteArrayOutputStream
// jimport java.io.DataInputStream
// jimport java.io.DataOutputStream
// jimport javax.microedition.rms.RecordEnumeration
// jimport javax.microedition.rms.RecordStore
// jimport org.allbinary.TsUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

// jclass JSONPersistance extends BasicPersitance
// jfield JSONPersistance tsUtil
JSONPersistance__sinit: i64 = 0;
JSONPersistance__sv_JSON_: i64 = 0;
JSONPersistance__sget_JSON_ :: proc() -> i64 { JSONPersistance__clinit(); return JSONPersistance__sv_JSON_; }
JSONPersistance__sset_JSON_ :: proc(v: i64) -> i64 { JSONPersistance__clinit(); JSONPersistance__sv_JSON_ = v; return v; }
JSONPersistance__clinit :: proc() -> i64 {
    if JSONPersistance__sinit != 0 { return 0; }
    JSONPersistance__sinit = 1;
    BasicPersitance__clinit();
    JSONPersistance__sv_JSON_ = jr_str("JSON ");
    return 0;
}
JSONPersistance__initFields :: proc(this: i64) -> i64 {
    JSONPersistance__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
JSONPersistance__init_1 :: proc(this: i64, p_recordId: i64) -> i64 {
    l_recordId: i64 = p_recordId;
        BasicPersitance__init_1(this, l_recordId);
        if jexc != 0 { return 0; }
        JSONPersistance__initFields(this);
    return 0;
}
JSONPersistance__new_1 :: proc(p_recordId: i64) -> i64 {
    JSONPersistance__clinit();
    this := jnew(jcid_JSONPersistance, jsize_JSONPersistance);
    JSONPersistance__init_1(this, p_recordId);
    if jexc != 0 { return 0; }
    return this;
}
JSONPersistance__m_loadAll_1 :: proc(this: i64, p_abeClientInformation: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
        jm_loadAll_2(this, l_abeClientInformation, 1);
        if jexc != 0 { return 0; }
    return 0;
}
JSONPersistance__m_loadAll_2 :: proc(this: i64, p_abeClientInformation: i64, p_size: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    l_size: i64 = p_size;
        l_recordStore: i64 = RecordStore__s_openRecordStore_2(jm_getRecordId_1(this, l_abeClientInformation), 1);
        if jexc != 0 { return 0; }
        l_recordEnum: i64 = jm_enumerateRecords_3(l_recordStore, NullRecordFilter__sget_NULL_RECORD_FILTER(), NullRecordComparator__sget_NULL_RECORD_COMPARATOR(), 1);
        if jexc != 0 { return 0; }
        jm_putF_3(JSONPersistance__uget_logUtil(this), jm_toString_0(jm_appendint_1(jm_append_1(StringMaker__new_0(), jgetf_NUMBER_OF_RECORDS(JSONPersistance__uget_persistanceStrings(this))), ji(jm_numRecords_0(l_recordEnum)))), this, jgetf_LOAD_ALL(JSONPersistance__uget_persistanceStrings(this)));
        if jexc != 0 { return 0; }
        l_smallIntegerSingletonFactory: i64 = SmallIntegerSingletonFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_stringBuffer: i64 = StringMaker__new_0();
        if jexc != 0 { return 0; }
        l_byteArrayInputStream: i64 = 0;
        l_inputStream: i64 = 0;
        l_value: i64 = 0;
        l_id: i64 = 0;
        for jt(jm_hasNextElement_0(l_recordEnum)) {
            l_id = jm_nextRecordId_0(l_recordEnum);
            if jexc != 0 { break; }
            jm_delete_2(l_stringBuffer, 0, jm_length_0(l_stringBuffer));
            if jexc != 0 { break; }
            jm_putF_3(JSONPersistance__uget_logUtil(this), jm_toString_0(jm_appendint_1(jm_append_1(jm_append_1(l_stringBuffer, JSONPersistance__sget_JSON_()), jgetf_LOADING_ID(JSONPersistance__uget_persistanceStrings(this))), l_id)), this, jgetf_LOAD_ALL(JSONPersistance__uget_persistanceStrings(this)));
            if jexc != 0 { break; }
            l_byteArrayInputStream = ByteArrayInputStream__new_1(jm_getRecord_2(JSONPersistance__uget_tsUtil(this), l_recordStore, l_id));
            if jexc != 0 { break; }
            l_inputStream = DataInputStream__new_1(l_byteArrayInputStream);
            if jexc != 0 { break; }
            if true {
                l_index: i64 = 0;
                jfirst_N66964 := true;
                for {
                    if !jfirst_N66964 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N66964 = false;
                    if !jt(jb(l_index < l_size)) { break; }
                l_value = jm_readUTF_0(l_inputStream);
                if jexc != 0 { break; }
                jm_putF_3(JSONPersistance__uget_logUtil(this), l_value, this, jgetf_LOAD_ALL(JSONPersistance__uget_persistanceStrings(this)));
                if jexc != 0 { break; }
                jm_add_1(JSONPersistance__uget_valueList(this), l_value);
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { break; }
            jm_add_1(JSONPersistance__uget_idList(this), jm_getAt_1(l_smallIntegerSingletonFactory, l_id));
            if jexc != 0 { break; }
        }
        if jexc != 0 { return 0; }
        jm_closeRecordStore_0(l_recordStore);
        if jexc != 0 { return 0; }
    return 0;
}
JSONPersistance__m_save_2 :: proc(this: i64, p_abeClientInformation: i64, p_stringAsJSON: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    l_stringAsJSON: i64 = p_stringAsJSON;
        jm_putF_3(JSONPersistance__uget_logUtil(this), jm_toString_0(jm_append_1(jm_append_1(jm_append_1(StringMaker__new_0(), JSONPersistance__sget_JSON_()), jgetf_SAVING(JSONPersistance__uget_persistanceStrings(this))), l_stringAsJSON)), this, jgetf_SAVE(JSONPersistance__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        l_recordStore: i64 = RecordStore__s_openRecordStore_2(jm_getRecordId_1(this, l_abeClientInformation), 1);
        if jexc != 0 { return 0; }
        l_byteArrayOutputStream: i64 = ByteArrayOutputStream__new_0();
        if jexc != 0 { return 0; }
        l_outputStream: i64 = DataOutputStream__new_1(l_byteArrayOutputStream);
        if jexc != 0 { return 0; }
        jm_writeUTF_1(l_outputStream, l_stringAsJSON);
        if jexc != 0 { return 0; }
        l_savedGameBytes: i64 = jm_toByteArray_0(l_byteArrayOutputStream);
        if jexc != 0 { return 0; }
        jm_addRecord_3(l_recordStore, l_savedGameBytes, 0, jr_alen(l_savedGameBytes));
        if jexc != 0 { return 0; }
        jm_closeRecordStore_0(l_recordStore);
        if jexc != 0 { return 0; }
    return 0;
}
JSONPersistance__m_getJSONAsString_0 :: proc(this: i64) -> i64 {
        if jt(jb(jm_size_0(JSONPersistance__uget_valueList(this)) > 0)) {
            { return jm_get_1(JSONPersistance__uget_valueList(this), 0); }
        }
        { return jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()); }
    return 0;
}

