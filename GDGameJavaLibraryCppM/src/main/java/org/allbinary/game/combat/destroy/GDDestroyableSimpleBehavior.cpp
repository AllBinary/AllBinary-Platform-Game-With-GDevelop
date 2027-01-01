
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
        



        #ifndef ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h")
#include "org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h"
#elif __has_include("DestroyableSimpleBehavior.h")
#include "DestroyableSimpleBehavior.h"
#endif


GDDestroyableSimpleBehavior::GDDestroyableSimpleBehavior(JavaBlank javaBlank) : DestroyableSimpleBehavior(javaBlank) {
            (void) javaBlank;
        }

        
GDDestroyableSimpleBehavior::GDDestroyableSimpleBehavior(CollidableCompositeLayer* ownerLayer) : GDDestroyableSimpleBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(ownerLayer));
        }
        
auto GDDestroyableSimpleBehavior::javaConstruct(CollidableCompositeLayer* ownerLayer) -> void
            {
        (JavaTemps(), JavaSuper<DestroyableSimpleBehavior>{this, ownerLayer});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
}


    auto GDDestroyableSimpleBehavior::setDestroyed(bool destroyed) -> void{
(JavaTemps(), DestroyableSimpleBehavior::setDestroyed(destroyed));
    
}


    auto GDDestroyableSimpleBehavior::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
}




        #endif //ORG_ALLBINARY_GAME_COMBAT_DESTROY_GDDESTROYABLESIMPLEBEHAVIOR_CPP
