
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class AnimationInterfaceFactoryInterface;
class IndexedAnimation;
class NullRotationAnimationFactory;
class RotationAnimation;
class GDObject;
class GraphicsStrings;
class CommonStrings;
class StringMaker;
class FrameUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDRotationBehavior: public GDAnimationBehaviorBase {


            
    public: GDRotationBehavior();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDRotationBehavior(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<FrameUtil*> frameUtil = {};

    public: JavaArray<RotationAnimation*> rotationAnimationInterfaceArrayP = {};

    public: virtual JavaArray<IndexedAnimation*> init(GDObject* gdObject, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray);
    public: //array parameters by reference: temporaries

    public: virtual void setAnimationArray(JavaArray<IndexedAnimation*> rotationAnimationInterfaceArray);
    public: //array parameters by reference: temporaries

    public: virtual JavaArray<RotationAnimation*> getRotationAnimationInterfaceArray();

                //@Throws(Exception.constructor)
            
    public: virtual void set(GDGameLayer* gameLayer, GDObject* gdObject);

    public: virtual void setRotation(GDGameLayer* gameLayer, int16_t angleAdjustment);

    public: virtual void toString(GDObject* gdObject, StringMaker* stringBuffer);

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_H_COMPLETE
        #if __has_include(<org/allbinary/animation/AnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/IndexedAnimation.h>)
#include <org/allbinary/animation/IndexedAnimation.h>
#endif
#if __has_include(<org/allbinary/animation/NullRotationAnimationFactory.h>)
#include <org/allbinary/animation/NullRotationAnimationFactory.h>
#endif
#if __has_include(<org/allbinary/animation/RotationAnimation.h>)
#include <org/allbinary/animation/RotationAnimation.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/graphics/GraphicsStrings.h>)
#include <org/allbinary/graphics/GraphicsStrings.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/math/FrameUtil.h>)
#include <org/allbinary/math/FrameUtil.h>
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
