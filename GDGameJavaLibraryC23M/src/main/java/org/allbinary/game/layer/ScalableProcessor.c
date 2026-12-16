// Generated Code Do Not Modify
#include "org/allbinary/game/layer/ScalableProcessor.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/game/layout/GDObject.h"
#if __has_include("org/allbinary/game/layer/ScalableBaseProcessor.h")
#include "org/allbinary/game/layer/ScalableBaseProcessor.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


static ScalableProcessor* ScalableProcessor_instance;



void ScalableProcessor_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    ScalableProcessor_instance = ScalableProcessor_new();
}

void ScalableProcessor_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("ScalableProcessor", "ScalableBaseProcessor");
    java_register_method("ScalableProcessor", "<new>", (void*) ScalableProcessor_new);
    java_register_method("ScalableProcessor", "process", (void*) ScalableProcessor_process);
    java_register_method("ScalableProcessor", "process(GDGameLayer|IndexedAnimation|)", (void*) ScalableProcessor_process);
    java_register_method("ScalableProcessor", "process@3", (void*) ScalableProcessor_process);
}

void ScalableProcessor_init(ScalableProcessor* this) {
    ScalableProcessor_register();
    ScalableProcessor_staticInit();
    ScalableBaseProcessor_init(&this->base);
}

ScalableProcessor* ScalableProcessor_new(void) {
    ScalableProcessor* this = java_object_alloc(sizeof(ScalableProcessor), "ScalableProcessor");
    ScalableProcessor_init(this);
    return this;
}


ScalableProcessor* ScalableProcessor_getInstance(void) {
    ScalableProcessor_staticInit();
        return (ScalableProcessor_staticInit(), ScalableProcessor_instance);
}


void ScalableProcessor_process(ScalableProcessor* this, GDGameLayer* gameLayer, IndexedAnimation* initIndexedAnimationInterface) {
        GDObject* gdObject = gameLayer->gdObject;
        ({ void* c23_receiver = (void*) (initIndexedAnimationInterface); ((typeof(&Animation_setScale)) java_virtual_method(c23_receiver, "setScale", "setScale(float|float|)", (void*) &Animation_setScale))(c23_receiver, gdObject->scaleX, gdObject->scaleY); });
}

