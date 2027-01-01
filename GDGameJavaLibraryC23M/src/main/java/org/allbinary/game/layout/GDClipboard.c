// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDClipboard.h"


static GDClipboard* GDClipboard_instance;
JAVA_REFS_OF(GDClipboard, nullptr, -1);





static void GDClipboard_staticInitBody(void) {
    J_S(J_SET(GDClipboard_instance, J_X(GDClipboard_new())));
}

void GDClipboard_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDClipboard", GDClipboard_staticInitBody);
}

void GDClipboard_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDClipboard", nullptr);
    java_register_class_name("GDClipboard", "org.allbinary.game.layout.GDClipboard");
    java_register_method("GDClipboard", "<new>", (void*) GDClipboard_new);
    java_register_method("GDClipboard", "watchPaste", (void*) GDClipboard_watchPaste);
    java_register_method("GDClipboard", "watchPaste()", (void*) GDClipboard_watchPaste);
    java_register_method("GDClipboard", "watchPaste@1", (void*) GDClipboard_watchPaste);
    registered = true;
}

void GDClipboard_init(GDClipboard* this) {
    GDClipboard_register();
    GDClipboard_staticInit();
}

GDClipboard* GDClipboard_new(void) {
    GDClipboard* this = JAVA_NEW(GDClipboard);
    GDClipboard_init(this);
    return this;
}


GDClipboard* GDClipboard_getInstance(void) {
    GDClipboard_staticInit();
        return J_X(J_LS(GDClipboard_staticInit(), GDClipboard_instance));
}


void GDClipboard_install(GDClipboard* clipboard) {
    GDClipboard_staticInit();
        J_S(J_SET(GDClipboard_instance, clipboard));
}


void GDClipboard_watchPaste(GDClipboard* this) {
}

