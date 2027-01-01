// Generated Code Do Not Modify
#include "org/allbinary/game/input/GDRGameInputProcessor.h"
#include "org/allbinary/game/input/event/GameKeyEvent.h"
#include "org/allbinary/layer/AllBinaryLayerManager.h"
#if __has_include("org/allbinary/game/input/GameInputProcessor.h")
#include "org/allbinary/game/input/GameInputProcessor.h"
#endif


JAVA_REFS_OF(GDRGameInputProcessor, &GameInputProcessor_refs, JAVA_FIELD_OFFSET(GDRGameInputProcessor, releasedGameInputProcessor), -1);



static void GDRGameInputProcessor_staticInitBody(void) {
    GameInputProcessor_staticInit();
}

void GDRGameInputProcessor_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.input.GDRGameInputProcessor", GDRGameInputProcessor_staticInitBody);
}

void GDRGameInputProcessor_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRGameInputProcessor", "GameInputProcessor");
    java_register_class_name("GDRGameInputProcessor", "org.allbinary.game.input.GDRGameInputProcessor");
    java_register_method("GDRGameInputProcessor", "<new>", (void*) GDRGameInputProcessor_new);
    java_register_method("GDRGameInputProcessor", "processReleasedEvent", (void*) GDRGameInputProcessor_processReleasedEvent);
    java_register_method("GDRGameInputProcessor", "processReleasedEvent(AllBinaryLayerManager|GameKeyEvent|)", (void*) GDRGameInputProcessor_processReleasedEvent);
    java_register_method("GDRGameInputProcessor", "processReleasedEvent@3", (void*) GDRGameInputProcessor_processReleasedEvent);
    registered = true;
}

static void GDRGameInputProcessor_initFields(GDRGameInputProcessor* this) {
    J_S(J_SET(this->releasedGameInputProcessor, J_X(GameInputProcessor_getInstance())));
}

void GDRGameInputProcessor_init(GDRGameInputProcessor* this) {
    GDRGameInputProcessor_register();
    GDRGameInputProcessor_staticInit();
    GameInputProcessor_init(&this->base);
    GDRGameInputProcessor_initFields(this);
}

GDRGameInputProcessor* GDRGameInputProcessor_new(void) {
    GDRGameInputProcessor* this = JAVA_NEW(GDRGameInputProcessor);
    GDRGameInputProcessor_init(this);
    return this;
}


// throws Exception
void GDRGameInputProcessor_processReleasedEvent(GDRGameInputProcessor* this, AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent) {
}

