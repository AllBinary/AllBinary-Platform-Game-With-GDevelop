// Generated Code Do Not Modify
#include "org/allbinary/game/input/GDRGameInputProcessor.h"
#include "org/allbinary/game/input/event/GameKeyEvent.h"
#include "org/allbinary/layer/AllBinaryLayerManager.h"
#if __has_include("org/allbinary/game/input/GameInputProcessor.h")
#include "org/allbinary/game/input/GameInputProcessor.h"
#endif




void GDRGameInputProcessor_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDRGameInputProcessor_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDRGameInputProcessor", "GameInputProcessor");
    java_register_method("GDRGameInputProcessor", "<new>", (void*) GDRGameInputProcessor_new);
    java_register_method("GDRGameInputProcessor", "processReleasedEvent", (void*) GDRGameInputProcessor_processReleasedEvent);
    java_register_method("GDRGameInputProcessor", "processReleasedEvent(AllBinaryLayerManager|GameKeyEvent|)", (void*) GDRGameInputProcessor_processReleasedEvent);
    java_register_method("GDRGameInputProcessor", "processReleasedEvent@3", (void*) GDRGameInputProcessor_processReleasedEvent);
}

static void GDRGameInputProcessor_initFields(GDRGameInputProcessor* this) {
    this->releasedGameInputProcessor = GameInputProcessor_getInstance();
}

void GDRGameInputProcessor_init(GDRGameInputProcessor* this) {
    GDRGameInputProcessor_register();
    GDRGameInputProcessor_staticInit();
    GameInputProcessor_init(&this->base);
    GDRGameInputProcessor_initFields(this);
}

GDRGameInputProcessor* GDRGameInputProcessor_new(void) {
    GDRGameInputProcessor* this = java_object_alloc(sizeof(GDRGameInputProcessor), "GDRGameInputProcessor");
    GDRGameInputProcessor_init(this);
    return this;
}


// throws Exception
void GDRGameInputProcessor_processReleasedEvent(GDRGameInputProcessor* this, AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent) {
}

