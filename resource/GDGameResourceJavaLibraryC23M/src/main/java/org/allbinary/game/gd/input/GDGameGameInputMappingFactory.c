// Generated Code Do Not Modify
#include "org/allbinary/game/gd/input/GDGameGameInputMappingFactory.h"
#include "org/allbinary/game/input/GameKeyFactory.h"
#include "org/allbinary/game/input/mapping/GameInputMapping.h"


static GDGameGameInputMappingFactory* GDGameGameInputMappingFactory_SINGLETON;
JAVA_REFS_OF(GDGameGameInputMappingFactory, nullptr, JAVA_FIELD_OFFSET(GDGameGameInputMappingFactory, gameInputMappingArray), -1);





static void GDGameGameInputMappingFactory_staticInitBody(void) {
    J_S(J_SET(GDGameGameInputMappingFactory_SINGLETON, J_X(GDGameGameInputMappingFactory_new())));
}

void GDGameGameInputMappingFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.gd.input.GDGameGameInputMappingFactory", GDGameGameInputMappingFactory_staticInitBody);
}

void GDGameGameInputMappingFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameGameInputMappingFactory", nullptr);
    java_register_class_name("GDGameGameInputMappingFactory", "org.allbinary.game.gd.input.GDGameGameInputMappingFactory");
    java_register_method("GDGameGameInputMappingFactory", "<new>", (void*) GDGameGameInputMappingFactory_new);
    java_register_method("GDGameGameInputMappingFactory", "get", (void*) GDGameGameInputMappingFactory_get);
    java_register_method("GDGameGameInputMappingFactory", "get()", (void*) GDGameGameInputMappingFactory_get);
    java_register_method("GDGameGameInputMappingFactory", "get@1", (void*) GDGameGameInputMappingFactory_get);
    registered = true;
}

static void GDGameGameInputMappingFactory_initFields(GDGameGameInputMappingFactory* this) {
    J_S(J_SET(this->gameInputMappingArray, J_X(JAVA_ARRAY_NEW(GameInputMapping*, 7))));
}


GDGameGameInputMappingFactory* GDGameGameInputMappingFactory_getInstance(void) {
    GDGameGameInputMappingFactory_staticInit();
        return J_X(J_LS(GDGameGameInputMappingFactory_staticInit(), GDGameGameInputMappingFactory_SINGLETON));
}


void GDGameGameInputMappingFactory_init(GDGameGameInputMappingFactory* this) {
    GDGameGameInputMappingFactory_register();
    GDGameGameInputMappingFactory_staticInit();
    GDGameGameInputMappingFactory_initFields(this);
        J_VAR(GameKeyFactory*, gameKeyFactory, J_X(GameKeyFactory_getInstance()));
        J_S(({ auto jo1 = J_X(J_F(this->gameInputMappingArray)); J_SET((*JAVA_AT(jo1, 0)), J_X(GameInputMapping_new("Fire", J_F(gameKeyFactory->KEY_NUM1)))); }));
        J_S(({ auto jo2 = J_X(J_F(this->gameInputMappingArray)); J_SET((*JAVA_AT(jo2, 1)), J_X(GameInputMapping_new("Up", J_F(gameKeyFactory->UP)))); }));
        J_S(({ auto jo3 = J_X(J_F(this->gameInputMappingArray)); J_SET((*JAVA_AT(jo3, 2)), J_X(GameInputMapping_new("Left", J_F(gameKeyFactory->LEFT)))); }));
        J_S(({ auto jo4 = J_X(J_F(this->gameInputMappingArray)); J_SET((*JAVA_AT(jo4, 3)), J_X(GameInputMapping_new("Right", J_F(gameKeyFactory->RIGHT)))); }));
        J_S(({ auto jo5 = J_X(J_F(this->gameInputMappingArray)); J_SET((*JAVA_AT(jo5, 4)), J_X(GameInputMapping_new("Down", J_F(gameKeyFactory->DOWN)))); }));
        J_S(({ auto jo6 = J_X(J_F(this->gameInputMappingArray)); J_SET((*JAVA_AT(jo6, 5)), J_X(GameInputMapping_new("Zoom Out", J_F(gameKeyFactory->KEY_NUM3)))); }));
        J_S(({ auto jo7 = J_X(J_F(this->gameInputMappingArray)); J_SET((*JAVA_AT(jo7, 6)), J_X(GameInputMapping_new("Zoom In", J_F(gameKeyFactory->KEY_NUM0)))); }));
}

GDGameGameInputMappingFactory* GDGameGameInputMappingFactory_new(void) {
    GDGameGameInputMappingFactory* this = JAVA_NEW(GDGameGameInputMappingFactory);
    GDGameGameInputMappingFactory_init(this);
    return this;
}


GameInputMapping** GDGameGameInputMappingFactory_get(GDGameGameInputMappingFactory* this) {
        return J_X(J_F(this->gameInputMappingArray));
}

