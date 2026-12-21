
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
        
#include <org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h>
#include <org/allbinary/graphics/form/ScrollCurrentSelectionForm.h>
#include <org/allbinary/animation/text/AdjustCustomTextAnimation.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/animation/image/AdjustedImageAnimation.h>
#include <org/allbinary/animation/image/AdjustedImageArrayAnimation.h>
#include <org/allbinary/animation/image/ImageBaseRotationAnimation.h>
#include <org/allbinary/animation/text/CustomTextAnimation.h>
#include <org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h>
#include <org/allbinary/game/view/TileLayerPositionIntoViewPosition.h>
#include <org/allbinary/graphics/form/PaintableForm.h>
#include <org/allbinary/view/StaticViewPosition.h>
#include <org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h>
#include <org/allbinary/graphics/displayable/MyCanvas.h>
#include <org/allbinary/view/ViewPosition.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/layer/GDRotationBehavior.h>
#include <org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h>
#include <org/allbinary/graphics/CustomGPoint.h>
#include <org/allbinary/layer/AllBinaryLayer.h>
#include <org/allbinary/layer/relationship/RelativeLayerRelationship.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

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


GDSoftJoystickAnimationBehavior::GDSoftJoystickAnimationBehavior() : touchMotionGestureFactory(TouchMotionGestureFactory::getInstance()) {
        }
        
    auto GDSoftJoystickAnimationBehavior::init(GDObject* gdObject, std::vector<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray) -> std::vector<IndexedAnimation*>{

    std::vector<IndexedAnimation*> indexedAnimationArray = GDAnimationBehaviorBase::init(gdObject, animationInterfaceFactoryInterfaceArray);;
    

    SimultaneousCompoundIndexedAnimation* simultaneousCompoundIndexedAnimation = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(indexedAnimationArray[0]);;
    

    Animation* animation = simultaneousCompoundIndexedAnimation->getAnimationInterfaceArray()[1];;
    
this->initialX= ([](auto* receiver, auto&&... values) -> decltype(receiver->getDx(values...)) { if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::getDx(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::getDx(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::getDx(values...); return receiver->getDx(values...); }(animation));
    
this->initialY= ([](auto* receiver, auto&&... values) -> decltype(receiver->getDy(values...)) { if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::getDy(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::getDy(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::getDy(values...); return receiver->getDy(values...); }(animation));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return indexedAnimationArray;
}


                //@Throws(Exception.constructor)
            
    auto GDSoftJoystickAnimationBehavior::set(GDGameLayer* gameLayer, GDObject* gdObject) -> void{

    SimultaneousCompoundIndexedAnimation* simultaneousCompoundIndexedAnimation = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(gameLayer->getIndexedAnimationInterfaceArray()[0]);;
    

    Animation* animation = simultaneousCompoundIndexedAnimation->getAnimationInterfaceArray()[1];;
    

    SoftJoystickInterface* softJoystickInterface = dynamic_cast<SoftJoystickInterface*>(gdObject);;
    

    GPoint* point = softJoystickInterface->getPoint();;
    

                        if((dynamic_cast<const void*>(point) == dynamic_cast<const void*>(PointFactory::getInstance()->ZERO_ZERO)))
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->setDx(values...)) { if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::setDx(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::setDx(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::setDx(values...); return receiver->setDx(values...); }(animation, this->initialX));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->setDy(values...)) { if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::setDy(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::setDy(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::setDy(values...); return receiver->setDy(values...); }(animation, this->initialY));;
    

                                    }
                                
                        else {
                            ([](auto* receiver, auto&&... values) -> decltype(receiver->setDx(values...)) { if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::setDx(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::setDx(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::setDx(values...); return receiver->setDx(values...); }(animation, ([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(point)) -gameLayer->getXP() -(gameLayer->getWidth()>>2)));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->setDy(values...)) { if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::setDy(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::setDy(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::setDy(values...); return receiver->setDy(values...); }(animation, ([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(point)) -gameLayer->getYP() -(gameLayer->getHeight()>>2)));;
    

                        }
                            
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIOR_CPP
