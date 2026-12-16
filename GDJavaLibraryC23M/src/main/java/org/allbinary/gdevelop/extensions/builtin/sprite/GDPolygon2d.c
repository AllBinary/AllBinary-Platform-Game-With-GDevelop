// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDPolygon2d.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONObject.h"




void GDPolygon2d_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDPolygon2d_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDPolygon2d", nullptr);
}

static void GDPolygon2d_initFields(GDPolygon2d* this) {
    this->pointList = BasicArrayListD_new();
}


void GDPolygon2d_init(GDPolygon2d* this, JSONArray* jsonArray) {
    GDPolygon2d_register();
    GDPolygon2d_staticInit();
    GDPolygon2d_initFields(this);
        PointFactory* pointFactory = PointFactory_getInstance();
        GDProjectStrings* projectStrings = GDProjectStrings_getInstance();
        int32_t size = JSONArray_length(jsonArray);
        JSONObject* jsonObject = nullptr;
        for (int32_t index = 0; index < size; index++) {
            jsonObject = JSONArray_getJSONObject(jsonArray, index);
            ({ void* c23_receiver = (void*) (this->pointList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, ({ void* c23_receiver = (void*) (pointFactory); ((typeof(&PointFactory_createXY)) java_virtual_method(c23_receiver, "createXY", "createXY(int|int|)", (void*) &PointFactory_createXY))(c23_receiver, JSONObject_getInt(jsonObject, projectStrings->X), JSONObject_getInt(jsonObject, projectStrings->Y)); })); });
        }
}

GDPolygon2d* GDPolygon2d_new(JSONArray* jsonArray) {
    GDPolygon2d* this = java_object_alloc(sizeof(GDPolygon2d), "GDPolygon2d");
    GDPolygon2d_init(this, jsonArray);
    return this;
}

