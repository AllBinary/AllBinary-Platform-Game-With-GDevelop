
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/RuntimeException.h"
        
class AnimationBehavior;
#include <org/allbinary/animation/special/SpecialAnimation.h>
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDSceneGlobals.h") && __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#else
class GDSceneGlobals;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDSpecialAnimation: public SpecialAnimation {

    public: using JavaTwoStep = void;
    public: explicit GDSpecialAnimation(JavaBlank javaBlank);
        
public: GDSpecialAnimation();
public: void javaConstruct();

    public: virtual GDSceneGlobals* getGlobals();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_H_COMPLETE
        #if __has_include(<org/allbinary/animation/AnimationBehavior.h>)
#include <org/allbinary/animation/AnimationBehavior.h>
#endif
#if __has_include(<org/allbinary/animation/special/SpecialAnimation.h>)
#include <org/allbinary/animation/special/SpecialAnimation.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif

        #endif
    
