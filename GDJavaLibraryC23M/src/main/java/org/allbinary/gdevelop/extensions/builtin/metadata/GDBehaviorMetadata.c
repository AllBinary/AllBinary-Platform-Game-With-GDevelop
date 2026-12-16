// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.h"
#include "org/allbinary/gdevelop/extensions/GDPlatformExtension.h"
#include "org/allbinary/gdevelop/project/GDProjectBehavior.h"
#include "org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.h"
#include "org/allbinary/string/CommonSeps.h"
#include "org/allbinary/util/ABHashMap.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDMultipleInstructionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDMultipleInstructionMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/GDPlatformExtension.h")
#include "org/allbinary/gdevelop/extensions/GDPlatformExtension.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/GDPlatformExtension.h")
#include "org/allbinary/gdevelop/extensions/GDPlatformExtension.h"
#endif


static const char* GDBehaviorMetadata_RETURN_ = "Return ";
static const char* GDBehaviorMetadata_COMPARE_ = "Compare ";









static const char* GDBehaviorMetadata_getName(GDBehaviorMetadata* this);

void GDBehaviorMetadata_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDBehaviorMetadata_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDBehaviorMetadata", nullptr);
    java_register_method("GDBehaviorMetadata", "addCondition", (void*) GDBehaviorMetadata_addCondition);
    java_register_method("GDBehaviorMetadata", "addCondition(String|String|String|String|String|String|String|)", (void*) GDBehaviorMetadata_addCondition);
    java_register_method("GDBehaviorMetadata", "addCondition@8", (void*) GDBehaviorMetadata_addCondition);
    java_register_method("GDBehaviorMetadata", "addAction", (void*) GDBehaviorMetadata_addAction);
    java_register_method("GDBehaviorMetadata", "addAction(String|String|String|String|String|String|String|)", (void*) GDBehaviorMetadata_addAction);
    java_register_method("GDBehaviorMetadata", "addAction@8", (void*) GDBehaviorMetadata_addAction);
    java_register_method("GDBehaviorMetadata", "addScopedCondition", (void*) GDBehaviorMetadata_addScopedCondition);
    java_register_method("GDBehaviorMetadata", "addScopedCondition(String|String|String|String|String|String|String|)", (void*) GDBehaviorMetadata_addScopedCondition);
    java_register_method("GDBehaviorMetadata", "addScopedCondition@8", (void*) GDBehaviorMetadata_addScopedCondition);
    java_register_method("GDBehaviorMetadata", "addScopedAction", (void*) GDBehaviorMetadata_addScopedAction);
    java_register_method("GDBehaviorMetadata", "addScopedAction(String|String|String|String|String|String|String|)", (void*) GDBehaviorMetadata_addScopedAction);
    java_register_method("GDBehaviorMetadata", "addScopedAction@8", (void*) GDBehaviorMetadata_addScopedAction);
    java_register_method("GDBehaviorMetadata", "addExpression", (void*) GDBehaviorMetadata_addExpression);
    java_register_method("GDBehaviorMetadata", "addExpression(String|String|String|String|String|)", (void*) GDBehaviorMetadata_addExpression);
    java_register_method("GDBehaviorMetadata", "addExpression@6", (void*) GDBehaviorMetadata_addExpression);
    java_register_method("GDBehaviorMetadata", "addStrExpression", (void*) GDBehaviorMetadata_addStrExpression);
    java_register_method("GDBehaviorMetadata", "addStrExpression(String|String|String|String|String|)", (void*) GDBehaviorMetadata_addStrExpression);
    java_register_method("GDBehaviorMetadata", "addStrExpression@6", (void*) GDBehaviorMetadata_addStrExpression);
    java_register_method("GDBehaviorMetadata", "addExpressionAndConditionAndAction", (void*) GDBehaviorMetadata_addExpressionAndConditionAndAction);
    java_register_method("GDBehaviorMetadata", "addExpressionAndConditionAndAction(String|String|String|String|String|String|String|)", (void*) GDBehaviorMetadata_addExpressionAndConditionAndAction);
    java_register_method("GDBehaviorMetadata", "addExpressionAndConditionAndAction@8", (void*) GDBehaviorMetadata_addExpressionAndConditionAndAction);
    java_register_method("GDBehaviorMetadata", "getName", (void*) GDBehaviorMetadata_getName);
    java_register_method("GDBehaviorMetadata", "getName()", (void*) GDBehaviorMetadata_getName);
    java_register_method("GDBehaviorMetadata", "getName@1", (void*) GDBehaviorMetadata_getName);
}

