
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDNodeUtil.h"
        
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Integer.h"
        
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layout/GDNode.h")
#include "org/allbinary/game/layout/GDNode.h"
#elif __has_include("GDNode.h")
#include "GDNode.h"
#endif
#if __has_include("org/allbinary/game/layout/GDNodes.h")
#include "org/allbinary/game/layout/GDNodes.h"
#elif __has_include("GDNodes.h")
#include "GDNodes.h"
#endif


GDNodeUtil::GDNodeUtil() : NULL_GDNODE(new GDNode(Integer.MIN_VALUE)), gdNodesList(new BasicArrayListD()) {
        }
        auto GDNodeUtil::instance_owner() -> GDNodeUtil* { static std::unique_ptr<GDNodeUtil> value(new GDNodeUtil()); return value.get(); }
GDNodeUtil* GDNodeUtil::instance = nullptr;

    auto GDNodeUtil::getInstance() -> GDNodeUtil* { return instance_owner(); }


    auto GDNodeUtil::getOrCreateInstance(int32_t index) -> GDNodes*{

        while(index > this->gdNodesList->size() -1)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->gdNodesList, new GDNodes()));;
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast<GDNodes*>(this->gdNodesList->get(index));
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDNODEUTIL_CPP
