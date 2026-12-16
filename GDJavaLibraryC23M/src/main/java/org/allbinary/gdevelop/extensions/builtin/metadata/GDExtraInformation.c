// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation.h"
#include "org/allbinary/logic/string/StringUtil.h"
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif




void GDExtraInformation_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDExtraInformation_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDExtraInformation", nullptr);
    java_register_method("GDExtraInformation", "<new>", (void*) GDExtraInformation_new);
    java_register_method("GDExtraInformation", "setManipulatedType", (void*) GDExtraInformation_setManipulatedType);
    java_register_method("GDExtraInformation", "setManipulatedType(String|)", (void*) GDExtraInformation_setManipulatedType);
    java_register_method("GDExtraInformation", "setManipulatedType@2", (void*) GDExtraInformation_setManipulatedType);
}

static void GDExtraInformation_initFields(GDExtraInformation* this) {
    this->type = StringUtil_getInstance()->NULL_STRING;
}

void GDExtraInformation_init(GDExtraInformation* this) {
    GDExtraInformation_register();
    GDExtraInformation_staticInit();
    GDExtraInformation_initFields(this);
}

GDExtraInformation* GDExtraInformation_new(void) {
    GDExtraInformation* this = java_object_alloc(sizeof(GDExtraInformation), "GDExtraInformation");
    GDExtraInformation_init(this);
    return this;
}


void GDExtraInformation_setManipulatedType(GDExtraInformation* this, const char* type) {
        this->type = type;
}

