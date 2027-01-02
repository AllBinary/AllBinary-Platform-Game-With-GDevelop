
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/special/TempMovementBehavior.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

TempMovementBehavior::TempMovementBehavior() : TempMovementBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto TempMovementBehavior::javaConstruct() -> void {
        }
        
TempMovementBehavior::TempMovementBehavior(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto TempMovementBehavior::NULL_TEMP_MOVEMENT_BEHAVIOR_owner() -> JavaVar<TempMovementBehavior*>& { static JavaOnce<JavaVar<TempMovementBehavior*>> value; return value.get([](JavaVar<TempMovementBehavior*>& made) { made = (JavaTemps(), javaFresh(JavaNew<TempMovementBehavior>().get())); }); }
decltype(TempMovementBehavior::NULL_TEMP_MOVEMENT_BEHAVIOR) TempMovementBehavior::NULL_TEMP_MOVEMENT_BEHAVIOR = std::move(TempMovementBehavior::NULL_TEMP_MOVEMENT_BEHAVIOR_owner());



        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMOVEMENTBEHAVIOR_CPP
