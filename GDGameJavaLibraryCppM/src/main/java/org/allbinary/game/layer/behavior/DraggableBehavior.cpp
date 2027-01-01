
        /*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DRAGGABLEBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DRAGGABLEBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/behavior/DraggableBehavior.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#elif __has_include("GDBehavior.h")
#include "GDBehavior.h"
#endif


DraggableBehavior::DraggableBehavior(JavaBlank javaBlank) : GDBehavior(javaBlank) {
            (void) javaBlank;
        }

        auto DraggableBehavior::instance_owner() -> JavaVar<DraggableBehavior*>& { static JavaOnce<JavaVar<DraggableBehavior*>> value; return value.get([](JavaVar<DraggableBehavior*>& made) { made = (JavaTemps(), javaFresh(JavaNew<DraggableBehavior>().get())); }); }
/*final*/JavaFin<DraggableBehavior*> DraggableBehavior::instance = std::move(DraggableBehavior::instance_owner());

    auto DraggableBehavior::getInstance() -> DraggableBehavior* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


DraggableBehavior::DraggableBehavior() : DraggableBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto DraggableBehavior::javaConstruct() -> void
            {
        (JavaTemps(), JavaSuper<GDBehavior>{this});
}


    auto DraggableBehavior::process(BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DRAGGABLEBEHAVIOR_CPP
