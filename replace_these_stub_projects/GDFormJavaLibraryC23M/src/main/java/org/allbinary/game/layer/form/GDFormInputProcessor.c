// Generated Code Do Not Modify
#include "org/allbinary/game/layer/form/GDFormInputProcessor.h"
#if __has_include("org/allbinary/game/layer/form/GDFormInput.h")
#include "org/allbinary/game/layer/form/GDFormInput.h"
#endif


static GDFormInputProcessor* GDFormInputProcessor_instance;






void GDFormInputProcessor_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDFormInputProcessor_instance = GDFormInputProcessor_new();
}

void GDFormInputProcessor_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDFormInputProcessor", nullptr);
    java_register_method("GDFormInputProcessor", "<new>", (void*) GDFormInputProcessor_new);
    java_register_method("GDFormInputProcessor", "append", (void*) GDFormInputProcessor_append);
    java_register_method("GDFormInputProcessor", "append(GDFormInput|)", (void*) GDFormInputProcessor_append);
    java_register_method("GDFormInputProcessor", "append@2", (void*) GDFormInputProcessor_append);
    java_register_method("GDFormInputProcessor", "open", (void*) GDFormInputProcessor_open);
    java_register_method("GDFormInputProcessor", "open()", (void*) GDFormInputProcessor_open);
    java_register_method("GDFormInputProcessor", "open@1", (void*) GDFormInputProcessor_open);
    java_register_method("GDFormInputProcessor", "close", (void*) GDFormInputProcessor_close);
    java_register_method("GDFormInputProcessor", "close()", (void*) GDFormInputProcessor_close);
    java_register_method("GDFormInputProcessor", "close@1", (void*) GDFormInputProcessor_close);
    java_register_method("GDFormInputProcessor", "reset", (void*) GDFormInputProcessor_reset);
    java_register_method("GDFormInputProcessor", "reset()", (void*) GDFormInputProcessor_reset);
    java_register_method("GDFormInputProcessor", "reset@1", (void*) GDFormInputProcessor_reset);
}

void GDFormInputProcessor_init(GDFormInputProcessor* this) {
    GDFormInputProcessor_register();
    GDFormInputProcessor_staticInit();
}

GDFormInputProcessor* GDFormInputProcessor_new(void) {
    GDFormInputProcessor* this = java_object_alloc(sizeof(GDFormInputProcessor), "GDFormInputProcessor");
    GDFormInputProcessor_init(this);
    return this;
}


GDFormInputProcessor* GDFormInputProcessor_getInstance(void) {
    GDFormInputProcessor_staticInit();
        return (GDFormInputProcessor_staticInit(), GDFormInputProcessor_instance);
}


void GDFormInputProcessor_append(GDFormInputProcessor* this, GDFormInput* gdFormInput) {
}


void GDFormInputProcessor_open(GDFormInputProcessor* this) {
}


void GDFormInputProcessor_close(GDFormInputProcessor* this) {
}


void GDFormInputProcessor_reset(GDFormInputProcessor* this) {
}

