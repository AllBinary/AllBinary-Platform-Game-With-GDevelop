// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDObjectFactory.h"
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDParticleSystemParticleEmitterObject.h"
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDSpriteObject.h"
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDTileMapObject.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDObject.h")
#include "org/allbinary/gdevelop/json/GDObject.h"
#endif


static GDObjectFactory* GDObjectFactory_instance;



void GDObjectFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDObjectFactory_instance = GDObjectFactory_new();
}

void GDObjectFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDObjectFactory", nullptr);
    java_register_method("GDObjectFactory", "<new>", (void*) GDObjectFactory_new);
    java_register_method("GDObjectFactory", "create", (void*) GDObjectFactory_create);
    java_register_method("GDObjectFactory", "create(JSONObject|)", (void*) GDObjectFactory_create);
    java_register_method("GDObjectFactory", "create@2", (void*) GDObjectFactory_create);
}

static void GDObjectFactory_initFields(GDObjectFactory* this) {
    this->SPRITE = "Sprite";
    this->TILE_MAP = "TileMap::TileMap";
    this->PARTICLE_SYSTEM_PARTICLE_EMITTER = "ParticleSystem::ParticleEmitter";
}

void GDObjectFactory_init(GDObjectFactory* this) {
    GDObjectFactory_register();
    GDObjectFactory_staticInit();
    GDObjectFactory_initFields(this);
}

GDObjectFactory* GDObjectFactory_new(void) {
    GDObjectFactory* this = java_object_alloc(sizeof(GDObjectFactory), "GDObjectFactory");
    GDObjectFactory_init(this);
    return this;
}


GDObjectFactory* GDObjectFactory_getInstance(void) {
    GDObjectFactory_staticInit();
        return (GDObjectFactory_staticInit(), GDObjectFactory_instance);
}


GDObject* GDObjectFactory_create(GDObjectFactory* this, JSONObject* jsonObject) {
        GDProjectStrings* gdProjectStrings = GDProjectStrings_getInstance();
        const char* type = JSONObject_getString(jsonObject, gdProjectStrings->TYPE);
        if (strcmp(type, this->SPRITE) == 0) {
            return GDSpriteObject_new(this->SPRITE, jsonObject);
        } else if (strcmp(type, this->PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0) {
            return GDParticleSystemParticleEmitterObject_new(this->PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject);
        } else if (strcmp(type, this->TILE_MAP) == 0) {
            return GDTileMapObject_new(this->TILE_MAP, jsonObject);
        } else {
            return GDObject_new(type, jsonObject);
        }
}

