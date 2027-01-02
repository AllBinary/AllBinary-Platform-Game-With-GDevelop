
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class Animation;
class AnimationInterfaceFactoryInterface;
class IndexedAnimation;
class SimultaneousCompoundIndexedAnimation;
class GDConfig;
class GDObject;
class GPoint;
class PointFactory;
class TouchMotionGestureFactory;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#if !__has_include("org/allbinary/game/layer/SoftJoystickInterface.h") && __has_include("SoftJoystickInterface.h")
#include "SoftJoystickInterface.h"
#else
class SoftJoystickInterface;
#endif
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDSoftJoystickAnimationBehavior: public GDAnimationBehaviorBase {


            
    public: GDSoftJoystickAnimationBehavior();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDSoftJoystickAnimationBehavior(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<TouchMotionGestureFactory*> touchMotionGestureFactory = {};

    private: int32_t initialX = {};

    private: int32_t initialY = {};

    public: virtual JavaArray<IndexedAnimation*> init(GDObject* gdObject, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual void set(GDGameLayer* gameLayer, GDObject* gdObject);

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_H_COMPLETE
        #if __has_include(<org/allbinary/animation/Animation.h>)
#include <org/allbinary/animation/Animation.h>
#endif
#if __has_include(<org/allbinary/animation/AnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/IndexedAnimation.h>)
#include <org/allbinary/animation/IndexedAnimation.h>
#endif
#if __has_include(<org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h>)
#include <org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDConfig.h>)
#include <org/allbinary/game/layout/GDConfig.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/graphics/GPoint.h>)
#include <org/allbinary/graphics/GPoint.h>
#endif
#if __has_include(<org/allbinary/graphics/PointFactory.h>)
#include <org/allbinary/graphics/PointFactory.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h>)
#include <org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h>
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/SoftJoystickInterface.h")
#include "org/allbinary/game/layer/SoftJoystickInterface.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
