// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDLayer.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/graphics/color/BasicColorUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorUtil.h")
#include "org/allbinary/graphics/color/BasicColorUtil.h"
#endif




void GDLayer_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDLayer_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDLayer", nullptr);
}

static void GDLayer_initFields(GDLayer* this) {
    
    
    
    
    
    this->cameraList = BasicArrayListD_new();
    this->effectsList = BasicArrayListD_new();
}


void GDLayer_init(GDLayer* this, JSONObject* jsonObject) {
    GDLayer_register();
    GDLayer_staticInit();
    GDLayer_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        const char* name = nullptr;
        if (JSONObject_has(jsonObject, gdProjectStrings->NAME)) {
            name = JSONObject_getString(jsonObject, gdProjectStrings->NAME);
        } else {
            name = Integer_toHexString(GDLayer_hashCode(this));
        }
        this->name = name;
        bool isVisible = false;
        if (JSONObject_has(jsonObject, gdProjectStrings->VISIBILITY)) {
            isVisible = JSONObject_getBoolean(jsonObject, gdProjectStrings->VISIBILITY);
        } else {
            isVisible = false;
        }
        this->isVisible = isVisible;
        bool isLightingLayer = false;
        if (JSONObject_has(jsonObject, gdProjectStrings->VISIBILITY)) {
            isLightingLayer = JSONObject_getBoolean(jsonObject, gdProjectStrings->IS_LIGHTING_LAYER);
        } else {
            isLightingLayer = false;
        }
        this->isLightingLayer = isLightingLayer;
        bool followBaseLayerCamera = false;
        if (JSONObject_has(jsonObject, gdProjectStrings->FOLLOW_BASE_LAYER_CAMERA)) {
            followBaseLayerCamera = JSONObject_getBoolean(jsonObject, gdProjectStrings->FOLLOW_BASE_LAYER_CAMERA);
        } else {
            followBaseLayerCamera = false;
        }
        this->followBaseLayerCamera = followBaseLayerCamera;
        BasicColor* ambientLightBasicColor = nullptr;
        if (JSONObject_has(jsonObject, gdProjectStrings->AMBIENT_LIGHT_COLOR_R)) {
            ambientLightBasicColor = ({ void* c23_receiver = (void*) (BasicColorFactory_getInstance()); ((typeof(&BasicColorFactory_createInstanceARGB)) java_virtual_method(c23_receiver, "createInstanceARGB", "createInstanceARGB(int|int|int|int|String|)", (void*) &BasicColorFactory_createInstanceARGB))(c23_receiver, BasicColorUtil_getInstance()->ALPHA, JSONObject_getInt(jsonObject, gdProjectStrings->AMBIENT_LIGHT_COLOR_R), JSONObject_getInt(jsonObject, gdProjectStrings->AMBIENT_LIGHT_COLOR_G), JSONObject_getInt(jsonObject, gdProjectStrings->AMBIENT_LIGHT_COLOR_B), this->name); });
        } else {
            ambientLightBasicColor = BasicColorFactory_getInstance()->BLACK;
        }
        this->ambientLightBasicColor = ambientLightBasicColor;
        if (JSONObject_has(jsonObject, gdProjectStrings->CAMERAS)) {
            JSONArray* camerasJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->CAMERAS);
            int32_t size = JSONArray_length(camerasJSONArray);
            JSONObject* nextJSONObject = nullptr;
            for (int32_t index = 0; index < size; index++) {
                nextJSONObject = JSONArray_getJSONObject(camerasJSONArray, index);
                ({ void* c23_receiver = (void*) (this->cameraList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDLayer_new(nextJSONObject)); });
            }
        }
}

GDLayer* GDLayer_new(JSONObject* jsonObject) {
    GDLayer* this = java_object_alloc(sizeof(GDLayer), "GDLayer");
    GDLayer_init(this, jsonObject);
    return this;
}

