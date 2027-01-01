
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


GDNodeStatsFactory::GDNodeStatsFactory() : GDNodeStatsFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDNodeStatsFactory::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<BaseGDNodeStats>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDNodeStatsFactory::GDNodeStatsFactory(JavaBlank javaBlank) : BaseGDNodeStats(javaBlank) {
            (void) javaBlank;
        }

        auto GDNodeStatsFactory::instance_owner() -> JavaVar<BaseGDNodeStats*>& { static JavaOnce<JavaVar<BaseGDNodeStats*>> value; return value.get([](JavaVar<BaseGDNodeStats*>& made) { made = (JavaTemps(), javaFresh(JavaNew<BaseGDNodeStats>().get())); }); }
/*final*/JavaFin<BaseGDNodeStats*> GDNodeStatsFactory::instance = std::move(GDNodeStatsFactory::instance_owner());

    auto GDNodeStatsFactory::getInstance() -> BaseGDNodeStats* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDNodeStatsFactory::reset() -> void{
(JavaTemps(), javaHere(this->callCountGDNodeStats)->reset());
    
(JavaTemps(), javaHere(this->callStackGDNodeStats)->reset());
    
}


    auto GDNodeStatsFactory::push(int32_t index, int32_t name) -> void{
(JavaTemps(), javaHere(this->callCountGDNodeStats)->push(index, name));
    
(JavaTemps(), javaHere(this->callStackGDNodeStats)->push(index, name));
    
}


    auto GDNodeStatsFactory::log(StringMaker* stringBuilder, Object* anyType) -> void{
(JavaTemps(), javaHere(this->callCountGDNodeStats)->log(stringBuilder));
    
(JavaTemps(), javaHere(this->callStackGDNodeStats)->log(stringBuilder, anyType));
    
}


    auto GDNodeStatsFactory::javaFields() -> void{
(JavaTemps(), this->callCountGDNodeStats= javaFresh(JavaNew<CallCountGDNodeStats>().get()));
    
(JavaTemps(), this->callStackGDNodeStats= javaFresh(JavaNew<CallStackGDNodeStats>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDNODESTATSFACTORY_CPP
