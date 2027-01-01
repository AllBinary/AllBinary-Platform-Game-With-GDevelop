// Generated Code Do Not Modify
#include "org/allbinary/game/configuration/persistance/JSONPersistance.h"
#include "javax/microedition/rms/RecordEnumeration.h"
#include "javax/microedition/rms/RecordStore.h"
#include "org/allbinary/TsUtil.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h"
#if __has_include("org/allbinary/game/configuration/persistance/BasicPersitance.h")
#include "org/allbinary/game/configuration/persistance/BasicPersitance.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/NullRecordFilter.h")
#include "org/allbinary/game/configuration/persistance/NullRecordFilter.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/NullRecordComparator.h")
#include "org/allbinary/game/configuration/persistance/NullRecordComparator.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


static const char* JSONPersistance_JSON_ = "JSON ";
JAVA_REFS_OF(JSONPersistance, &BasicPersitance_refs, JAVA_FIELD_OFFSET(JSONPersistance, tsUtil), -1);









static void JSONPersistance_staticInitBody(void) {
    BasicPersitance_staticInit();
}

void JSONPersistance_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.configuration.persistance.JSONPersistance", JSONPersistance_staticInitBody);
}

void JSONPersistance_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("JSONPersistance", "BasicPersitance");
    java_register_class_name("JSONPersistance", "org.allbinary.game.configuration.persistance.JSONPersistance");
    java_register_method("JSONPersistance", "getRecordId", (void*) JSONPersistance_getRecordId);
    java_register_method("JSONPersistance", "getRecordId(AbeClientInformationInterface|)", (void*) JSONPersistance_getRecordId);
    java_register_method("JSONPersistance", "getRecordId@2", (void*) JSONPersistance_getRecordId);
    java_register_method("JSONPersistance", "loadAll", (void*) JSONPersistance_loadAll2);
    java_register_method("JSONPersistance", "loadAll(AbeClientInformationInterface|)", (void*) JSONPersistance_loadAll2);
    java_register_method("JSONPersistance", "loadAll@2", (void*) JSONPersistance_loadAll2);
    java_register_method("JSONPersistance", "loadAll(AbeClientInformationInterface|int|)", (void*) JSONPersistance_loadAll3);
    java_register_method("JSONPersistance", "loadAll@3", (void*) JSONPersistance_loadAll3);
    java_register_method("JSONPersistance", "save", (void*) JSONPersistance_save);
    java_register_method("JSONPersistance", "save(AbeClientInformationInterface|String|)", (void*) JSONPersistance_save);
    java_register_method("JSONPersistance", "save@3", (void*) JSONPersistance_save);
    java_register_method("JSONPersistance", "getJSONAsString", (void*) JSONPersistance_getJSONAsString);
    java_register_method("JSONPersistance", "getJSONAsString()", (void*) JSONPersistance_getJSONAsString);
    java_register_method("JSONPersistance", "getJSONAsString@1", (void*) JSONPersistance_getJSONAsString);
    registered = true;
}

static void JSONPersistance_initFields(JSONPersistance* this) {
    J_S(J_SET(this->tsUtil, J_X(TsUtil_getInstance())));
}


void JSONPersistance_init(JSONPersistance* this, const char* recordId) {
    JSONPersistance_register();
    JSONPersistance_staticInit();
        J_S(BasicPersitance_init(&this->base, recordId));
        JSONPersistance_initFields(this);
}

JSONPersistance* JSONPersistance_new(const char* recordId) {
    JSONPersistance* this = JAVA_NEW(JSONPersistance);
    JSONPersistance_init(this, recordId);
    return this;
}


const char* JSONPersistance_getRecordId(JSONPersistance* this, AbeClientInformationInterface* client) {
        return J_X(J_X(JSONPersistance_recordName(J_X(BasicPersitance_getRecordId((&this->base), client)))));
}


const char* JSONPersistance_recordName(const char* fullName) {
    JSONPersistance_staticInit();
        if (J_X(J_X(((int32_t) strlen(fullName))) <= 32)) {
            return J_X(fullName);
        }
        J_VAR(const char*, suffix, J_X(Integer_toHexString(J_X(java_string_hashCode(fullName)))));
        return J_X(J_X(java_concat(J_X(java_concat(J_X(java_substring(fullName, 0, J_X(31 - J_X(((int32_t) strlen(suffix)))))), "_")), suffix)));
}


