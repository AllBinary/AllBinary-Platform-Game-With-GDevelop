// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDObjectFactory.h"
#if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#endif


JAVA_REFS_OF(GDObjectFactory, nullptr, -1);



static void GDObjectFactory_staticInitBody(void) {
}

void GDObjectFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDObjectFactory", GDObjectFactory_staticInitBody);
}

void GDObjectFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDObjectFactory", nullptr);
    java_register_class_name("GDObjectFactory", "org.allbinary.game.layout.GDObjectFactory");
    java_register_method("GDObjectFactory", "<new>", (void*) GDObjectFactory_new);
    java_register_method("GDObjectFactory", "get", (void*) GDObjectFactory_get);
    java_register_method("GDObjectFactory", "get(int|int|String|)", (void*) GDObjectFactory_get);
    java_register_method("GDObjectFactory", "get@4", (void*) GDObjectFactory_get);
    registered = true;
}

void GDObjectFactory_init(GDObjectFactory* this) {
    GDObjectFactory_register();
    GDObjectFactory_staticInit();
}

GDObjectFactory* GDObjectFactory_new(void) {
    GDObjectFactory* this = JAVA_NEW(GDObjectFactory);
    GDObjectFactory_init(this);
    return this;
}


GDObject* GDObjectFactory_get(GDObjectFactory* this, int32_t width, int32_t height, const char* name) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}

