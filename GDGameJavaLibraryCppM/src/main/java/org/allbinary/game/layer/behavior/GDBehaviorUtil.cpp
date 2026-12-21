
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_CPP
        #define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/behavior/GDBehaviorUtil.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/behavior/DraggableBehavior.h")
#include "org/allbinary/game/layer/behavior/DraggableBehavior.h"
#elif __has_include("DraggableBehavior.h")
#include "DraggableBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/behavior/PathFindingBehavior.h")
#include "org/allbinary/game/layer/behavior/PathFindingBehavior.h"
#elif __has_include("PathFindingBehavior.h")
#include "PathFindingBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#elif __has_include("GDBehavior.h")
#include "GDBehavior.h"
#endif


GDBehaviorUtil::GDBehaviorUtil() : MAX(this->DRAGGABLE_BEHAVIOR_INDEX +1) {
        }
        auto GDBehaviorUtil::instance_owner() -> GDBehaviorUtil* { static std::unique_ptr<GDBehaviorUtil> value(new GDBehaviorUtil()); return value.get(); }
GDBehaviorUtil* GDBehaviorUtil::instance = nullptr;

    auto GDBehaviorUtil::getInstance() -> GDBehaviorUtil* { return instance_owner(); }


    auto GDBehaviorUtil::getInstance(int32_t index) -> GDBehavior*{

                        if(index == this->PATHFINDING_BEHAVIOR_INDEX)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return PathFindingBehavior::getInstance();;

                                    }
                                
                             else 
                        if(index == this->DRAGGABLE_BEHAVIOR_INDEX)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return DraggableBehavior::getInstance();;

                                    }
                                
                        else {
                            


                            throw RuntimeException();
                    

                        }
                            
}




        #endif //ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_CPP
