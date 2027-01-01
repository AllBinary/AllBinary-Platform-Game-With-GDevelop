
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
        



        #ifndef ORG_ALLBINARY_GAME_INPUT_GDRGAMEINPUTPROCESSOR_CPP
        #define ORG_ALLBINARY_GAME_INPUT_GDRGAMEINPUTPROCESSOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/input/GDRGameInputProcessor.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/input/event/GameKeyEvent.h>

      
#include <org/allbinary/layer/AllBinaryLayerManager.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/input/GameInputProcessor.h")
#include "org/allbinary/game/input/GameInputProcessor.h"
#elif __has_include("GameInputProcessor.h")
#include "GameInputProcessor.h"
#endif


GDRGameInputProcessor::GDRGameInputProcessor() : GDRGameInputProcessor(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDRGameInputProcessor::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GameInputProcessor>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDRGameInputProcessor::GDRGameInputProcessor(JavaBlank javaBlank) : GameInputProcessor(javaBlank) {
            (void) javaBlank;
        }

        
                //@Throws(Exception.constructor)
            
    auto GDRGameInputProcessor::processReleasedEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent) -> void{
}


    auto GDRGameInputProcessor::javaFields() -> void{
(JavaTemps(), this->releasedGameInputProcessor= javaFresh(GameInputProcessor::getInstance()));
    
}




        #endif //ORG_ALLBINARY_GAME_INPUT_GDRGAMEINPUTPROCESSOR_CPP
