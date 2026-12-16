// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDProject.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/graphics/RectangleFactory.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONException.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDIde.h")
#include "org/allbinary/gdevelop/json/GDIde.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDResourcesManager.h")
#include "org/allbinary/gdevelop/json/GDResourcesManager.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDObjectFactory.h")
#include "org/allbinary/gdevelop/json/GDObjectFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDLayout.h")
#include "org/allbinary/gdevelop/json/GDLayout.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDExternalLayout.h")
#include "org/allbinary/gdevelop/json/GDExternalLayout.h"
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
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/graphics/PointFactory.h")
#include "org/allbinary/graphics/PointFactory.h"
#endif




void GDProject_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDProject_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDProject", nullptr);
    java_register_method("GDProject", "<new>", (void*) GDProject_new);
    java_register_method("GDProject", "load", (void*) GDProject_load);
    java_register_method("GDProject", "load(JSONObject|)", (void*) GDProject_load);
    java_register_method("GDProject", "load@2", (void*) GDProject_load);
}

static void GDProject_initFields(GDProject* this) {
    this->logUtil = LogUtil_getInstance();
    this->LOAD = "load";
    this->OBJECTS = "GDObjects: ";
    this->VARIABLES = "GDVariables: ";
    this->LAYOUTS = "GDLayouts: ";
    this->EXTERNAL_LAYOUT = "GDExternalLayouts: ";
    this->gdIde = GDIde_new();
    this->packageName = StringUtil_getInstance()->EMPTY_STRING;
    this->name = StringUtil_getInstance()->EMPTY_STRING;
    this->version = StringUtil_getInstance()->EMPTY_STRING;
    this->gameResolutionSize = (RectangleFactory_staticInit(), RectangleFactory_SINGLETON);
    
    
    
    this->scaleMode = StringUtil_getInstance()->EMPTY_STRING;
    
    this->sizeOnStartupMode = StringUtil_getInstance()->EMPTY_STRING;
    this->projectUuid = StringUtil_getInstance()->EMPTY_STRING;
    this->resourcesManager = (GDResourcesManager_staticInit(), GDResourcesManager_NULL_GDRESOURCEMANAGER);
    this->objectList = BasicArrayListD_new();
    this->variableList = BasicArrayListD_new();
    this->layoutList = BasicArrayListD_new();
    this->externalLayoutList = BasicArrayListD_new();
}

void GDProject_init(GDProject* this) {
    GDProject_register();
    GDProject_staticInit();
    GDProject_initFields(this);
}

GDProject* GDProject_new(void) {
    GDProject* this = java_object_alloc(sizeof(GDProject), "GDProject");
    GDProject_init(this);
    return this;
}


// throws JSONException
void GDProject_load(GDProject* this, JSONObject* gameAsConfiguration) {
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        ({ void* c23_receiver = (void*) (this->gdIde); ((typeof(&GDIde_load)) java_virtual_method(c23_receiver, "load", "load(JSONObject|)", (void*) &GDIde_load))(c23_receiver, gameAsConfiguration); });
        JSONObject* properties = JSONObject_getJSONObject(gameAsConfiguration, gdProjectStrings->PROPERTIES);
        this->packageName = JSONObject_getString(properties, gdProjectStrings->PACKAGE_NAME);
        this->name = JSONObject_getString(properties, gdProjectStrings->NAME);
        this->version = JSONObject_getString(properties, gdProjectStrings->VERSION);
        int32_t width = JSONObject_getInt(properties, gdProjectStrings->WINDOW_WIDTH);
        int32_t height = JSONObject_getInt(properties, gdProjectStrings->WINDOW_HEIGHT);
        this->gameResolutionSize = Rectangle_new(PointFactory_getInstance()->ZERO_ZERO, width, height);
        this->maxFPS = JSONObject_getInt(properties, gdProjectStrings->MAX_FPS);
        this->minFPS = JSONObject_getInt(properties, gdProjectStrings->MIN_FPS);
        this->verticalSyncActivatedByDefault = JSONObject_getBoolean(properties, gdProjectStrings->VERTICAL_SYNC);
        this->scaleMode = JSONObject_getString(properties, gdProjectStrings->SCALE_MODE);
        this->adaptGameResolutionAtRuntime = JSONObject_getBoolean(properties, gdProjectStrings->ADAPT_GAME_RESOLUTION_AT_RUNTIME);
        this->sizeOnStartupMode = JSONObject_getString(properties, gdProjectStrings->SIZE_ON_STARTUP_MODE);
        this->projectUuid = JSONObject_getString(properties, gdProjectStrings->PROJECT_UUID);
        JSONObject* resourceJSONObject = JSONObject_getJSONObject(gameAsConfiguration, gdProjectStrings->RESOURCES);
        this->resourcesManager = GDResourcesManager_new(resourceJSONObject);
        GDObjectFactory* objectFactory = GDObjectFactory_getInstance();
        JSONArray* objectJSONArray = JSONObject_getJSONArray(gameAsConfiguration, gdProjectStrings->OBJECTS);
        int32_t size = JSONArray_length(objectJSONArray);
        JSONObject* objectJSONObject = nullptr;
        for (int32_t index = 0; index < size; index++) {
            objectJSONObject = JSONArray_getJSONObject(objectJSONArray, index);
            ({ void* c23_receiver = (void*) (this->objectList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, ({ void* c23_receiver = (void*) (objectFactory); ((typeof(&GDObjectFactory_create)) java_virtual_method(c23_receiver, "create", "create(JSONObject|)", (void*) &GDObjectFactory_create))(c23_receiver, objectJSONObject); })); });
        }
        ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_concat(this->OBJECTS, java_string_of(({ void* c23_receiver = (void*) (this->objectList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))), this, this->LOAD); });
        JSONArray* variableJSONArray = JSONObject_getJSONArray(gameAsConfiguration, gdProjectStrings->VARIABLES);
        size = JSONArray_length(variableJSONArray);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->variableList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDVariable_new(JSONArray_getJSONObject(variableJSONArray, index))); });
        }
        ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_concat(this->VARIABLES, java_string_of(({ void* c23_receiver = (void*) (this->variableList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))), this, this->LOAD); });
        JSONArray* layoutsJSONArray = JSONObject_getJSONArray(gameAsConfiguration, gdProjectStrings->LAYOUTS);
        size = JSONArray_length(layoutsJSONArray);
        for (int32_t index = 0; index < size; index++) {
            objectJSONObject = JSONArray_getJSONObject(layoutsJSONArray, index);
            ({ void* c23_receiver = (void*) (this->layoutList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDLayout_new(objectJSONObject)); });
        }
        ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_concat(this->LAYOUTS, java_string_of(({ void* c23_receiver = (void*) (this->layoutList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))), this, this->LOAD); });
        JSONArray* externalLayoutsJSONArray = JSONObject_getJSONArray(gameAsConfiguration, gdProjectStrings->EXTERNAL_LAYOUTS);
        size = JSONArray_length(externalLayoutsJSONArray);
        for (int32_t index = 0; index < size; index++) {
            objectJSONObject = JSONArray_getJSONObject(externalLayoutsJSONArray, index);
            ({ void* c23_receiver = (void*) (this->externalLayoutList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDExternalLayout_new(objectJSONObject)); });
        }
        ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_concat(this->EXTERNAL_LAYOUT, java_string_of(({ void* c23_receiver = (void*) (this->externalLayoutList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))), this, this->LOAD); });
}

