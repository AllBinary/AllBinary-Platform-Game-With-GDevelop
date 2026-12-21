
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
        
#include <org/allbinary/animation/IndexedAnimationBehaviorFactory.h>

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


ScrollBarAnimationInterfaceFactory::ScrollBarAnimationInterfaceFactory(std::vector<AnimationInterfaceFactoryInterface*> basicAnimationInterfaceFactoryInterfaceArray, int32_t width, int32_t height, AnimationBehaviorFactory* animationBehaviorFactory) : CompoundAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory), scaleProperties(ScaleProperties::instance){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this->width= width;
    
this->height= height;
    
}


    auto ScrollBarAnimationInterfaceFactory::createArray(int32_t size) -> std::vector<Animation*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaBoxes::arrayCast<std::vector<Animation*>>(std::vector<IndexedAnimation*>(size));
}


    auto ScrollBarAnimationInterfaceFactory::createAnimation(std::vector<Animation*> animationInterfaceArray) -> Animation*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new ScrollBarAnimation(JavaBoxes::unbox<std::vector<IndexedAnimation*>>(animationInterfaceArray), this->scaleProperties->scaleWidth, this->scaleProperties->scaleHeight, ([](auto* receiver, auto&&... values) -> decltype(receiver->getOrCreateInstance(values...)) { if (auto* widget = dynamic_cast<IndexedAnimationBehaviorFactory*>(receiver)) return widget->IndexedAnimationBehaviorFactory::getOrCreateInstance(values...); return receiver->getOrCreateInstance(values...); }(this->animationBehaviorFactory)));
}


    auto ScrollBarAnimationInterfaceFactory::setInitialScale(ScaleProperties* scaleProperties) -> void{
this->scaleProperties= scaleProperties;
    
}




        #endif //ORG_ALLBINARY_ANIMATION_COMPOUND_SCROLLBARANIMATIONINTERFACEFACTORY_CPP
