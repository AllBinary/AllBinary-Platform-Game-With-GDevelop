// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDIndividualAnimationBehavior.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/animation/IndexedAnimationBehavior.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/string/CommonStrings.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif


static GDIndividualAnimationBehavior* GDIndividualAnimationBehavior_instance;



void GDIndividualAnimationBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDIndividualAnimationBehavior_instance = GDIndividualAnimationBehavior_new();
}

void GDIndividualAnimationBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDIndividualAnimationBehavior", "GDAnimationBehaviorBase");
    java_register_method("GDIndividualAnimationBehavior", "<new>", (void*) GDIndividualAnimationBehavior_new);
    java_register_method("GDIndividualAnimationBehavior", "animate", (void*) GDIndividualAnimationBehavior_animate);
    java_register_method("GDIndividualAnimationBehavior", "animate(GDObject|IndexedAnimation[]|long|)", (void*) GDIndividualAnimationBehavior_animate);
    java_register_method("GDIndividualAnimationBehavior", "animate@4", (void*) GDIndividualAnimationBehavior_animate);
}

void GDIndividualAnimationBehavior_init(GDIndividualAnimationBehavior* this) {
    GDIndividualAnimationBehavior_register();
    GDIndividualAnimationBehavior_staticInit();
    GDAnimationBehaviorBase_init(&this->base);
}

GDIndividualAnimationBehavior* GDIndividualAnimationBehavior_new(void) {
    GDIndividualAnimationBehavior* this = java_object_alloc(sizeof(GDIndividualAnimationBehavior), "GDIndividualAnimationBehavior");
    GDIndividualAnimationBehavior_init(this);
    return this;
}


GDIndividualAnimationBehavior* GDIndividualAnimationBehavior_getInstance(void) {
    GDIndividualAnimationBehavior_staticInit();
        return (GDIndividualAnimationBehavior_staticInit(), GDIndividualAnimationBehavior_instance);
}


void GDIndividualAnimationBehavior_animate(GDIndividualAnimationBehavior* this, GDObject* gdObject, IndexedAnimation** initIndexedAnimationInterfaceArray, int64_t timeDelta) {
        JAVA_TRY_NAMED(c23_frame_N68468) {
            IndexedAnimation* indexedAnimation = initIndexedAnimationInterfaceArray[gdObject->animation];
            IndexedAnimationBehavior* indexedAnimationBehavior = ((IndexedAnimationBehavior*) ({ void* c23_receiver = (void*) (indexedAnimation); ((typeof(&IndexedAnimation_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &IndexedAnimation_getAnimationBehavior))(c23_receiver); }));
            if (indexedAnimationBehavior->loopTotal < 0 || !({ void* c23_receiver = (void*) (indexedAnimation); ((typeof(&IndexedAnimation_isLastFrame)) java_virtual_method(c23_receiver, "isLastFrame", "isLastFrame()", (void*) &IndexedAnimation_isLastFrame))(c23_receiver); })) {
                indexedAnimationBehavior->elapsedTime += timeDelta;
                if (indexedAnimationBehavior->elapsedTime > (indexedAnimationBehavior->frameDelayTime / ((gdObject->timeScale) < 0 ? -(gdObject->timeScale) : (gdObject->timeScale)))) {
                    indexedAnimationBehavior->elapsedTime = 0LL;
                    if (gdObject->timeScale > 0.0f) {
                        ({ void* c23_receiver = (void*) (indexedAnimation); ((typeof(&Animation_nextFrame)) java_virtual_method(c23_receiver, "nextFrame", "nextFrame()", (void*) &Animation_nextFrame))(c23_receiver); });
                    } else {
                        ({ void* c23_receiver = (void*) (indexedAnimation); ((typeof(&IndexedAnimation_previousFrame)) java_virtual_method(c23_receiver, "previousFrame", "previousFrame()", (void*) &IndexedAnimation_previousFrame))(c23_receiver); });
                    }
                }
            }
        } JAVA_CATCH(Exception, e) {
            CommonStrings* commonStrings = CommonStrings_getInstance();
            ({ void* c23_receiver = (void*) (this->base.logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, commonStrings->EXCEPTION, this, "animate", e); });
        } JAVA_END_TRY;
}

