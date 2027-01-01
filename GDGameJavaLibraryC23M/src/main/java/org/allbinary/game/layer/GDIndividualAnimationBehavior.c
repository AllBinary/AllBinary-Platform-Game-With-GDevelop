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
JAVA_REFS_OF(GDIndividualAnimationBehavior, &GDAnimationBehaviorBase_refs, -1);





static void GDIndividualAnimationBehavior_staticInitBody(void) {
    GDAnimationBehaviorBase_staticInit();
    J_S(J_SET(GDIndividualAnimationBehavior_instance, J_X(GDIndividualAnimationBehavior_new())));
}

void GDIndividualAnimationBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDIndividualAnimationBehavior", GDIndividualAnimationBehavior_staticInitBody);
}

void GDIndividualAnimationBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDIndividualAnimationBehavior", "GDAnimationBehaviorBase");
    java_register_class_name("GDIndividualAnimationBehavior", "org.allbinary.game.layer.GDIndividualAnimationBehavior");
    java_register_method("GDIndividualAnimationBehavior", "<new>", (void*) GDIndividualAnimationBehavior_new);
    java_register_method("GDIndividualAnimationBehavior", "animate", (void*) GDIndividualAnimationBehavior_animate);
    java_register_method("GDIndividualAnimationBehavior", "animate(GDObject|IndexedAnimation[]|long|)", (void*) GDIndividualAnimationBehavior_animate);
    java_register_method("GDIndividualAnimationBehavior", "animate@4", (void*) GDIndividualAnimationBehavior_animate);
    registered = true;
}

void GDIndividualAnimationBehavior_init(GDIndividualAnimationBehavior* this) {
    GDIndividualAnimationBehavior_register();
    GDIndividualAnimationBehavior_staticInit();
    GDAnimationBehaviorBase_init(&this->base);
}

GDIndividualAnimationBehavior* GDIndividualAnimationBehavior_new(void) {
    GDIndividualAnimationBehavior* this = JAVA_NEW(GDIndividualAnimationBehavior);
    GDIndividualAnimationBehavior_init(this);
    return this;
}


GDIndividualAnimationBehavior* GDIndividualAnimationBehavior_getInstance(void) {
    GDIndividualAnimationBehavior_staticInit();
        return J_X(J_LS(GDIndividualAnimationBehavior_staticInit(), GDIndividualAnimationBehavior_instance));
}


bool GDIndividualAnimationBehavior_hasAnimationEnded(IndexedAnimation* current) {
    GDIndividualAnimationBehavior_staticInit();
        if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (current); ((typeof(&IndexedAnimation_isLastFrame)) java_virtual_method(c23_receiver, "isLastFrame", "isLastFrame()", (void*) &IndexedAnimation_isLastFrame))(c23_receiver); }))) || J_X(!(J_X(java_instanceof(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&IndexedAnimation_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &IndexedAnimation_getAnimationBehavior))(c23_receiver); })), "IndexedAnimationBehavior")))))) {
            return false;
        }
        J_VAR(IndexedAnimationBehavior*, behavior, J_X(((IndexedAnimationBehavior*) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&IndexedAnimation_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &IndexedAnimation_getAnimationBehavior))(c23_receiver); })))));
        return J_X(J_X(J_X(J_F(behavior->loopTotal) >= 0) && J_X(J_F(behavior->elapsedTime) >= J_F(behavior->frameDelayTime))));
}


void GDIndividualAnimationBehavior_animate(GDIndividualAnimationBehavior* this, GDObject* gdObject, IndexedAnimation** initIndexedAnimationInterfaceArray, int64_t timeDelta) {
        { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
            if (J_X(timeDelta <= 0LL || J_X(J_F(gdObject->timeScale) == 0.0f))) {
                return;
            }
            J_VAR(IndexedAnimation*, indexedAnimation, J_L((*JAVA_AT(initIndexedAnimationInterfaceArray, J_F(gdObject->animation)))));
            int32_t expected = J_X(J_X(({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_animationFrameCount)) java_virtual_method(c23_receiver, "animationFrameCount", "animationFrameCount()", (void*) &GDObject_animationFrameCount))(c23_receiver); })));
            if (J_X(expected > 0 && J_X(expected != J_X(({ void* c23_receiver = (void*) (indexedAnimation); ((typeof(&IndexedAnimation_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &IndexedAnimation_getSize))(c23_receiver); }))))) {
                return;
            }
            J_VAR(IndexedAnimationBehavior*, timing, J_X(((IndexedAnimationBehavior*) J_X(({ void* c23_receiver = (void*) (indexedAnimation); ((typeof(&IndexedAnimation_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &IndexedAnimation_getAnimationBehavior))(c23_receiver); })))));
            bool forward = J_X(J_X(J_F(gdObject->timeScale) > 0.0f));
            bool looping = J_X(J_X(J_F(timing->loopTotal) < 0));
            int64_t delay = J_X(J_F(timing->frameDelayTime));
            int64_t scaledDelta = J_X(J_X(JAVA_ROUND(J_X(timeDelta * J_X(JAVA_ABS(J_X(((double) J_F(gdObject->timeScale)))))))));
            int64_t elapsed = J_X(J_X(J_X(JAVA_MIN(J_F(timing->elapsedTime), J_X(J_X((Long_staticInit(), Long_MAX_VALUE)) - scaledDelta))) + scaledDelta));
            int64_t steps = J_X(J_X((delay > 0LL ? J_X(java_int64_divide(elapsed, delay)) : 1)));
            J_S(J_SET(timing->elapsedTime, J_X((delay > 0LL ? J_X(java_int64_remainder(elapsed, delay)) : 0))));
            int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (indexedAnimation); ((typeof(&IndexedAnimation_getSize)) java_virtual_method(c23_receiver, "getSize", "getSize()", (void*) &IndexedAnimation_getSize))(c23_receiver); })));
            if (looping && size > 0) {
                J_S(steps = (typeof_unqual(steps)) (java_int64_remainder(steps, (size))));
            } else {
                J_S(steps = J_X(JAVA_MIN(steps, J_X(JAVA_MAX(1, size)))));
            }
            while (steps > 0LL) {
                if (J_X(!looping && forward && J_X(({ void* c23_receiver = (void*) (indexedAnimation); ((typeof(&IndexedAnimation_isLastFrame)) java_virtual_method(c23_receiver, "isLastFrame", "isLastFrame()", (void*) &IndexedAnimation_isLastFrame))(c23_receiver); })))) {
                    J_S(J_SET(timing->elapsedTime, delay));
                    break;
                }
                if (forward) {
                    J_S(({ void* c23_receiver = (void*) (indexedAnimation); ((typeof(&Animation_nextFrame)) java_virtual_method(c23_receiver, "nextFrame", "nextFrame()", (void*) &Animation_nextFrame))(c23_receiver); }));
                } else {
                    J_S(({ void* c23_receiver = (void*) (indexedAnimation); ((typeof(&IndexedAnimation_previousFrame)) java_virtual_method(c23_receiver, "previousFrame", "previousFrame()", (void*) &IndexedAnimation_previousFrame))(c23_receiver); }));
                }
                steps--;
            }
        } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(e, jtry1);
            J_VAR(CommonStrings*, commonStrings, J_X(CommonStrings_getInstance()));
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_F(commonStrings->EXCEPTION), this, "animate", e); }));
        } else { java_throw_exception(jtry1.exception); } }
}

