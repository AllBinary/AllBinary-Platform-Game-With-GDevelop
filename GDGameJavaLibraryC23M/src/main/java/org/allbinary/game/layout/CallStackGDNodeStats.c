// Generated Code Do Not Modify
#include "org/allbinary/game/layout/CallStackGDNodeStats.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/string/CommonSeps.h"






void CallStackGDNodeStats_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void CallStackGDNodeStats_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("CallStackGDNodeStats", nullptr);
    java_register_method("CallStackGDNodeStats", "<new>", (void*) CallStackGDNodeStats_new);
    java_register_method("CallStackGDNodeStats", "reset", (void*) CallStackGDNodeStats_reset);
    java_register_method("CallStackGDNodeStats", "reset()", (void*) CallStackGDNodeStats_reset);
    java_register_method("CallStackGDNodeStats", "reset@1", (void*) CallStackGDNodeStats_reset);
    java_register_method("CallStackGDNodeStats", "push", (void*) CallStackGDNodeStats_push);
    java_register_method("CallStackGDNodeStats", "push(int|int|)", (void*) CallStackGDNodeStats_push);
    java_register_method("CallStackGDNodeStats", "push@3", (void*) CallStackGDNodeStats_push);
    java_register_method("CallStackGDNodeStats", "log", (void*) CallStackGDNodeStats_log);
    java_register_method("CallStackGDNodeStats", "log(StringMaker|Any|)", (void*) CallStackGDNodeStats_log);
    java_register_method("CallStackGDNodeStats", "log@3", (void*) CallStackGDNodeStats_log);
}

static void CallStackGDNodeStats_initFields(CallStackGDNodeStats* this) {
    this->logUtil = LogUtil_getInstance();
    this->SIZE = 16;
    this->callStack = ((int32_t**) java_array_new2(sizeof(int32_t), this->SIZE, 6000));
    this->total = 0;
}

void CallStackGDNodeStats_init(CallStackGDNodeStats* this) {
    CallStackGDNodeStats_register();
    CallStackGDNodeStats_staticInit();
    CallStackGDNodeStats_initFields(this);
}

CallStackGDNodeStats* CallStackGDNodeStats_new(void) {
    CallStackGDNodeStats* this = java_object_alloc(sizeof(CallStackGDNodeStats), "CallStackGDNodeStats");
    CallStackGDNodeStats_init(this);
    return this;
}


void CallStackGDNodeStats_reset(CallStackGDNodeStats* this) {
        for (int32_t index2 = 0; index2 < this->SIZE; index2++) {
            for (int32_t index = 0; index < this->total; index++) {
                this->callStack[index2][index] = 0;
            }
        }
        this->total = 0;
}


void CallStackGDNodeStats_push(CallStackGDNodeStats* this, int32_t index, int32_t name) {
        this->callStack[index][this->total++] = name;
}


void CallStackGDNodeStats_log(CallStackGDNodeStats* this, StringMaker* stringBuilder, void* anyType) {
        CommonStrings* commonStrings = CommonStrings_getInstance();
        CommonSeps* commonSeps = CommonSeps_getInstance();
        ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_delete)) java_virtual_method(c23_receiver, "delete", "delete(int|int|)", (void*) &StringMaker_delete))(c23_receiver, 0, ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); })); });
        for (int32_t index2 = 0; index2 < this->total; index2++) {
            for (int32_t index = 0; index < this->SIZE; index++) {
                if (this->callStack[index][index2] != 0) {
                    ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, index2); });
                    ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->COLON); });
                    ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, index); });
                    ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->COLON); });
                    ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, ((int32_t) this->callStack[index][index2])); });
                    ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SEMICOLON); });
                    if (({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); }) > 256) {
                        ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_string_of(stringBuilder), anyType, commonStrings->PROCESS); });
                        ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_delete)) java_virtual_method(c23_receiver, "delete", "delete(int|int|)", (void*) &StringMaker_delete))(c23_receiver, 0, ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); })); });
                    }
                }
            }
        }
        if (({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); }) > 0) {
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_string_of(stringBuilder), anyType, commonStrings->PROCESS); });
        }
}

