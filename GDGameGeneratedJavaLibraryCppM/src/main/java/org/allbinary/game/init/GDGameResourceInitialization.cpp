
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
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDGAMERESOURCEINITIALIZATION_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDGAMERESOURCEINITIALIZATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDGameResourceInitialization.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/resource/ResourceInitialization.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameResourceInitialization::GDGameResourceInitialization(JavaBlank javaBlank) : ResourceInitialization(javaBlank) {
            (void) javaBlank;
        }

        
GDGameResourceInitialization::GDGameResourceInitialization() : GDGameResourceInitialization(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameResourceInitialization::javaConstruct() -> void
            {
        (JavaTemps(), JavaSuper<ResourceInitialization>{this});
}


                //@Throws(Exception.constructor)
            
    auto GDGameResourceInitialization::init() -> void{
(JavaTemps(), ResourceInitialization::init());
    
}




        #endif //ORG_ALLBINARY_GAME_INIT_GDGAMERESOURCEINITIALIZATION_CPP
