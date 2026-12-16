// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDSingleAnimationBehavior.h"
#include "org/allbinary/animation/IndexedAnimation.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/string/CommonStrings.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif


static GDSingleAnimationBehavior* GDSingleAnimationBehavior_instance;



void GDSingleAnimationBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDSingleAnimationBehavior_instance = GDSingleAnimationBehavior_new();
}

void GDSingleAnimationBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDSingleAnimationBehavior", "GDAnimationBehaviorBase");
    java_register_method("GDSingleAnimationBehavior", "<new>", (void*) GDSingleAnimationBehavior_new);
    java_register_method("GDSingleAnimationBehavior", "animate", (void*) GDSingleAnimationBehavior_animate);
    java_register_method("GDSingleAnimationBehavior", "animate(GDObject|IndexedAnimation[]|long|)", (void*) GDSingleAnimationBehavior_animate);
    java_register_method("GDSingleAnimationBehavior", "animate@4", (void*) GDSingleAnimationBehavior_animate);
}

static void GDSingleAnimationBehavior_initFields(GDSingleAnimationBehavior* this) {
    this->elapsedTime = 0LL;
}

void GDSingleAnimationBehavior_init(GDSingleAnimationBehavior* this) {
    GDSingleAnimationBehavior_register();
    GDSingleAnimationBehavior_staticInit();
    GDAnimationBehaviorBase_init(&this->base);
    GDSingleAnimationBehavior_initFields(this);
}

GDSingleAnimationBehavior* GDSingleAnimationBehavior_new(void) {
    GDSingleAnimationBehavior* this = java_object_alloc(sizeof(GDSingleAnimationBehavior), "GDSingleAnimationBehavior");
    GDSingleAnimationBehavior_init(this);
    return this;
}


GDSingleAnimationBehavior* GDSingleAnimationBehavior_getInstance(void) {
    GDSingleAnimationBehavior_staticInit();
        return (GDSingleAnimationBehavior_staticInit(), GDSingleAnimationBehavior_instance);
}


void GDSingleAnimationBehavior_animate(GDSingleAnimationBehavior* this, GDObject* gdObject, IndexedAnimation** initIndexedAnimationInterfaceArray, int64_t timeDelta) {
        JAVA_TRY_NAMED(c23_frame_N67674) {
            this->elapsedTime += timeDelta;
            if (this->elapsedTime > 200LL) {
                this->elapsedTime = this->elapsedTime - 200LL;
                ({ void* c23_receiver = (void*) (initIndexedAnimationInterfaceArray[gdObject->animation]); ((typeof(&Animation_nextFrame)) java_virtual_method(c23_receiver, "nextFrame", "nextFrame()", (void*) &Animation_nextFrame))(c23_receiver); });
            }
        } JAVA_CATCH(Exception, e) {
            CommonStrings* commonStrings = CommonStrings_getInstance();
            ({ void* c23_receiver = (void*) (this->base.logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, commonStrings->EXCEPTION, this, "animate", e); });
        } JAVA_END_TRY;
}

