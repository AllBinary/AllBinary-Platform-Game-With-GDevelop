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


JAVA_REFS_OF(GDLayer, nullptr, JAVA_FIELD_OFFSET(GDLayer, name), JAVA_FIELD_OFFSET(GDLayer, isVisible), JAVA_FIELD_OFFSET(GDLayer, isLightingLayer), JAVA_FIELD_OFFSET(GDLayer, followBaseLayerCamera), JAVA_FIELD_OFFSET(GDLayer, ambientLightBasicColor), JAVA_FIELD_OFFSET(GDLayer, cameraList), JAVA_FIELD_OFFSET(GDLayer, effectsList), -1);



static void GDLayer_staticInitBody(void) {
}

void GDLayer_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.gdevelop.json.GDLayer", GDLayer_staticInitBody);
}

void GDLayer_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDLayer", nullptr);
    java_register_class_name("GDLayer", "org.allbinary.gdevelop.json.GDLayer");
    registered = true;
}

static void GDLayer_initFields(GDLayer* this) {
    
    
    
    
    
    J_S(J_SET(this->cameraList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->effectsList, J_X(BasicArrayListD_new())));
}


void GDLayer_init(GDLayer* this, JSONObject* jsonObject) {
    GDLayer_register();
    GDLayer_staticInit();
    GDLayer_initFields(this);
        J_VAR(GDProjectStrings*, gdProjectStrings, J_X(GDProjectStrings_getInstance()));
        J_VAR0(const char*, name);
        if (J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->NAME)); }))) {
            J_S(J_SETV(name, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->NAME)); }))));
        } else {
            J_S(J_SETV(name, J_X(Integer_toHexString(J_X(GDLayer_hashCode(this))))));
        }
        J_S(J_SET(this->name, name));
        bool isVisible = false;
        if (J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->VISIBILITY)); }))) {
            J_S(isVisible = J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getBoolean)) java_virtual_method(c23_receiver, "getBoolean", "getBoolean(String|)", (void*) &JSONObject_getBoolean))(c23_receiver, J_F(gdProjectStrings->VISIBILITY)); })));
        } else {
            isVisible = false;
        }
        J_S(J_SET(this->isVisible, isVisible));
        bool isLightingLayer = false;
        if (J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->IS_LIGHTING_LAYER)); }))) {
            J_S(isLightingLayer = J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getBoolean)) java_virtual_method(c23_receiver, "getBoolean", "getBoolean(String|)", (void*) &JSONObject_getBoolean))(c23_receiver, J_F(gdProjectStrings->IS_LIGHTING_LAYER)); })));
        } else {
            isLightingLayer = false;
        }
        J_S(J_SET(this->isLightingLayer, isLightingLayer));
        bool followBaseLayerCamera = false;
        if (J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->FOLLOW_BASE_LAYER_CAMERA)); }))) {
            J_S(followBaseLayerCamera = J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getBoolean)) java_virtual_method(c23_receiver, "getBoolean", "getBoolean(String|)", (void*) &JSONObject_getBoolean))(c23_receiver, J_F(gdProjectStrings->FOLLOW_BASE_LAYER_CAMERA)); })));
        } else {
            followBaseLayerCamera = false;
        }
        J_S(J_SET(this->followBaseLayerCamera, followBaseLayerCamera));
        J_VAR0(BasicColor*, ambientLightBasicColor);
        if (J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->AMBIENT_LIGHT_COLOR_R)); }))) {
            J_S(J_SETV(ambientLightBasicColor, J_X(({ auto jo1 = J_X(J_X(BasicColorFactory_getInstance())); auto jo2 = J_X(J_L(J_X(BasicColorUtil_getInstance())->ALPHA)); auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(gdProjectStrings->AMBIENT_LIGHT_COLOR_R)); }))); auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(gdProjectStrings->AMBIENT_LIGHT_COLOR_G)); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&BasicColorFactory_createInstanceARGB)) java_virtual_method(c23_receiver, "createInstanceARGB", "createInstanceARGB(int|int|int|int|String|)", (void*) &BasicColorFactory_createInstanceARGB))(c23_receiver, jo2, jo3, jo4, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(gdProjectStrings->AMBIENT_LIGHT_COLOR_B)); })), J_F(this->name)); }); }))));
        } else {
            J_S(J_SETV(ambientLightBasicColor, J_L(J_X(BasicColorFactory_getInstance())->BLACK)));
        }
        J_S(J_SET(this->ambientLightBasicColor, ambientLightBasicColor));
        if (J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->CAMERAS)); }))) {
            J_VAR(JSONArray*, camerasJSONArray, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->CAMERAS)); })));
            int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (camerasJSONArray); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); })));
            J_VAR0(JSONObject*, nextJSONObject);
            for (int32_t index = 0; index < size; index++) {
                J_S(J_SETV(nextJSONObject, J_X(({ void* c23_receiver = (void*) (camerasJSONArray); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, index); }))));
                J_S(({ void* c23_receiver = (void*) (J_F(this->cameraList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(GDLayer_new(nextJSONObject))); }));
            }
        }
}

GDLayer* GDLayer_new(JSONObject* jsonObject) {
    GDLayer* this = JAVA_NEW(GDLayer);
    GDLayer_init(this, jsonObject);
    return this;
}

