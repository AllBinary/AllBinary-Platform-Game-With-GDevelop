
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTSTRINGS_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTSTRINGS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDObjectStrings.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDObjectStrings::GDObjectStrings() {
        }
        auto GDObjectStrings::instance_owner() -> GDObjectStrings* { static std::unique_ptr<GDObjectStrings> value(new GDObjectStrings()); return value.get(); }
GDObjectStrings* GDObjectStrings::instance = nullptr;

    auto GDObjectStrings::getInstance() -> GDObjectStrings* { return instance_owner(); }




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDOBJECTSTRINGS_CPP
