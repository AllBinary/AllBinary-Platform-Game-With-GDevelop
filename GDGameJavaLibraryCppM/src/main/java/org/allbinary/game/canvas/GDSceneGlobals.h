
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class GameInputProcessor;
class InputFactory;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDSceneGlobals
            : public virtual Object
             {


            
    public: GDSceneGlobals();
        
    public: std::vector<GameInputProcessor*> anyKeyProcessorArray;

    public: std::vector<GameInputProcessor*> inputProcessorArray;

    public: std::vector<GameInputProcessor*> unmappedInputProcessorArray;

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDSCENEGLOBALS_H_COMPLETE
        #if __has_include(<org/allbinary/game/input/GameInputProcessor.h>)
#include <org/allbinary/game/input/GameInputProcessor.h>
#endif
#if __has_include(<org/allbinary/game/input/InputFactory.h>)
#include <org/allbinary/game/input/InputFactory.h>
#endif

        #endif
    
