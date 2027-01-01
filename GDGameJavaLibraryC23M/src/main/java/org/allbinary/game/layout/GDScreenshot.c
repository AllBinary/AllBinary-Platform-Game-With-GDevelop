// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDScreenshot.h"


static GDScreenshot* GDScreenshot_backend;
JAVA_REFS_OF(GDScreenshot, nullptr, -1);






static void GDScreenshot_staticInitBody(void) {
    J_S(J_SET(GDScreenshot_backend, J_X(GDScreenshot_new())));
}

void GDScreenshot_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDScreenshot", GDScreenshot_staticInitBody);
}

void GDScreenshot_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDScreenshot", nullptr);
    java_register_class_name("GDScreenshot", "org.allbinary.game.layout.GDScreenshot");
    java_register_method("GDScreenshot", "<new>", (void*) GDScreenshot_new);
    java_register_method("GDScreenshot", "desktopPath", (void*) GDScreenshot_desktopPath);
    java_register_method("GDScreenshot", "desktopPath()", (void*) GDScreenshot_desktopPath);
    java_register_method("GDScreenshot", "desktopPath@1", (void*) GDScreenshot_desktopPath);
    java_register_method("GDScreenshot", "save", (void*) GDScreenshot_save);
    java_register_method("GDScreenshot", "save(String|)", (void*) GDScreenshot_save);
    java_register_method("GDScreenshot", "save@2", (void*) GDScreenshot_save);
    registered = true;
}

void GDScreenshot_init(GDScreenshot* this) {
    GDScreenshot_register();
    GDScreenshot_staticInit();
}

GDScreenshot* GDScreenshot_new(void) {
    GDScreenshot* this = JAVA_NEW(GDScreenshot);
    GDScreenshot_init(this);
    return this;
}


void GDScreenshot_install(GDScreenshot* service) {
    GDScreenshot_staticInit();
        J_S(J_SET(GDScreenshot_backend, service));
}


GDScreenshot* GDScreenshot_getInstance(void) {
    GDScreenshot_staticInit();
        return J_X(J_LS(GDScreenshot_staticInit(), GDScreenshot_backend));
}


const char* GDScreenshot_desktopPath(GDScreenshot* this) {
        return J_X(J_X(File_getPath(J_X(File_new(J_X(System_getProperty("user.home")), "Desktop")))));
}


// throws Exception
void GDScreenshot_save(GDScreenshot* this, const char* filename) {
        java_throw(J_X(java_exception_new("UnsupportedOperationException", "No screenshot backend installed")));
}

