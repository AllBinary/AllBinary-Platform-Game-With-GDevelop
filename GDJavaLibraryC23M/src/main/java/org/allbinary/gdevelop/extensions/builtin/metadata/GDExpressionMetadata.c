// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif







void GDExpressionMetadata_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDExpressionMetadata_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDExpressionMetadata", nullptr);
    java_register_method("GDExpressionMetadata", "addParameter", (void*) GDExpressionMetadata_addParameter);
    java_register_method("GDExpressionMetadata", "addParameter(String|String|String|boolean|)", (void*) GDExpressionMetadata_addParameter);
    java_register_method("GDExpressionMetadata", "addParameter@5", (void*) GDExpressionMetadata_addParameter);
    java_register_method("GDExpressionMetadata", "addCodeOnlyParameter", (void*) GDExpressionMetadata_addCodeOnlyParameter);
    java_register_method("GDExpressionMetadata", "addCodeOnlyParameter(String|String|)", (void*) GDExpressionMetadata_addCodeOnlyParameter);
    java_register_method("GDExpressionMetadata", "addCodeOnlyParameter@3", (void*) GDExpressionMetadata_addCodeOnlyParameter);
    java_register_method("GDExpressionMetadata", "setHidden", (void*) GDExpressionMetadata_setHidden);
    java_register_method("GDExpressionMetadata", "setHidden()", (void*) GDExpressionMetadata_setHidden);
    java_register_method("GDExpressionMetadata", "setHidden@1", (void*) GDExpressionMetadata_setHidden);
}

static void GDExpressionMetadata_initFields(GDExpressionMetadata* this) {
    this->stringUtil = StringUtil_getInstance();
    this->parameterFactory = GDParameterFactory_getInstance();
    
    
    
    
    
    
    
    this->parameterMetadataList = BasicArrayListD_new();
    
    this->helpPath = StringUtil_getInstance()->EMPTY_STRING;
}


void GDExpressionMetadata_init(GDExpressionMetadata* this, const char* returnType, const char* extensionNamespace, const char* name, const char* fullname, const char* description, const char* group, const char* smallicon) {
    GDExpressionMetadata_register();
    GDExpressionMetadata_staticInit();
    GDExpressionMetadata_initFields(this);
        this->returnType = returnType;
        this->extensionNamespace = extensionNamespace;
        this->fullname = fullname;
        this->description = description;
        this->group = group;
        this->shown = true;
        this->smallIconFilename = smallicon;
        this->isPrivate = false;
}

GDExpressionMetadata* GDExpressionMetadata_new(const char* returnType, const char* extensionNamespace, const char* name, const char* fullname, const char* description, const char* group, const char* smallicon) {
    GDExpressionMetadata* this = java_object_alloc(sizeof(GDExpressionMetadata), "GDExpressionMetadata");
    GDExpressionMetadata_init(this, returnType, extensionNamespace, name, fullname, description, group, smallicon);
    return this;
}


GDExpressionMetadata* GDExpressionMetadata_addParameter(GDExpressionMetadata* this, const char* type, const char* description, const char* optionalObjectType, bool parameterIsOptional) {
        const char* supplementaryInformation = ((({ void* c23_receiver = (void*) (this->parameterFactory); ((typeof(&GDParameterFactory_isObject)) java_virtual_method(c23_receiver, "isObject", "isObject(String|)", (void*) &GDParameterFactory_isObject))(c23_receiver, type); }) || ({ void* c23_receiver = (void*) (this->parameterFactory); ((typeof(&GDParameterFactory_isBehavior)) java_virtual_method(c23_receiver, "isBehavior", "isBehavior(String|)", (void*) &GDParameterFactory_isBehavior))(c23_receiver, type); })) ? (((optionalObjectType[0] == '\0') ? this->stringUtil->EMPTY_STRING : java_concat(this->extensionNamespace, optionalObjectType))) : optionalObjectType);
        GDParameterMetadata* parameterMetadata = GDParameterMetadata_new(type, supplementaryInformation, parameterIsOptional, description, false);
        ({ void* c23_receiver = (void*) (this->parameterMetadataList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, parameterMetadata); });
        return this;
}


GDExpressionMetadata* GDExpressionMetadata_addCodeOnlyParameter(GDExpressionMetadata* this, const char* type, const char* supplementaryInformation) {
        GDParameterMetadata* parameterMetadata = GDParameterMetadata_new(type, supplementaryInformation, false, this->stringUtil->EMPTY_STRING, true);
        ({ void* c23_receiver = (void*) (this->parameterMetadataList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, parameterMetadata); });
        return this;
}


GDExpressionMetadata* GDExpressionMetadata_setHidden(GDExpressionMetadata* this) {
        this->shown = false;
        return this;
}

