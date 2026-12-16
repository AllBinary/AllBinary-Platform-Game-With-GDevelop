// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDResourcesManager.h"
#include "org/allbinary/gdevelop/json/resource/GDResourceFactory.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif


GDResourcesManager* GDResourcesManager_NULL_GDRESOURCEMANAGER;


void GDResourcesManager_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDResourcesManager_NULL_GDRESOURCEMANAGER = GDResourcesManager_new((JSONObject_staticInit(), JSONObject_NULL_JSONOBJECT));
}

void GDResourcesManager_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDResourcesManager", nullptr);
}

static void GDResourcesManager_initFields(GDResourcesManager* this) {
    this->logUtil = LogUtil_getInstance();
    this->RESOURCES = "GDResources: ";
    this->resourceList = BasicArrayListD_new();
}


void GDResourcesManager_init(GDResourcesManager* this, JSONObject* jsonObject) {
    GDResourcesManager_register();
    GDResourcesManager_staticInit();
    GDResourcesManager_initFields(this);
        if (jsonObject == (JSONObject_staticInit(), JSONObject_NULL_JSONOBJECT)) {
        } else {
            CommonStrings* commonStrings = CommonStrings_getInstance();
            GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
            GDResourceFactory* resourceFactory = GDResourceFactory_getInstance();
            JSONArray* conditionJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->RESOURCES);
            int32_t size = JSONArray_length(conditionJSONArray);
            JSONObject* nextJSONObject = nullptr;
            for (int32_t index = 0; index < size; index++) {
                nextJSONObject = JSONArray_getJSONObject(conditionJSONArray, index);
                ({ void* c23_receiver = (void*) (this->resourceList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, ({ void* c23_receiver = (void*) (resourceFactory); ((typeof(&GDResourceFactory_create)) java_virtual_method(c23_receiver, "create", "create(JSONObject|)", (void*) &GDResourceFactory_create))(c23_receiver, nextJSONObject); })); });
            }
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_concat(this->RESOURCES, java_string_of(({ void* c23_receiver = (void*) (this->resourceList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))), this, commonStrings->CONSTRUCTOR); });
        }
}

GDResourcesManager* GDResourcesManager_new(JSONObject* jsonObject) {
    GDResourcesManager* this = java_object_alloc(sizeof(GDResourcesManager), "GDResourcesManager");
    GDResourcesManager_init(this, jsonObject);
    return this;
}

