// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDWindow.h"


static GDWindow* GDWindow_instance;
JAVA_REFS_OF(GDWindow, nullptr, -1);






static void GDWindow_staticInitBody(void) {
    J_S(J_SET(GDWindow_instance, J_X(GDWindow_new())));
}

void GDWindow_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDWindow", GDWindow_staticInitBody);
}

void GDWindow_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDWindow", nullptr);
    java_register_class_name("GDWindow", "org.allbinary.game.layout.GDWindow");
    java_register_method("GDWindow", "<new>", (void*) GDWindow_new);
    java_register_method("GDWindow", "watchClose", (void*) GDWindow_watchClose);
    java_register_method("GDWindow", "watchClose()", (void*) GDWindow_watchClose);
    java_register_method("GDWindow", "watchClose@1", (void*) GDWindow_watchClose);
    java_register_method("GDWindow", "close", (void*) GDWindow_close);
    java_register_method("GDWindow", "close()", (void*) GDWindow_close);
    java_register_method("GDWindow", "close@1", (void*) GDWindow_close);
    registered = true;
}

void GDWindow_init(GDWindow* this) {
    GDWindow_register();
    GDWindow_staticInit();
}

GDWindow* GDWindow_new(void) {
    GDWindow* this = JAVA_NEW(GDWindow);
    GDWindow_init(this);
    return this;
}


GDWindow* GDWindow_getInstance(void) {
    GDWindow_staticInit();
        return J_X(J_LS(GDWindow_staticInit(), GDWindow_instance));
}


void GDWindow_install(GDWindow* window) {
    GDWindow_staticInit();
        J_S(J_SET(GDWindow_instance, window));
}


void GDWindow_watchClose(GDWindow* this) {
}


void GDWindow_close(GDWindow* this) {
}

