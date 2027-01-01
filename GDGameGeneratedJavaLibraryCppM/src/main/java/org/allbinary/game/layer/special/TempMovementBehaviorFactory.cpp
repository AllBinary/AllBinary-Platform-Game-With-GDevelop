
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIORFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIORFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/special/TempMovementBehaviorFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/special/TempMovementBehavior.h")
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#elif __has_include("TempMovementBehavior.h")
#include "TempMovementBehavior.h"
#endif


TempMovementBehaviorFactory::TempMovementBehaviorFactory() : TempMovementBehaviorFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto TempMovementBehaviorFactory::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
TempMovementBehaviorFactory::TempMovementBehaviorFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto TempMovementBehaviorFactory::instance_owner() -> JavaVar<TempMovementBehaviorFactory*>& { static JavaOnce<JavaVar<TempMovementBehaviorFactory*>> value; return value.get([](JavaVar<TempMovementBehaviorFactory*>& made) { made = (JavaTemps(), javaFresh(JavaNew<TempMovementBehaviorFactory>().get())); }); }
/*final*/JavaFin<TempMovementBehaviorFactory*> TempMovementBehaviorFactory::instance = std::move(TempMovementBehaviorFactory::instance_owner());

    auto TempMovementBehaviorFactory::getInstance() -> TempMovementBehaviorFactory* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto TempMovementBehaviorFactory::javaFields() -> void{
this->movementBehavior= TempMovementBehavior::NULL_TEMP_MOVEMENT_BEHAVIOR;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIORFACTORY_CPP
