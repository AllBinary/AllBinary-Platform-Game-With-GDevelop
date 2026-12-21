
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIORFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIORFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/special/TempMovementBehaviorFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/special/TempMovementBehavior.h")
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#elif __has_include("TempMovementBehavior.h")
#include "TempMovementBehavior.h"
#endif


TempMovementBehaviorFactory::TempMovementBehaviorFactory() : movementBehavior(TempMovementBehavior::NULL_TEMP_MOVEMENT_BEHAVIOR) {
        }
        auto TempMovementBehaviorFactory::instance_owner() -> TempMovementBehaviorFactory* { static std::unique_ptr<TempMovementBehaviorFactory> value(new TempMovementBehaviorFactory()); return value.get(); }
TempMovementBehaviorFactory* TempMovementBehaviorFactory::instance = nullptr;

    auto TempMovementBehaviorFactory::getInstance() -> TempMovementBehaviorFactory* { return instance_owner(); }




        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIORFACTORY_CPP
