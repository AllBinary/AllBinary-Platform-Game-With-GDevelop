// Generated Code Do Not Modify
#include "org/allbinary/game/layout/CallStackGDNodeStats.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/string/CommonSeps.h"


JAVA_REFS_OF(CallStackGDNodeStats, nullptr, JAVA_FIELD_OFFSET(CallStackGDNodeStats, logUtil), JAVA_FIELD_OFFSET(CallStackGDNodeStats, SIZE), JAVA_FIELD_OFFSET(CallStackGDNodeStats, callStack), JAVA_FIELD_OFFSET(CallStackGDNodeStats, total), -1);





static void CallStackGDNodeStats_staticInitBody(void) {
}

void CallStackGDNodeStats_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.CallStackGDNodeStats", CallStackGDNodeStats_staticInitBody);
}

void CallStackGDNodeStats_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("CallStackGDNodeStats", nullptr);
    java_register_class_name("CallStackGDNodeStats", "org.allbinary.game.layout.CallStackGDNodeStats");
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
    registered = true;
}

static void CallStackGDNodeStats_initFields(CallStackGDNodeStats* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->SIZE, 16));
    J_S(J_SET(this->callStack, J_X(JAVA_ARRAY_NEW2(int32_t, 16, 6000))));
    J_S(J_SET(this->total, 0));
}

void CallStackGDNodeStats_init(CallStackGDNodeStats* this) {
    CallStackGDNodeStats_register();
    CallStackGDNodeStats_staticInit();
    CallStackGDNodeStats_initFields(this);
}

CallStackGDNodeStats* CallStackGDNodeStats_new(void) {
    CallStackGDNodeStats* this = JAVA_NEW(CallStackGDNodeStats);
    CallStackGDNodeStats_init(this);
    return this;
}


void CallStackGDNodeStats_reset(CallStackGDNodeStats* this) {
        for (int32_t index2 = 0; index2 < 16; index2++) {
            for (int32_t index = 0; J_X(index < J_F(this->total)); index++) {
                J_S(J_SET((*JAVA_AT(J_L((*JAVA_AT(J_F(this->callStack), index2))), index)), 0));
            }
        }
        J_S(J_SET(this->total, 0));
}


void CallStackGDNodeStats_push(CallStackGDNodeStats* this, int32_t index, int32_t name) {
        J_S(({ auto jo1 = J_X(J_L((*JAVA_AT(J_F(this->callStack), index)))); J_SET((*JAVA_AT(jo1, this->total++)), name); }));
}


void CallStackGDNodeStats_log(CallStackGDNodeStats* this, StringMaker* stringBuilder, void* anyType) {
        J_VAR(CommonStrings*, commonStrings, J_X(CommonStrings_getInstance()));
        J_VAR(CommonSeps*, commonSeps, J_X(CommonSeps_getInstance()));
        J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_delete)) java_virtual_method(c23_receiver, "delete", "delete(int|int|)", (void*) &StringMaker_delete))(c23_receiver, 0, J_X(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); }))); }));
        for (int32_t index2 = 0; J_X(index2 < J_F(this->total)); index2++) {
            for (int32_t index = 0; index < 16; index++) {
                if (J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->callStack), index))), index2))) != 0)) {
                    J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, index2); }));
                    J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->COLON)); }));
                    J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, index); }));
                    J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->COLON)); }));
                    J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, JAVA_TO_INT32(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->callStack), index))), index2))))); }));
                    J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SEMICOLON)); }));
                    if (J_X(J_X(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); })) > 256)) {
                        J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_X(java_to_string(stringBuilder)), anyType, J_F(commonStrings->PROCESS)); }));
                        J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_delete)) java_virtual_method(c23_receiver, "delete", "delete(int|int|)", (void*) &StringMaker_delete))(c23_receiver, 0, J_X(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); }))); }));
                    }
                }
            }
        }
        if (J_X(J_X(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); })) > 0)) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_X(java_to_string(stringBuilder)), anyType, J_F(commonStrings->PROCESS)); }));
        }
}