static void GDBehaviorMetadata_initFields(GDBehaviorMetadata* this) {
    this->commonSeps = CommonSeps_getInstance();
    this->parameterFactory = GDParameterFactory_getInstance();
    
    
    
    
    
    
    
    
    
    
    this->conditionInstructionMetadataList = BasicArrayListD_new();
    this->actionInstructionMetadataList = BasicArrayListD_new();
    this->nameToConditionInstructionMetadataMap = ABHashMap_new();
    this->nameToActionInstructionMetadataMap = ABHashMap_new();
    this->nameToExpressionMetadataMap = ABHashMap_new();
    this->nameToStrExpressionMetadataMap = ABHashMap_new();
}


void GDBehaviorMetadata_init(GDBehaviorMetadata* this, const char* extensionNamespace, const char* name, const char* fullname, const char* defaultName, const char* description, const char* group, const char* icon24x24, const char* className, GDProjectBehavior* behavior, GDProjectBehaviorsSharedData* behaviorsSharedData) {
    GDBehaviorMetadata_register();
    GDBehaviorMetadata_staticInit();
    GDBehaviorMetadata_initFields(this);
        this->extensionNamespace = extensionNamespace;
        this->aname = name;
        this->fullname = fullname;
        this->defaultName = defaultName;
        this->description = description;
        this->group = group;
        this->icon24x24 = icon24x24;
        this->className = className;
        this->behavior = behavior;
        this->behaviorsSharedData = behaviorsSharedData;
}

GDBehaviorMetadata* GDBehaviorMetadata_new(const char* extensionNamespace, const char* name, const char* fullname, const char* defaultName, const char* description, const char* group, const char* icon24x24, const char* className, GDProjectBehavior* behavior, GDProjectBehaviorsSharedData* behaviorsSharedData) {
    GDBehaviorMetadata* this = java_object_alloc(sizeof(GDBehaviorMetadata), "GDBehaviorMetadata");
    GDBehaviorMetadata_init(this, extensionNamespace, name, fullname, defaultName, description, group, icon24x24, className, behavior, behaviorsSharedData);
    return this;
}


