// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDVariable.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/util/ABHashMap.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDTypeFactory.h")
#include "org/allbinary/gdevelop/json/GDTypeFactory.h"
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




void GDVariable_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDVariable_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDVariable", nullptr);
}

static void GDVariable_initFields(GDVariable* this) {
    
    
    
    
    this->childVariableMap = ABHashMap_new();
    this->childVariableList = BasicArrayListD_new();
}


void GDVariable_init(GDVariable* this, JSONObject* jsonObject) {
    GDVariable_register();
    GDVariable_staticInit();
    GDVariable_initFields(this);
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        GDTypeFactory* typeFactory = GDTypeFactory_getInstance();
        this->type = ({ void* c23_receiver = (void*) (typeFactory); ((typeof(&GDTypeFactory_get)) java_virtual_method(c23_receiver, "get", "get(String|)", (void*) &GDTypeFactory_get))(c23_receiver, JSONObject_getString(jsonObject, gdProjectStrings->TYPE)); });
        const char* string = nullptr;
        double value = 0.0;
        bool boolValue = false;
        if (({ void* c23_receiver = (void*) (typeFactory); ((typeof(&GDTypeFactory_isPrimitive)) java_virtual_method(c23_receiver, "isPrimitive", "isPrimitive(String|)", (void*) &GDTypeFactory_isPrimitive))(c23_receiver, this->type); })) {
            if (this->type == typeFactory->STRING) {
                string = JSONObject_getString(jsonObject, gdProjectStrings->VALUE);
                value = 0.0;
                boolValue = false;
            } else if (this->type == typeFactory->NUMBER) {
                string = StringUtil_getInstance()->EMPTY_STRING;
                value = JSONObject_getDouble(jsonObject, gdProjectStrings->VALUE);
                boolValue = false;
            } else if (this->type == typeFactory->BOOLEAN) {
                string = StringUtil_getInstance()->EMPTY_STRING;
                value = 0.0;
                boolValue = JSONObject_getBoolean(jsonObject, gdProjectStrings->VALUE);
            } else {
                string = StringUtil_getInstance()->EMPTY_STRING;
                value = 0.0;
                boolValue = false;
            }
        } else {
            string = StringUtil_getInstance()->EMPTY_STRING;
            value = 0.0;
            boolValue = false;
            if (JSONObject_has(jsonObject, gdProjectStrings->CHILDREN)) {
                JSONArray* variableJSONArray = JSONObject_getJSONArray(jsonObject, gdProjectStrings->CHILDREN);
                int32_t size = JSONArray_length(variableJSONArray);
                JSONObject* childJSONObject = nullptr;
                for (int32_t index = 0; index < size; index++) {
                    childJSONObject = JSONArray_getJSONObject(variableJSONArray, index);
                    if (this->type == typeFactory->STRUCTURE) {
                        HashMap_put(this->childVariableMap, JSONObject_getString(childJSONObject, gdProjectStrings->NAME), GDVariable_new(childJSONObject));
                    } else if (this->type == typeFactory->ARRAY) {
                        ({ void* c23_receiver = (void*) (this->childVariableList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDVariable_new(childJSONObject)); });
                    }
                }
            }
        }
        this->string = string;
        this->value = value;
        this->boolValue = boolValue;
}

GDVariable* GDVariable_new(JSONObject* jsonObject) {
    GDVariable* this = java_object_alloc(sizeof(GDVariable), "GDVariable");
    GDVariable_init(this, jsonObject);
    return this;
}

