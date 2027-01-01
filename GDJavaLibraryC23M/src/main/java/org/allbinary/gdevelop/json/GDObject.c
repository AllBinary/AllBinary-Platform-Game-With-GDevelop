// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDObject.h"
#include "org/allbinary/logic/string/StringUtil.h"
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
#if __has_include("org/allbinary/gdevelop/json/GDEffect.h")
#include "org/allbinary/gdevelop/json/GDEffect.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDBehavior.h")
#include "org/allbinary/gdevelop/json/GDBehavior.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


JAVA_REFS_OF(GDObject, nullptr, JAVA_FIELD_OFFSET(GDObject, jsonObject), JAVA_FIELD_OFFSET(GDObject, type), JAVA_FIELD_OFFSET(GDObject, name), JAVA_FIELD_OFFSET(GDObject, tags), JAVA_FIELD_OFFSET(GDObject, variableList), JAVA_FIELD_OFFSET(GDObject, effectsList), JAVA_FIELD_OFFSET(GDObject, behaviorContentList), -1);



static void GDObject_staticInitBody(void) {
}

void GDObject_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.gdevelop.json.GDObject", GDObject_staticInitBody);
}

void GDObject_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDObject", nullptr);
    java_register_class_name("GDObject", "org.allbinary.gdevelop.json.GDObject");
    registered = true;
}

static void GDObject_initFields(GDObject* this) {
    
    
    
    
    J_S(J_SET(this->variableList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->effectsList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->behaviorContentList, J_X(BasicArrayListD_new())));
}


void GDObject_init(GDObject* this, const char* type, JSONObject* jsonObject) {
    GDObject_register();
    GDObject_staticInit();
    GDObject_initFields(this);
        J_S(J_SET(this->jsonObject, jsonObject));
        J_VAR(GDProjectStrings*, gdProjectStrings, J_X(GDProjectStrings_getInstance()));
        J_S(J_SET(this->type, type));
        J_S(J_SET(this->name, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->NAME)); }))));
        if (J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->TAGS)); }))) {
            J_S(J_SET(this->tags, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->TAGS)); }))));
        } else {
            J_S(J_SET(this->tags, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)));
        }
        J_VAR(JSONArray*, variableJSONArray, J_X((J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->VARIABLES)); })) ? J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->VARIABLES)); })) : J_X(JSONArray_new()))));
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (variableJSONArray); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); })));
        for (int32_t index = 0; index < size; index++) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->variableList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(({ GDVariable_staticInit(); GDVariable_new(J_X(({ void* c23_receiver = (void*) (variableJSONArray); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, index); }))); }))); }));
        }
        if (J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->EFFECTS)); }))) {
            J_VAR(JSONArray*, effectsJSONArray, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->EFFECTS)); })));
            J_S(size = J_X(({ void* c23_receiver = (void*) (effectsJSONArray); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); })));
            for (int32_t index = 0; index < size; index++) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->effectsList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(({ GDEffect_staticInit(); GDEffect_new(J_X(({ void* c23_receiver = (void*) (effectsJSONArray); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, index); }))); }))); }));
            }
        }
        J_VAR(JSONArray*, behaviorsJSONArray, J_X((J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->BEHAVIORS)); })) ? J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->BEHAVIORS)); })) : J_X(JSONArray_new()))));
        J_S(size = J_X(({ void* c23_receiver = (void*) (behaviorsJSONArray); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); })));
        for (int32_t index = 0; index < size; index++) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->behaviorContentList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(({ GDBehavior_staticInit(); GDBehavior_new(J_X(({ void* c23_receiver = (void*) (behaviorsJSONArray); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, index); }))); }))); }));
        }
}

GDObject* GDObject_new(const char* type, JSONObject* jsonObject) {
    GDObject* this = JAVA_NEW(GDObject);
    GDObject_init(this, type, jsonObject);
    return this;
}

