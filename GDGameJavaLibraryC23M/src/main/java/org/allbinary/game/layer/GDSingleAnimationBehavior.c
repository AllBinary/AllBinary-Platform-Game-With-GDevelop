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
JAVA_REFS_OF(GDSingleAnimationBehavior, &GDAnimationBehaviorBase_refs, JAVA_FIELD_OFFSET(GDSingleAnimationBehavior, elapsedTime), -1);




static void GDSingleAnimationBehavior_staticInitBody(void) {
    GDAnimationBehaviorBase_staticInit();
    J_S(J_SET(GDSingleAnimationBehavior_instance, J_X(GDSingleAnimationBehavior_new())));
}

void GDSingleAnimationBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDSingleAnimationBehavior", GDSingleAnimationBehavior_staticInitBody);
}

void GDSingleAnimationBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSingleAnimationBehavior", "GDAnimationBehaviorBase");
    java_register_class_name("GDSingleAnimationBehavior", "org.allbinary.game.layer.GDSingleAnimationBehavior");
    java_register_method("GDSingleAnimationBehavior", "<new>", (void*) GDSingleAnimationBehavior_new);
    java_register_method("GDSingleAnimationBehavior", "animate", (void*) GDSingleAnimationBehavior_animate);
    java_register_method("GDSingleAnimationBehavior", "animate(GDObject|IndexedAnimation[]|long|)", (void*) GDSingleAnimationBehavior_animate);
    java_register_method("GDSingleAnimationBehavior", "animate@4", (void*) GDSingleAnimationBehavior_animate);
    registered = true;
}

static void GDSingleAnimationBehavior_initFields(GDSingleAnimationBehavior* this) {
    J_S(J_SET(this->elapsedTime, 0LL));
}

void GDSingleAnimationBehavior_init(GDSingleAnimationBehavior* this) {
    GDSingleAnimationBehavior_register();
    GDSingleAnimationBehavior_staticInit();
    GDAnimationBehaviorBase_init(&this->base);
    GDSingleAnimationBehavior_initFields(this);
}

GDSingleAnimationBehavior* GDSingleAnimationBehavior_new(void) {
    GDSingleAnimationBehavior* this = JAVA_NEW(GDSingleAnimationBehavior);
    GDSingleAnimationBehavior_init(this);
    return this;
}


GDSingleAnimationBehavior* GDSingleAnimationBehavior_getInstance(void) {
    GDSingleAnimationBehavior_staticInit();
        return J_X(J_LS(GDSingleAnimationBehavior_staticInit(), GDSingleAnimationBehavior_instance));
}


void GDSingleAnimationBehavior_animate(GDSingleAnimationBehavior* this, GDObject* gdObject, IndexedAnimation** initIndexedAnimationInterfaceArray, int64_t timeDelta) {
        { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
            this->elapsedTime += timeDelta;
            if (J_X(J_F(this->elapsedTime) > 200LL)) {
                J_S(J_SET(this->elapsedTime, J_X(J_F(this->elapsedTime) - 200LL)));
                J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(initIndexedAnimationInterfaceArray, J_F(gdObject->animation))))); ((typeof(&Animation_nextFrame)) java_virtual_method(c23_receiver, "nextFrame", "nextFrame()", (void*) &Animation_nextFrame))(c23_receiver); }));
            }
        } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(e, jtry1);
            J_VAR(CommonStrings*, commonStrings, J_X(CommonStrings_getInstance()));
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_F(commonStrings->EXCEPTION), this, "animate", e); }));
        } else { java_throw_exception(jtry1.exception); } }
}

