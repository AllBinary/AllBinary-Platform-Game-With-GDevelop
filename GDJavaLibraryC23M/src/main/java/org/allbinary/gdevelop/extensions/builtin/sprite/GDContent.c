// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDContent.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONObject.h"




void GDContent_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDContent_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDContent", nullptr);
}

static void GDContent_initFields(GDContent* this) {
    
    
    
    
    
    
    
    
    this->directionList = BasicArrayListD_new();
}


void GDContent_init(GDContent* this, JSONObject* jsonObject) {
    GDContent_register();
    GDContent_staticInit();
    GDContent_initFields(this);
        GDProjectStrings* projectStrings = GDProjectStrings_getInstance();
        this->tilemapJsonFile = JSONObject_getString(jsonObject, projectStrings->TILEMAP_JSON_FILE);
        this->tilesetJsonFile = JSONObject_getString(jsonObject, projectStrings->TILESET_JSON_FILE);
        this->tilemapAtlasImage = JSONObject_getString(jsonObject, projectStrings->TILEMAP_ATLAS_IMAGE);
        this->displayMode = JSONObject_getString(jsonObject, projectStrings->DISPLAY_MODE);
        this->layerIndex = JSONObject_getInt(jsonObject, projectStrings->LAYER_INDEX);
        int32_t levelIndex = 0;
        if (JSONObject_has(jsonObject, projectStrings->LEVEL_INDEX)) {
            JSONObject_getInt(jsonObject, projectStrings->LEVEL_INDEX);
        }
        this->levelIndex = levelIndex;
        this->animationSpeedScale = JSONObject_getNumber(jsonObject, projectStrings->ANIMATION_SPEED_SCALE);
        this->animationFps = JSONObject_getNumber(jsonObject, projectStrings->ANIMATION_FPS);
}

GDContent* GDContent_new(JSONObject* jsonObject) {
    GDContent* this = java_object_alloc(sizeof(GDContent), "GDContent");
    GDContent_init(this, jsonObject);
    return this;
}

