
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
        



        #ifndef ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_H
        #define ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class BasicArrayList;
class BasicArrayListD;
class GameFeatureChoiceGroups;
class GameFeatureFactory;
class SensorFeatureFactory;
#include <org/allbinary/init/InitInterface.h>
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/configuration/GameConfigurationSingleton.h") && __has_include("GameConfigurationSingleton.h")
#include "GameConfigurationSingleton.h"
#else
class GameConfigurationSingleton;
#endif
#if !__has_include("org/allbinary/game/configuration/GameConfigurationCentral.h") && __has_include("GameConfigurationCentral.h")
#include "GameConfigurationCentral.h"
#else
class GameConfigurationCentral;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameGameFeatures
            : public virtual Object
            , public virtual InitInterface {

    private: const std::string GRAPHICS_OPTIONS = "Graphics Options";

public: GDGameGameFeatures();

    public: void init();

};

            


        #endif //ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CONFIGURATION_GDGAMEGAMEFEATURES_H_COMPLETE
        #if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.h>)
#include <org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/GameFeatureFactory.h>)
#include <org/allbinary/game/configuration/feature/GameFeatureFactory.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/SensorFeatureFactory.h>)
#include <org/allbinary/game/configuration/feature/SensorFeatureFactory.h>
#endif
#if __has_include(<org/allbinary/init/InitInterface.h>)
#include <org/allbinary/init/InitInterface.h>
#endif
#if __has_include("org/allbinary/game/configuration/GameConfigurationSingleton.h")
#include "org/allbinary/game/configuration/GameConfigurationSingleton.h"
#endif
#if __has_include("org/allbinary/game/configuration/GameConfigurationCentral.h")
#include "org/allbinary/game/configuration/GameConfigurationCentral.h"
#endif

        #endif
    
