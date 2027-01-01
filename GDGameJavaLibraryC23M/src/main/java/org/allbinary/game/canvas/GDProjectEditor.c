// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDProjectEditor.h"
#include "javax/microedition/lcdui/Graphics.h"


static GDProjectEditor* GDProjectEditor_service;
JAVA_REFS_OF(GDProjectEditor, nullptr, -1);









static void GDProjectEditor_staticInitBody(void) {
    J_S(J_SET(GDProjectEditor_service, J_X(GDProjectEditor_new())));
}

void GDProjectEditor_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDProjectEditor", GDProjectEditor_staticInitBody);
}

void GDProjectEditor_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDProjectEditor", nullptr);
    java_register_class_name("GDProjectEditor", "org.allbinary.game.canvas.GDProjectEditor");
    java_register_method("GDProjectEditor", "<new>", (void*) GDProjectEditor_new);
    java_register_method("GDProjectEditor", "run", (void*) GDProjectEditor_run);
    java_register_method("GDProjectEditor", "run(String|String|)", (void*) GDProjectEditor_run);
    java_register_method("GDProjectEditor", "run@3", (void*) GDProjectEditor_run);
    java_register_method("GDProjectEditor", "text", (void*) GDProjectEditor_text);
    java_register_method("GDProjectEditor", "text(String|int|String|)", (void*) GDProjectEditor_text);
    java_register_method("GDProjectEditor", "text@4", (void*) GDProjectEditor_text);
    java_register_method("GDProjectEditor", "number", (void*) GDProjectEditor_number);
    java_register_method("GDProjectEditor", "number(String|int|String|)", (void*) GDProjectEditor_number);
    java_register_method("GDProjectEditor", "number@4", (void*) GDProjectEditor_number);
    java_register_method("GDProjectEditor", "mayClose", (void*) GDProjectEditor_mayClose);
    java_register_method("GDProjectEditor", "mayClose()", (void*) GDProjectEditor_mayClose);
    java_register_method("GDProjectEditor", "mayClose@1", (void*) GDProjectEditor_mayClose);
    java_register_method("GDProjectEditor", "paintPart", (void*) GDProjectEditor_paintPart);
    java_register_method("GDProjectEditor", "paintPart(Graphics|String|int|int|int|int|)", (void*) GDProjectEditor_paintPart);
    java_register_method("GDProjectEditor", "paintPart@7", (void*) GDProjectEditor_paintPart);
    registered = true;
}

void GDProjectEditor_init(GDProjectEditor* this) {
    GDProjectEditor_register();
    GDProjectEditor_staticInit();
}

GDProjectEditor* GDProjectEditor_new(void) {
    GDProjectEditor* this = JAVA_NEW(GDProjectEditor);
    GDProjectEditor_init(this);
    return this;
}


void GDProjectEditor_install(GDProjectEditor* service) {
    GDProjectEditor_staticInit();
        J_S(J_SET(GDProjectEditor_service, service));
}


GDProjectEditor* GDProjectEditor_getInstance(void) {
    GDProjectEditor_staticInit();
        return J_X(J_LS(GDProjectEditor_staticInit(), GDProjectEditor_service));
}


const char* GDProjectEditor_run(GDProjectEditor* this, const char* command, const char* argument) {
        return "";
}


const char* GDProjectEditor_text(GDProjectEditor* this, const char* part, int32_t row, const char* key) {
        return "";
}


int32_t GDProjectEditor_number(GDProjectEditor* this, const char* part, int32_t row, const char* key) {
        return 0;
}


bool GDProjectEditor_mayClose(GDProjectEditor* this) {
        return true;
}


void GDProjectEditor_paintPart(GDProjectEditor* this, Graphics* graphics, const char* part, int32_t x, int32_t y, int32_t width, int32_t height) {
}

