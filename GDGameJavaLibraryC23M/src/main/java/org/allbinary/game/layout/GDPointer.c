// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDPointer.h"


static GDPointer* GDPointer_instance;
JAVA_REFS_OF(GDPointer, nullptr, JAVA_FIELD_OFFSET(GDPointer, visible), JAVA_FIELD_OFFSET(GDPointer, latestButton), JAVA_FIELD_OFFSET(GDPointer, rightPresses), -1);










static void GDPointer_staticInitBody(void) {
    J_S(J_SET(GDPointer_instance, J_X(GDPointer_new())));
}

void GDPointer_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDPointer", GDPointer_staticInitBody);
}

void GDPointer_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPointer", nullptr);
    java_register_class_name("GDPointer", "org.allbinary.game.layout.GDPointer");
    java_register_method("GDPointer", "<new>", (void*) GDPointer_new);
    java_register_method("GDPointer", "watchButtons", (void*) GDPointer_watchButtons);
    java_register_method("GDPointer", "watchButtons()", (void*) GDPointer_watchButtons);
    java_register_method("GDPointer", "watchButtons@1", (void*) GDPointer_watchButtons);
    java_register_method("GDPointer", "recordButton", (void*) GDPointer_recordButton);
    java_register_method("GDPointer", "recordButton(int|)", (void*) GDPointer_recordButton);
    java_register_method("GDPointer", "recordButton@2", (void*) GDPointer_recordButton);
    java_register_method("GDPointer", "rightPresses", (void*) GDPointer_rightPresses);
    java_register_method("GDPointer", "rightPresses()", (void*) GDPointer_rightPresses);
    java_register_method("GDPointer", "rightPresses@1", (void*) GDPointer_rightPresses);
    java_register_method("GDPointer", "latestButton", (void*) GDPointer_latestButton);
    java_register_method("GDPointer", "latestButton()", (void*) GDPointer_latestButton);
    java_register_method("GDPointer", "latestButton@1", (void*) GDPointer_latestButton);
    java_register_method("GDPointer", "setVisible", (void*) GDPointer_setVisible);
    java_register_method("GDPointer", "setVisible(boolean|)", (void*) GDPointer_setVisible);
    java_register_method("GDPointer", "setVisible@2", (void*) GDPointer_setVisible);
    java_register_method("GDPointer", "updateCursor", (void*) GDPointer_updateCursor);
    java_register_method("GDPointer", "updateCursor(boolean|)", (void*) GDPointer_updateCursor);
    java_register_method("GDPointer", "updateCursor@2", (void*) GDPointer_updateCursor);
    registered = true;
}

static void GDPointer_initFields(GDPointer* this) {
    J_S(J_SET(this->visible, true));
    J_S(J_SET(this->latestButton, 1));
    
}

void GDPointer_init(GDPointer* this) {
    GDPointer_register();
    GDPointer_staticInit();
    GDPointer_initFields(this);
}

GDPointer* GDPointer_new(void) {
    GDPointer* this = JAVA_NEW(GDPointer);
    GDPointer_init(this);
    return this;
}


void GDPointer_watchButtons(GDPointer* this) {
}


void GDPointer_recordButton(GDPointer* this, int32_t button) {
        if (button == 3) {
            J_S(J_SET(this->rightPresses, J_X(J_F(this->rightPresses) + 1)));
        }
        J_S(J_SET(this->latestButton, button));
}


int32_t GDPointer_rightPresses(GDPointer* this) {
        return J_X(J_F(this->rightPresses));
}


int32_t GDPointer_latestButton(GDPointer* this) {
        return J_X(J_F(this->latestButton));
}


GDPointer* GDPointer_getInstance(void) {
    GDPointer_staticInit();
        return J_X(J_LS(GDPointer_staticInit(), GDPointer_instance));
}


void GDPointer_install(GDPointer* pointer) {
    GDPointer_staticInit();
        J_S(J_SET(GDPointer_instance, pointer));
}


void GDPointer_setVisible(GDPointer* this, bool show) {
        if (J_X(J_F(this->visible) != show)) {
            J_S(J_SET(this->visible, show));
            J_S(((typeof(&GDPointer_updateCursor)) java_virtual_method(this, "updateCursor", "updateCursor(boolean|)", (void*) &GDPointer_updateCursor))(this, show));
        }
}


void GDPointer_updateCursor(GDPointer* this, bool show) {
}

