// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#include "org/allbinary/game/input/GameInputProcessor.h"
#include "org/allbinary/game/input/InputFactory.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/input/InputFactory.h")
#include "org/allbinary/game/input/InputFactory.h"
#endif
#if __has_include("org/allbinary/game/input/InputFactory.h")
#include "org/allbinary/game/input/InputFactory.h"
#endif


    
static ThreadLocal* GDSceneGlobals_ACTIVE;
JAVA_REFS_OF(GDSceneGlobals, nullptr, JAVA_FIELD_OFFSET(GDSceneGlobals, instructions), JAVA_FIELD_OFFSET(GDSceneGlobals, anyKeyProcessorArray), JAVA_FIELD_OFFSET(GDSceneGlobals, inputProcessorArray), JAVA_FIELD_OFFSET(GDSceneGlobals, unmappedInputProcessorArray), -1);






static void GDSceneGlobals_staticInitBody(void) {
    J_S(J_SET(GDSceneGlobals_ACTIVE, J_X(ThreadLocal_new())));
}

void GDSceneGlobals_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDSceneGlobals", GDSceneGlobals_staticInitBody);
}

void GDSceneGlobals_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSceneGlobals", nullptr);
    java_register_class_name("GDSceneGlobals", "org.allbinary.game.canvas.GDSceneGlobals");
    java_register_method("GDSceneGlobals", "<new>", (void*) GDSceneGlobals_new);
    java_register_method("GDSceneGlobals", "deactivate", (void*) GDSceneGlobals_deactivate);
    java_register_method("GDSceneGlobals", "deactivate()", (void*) GDSceneGlobals_deactivate);
    java_register_method("GDSceneGlobals", "deactivate@1", (void*) GDSceneGlobals_deactivate);
    java_register_method("GDSceneGlobals", "activate", (void*) GDSceneGlobals_activate);
    java_register_method("GDSceneGlobals", "activate()", (void*) GDSceneGlobals_activate);
    java_register_method("GDSceneGlobals", "activate@1", (void*) GDSceneGlobals_activate);
    registered = true;
}

static void GDSceneGlobals_initFields(GDSceneGlobals* this) {
    J_S(J_SET(this->instructions, J_X(GDInstructionState_new())));
    J_S(J_SET(this->anyKeyProcessorArray, J_X(JAVA_ARRAY_NEW(GameInputProcessor*, 1))));
    J_S(J_SET(this->inputProcessorArray, J_X(JAVA_ARRAY_NEW(GameInputProcessor*, J_L(J_X(InputFactory_getInstance())->MAX)))));
    J_S(J_SET(this->unmappedInputProcessorArray, J_X(JAVA_ARRAY_NEW(GameInputProcessor*, J_L(J_X(InputFactory_getInstance())->MAX)))));
}

void GDSceneGlobals_init(GDSceneGlobals* this) {
    GDSceneGlobals_register();
    GDSceneGlobals_staticInit();
    GDSceneGlobals_initFields(this);
}

GDSceneGlobals* GDSceneGlobals_new(void) {
    GDSceneGlobals* this = JAVA_NEW(GDSceneGlobals);
    GDSceneGlobals_init(this);
    return this;
}


bool GDSceneGlobals_hasCurrent(void) {
    GDSceneGlobals_staticInit();
        return J_X(J_X(J_X(ThreadLocal_get(J_LS(GDSceneGlobals_staticInit(), GDSceneGlobals_ACTIVE))) != nullptr));
}


void GDSceneGlobals_deactivate(GDSceneGlobals* this) {
        if (J_X(J_X(ThreadLocal_get(J_LS(GDSceneGlobals_staticInit(), GDSceneGlobals_ACTIVE))) == this)) {
            J_S(ThreadLocal_remove(J_LS(GDSceneGlobals_staticInit(), GDSceneGlobals_ACTIVE)));
        }
}


GDSceneGlobals* GDSceneGlobals_current(void) {
    GDSceneGlobals_staticInit();
        J_VAR(GDSceneGlobals*, globals, J_X(ThreadLocal_get(J_LS(GDSceneGlobals_staticInit(), GDSceneGlobals_ACTIVE))));
        if (globals == nullptr) {
            java_throw(J_X(java_exception_new("IllegalStateException", "No active GDevelop scene")));
        }
        return J_X(globals);
}


void GDSceneGlobals_activate(GDSceneGlobals* this) {
        J_S(ThreadLocal_set(J_LS(GDSceneGlobals_staticInit(), GDSceneGlobals_ACTIVE), this));
}


JAVA_REFS_OF(GDSceneGlobals_VariablePoint, nullptr, JAVA_FIELD_OFFSET(GDSceneGlobals_VariablePoint, X), JAVA_FIELD_OFFSET(GDSceneGlobals_VariablePoint, Y), -1);

    

static void GDSceneGlobals_VariablePoint_staticInitBody(void) {
}

void GDSceneGlobals_VariablePoint_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDSceneGlobals$VariablePoint", GDSceneGlobals_VariablePoint_staticInitBody);
}

void GDSceneGlobals_VariablePoint_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSceneGlobals_VariablePoint", nullptr);
    java_register_class_name("GDSceneGlobals_VariablePoint", "org.allbinary.game.canvas.GDSceneGlobals$VariablePoint");
    registered = true;
}

static void GDSceneGlobals_VariablePoint_initFields(GDSceneGlobals_VariablePoint* this) {
        
        
}
    

    void GDSceneGlobals_VariablePoint_init(GDSceneGlobals_VariablePoint* this, double x, double y) {
    GDSceneGlobals_VariablePoint_register();
    GDSceneGlobals_VariablePoint_staticInit();
        GDSceneGlobals_VariablePoint_initFields(this);
            J_S(J_SET(this->X, x));
            J_S(J_SET(this->Y, y));
    }

    GDSceneGlobals_VariablePoint* GDSceneGlobals_VariablePoint_new(double x, double y) {
        GDSceneGlobals_VariablePoint* this = JAVA_NEW(GDSceneGlobals_VariablePoint);
        GDSceneGlobals_VariablePoint_init(this, x, y);
        return this;
    }

