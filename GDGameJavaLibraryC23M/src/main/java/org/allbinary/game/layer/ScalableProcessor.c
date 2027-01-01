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
JAVA_REFS_OF(ScalableProcessor, &ScalableBaseProcessor_refs, -1);




static void ScalableProcessor_staticInitBody(void) {
    ScalableBaseProcessor_staticInit();
    J_S(J_SET(ScalableProcessor_instance, J_X(ScalableProcessor_new())));
}

void ScalableProcessor_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.ScalableProcessor", ScalableProcessor_staticInitBody);
}

void ScalableProcessor_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("ScalableProcessor", "ScalableBaseProcessor");
    java_register_class_name("ScalableProcessor", "org.allbinary.game.layer.ScalableProcessor");
    java_register_method("ScalableProcessor", "<new>", (void*) ScalableProcessor_new);
    java_register_method("ScalableProcessor", "process", (void*) ScalableProcessor_process);
    java_register_method("ScalableProcessor", "process(GDGameLayer|IndexedAnimation|)", (void*) ScalableProcessor_process);
    java_register_method("ScalableProcessor", "process@3", (void*) ScalableProcessor_process);
    registered = true;
}

void ScalableProcessor_init(ScalableProcessor* this) {
    ScalableProcessor_register();
    ScalableProcessor_staticInit();
    ScalableBaseProcessor_init(&this->base);
}

ScalableProcessor* ScalableProcessor_new(void) {
    ScalableProcessor* this = JAVA_NEW(ScalableProcessor);
    ScalableProcessor_init(this);
    return this;
}


ScalableProcessor* ScalableProcessor_getInstance(void) {
    ScalableProcessor_staticInit();
        return J_X(J_LS(ScalableProcessor_staticInit(), ScalableProcessor_instance));
}


void ScalableProcessor_process(ScalableProcessor* this, GDGameLayer* gameLayer, IndexedAnimation* initIndexedAnimationInterface) {
        J_VAR(GDObject*, gdObject, J_F(gameLayer->gdObject));
        J_S(({ void* c23_receiver = (void*) (initIndexedAnimationInterface); ((typeof(&Animation_setScale)) java_virtual_method(c23_receiver, "setScale", "setScale(float|float|)", (void*) &Animation_setScale))(c23_receiver, J_F(gdObject->scaleX), J_F(gdObject->scaleY)); }));
}

