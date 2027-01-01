// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDGameLayerStrings.h"


static GDGameLayerStrings* GDGameLayerStrings_instance;
JAVA_REFS_OF(GDGameLayerStrings, nullptr, JAVA_FIELD_OFFSET(GDGameLayerStrings, ADD_FORCE_AL), JAVA_FIELD_OFFSET(GDGameLayerStrings, LENGTH), JAVA_FIELD_OFFSET(GDGameLayerStrings, MULTIPLE_TIMES), -1);



static void GDGameLayerStrings_staticInitBody(void) {
    J_S(J_SET(GDGameLayerStrings_instance, J_X(GDGameLayerStrings_new())));
}

void GDGameLayerStrings_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDGameLayerStrings", GDGameLayerStrings_staticInitBody);
}

void GDGameLayerStrings_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameLayerStrings", nullptr);
    java_register_class_name("GDGameLayerStrings", "org.allbinary.game.layer.GDGameLayerStrings");
    java_register_method("GDGameLayerStrings", "<new>", (void*) GDGameLayerStrings_new);
    registered = true;
}

static void GDGameLayerStrings_initFields(GDGameLayerStrings* this) {
    J_S(J_SET(this->ADD_FORCE_AL, "AddForceUsingPolarCoordinates"));
    J_S(J_SET(this->LENGTH, "length: "));
    J_S(J_SET(this->MULTIPLE_TIMES, "Attempting to add to cache more than 1 time: "));
}

void GDGameLayerStrings_init(GDGameLayerStrings* this) {
    GDGameLayerStrings_register();
    GDGameLayerStrings_staticInit();
    GDGameLayerStrings_initFields(this);
}

GDGameLayerStrings* GDGameLayerStrings_new(void) {
    GDGameLayerStrings* this = JAVA_NEW(GDGameLayerStrings);
    GDGameLayerStrings_init(this);
    return this;
}


GDGameLayerStrings* GDGameLayerStrings_getInstance(void) {
    GDGameLayerStrings_staticInit();
        return J_X(J_LS(GDGameLayerStrings_staticInit(), GDGameLayerStrings_instance));
}

