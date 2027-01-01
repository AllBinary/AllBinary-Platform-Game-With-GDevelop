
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
        



        #ifndef ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_CPP
        #define ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/animation/compound/ScrollBarAnimationInterfaceFactory.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/AnimationBehaviorFactory.h>

      
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/media/ScaleProperties.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/animation/compound/CompoundAnimationInterfaceFactory.h")
#include "org/allbinary/animation/compound/CompoundAnimationInterfaceFactory.h"
#elif __has_include("CompoundAnimationInterfaceFactory.h")
#include "CompoundAnimationInterfaceFactory.h"
#endif
#if __has_include("org/allbinary/animation/compound/ScrollBarAnimation.h")
#include "org/allbinary/animation/compound/ScrollBarAnimation.h"
#elif __has_include("ScrollBarAnimation.h")
#include "ScrollBarAnimation.h"
#endif
#if __has_include("org/allbinary/animation/compound/Object.h")
#include "org/allbinary/animation/compound/Object.h"
#elif __has_include("Object.h")
#include "Object.h"
#endif


ScrollBarAnimationInterfaceFactory::ScrollBarAnimationInterfaceFactory(JavaBlank javaBlank) : CompoundAnimationInterfaceFactory(javaBlank) {
            (void) javaBlank;
        }

        
ScrollBarAnimationInterfaceFactory::ScrollBarAnimationInterfaceFactory(JavaArray<AnimationInterfaceFactoryInterface*> basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory) : ScrollBarAnimationInterfaceFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory));
        }
        
auto ScrollBarAnimationInterfaceFactory::javaConstruct(JavaArray<AnimationInterfaceFactoryInterface*> basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory) -> void
            {
        (JavaTemps(), JavaSuper<CompoundAnimationInterfaceFactory>{this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
this->width= width;
    
this->height= height;
    
}


    auto ScrollBarAnimationInterfaceFactory::createArray(int32_t size) -> JavaArray<Animation*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::arrayCast<JavaArray<Animation*>>(JavaTemps().keep(JavaArray<IndexedAnimation*>(size))));
}


    auto ScrollBarAnimationInterfaceFactory::createAnimation(JavaArray<Animation*> animationInterfaceArray) -> Animation*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<ScrollBarAnimation>{JavaTemps().keep(JavaBoxes::unbox<JavaArray<IndexedAnimation*>>(animationInterfaceArray)), JavaTemps().keep(javaHere(this->scaleProperties)->scaleWidth), JavaTemps().keep(javaHere(this->scaleProperties)->scaleHeight), JavaTemps().keep(javaHere(this->animationBehaviorFactory)->getOrCreateInstance())}.get());
}


    auto ScrollBarAnimationInterfaceFactory::setInitialScale(ScaleProperties* scaleProperties) -> void{
this->scaleProperties= scaleProperties;
    
}


    auto ScrollBarAnimationInterfaceFactory::javaFields() -> void{
this->scaleProperties= ScaleProperties::instance;
    
}




        #endif //ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_CPP
