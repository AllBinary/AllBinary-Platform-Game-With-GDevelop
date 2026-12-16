// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDInitialInstance.h"
#include "org/allbinary/util/ABHashMap.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#endif




void GDInitialInstance_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDInitialInstance_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDInitialInstance", nullptr);
}

static void GDInitialInstance_initFields(GDInitialInstance* this) {
    this->numberPropertiesMap = ABHashMap_new();
    this->stringPropertiesMap = ABHashMap_new();
    
    
    
    
    
    
    
    
    
    this->initialVariableList = BasicArrayListD_new();
    
}


void GDInitialInstance_init(GDInitialInstance* this, JSONObject* jsonObject) {
    GDInitialInstance_register();
    GDInitialInstance_staticInit();
    GDInitialInstance_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->name = JSONObject_getString(jsonObject, gdProjectStrings->NAME);
        this->x = JSONObject_getDouble(jsonObject, gdProjectStrings->X);
        this->y = JSONObject_getDouble(jsonObject, gdProjectStrings->Y);
        this->angle = JSONObject_getDouble(jsonObject, gdProjectStrings->ANGLE);
        this->zOrder = JSONObject_getInt(jsonObject, gdProjectStrings->Z_ORDER);
        this->personalizedSize = JSONObject_getBoolean(jsonObject, gdProjectStrings->CUSTOM_SIZE);
        this->layer = JSONObject_getString(jsonObject, gdProjectStrings->LAYER);
        this->width = JSONObject_getDouble(jsonObject, gdProjectStrings->WIDTH);
        this->height = JSONObject_getDouble(jsonObject, gdProjectStrings->HEIGHT);
        this->persistentUuid = JSONObject_getString(jsonObject, gdProjectStrings->PERSISTED_UUID);
        JSONArray* numberPropertiesJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->NUMBER_PROPERTIES);
        int32_t size = JSONArray_length(numberPropertiesJSONArray);
        JSONObject* nextJSONObject = nullptr;
        const char* name = nullptr;
        double valueAsDouble = 0;
        for (int32_t index = 0; index < size; index++) {
            nextJSONObject = JSONArray_getJSONObject(numberPropertiesJSONArray, index);
            name = JSONObject_getString(nextJSONObject, gdProjectStrings->NAME);
            valueAsDouble = JSONObject_getDouble(nextJSONObject, gdProjectStrings->VALUE);
            HashMap_put(this->numberPropertiesMap, name, valueAsDouble);
        }
        JSONArray* stringPropertiesJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->STRING_PROPERTIES);
        size = JSONArray_length(stringPropertiesJSONArray);
        const char* value = nullptr;
        for (int32_t index = 0; index < size; index++) {
            nextJSONObject = JSONArray_getJSONObject(stringPropertiesJSONArray, index);
            name = JSONObject_getString(nextJSONObject, gdProjectStrings->NAME);
            value = JSONObject_getString(nextJSONObject, gdProjectStrings->VALUE);
            HashMap_put(this->stringPropertiesMap, name, value);
        }
        JSONArray* variableJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->INITIAL_VARIABLE);
        size = JSONArray_length(variableJSONArray);
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (this->initialVariableList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDVariable_new(JSONArray_getJSONObject(variableJSONArray, index))); });
        }
}

GDInitialInstance* GDInitialInstance_new(JSONObject* jsonObject) {
    GDInitialInstance* this = java_object_alloc(sizeof(GDInitialInstance), "GDInitialInstance");
    GDInitialInstance_init(this, jsonObject);
    return this;
}

