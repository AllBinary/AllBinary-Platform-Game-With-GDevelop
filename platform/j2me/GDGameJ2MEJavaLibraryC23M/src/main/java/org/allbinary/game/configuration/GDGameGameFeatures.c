// Generated Code Do Not Modify
#include "org/allbinary/game/configuration/GDGameGameFeatures.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.h"
#include "org/allbinary/game/configuration/feature/GameFeatureFactory.h"
#include "org/allbinary/game/configuration/feature/SensorFeatureFactory.h"
#if __has_include("org/allbinary/game/configuration/GameConfigurationSingleton.h")
#include "org/allbinary/game/configuration/GameConfigurationSingleton.h"
#endif
#if __has_include("org/allbinary/game/configuration/GameConfigurationCentral.h")
#include "org/allbinary/game/configuration/GameConfigurationCentral.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.h")
#include "org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.h"
#endif





void GDGameGameFeatures_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameGameFeatures_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameGameFeatures", nullptr);
    java_register_method("GDGameGameFeatures", "<new>", (void*) GDGameGameFeatures_new);
    java_register_method("GDGameGameFeatures", "init", (void*) GDGameGameFeatures_initMethod);
    java_register_method("GDGameGameFeatures", "init()", (void*) GDGameGameFeatures_initMethod);
    java_register_method("GDGameGameFeatures", "init@1", (void*) GDGameGameFeatures_initMethod);
}

static void GDGameGameFeatures_initFields(GDGameGameFeatures* this) {
    this->GRAPHICS_OPTIONS = "Graphics Options";
}


void GDGameGameFeatures_init(GDGameGameFeatures* this) {
    GDGameGameFeatures_register();
    GDGameGameFeatures_staticInit();
    GDGameGameFeatures_initFields(this);
}

GDGameGameFeatures* GDGameGameFeatures_new(void) {
    GDGameGameFeatures* this = java_object_alloc(sizeof(GDGameGameFeatures), "GDGameGameFeatures");
    GDGameGameFeatures_init(this);
    return this;
}


void GDGameGameFeatures_initMethod(GDGameGameFeatures* this) {
        SensorFeatureFactory* sensorFeatureFactory = SensorFeatureFactory_getInstance();
        GameFeatureFactory* gameFeatureFactory = GameFeatureFactory_getInstance();
        GameConfigurationSingleton* gameConfigurationSingleton = GameConfigurationSingleton_getInstance();
        GameConfigurationCentral* gameConfigurationCentral = GameConfigurationCentral_getInstance();
        ({ void* c23_receiver = (void*) (gameConfigurationSingleton); ((typeof(&GameConfigurationSingleton_add)) java_virtual_method(c23_receiver, "add", "add(GameConfiguration|)", (void*) &GameConfigurationSingleton_add))(c23_receiver, gameConfigurationCentral->VIBRATION); });
        ({ void* c23_receiver = (void*) (gameConfigurationSingleton); ((typeof(&GameConfigurationSingleton_add)) java_virtual_method(c23_receiver, "add", "add(GameConfiguration|)", (void*) &GameConfigurationSingleton_add))(c23_receiver, gameConfigurationCentral->ORIENTATION); });
        ({ void* c23_receiver = (void*) (gameConfigurationSingleton); ((typeof(&GameConfigurationSingleton_add)) java_virtual_method(c23_receiver, "add", "add(GameConfiguration|)", (void*) &GameConfigurationSingleton_add))(c23_receiver, gameConfigurationCentral->SPEED); });
        BasicArrayList* multipleList = BasicArrayListD_new();
        ({ void* c23_receiver = (void*) (multipleList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, gameFeatureFactory->SOUND); });
        ({ void* c23_receiver = (void*) (multipleList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, gameFeatureFactory->SCREEN_SHAKE); });
        ({ void* c23_receiver = (void*) (GameFeatureChoiceGroups_getMultipleInstance()); ((typeof(&GameFeatureChoiceGroups_add)) java_virtual_method(c23_receiver, "add", "add(String|BasicArrayList|)", (void*) &GameFeatureChoiceGroups_add))(c23_receiver, this->GRAPHICS_OPTIONS, multipleList); });
}

