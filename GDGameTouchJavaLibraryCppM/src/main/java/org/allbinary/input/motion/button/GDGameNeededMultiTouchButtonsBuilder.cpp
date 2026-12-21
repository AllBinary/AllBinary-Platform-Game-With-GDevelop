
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
        



        #ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDMULTITOUCHBUTTONSBUILDER_CPP
        #define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDMULTITOUCHBUTTONSBUILDER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/input/motion/button/GDGameNeededMultiTouchButtonsBuilder.h"
        
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/animation/image/BottomToTopImageAnimationFactory.h>
#include <org/allbinary/animation/image/ImageAnimationFactory.h>
#include <org/allbinary/animation/image/ImageRotationAnimationFactory.h>
#include <org/allbinary/animation/image/LeftToRightImageAnimationFactory.h>
#include <org/allbinary/animation/image/RightToLeftImageAnimationFactory.h>
#include <org/allbinary/animation/image/sprite/AllBinarySpriteRotationAnimationFactory.h>
#include <org/allbinary/animation/image/sprite/ColorCompositeSpriteIndexedAnimationFactory.h>
#include <org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.h>
#include <org/allbinary/animation/image/sprite/SpriteIndexedAnimationFactory.h>
#include <org/allbinary/animation/image/TopToBottomImageAnimationFactory.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/allbinary/util/BasicArrayListUtil.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/NullAnimationFactory.h>

      
#include <org/allbinary/graphics/CellPositionFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/input/motion/button/BaseTouchInput.h")
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
#elif __has_include("BaseTouchInput.h")
#include "BaseTouchInput.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonLocationHelper.h")
#include "org/allbinary/input/motion/button/TouchButtonLocationHelper.h"
#elif __has_include("TouchButtonLocationHelper.h")
#include "TouchButtonLocationHelper.h"
#endif
#if __has_include("org/allbinary/input/motion/button/BasicTouchButtonCellPositionFactory.h")
#include "org/allbinary/input/motion/button/BasicTouchButtonCellPositionFactory.h"
#elif __has_include("BasicTouchButtonCellPositionFactory.h")
#include "BasicTouchButtonCellPositionFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/button/CommonButtons.h")
#include "org/allbinary/input/motion/button/CommonButtons.h"
#elif __has_include("CommonButtons.h")
#include "CommonButtons.h"
#endif
#if __has_include("org/allbinary/input/motion/button/BasicTouchInputFactory.h")
#include "org/allbinary/input/motion/button/BasicTouchInputFactory.h"
#elif __has_include("BasicTouchInputFactory.h")
#include "BasicTouchInputFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButton.h")
#include "org/allbinary/input/motion/button/TouchButton.h"
#elif __has_include("TouchButton.h")
#include "TouchButton.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonGenericActionResource.h")
#include "org/allbinary/input/motion/button/TouchButtonGenericActionResource.h"
#elif __has_include("TouchButtonGenericActionResource.h")
#include "TouchButtonGenericActionResource.h"
#endif


