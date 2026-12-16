// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDParticleSystemParticleEmitterObject.h"
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#include "org/json/JSONObject.h"




void GDParticleSystemParticleEmitterObject_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDParticleSystemParticleEmitterObject_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDParticleSystemParticleEmitterObject", "GDObject");
}


void GDParticleSystemParticleEmitterObject_init(GDParticleSystemParticleEmitterObject* this, const char* type, JSONObject* jsonObject) {
    GDParticleSystemParticleEmitterObject_register();
    GDParticleSystemParticleEmitterObject_staticInit();
        GDObject_init(&this->base, type, jsonObject);
        GDProjectStrings* projectStrings = GDProjectStrings_getInstance();
}

GDParticleSystemParticleEmitterObject* GDParticleSystemParticleEmitterObject_new(const char* type, JSONObject* jsonObject) {
    GDParticleSystemParticleEmitterObject* this = java_object_alloc(sizeof(GDParticleSystemParticleEmitterObject), "GDParticleSystemParticleEmitterObject");
    GDParticleSystemParticleEmitterObject_init(this, type, jsonObject);
    return this;
}

