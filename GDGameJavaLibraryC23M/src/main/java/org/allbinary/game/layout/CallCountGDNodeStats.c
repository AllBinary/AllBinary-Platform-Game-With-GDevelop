// Generated Code Do Not Modify
#include "org/allbinary/game/layout/CallCountGDNodeStats.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/string/CommonSeps.h"






void CallCountGDNodeStats_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void CallCountGDNodeStats_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("CallCountGDNodeStats", nullptr);
    java_register_method("CallCountGDNodeStats", "<new>", (void*) CallCountGDNodeStats_new);
    java_register_method("CallCountGDNodeStats", "reset", (void*) CallCountGDNodeStats_reset);
    java_register_method("CallCountGDNodeStats", "reset()", (void*) CallCountGDNodeStats_reset);
    java_register_method("CallCountGDNodeStats", "reset@1", (void*) CallCountGDNodeStats_reset);
    java_register_method("CallCountGDNodeStats", "push", (void*) CallCountGDNodeStats_push);
    java_register_method("CallCountGDNodeStats", "push(int|int|)", (void*) CallCountGDNodeStats_push);
    java_register_method("CallCountGDNodeStats", "push@3", (void*) CallCountGDNodeStats_push);
    java_register_method("CallCountGDNodeStats", "log", (void*) CallCountGDNodeStats_log);
    java_register_method("CallCountGDNodeStats", "log(StringMaker|)", (void*) CallCountGDNodeStats_log);
    java_register_method("CallCountGDNodeStats", "log@2", (void*) CallCountGDNodeStats_log);
}

static void CallCountGDNodeStats_initFields(CallCountGDNodeStats* this) {
    this->logUtil = LogUtil_getInstance();
    this->TOTAL_CALLS = "total calls: ";
    this->SIZE = 16;
    this->totalCalls = ((int64_t**) java_array_new2(sizeof(int64_t), this->SIZE, 15000));
}

void CallCountGDNodeStats_init(CallCountGDNodeStats* this) {
    CallCountGDNodeStats_register();
    CallCountGDNodeStats_staticInit();
    CallCountGDNodeStats_initFields(this);
}

CallCountGDNodeStats* CallCountGDNodeStats_new(void) {
    CallCountGDNodeStats* this = java_object_alloc(sizeof(CallCountGDNodeStats), "CallCountGDNodeStats");
    CallCountGDNodeStats_init(this);
    return this;
}


void CallCountGDNodeStats_reset(CallCountGDNodeStats* this) {
        for (int32_t index2 = 0; index2 < this->SIZE; index2++) {
            for (int32_t index = 0; index < 15000; index++) {
                this->totalCalls[index2][index] = 0;
            }
        }
}


void CallCountGDNodeStats_push(CallCountGDNodeStats* this, int32_t index, int32_t name) {
        this->totalCalls[index][name]++;
}


void CallCountGDNodeStats_log(CallCountGDNodeStats* this, StringMaker* stringBuilder) {
        CommonStrings* commonStrings = CommonStrings_getInstance();
        CommonSeps* commonSeps = CommonSeps_getInstance();
        ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_delete)) java_virtual_method(c23_receiver, "delete", "delete(int|int|)", (void*) &StringMaker_delete))(c23_receiver, 0, ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); })); });
        ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, this->TOTAL_CALLS); });
        for (int32_t index = 0; index < this->SIZE; index++) {
            for (int32_t index2 = 0; index2 < 15000; index2++) {
                if (this->totalCalls[index][index2] > 20) {
                    ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, index); });
                    ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->COLON); });
                    ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, index2); });
                    ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->COLON); });
                    ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendlong)) java_virtual_method(c23_receiver, "appendlong", "appendlong(long|)", (void*) &StringMaker_appendlong))(c23_receiver, ((int64_t) this->totalCalls[index][index2])); });
                }
            }
        }
        ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->NEW_LINE); });
        if (({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); }) > ((int32_t) strlen(this->TOTAL_CALLS)) + 1) {
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_string_of(stringBuilder), this, commonStrings->PROCESS); });
        }
}

