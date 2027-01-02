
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
        



        #ifndef ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_H
        #define ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class Animation;
class AnimationBehaviorFactory;
class AnimationInterfaceFactoryInterface;
class IndexedAnimation;
class ScaleProperties;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/animation/compound/CompoundAnimationInterfaceFactory.h"
#if !__has_include("org/allbinary/animation/compound/ScrollBarAnimation.h") && __has_include("ScrollBarAnimation.h")
#include "ScrollBarAnimation.h"
#else
class ScrollBarAnimation;
#endif
#if !__has_include("org/allbinary/animation/compound/Object.h") && __has_include("Object.h")
#include "Object.h"
#else
class Object;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class ScrollBarAnimationInterfaceFactory: public CompoundAnimationInterfaceFactory {

    public: using JavaTwoStep = void;
    public: explicit ScrollBarAnimationInterfaceFactory(JavaBlank javaBlank);
        
    private: int32_t width = {};

    private: int32_t height = {};

    public: JavaVar<ScaleProperties*> scaleProperties = {};

public: ScrollBarAnimationInterfaceFactory(JavaArray<AnimationInterfaceFactoryInterface*> basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory);
public: void javaConstruct(JavaArray<AnimationInterfaceFactoryInterface*> basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory);
    public: //array parameters by reference: temporaries

    /*protected*/ public: virtual JavaArray<Animation*> createArray(int32_t size);

    /*protected*/ public: virtual Animation* createAnimation(JavaArray<Animation*> animationInterfaceArray);
    /*protected*/ public: //array parameters by reference: temporaries

    public: virtual void setInitialScale(ScaleProperties* scaleProperties);

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/animation/Animation.h>)
#include <org/allbinary/animation/Animation.h>
#endif
#if __has_include(<org/allbinary/animation/AnimationBehaviorFactory.h>)
#include <org/allbinary/animation/AnimationBehaviorFactory.h>
#endif
#if __has_include(<org/allbinary/animation/AnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/IndexedAnimation.h>)
#include <org/allbinary/animation/IndexedAnimation.h>
#endif
#if __has_include(<org/allbinary/media/ScaleProperties.h>)
#include <org/allbinary/media/ScaleProperties.h>
#endif
#if __has_include("org/allbinary/animation/compound/CompoundAnimationInterfaceFactory.h")
#include "org/allbinary/animation/compound/CompoundAnimationInterfaceFactory.h"
#endif
#if __has_include("org/allbinary/animation/compound/ScrollBarAnimation.h")
#include "org/allbinary/animation/compound/ScrollBarAnimation.h"
#endif
#if __has_include("org/allbinary/animation/compound/Object.h")
#include "org/allbinary/animation/compound/Object.h"
#endif

        #endif
    
