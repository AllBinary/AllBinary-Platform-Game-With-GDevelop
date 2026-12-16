// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h"
#include "org/allbinary/logic/string/StringUtil.h"
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif






void GDParameterMetadata_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDParameterMetadata_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDParameterMetadata", nullptr);
    java_register_method("GDParameterMetadata", "setLongDescription", (void*) GDParameterMetadata_setLongDescription);
    java_register_method("GDParameterMetadata", "setLongDescription(String|)", (void*) GDParameterMetadata_setLongDescription);
    java_register_method("GDParameterMetadata", "setLongDescription@2", (void*) GDParameterMetadata_setLongDescription);
    java_register_method("GDParameterMetadata", "setDefaultValue", (void*) GDParameterMetadata_setDefaultValue);
    java_register_method("GDParameterMetadata", "setDefaultValue(String|)", (void*) GDParameterMetadata_setDefaultValue);
    java_register_method("GDParameterMetadata", "setDefaultValue@2", (void*) GDParameterMetadata_setDefaultValue);
}

static void GDParameterMetadata_initFields(GDParameterMetadata* this) {
    
    
    
    
    
    this->longDescription = StringUtil_getInstance()->EMPTY_STRING;
    this->defaultValue = StringUtil_getInstance()->EMPTY_STRING;
    this->name = StringUtil_getInstance()->EMPTY_STRING;
}


void GDParameterMetadata_init(GDParameterMetadata* this, const char* type, const char* supplementaryInformation, bool optional, const char* description, bool codeOnly) {
    GDParameterMetadata_register();
    GDParameterMetadata_staticInit();
    GDParameterMetadata_initFields(this);
        this->type = type;
        this->supplementaryInformation = supplementaryInformation;
        this->optional = optional;
        this->description = description;
        this->codeOnly = codeOnly;
}

GDParameterMetadata* GDParameterMetadata_new(const char* type, const char* supplementaryInformation, bool optional, const char* description, bool codeOnly) {
    GDParameterMetadata* this = java_object_alloc(sizeof(GDParameterMetadata), "GDParameterMetadata");
    GDParameterMetadata_init(this, type, supplementaryInformation, optional, description, codeOnly);
    return this;
}


GDParameterMetadata* GDParameterMetadata_setLongDescription(GDParameterMetadata* this, const char* longDescription) {
        this->longDescription = longDescription;
        return this;
}


GDParameterMetadata* GDParameterMetadata_setDefaultValue(GDParameterMetadata* this, const char* defaultValue) {
        this->defaultValue = defaultValue;
        return this;
}

