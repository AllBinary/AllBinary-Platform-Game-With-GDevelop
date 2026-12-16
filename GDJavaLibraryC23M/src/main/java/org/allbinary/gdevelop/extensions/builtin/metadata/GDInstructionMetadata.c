// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h"
#include "org/allbinary/string/CommonSeps.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


static const char* GDInstructionMetadata__PARAM_ = "_PARAM";
static const char* GDInstructionMetadata__OF_PARAM0__ = " of _PARAM0_ ";












void GDInstructionMetadata_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDInstructionMetadata_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDInstructionMetadata", nullptr);
    java_register_method("GDInstructionMetadata", "addParameter", (void*) GDInstructionMetadata_addParameter);
    java_register_method("GDInstructionMetadata", "addParameter(String|String|String|boolean|)", (void*) GDInstructionMetadata_addParameter);
    java_register_method("GDInstructionMetadata", "addParameter@5", (void*) GDInstructionMetadata_addParameter);
    java_register_method("GDInstructionMetadata", "addCodeOnlyParameter", (void*) GDInstructionMetadata_addCodeOnlyParameter);
    java_register_method("GDInstructionMetadata", "addCodeOnlyParameter(String|String|)", (void*) GDInstructionMetadata_addCodeOnlyParameter);
    java_register_method("GDInstructionMetadata", "addCodeOnlyParameter@3", (void*) GDInstructionMetadata_addCodeOnlyParameter);
    java_register_method("GDInstructionMetadata", "useStandardRelationalOperatorParameters", (void*) GDInstructionMetadata_useStandardRelationalOperatorParameters);
    java_register_method("GDInstructionMetadata", "useStandardRelationalOperatorParameters(String|)", (void*) GDInstructionMetadata_useStandardRelationalOperatorParameters);
    java_register_method("GDInstructionMetadata", "useStandardRelationalOperatorParameters@2", (void*) GDInstructionMetadata_useStandardRelationalOperatorParameters);
    java_register_method("GDInstructionMetadata", "setParameterLongDescription", (void*) GDInstructionMetadata_setParameterLongDescription);
    java_register_method("GDInstructionMetadata", "setParameterLongDescription(String|)", (void*) GDInstructionMetadata_setParameterLongDescription);
    java_register_method("GDInstructionMetadata", "setParameterLongDescription@2", (void*) GDInstructionMetadata_setParameterLongDescription);
    java_register_method("GDInstructionMetadata", "setDefaultValue", (void*) GDInstructionMetadata_setDefaultValue);
    java_register_method("GDInstructionMetadata", "setDefaultValue(String|)", (void*) GDInstructionMetadata_setDefaultValue);
    java_register_method("GDInstructionMetadata", "setDefaultValue@2", (void*) GDInstructionMetadata_setDefaultValue);
    java_register_method("GDInstructionMetadata", "setHidden", (void*) GDInstructionMetadata_setHidden);
    java_register_method("GDInstructionMetadata", "setHidden()", (void*) GDInstructionMetadata_setHidden);
    java_register_method("GDInstructionMetadata", "setHidden@1", (void*) GDInstructionMetadata_setHidden);
    java_register_method("GDInstructionMetadata", "useStandardOperatorParameters", (void*) GDInstructionMetadata_useStandardOperatorParameters);
    java_register_method("GDInstructionMetadata", "useStandardOperatorParameters(String|)", (void*) GDInstructionMetadata_useStandardOperatorParameters);
    java_register_method("GDInstructionMetadata", "useStandardOperatorParameters@2", (void*) GDInstructionMetadata_useStandardOperatorParameters);
    java_register_method("GDInstructionMetadata", "markAsSimple", (void*) GDInstructionMetadata_markAsSimple);
    java_register_method("GDInstructionMetadata", "markAsSimple()", (void*) GDInstructionMetadata_markAsSimple);
    java_register_method("GDInstructionMetadata", "markAsSimple@1", (void*) GDInstructionMetadata_markAsSimple);
    java_register_method("GDInstructionMetadata", "markAsAdvanced", (void*) GDInstructionMetadata_markAsAdvanced);
    java_register_method("GDInstructionMetadata", "markAsAdvanced()", (void*) GDInstructionMetadata_markAsAdvanced);
    java_register_method("GDInstructionMetadata", "markAsAdvanced@1", (void*) GDInstructionMetadata_markAsAdvanced);
    java_register_method("GDInstructionMetadata", "markAsComplex", (void*) GDInstructionMetadata_markAsComplex);
    java_register_method("GDInstructionMetadata", "markAsComplex()", (void*) GDInstructionMetadata_markAsComplex);
    java_register_method("GDInstructionMetadata", "markAsComplex@1", (void*) GDInstructionMetadata_markAsComplex);
}

