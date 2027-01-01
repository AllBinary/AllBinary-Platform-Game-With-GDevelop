// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDContent.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONObject.h"


JAVA_REFS_OF(GDContent, nullptr, JAVA_FIELD_OFFSET(GDContent, tilemapJsonFile), JAVA_FIELD_OFFSET(GDContent, tilesetJsonFile), JAVA_FIELD_OFFSET(GDContent, tilemapAtlasImage), JAVA_FIELD_OFFSET(GDContent, displayMode), JAVA_FIELD_OFFSET(GDContent, layerIndex), JAVA_FIELD_OFFSET(GDContent, levelIndex), JAVA_FIELD_OFFSET(GDContent, animationSpeedScale), JAVA_FIELD_OFFSET(GDContent, animationFps), JAVA_FIELD_OFFSET(GDContent, directionList), -1);



static void GDContent_staticInitBody(void) {
}

void GDContent_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent", GDContent_staticInitBody);
}

void GDContent_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDContent", nullptr);
    java_register_class_name("GDContent", "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent");
    registered = true;
}

static void GDContent_initFields(GDContent* this) {
    
    
    
    
    
    
    
    
    J_S(J_SET(this->directionList, J_X(BasicArrayListD_new())));
}


void GDContent_init(GDContent* this, JSONObject* jsonObject) {
    GDContent_register();
    GDContent_staticInit();
    GDContent_initFields(this);
        J_VAR(GDProjectStrings*, projectStrings, J_X(GDProjectStrings_getInstance()));
        J_S(J_SET(this->tilemapJsonFile, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(projectStrings->TILEMAP_JSON_FILE)); }))));
        J_S(J_SET(this->tilesetJsonFile, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(projectStrings->TILESET_JSON_FILE)); }))));
        J_S(J_SET(this->tilemapAtlasImage, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(projectStrings->TILEMAP_ATLAS_IMAGE)); }))));
        J_S(J_SET(this->displayMode, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(projectStrings->DISPLAY_MODE)); }))));
        J_S(J_SET(this->layerIndex, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(projectStrings->LAYER_INDEX)); }))));
        int32_t levelIndex = 0;
        if (J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(projectStrings->LEVEL_INDEX)); }))) {
            J_S(levelIndex = J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(projectStrings->LEVEL_INDEX)); })));
        }
        J_S(J_SET(this->levelIndex, levelIndex));
        J_S(J_SET(this->animationSpeedScale, J_X(JAVA_BOX(J_X(((double) (J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getDouble)) java_virtual_method(c23_receiver, "getDouble", "getDouble(String|)", (void*) &JSONObject_getDouble))(c23_receiver, J_F(projectStrings->ANIMATION_SPEED_SCALE)); })))))))));
        J_S(J_SET(this->animationFps, J_X(JAVA_BOX(J_X(((double) (J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getDouble)) java_virtual_method(c23_receiver, "getDouble", "getDouble(String|)", (void*) &JSONObject_getDouble))(c23_receiver, J_F(projectStrings->ANIMATION_FPS)); })))))))));
}

GDContent* GDContent_new(JSONObject* jsonObject) {
    GDContent* this = JAVA_NEW(GDContent);
    GDContent_init(this, jsonObject);
    return this;
}

