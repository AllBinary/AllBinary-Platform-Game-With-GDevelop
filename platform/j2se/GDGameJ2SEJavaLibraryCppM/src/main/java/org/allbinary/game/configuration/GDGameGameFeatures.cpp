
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
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/allbinary/game/configuration/GameConfigurationCentral.h>

      
#include <org/allbinary/game/configuration/GameConfigurationSingleton.h>

      
#include <org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.h>

      
#include <org/allbinary/game/configuration/feature/GameFeatureFactory.h>

      
#include <org/allbinary/game/configuration/feature/SensorFeatureFactory.h>

      
#include <org/allbinary/init/InitInterface.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameGameFeatures::GDGameGameFeatures(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDGameGameFeatures::GDGameGameFeatures() : GDGameGameFeatures(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameGameFeatures::javaConstruct() -> void
            {
}


    auto GDGameGameFeatures::init() -> void{

    JavaFin<SensorFeatureFactory*> sensorFeatureFactory = (JavaTemps(), javaFresh(SensorFeatureFactory::getInstance()));;
    

    JavaFin<GameFeatureFactory*> gameFeatureFactory = (JavaTemps(), javaFresh(GameFeatureFactory::getInstance()));;
    

    JavaFin<GameConfigurationSingleton*> gameConfigurationSingleton = (JavaTemps(), javaFresh(GameConfigurationSingleton::getInstance()));;
    

    JavaFin<GameConfigurationCentral*> gameConfigurationCentral = (JavaTemps(), javaFresh(GameConfigurationCentral::getInstance()));;
    
(JavaTemps(), gameConfigurationSingleton->add(JavaTemps().keep(gameConfigurationCentral->VIBRATION)));
    
(JavaTemps(), gameConfigurationSingleton->add(JavaTemps().keep(gameConfigurationCentral->ORIENTATION)));
    
(JavaTemps(), gameConfigurationSingleton->add(JavaTemps().keep(gameConfigurationCentral->SPEED)));
    

    JavaFin<BasicArrayList*> multipleList = (JavaTemps(), javaFresh(JavaNew<BasicArrayListD>().get()));;
    
(JavaTemps(), multipleList->add(JavaTemps().keep(gameFeatureFactory->SOUND)));
    
(JavaTemps(), multipleList->add(JavaTemps().keep(gameFeatureFactory->SCREEN_SHAKE)));
    
(JavaTemps(), javaHere(JavaTemps().keep(GameFeatureChoiceGroups::getMultipleInstance()))->add(javaRaw(this->GRAPHICS_OPTIONS), javaRaw(multipleList)));
    
}




        #endif //ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_CPP
