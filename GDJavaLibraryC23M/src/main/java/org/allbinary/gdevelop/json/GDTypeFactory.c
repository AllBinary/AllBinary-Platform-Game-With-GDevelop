// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDTypeFactory.h"
#include "org/allbinary/logic/string/StringUtil.h"
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


static GDTypeFactory* GDTypeFactory_instance;




void GDTypeFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDTypeFactory_instance = GDTypeFactory_new();
}

void GDTypeFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDTypeFactory", nullptr);
    java_register_method("GDTypeFactory", "<new>", (void*) GDTypeFactory_new);
    java_register_method("GDTypeFactory", "get", (void*) GDTypeFactory_get);
    java_register_method("GDTypeFactory", "get(String|)", (void*) GDTypeFactory_get);
    java_register_method("GDTypeFactory", "get@2", (void*) GDTypeFactory_get);
    java_register_method("GDTypeFactory", "isPrimitive", (void*) GDTypeFactory_isPrimitive);
    java_register_method("GDTypeFactory", "isPrimitive(String|)", (void*) GDTypeFactory_isPrimitive);
    java_register_method("GDTypeFactory", "isPrimitive@2", (void*) GDTypeFactory_isPrimitive);
}

static void GDTypeFactory_initFields(GDTypeFactory* this) {
    this->STRING = "String";
    this->NUMBER = "Number";
    this->BOOLEAN = "Boolean";
    this->STRUCTURE = "Structure";
    this->ARRAY = "Array";
}

void GDTypeFactory_init(GDTypeFactory* this) {
    GDTypeFactory_register();
    GDTypeFactory_staticInit();
    GDTypeFactory_initFields(this);
}

GDTypeFactory* GDTypeFactory_new(void) {
    GDTypeFactory* this = java_object_alloc(sizeof(GDTypeFactory), "GDTypeFactory");
    GDTypeFactory_init(this);
    return this;
}


GDTypeFactory* GDTypeFactory_getInstance(void) {
    GDTypeFactory_staticInit();
        return (GDTypeFactory_staticInit(), GDTypeFactory_instance);
}


const char* GDTypeFactory_get(GDTypeFactory* this, const char* type) {
        if (strcmp(this->STRING, type) == 0) {
            return this->STRING;
        } else if (strcmp(this->NUMBER, type) == 0) {
            return this->NUMBER;
        } else if (strcmp(this->BOOLEAN, type) == 0) {
            return this->BOOLEAN;
        } else if (strcmp(this->STRUCTURE, type) == 0) {
            return this->STRUCTURE;
        } else if (strcmp(this->ARRAY, type) == 0) {
            return this->ARRAY;
        }
        return StringUtil_getInstance()->NULL_STRING;
}


bool GDTypeFactory_isPrimitive(GDTypeFactory* this, const char* type) {
        if (this->STRING == type) {
            return true;
        } else if (this->NUMBER == type) {
            return true;
        } else if (this->BOOLEAN == type) {
            return true;
        }
        return false;
}

