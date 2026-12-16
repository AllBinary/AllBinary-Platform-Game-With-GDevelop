// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory.h"
#include "org/allbinary/logic/string/StringUtil.h"
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


static GDEventTypeFactory* GDEventTypeFactory_instance;



void GDEventTypeFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDEventTypeFactory_instance = GDEventTypeFactory_new();
}

void GDEventTypeFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDEventTypeFactory", nullptr);
    java_register_method("GDEventTypeFactory", "<new>", (void*) GDEventTypeFactory_new);
    java_register_method("GDEventTypeFactory", "get", (void*) GDEventTypeFactory_get);
    java_register_method("GDEventTypeFactory", "get(String|)", (void*) GDEventTypeFactory_get);
    java_register_method("GDEventTypeFactory", "get@2", (void*) GDEventTypeFactory_get);
}

static void GDEventTypeFactory_initFields(GDEventTypeFactory* this) {
    this->COMMENT = "BuiltinCommonInstructions::Comment";
    this->FOR_EACH = "BuiltinCommonInstructions::ForEach";
    this->FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild";
    this->GROUP = "BuiltinCommonInstructions::Group";
    this->LINK = "BuiltinCommonInstructions::Link";
    this->REPEAT = "BuiltinCommonInstructions::Repeat";
    this->STANDARD = "BuiltinCommonInstructions::Standard";
    this->WHILE = "BuiltinCommonInstructions::While";
}

void GDEventTypeFactory_init(GDEventTypeFactory* this) {
    GDEventTypeFactory_register();
    GDEventTypeFactory_staticInit();
    GDEventTypeFactory_initFields(this);
}

GDEventTypeFactory* GDEventTypeFactory_new(void) {
    GDEventTypeFactory* this = java_object_alloc(sizeof(GDEventTypeFactory), "GDEventTypeFactory");
    GDEventTypeFactory_init(this);
    return this;
}


GDEventTypeFactory* GDEventTypeFactory_getInstance(void) {
    GDEventTypeFactory_staticInit();
        return (GDEventTypeFactory_staticInit(), GDEventTypeFactory_instance);
}


const char* GDEventTypeFactory_get(GDEventTypeFactory* this, const char* type) {
        if (strcmp(type, this->COMMENT) == 0) {
            return this->COMMENT;
        } else if (strcmp(type, this->FOR_EACH) == 0) {
            return this->FOR_EACH;
        } else if (strcmp(type, this->FOR_EACH_CHILD) == 0) {
            return this->FOR_EACH_CHILD;
        } else if (strcmp(type, this->GROUP) == 0) {
            return this->GROUP;
        } else if (strcmp(type, this->LINK) == 0) {
            return this->LINK;
        } else if (strcmp(type, this->REPEAT) == 0) {
            return this->REPEAT;
        } else if (strcmp(type, this->STANDARD) == 0) {
            return this->STANDARD;
        } else if (strcmp(type, this->WHILE) == 0) {
            return this->WHILE;
        }
        return StringUtil_getInstance()->NULL_STRING;
}