GDGameNeededMultiTouchButtonsBuilder::GDGameNeededMultiTouchButtonsBuilder() : logUtil(LogUtil::getInstance()) {
        }
        
    auto GDGameNeededMultiTouchButtonsBuilder::getList() -> BasicArrayList*{

        try {
            this->logUtil->putF(this->commonStrings->START, this, this->commonStrings->CONSTRUCTOR);
    

    BasicArrayList* list = new BasicArrayListD();;
    

    TouchButtonLocationHelper* touchButtonLocationHelper = new TouchButtonLocationHelper();;
    

    BasicTouchButtonCellPositionFactory* basicTouchButtonCellPositionFactory = new BasicTouchButtonCellPositionFactory();;
    

    Animation* animationInterface = NullAnimationFactory::getFactoryInstance()->getInstance(int32_t(0));;
    

    Animation* hintAnimationInterface = animationInterface;;
    

    CommonButtons* commonButtons = CommonButtons::getInstance();;
    

    BasicTouchInputFactory* basicTouchInputFactory = BasicTouchInputFactory::getInstance();;
    

    TouchButton* UP = new TouchButton(basicTouchInputFactory->UP, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper->getColumnsRemainderHalf(), touchButtonLocationHelper->getRowsRemainderHalf());;
    

    TouchButton* DOWN = new TouchButton(basicTouchInputFactory->DOWN, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->BOTTOM_LEFT, touchButtonLocationHelper->getColumnsRemainderHalf(), touchButtonLocationHelper->getRowsRemainderHalf());;
    

    TouchButton* LEFT = new TouchButton(basicTouchInputFactory->LEFT, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper->getColumnsRemainderHalf(), touchButtonLocationHelper->getRowsRemainderHalf());;
    

    TouchButton* RIGHT = new TouchButton(basicTouchInputFactory->RIGHT, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->BOTTOM_RIGHT, touchButtonLocationHelper->getColumnsRemainderHalf(), touchButtonLocationHelper->getRowsRemainderHalf());;
    

    TouchButton* LEFT_STRAFE = new TouchButton(basicTouchInputFactory->SPECIAL_BUTTON_FOUR, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper->getColumnsRemainderHalf(), touchButtonLocationHelper->getRowsRemainderHalf());;
    

    TouchButton* RIGHT_STRAFE = new TouchButton(basicTouchInputFactory->SPECIAL_BUTTON_THREE, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_RIGHT, touchButtonLocationHelper->getColumnsRemainderHalf(), touchButtonLocationHelper->getRowsRemainderHalf());;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, UP));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, DOWN));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, LEFT));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, RIGHT));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, LEFT_STRAFE));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, RIGHT_STRAFE));;
    

                        if(basicTouchButtonCellPositionFactory->THIRD_FROM_BOTTOM_RIGHT != CellPositionFactory::getInstance()->NONE)
                        
                                    {
                                    
    TouchButton* WEAPON = TouchButton::createButton(basicTouchInputFactory->SPECIAL_BUTTON_TWO, TouchButtonGenericActionResource::getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->THIRD_FROM_BOTTOM_RIGHT, touchButtonLocationHelper->getColumnsRemainderHalf(), touchButtonLocationHelper->getRowsRemainderHalf());;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, WEAPON));;
    

                                    }
                                

    TouchButton* ZOOM_IN = new TouchButton(basicTouchInputFactory->SPECIAL_BUTTON_ONE, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->TOP_RIGHT, touchButtonLocationHelper->getColumnsRemainderHalf(), touchButtonLocationHelper->getRowsRemainderHalf());;
    

    TouchButton* ZOOM_OUT = new TouchButton(basicTouchInputFactory->SPECIAL_BUTTON_FIVE, animationInterface, hintAnimationInterface, commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->TOP_LEFT, touchButtonLocationHelper->getColumnsRemainderHalf(), touchButtonLocationHelper->getRowsRemainderHalf());;
    

    TouchButton* SPECIAL3 = TouchButton::createButton(basicTouchInputFactory->SPECIAL_BUTTON_SIX, TouchButtonGenericActionResource::getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->TOP_LEFT, touchButtonLocationHelper->getColumnsRemainderHalf(), touchButtonLocationHelper->getRowsRemainderHalf());;
    

    TouchButton* SPECIAL4 = TouchButton::createButton(basicTouchInputFactory->SPECIAL_BUTTON_SEVEN_TESTING_ONLY, TouchButtonGenericActionResource::getInstance(), commonButtons->NORMAL_BUTTON, basicTouchButtonCellPositionFactory->TOP_SECOND_FROM_LEFT, touchButtonLocationHelper->getColumnsRemainderHalf(), touchButtonLocationHelper->getRowsRemainderHalf());;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, ZOOM_IN));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, ZOOM_OUT));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, SPECIAL3));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(list, SPECIAL4));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return list;

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, this->commonStrings->GET_LIST, &e);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return BasicArrayListUtil::getInstance()->getImmutableInstance();;
}

}




        #endif //ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDMULTITOUCHBUTTONSBUILDER_CPP
