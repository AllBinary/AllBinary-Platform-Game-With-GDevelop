
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2025 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_OFFSETBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_OFFSETBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/OffsetBehavior.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layout/BaseOffsetBehavior.h")
#include "org/allbinary/game/layout/BaseOffsetBehavior.h"
#elif __has_include("BaseOffsetBehavior.h")
#include "BaseOffsetBehavior.h"
#endif


OffsetBehavior::OffsetBehavior() {
        }
        
    auto OffsetBehavior::getInstance() -> OffsetBehavior* { return instance_owner(); }

auto OffsetBehavior::instance_owner() -> OffsetBehavior* { static std::unique_ptr<OffsetBehavior> value(new OffsetBehavior()); return value.get(); }
OffsetBehavior* OffsetBehavior::instance = nullptr;

    auto OffsetBehavior::PointX(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}


    auto OffsetBehavior::PointY(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value;
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_OFFSETBEHAVIOR_CPP
