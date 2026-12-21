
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDSceneGlobals.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/game/input/GameInputProcessor.h>

      
#include <org/allbinary/game/input/InputFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDSceneGlobals::GDSceneGlobals() : anyKeyProcessorArray(std::vector<GameInputProcessor*>(1)), inputProcessorArray(std::vector<GameInputProcessor*>(InputFactory::getInstance()->MAX)), unmappedInputProcessorArray(std::vector<GameInputProcessor*>(InputFactory::getInstance()->MAX)) {
        }
        


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_CPP
