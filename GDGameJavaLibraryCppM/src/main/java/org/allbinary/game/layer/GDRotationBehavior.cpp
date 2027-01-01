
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDRotationBehavior.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/animation/NullRotationAnimationFactory.h>

      
#include <org/allbinary/animation/RotationAnimation.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/graphics/GraphicsStrings.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/math/FrameUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif


GDRotationBehavior::GDRotationBehavior() : GDRotationBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDRotationBehavior::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDAnimationBehaviorBase>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDRotationBehavior::GDRotationBehavior(JavaBlank javaBlank) : GDAnimationBehaviorBase(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDRotationBehavior::init(GDObject* gdObject, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray) -> JavaArray<IndexedAnimation*>{

    int32_t size = (JavaTemps(), animationInterfaceFactoryInterfaceArray.javaLength());;
    

    JavaArray<RotationAnimation*> initIndexedAnimationInterfaceArray = (JavaTemps(), JavaArray<RotationAnimation*>(size));;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {

        try {
            (JavaTemps(), initIndexedAnimationInterfaceArray[index]= javaFresh(javaCast<RotationAnimation*>(JavaTemps().keep(javaHere(JavaTemps().keep(animationInterfaceFactoryInterfaceArray[index]))->getInstance(int32_t(0))))));
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;

    JavaFin<CommonStrings*> commonStrings = (JavaTemps(), javaFresh(CommonStrings::getInstance()));;
    
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<StringMaker>().get())))->append(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(animationInterfaceFactoryInterfaceArray[index]))))))->append(" index: ")))->appendint(index)))), this, JavaTemps().keep(commonStrings->CONSTRUCTOR), &e));
    
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(JavaString::valueOf(javaRaw(gdObject))), this, JavaTemps().keep(commonStrings->CONSTRUCTOR), &e));
    
}

}

this->rotationAnimationInterfaceArrayP= initIndexedAnimationInterfaceArray;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return initIndexedAnimationInterfaceArray;
}


    auto GDRotationBehavior::setAnimationArray(JavaArray<IndexedAnimation*> rotationAnimationInterfaceArray) -> void{
(JavaTemps(), this->rotationAnimationInterfaceArrayP= javaFresh(JavaBoxes::unbox<JavaArray<RotationAnimation*>>(rotationAnimationInterfaceArray)));
    
}


    auto GDRotationBehavior::getRotationAnimationInterfaceArray() -> JavaArray<RotationAnimation*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->rotationAnimationInterfaceArrayP;
}


                //@Throws(Exception.constructor)
            
    auto GDRotationBehavior::set(GDGameLayer* gameLayer, GDObject* gdObject) -> void{

    int32_t size = (JavaTemps(), this->rotationAnimationInterfaceArrayP.javaLength());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->rotationAnimationInterfaceArrayP[index]))->setFrame(JavaTemps().keep(javaHere(this->frameUtil)->getFrameForAngle(javaNumberCast<int16_t>(0), 1))));
    
}

}


    auto GDRotationBehavior::setRotation(GDGameLayer* gameLayer, int16_t angleAdjustment) -> void{

    JavaFin<GDObject*> gdObject = (JavaTemps(), javaFresh(javaHere(gameLayer)->gdObject));;
    

    JavaVar<RotationAnimation*> rotationAnimation;;
    
(JavaTemps(), rotationAnimation= javaFresh(this->rotationAnimationInterfaceArrayP[javaHere(gdObject)->animation]));
    

                        if(angleAdjustment > 0)
                        
                                    {
                                    
    int16_t value = angleAdjustment;;
    

        while(value > 0)
        {
(JavaTemps(), rotationAnimation->nextRotation());
    
value--;
    
}


                                    }
                                
                        else {
                            
    int16_t value = angleAdjustment;;
    

        while(value < 0)
        {
(JavaTemps(), rotationAnimation->previousRotation());
    
value++;
    
}


                        }
                            
}


    auto GDRotationBehavior::toString(GDObject* gdObject, StringMaker* stringBuffer) -> void{

    JavaFin<RotationAnimation*> rotationAnimation = (JavaTemps(), javaFresh(this->rotationAnimationInterfaceArrayP[javaHere(gdObject)->animation]));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(stringBuffer)->append(JavaTemps().keep(javaHere(JavaTemps().keep(GraphicsStrings::getInstance()))->ANGLE))))->appendint(JavaTemps().keep(javaHere(JavaTemps().keep(rotationAnimation->getAngleInfoP()))->getAngle())));
    
}


    auto GDRotationBehavior::javaFields() -> void{
(JavaTemps(), this->frameUtil= javaFresh(FrameUtil::getInstance()));
    
(JavaTemps(), this->rotationAnimationInterfaceArrayP= javaFresh(javaHere(JavaTemps().keep(NullRotationAnimationFactory::getFactoryInstance()))->NULL_ROTATION_ANIMATION_ARRAY));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_CPP
