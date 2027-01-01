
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Long.h"
        
class IndexedAnimation;
class IndexedAnimationBehavior;
class GDObject;
class CommonStrings;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDIndividualAnimationBehavior: public GDAnimationBehaviorBase {

    private: static JavaVar<GDIndividualAnimationBehavior*>& instance_owner();
    private: static /*final*/JavaFin<GDIndividualAnimationBehavior*> instance;

    public: static GDIndividualAnimationBehavior* getInstance();

    public: static bool hasAnimationEnded(IndexedAnimation* current);


            
    public: GDIndividualAnimationBehavior();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDIndividualAnimationBehavior(JavaBlank javaBlank);
        
    public: virtual void animate(GDObject* gdObject, JavaArray<IndexedAnimation*> initIndexedAnimationInterfaceArray, int64_t timeDelta);
    public: //array parameters by reference: temporaries


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIOR_H_COMPLETE
        #if __has_include(<org/allbinary/animation/IndexedAnimation.h>)
#include <org/allbinary/animation/IndexedAnimation.h>
#endif
#if __has_include(<org/allbinary/animation/IndexedAnimationBehavior.h>)
#include <org/allbinary/animation/IndexedAnimationBehavior.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif

        #endif
    
