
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h>

      
#include <org/allbinary/game/layout/GDConfig.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/graphics/GPoint.h>

      
#include <org/allbinary/graphics/PointFactory.h>

      
#include <org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/SoftJoystickInterface.h")
#include "org/allbinary/game/layer/SoftJoystickInterface.h"
#elif __has_include("SoftJoystickInterface.h")
#include "SoftJoystickInterface.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif


GDSoftJoystickAnimationBehavior::GDSoftJoystickAnimationBehavior() : GDSoftJoystickAnimationBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSoftJoystickAnimationBehavior::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDAnimationBehaviorBase>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDSoftJoystickAnimationBehavior::GDSoftJoystickAnimationBehavior(JavaBlank javaBlank) : GDAnimationBehaviorBase(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDSoftJoystickAnimationBehavior::init(GDObject* gdObject, JavaArray<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray) -> JavaArray<IndexedAnimation*>{

    JavaArray<IndexedAnimation*> indexedAnimationArray = (JavaTemps(), GDAnimationBehaviorBase::init(gdObject, animationInterfaceFactoryInterfaceArray));;
    

    JavaFin<SimultaneousCompoundIndexedAnimation*> simultaneousCompoundIndexedAnimation = (JavaTemps(), javaFresh(javaCast<SimultaneousCompoundIndexedAnimation*>(JavaTemps().keep(indexedAnimationArray[0]))));;
    

    JavaFin<Animation*> animation = (JavaTemps(), javaFresh(simultaneousCompoundIndexedAnimation->getAnimationInterfaceArray()[1]));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(GDConfig::getInstance()))->isFingerControls()))
                        
                                    {
                                    (JavaTemps(), animation->setDx(JavaTemps().keep(javaHere(gdObject)->width>>2)));
    
(JavaTemps(), animation->setDy(JavaTemps().keep(javaHere(gdObject)->height>>2)));
    

                                    }
                                
(JavaTemps(), this->initialX= javaFresh(animation->getDx()));
    
(JavaTemps(), this->initialY= javaFresh(animation->getDy()));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return indexedAnimationArray;
}


                //@Throws(Exception.constructor)
            
    auto GDSoftJoystickAnimationBehavior::set(GDGameLayer* gameLayer, GDObject* gdObject) -> void{

    JavaFin<SimultaneousCompoundIndexedAnimation*> simultaneousCompoundIndexedAnimation = (JavaTemps(), javaFresh(javaCast<SimultaneousCompoundIndexedAnimation*>(javaTemps([&] { return javaHere(gameLayer)->getIndexedAnimationInterfaceArray()[0]; }))));;
    

    JavaFin<Animation*> animation = (JavaTemps(), javaFresh(simultaneousCompoundIndexedAnimation->getAnimationInterfaceArray()[1]));;
    

    JavaFin<SoftJoystickInterface*> softJoystickInterface = (JavaTemps(), javaFresh(javaCast<SoftJoystickInterface*>(javaRaw(gdObject))));;
    

    JavaFin<GPoint*> point = (JavaTemps(), javaFresh(softJoystickInterface->getPoint()));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(point)) == dynamic_cast<const void*>(JavaTemps().keep(javaHere(JavaTemps().keep(PointFactory::getInstance()))->ZERO_ZERO)))))
                        
                                    {
                                    (JavaTemps(), animation->setDx(javaRaw(this->initialX)));
    
(JavaTemps(), animation->setDy(javaRaw(this->initialY)));
    

                                    }
                                
                        else {
                            (JavaTemps(), animation->setDx(JavaTemps().keep(point->getX() -javaHere(gameLayer)->getXP() -(javaHere(gameLayer)->getWidth()>>2))));
    
(JavaTemps(), animation->setDy(JavaTemps().keep(point->getY() -javaHere(gameLayer)->getYP() -(javaHere(gameLayer)->getHeight()>>2))));
    

                        }
                            
}


    auto GDSoftJoystickAnimationBehavior::javaFields() -> void{
(JavaTemps(), this->touchMotionGestureFactory= javaFresh(TouchMotionGestureFactory::getInstance()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_CPP
