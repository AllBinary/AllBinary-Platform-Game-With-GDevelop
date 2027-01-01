// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDVariableNameUtil.h"
#include "org/allbinary/logic/NullUtil.h"
#if __has_include("org/allbinary/logic/NullUtil.h")
#include "org/allbinary/logic/NullUtil.h"
#endif


static GDVariableNameUtil* GDVariableNameUtil_instance;
JAVA_REFS_OF(GDVariableNameUtil, nullptr, JAVA_FIELD_OFFSET(GDVariableNameUtil, NOT_FOUND), -1);











static void GDVariableNameUtil_staticInitBody(void) {
    J_S(J_SET(GDVariableNameUtil_instance, J_X(GDVariableNameUtil_new())));
}

void GDVariableNameUtil_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDVariableNameUtil", GDVariableNameUtil_staticInitBody);
}

void GDVariableNameUtil_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDVariableNameUtil", nullptr);
    java_register_class_name("GDVariableNameUtil", "org.allbinary.game.canvas.GDVariableNameUtil");
    java_register_method("GDVariableNameUtil", "<new>", (void*) GDVariableNameUtil_new);
    java_register_method("GDVariableNameUtil", "convert", (void*) GDVariableNameUtil_convert3_1);
    java_register_method("GDVariableNameUtil", "convert(int|Any|)", (void*) GDVariableNameUtil_convert3_1);
    java_register_method("GDVariableNameUtil", "convert@3_1", (void*) GDVariableNameUtil_convert3_1);
    java_register_method("GDVariableNameUtil", "convert(long|Any|)", (void*) GDVariableNameUtil_convert3_2);
    java_register_method("GDVariableNameUtil", "convert@3_2", (void*) GDVariableNameUtil_convert3_2);
    java_register_method("GDVariableNameUtil", "convert(float|Any|)", (void*) GDVariableNameUtil_convert3_3);
    java_register_method("GDVariableNameUtil", "convert@3_3", (void*) GDVariableNameUtil_convert3_3);
    java_register_method("GDVariableNameUtil", "convert(double|Any|)", (void*) GDVariableNameUtil_convert3_4);
    java_register_method("GDVariableNameUtil", "convert@3_4", (void*) GDVariableNameUtil_convert3_4);
    java_register_method("GDVariableNameUtil", "convert(boolean|Any|)", (void*) GDVariableNameUtil_convert3_5);
    java_register_method("GDVariableNameUtil", "convert@3_5", (void*) GDVariableNameUtil_convert3_5);
    java_register_method("GDVariableNameUtil", "arrayValue", (void*) GDVariableNameUtil_arrayValue);
    java_register_method("GDVariableNameUtil", "arrayValue(T|Any|)", (void*) GDVariableNameUtil_arrayValue);
    java_register_method("GDVariableNameUtil", "arrayValue@3", (void*) GDVariableNameUtil_arrayValue);
    java_register_method("GDVariableNameUtil", "convert(String|Any|)", (void*) GDVariableNameUtil_convert3_6);
    java_register_method("GDVariableNameUtil", "convert@3_6", (void*) GDVariableNameUtil_convert3_6);
    registered = true;
}

static void GDVariableNameUtil_initFields(GDVariableNameUtil* this) {
    J_S(J_SET(this->NOT_FOUND, J_L(J_X(NullUtil_getInstance())->NULL_OBJECT)));
}


GDVariableNameUtil* GDVariableNameUtil_getInstance(void) {
    GDVariableNameUtil_staticInit();
        return J_X(J_LS(GDVariableNameUtil_staticInit(), GDVariableNameUtil_instance));
}


void GDVariableNameUtil_init(GDVariableNameUtil* this) {
    GDVariableNameUtil_register();
    GDVariableNameUtil_staticInit();
    GDVariableNameUtil_initFields(this);
}

GDVariableNameUtil* GDVariableNameUtil_new(void) {
    GDVariableNameUtil* this = JAVA_NEW(GDVariableNameUtil);
    GDVariableNameUtil_init(this);
    return this;
}


int32_t GDVariableNameUtil_convert3_1(GDVariableNameUtil* this, int32_t old, void* value) {
        return J_X(J_X((J_X(java_instanceof(value, "Number")) ? J_X(Number_intValue((((Number*) value)))) : old)));
}


// Java overloaded method: C needs a different name
int64_t GDVariableNameUtil_convert3_2(GDVariableNameUtil* this, int64_t old, void* value) {
        return J_X(J_X((J_X(java_instanceof(value, "Number")) ? J_X(Number_longValue((((Number*) value)))) : old)));
}


// Java overloaded method: C needs a different name
float GDVariableNameUtil_convert3_3(GDVariableNameUtil* this, float old, void* value) {
        return J_X(J_X((J_X(java_instanceof(value, "Number")) ? J_X(Number_floatValue((((Number*) value)))) : old)));
}


// Java overloaded method: C needs a different name
double GDVariableNameUtil_convert3_4(GDVariableNameUtil* this, double old, void* value) {
        return J_X(J_X((J_X(java_instanceof(value, "Number")) ? J_X(Number_doubleValue((((Number*) value)))) : old)));
}


// Java overloaded method: C needs a different name
bool GDVariableNameUtil_convert3_5(GDVariableNameUtil* this, bool old, void* value) {
        return J_X(J_X(((bool) (J_X(java_instanceof(value, "Boolean")) ? J_X(Boolean_booleanValue((J_X(((bool) java_unbox_int64(value)))))) : old))));
}


void* GDVariableNameUtil_arrayValue(GDVariableNameUtil* this, void* current, void* value) {
        if (J_X(value != nullptr && J_X(({ auto jo1 = J_X(J_X(java_class_of(current))); (bool) (java_same_class(jo1, J_X(java_class_of(value)))); })))) {
            return J_X(((void*) value));
        }
        return J_X(current);
}


// Java overloaded method: C needs a different name
const char* GDVariableNameUtil_convert3_6(GDVariableNameUtil* this, const char* old, void* value) {
        return J_X(J_X(java_to_string(value)));
}

