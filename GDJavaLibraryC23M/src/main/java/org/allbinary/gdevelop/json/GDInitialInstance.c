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


JAVA_REFS_OF(GDInitialInstance, nullptr, JAVA_FIELD_OFFSET(GDInitialInstance, numberPropertiesMap), JAVA_FIELD_OFFSET(GDInitialInstance, stringPropertiesMap), JAVA_FIELD_OFFSET(GDInitialInstance, name), JAVA_FIELD_OFFSET(GDInitialInstance, x), JAVA_FIELD_OFFSET(GDInitialInstance, y), JAVA_FIELD_OFFSET(GDInitialInstance, angle), JAVA_FIELD_OFFSET(GDInitialInstance, zOrder), JAVA_FIELD_OFFSET(GDInitialInstance, layer), JAVA_FIELD_OFFSET(GDInitialInstance, personalizedSize), JAVA_FIELD_OFFSET(GDInitialInstance, width), JAVA_FIELD_OFFSET(GDInitialInstance, height), JAVA_FIELD_OFFSET(GDInitialInstance, initialVariableList), JAVA_FIELD_OFFSET(GDInitialInstance, persistentUuid), -1);



static void GDInitialInstance_staticInitBody(void) {
}

void GDInitialInstance_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.gdevelop.json.GDInitialInstance", GDInitialInstance_staticInitBody);
}

void GDInitialInstance_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInitialInstance", nullptr);
    java_register_class_name("GDInitialInstance", "org.allbinary.gdevelop.json.GDInitialInstance");
    registered = true;
}

static void GDInitialInstance_initFields(GDInitialInstance* this) {
    J_S(J_SET(this->numberPropertiesMap, J_X(ABHashMap_new())));
    J_S(J_SET(this->stringPropertiesMap, J_X(ABHashMap_new())));
    
    
    
    
    
    
    
    
    
    J_S(J_SET(this->initialVariableList, J_X(BasicArrayListD_new())));
    
}


void GDInitialInstance_init(GDInitialInstance* this, JSONObject* jsonObject) {
    GDInitialInstance_register();
    GDInitialInstance_staticInit();
    GDInitialInstance_initFields(this);
        J_VAR(GDProjectStrings*, gdProjectStrings, J_X(GDProjectStrings_getInstance()));
        J_S(J_SET(this->name, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->NAME)); }))));
        J_S(J_SET(this->x, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getDouble)) java_virtual_method(c23_receiver, "getDouble", "getDouble(String|)", (void*) &JSONObject_getDouble))(c23_receiver, J_F(gdProjectStrings->X)); }))));
        J_S(J_SET(this->y, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getDouble)) java_virtual_method(c23_receiver, "getDouble", "getDouble(String|)", (void*) &JSONObject_getDouble))(c23_receiver, J_F(gdProjectStrings->Y)); }))));
        J_S(J_SET(this->angle, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getDouble)) java_virtual_method(c23_receiver, "getDouble", "getDouble(String|)", (void*) &JSONObject_getDouble))(c23_receiver, J_F(gdProjectStrings->ANGLE)); }))));
        J_S(J_SET(this->zOrder, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(gdProjectStrings->Z_ORDER)); }))));
        J_S(J_SET(this->personalizedSize, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getBoolean)) java_virtual_method(c23_receiver, "getBoolean", "getBoolean(String|)", (void*) &JSONObject_getBoolean))(c23_receiver, J_F(gdProjectStrings->CUSTOM_SIZE)); }))));
        J_S(J_SET(this->layer, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->LAYER)); }))));
        J_S(J_SET(this->width, J_X((J_X(J_F(this->personalizedSize) || J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->WIDTH)); }))) ? J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getDouble)) java_virtual_method(c23_receiver, "getDouble", "getDouble(String|)", (void*) &JSONObject_getDouble))(c23_receiver, J_F(gdProjectStrings->WIDTH)); })) : 0))));
        J_S(J_SET(this->height, J_X((J_X(J_F(this->personalizedSize) || J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->HEIGHT)); }))) ? J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getDouble)) java_virtual_method(c23_receiver, "getDouble", "getDouble(String|)", (void*) &JSONObject_getDouble))(c23_receiver, J_F(gdProjectStrings->HEIGHT)); })) : 0))));
        J_S(J_SET(this->persistentUuid, J_X((J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->PERSISTED_UUID)); })) ? J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->PERSISTED_UUID)); })) : ""))));
        J_VAR(JSONArray*, numberPropertiesJSONArray, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->NUMBER_PROPERTIES)); })));
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (numberPropertiesJSONArray); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); })));
        J_VAR0(JSONObject*, nextJSONObject);
        J_VAR0(const char*, name);
        double valueAsDouble = 0;
        for (int32_t index = 0; index < size; index++) {
            J_S(J_SETV(nextJSONObject, J_X(({ void* c23_receiver = (void*) (numberPropertiesJSONArray); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, index); }))));
            J_S(J_SETV(name, J_X(({ void* c23_receiver = (void*) (nextJSONObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->NAME)); }))));
            J_S(valueAsDouble = J_X(({ void* c23_receiver = (void*) (nextJSONObject); ((typeof(&JSONObject_getDouble)) java_virtual_method(c23_receiver, "getDouble", "getDouble(String|)", (void*) &JSONObject_getDouble))(c23_receiver, J_F(gdProjectStrings->VALUE)); })));
            J_S(({ void* c23_receiver = (void*) (J_F(this->numberPropertiesMap)); ((typeof(&ABHashMap_put)) java_virtual_method(c23_receiver, "put", "put(K|V|)", (void*) &ABHashMap_put))(c23_receiver, name, valueAsDouble); }));
        }
        J_VAR(JSONArray*, stringPropertiesJSONArray, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->STRING_PROPERTIES)); })));
        J_S(size = J_X(({ void* c23_receiver = (void*) (stringPropertiesJSONArray); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); })));
        J_VAR0(const char*, value);
        for (int32_t index = 0; index < size; index++) {
            J_S(J_SETV(nextJSONObject, J_X(({ void* c23_receiver = (void*) (stringPropertiesJSONArray); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, index); }))));
            J_S(J_SETV(name, J_X(({ void* c23_receiver = (void*) (nextJSONObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->NAME)); }))));
            J_S(J_SETV(value, J_X(({ void* c23_receiver = (void*) (nextJSONObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->VALUE)); }))));
            J_S(({ void* c23_receiver = (void*) (J_F(this->stringPropertiesMap)); ((typeof(&ABHashMap_put)) java_virtual_method(c23_receiver, "put", "put(K|V|)", (void*) &ABHashMap_put))(c23_receiver, name, value); }));
        }
        J_VAR(JSONArray*, variableJSONArray, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->INITIAL_VARIABLE)); })));
        J_S(size = J_X(({ void* c23_receiver = (void*) (variableJSONArray); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); })));
        for (int32_t index = 0; index < size; index++) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->initialVariableList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(({ GDVariable_staticInit(); GDVariable_new(J_X(({ void* c23_receiver = (void*) (variableJSONArray); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, index); }))); }))); }));
        }
}

GDInitialInstance* GDInitialInstance_new(JSONObject* jsonObject) {
    GDInitialInstance* this = JAVA_NEW(GDInitialInstance);
    GDInitialInstance_init(this, jsonObject);
    return this;
}

