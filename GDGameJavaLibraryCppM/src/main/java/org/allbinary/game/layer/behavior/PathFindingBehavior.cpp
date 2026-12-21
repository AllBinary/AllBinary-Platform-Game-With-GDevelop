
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/behavior/PathFindingBehavior.h"
        
#include <org/allbinary/game/layer/waypoint/GDWaypointBehavior2.h>
#include <string>
#include <type_traits>
#include <vector>
template<class T, class A> static bool cppDesktopNull(const std::vector<T,A>& value) { return value.empty(); }
template<class T> static bool cppDesktopNull(const T& value) {
    if constexpr (std::is_same_v<T, std::string>) return value.empty();
    else if constexpr (std::is_pointer_v<T>) return value == nullptr;
    else return false;
}


            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/PathFindingLayerInterface.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#elif __has_include("GDBehavior.h")
#include "GDBehavior.h"
#endif

auto PathFindingBehavior::instance_owner() -> PathFindingBehavior* { static std::unique_ptr<PathFindingBehavior> value(new PathFindingBehavior()); return value.get(); }
PathFindingBehavior* PathFindingBehavior::instance = nullptr;

    auto PathFindingBehavior::getInstance() -> PathFindingBehavior* { return instance_owner(); }


PathFindingBehavior::PathFindingBehavior(){
}


    auto PathFindingBehavior::process(BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) -> bool{

    GDGameLayer* gameLayer = dynamic_cast<GDGameLayer*>(gameLayerList->get(index));;
    

    GDObject* gdObject = gameLayer->gdObject;;
    

                        if(gdObject == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto PathFindingBehavior::setTarget(GDGameLayer* sourceGameLayer, GDGameLayer* targetGameLayer, int32_t x, int32_t y) -> void{
targetGameLayer->setAllBinaryGameLayerManager(sourceGameLayer->allBinaryGameLayerManagerP);
    

    PathFindingLayerInterface* pathFindingLayerInterface = (dynamic_cast<PathFindingLayerInterface*>(sourceGameLayer));;
    
pathFindingLayerInterface->setTarget(dynamic_cast<PathFindingLayerInterface*>(targetGameLayer));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_CPP
