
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


GDBehaviorUtil::GDBehaviorUtil() : GDBehaviorUtil(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDBehaviorUtil::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDBehaviorUtil::GDBehaviorUtil(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDBehaviorUtil::instance_owner() -> JavaVar<GDBehaviorUtil*>& { static JavaOnce<JavaVar<GDBehaviorUtil*>> value; return value.get([](JavaVar<GDBehaviorUtil*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDBehaviorUtil>().get())); }); }
/*final*/JavaFin<GDBehaviorUtil*> GDBehaviorUtil::instance = std::move(GDBehaviorUtil::instance_owner());

    auto GDBehaviorUtil::getInstance() -> GDBehaviorUtil* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDBehaviorUtil::getInstance(int32_t index) -> GDBehavior*{

                        if(index == this->PATHFINDING_BEHAVIOR_INDEX)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(PathFindingBehavior::getInstance());;

                                    }
                                
                             else 
                        if(index == this->DRAGGABLE_BEHAVIOR_INDEX)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(DraggableBehavior::getInstance());;

                                    }
                                
                        else {
                            throw (JavaTemps(), RuntimeException());

                        }
                            
}


    auto GDBehaviorUtil::javaFields() -> void{
this->TOPDOWNMOVEMENT_BEHAVIOR_INDEX= this->PHYSICS2_BEHAVIOR_INDEX +1;
    
this->SPRITEPROJECTION_BEHAVIOR_INDEX= this->TOPDOWNMOVEMENT_BEHAVIOR_INDEX +1;
    
this->MAX= this->SPRITEPROJECTION_BEHAVIOR_INDEX +1;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_CPP
