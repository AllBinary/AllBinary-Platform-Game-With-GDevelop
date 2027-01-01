// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDIde.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONException.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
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
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


JAVA_REFS_OF(GDIde, nullptr, JAVA_FIELD_OFFSET(GDIde, major), JAVA_FIELD_OFFSET(GDIde, minor), JAVA_FIELD_OFFSET(GDIde, build), JAVA_FIELD_OFFSET(GDIde, revision), JAVA_FIELD_OFFSET(GDIde, author), JAVA_FIELD_OFFSET(GDIde, packageName), JAVA_FIELD_OFFSET(GDIde, orientation), JAVA_FIELD_OFFSET(GDIde, folderProject), JAVA_FIELD_OFFSET(GDIde, latestCompilationDirectory), JAVA_FIELD_OFFSET(GDIde, platformSpecificAssets), JAVA_FIELD_OFFSET(GDIde, loadingScreen), JAVA_FIELD_OFFSET(GDIde, extensionProperties), JAVA_FIELD_OFFSET(GDIde, currentPlatformName), JAVA_FIELD_OFFSET(GDIde, platforms), JAVA_FIELD_OFFSET(GDIde, objectsGroups), JAVA_FIELD_OFFSET(GDIde, externalEvents), JAVA_FIELD_OFFSET(GDIde, eventsFunctionsExtensions), -1);



static void GDIde_staticInitBody(void) {
}

void GDIde_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.gdevelop.json.GDIde", GDIde_staticInitBody);
}

void GDIde_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDIde", nullptr);
    java_register_class_name("GDIde", "org.allbinary.gdevelop.json.GDIde");
    java_register_method("GDIde", "<new>", (void*) GDIde_new);
    java_register_method("GDIde", "load", (void*) GDIde_load);
    java_register_method("GDIde", "load(JSONObject|)", (void*) GDIde_load);
    java_register_method("GDIde", "load@2", (void*) GDIde_load);
    registered = true;
}

static void GDIde_initFields(GDIde* this) {
    
    
    
    
    J_S(J_SET(this->author, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)));
    J_S(J_SET(this->packageName, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)));
    J_S(J_SET(this->orientation, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)));
    
    J_S(J_SET(this->latestCompilationDirectory, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)));
    J_S(J_SET(this->platformSpecificAssets, J_LS(JSONObject_staticInit(), JSONObject_NULL_JSONOBJECT)));
    J_S(J_SET(this->loadingScreen, J_LS(JSONObject_staticInit(), JSONObject_NULL_JSONOBJECT)));
    J_S(J_SET(this->extensionProperties, J_LS(JSONArray_staticInit(), JSONArray_NULL_JSONARRAY)));
    J_S(J_SET(this->currentPlatformName, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)));
    J_S(J_SET(this->platforms, J_LS(JSONArray_staticInit(), JSONArray_NULL_JSONARRAY)));
    J_S(J_SET(this->objectsGroups, J_LS(JSONArray_staticInit(), JSONArray_NULL_JSONARRAY)));
    J_S(J_SET(this->externalEvents, J_LS(JSONArray_staticInit(), JSONArray_NULL_JSONARRAY)));
    J_S(J_SET(this->eventsFunctionsExtensions, J_LS(JSONArray_staticInit(), JSONArray_NULL_JSONARRAY)));
}

void GDIde_init(GDIde* this) {
    GDIde_register();
    GDIde_staticInit();
    GDIde_initFields(this);
}

GDIde* GDIde_new(void) {
    GDIde* this = JAVA_NEW(GDIde);
    GDIde_init(this);
    return this;
}


// throws JSONException
void GDIde_load(GDIde* this, JSONObject* gameAsConfiguration) {
        J_VAR(GDProjectStrings*, gdProjectStrings, J_X(GDProjectStrings_getInstance()));
        J_VAR(JSONObject*, versionJSONObject, J_X(({ void* c23_receiver = (void*) (gameAsConfiguration); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, J_F(gdProjectStrings->GD_VERSION)); })));
        J_S(J_SET(this->major, J_X(({ void* c23_receiver = (void*) (versionJSONObject); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(gdProjectStrings->MAJOR)); }))));
        J_S(J_SET(this->minor, J_X(({ void* c23_receiver = (void*) (versionJSONObject); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(gdProjectStrings->MINOR)); }))));
        J_S(J_SET(this->build, J_X(({ void* c23_receiver = (void*) (versionJSONObject); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(gdProjectStrings->BUILD)); }))));
        J_S(J_SET(this->revision, J_X(({ void* c23_receiver = (void*) (versionJSONObject); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(gdProjectStrings->REVISION)); }))));
        J_VAR(JSONObject*, propertiesJSONObject, J_X(({ void* c23_receiver = (void*) (gameAsConfiguration); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, J_F(gdProjectStrings->PROPERTIES)); })));
        J_S(J_SET(this->author, J_X(({ void* c23_receiver = (void*) (propertiesJSONObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->AUTHOR)); }))));
        J_S(J_SET(this->packageName, J_X(({ void* c23_receiver = (void*) (propertiesJSONObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->PACKAGE_NAME)); }))));
        J_S(J_SET(this->orientation, J_X(({ void* c23_receiver = (void*) (propertiesJSONObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->ORIENTATION)); }))));
        J_S(J_SET(this->folderProject, J_X(({ void* c23_receiver = (void*) (propertiesJSONObject); ((typeof(&JSONObject_getBoolean)) java_virtual_method(c23_receiver, "getBoolean", "getBoolean(String|)", (void*) &JSONObject_getBoolean))(c23_receiver, J_F(gdProjectStrings->FOLDER_PROJECT)); }))));
        J_S(J_SET(this->latestCompilationDirectory, J_X(({ void* c23_receiver = (void*) (propertiesJSONObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->LATEST_COMPILATION_DIRECTORY)); }))));
        J_S(J_SET(this->platformSpecificAssets, J_X(({ void* c23_receiver = (void*) (propertiesJSONObject); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, J_F(gdProjectStrings->PLATFORM_SPECIFIC_ASSETS)); }))));
        J_S(J_SET(this->loadingScreen, J_X(({ void* c23_receiver = (void*) (propertiesJSONObject); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, J_F(gdProjectStrings->LOADING_SCREEN)); }))));
        J_S(J_SET(this->extensionProperties, J_X((J_X(({ void* c23_receiver = (void*) (propertiesJSONObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->EXTENSION_PROPERTIES)); })) ? J_X(({ void* c23_receiver = (void*) (propertiesJSONObject); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->EXTENSION_PROPERTIES)); })) : J_LS(JSONArray_staticInit(), JSONArray_NULL_JSONARRAY)))));
        J_S(J_SET(this->currentPlatformName, J_X(({ void* c23_receiver = (void*) (propertiesJSONObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->CURRENT_PLATFORM)); }))));
        J_S(J_SET(this->platforms, J_X(({ void* c23_receiver = (void*) (propertiesJSONObject); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->PLATFORMS)); }))));
        J_S(J_SET(this->objectsGroups, J_X(({ void* c23_receiver = (void*) (gameAsConfiguration); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->OBJECT_GROUPS)); }))));
        J_S(J_SET(this->externalEvents, J_X(({ void* c23_receiver = (void*) (gameAsConfiguration); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->EXTERNAL_EVENTS)); }))));
        J_S(J_SET(this->eventsFunctionsExtensions, J_X(({ void* c23_receiver = (void*) (gameAsConfiguration); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->EVENTS_FUNCTIONS_EXTENSIONS)); }))));
}

