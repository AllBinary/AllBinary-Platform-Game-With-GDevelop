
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDObjectFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#elif __has_include("GDObject.h")
#include "GDObject.h"
#endif


GDObjectFactory::GDObjectFactory() : GDObjectFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDObjectFactory::javaConstruct() -> void {
        }
        
GDObjectFactory::GDObjectFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDObjectFactory::get(int32_t width, int32_t height, std::string name) -> GDObject*{
throw (JavaTemps(), RuntimeException());
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTFACTORY_CPP
