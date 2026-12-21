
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/BaseOffsetBehavior.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

BaseOffsetBehavior::BaseOffsetBehavior() {
        }
        auto BaseOffsetBehavior::instance_owner() -> BaseOffsetBehavior* { static std::unique_ptr<BaseOffsetBehavior> value(new BaseOffsetBehavior()); return value.get(); }
BaseOffsetBehavior* BaseOffsetBehavior::instance = nullptr;

    auto BaseOffsetBehavior::getInstance() -> BaseOffsetBehavior* { return instance_owner(); }


    auto BaseOffsetBehavior::PointX(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto BaseOffsetBehavior::PointY(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_CPP
