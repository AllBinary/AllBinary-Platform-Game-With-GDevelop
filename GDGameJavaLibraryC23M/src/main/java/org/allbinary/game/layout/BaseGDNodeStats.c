// Generated Code Do Not Modify
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#include "org/allbinary/logic/string/StringMaker.h"






void BaseGDNodeStats_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void BaseGDNodeStats_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("BaseGDNodeStats", nullptr);
    java_register_method("BaseGDNodeStats", "<new>", (void*) BaseGDNodeStats_new);
    java_register_method("BaseGDNodeStats", "reset", (void*) BaseGDNodeStats_reset);
    java_register_method("BaseGDNodeStats", "reset()", (void*) BaseGDNodeStats_reset);
    java_register_method("BaseGDNodeStats", "reset@1", (void*) BaseGDNodeStats_reset);
    java_register_method("BaseGDNodeStats", "push", (void*) BaseGDNodeStats_push);
    java_register_method("BaseGDNodeStats", "push(int|int|)", (void*) BaseGDNodeStats_push);
    java_register_method("BaseGDNodeStats", "push@3", (void*) BaseGDNodeStats_push);
    java_register_method("BaseGDNodeStats", "log", (void*) BaseGDNodeStats_log);
    java_register_method("BaseGDNodeStats", "log(StringMaker|Any|)", (void*) BaseGDNodeStats_log);
    java_register_method("BaseGDNodeStats", "log@3", (void*) BaseGDNodeStats_log);
}

void BaseGDNodeStats_init(BaseGDNodeStats* this) {
    BaseGDNodeStats_register();
    BaseGDNodeStats_staticInit();
}

BaseGDNodeStats* BaseGDNodeStats_new(void) {
    BaseGDNodeStats* this = java_object_alloc(sizeof(BaseGDNodeStats), "BaseGDNodeStats");
    BaseGDNodeStats_init(this);
    return this;
}


void BaseGDNodeStats_reset(BaseGDNodeStats* this) {
}


void BaseGDNodeStats_push(BaseGDNodeStats* this, int32_t index, int32_t name) {
}


void BaseGDNodeStats_log(BaseGDNodeStats* this, StringMaker* stringBuilder, void* anyType) {
}