static void GDInstructionMetadata_initFields(GDInstructionMetadata* this) {
    this->parameterFactory = GDParameterFactory_getInstance();
    this->commonSeps = CommonSeps_getInstance();
    this->stringUtil = StringUtil_getInstance();
    
    
    
    
    
    
    
    
    
    
    
    
    
    this->codeExtraInformation = GDExtraInformation_new();
    this->parameterList = BasicArrayListD_new();
    
    this->usageComplexity = 5;
}


void GDInstructionMetadata_init(GDInstructionMetadata* this, const char* extensionNamespace, const char* name, const char* fullname, const char* description, const char* sentence, const char* group, const char* icon, const char* smallIcon) {
    GDInstructionMetadata_register();
    GDInstructionMetadata_staticInit();
    GDInstructionMetadata_initFields(this);
        this->extensionNamespace = extensionNamespace;
        this->name = name;
        this->fullname = fullname;
        this->description = description;
        this->sentence = sentence;
        this->group = group;
        this->icon = icon;
        this->smallIcon = smallIcon;
        this->helpPath = this->stringUtil->EMPTY_STRING;
        this->canHaveSubInstructions = false;
        this->hidden = false;
        this->isPrivate = false;
        this->objectInstruction = false;
        this->behaviorInstruction = false;
}

GDInstructionMetadata* GDInstructionMetadata_new(const char* extensionNamespace, const char* name, const char* fullname, const char* description, const char* sentence, const char* group, const char* icon, const char* smallIcon) {
    GDInstructionMetadata* this = java_object_alloc(sizeof(GDInstructionMetadata), "GDInstructionMetadata");
    GDInstructionMetadata_init(this, extensionNamespace, name, fullname, description, sentence, group, icon, smallIcon);
    return this;
}


GDInstructionMetadata* GDInstructionMetadata_addParameter(GDInstructionMetadata* this, const char* type, const char* description, const char* optionalObjectType, bool parameterIsOptional) {
        const char* supplementaryInformation = ((({ void* c23_receiver = (void*) (this->parameterFactory); ((typeof(&GDParameterFactory_isObject)) java_virtual_method(c23_receiver, "isObject", "isObject(String|)", (void*) &GDParameterFactory_isObject))(c23_receiver, type); }) || ({ void* c23_receiver = (void*) (this->parameterFactory); ((typeof(&GDParameterFactory_isBehavior)) java_virtual_method(c23_receiver, "isBehavior", "isBehavior(String|)", (void*) &GDParameterFactory_isBehavior))(c23_receiver, type); })) ? (((optionalObjectType[0] == '\0') ? this->stringUtil->EMPTY_STRING : java_concat(this->extensionNamespace, optionalObjectType))) : optionalObjectType);
        GDParameterMetadata* parameterMetadata = GDParameterMetadata_new(type, supplementaryInformation, parameterIsOptional, description, false);
        ({ void* c23_receiver = (void*) (this->parameterList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, parameterMetadata); });
        return this;
}


GDInstructionMetadata* GDInstructionMetadata_addCodeOnlyParameter(GDInstructionMetadata* this, const char* type, const char* supplementaryInformation) {
        GDParameterMetadata* parameterMetadata = GDParameterMetadata_new(type, supplementaryInformation, false, this->stringUtil->EMPTY_STRING, false);
        ({ void* c23_receiver = (void*) (this->parameterList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, parameterMetadata); });
        return this;
}


