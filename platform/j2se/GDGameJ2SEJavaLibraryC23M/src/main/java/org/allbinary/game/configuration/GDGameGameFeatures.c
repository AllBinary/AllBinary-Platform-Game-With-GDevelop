// Generated Code Do Not Modify
#include "org/allbinary/game/configuration/GDGameGameFeatures.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/game/configuration/GameConfigurationCentral.h"
#include "org/allbinary/game/configuration/GameConfigurationSingleton.h"
#include "org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.h"
#include "org/allbinary/game/configuration/feature/GameFeatureFactory.h"
#include "org/allbinary/game/configuration/feature/SensorFeatureFactory.h"
#if __has_include("org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.h")
#include "org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.h"
#endif


JAVA_REFS_OF(GDGameGameFeatures, nullptr, JAVA_FIELD_OFFSET(GDGameGameFeatures, GRAPHICS_OPTIONS), -1);




static void GDGameGameFeatures_staticInitBody(void) {
}

void GDGameGameFeatures_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.configuration.GDGameGameFeatures", GDGameGameFeatures_staticInitBody);
}

void GDGameGameFeatures_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameGameFeatures", nullptr);
    java_register_class_name("GDGameGameFeatures", "org.allbinary.game.configuration.GDGameGameFeatures");
    java_register_interfaces("GDGameGameFeatures", " InitInterface ");
    java_register_method("GDGameGameFeatures", "<new>", (void*) GDGameGameFeatures_new);
    java_register_method("GDGameGameFeatures", "init", (void*) GDGameGameFeatures_initMethod);
    java_register_method("GDGameGameFeatures", "init()", (void*) GDGameGameFeatures_initMethod);
    java_register_method("GDGameGameFeatures", "init@1", (void*) GDGameGameFeatures_initMethod);
    registered = true;
}

static void GDGameGameFeatures_initFields(GDGameGameFeatures* this) {
    J_S(J_SET(this->GRAPHICS_OPTIONS, "Graphics Options"));
}


void GDGameGameFeatures_init(GDGameGameFeatures* this) {
    GDGameGameFeatures_register();
    GDGameGameFeatures_staticInit();
    GDGameGameFeatures_initFields(this);
}

GDGameGameFeatures* GDGameGameFeatures_new(void) {
    GDGameGameFeatures* this = JAVA_NEW(GDGameGameFeatures);
    GDGameGameFeatures_init(this);
    return this;
}


void GDGameGameFeatures_initMethod(GDGameGameFeatures* this) {
        J_VAR(SensorFeatureFactory*, sensorFeatureFactory, J_X(SensorFeatureFactory_getInstance()));
        J_VAR(GameFeatureFactory*, gameFeatureFactory, J_X(GameFeatureFactory_getInstance()));
        J_VAR(GameConfigurationSingleton*, gameConfigurationSingleton, J_X(GameConfigurationSingleton_getInstance()));
        J_VAR(GameConfigurationCentral*, gameConfigurationCentral, J_X(GameConfigurationCentral_getInstance()));
        J_S(({ void* c23_receiver = (void*) (gameConfigurationSingleton); ((typeof(&GameConfigurationSingleton_add)) java_virtual_method(c23_receiver, "add", "add(GameConfiguration|)", (void*) &GameConfigurationSingleton_add))(c23_receiver, J_F(gameConfigurationCentral->VIBRATION)); }));
        J_S(({ void* c23_receiver = (void*) (gameConfigurationSingleton); ((typeof(&GameConfigurationSingleton_add)) java_virtual_method(c23_receiver, "add", "add(GameConfiguration|)", (void*) &GameConfigurationSingleton_add))(c23_receiver, J_F(gameConfigurationCentral->ORIENTATION)); }));
        J_S(({ void* c23_receiver = (void*) (gameConfigurationSingleton); ((typeof(&GameConfigurationSingleton_add)) java_virtual_method(c23_receiver, "add", "add(GameConfiguration|)", (void*) &GameConfigurationSingleton_add))(c23_receiver, J_F(gameConfigurationCentral->SPEED)); }));
        J_VAR(BasicArrayList*, multipleList, J_X(BasicArrayListD_new()));
        J_S(({ void* c23_receiver = (void*) (multipleList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_F(gameFeatureFactory->SOUND)); }));
        J_S(({ void* c23_receiver = (void*) (multipleList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_F(gameFeatureFactory->SCREEN_SHAKE)); }));
        J_S(({ void* c23_receiver = (void*) (J_X(GameFeatureChoiceGroups_getMultipleInstance())); ((typeof(&GameFeatureChoiceGroups_add)) java_virtual_method(c23_receiver, "add", "add(String|BasicArrayList|)", (void*) &GameFeatureChoiceGroups_add))(c23_receiver, "Graphics Options", multipleList); }));
}

