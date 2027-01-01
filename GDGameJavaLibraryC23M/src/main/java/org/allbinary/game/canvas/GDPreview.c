// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDPreview.h"


static GDPreview* GDPreview_service;
JAVA_REFS_OF(GDPreview, nullptr, -1);







static void GDPreview_staticInitBody(void) {
    J_S(J_SET(GDPreview_service, J_X(GDPreview_new())));
}

void GDPreview_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPreview", GDPreview_staticInitBody);
}

void GDPreview_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPreview", nullptr);
    java_register_class_name("GDPreview", "org.allbinary.game.canvas.GDPreview");
    java_register_method("GDPreview", "<new>", (void*) GDPreview_new);
    java_register_method("GDPreview", "load", (void*) GDPreview_load);
    java_register_method("GDPreview", "load(String|)", (void*) GDPreview_load);
    java_register_method("GDPreview", "load@2", (void*) GDPreview_load);
    java_register_method("GDPreview", "show", (void*) GDPreview_show1);
    java_register_method("GDPreview", "show()", (void*) GDPreview_show1);
    java_register_method("GDPreview", "show@1", (void*) GDPreview_show1);
    java_register_method("GDPreview", "show(String|String|)", (void*) GDPreview_show3);
    java_register_method("GDPreview", "show@3", (void*) GDPreview_show3);
    registered = true;
}

void GDPreview_init(GDPreview* this) {
    GDPreview_register();
    GDPreview_staticInit();
}

GDPreview* GDPreview_new(void) {
    GDPreview* this = JAVA_NEW(GDPreview);
    GDPreview_init(this);
    return this;
}


void GDPreview_install(GDPreview* service) {
    GDPreview_staticInit();
        J_S(J_SET(GDPreview_service, service));
}


GDPreview* GDPreview_getInstance(void) {
    GDPreview_staticInit();
        return J_X(J_LS(GDPreview_staticInit(), GDPreview_service));
}


void GDPreview_load(GDPreview* this, const char* path) {
}


void GDPreview_show1(GDPreview* this) {
}


// Java overloaded method: C needs a different name
void GDPreview_show3(GDPreview* this, const char* path, const char* text) {
}

