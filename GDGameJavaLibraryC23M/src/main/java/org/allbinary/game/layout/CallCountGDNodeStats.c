// Generated Code Do Not Modify
#include "org/allbinary/game/layout/CallCountGDNodeStats.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/string/CommonSeps.h"


JAVA_REFS_OF(CallCountGDNodeStats, nullptr, JAVA_FIELD_OFFSET(CallCountGDNodeStats, logUtil), JAVA_FIELD_OFFSET(CallCountGDNodeStats, TOTAL_CALLS), JAVA_FIELD_OFFSET(CallCountGDNodeStats, SIZE), JAVA_FIELD_OFFSET(CallCountGDNodeStats, totalCalls), -1);





static void CallCountGDNodeStats_staticInitBody(void) {
}

void CallCountGDNodeStats_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.CallCountGDNodeStats", CallCountGDNodeStats_staticInitBody);
}

void CallCountGDNodeStats_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("CallCountGDNodeStats", nullptr);
    java_register_class_name("CallCountGDNodeStats", "org.allbinary.game.layout.CallCountGDNodeStats");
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
    registered = true;
}

static void CallCountGDNodeStats_initFields(CallCountGDNodeStats* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->TOTAL_CALLS, "total calls: "));
    J_S(J_SET(this->SIZE, 16));
    J_S(J_SET(this->totalCalls, J_X(JAVA_ARRAY_NEW2(int64_t, 16, 15000))));
}

void CallCountGDNodeStats_init(CallCountGDNodeStats* this) {
    CallCountGDNodeStats_register();
    CallCountGDNodeStats_staticInit();
    CallCountGDNodeStats_initFields(this);
}

CallCountGDNodeStats* CallCountGDNodeStats_new(void) {
    CallCountGDNodeStats* this = JAVA_NEW(CallCountGDNodeStats);
    CallCountGDNodeStats_init(this);
    return this;
}


void CallCountGDNodeStats_reset(CallCountGDNodeStats* this) {
        for (int32_t index2 = 0; index2 < 16; index2++) {
            for (int32_t index = 0; index < 15000; index++) {
                J_S(J_SET((*JAVA_AT(J_L((*JAVA_AT(J_F(this->totalCalls), index2))), index)), 0));
            }
        }
}


void CallCountGDNodeStats_push(CallCountGDNodeStats* this, int32_t index, int32_t name) {
        J_S((*JAVA_AT(J_L((*JAVA_AT(J_F(this->totalCalls), index))), name))++);
}


void CallCountGDNodeStats_log(CallCountGDNodeStats* this, StringMaker* stringBuilder) {
        J_VAR(CommonStrings*, commonStrings, J_X(CommonStrings_getInstance()));
        J_VAR(CommonSeps*, commonSeps, J_X(CommonSeps_getInstance()));
        J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_delete)) java_virtual_method(c23_receiver, "delete", "delete(int|int|)", (void*) &StringMaker_delete))(c23_receiver, 0, J_X(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); }))); }));
        J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, "total calls: "); }));
        for (int32_t index = 0; index < 16; index++) {
            for (int32_t index2 = 0; index2 < 15000; index2++) {
                if (J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->totalCalls), index))), index2))) > 20)) {
                    J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, index); }));
                    J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->COLON)); }));
                    J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, index2); }));
                    J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->COLON)); }));
                    J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendlong)) java_virtual_method(c23_receiver, "appendlong", "appendlong(long|)", (void*) &StringMaker_appendlong))(c23_receiver, JAVA_TO_INT64(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->totalCalls), index))), index2))))); }));
                }
            }
        }
        J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->NEW_LINE)); }));
        if (J_X(J_X(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); })) > J_X(J_X(((int32_t) strlen("total calls: "))) + 1))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_X(java_to_string(stringBuilder)), this, J_F(commonStrings->PROCESS)); }));
        }
}