GDInstructionMetadata* GDBehaviorMetadata_addCondition(GDBehaviorMetadata* this, const char* name, const char* fullname, const char* description, const char* sentence, const char* group, const char* icon, const char* smallicon) {
        const char* nameWithNamespace = ((this->extensionNamespace[0] == '\0') ? name : java_concat(this->extensionNamespace, name));
        GDInstructionMetadata* instructionMetadata = GDInstructionMetadata_new(this->extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        ({ void* c23_receiver = (void*) (this->conditionInstructionMetadataList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, instructionMetadata); });
        return instructionMetadata;
}


GDInstructionMetadata* GDBehaviorMetadata_addAction(GDBehaviorMetadata* this, const char* name, const char* fullname, const char* description, const char* sentence, const char* group, const char* icon, const char* smallicon) {
        const char* nameWithNamespace = ((this->extensionNamespace[0] == '\0') ? name : java_concat(this->extensionNamespace, name));
        GDInstructionMetadata* instructionMetadata = GDInstructionMetadata_new(this->extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        ({ void* c23_receiver = (void*) (this->actionInstructionMetadataList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, instructionMetadata); });
        return instructionMetadata;
}


GDInstructionMetadata* GDBehaviorMetadata_addScopedCondition(GDBehaviorMetadata* this, const char* name, const char* fullname, const char* description, const char* sentence, const char* group, const char* icon, const char* smallicon) {
        const char* nameWithNamespace = java_string_of(StringBuilder_append(StringBuilder_append(StringBuilder_append(StringBuilder_new(), GDBehaviorMetadata_getName(this)), GDPlatformExtension_getInstance()->NAMESPACE_SEP), name));
        GDInstructionMetadata* instructionMetadata = GDInstructionMetadata_new(this->extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        HashMap_put(this->nameToConditionInstructionMetadataMap, nameWithNamespace, instructionMetadata);
        return instructionMetadata;
}


GDInstructionMetadata* GDBehaviorMetadata_addScopedAction(GDBehaviorMetadata* this, const char* name, const char* fullname, const char* description, const char* sentence, const char* group, const char* icon, const char* smallicon) {
        const char* nameWithNamespace = java_string_of(StringBuilder_append(StringBuilder_append(StringBuilder_append(StringBuilder_new(), GDBehaviorMetadata_getName(this)), GDPlatformExtension_getInstance()->NAMESPACE_SEP), name));
        GDInstructionMetadata* instructionMetadata = GDInstructionMetadata_new(this->extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon);
        HashMap_put(this->nameToActionInstructionMetadataMap, nameWithNamespace, instructionMetadata);
        return instructionMetadata;
}


GDExpressionMetadata* GDBehaviorMetadata_addExpression(GDBehaviorMetadata* this, const char* name, const char* fullname, const char* description, const char* group, const char* smallicon) {
        GDExpressionMetadata* expressionMetadata = GDExpressionMetadata_new(this->parameterFactory->NUMBER, this->extensionNamespace, name, fullname, description, group, smallicon);
        HashMap_put(this->nameToExpressionMetadataMap, name, expressionMetadata);
        return expressionMetadata;
}


GDExpressionMetadata* GDBehaviorMetadata_addStrExpression(GDBehaviorMetadata* this, const char* name, const char* fullname, const char* description, const char* group, const char* smallicon) {
        GDExpressionMetadata* expressionMetadata = GDExpressionMetadata_new(this->parameterFactory->STRING, this->extensionNamespace, name, fullname, description, group, smallicon);
        HashMap_put(this->nameToStrExpressionMetadataMap, name, expressionMetadata);
        return expressionMetadata;
}


GDMultipleInstructionMetadata* GDBehaviorMetadata_addExpressionAndConditionAndAction(GDBehaviorMetadata* this, const char* type, const char* name, const char* fullname, const char* descriptionSubject, const char* sentenceName, const char* group, const char* icon) {
        GDExpressionMetadata* expression = ((type == this->parameterFactory->NUMBER) ? ((typeof(&GDBehaviorMetadata_addExpression)) java_virtual_method(this, "addExpression", "addExpression(String|String|String|String|String|)", (void*) &GDBehaviorMetadata_addExpression))(this, name, fullname, java_string_of(StringBuilder_append(StringBuilder_append(StringBuilder_append(StringBuilder_new(), GDBehaviorMetadata_RETURN_), descriptionSubject), this->commonSeps->PERIOD)), group, icon) : ((typeof(&GDBehaviorMetadata_addStrExpression)) java_virtual_method(this, "addStrExpression", "addStrExpression(String|String|String|String|String|)", (void*) &GDBehaviorMetadata_addStrExpression))(this, name, fullname, java_string_of(StringBuilder_append(StringBuilder_append(StringBuilder_append(StringBuilder_new(), GDBehaviorMetadata_RETURN_), descriptionSubject), this->commonSeps->PERIOD)), group, icon));
        GDInstructionMetadata* conditionInstructionMetadata = ((typeof(&GDBehaviorMetadata_addScopedCondition)) java_virtual_method(this, "addScopedCondition", "addScopedCondition(String|String|String|String|String|String|String|)", (void*) &GDBehaviorMetadata_addScopedCondition))(this, name, fullname, java_string_of(StringBuilder_append(StringBuilder_append(StringBuilder_append(StringBuilder_new(), GDBehaviorMetadata_COMPARE_), descriptionSubject), this->commonSeps->PERIOD)), sentenceName, group, icon, icon);
        GDInstructionMetadata* actionInstructionMetadata = ((typeof(&GDBehaviorMetadata_addScopedAction)) java_virtual_method(this, "addScopedAction", "addScopedAction(String|String|String|String|String|String|String|)", (void*) &GDBehaviorMetadata_addScopedAction))(this, java_concat("Set", name), fullname, java_string_of(StringBuilder_append(StringBuilder_append(StringBuilder_append(StringBuilder_new(), GDBehaviorMetadata_COMPARE_), descriptionSubject), this->commonSeps->PERIOD)), sentenceName, group, icon, icon);
        return GDMultipleInstructionMetadata_new(expression, conditionInstructionMetadata, actionInstructionMetadata);
}


static const char* GDBehaviorMetadata_getName(GDBehaviorMetadata* this) {
        return this->behavior->type;
}

