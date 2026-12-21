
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDINITIALVARIABLES_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDINITIALVARIABLES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDInitialVariables.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDInitialVariables::GDInitialVariables() {
        }
        auto GDInitialVariables::instance_owner() -> GDInitialVariables* { static std::unique_ptr<GDInitialVariables> value(new GDInitialVariables()); return value.get(); }
GDInitialVariables* GDInitialVariables::instance = nullptr;

    auto GDInitialVariables::getInstance() -> GDInitialVariables* { return instance_owner(); }


    auto GDInitialVariables::reset() -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDINITIALVARIABLES_CPP
