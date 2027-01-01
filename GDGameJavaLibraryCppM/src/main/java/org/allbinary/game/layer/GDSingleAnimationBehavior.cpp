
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDSingleAnimationBehavior.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif


GDSingleAnimationBehavior::GDSingleAnimationBehavior() : GDSingleAnimationBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSingleAnimationBehavior::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDAnimationBehaviorBase>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDSingleAnimationBehavior::GDSingleAnimationBehavior(JavaBlank javaBlank) : GDAnimationBehaviorBase(javaBlank) {
            (void) javaBlank;
        }

        auto GDSingleAnimationBehavior::instance_owner() -> JavaVar<GDSingleAnimationBehavior*>& { static JavaOnce<JavaVar<GDSingleAnimationBehavior*>> value; return value.get([](JavaVar<GDSingleAnimationBehavior*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDSingleAnimationBehavior>().get())); }); }
/*final*/JavaFin<GDSingleAnimationBehavior*> GDSingleAnimationBehavior::instance = std::move(GDSingleAnimationBehavior::instance_owner());

    auto GDSingleAnimationBehavior::getInstance() -> GDSingleAnimationBehavior* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDSingleAnimationBehavior::animate(GDObject* gdObject, JavaArray<IndexedAnimation*> initIndexedAnimationInterfaceArray, int64_t timeDelta) -> void{

        try {
            this->elapsedTime += timeDelta;
    

                        if(this->elapsedTime > 200)
                        
                                    {
                                    this->elapsedTime= this->elapsedTime -200;
    
(JavaTemps(), javaHere(JavaTemps().keep(initIndexedAnimationInterfaceArray[javaHere(gdObject)->animation]))->nextFrame());
    

                                    }
                                

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;

    JavaFin<CommonStrings*> commonStrings = (JavaTemps(), javaFresh(CommonStrings::getInstance()));;
    
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(commonStrings->EXCEPTION), this, "animate", &e));
    
}

}


    auto GDSingleAnimationBehavior::javaFields() -> void{
this->elapsedTime= 0;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIOR_CPP
