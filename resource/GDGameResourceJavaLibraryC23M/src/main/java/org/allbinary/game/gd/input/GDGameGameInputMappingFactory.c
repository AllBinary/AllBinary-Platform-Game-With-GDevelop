// Generated Code Do Not Modify
#include "org/allbinary/game/gd/input/GDGameGameInputMappingFactory.h"
#include "org/allbinary/game/input/GameKeyFactory.h"
#include "org/allbinary/game/input/mapping/GameInputMapping.h"


static GDGameGameInputMappingFactory* GDGameGameInputMappingFactory_SINGLETON;




void GDGameGameInputMappingFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGameGameInputMappingFactory_SINGLETON = GDGameGameInputMappingFactory_new();
}

void GDGameGameInputMappingFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameGameInputMappingFactory", nullptr);
    java_register_method("GDGameGameInputMappingFactory", "<new>", (void*) GDGameGameInputMappingFactory_new);
    java_register_method("GDGameGameInputMappingFactory", "get", (void*) GDGameGameInputMappingFactory_get);
    java_register_method("GDGameGameInputMappingFactory", "get()", (void*) GDGameGameInputMappingFactory_get);
    java_register_method("GDGameGameInputMappingFactory", "get@1", (void*) GDGameGameInputMappingFactory_get);
}

static void GDGameGameInputMappingFactory_initFields(GDGameGameInputMappingFactory* this) {
    this->gameInputMappingArray = ((GameInputMapping**) java_array_new(sizeof(GameInputMapping*), 7));
}


GDGameGameInputMappingFactory* GDGameGameInputMappingFactory_getInstance(void) {
    GDGameGameInputMappingFactory_staticInit();
        return (GDGameGameInputMappingFactory_staticInit(), GDGameGameInputMappingFactory_SINGLETON);
}


void GDGameGameInputMappingFactory_init(GDGameGameInputMappingFactory* this) {
    GDGameGameInputMappingFactory_register();
    GDGameGameInputMappingFactory_staticInit();
    GDGameGameInputMappingFactory_initFields(this);
        GameKeyFactory* gameKeyFactory = GameKeyFactory_getInstance();
        this->gameInputMappingArray[0] = GameInputMapping_new("Fire", gameKeyFactory->KEY_NUM1);
        this->gameInputMappingArray[1] = GameInputMapping_new("Up", gameKeyFactory->UP);
        this->gameInputMappingArray[2] = GameInputMapping_new("Left", gameKeyFactory->LEFT);
        this->gameInputMappingArray[3] = GameInputMapping_new("Right", gameKeyFactory->RIGHT);
        this->gameInputMappingArray[4] = GameInputMapping_new("Down", gameKeyFactory->DOWN);
        this->gameInputMappingArray[5] = GameInputMapping_new("Zoom Out", gameKeyFactory->KEY_NUM3);
        this->gameInputMappingArray[6] = GameInputMapping_new("Zoom In", gameKeyFactory->KEY_NUM0);
}

GDGameGameInputMappingFactory* GDGameGameInputMappingFactory_new(void) {
    GDGameGameInputMappingFactory* this = java_object_alloc(sizeof(GDGameGameInputMappingFactory), "GDGameGameInputMappingFactory");
    GDGameGameInputMappingFactory_init(this);
    return this;
}


GameInputMapping** GDGameGameInputMappingFactory_get(GDGameGameInputMappingFactory* this) {
        return this->gameInputMappingArray;
}

