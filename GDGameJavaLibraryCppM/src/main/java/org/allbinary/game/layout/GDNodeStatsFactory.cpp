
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDNodeStatsFactory.h"
        
#include <org/allbinary/game/canvas/GD0SpecialAnimation.h>
#include <org/allbinary/game/canvas/GD1SpecialAnimation.h>
#include <org/allbinary/game/map/GDGeographicMap.h>
#include <org/allbinary/animation/image/ImageArraySpecialAnimation.h>
#include <org/allbinary/animation/special/TitleAnimation.h>
#include <org/allbinary/animation/IndexedAnimationBehavior.h>
#include <org/allbinary/game/layout/GDNodeStatsFactory.h>
#include <org/allbinary/logic/io/AbFileInputStream.h>
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/string/StringMaker.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layout/BaseGDNodeStats.h")
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#elif __has_include("BaseGDNodeStats.h")
#include "BaseGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/CallCountGDNodeStats.h")
#include "org/allbinary/game/layout/CallCountGDNodeStats.h"
#elif __has_include("CallCountGDNodeStats.h")
#include "CallCountGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/CallStackGDNodeStats.h")
#include "org/allbinary/game/layout/CallStackGDNodeStats.h"
#elif __has_include("CallStackGDNodeStats.h")
#include "CallStackGDNodeStats.h"
#endif


GDNodeStatsFactory::GDNodeStatsFactory() : callCountGDNodeStats(new CallCountGDNodeStats()), callStackGDNodeStats(new CallStackGDNodeStats()) {
        }
        auto GDNodeStatsFactory::instance_owner() -> BaseGDNodeStats* { static std::unique_ptr<BaseGDNodeStats> value(new BaseGDNodeStats()); return value.get(); }
BaseGDNodeStats* GDNodeStatsFactory::instance = nullptr;

    auto GDNodeStatsFactory::getInstance() -> BaseGDNodeStats* { return instance_owner(); }


    auto GDNodeStatsFactory::reset() -> void{
this->callCountGDNodeStats->reset();
    
this->callStackGDNodeStats->reset();
    
}


    auto GDNodeStatsFactory::push(int32_t index, int32_t name) -> void{
this->callCountGDNodeStats->push(index, name);
    
this->callStackGDNodeStats->push(index, name);
    
}


    auto GDNodeStatsFactory::log(StringMaker* stringBuilder, Object* anyType) -> void{
this->callCountGDNodeStats->log(stringBuilder);
    
this->callStackGDNodeStats->log(stringBuilder, anyType);
    
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_CPP
