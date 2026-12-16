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






void JSONPersistance_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void JSONPersistance_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("JSONPersistance", "BasicPersitance");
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
}

static void JSONPersistance_initFields(JSONPersistance* this) {
    this->tsUtil = TsUtil_getInstance();
}


void JSONPersistance_init(JSONPersistance* this, const char* recordId) {
    JSONPersistance_register();
    JSONPersistance_staticInit();
        BasicPersitance_init(&this->base, recordId);
        JSONPersistance_initFields(this);
}

JSONPersistance* JSONPersistance_new(const char* recordId) {
    JSONPersistance* this = java_object_alloc(sizeof(JSONPersistance), "JSONPersistance");
    JSONPersistance_init(this, recordId);
    return this;
}


// throws Exception
void JSONPersistance_loadAll2(JSONPersistance* this, AbeClientInformationInterface* abeClientInformation) {
        ((typeof(&JSONPersistance_loadAll3)) java_virtual_method(this, "loadAll@3", "loadAll(AbeClientInformationInterface|int|)", (void*) &JSONPersistance_loadAll3))(this, abeClientInformation, 1);
}


// throws Exception
// Java overloaded method: C needs a different name
void JSONPersistance_loadAll3(JSONPersistance* this, AbeClientInformationInterface* abeClientInformation, int32_t size) {
        RecordStore* recordStore = RecordStore_openRecordStore(((typeof(&BasicPersitance_getRecordId)) java_virtual_method(this, "getRecordId", "getRecordId(AbeClientInformationInterface|)", (void*) &BasicPersitance_getRecordId))((void*) this, abeClientInformation), true);
        RecordEnumeration* recordEnum = ({ void* c23_receiver = (void*) (recordStore); ((typeof(&RecordStore_enumerateRecords)) java_virtual_method(c23_receiver, "enumerateRecords", "enumerateRecords(RecordFilter|RecordComparator|boolean|)", (void*) &RecordStore_enumerateRecords))(c23_receiver, (NullRecordFilter_staticInit(), NullRecordFilter_NULL_RECORD_FILTER), (NullRecordComparator_staticInit(), NullRecordComparator_NULL_RECORD_COMPARATOR), true); });
        ({ void* c23_receiver = (void*) (this->base.logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_string_of(({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (StringMaker_new()); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, this->base.persistanceStrings->NUMBER_OF_RECORDS); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, RecordEnumeration_numRecords(recordEnum)); })), this, this->base.persistanceStrings->LOAD_ALL); });
        SmallIntegerSingletonFactory* smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        StringMaker* stringBuffer = StringMaker_new();
        ByteArrayInputStream* byteArrayInputStream = nullptr;
        DataInputStream* inputStream = nullptr;
        const char* value = nullptr;
        int32_t id = 0;
        while (RecordEnumeration_hasNextElement(recordEnum)) {
            id = RecordEnumeration_nextRecordId(recordEnum);
            ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_delete)) java_virtual_method(c23_receiver, "delete", "delete(int|int|)", (void*) &StringMaker_delete))(c23_receiver, 0, ({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); })); });
            ({ void* c23_receiver = (void*) (this->base.logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_string_of(({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (stringBuffer); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, JSONPersistance_JSON_); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, this->base.persistanceStrings->LOADING_ID); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, id); })), this, this->base.persistanceStrings->LOAD_ALL); });
            byteArrayInputStream = ByteArrayInputStream_new(({ void* c23_receiver = (void*) (this->tsUtil); ((typeof(&TsUtil_getRecord)) java_virtual_method(c23_receiver, "getRecord", "getRecord(Any|int|)", (void*) &TsUtil_getRecord))(c23_receiver, recordStore, id); }));
            inputStream = DataInputStream_new(byteArrayInputStream);
            for (int32_t index = 0; index < size; index++) {
                value = DataInputStream_readUTF(inputStream);
                ({ void* c23_receiver = (void*) (this->base.logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, value, this, this->base.persistanceStrings->LOAD_ALL); });
                ({ void* c23_receiver = (void*) (this->base.valueList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, value); });
            }
            ({ void* c23_receiver = (void*) (this->base.idList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, JAVA_BOX(({ void* c23_receiver = (void*) (smallIntegerSingletonFactory); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, id); }))); });
        }
        ({ void* c23_receiver = (void*) (recordStore); ((typeof(&RecordStore_closeRecordStore)) java_virtual_method(c23_receiver, "closeRecordStore", "closeRecordStore()", (void*) &RecordStore_closeRecordStore))(c23_receiver); });
}


// throws Exception
void JSONPersistance_save(JSONPersistance* this, AbeClientInformationInterface* abeClientInformation, const char* stringAsJSON) {
        ({ void* c23_receiver = (void*) (this->base.logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_string_of(({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (StringMaker_new()); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, JSONPersistance_JSON_); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, this->base.persistanceStrings->SAVING); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, stringAsJSON); })), this, this->base.commonStrings->SAVE); });
        RecordStore* recordStore = RecordStore_openRecordStore(((typeof(&BasicPersitance_getRecordId)) java_virtual_method(this, "getRecordId", "getRecordId(AbeClientInformationInterface|)", (void*) &BasicPersitance_getRecordId))((void*) this, abeClientInformation), true);
        ByteArrayOutputStream* byteArrayOutputStream = ByteArrayOutputStream_new();
        DataOutputStream* outputStream = DataOutputStream_new(byteArrayOutputStream);
        DataOutputStream_writeUTF(outputStream, ((const char*) stringAsJSON));
        int8_t* savedGameBytes = ByteArrayOutputStream_toByteArray(byteArrayOutputStream);
        ({ void* c23_receiver = (void*) (recordStore); ((typeof(&RecordStore_addRecord)) java_virtual_method(c23_receiver, "addRecord", "addRecord(byte[]|int|int|)", (void*) &RecordStore_addRecord))(c23_receiver, savedGameBytes, 0, java_array_length(savedGameBytes)); });
        ({ void* c23_receiver = (void*) (recordStore); ((typeof(&RecordStore_closeRecordStore)) java_virtual_method(c23_receiver, "closeRecordStore", "closeRecordStore()", (void*) &RecordStore_closeRecordStore))(c23_receiver); });
}


const char* JSONPersistance_getJSONAsString(JSONPersistance* this) {
        if (({ void* c23_receiver = (void*) (this->base.valueList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) > 0) {
            return ((const char*) ({ void* c23_receiver = (void*) (this->base.valueList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); }));
        }
        return StringUtil_getInstance()->EMPTY_STRING;
}

