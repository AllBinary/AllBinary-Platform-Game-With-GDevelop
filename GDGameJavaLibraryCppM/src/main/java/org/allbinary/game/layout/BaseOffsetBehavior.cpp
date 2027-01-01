
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2025 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/BaseOffsetBehavior.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

BaseOffsetBehavior::BaseOffsetBehavior() : BaseOffsetBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto BaseOffsetBehavior::javaConstruct() -> void {
        }
        
BaseOffsetBehavior::BaseOffsetBehavior(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto BaseOffsetBehavior::instance_owner() -> JavaVar<BaseOffsetBehavior*>& { static JavaOnce<JavaVar<BaseOffsetBehavior*>> value; return value.get([](JavaVar<BaseOffsetBehavior*>& made) { made = (JavaTemps(), javaFresh(JavaNew<BaseOffsetBehavior>().get())); }); }
/*final*/JavaFin<BaseOffsetBehavior*> BaseOffsetBehavior::instance = std::move(BaseOffsetBehavior::instance_owner());

    auto BaseOffsetBehavior::getInstance() -> BaseOffsetBehavior* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto BaseOffsetBehavior::PointX(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto BaseOffsetBehavior::PointY(int32_t value) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_BASEOFFSETBEHAVIOR_CPP
