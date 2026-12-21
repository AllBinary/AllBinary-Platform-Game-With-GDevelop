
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/special/TempMapMovementBehavior.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/special/TempMovementBehavior.h")
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#elif __has_include("TempMovementBehavior.h")
#include "TempMovementBehavior.h"
#endif


TempMapMovementBehavior::TempMapMovementBehavior() {
        }
        auto TempMapMovementBehavior::instance_owner() -> TempMapMovementBehavior* { static std::unique_ptr<TempMapMovementBehavior> value(new TempMapMovementBehavior()); return value.get(); }
TempMapMovementBehavior* TempMapMovementBehavior::instance = nullptr;

    auto TempMapMovementBehavior::getInstance() -> TempMapMovementBehavior* { return instance_owner(); }




        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_CPP
