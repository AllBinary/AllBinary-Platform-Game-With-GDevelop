// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDGameLayerStrings.h"


static GDGameLayerStrings* GDGameLayerStrings_instance;


void GDGameLayerStrings_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGameLayerStrings_instance = GDGameLayerStrings_new();
}

void GDGameLayerStrings_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameLayerStrings", nullptr);
    java_register_method("GDGameLayerStrings", "<new>", (void*) GDGameLayerStrings_new);
}

static void GDGameLayerStrings_initFields(GDGameLayerStrings* this) {
    this->ADD_FORCE_AL = "AddForceUsingPolarCoordinates";
    this->LENGTH = "length: ";
    this->MULTIPLE_TIMES = "Attempting to add to cache more than 1 time: ";
}

void GDGameLayerStrings_init(GDGameLayerStrings* this) {
    GDGameLayerStrings_register();
    GDGameLayerStrings_staticInit();
    GDGameLayerStrings_initFields(this);
}

GDGameLayerStrings* GDGameLayerStrings_new(void) {
    GDGameLayerStrings* this = java_object_alloc(sizeof(GDGameLayerStrings), "GDGameLayerStrings");
    GDGameLayerStrings_init(this);
    return this;
}


GDGameLayerStrings* GDGameLayerStrings_getInstance(void) {
    GDGameLayerStrings_staticInit();
        return (GDGameLayerStrings_staticInit(), GDGameLayerStrings_instance);
}

