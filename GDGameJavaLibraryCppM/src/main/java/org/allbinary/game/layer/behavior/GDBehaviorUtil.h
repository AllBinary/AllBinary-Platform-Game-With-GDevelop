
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_H
        #define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/behavior/DraggableBehavior.h") && __has_include("DraggableBehavior.h")
#include "DraggableBehavior.h"
#else
class DraggableBehavior;
#endif
#if !__has_include("org/allbinary/game/layer/behavior/PathFindingBehavior.h") && __has_include("PathFindingBehavior.h")
#include "PathFindingBehavior.h"
#else
class PathFindingBehavior;
#endif
#if !__has_include("org/allbinary/game/layer/behavior/GDBehavior.h") && __has_include("GDBehavior.h")
#include "GDBehavior.h"
#else
class GDBehavior;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDBehaviorUtil
            : public virtual Object
             {

    private: static GDBehaviorUtil* instance_owner();
    private: static GDBehaviorUtil* instance;

    public: static GDBehaviorUtil* getInstance();


            
    public: GDBehaviorUtil();
        
    public: const int32_t PATHFINDING_BEHAVIOR_INDEX = 0;

    public: const int32_t DRAGGABLE_BEHAVIOR_INDEX = 1;

    public: const int32_t MAX;

    public: GDBehavior* getInstance(int32_t index);

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_GDBEHAVIORUTIL_H_COMPLETE
        #if __has_include("org/allbinary/game/layer/behavior/DraggableBehavior.h")
#include "org/allbinary/game/layer/behavior/DraggableBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/behavior/PathFindingBehavior.h")
#include "org/allbinary/game/layer/behavior/PathFindingBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#endif

        #endif
    
