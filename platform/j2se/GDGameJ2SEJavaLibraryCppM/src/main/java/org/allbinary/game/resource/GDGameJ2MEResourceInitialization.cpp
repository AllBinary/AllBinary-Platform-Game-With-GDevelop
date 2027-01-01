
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
        



        #ifndef ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_CPP
        #define ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/resource/GDGameJ2MEResourceInitialization.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/init/GDGameResourceInitialization.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameJ2MEResourceInitialization::GDGameJ2MEResourceInitialization() : GDGameJ2MEResourceInitialization(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameJ2MEResourceInitialization::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDGameResourceInitialization>{this});
        }
        
GDGameJ2MEResourceInitialization::GDGameJ2MEResourceInitialization(JavaBlank javaBlank) : GDGameResourceInitialization(javaBlank) {
            (void) javaBlank;
        }

        
                //@Throws(Exception.constructor)
            
    auto GDGameJ2MEResourceInitialization::init() -> void{
(JavaTemps(), GDGameResourceInitialization::init());
    
}




        #endif //ORG_ALLBINARY_GAME_RESOURCE_GDGAMEJ2MERESOURCEINITIALIZATION_CPP
