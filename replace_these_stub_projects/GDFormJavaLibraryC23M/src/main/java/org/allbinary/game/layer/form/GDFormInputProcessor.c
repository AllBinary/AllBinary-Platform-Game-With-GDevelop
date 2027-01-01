// Generated Code Do Not Modify
#include "org/allbinary/game/layer/form/GDFormInputProcessor.h"
#if __has_include("org/allbinary/game/layer/form/GDForm.h")
#include "org/allbinary/game/layer/form/GDForm.h"
#endif
#if __has_include("org/allbinary/game/layer/form/GDFormInput.h")
#include "org/allbinary/game/layer/form/GDFormInput.h"
#endif


static GDFormInputProcessor* GDFormInputProcessor_instance;
GDForm* GDFormInputProcessor_gdForm;
JAVA_REFS_OF(GDFormInputProcessor, nullptr, -1);







static void GDFormInputProcessor_staticInitBody(void) {
    J_S(J_SET(GDFormInputProcessor_instance, J_X(GDFormInputProcessor_new())));
    J_S(J_SET(GDFormInputProcessor_gdForm, J_X(GDForm_new())));
}

void GDFormInputProcessor_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.form.GDFormInputProcessor", GDFormInputProcessor_staticInitBody);
}

void GDFormInputProcessor_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDFormInputProcessor", nullptr);
    java_register_class_name("GDFormInputProcessor", "org.allbinary.game.layer.form.GDFormInputProcessor");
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
    registered = true;
}

void GDFormInputProcessor_init(GDFormInputProcessor* this) {
    GDFormInputProcessor_register();
    GDFormInputProcessor_staticInit();
}

GDFormInputProcessor* GDFormInputProcessor_new(void) {
    GDFormInputProcessor* this = JAVA_NEW(GDFormInputProcessor);
    GDFormInputProcessor_init(this);
    return this;
}


GDFormInputProcessor* GDFormInputProcessor_getInstance(void) {
    GDFormInputProcessor_staticInit();
        return J_X(J_LS(GDFormInputProcessor_staticInit(), GDFormInputProcessor_instance));
}


void GDFormInputProcessor_append(GDFormInputProcessor* this, GDFormInput* gdFormInput) {
}


void GDFormInputProcessor_open(GDFormInputProcessor* this) {
}


void GDFormInputProcessor_close(GDFormInputProcessor* this) {
}


void GDFormInputProcessor_reset(GDFormInputProcessor* this) {
}

