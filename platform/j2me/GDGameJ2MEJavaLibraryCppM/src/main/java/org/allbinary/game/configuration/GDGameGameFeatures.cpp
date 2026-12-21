
        /*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
                *  
                *  By agreeing to this license you and any business entity you represent are
                *  legally bound to the AllBinary Open License Version 1 legal agreement.
                *  
                *  You may obtain the AllBinary Open License Version 1 legal agreement from
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
                *  
                *  Created By: Travis Berthelot  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_CPP
        #define ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/configuration/GDGameGameFeatures.h"
        
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/mapping/InputToGameKeyMapping.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.h>

      
#include <org/allbinary/game/configuration/feature/GameFeatureFactory.h>

      
#include <org/allbinary/game/configuration/feature/SensorFeatureFactory.h>

      
#include <org/allbinary/init/InitInterface.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/configuration/GameConfigurationSingleton.h")
#include "org/allbinary/game/configuration/GameConfigurationSingleton.h"
#elif __has_include("GameConfigurationSingleton.h")
#include "GameConfigurationSingleton.h"
#endif
#if __has_include("org/allbinary/game/configuration/GameConfigurationCentral.h")
#include "org/allbinary/game/configuration/GameConfigurationCentral.h"
#elif __has_include("GameConfigurationCentral.h")
#include "GameConfigurationCentral.h"
#endif


GDGameGameFeatures::GDGameGameFeatures(){
}


    auto GDGameGameFeatures::init() -> void{

    SensorFeatureFactory* sensorFeatureFactory = SensorFeatureFactory::getInstance();;
    

    GameFeatureFactory* gameFeatureFactory = GameFeatureFactory::getInstance();;
    

    GameConfigurationSingleton* gameConfigurationSingleton = GameConfigurationSingleton::getInstance();;
    

    GameConfigurationCentral* gameConfigurationCentral = GameConfigurationCentral::getInstance();;
    
gameConfigurationSingleton->add(gameConfigurationCentral->VIBRATION);
    
gameConfigurationSingleton->add(gameConfigurationCentral->ORIENTATION);
    
gameConfigurationSingleton->add(gameConfigurationCentral->SPEED);
    

    BasicArrayList* multipleList = new BasicArrayListD();;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(multipleList, gameFeatureFactory->SOUND));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(multipleList, gameFeatureFactory->SCREEN_SHAKE));;
    
GameFeatureChoiceGroups::getMultipleInstance()->add(this->GRAPHICS_OPTIONS, multipleList);
    
}




        #endif //ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_CPP
