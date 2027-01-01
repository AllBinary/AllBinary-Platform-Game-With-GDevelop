// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDTextInputFocus.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#if __has_include("org/allbinary/game/canvas/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/canvas/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("java/util/GDAnimationBehaviorBase.h")
#include "java/util/GDAnimationBehaviorBase.h"
#elif __has_include("java/io/GDAnimationBehaviorBase.h")
#include "java/io/GDAnimationBehaviorBase.h"
#elif __has_include("java/lang/reflect/GDAnimationBehaviorBase.h")
#include "java/lang/reflect/GDAnimationBehaviorBase.h"
#elif __has_include("java/net/GDAnimationBehaviorBase.h")
#include "java/net/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTwodBehavior.h")
#include "org/allbinary/game/canvas/GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/canvas/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("java/util/GDAnimationBehaviorBase.h")
#include "java/util/GDAnimationBehaviorBase.h"
#elif __has_include("java/io/GDAnimationBehaviorBase.h")
#include "java/io/GDAnimationBehaviorBase.h"
#elif __has_include("java/lang/reflect/GDAnimationBehaviorBase.h")
#include "java/lang/reflect/GDAnimationBehaviorBase.h"
#elif __has_include("java/net/GDAnimationBehaviorBase.h")
#include "java/net/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTwodBehavior.h")
#include "org/allbinary/game/canvas/GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#endif











static GDTextInputFocus* GDTextInputFocus_service;
JAVA_REFS_OF(GDTextInputFocus, nullptr, -1);











static void GDTextInputFocus_staticInitBody(void) {
    J_S(J_SET(GDTextInputFocus_service, J_X(GDTextInputFocus_new())));
}

void GDTextInputFocus_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDTextInputFocus", GDTextInputFocus_staticInitBody);
}

void GDTextInputFocus_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDTextInputFocus", nullptr);
    java_register_class_name("GDTextInputFocus", "org.allbinary.game.canvas.GDTextInputFocus");
    java_register_method("GDTextInputFocus", "<new>", (void*) GDTextInputFocus_new);
    java_register_method("GDTextInputFocus", "focus", (void*) GDTextInputFocus_focus);
    java_register_method("GDTextInputFocus", "focus(GDGameLayer|)", (void*) GDTextInputFocus_focus);
    java_register_method("GDTextInputFocus", "focus@2", (void*) GDTextInputFocus_focus);
    java_register_method("GDTextInputFocus", "click", (void*) GDTextInputFocus_click);
    java_register_method("GDTextInputFocus", "click(GDGameLayer|boolean|)", (void*) GDTextInputFocus_click);
    java_register_method("GDTextInputFocus", "click@3", (void*) GDTextInputFocus_click);
    java_register_method("GDTextInputFocus", "submissions", (void*) GDTextInputFocus_submissions);
    java_register_method("GDTextInputFocus", "submissions(GDGameLayer|)", (void*) GDTextInputFocus_submissions);
    java_register_method("GDTextInputFocus", "submissions@2", (void*) GDTextInputFocus_submissions);
    java_register_method("GDTextInputFocus", "press", (void*) GDTextInputFocus_press);
    java_register_method("GDTextInputFocus", "press(GDGameLayer|int|)", (void*) GDTextInputFocus_press);
    java_register_method("GDTextInputFocus", "press@3", (void*) GDTextInputFocus_press);
    java_register_method("GDTextInputFocus", "key", (void*) GDTextInputFocus_key);
    java_register_method("GDTextInputFocus", "key(int|char|boolean|boolean|)", (void*) GDTextInputFocus_key);
    java_register_method("GDTextInputFocus", "key@5", (void*) GDTextInputFocus_key);
    java_register_method("GDTextInputFocus", "copy", (void*) GDTextInputFocus_copy);
    java_register_method("GDTextInputFocus", "copy(boolean|)", (void*) GDTextInputFocus_copy);
    java_register_method("GDTextInputFocus", "copy@2", (void*) GDTextInputFocus_copy);
    java_register_method("GDTextInputFocus", "paste", (void*) GDTextInputFocus_paste);
    java_register_method("GDTextInputFocus", "paste(String|)", (void*) GDTextInputFocus_paste);
    java_register_method("GDTextInputFocus", "paste@2", (void*) GDTextInputFocus_paste);
    registered = true;
}

void GDTextInputFocus_init(GDTextInputFocus* this) {
    GDTextInputFocus_register();
    GDTextInputFocus_staticInit();
}

GDTextInputFocus* GDTextInputFocus_new(void) {
    GDTextInputFocus* this = JAVA_NEW(GDTextInputFocus);
    GDTextInputFocus_init(this);
    return this;
}


void GDTextInputFocus_install(GDTextInputFocus* service) {
    GDTextInputFocus_staticInit();
        J_S(J_SET(GDTextInputFocus_service, service));
}


GDTextInputFocus* GDTextInputFocus_getInstance(void) {
    GDTextInputFocus_staticInit();
        return J_X(J_LS(GDTextInputFocus_staticInit(), GDTextInputFocus_service));
}


void GDTextInputFocus_focus(GDTextInputFocus* this, GDGameLayer* layer) {
        J_S(GDAnimationBehaviorBase_setFocus(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_getDimensionalBehavior)) java_virtual_method(c23_receiver, "getDimensionalBehavior", "getDimensionalBehavior()", (void*) &GDGameLayer_getDimensionalBehavior))(c23_receiver); }))); ((typeof(&GDTwodBehavior_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &GDTwodBehavior_getAnimationBehavior))(c23_receiver); })), true));
}


void GDTextInputFocus_click(GDTextInputFocus* this, GDGameLayer* layer, bool inside) {
        J_S(GDAnimationBehaviorBase_setFocus(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_getDimensionalBehavior)) java_virtual_method(c23_receiver, "getDimensionalBehavior", "getDimensionalBehavior()", (void*) &GDGameLayer_getDimensionalBehavior))(c23_receiver); }))); ((typeof(&GDTwodBehavior_getAnimationBehavior)) java_virtual_method(c23_receiver, "getAnimationBehavior", "getAnimationBehavior()", (void*) &GDTwodBehavior_getAnimationBehavior))(c23_receiver); })), inside));
}


int32_t GDTextInputFocus_submissions(GDTextInputFocus* this, GDGameLayer* layer) {
        return 0;
}


void GDTextInputFocus_press(GDTextInputFocus* this, GDGameLayer* layer, int32_t x) {
}


bool GDTextInputFocus_key(GDTextInputFocus* this, int32_t key, uint16_t character, bool isShift, bool isControl) {
        return false;
}


const char* GDTextInputFocus_copy(GDTextInputFocus* this, bool isCut) {
        return "";
}


bool GDTextInputFocus_paste(GDTextInputFocus* this, const char* text) {
        return false;
}

