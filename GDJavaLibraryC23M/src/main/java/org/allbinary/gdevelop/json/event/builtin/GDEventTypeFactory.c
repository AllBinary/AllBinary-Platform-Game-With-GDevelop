// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory.h"
#include "org/allbinary/logic/string/StringUtil.h"
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


static GDEventTypeFactory* GDEventTypeFactory_instance;
JAVA_REFS_OF(GDEventTypeFactory, nullptr, JAVA_FIELD_OFFSET(GDEventTypeFactory, COMMENT), JAVA_FIELD_OFFSET(GDEventTypeFactory, FOR_EACH), JAVA_FIELD_OFFSET(GDEventTypeFactory, FOR_EACH_CHILD), JAVA_FIELD_OFFSET(GDEventTypeFactory, GROUP), JAVA_FIELD_OFFSET(GDEventTypeFactory, LINK), JAVA_FIELD_OFFSET(GDEventTypeFactory, REPEAT), JAVA_FIELD_OFFSET(GDEventTypeFactory, STANDARD), JAVA_FIELD_OFFSET(GDEventTypeFactory, WHILE), -1);




static void GDEventTypeFactory_staticInitBody(void) {
    J_S(J_SET(GDEventTypeFactory_instance, J_X(GDEventTypeFactory_new())));
}

void GDEventTypeFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory", GDEventTypeFactory_staticInitBody);
}

void GDEventTypeFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDEventTypeFactory", nullptr);
    java_register_class_name("GDEventTypeFactory", "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory");
    java_register_method("GDEventTypeFactory", "<new>", (void*) GDEventTypeFactory_new);
    java_register_method("GDEventTypeFactory", "get", (void*) GDEventTypeFactory_get);
    java_register_method("GDEventTypeFactory", "get(String|)", (void*) GDEventTypeFactory_get);
    java_register_method("GDEventTypeFactory", "get@2", (void*) GDEventTypeFactory_get);
    registered = true;
}

static void GDEventTypeFactory_initFields(GDEventTypeFactory* this) {
    J_S(J_SET(this->COMMENT, "BuiltinCommonInstructions::Comment"));
    J_S(J_SET(this->FOR_EACH, "BuiltinCommonInstructions::ForEach"));
    J_S(J_SET(this->FOR_EACH_CHILD, "BuiltinCommonInstructions::ForEachChild"));
    J_S(J_SET(this->GROUP, "BuiltinCommonInstructions::Group"));
    J_S(J_SET(this->LINK, "BuiltinCommonInstructions::Link"));
    J_S(J_SET(this->REPEAT, "BuiltinCommonInstructions::Repeat"));
    J_S(J_SET(this->STANDARD, "BuiltinCommonInstructions::Standard"));
    J_S(J_SET(this->WHILE, "BuiltinCommonInstructions::While"));
}

void GDEventTypeFactory_init(GDEventTypeFactory* this) {
    GDEventTypeFactory_register();
    GDEventTypeFactory_staticInit();
    GDEventTypeFactory_initFields(this);
}

GDEventTypeFactory* GDEventTypeFactory_new(void) {
    GDEventTypeFactory* this = JAVA_NEW(GDEventTypeFactory);
    GDEventTypeFactory_init(this);
    return this;
}


GDEventTypeFactory* GDEventTypeFactory_getInstance(void) {
    GDEventTypeFactory_staticInit();
        return J_X(J_LS(GDEventTypeFactory_staticInit(), GDEventTypeFactory_instance));
}


const char* GDEventTypeFactory_get(GDEventTypeFactory* this, const char* type) {
        if (J_X(J_X(java_string_compareTo(type, "BuiltinCommonInstructions::Comment")) == 0)) {
            return "BuiltinCommonInstructions::Comment";
        } else if (J_X(J_X(java_string_compareTo(type, "BuiltinCommonInstructions::ForEach")) == 0)) {
            return "BuiltinCommonInstructions::ForEach";
        } else if (J_X(J_X(java_string_equals("BuiltinCommonInstructions::ForEachChild", type)) || J_X(java_string_equals("BuiltinCommonInstructions::ForEachChildVariable", type)))) {
            return "BuiltinCommonInstructions::ForEachChild";
        } else if (J_X(J_X(java_string_compareTo(type, "BuiltinCommonInstructions::Group")) == 0)) {
            return "BuiltinCommonInstructions::Group";
        } else if (J_X(J_X(java_string_compareTo(type, "BuiltinCommonInstructions::Link")) == 0)) {
            return "BuiltinCommonInstructions::Link";
        } else if (J_X(J_X(java_string_compareTo(type, "BuiltinCommonInstructions::Repeat")) == 0)) {
            return "BuiltinCommonInstructions::Repeat";
        } else if (J_X(J_X(java_string_compareTo(type, "BuiltinCommonInstructions::Standard")) == 0)) {
            return "BuiltinCommonInstructions::Standard";
        } else if (J_X(J_X(java_string_compareTo(type, "BuiltinCommonInstructions::While")) == 0)) {
            return "BuiltinCommonInstructions::While";
        }
        return J_X(J_L(J_X(StringUtil_getInstance())->NULL_STRING));
}

