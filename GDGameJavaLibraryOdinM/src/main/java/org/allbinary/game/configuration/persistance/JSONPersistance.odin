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
// jref JSONPersistance tsUtil
JSONPersistance__sinit: i64 = 0;
JSONPersistance__sv_JSON_: i64 = 0;
JSONPersistance__sget_JSON_ :: proc() -> i64 { return jr_str("JSON "); }
JSONPersistance__sset_JSON_ :: proc(v: i64) -> i64 { if JSONPersistance__sinit != 1 { JSONPersistance__clinit(); if jexc != 0 { return 0; } } jr_sset(&JSONPersistance__sv_JSON_, v); return v; }
JSONPersistance__clinit :: proc() -> i64 {
    if JSONPersistance__sinit != 0 { return jr_classInitAgain(JSONPersistance__sinit, "org.allbinary.game.configuration.persistance.JSONPersistance"); }
    JSONPersistance__sinit = 1;
    BasicPersitance__clinit();
    jfm := jr_enter();
    jr_sset(&JSONPersistance__sv_JSON_, jr_str("JSON "));
    jr_tpop(jfm);
    if jexc != 0 { JSONPersistance__sinit = 2; }
    return 0;
}
JSONPersistance__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    JSONPersistance__uset_tsUtil(this, TsUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
JSONPersistance__init_1 :: proc(this: i64, p_recordId: i64) -> i64 {
    l_recordId: i64 = p_recordId;
    jfm := jr_enter();
        BasicPersitance__init_1(this, l_recordId);
        if jexc != 0 { return 0; }
        JSONPersistance__initFields(this);
        if jexc != 0 { return 0; }
        jr_tpop(jfm);
    return 0;
}
JSONPersistance__new_1 :: proc(p_recordId: i64) -> i64 {
    if JSONPersistance__sinit != 1 { JSONPersistance__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_JSONPersistance, jsize_JSONPersistance);
    JSONPersistance__init_1(this, p_recordId);
    if jexc != 0 { return 0; }
    return this;
}
JSONPersistance__m_getRecordId_1 :: proc(this: i64, p_client: i64) -> i64 {
    l_client: i64 = p_client;
    jfm := jr_enter();
    jbody: {
        { return jr_ret(JSONPersistance__s_recordName_1((jx(BasicPersitance__m_getRecordId_1(this, l_client)) or_break jbody)), jfm); }
    }
    return 0;
}
JSONPersistance__s_recordName_1 :: proc(p_fullName: i64) -> i64 {
    if JSONPersistance__sinit != 1 { JSONPersistance__clinit(); if jexc != 0 { return 0; } }
    l_fullName: i64 = p_fullName;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_length_0(l_fullName)) or_break jbody) <= 32)), jfm) {
            { return jr_ret(l_fullName, jfm); }
        }
        l_suffix: i64 = jr_own(Integer__s_toHexString_1((jx(jm_hashCode_0(l_fullName)) or_break jbody))); defer jr_ldrop(&l_suffix);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jr_concat(jr_concat(jm_substring_2(l_fullName, 0, ji(31 - (jx(jm_length_0(l_suffix)) or_break jbody))), jr_str("_")), l_suffix), jfm); }
    }
    return 0;
}
JSONPersistance__m_loadAll_1 :: proc(this: i64, p_abeClientInformation: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    jfm := jr_enter();
        jm_loadAll_2(this, l_abeClientInformation, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
JSONPersistance__m_loadAll_2 :: proc(this: i64, p_abeClientInformation: i64, p_size: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    l_size: i64 = p_size;
    jfm := jr_enter();
    jbody: {
        l_recordStore: i64 = jr_own(RecordStore__s_openRecordStore_2((jx(jm_getRecordId_1(this, l_abeClientInformation)) or_break jbody), 1)); defer jr_ldrop(&l_recordStore);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_recordEnum: i64 = jr_own(jm_enumerateRecords_3(l_recordStore, (jx(NullRecordFilter__sget_NULL_RECORD_FILTER()) or_break jbody), (jx(NullRecordComparator__sget_NULL_RECORD_COMPARATOR()) or_break jbody), 1)); defer jr_ldrop(&l_recordEnum);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_putF_3(JSONPersistance__uget_logUtil(this), jm_toString_0((jx(jm_appendint_1((jx(jm_append_1(StringMaker__new_0(), (jx(jgetf_NUMBER_OF_RECORDS(JSONPersistance__uget_persistanceStrings(this))) or_break jbody))) or_break jbody), (jx(jm_numRecords_0(l_recordEnum)) or_break jbody))) or_break jbody)), this, (jx(jgetf_LOAD_ALL(JSONPersistance__uget_persistanceStrings(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_smallIntegerSingletonFactory: i64 = jr_own(SmallIntegerSingletonFactory__s_getInstance_0()); defer jr_ldrop(&l_smallIntegerSingletonFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_stringBuffer: i64 = jr_own(StringMaker__new_0()); defer jr_ldrop(&l_stringBuffer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_byteArrayInputStream: i64 = 0; defer jr_ldrop(&l_byteArrayInputStream);
        l_inputStream: i64 = 0; defer jr_ldrop(&l_inputStream);
        l_value: i64 = 0; defer jr_ldrop(&l_value);
        l_id: i64 = 0;
        for jr_tv(jt((jx(jm_hasNextElement_0(l_recordEnum)) or_break jbody)), jfm) {
            l_id = jm_nextRecordId_0(l_recordEnum);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_delete_2(l_stringBuffer, 0, (jx(jm_length_0(l_stringBuffer)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_putF_3(JSONPersistance__uget_logUtil(this), jm_toString_0((jx(jm_appendint_1((jx(jm_append_1(jm_append_1(l_stringBuffer, JSONPersistance__sget_JSON_()), (jx(jgetf_LOADING_ID(JSONPersistance__uget_persistanceStrings(this))) or_break jbody))) or_break jbody), l_id)) or_break jbody)), this, (jx(jgetf_LOAD_ALL(JSONPersistance__uget_persistanceStrings(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_byteArrayInputStream, ByteArrayInputStream__new_1((jx(jm_getRecord_2(JSONPersistance__uget_tsUtil(this), l_recordStore, l_id)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_inputStream, DataInputStream__new_1(l_byteArrayInputStream));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
                jr_lset(&l_value, jm_readUTF_0(l_inputStream));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_putF_3(JSONPersistance__uget_logUtil(this), l_value, this, (jx(jgetf_LOAD_ALL(JSONPersistance__uget_persistanceStrings(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1(JSONPersistance__uget_valueList(this), l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            jm_add_1(JSONPersistance__uget_idList(this), (jx(jm_getAt_1(l_smallIntegerSingletonFactory, l_id)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_closeRecordStore_0(l_recordStore);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
JSONPersistance__m_save_2 :: proc(this: i64, p_abeClientInformation: i64, p_stringAsJSON: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    l_stringAsJSON: i64 = p_stringAsJSON;
    jfm := jr_enter();
    jbody: {
        jm_putF_3(JSONPersistance__uget_logUtil(this), jm_toString_0((jx(jm_append_1((jx(jm_append_1(jm_append_1((jx(StringMaker__new_0()) or_break jbody), JSONPersistance__sget_JSON_()), (jx(jgetf_SAVING(JSONPersistance__uget_persistanceStrings(this))) or_break jbody))) or_break jbody), l_stringAsJSON)) or_break jbody)), this, (jx(jgetf_SAVE(JSONPersistance__uget_commonStrings(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_recordStore: i64 = jr_own(RecordStore__s_openRecordStore_2((jx(jm_getRecordId_1(this, l_abeClientInformation)) or_break jbody), 1)); defer jr_ldrop(&l_recordStore);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_byteArrayOutputStream: i64 = jr_own(ByteArrayOutputStream__new_0()); defer jr_ldrop(&l_byteArrayOutputStream);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_outputStream: i64 = jr_own(DataOutputStream__new_1(l_byteArrayOutputStream)); defer jr_ldrop(&l_outputStream);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_writeUTF_1(l_outputStream, l_stringAsJSON);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_savedGameBytes: i64 = jr_own(jm_toByteArray_0(l_byteArrayOutputStream)); defer jr_ldrop(&l_savedGameBytes);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_3: {
        jtry_3: {
            l_records: i64 = jr_own(jm_enumerateRecords_3(l_recordStore, (jx(NullRecordFilter__sget_NULL_RECORD_FILTER()) or_break jtry_3), (jx(NullRecordComparator__sget_NULL_RECORD_COMPARATOR()) or_break jtry_3), 0)); defer jr_ldrop(&l_records);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_3; }
            jfin_5: {
            jtry_5: {
                if jr_tv(jt((jx(jm_hasNextElement_0(l_records)) or_break jtry_5)), jfm) {
                    jm_setRecord_4(l_recordStore, jm_nextRecordId_0(l_records), l_savedGameBytes, 0, (jx(jr_alen(l_savedGameBytes)) or_break jtry_5));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_5; }
                } else {
                    jm_addRecord_3(l_recordStore, l_savedGameBytes, 0, (jx(jr_alen(l_savedGameBytes)) or_break jtry_5));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_5; }
                }
            }
            }
            if true {
                jsave_5 := jr_excTake(); defer jr_ldrop(&jsave_5); jr_tpop(jfm);
                jm_destroy_0(l_records);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_3; }
                if jexc == 0 { jexc = jsave_5; jsave_5 = 0; }
            }
            if jexc != 0 { break jtry_3; }
        }
        }
        if true {
            jsave_3 := jr_excTake(); defer jr_ldrop(&jsave_3); jr_tpop(jfm);
            jm_closeRecordStore_0(l_recordStore);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_3; jsave_3 = 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
JSONPersistance__m_getJSONAsString_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_size_0(JSONPersistance__uget_valueList(this))) or_break jbody) > 0)), jfm) {
            { return jr_ret(jm_get_1(JSONPersistance__uget_valueList(this), 0), jfm); }
        }
        { return jr_ret(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), jfm); }
    }
    return 0;
}

