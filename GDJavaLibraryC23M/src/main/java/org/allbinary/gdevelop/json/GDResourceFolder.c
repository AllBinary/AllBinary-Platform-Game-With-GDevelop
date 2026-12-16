// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDResourceFolder.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif


static const char* GDResourceFolder_RESOURCES = "Resources: ";


void GDResourceFolder_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDResourceFolder_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDResourceFolder", nullptr);
}

static void GDResourceFolder_initFields(GDResourceFolder* this) {
    this->logUtil = LogUtil_getInstance();
    
    this->resourceList = BasicArrayListD_new();
}


void GDResourceFolder_init(GDResourceFolder* this, JSONObject* jsonObject) {
    GDResourceFolder_register();
    GDResourceFolder_staticInit();
    GDResourceFolder_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        this->name = JSONObject_getString(jsonObject, gdProjectStrings->NAME);
        JSONArray* jsonArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->RESOURCES);
        int32_t size = JSONArray_length(jsonArray);
        JSONObject* nextJSONObject = nullptr;
        for (int32_t index = 0; index < size; index++) {
            nextJSONObject = JSONArray_getJSONObject(jsonArray, index);
            ({ void* c23_receiver = (void*) (this->resourceList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, JSONObject_getString(nextJSONObject, gdProjectStrings->NAME)); });
        }
        CommonStrings* commonStrings = CommonStrings_getInstance();
        ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_concat(GDResourceFolder_RESOURCES, java_string_of(({ void* c23_receiver = (void*) (this->resourceList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))), this, commonStrings->CONSTRUCTOR); });
}

GDResourceFolder* GDResourceFolder_new(JSONObject* jsonObject) {
    GDResourceFolder* this = java_object_alloc(sizeof(GDResourceFolder), "GDResourceFolder");
    GDResourceFolder_init(this, jsonObject);
    return this;
}

