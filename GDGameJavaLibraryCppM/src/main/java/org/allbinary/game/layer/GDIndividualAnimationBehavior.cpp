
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDIndividualAnimationBehavior.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Long.h"
        
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/animation/IndexedAnimationBehavior.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif


GDIndividualAnimationBehavior::GDIndividualAnimationBehavior() : GDIndividualAnimationBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDIndividualAnimationBehavior::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDAnimationBehaviorBase>{this});
        }
        
GDIndividualAnimationBehavior::GDIndividualAnimationBehavior(JavaBlank javaBlank) : GDAnimationBehaviorBase(javaBlank) {
            (void) javaBlank;
        }

        auto GDIndividualAnimationBehavior::instance_owner() -> JavaVar<GDIndividualAnimationBehavior*>& { static JavaOnce<JavaVar<GDIndividualAnimationBehavior*>> value; return value.get([](JavaVar<GDIndividualAnimationBehavior*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDIndividualAnimationBehavior>().get())); }); }
/*final*/JavaFin<GDIndividualAnimationBehavior*> GDIndividualAnimationBehavior::instance = std::move(GDIndividualAnimationBehavior::instance_owner());

    auto GDIndividualAnimationBehavior::getInstance() -> GDIndividualAnimationBehavior* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDIndividualAnimationBehavior::hasAnimationEnded(IndexedAnimation* current) -> bool{

                        if((JavaTemps(), !javaHere(current)->isLastFrame() || !((dynamic_cast<const IndexedAnimationBehavior*>(JavaTemps().keep(javaHere(current)->getAnimationBehavior())) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<IndexedAnimationBehavior*> behavior = (JavaTemps(), javaFresh(javaCast<IndexedAnimationBehavior*>(JavaTemps().keep(javaHere(current)->getAnimationBehavior()))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(behavior->loopTotal >= 0 && behavior->elapsedTime >= behavior->frameDelayTime);
}


    auto GDIndividualAnimationBehavior::animate(GDObject* gdObject, JavaArray<IndexedAnimation*> initIndexedAnimationInterfaceArray, int64_t timeDelta) -> void{

        try {
            
                        if((JavaTemps(), timeDelta <= 0 || javaHere(gdObject)->timeScale == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<IndexedAnimation*> indexedAnimation = (JavaTemps(), javaFresh(initIndexedAnimationInterfaceArray[javaHere(gdObject)->animation]));;
    

    int32_t expected = (JavaTemps(), javaHere(gdObject)->animationFrameCount());;
    

                        if((JavaTemps(), expected > 0 && expected != indexedAnimation->getSize()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<IndexedAnimationBehavior*> timing = (JavaTemps(), javaFresh(javaCast<IndexedAnimationBehavior*>(JavaTemps().keep(indexedAnimation->getAnimationBehavior()))));;
    

    bool forward = (JavaTemps(), javaHere(gdObject)->timeScale > 0);;
    

    bool looping = (JavaTemps(), timing->loopTotal < 0);;
    

    int64_t delay = (JavaTemps(), timing->frameDelayTime);;
    

    int64_t scaledDelta = (JavaTemps(), Math::round(JavaTemps().keep(timeDelta *Math::abs(JavaTemps().keep(static_cast<double>(JavaTemps().keep(javaHere(gdObject)->timeScale)))))));;
    

    int64_t elapsed = (JavaTemps(), Math::min(JavaTemps().keep(timing->elapsedTime), Long.MAX_VALUE -scaledDelta) +scaledDelta);;
    

    int64_t steps = (JavaTemps(), delay > 0
                        ?
                                elapsed /javaDivisor(delay)
                                :

                            1);;
    
(JavaTemps(), timing->elapsedTime= javaFresh(delay > 0
                        ?
                                elapsed % javaDivisor(delay)
                                :

                            0));
    

    int32_t size = (JavaTemps(), indexedAnimation->getSize());;
    

                        if(looping && size > 0)
                        
                                    {
                                    (JavaTemps(), steps %= javaDivisor(size));
    

                                    }
                                
                        else {
                            (JavaTemps(), steps= Math::min(steps, JavaTemps().keep(Math::max(1, size))));
    

                        }
                            

        while(steps > 0)
        {

                        if((JavaTemps(), !looping && forward && indexedAnimation->isLastFrame()))
                        
                                    {
                                    (JavaTemps(), timing->elapsedTime= delay);
    
break;

                    

                                    }
                                

                        if(forward)
                        
                                    {
                                    (JavaTemps(), indexedAnimation->nextFrame());
    

                                    }
                                
                        else {
                            (JavaTemps(), indexedAnimation->previousFrame());
    

                        }
                            
steps--;
    
}


                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;

    JavaFin<CommonStrings*> commonStrings = (JavaTemps(), javaFresh(CommonStrings::getInstance()));;
    
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(commonStrings->EXCEPTION), this, "animate", &e));
    
}

}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_CPP
