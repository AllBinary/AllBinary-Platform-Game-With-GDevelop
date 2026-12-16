// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDLayout.h"
#include "org/allbinary/gdevelop/json/event/GDEvent.h"
#include "org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/graphics/color/BasicColorUtil.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDObjectFactory.h")
#include "org/allbinary/gdevelop/json/GDObjectFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDInitialInstance.h")
#include "org/allbinary/gdevelop/json/GDInitialInstance.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDLayer.h")
#include "org/allbinary/gdevelop/json/GDLayer.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDBehavior.h")
#include "org/allbinary/gdevelop/json/GDBehavior.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorUtil.h")
#include "org/allbinary/graphics/color/BasicColorUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif




void GDLayout_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDLayout_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDLayout", nullptr);
}

static void GDLayout_initFields(GDLayout* this) {
    this->logUtil = LogUtil_getInstance();
    
    
    
    
    
    
    this->objectList = BasicArrayListD_new();
    this->initialInstanceList = BasicArrayListD_new();
    this->layerList = BasicArrayListD_new();
    this->variableList = BasicArrayListD_new();
    this->behaviorContentList = BasicArrayListD_new();
    this->eventList = BasicArrayListD_new();
}


void GDLayout_init(GDLayout* this, JSONObject* jsonObject) {
    GDLayout_register();
    GDLayout_staticInit();
    GDLayout_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->name = JSONObject_getString(jsonObject, gdProjectStrings->NAME);
        this->basicColor = ({ void* c23_receiver = (void*) (BasicColorFactory_getInstance()); ((typeof(&BasicColorFactory_createInstanceARGB)) java_virtual_method(c23_receiver, "createInstanceARGB", "createInstanceARGB(int|int|int|int|String|)", (void*) &BasicColorFactory_createInstanceARGB))(c23_receiver, BasicColorUtil_getInstance()->ALPHA, JSONObject_getInt(jsonObject, gdProjectStrings->R), JSONObject_getInt(jsonObject, gdProjectStrings->G_V), JSONObject_getInt(jsonObject, gdProjectStrings->B), this->name); });
        if (JSONObject_has(jsonObject, gdProjectStrings->TITLE)) {
            this->title = JSONObject_getString(jsonObject, gdProjectStrings->TITLE);
        } else {
            this->title = StringUtil_getInstance()->EMPTY_STRING;
        }
        this->standardSortMethod = JSONObject_getBoolean(jsonObject, gdProjectStrings->STANDARD_SORT_METHOD);
        this->stopSoundsOnStartup = JSONObject_getBoolean(jsonObject, gdProjectStrings->STOP_SOUNDS_ON_STARTUP);
        this->disableInputWhenNotFocused = JSONObject_getBoolean(jsonObject, gdProjectStrings->DISABLE_INPUT_WHEN_NOT_FOCUSED);
        GDObjectFactory* objectFactory = GDObjectFactory_getInstance();
        JSONArray* objectJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->OBJECTS);
        int32_t size = JSONArray_length(objectJSONArray);
        JSONObject* nextJSONObject = nullptr;
        for (int32_t index = 0; index < size; index++) {
            nextJSONObject = JSONArray_getJSONObject(objectJSONArray, index);
            ({ void* c23_receiver = (void*) (this->objectList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, ({ void* c23_receiver = (void*) (objectFactory); ((typeof(&GDObjectFactory_create)) java_virtual_method(c23_receiver, "create", "create(JSONObject|)", (void*) &GDObjectFactory_create))(c23_receiver, nextJSONObject); })); });
        }
        JSONArray* initialInstancesJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->INSTANCES);
        size = JSONArray_length(initialInstancesJSONArray);
        for (int32_t index = 0; index < size; index++) {
            nextJSONObject = JSONArray_getJSONObject(initialInstancesJSONArray, index);
            ({ void* c23_receiver = (void*) (this->initialInstanceList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDInitialInstance_new(nextJSONObject)); });
        }
        JSONArray* variableJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->VARIABLES);
        size = JSONArray_length(variableJSONArray);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->variableList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDVariable_new(JSONArray_getJSONObject(variableJSONArray, index))); });
        }
        JSONArray* layersJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->LAYERS);
        size = JSONArray_length(layersJSONArray);
        for (int32_t index = 0; index < size; index++) {
            nextJSONObject = JSONArray_getJSONObject(layersJSONArray, index);
            ({ void* c23_receiver = (void*) (this->layerList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDLayer_new(nextJSONObject)); });
        }
        JSONArray* behaviorsJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->BEHAVIORS_SHARED_DATA);
        size = JSONArray_length(behaviorsJSONArray);
        for (int32_t index = 0; index < size; index++) {
            nextJSONObject = JSONArray_getJSONObject(behaviorsJSONArray, index);
            ({ void* c23_receiver = (void*) (this->behaviorContentList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDBehavior_new(nextJSONObject)); });
        }
        GDEventFactory* eventFactory = GDEventFactory_getInstance();
        JSONArray* eventJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->EVENTS);
        size = JSONArray_length(eventJSONArray);
        GDEvent* event = nullptr;
        for (int32_t index = 0; index < size; index++) {
            event = ({ void* c23_receiver = (void*) (eventFactory); ((typeof(&GDEventFactory_create)) java_virtual_method(c23_receiver, "create", "create(JSONObject|)", (void*) &GDEventFactory_create))(c23_receiver, JSONArray_getJSONObject(eventJSONArray, index)); });
            if (event != (GDEvent_staticInit(), GDEvent_NULL_GDEVENT)) {
                ({ void* c23_receiver = (void*) (this->eventList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, event); });
            } else {
                CommonStrings* commonStrings = CommonStrings_getInstance();
                ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, commonStrings->EXCEPTION, this, commonStrings->CONSTRUCTOR, java_exception_new("Exception", "")); });
            }
        }
}

GDLayout* GDLayout_new(JSONObject* jsonObject) {
    GDLayout* this = java_object_alloc(sizeof(GDLayout), "GDLayout");
    GDLayout_init(this, jsonObject);
    return this;
}

