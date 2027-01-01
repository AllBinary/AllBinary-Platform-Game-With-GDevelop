// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDNodeStatsFactory.h"
#include "org/allbinary/logic/string/StringMaker.h"
#if __has_include("org/allbinary/game/layout/BaseGDNodeStats.h")
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/CallCountGDNodeStats.h")
#include "org/allbinary/game/layout/CallCountGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/CallStackGDNodeStats.h")
#include "org/allbinary/game/layout/CallStackGDNodeStats.h"
#endif


static BaseGDNodeStats* GDNodeStatsFactory_instance;
JAVA_REFS_OF(GDNodeStatsFactory, &BaseGDNodeStats_refs, JAVA_FIELD_OFFSET(GDNodeStatsFactory, callCountGDNodeStats), JAVA_FIELD_OFFSET(GDNodeStatsFactory, callStackGDNodeStats), -1);






static void GDNodeStatsFactory_staticInitBody(void) {
    BaseGDNodeStats_staticInit();
    J_S(J_SET(GDNodeStatsFactory_instance, J_X(BaseGDNodeStats_new())));
}

void GDNodeStatsFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDNodeStatsFactory", GDNodeStatsFactory_staticInitBody);
}

void GDNodeStatsFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDNodeStatsFactory", "BaseGDNodeStats");
    java_register_class_name("GDNodeStatsFactory", "org.allbinary.game.layout.GDNodeStatsFactory");
    java_register_method("GDNodeStatsFactory", "<new>", (void*) GDNodeStatsFactory_new);
    java_register_method("GDNodeStatsFactory", "reset", (void*) GDNodeStatsFactory_reset);
    java_register_method("GDNodeStatsFactory", "reset()", (void*) GDNodeStatsFactory_reset);
    java_register_method("GDNodeStatsFactory", "reset@1", (void*) GDNodeStatsFactory_reset);
    java_register_method("GDNodeStatsFactory", "push", (void*) GDNodeStatsFactory_push);
    java_register_method("GDNodeStatsFactory", "push(int|int|)", (void*) GDNodeStatsFactory_push);
    java_register_method("GDNodeStatsFactory", "push@3", (void*) GDNodeStatsFactory_push);
    java_register_method("GDNodeStatsFactory", "log", (void*) GDNodeStatsFactory_log);
    java_register_method("GDNodeStatsFactory", "log(StringMaker|Any|)", (void*) GDNodeStatsFactory_log);
    java_register_method("GDNodeStatsFactory", "log@3", (void*) GDNodeStatsFactory_log);
    registered = true;
}

static void GDNodeStatsFactory_initFields(GDNodeStatsFactory* this) {
    J_S(J_SET(this->callCountGDNodeStats, J_X(CallCountGDNodeStats_new())));
    J_S(J_SET(this->callStackGDNodeStats, J_X(CallStackGDNodeStats_new())));
}

void GDNodeStatsFactory_init(GDNodeStatsFactory* this) {
    GDNodeStatsFactory_register();
    GDNodeStatsFactory_staticInit();
    BaseGDNodeStats_init(&this->base);
    GDNodeStatsFactory_initFields(this);
}

GDNodeStatsFactory* GDNodeStatsFactory_new(void) {
    GDNodeStatsFactory* this = JAVA_NEW(GDNodeStatsFactory);
    GDNodeStatsFactory_init(this);
    return this;
}


BaseGDNodeStats* GDNodeStatsFactory_getInstance(void) {
    GDNodeStatsFactory_staticInit();
        return J_X(J_LS(GDNodeStatsFactory_staticInit(), GDNodeStatsFactory_instance));
}


void GDNodeStatsFactory_reset(GDNodeStatsFactory* this) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->callCountGDNodeStats)); ((typeof(&CallCountGDNodeStats_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &CallCountGDNodeStats_reset))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->callStackGDNodeStats)); ((typeof(&CallStackGDNodeStats_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &CallStackGDNodeStats_reset))(c23_receiver); }));
}


void GDNodeStatsFactory_push(GDNodeStatsFactory* this, int32_t index, int32_t name) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->callCountGDNodeStats)); ((typeof(&CallCountGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &CallCountGDNodeStats_push))(c23_receiver, index, name); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->callStackGDNodeStats)); ((typeof(&CallStackGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &CallStackGDNodeStats_push))(c23_receiver, index, name); }));
}


void GDNodeStatsFactory_log(GDNodeStatsFactory* this, StringMaker* stringBuilder, void* anyType) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->callCountGDNodeStats)); ((typeof(&CallCountGDNodeStats_log)) java_virtual_method(c23_receiver, "log", "log(StringMaker|)", (void*) &CallCountGDNodeStats_log))(c23_receiver, stringBuilder); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->callStackGDNodeStats)); ((typeof(&CallStackGDNodeStats_log)) java_virtual_method(c23_receiver, "log", "log(StringMaker|Any|)", (void*) &CallStackGDNodeStats_log))(c23_receiver, stringBuilder, anyType); }));
}

