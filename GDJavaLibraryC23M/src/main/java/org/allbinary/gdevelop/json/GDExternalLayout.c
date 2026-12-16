// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDExternalLayout.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDInitialInstance.h")
#include "org/allbinary/gdevelop/json/GDInitialInstance.h"
#endif




void GDExternalLayout_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDExternalLayout_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDExternalLayout", nullptr);
}

static void GDExternalLayout_initFields(GDExternalLayout* this) {
    
    this->initialInstanceList = BasicArrayListD_new();
    
}


void GDExternalLayout_init(GDExternalLayout* this, JSONObject* jsonObject) {
    GDExternalLayout_register();
    GDExternalLayout_staticInit();
    GDExternalLayout_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->name = JSONObject_getString(jsonObject, gdProjectStrings->NAME);
        JSONArray* initialInstancesJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->INSTANCES);
        int32_t size = JSONArray_length(initialInstancesJSONArray);
        JSONObject* nextJSONObject = nullptr;
        for (int32_t index = 0; index < size; index++) {
            nextJSONObject = JSONArray_getJSONObject(initialInstancesJSONArray, index);
            ({ void* c23_receiver = (void*) (this->initialInstanceList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDInitialInstance_new(nextJSONObject)); });
        }
        this->associatedLayout = JSONObject_getString(jsonObject, gdProjectStrings->ASSOCIATED_LAYOUT);
}

GDExternalLayout* GDExternalLayout_new(JSONObject* jsonObject) {
    GDExternalLayout* this = java_object_alloc(sizeof(GDExternalLayout), "GDExternalLayout");
    GDExternalLayout_init(this, jsonObject);
    return this;
}

