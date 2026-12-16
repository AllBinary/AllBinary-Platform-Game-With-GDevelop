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




void GDIde_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDIde_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDIde", nullptr);
    java_register_method("GDIde", "<new>", (void*) GDIde_new);
    java_register_method("GDIde", "load", (void*) GDIde_load);
    java_register_method("GDIde", "load(JSONObject|)", (void*) GDIde_load);
    java_register_method("GDIde", "load@2", (void*) GDIde_load);
}

static void GDIde_initFields(GDIde* this) {
    
    
    
    
    this->author = StringUtil_getInstance()->EMPTY_STRING;
    this->packageName = StringUtil_getInstance()->EMPTY_STRING;
    this->orientation = StringUtil_getInstance()->EMPTY_STRING;
    
    this->latestCompilationDirectory = StringUtil_getInstance()->EMPTY_STRING;
    this->platformSpecificAssets = (JSONObject_staticInit(), JSONObject_NULL_JSONOBJECT);
    this->loadingScreen = (JSONObject_staticInit(), JSONObject_NULL_JSONOBJECT);
    this->extensionProperties = (JSONArray_staticInit(), JSONArray_NULL_JSONARRAY);
    this->currentPlatformName = StringUtil_getInstance()->EMPTY_STRING;
    this->platforms = (JSONArray_staticInit(), JSONArray_NULL_JSONARRAY);
    this->objectsGroups = (JSONArray_staticInit(), JSONArray_NULL_JSONARRAY);
    this->externalEvents = (JSONArray_staticInit(), JSONArray_NULL_JSONARRAY);
    this->eventsFunctionsExtensions = (JSONArray_staticInit(), JSONArray_NULL_JSONARRAY);
}

void GDIde_init(GDIde* this) {
    GDIde_register();
    GDIde_staticInit();
    GDIde_initFields(this);
}

GDIde* GDIde_new(void) {
    GDIde* this = java_object_alloc(sizeof(GDIde), "GDIde");
    GDIde_init(this);
    return this;
}


// throws JSONException
void GDIde_load(GDIde* this, JSONObject* gameAsConfiguration) {
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        JSONObject* versionJSONObject = JSONObject_getJSONObject(gameAsConfiguration, gdProjectStrings->GD_VERSION);
        this->major = JSONObject_getInt(versionJSONObject, gdProjectStrings->MAJOR);
        this->minor = JSONObject_getInt(versionJSONObject, gdProjectStrings->MINOR);
        this->build = JSONObject_getInt(versionJSONObject, gdProjectStrings->BUILD);
        this->revision = JSONObject_getInt(versionJSONObject, gdProjectStrings->REVISION);
        JSONObject* propertiesJSONObject = JSONObject_getJSONObject(gameAsConfiguration, gdProjectStrings->PROPERTIES);
        this->author = JSONObject_getString(propertiesJSONObject, gdProjectStrings->AUTHOR);
        this->packageName = JSONObject_getString(propertiesJSONObject, gdProjectStrings->PACKAGE_NAME);
        this->orientation = JSONObject_getString(propertiesJSONObject, gdProjectStrings->ORIENTATION);
        this->folderProject = JSONObject_getBoolean(propertiesJSONObject, gdProjectStrings->FOLDER_PROJECT);
        this->latestCompilationDirectory = JSONObject_getString(propertiesJSONObject, gdProjectStrings->LATEST_COMPILATION_DIRECTORY);
        this->platformSpecificAssets = JSONObject_getJSONObject(propertiesJSONObject, gdProjectStrings->PLATFORM_SPECIFIC_ASSETS);
        this->loadingScreen = JSONObject_getJSONObject(propertiesJSONObject, gdProjectStrings->LOADING_SCREEN);
        this->extensionProperties = JSONObject_getJSONArray(propertiesJSONObject, gdProjectStrings->EXTENSION_PROPERTIES);
        this->currentPlatformName = JSONObject_getString(propertiesJSONObject, gdProjectStrings->CURRENT_PLATFORM);
        this->platforms = JSONObject_getJSONArray(propertiesJSONObject, gdProjectStrings->PLATFORMS);
        this->objectsGroups = JSONObject_getJSONArray(gameAsConfiguration, gdProjectStrings->OBJECT_GROUPS);
        this->externalEvents = JSONObject_getJSONArray(gameAsConfiguration, gdProjectStrings->EXTERNAL_EVENTS);
        this->eventsFunctionsExtensions = JSONObject_getJSONArray(gameAsConfiguration, gdProjectStrings->EVENTS_FUNCTIONS_EXTENSIONS);
}

