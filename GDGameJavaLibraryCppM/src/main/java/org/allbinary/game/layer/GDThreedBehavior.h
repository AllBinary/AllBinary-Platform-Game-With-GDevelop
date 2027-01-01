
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class RotationAnimation;
class GDObject;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/GDTwodBehavior.h"
#if !__has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h") && __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#else
class GDAnimationBehaviorBase;
#endif
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDThreedBehavior: public GDTwodBehavior {

    public: using JavaTwoStep = void;
    public: explicit GDThreedBehavior(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<JavaArray<RotationAnimation*>> rotationAnimationInterfaceArray = {};

    private: float rotationRemainderZ = {};

public: GDThreedBehavior(GDAnimationBehaviorBase* animationBehavior, JavaArray<RotationAnimation*> rotationAnimationInterfaceArray);
public: void javaConstruct(GDAnimationBehaviorBase* animationBehavior, JavaArray<RotationAnimation*> rotationAnimationInterfaceArray);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual void reset(GDGameLayer* gameLayer, GDObject* gdObject);

    public: virtual void updateRotation(GDGameLayer* gameLayer, int64_t timeDelta);

    public: virtual void setRotationZ(GDObject* gdObject, int16_t angleAdjustment);


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDTHREEDBEHAVIOR_H_COMPLETE
        #if __has_include(<org/allbinary/animation/RotationAnimation.h>)
#include <org/allbinary/animation/RotationAnimation.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif

#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
