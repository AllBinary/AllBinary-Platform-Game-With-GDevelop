// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#include "org/allbinary/game/input/GameInputProcessor.h"
#include "org/allbinary/game/input/InputFactory.h"
#if __has_include("org/allbinary/game/input/InputFactory.h")
#include "org/allbinary/game/input/InputFactory.h"
#endif
#if __has_include("org/allbinary/game/input/InputFactory.h")
#include "org/allbinary/game/input/InputFactory.h"
#endif



void GDSceneGlobals_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDSceneGlobals_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDSceneGlobals", nullptr);
    java_register_method("GDSceneGlobals", "<new>", (void*) GDSceneGlobals_new);
}

static void GDSceneGlobals_initFields(GDSceneGlobals* this) {
    this->anyKeyProcessorArray = ((GameInputProcessor**) java_array_new(sizeof(GameInputProcessor*), 1));
    this->inputProcessorArray = ((GameInputProcessor**) java_array_new(sizeof(GameInputProcessor*), InputFactory_getInstance()->MAX));
    this->unmappedInputProcessorArray = ((GameInputProcessor**) java_array_new(sizeof(GameInputProcessor*), InputFactory_getInstance()->MAX));
}

void GDSceneGlobals_init(GDSceneGlobals* this) {
    GDSceneGlobals_register();
    GDSceneGlobals_staticInit();
    GDSceneGlobals_initFields(this);
}

GDSceneGlobals* GDSceneGlobals_new(void) {
    GDSceneGlobals* this = java_object_alloc(sizeof(GDSceneGlobals), "GDSceneGlobals");
    GDSceneGlobals_init(this);
    return this;
}

