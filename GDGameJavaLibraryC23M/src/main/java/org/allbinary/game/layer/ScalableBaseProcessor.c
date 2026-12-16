// Generated Code Do Not Modify
#include "org/allbinary/game/layer/ScalableBaseProcessor.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


static ScalableBaseProcessor* ScalableBaseProcessor_instance;



void ScalableBaseProcessor_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    ScalableBaseProcessor_instance = ScalableBaseProcessor_new();
}

void ScalableBaseProcessor_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("ScalableBaseProcessor", nullptr);
    java_register_method("ScalableBaseProcessor", "<new>", (void*) ScalableBaseProcessor_new);
    java_register_method("ScalableBaseProcessor", "process", (void*) ScalableBaseProcessor_process);
    java_register_method("ScalableBaseProcessor", "process(GDGameLayer|IndexedAnimation|)", (void*) ScalableBaseProcessor_process);
    java_register_method("ScalableBaseProcessor", "process@3", (void*) ScalableBaseProcessor_process);
}

void ScalableBaseProcessor_init(ScalableBaseProcessor* this) {
    ScalableBaseProcessor_register();
    ScalableBaseProcessor_staticInit();
}

ScalableBaseProcessor* ScalableBaseProcessor_new(void) {
    ScalableBaseProcessor* this = java_object_alloc(sizeof(ScalableBaseProcessor), "ScalableBaseProcessor");
    ScalableBaseProcessor_init(this);
    return this;
}


ScalableBaseProcessor* ScalableBaseProcessor_getInstance(void) {
    ScalableBaseProcessor_staticInit();
        return (ScalableBaseProcessor_staticInit(), ScalableBaseProcessor_instance);
}


void ScalableBaseProcessor_process(ScalableBaseProcessor* this, GDGameLayer* gameLayer, IndexedAnimation* initIndexedAnimationInterface) {
}

