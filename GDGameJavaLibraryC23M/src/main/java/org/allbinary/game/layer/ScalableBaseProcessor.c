// Generated Code Do Not Modify
#include "org/allbinary/game/layer/ScalableBaseProcessor.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


static ScalableBaseProcessor* ScalableBaseProcessor_instance;
JAVA_REFS_OF(ScalableBaseProcessor, nullptr, -1);




static void ScalableBaseProcessor_staticInitBody(void) {
    J_S(J_SET(ScalableBaseProcessor_instance, J_X(ScalableBaseProcessor_new())));
}

void ScalableBaseProcessor_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.ScalableBaseProcessor", ScalableBaseProcessor_staticInitBody);
}

void ScalableBaseProcessor_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("ScalableBaseProcessor", nullptr);
    java_register_class_name("ScalableBaseProcessor", "org.allbinary.game.layer.ScalableBaseProcessor");
    java_register_method("ScalableBaseProcessor", "<new>", (void*) ScalableBaseProcessor_new);
    java_register_method("ScalableBaseProcessor", "process", (void*) ScalableBaseProcessor_process);
    java_register_method("ScalableBaseProcessor", "process(GDGameLayer|IndexedAnimation|)", (void*) ScalableBaseProcessor_process);
    java_register_method("ScalableBaseProcessor", "process@3", (void*) ScalableBaseProcessor_process);
    registered = true;
}

void ScalableBaseProcessor_init(ScalableBaseProcessor* this) {
    ScalableBaseProcessor_register();
    ScalableBaseProcessor_staticInit();
}

ScalableBaseProcessor* ScalableBaseProcessor_new(void) {
    ScalableBaseProcessor* this = JAVA_NEW(ScalableBaseProcessor);
    ScalableBaseProcessor_init(this);
    return this;
}


ScalableBaseProcessor* ScalableBaseProcessor_getInstance(void) {
    ScalableBaseProcessor_staticInit();
        return J_X(J_LS(ScalableBaseProcessor_staticInit(), ScalableBaseProcessor_instance));
}


void ScalableBaseProcessor_process(ScalableBaseProcessor* this, GDGameLayer* gameLayer, IndexedAnimation* initIndexedAnimationInterface) {
}

