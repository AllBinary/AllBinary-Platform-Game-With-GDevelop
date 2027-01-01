// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDObjectStrings.h"


static GDObjectStrings* GDObjectStrings_instance;
JAVA_REFS_OF(GDObjectStrings, nullptr, JAVA_FIELD_OFFSET(GDObjectStrings, GDOBJECT), JAVA_FIELD_OFFSET(GDObjectStrings, NAME), JAVA_FIELD_OFFSET(GDObjectStrings, GD_GAME_LAYER_WAS_NULL), JAVA_FIELD_OFFSET(GDObjectStrings, CALLING_GDNODE), -1);



static void GDObjectStrings_staticInitBody(void) {
    J_S(J_SET(GDObjectStrings_instance, J_X(GDObjectStrings_new())));
}

void GDObjectStrings_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDObjectStrings", GDObjectStrings_staticInitBody);
}

void GDObjectStrings_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDObjectStrings", nullptr);
    java_register_class_name("GDObjectStrings", "org.allbinary.game.layout.GDObjectStrings");
    java_register_method("GDObjectStrings", "<new>", (void*) GDObjectStrings_new);
    registered = true;
}

static void GDObjectStrings_initFields(GDObjectStrings* this) {
    J_S(J_SET(this->GDOBJECT, "GDObject"));
    J_S(J_SET(this->NAME, "name"));
    J_S(J_SET(this->GD_GAME_LAYER_WAS_NULL, "GDGameLayer was null"));
    J_S(J_SET(this->CALLING_GDNODE, " calling GDNode: "));
}

void GDObjectStrings_init(GDObjectStrings* this) {
    GDObjectStrings_register();
    GDObjectStrings_staticInit();
    GDObjectStrings_initFields(this);
}

GDObjectStrings* GDObjectStrings_new(void) {
    GDObjectStrings* this = JAVA_NEW(GDObjectStrings);
    GDObjectStrings_init(this);
    return this;
}


GDObjectStrings* GDObjectStrings_getInstance(void) {
    GDObjectStrings_staticInit();
        return J_X(J_LS(GDObjectStrings_staticInit(), GDObjectStrings_instance));
}