GDInstructionMetadata* GDInstructionMetadata_useStandardRelationalOperatorParameters(GDInstructionMetadata* this, const char* type) {
        ({ void* c23_receiver = (void*) (this->codeExtraInformation); ((typeof(&GDExtraInformation_setManipulatedType)) java_virtual_method(c23_receiver, "setManipulatedType", "setManipulatedType(String|)", (void*) &GDExtraInformation_setManipulatedType))(c23_receiver, type); });
        ((typeof(&GDInstructionMetadata_addParameter)) java_virtual_method(this, "addParameter", "addParameter(String|String|String|boolean|)", (void*) &GDInstructionMetadata_addParameter))(this, this->parameterFactory->RELATIONAL_OPERATOR, "Sign of the test", StringUtil_getInstance()->NULL_STRING, false);
        ((typeof(&GDInstructionMetadata_addParameter)) java_virtual_method(this, "addParameter", "addParameter(String|String|String|boolean|)", (void*) &GDInstructionMetadata_addParameter))(this, (type == this->parameterFactory->NUMBER ? this->parameterFactory->EXPRESSION : type), "Value to compare", StringUtil_getInstance()->NULL_STRING, false);
        int32_t operatorParamIndex = ({ void* c23_receiver = (void*) (this->parameterList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) - 2;
        int32_t valueParamIndex = ({ void* c23_receiver = (void*) (this->parameterList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) - 1;
        if (this->objectInstruction || this->behaviorInstruction) {
            StringBuilder* stringBuilder = StringBuilder_new();
            StringBuilder_append(stringBuilder, this->sentence);
            StringBuilder_append(stringBuilder, GDInstructionMetadata__OF_PARAM0__);
            StringBuilder_append(stringBuilder, GDInstructionMetadata__PARAM_);
            StringBuilder_append(stringBuilder, operatorParamIndex);
            StringBuilder_append(stringBuilder, this->commonSeps->UNDERSCORE);
            StringBuilder_append(stringBuilder, this->commonSeps->SPACE);
            StringBuilder_append(stringBuilder, GDInstructionMetadata__PARAM_);
            StringBuilder_append(stringBuilder, valueParamIndex);
            StringBuilder_append(stringBuilder, this->commonSeps->UNDERSCORE);
            this->sentence = java_string_of(stringBuilder);
        } else {
            StringBuilder* stringBuilder = StringBuilder_new();
            StringBuilder_append(stringBuilder, this->sentence);
            StringBuilder_append(stringBuilder, this->commonSeps->SPACE);
            StringBuilder_append(stringBuilder, GDInstructionMetadata__PARAM_);
            StringBuilder_append(stringBuilder, operatorParamIndex);
            StringBuilder_append(stringBuilder, this->commonSeps->UNDERSCORE);
            StringBuilder_append(stringBuilder, this->commonSeps->SPACE);
            StringBuilder_append(stringBuilder, GDInstructionMetadata__PARAM_);
            StringBuilder_append(stringBuilder, valueParamIndex);
            StringBuilder_append(stringBuilder, this->commonSeps->UNDERSCORE);
            this->sentence = java_string_of(stringBuilder);
        }
        return this;
}


GDInstructionMetadata* GDInstructionMetadata_setParameterLongDescription(GDInstructionMetadata* this, const char* longDescription) {
        if (({ void* c23_receiver = (void*) (this->parameterList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) > 0) {
            GDParameterMetadata* gdParameterMetadata = ((GDParameterMetadata*) ({ void* c23_receiver = (void*) (this->parameterList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, ({ void* c23_receiver = (void*) (this->parameterList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) - 1); }));
            ({ void* c23_receiver = (void*) (gdParameterMetadata); ((typeof(&GDParameterMetadata_setLongDescription)) java_virtual_method(c23_receiver, "setLongDescription", "setLongDescription(String|)", (void*) &GDParameterMetadata_setLongDescription))(c23_receiver, longDescription); });
        }
        return this;
}


GDInstructionMetadata* GDInstructionMetadata_setDefaultValue(GDInstructionMetadata* this, const char* defaultValue) {
        if (({ void* c23_receiver = (void*) (this->parameterList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) > 0) {
            GDParameterMetadata* gdParameterMetadata = ((GDParameterMetadata*) ({ void* c23_receiver = (void*) (this->parameterList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, ({ void* c23_receiver = (void*) (this->parameterList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) - 1); }));
            ({ void* c23_receiver = (void*) (gdParameterMetadata); ((typeof(&GDParameterMetadata_setDefaultValue)) java_virtual_method(c23_receiver, "setDefaultValue", "setDefaultValue(String|)", (void*) &GDParameterMetadata_setDefaultValue))(c23_receiver, defaultValue); });
        }
        return this;
}


GDInstructionMetadata* GDInstructionMetadata_setHidden(GDInstructionMetadata* this) {
        this->hidden = true;
        return this;
}


GDInstructionMetadata* GDInstructionMetadata_useStandardOperatorParameters(GDInstructionMetadata* this, const char* type) {
        ({ void* c23_receiver = (void*) (this->codeExtraInformation); ((typeof(&GDExtraInformation_setManipulatedType)) java_virtual_method(c23_receiver, "setManipulatedType", "setManipulatedType(String|)", (void*) &GDExtraInformation_setManipulatedType))(c23_receiver, type); });
        ((typeof(&GDInstructionMetadata_addParameter)) java_virtual_method(this, "addParameter", "addParameter(String|String|String|boolean|)", (void*) &GDInstructionMetadata_addParameter))(this, this->parameterFactory->OPERATOR, "Modification's sign", StringUtil_getInstance()->NULL_STRING, false);
        ((typeof(&GDInstructionMetadata_addParameter)) java_virtual_method(this, "addParameter", "addParameter(String|String|String|boolean|)", (void*) &GDInstructionMetadata_addParameter))(this, (type == this->parameterFactory->NUMBER ? this->parameterFactory->EXPRESSION : type), "Value", StringUtil_getInstance()->NULL_STRING, false);
        int32_t operatorParamIndex = ({ void* c23_receiver = (void*) (this->parameterList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) - 2;
        int32_t valueParamIndex = ({ void* c23_receiver = (void*) (this->parameterList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) - 1;
        if (this->objectInstruction || this->behaviorInstruction) {
            StringBuilder* stringBuilder = StringBuilder_new();
            StringBuilder_append(stringBuilder, "Change ");
            StringBuilder_append(stringBuilder, this->sentence);
            StringBuilder_append(stringBuilder, " of _PARAM0_: ");
            StringBuilder_append(stringBuilder, GDInstructionMetadata__PARAM_);
            StringBuilder_append(stringBuilder, operatorParamIndex);
            StringBuilder_append(stringBuilder, this->commonSeps->UNDERSCORE);
            StringBuilder_append(stringBuilder, this->commonSeps->SPACE);
            StringBuilder_append(stringBuilder, GDInstructionMetadata__PARAM_);
            StringBuilder_append(stringBuilder, valueParamIndex);
            StringBuilder_append(stringBuilder, this->commonSeps->UNDERSCORE);
            this->sentence = java_string_of(stringBuilder);
        } else {
            StringBuilder* stringBuilder = StringBuilder_new();
            StringBuilder_append(stringBuilder, "Change ");
            StringBuilder_append(stringBuilder, this->sentence);
            StringBuilder_append(stringBuilder, ": ");
            StringBuilder_append(stringBuilder, GDInstructionMetadata__PARAM_);
            StringBuilder_append(stringBuilder, operatorParamIndex);
            StringBuilder_append(stringBuilder, this->commonSeps->UNDERSCORE);
            StringBuilder_append(stringBuilder, this->commonSeps->SPACE);
            StringBuilder_append(stringBuilder, GDInstructionMetadata__PARAM_);
            StringBuilder_append(stringBuilder, valueParamIndex);
            StringBuilder_append(stringBuilder, this->commonSeps->UNDERSCORE);
            this->sentence = java_string_of(stringBuilder);
        }
        return this;
}


GDInstructionMetadata* GDInstructionMetadata_markAsSimple(GDInstructionMetadata* this) {
        this->usageComplexity = 2;
        return this;
}


GDInstructionMetadata* GDInstructionMetadata_markAsAdvanced(GDInstructionMetadata* this) {
        this->usageComplexity = 7;
        return this;
}


GDInstructionMetadata* GDInstructionMetadata_markAsComplex(GDInstructionMetadata* this) {
        this->usageComplexity = 9;
        return this;
}

