// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDMultipleInstructionMetadata.h"
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h"
#endif






void GDMultipleInstructionMetadata_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDMultipleInstructionMetadata_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDMultipleInstructionMetadata", nullptr);
    java_register_method("GDMultipleInstructionMetadata", "addParameter", (void*) GDMultipleInstructionMetadata_addParameter);
    java_register_method("GDMultipleInstructionMetadata", "addParameter(String|String|String|boolean|)", (void*) GDMultipleInstructionMetadata_addParameter);
    java_register_method("GDMultipleInstructionMetadata", "addParameter@5", (void*) GDMultipleInstructionMetadata_addParameter);
    java_register_method("GDMultipleInstructionMetadata", "useStandardParameters", (void*) GDMultipleInstructionMetadata_useStandardParameters);
    java_register_method("GDMultipleInstructionMetadata", "useStandardParameters(String|)", (void*) GDMultipleInstructionMetadata_useStandardParameters);
    java_register_method("GDMultipleInstructionMetadata", "useStandardParameters@2", (void*) GDMultipleInstructionMetadata_useStandardParameters);
}

static void GDMultipleInstructionMetadata_initFields(GDMultipleInstructionMetadata* this) {
    
    
    
}


void GDMultipleInstructionMetadata_init(GDMultipleInstructionMetadata* this, GDExpressionMetadata* expression, GDInstructionMetadata* conditionInstructionMetadata, GDInstructionMetadata* actionInstructionMetadata) {
    GDMultipleInstructionMetadata_register();
    GDMultipleInstructionMetadata_staticInit();
    GDMultipleInstructionMetadata_initFields(this);
        this->expression = expression;
        this->conditionInstructionMetadata = conditionInstructionMetadata;
        this->actionInstructionMetadata = actionInstructionMetadata;
}

GDMultipleInstructionMetadata* GDMultipleInstructionMetadata_new(GDExpressionMetadata* expression, GDInstructionMetadata* conditionInstructionMetadata, GDInstructionMetadata* actionInstructionMetadata) {
    GDMultipleInstructionMetadata* this = java_object_alloc(sizeof(GDMultipleInstructionMetadata), "GDMultipleInstructionMetadata");
    GDMultipleInstructionMetadata_init(this, expression, conditionInstructionMetadata, actionInstructionMetadata);
    return this;
}


GDMultipleInstructionMetadata* GDMultipleInstructionMetadata_addParameter(GDMultipleInstructionMetadata* this, const char* type, const char* label, const char* optionalObjectType, bool parameterIsOptional) {
        ({ void* c23_receiver = (void*) (this->expression); ((typeof(&GDExpressionMetadata_addParameter)) java_virtual_method(c23_receiver, "addParameter", "addParameter(String|String|String|boolean|)", (void*) &GDExpressionMetadata_addParameter))(c23_receiver, type, label, optionalObjectType, parameterIsOptional); });
        ({ void* c23_receiver = (void*) (this->conditionInstructionMetadata); ((typeof(&GDInstructionMetadata_addParameter)) java_virtual_method(c23_receiver, "addParameter", "addParameter(String|String|String|boolean|)", (void*) &GDInstructionMetadata_addParameter))(c23_receiver, type, label, optionalObjectType, parameterIsOptional); });
        ({ void* c23_receiver = (void*) (this->actionInstructionMetadata); ((typeof(&GDInstructionMetadata_addParameter)) java_virtual_method(c23_receiver, "addParameter", "addParameter(String|String|String|boolean|)", (void*) &GDInstructionMetadata_addParameter))(c23_receiver, type, label, optionalObjectType, parameterIsOptional); });
        return this;
}


GDMultipleInstructionMetadata* GDMultipleInstructionMetadata_useStandardParameters(GDMultipleInstructionMetadata* this, const char* type) {
        ({ void* c23_receiver = (void*) (this->conditionInstructionMetadata); ((typeof(&GDInstructionMetadata_useStandardRelationalOperatorParameters)) java_virtual_method(c23_receiver, "useStandardRelationalOperatorParameters", "useStandardRelationalOperatorParameters(String|)", (void*) &GDInstructionMetadata_useStandardRelationalOperatorParameters))(c23_receiver, type); });
        ({ void* c23_receiver = (void*) (this->actionInstructionMetadata); ((typeof(&GDInstructionMetadata_useStandardOperatorParameters)) java_virtual_method(c23_receiver, "useStandardOperatorParameters", "useStandardOperatorParameters(String|)", (void*) &GDInstructionMetadata_useStandardOperatorParameters))(c23_receiver, type); });
        return this;
}

