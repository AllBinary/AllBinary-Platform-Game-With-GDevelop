// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDFlagResources.h"
#include "org/allbinary/logic/NullUtil.h"
#if __has_include("org/allbinary/logic/NullUtil.h")
#include "org/allbinary/logic/NullUtil.h"
#endif
#if __has_include("org/allbinary/logic/NullUtil.h")
#include "org/allbinary/logic/NullUtil.h"
#endif


static void* GDFlagResources_instance;
JAVA_REFS_OF(GDFlagResources, &FlagGameResources_refs, -1);




static void GDFlagResources_staticInitBody(void) {
    FlagGameResources_staticInit();
    J_S(J_SET(GDFlagResources_instance, J_L(J_X(NullUtil_getInstance())->NULL_OBJECT)));
}

void GDFlagResources_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDFlagResources", GDFlagResources_staticInitBody);
}

void GDFlagResources_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDFlagResources", "FlagGameResources");
    java_register_class_name("GDFlagResources", "org.allbinary.game.layer.GDFlagResources");
    java_register_method("GDFlagResources", "<new>", (void*) GDFlagResources_new);
    registered = true;
}


FlagGameResources* GDFlagResources_getInstance(void) {
    GDFlagResources_staticInit();
        if (J_X(J_LS(GDFlagResources_staticInit(), GDFlagResources_instance) == J_L(J_X(NullUtil_getInstance())->NULL_OBJECT))) {
            J_S(J_SET(GDFlagResources_instance, J_X(GDFlagResources_new())));
        }
        return J_X(J_X(((GDFlagResources*) J_LS(GDFlagResources_staticInit(), GDFlagResources_instance))));
}


void GDFlagResources_init(GDFlagResources* this) {
    GDFlagResources_register();
    GDFlagResources_staticInit();
    FlagGameResources_init(&this->base);
        J_VAR(const char*, ROOT, "/gd_flag");
        J_VAR(const char*, SMALL, "_64_by_64.png");
        J_VAR(const char*, MEDIUM, SMALL);
        J_VAR(const char*, SIZE_FOUR, SMALL);
        J_VAR(const char*, SIZE_FIVE, SMALL);
        J_VAR(const char*, SIZE_SIX, SMALL);
        J_VAR(const char**, SIZE, J_X(((const char**) JAVA_ARRAY_FROM(const char*, 5, (const char*[]){ SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX }))));
        J_S(BasicGameResources_initMethod((void*) (&this->base), ROOT, SIZE));
        J_S(J_SET(this->base.NAME, "Player Waypoint"));
}

GDFlagResources* GDFlagResources_new(void) {
    GDFlagResources* this = JAVA_NEW(GDFlagResources);
    GDFlagResources_init(this);
    return this;
}