// throws Exception
void JSONPersistance_loadAll2(JSONPersistance* this, AbeClientInformationInterface* abeClientInformation) {
        J_S(((typeof(&JSONPersistance_loadAll3)) java_virtual_method(this, "loadAll@3", "loadAll(AbeClientInformationInterface|int|)", (void*) &JSONPersistance_loadAll3))(this, abeClientInformation, 1));
}


// throws Exception
// Java overloaded method: C needs a different name
void JSONPersistance_loadAll3(JSONPersistance* this, AbeClientInformationInterface* abeClientInformation, int32_t size) {
        J_VAR(RecordStore*, recordStore, J_X(RecordStore_openRecordStore(J_X(((typeof(&JSONPersistance_getRecordId)) java_virtual_method(this, "getRecordId", "getRecordId(AbeClientInformationInterface|)", (void*) &JSONPersistance_getRecordId))(this, abeClientInformation)), true)));
        J_VAR(RecordEnumeration*, recordEnum, J_X(({ void* c23_receiver = (void*) (recordStore); ((typeof(&RecordStore_enumerateRecords)) java_virtual_method(c23_receiver, "enumerateRecords", "enumerateRecords(RecordFilter|RecordComparator|boolean|)", (void*) &RecordStore_enumerateRecords))(c23_receiver, J_LS(NullRecordFilter_staticInit(), NullRecordFilter_NULL_RECORD_FILTER), J_LS(NullRecordComparator_staticInit(), NullRecordComparator_NULL_RECORD_COMPARATOR), true); })));
        J_S(({ auto jo1 = J_X(J_F(this->base.logUtil)); auto jo2 = J_X(J_X(java_to_string(J_X(({ auto jo3 = J_X(J_X(({ auto jo4 = J_X(J_X(StringMaker_new())); ({ void* c23_receiver = (void*) (jo4); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_F(this->base.persistanceStrings)->NUMBER_OF_RECORDS)); }); }))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_X(RecordEnumeration_numRecords(recordEnum))); }); }))))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, jo2, this, J_L(J_F(this->base.persistanceStrings)->LOAD_ALL)); }); }));
        J_VAR(SmallIntegerSingletonFactory*, smallIntegerSingletonFactory, J_X(SmallIntegerSingletonFactory_getInstance()));
        J_VAR(StringMaker*, stringBuffer, J_X(StringMaker_new()));
        J_VAR0(ByteArrayInputStream*, byteArrayInputStream);
        J_VAR0(DataInputStream*, inputStream);
        J_VAR0(const char*, value);
        int32_t id = 0;
        while (J_X(RecordEnumeration_hasNextElement(recordEnum))) {
            J_S(id = J_X(RecordEnumeration_nextRecordId(recordEnum)));
            J_S(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_delete)) java_virtual_method(c23_receiver, "delete", "delete(int|int|)", (void*) &StringMaker_delete))(c23_receiver, 0, J_X(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); }))); }));
            J_S(({ auto jo5 = J_X(J_F(this->base.logUtil)); auto jo6 = J_X(J_X(java_to_string(J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo7 = J_X(J_X(({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(JSONPersistance_JSON_)); }))); ({ void* c23_receiver = (void*) (jo7); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_F(this->base.persistanceStrings)->LOADING_ID)); }); }))); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, id); }))))); ({ void* c23_receiver = (void*) (jo5); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, jo6, this, J_L(J_F(this->base.persistanceStrings)->LOAD_ALL)); }); }));
            J_S(J_SETV(byteArrayInputStream, J_X(ByteArrayInputStream_new(J_X(({ void* c23_receiver = (void*) (J_F(this->tsUtil)); ((typeof(&TsUtil_getRecord)) java_virtual_method(c23_receiver, "getRecord", "getRecord(Any|int|)", (void*) &TsUtil_getRecord))(c23_receiver, recordStore, id); }))))));
            J_S(J_SETV(inputStream, J_X(DataInputStream_new(byteArrayInputStream))));
            for (int32_t index = 0; index < size; index++) {
                J_S(J_SETV(value, J_X(DataInputStream_readUTF(inputStream))));
                J_S(({ void* c23_receiver = (void*) (J_F(this->base.logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, value, this, J_L(J_F(this->base.persistanceStrings)->LOAD_ALL)); }));
                J_S(({ void* c23_receiver = (void*) (J_F(this->base.valueList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, value); }));
            }
            J_S(({ auto jo8 = J_X(J_F(this->base.idList)); ({ void* c23_receiver = (void*) (jo8); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(JAVA_BOX(J_X(({ void* c23_receiver = (void*) (smallIntegerSingletonFactory); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, id); }))))); }); }));
        }
        J_S(({ void* c23_receiver = (void*) (recordStore); ((typeof(&RecordStore_closeRecordStore)) java_virtual_method(c23_receiver, "closeRecordStore", "closeRecordStore()", (void*) &RecordStore_closeRecordStore))(c23_receiver); }));
}


