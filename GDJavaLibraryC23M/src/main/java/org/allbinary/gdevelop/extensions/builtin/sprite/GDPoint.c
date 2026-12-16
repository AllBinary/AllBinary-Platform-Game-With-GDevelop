// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDPoint.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/json/JSONObject.h"




void GDPoint_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDPoint_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDPoint", nullptr);
}

static void GDPoint_initFields(GDPoint* this) {
    this->logUtil = LogUtil_getInstance();
    
    
    
    
}


void GDPoint_init(GDPoint* this, JSONObject* jsonObject) {
    GDPoint_register();
    GDPoint_staticInit();
    GDPoint_initFields(this);
        GDProjectStrings* projectStrings = GDProjectStrings_getInstance();
        this->name = JSONObject_getString(jsonObject, projectStrings->NAME);
        bool automatic = false;
        if (JSONObject_has(jsonObject, projectStrings->AUTOMATIC)) {
            automatic = JSONObject_getBoolean(jsonObject, projectStrings->AUTOMATIC);
        }
        this->automatic = automatic;
        this->x = JSONObject_getInt(jsonObject, projectStrings->X);
        this->y = JSONObject_getInt(jsonObject, projectStrings->Y);
}

GDPoint* GDPoint_new(JSONObject* jsonObject) {
    GDPoint* this = java_object_alloc(sizeof(GDPoint), "GDPoint");
    GDPoint_init(this, jsonObject);
    return this;
}