// throws Exception
void JSONPersistance_save(JSONPersistance* this, AbeClientInformationInterface* abeClientInformation, const char* stringAsJSON) {
        J_S(({ auto jo1 = J_X(J_F(this->base.logUtil)); auto jo2 = J_X(J_X(java_to_string(J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(StringMaker_new())); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(JSONPersistance_JSON_)); }))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_F(this->base.persistanceStrings)->SAVING)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, stringAsJSON); }))))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, jo2, this, J_L(J_F(this->base.commonStrings)->SAVE)); }); }));
        J_VAR(RecordStore*, recordStore, J_X(RecordStore_openRecordStore(J_X(((typeof(&JSONPersistance_getRecordId)) java_virtual_method(this, "getRecordId", "getRecordId(AbeClientInformationInterface|)", (void*) &JSONPersistance_getRecordId))(this, abeClientInformation)), true)));
        J_VAR(ByteArrayOutputStream*, byteArrayOutputStream, J_X(ByteArrayOutputStream_new()));
        J_VAR(DataOutputStream*, outputStream, J_X(DataOutputStream_new(byteArrayOutputStream)));
        J_S(DataOutputStream_writeUTF(outputStream, ((const char*) stringAsJSON)));
        J_VAR(int8_t*, savedGameBytes, J_X(ByteArrayOutputStream_toByteArray(byteArrayOutputStream)));
        {
        JAVA_TRY_BEGIN(jtry1);
        if (setjmp(jtry1.jumpBuffer) == 0) {
            J_VAR(RecordEnumeration*, records, J_X(({ void* c23_receiver = (void*) (recordStore); ((typeof(&RecordStore_enumerateRecords)) java_virtual_method(c23_receiver, "enumerateRecords", "enumerateRecords(RecordFilter|RecordComparator|boolean|)", (void*) &RecordStore_enumerateRecords))(c23_receiver, J_LS(NullRecordFilter_staticInit(), NullRecordFilter_NULL_RECORD_FILTER), J_LS(NullRecordComparator_staticInit(), NullRecordComparator_NULL_RECORD_COMPARATOR), false); })));
            {
            JAVA_TRY_BEGIN(jtry2);
            if (setjmp(jtry2.jumpBuffer) == 0) {
                if (J_X(RecordEnumeration_hasNextElement(records))) {
                    J_S(({ void* c23_receiver = (void*) (recordStore); ((typeof(&RecordStore_setRecord)) java_virtual_method(c23_receiver, "setRecord", "setRecord(int|byte[]|int|int|)", (void*) &RecordStore_setRecord))(c23_receiver, J_X(RecordEnumeration_nextRecordId(records)), savedGameBytes, 0, J_X(java_array_length(savedGameBytes))); }));
                } else {
                    J_S(({ void* c23_receiver = (void*) (recordStore); ((typeof(&RecordStore_addRecord)) java_virtual_method(c23_receiver, "addRecord", "addRecord(byte[]|int|int|)", (void*) &RecordStore_addRecord))(c23_receiver, savedGameBytes, 0, J_X(java_array_length(savedGameBytes))); }));
                }
            }
            java_try_leave(&jtry2);
            {
                J_S(RecordEnumeration_destroy(records));
            }
            java_try_rethrow(&jtry2);
            }
        }
        java_try_leave(&jtry1);
        {
            J_S(({ void* c23_receiver = (void*) (recordStore); ((typeof(&RecordStore_closeRecordStore)) java_virtual_method(c23_receiver, "closeRecordStore", "closeRecordStore()", (void*) &RecordStore_closeRecordStore))(c23_receiver); }));
        }
        java_try_rethrow(&jtry1);
        }
}


const char* JSONPersistance_getJSONAsString(JSONPersistance* this) {
        if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->base.valueList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) > 0)) {
            return J_X(J_X(((const char*) J_X(({ void* c23_receiver = (void*) (J_F(this->base.valueList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); })))));
        }
        return J_X(J_L(J_X(StringUtil_getInstance())->EMPTY_STRING));
}

