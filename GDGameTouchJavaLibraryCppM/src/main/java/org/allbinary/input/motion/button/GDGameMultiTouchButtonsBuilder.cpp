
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
        



        #ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEMULTITOUCHBUTTONSBUILDER_CPP
        #define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEMULTITOUCHBUTTONSBUILDER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/input/motion/button/GDGameMultiTouchButtonsBuilder.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/allbinary/util/BasicArrayListUtil.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h>

      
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
#if __has_include("org/allbinary/input/motion/button/TouchButtonUpResource.h")
#include "org/allbinary/input/motion/button/TouchButtonUpResource.h"
#elif __has_include("TouchButtonUpResource.h")
#include "TouchButtonUpResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonDownResource.h")
#include "org/allbinary/input/motion/button/TouchButtonDownResource.h"
#elif __has_include("TouchButtonDownResource.h")
#include "TouchButtonDownResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonTurnLeftResource.h")
#include "org/allbinary/input/motion/button/TouchButtonTurnLeftResource.h"
#elif __has_include("TouchButtonTurnLeftResource.h")
#include "TouchButtonTurnLeftResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonTurnRightResource.h")
#include "org/allbinary/input/motion/button/TouchButtonTurnRightResource.h"
#elif __has_include("TouchButtonTurnRightResource.h")
#include "TouchButtonTurnRightResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonStrafeLeftResource.h")
#include "org/allbinary/input/motion/button/TouchButtonStrafeLeftResource.h"
#elif __has_include("TouchButtonStrafeLeftResource.h")
#include "TouchButtonStrafeLeftResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonStrafeRightResource.h")
#include "org/allbinary/input/motion/button/TouchButtonStrafeRightResource.h"
#elif __has_include("TouchButtonStrafeRightResource.h")
#include "TouchButtonStrafeRightResource.h"
#endif
#if __has_include("org/allbinary/input/motion/button/TouchButtonGenericActionResource.h")
#include "org/allbinary/input/motion/button/TouchButtonGenericActionResource.h"
#elif __has_include("TouchButtonGenericActionResource.h")
#include "TouchButtonGenericActionResource.h"
#endif


GDGameMultiTouchButtonsBuilder::GDGameMultiTouchButtonsBuilder() : GDGameMultiTouchButtonsBuilder(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameMultiTouchButtonsBuilder::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<BaseTouchInput>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDGameMultiTouchButtonsBuilder::GDGameMultiTouchButtonsBuilder(JavaBlank javaBlank) : BaseTouchInput(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDGameMultiTouchButtonsBuilder::getList() -> BasicArrayList*{

        try {
            (JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(javaHere(this->commonStrings)->START), this, JavaTemps().keep(javaHere(this->commonStrings)->CONSTRUCTOR)));
    

    JavaFin<BasicArrayList*> list = (JavaTemps(), javaFresh(JavaNew<BasicArrayListD>().get()));;
    

    JavaFin<TouchButtonLocationHelper*> touchButtonLocationHelper = (JavaTemps(), javaFresh(JavaNew<TouchButtonLocationHelper>().get()));;
    

    JavaFin<BasicTouchButtonCellPositionFactory*> basicTouchButtonCellPositionFactory = (JavaTemps(), javaFresh(JavaNew<BasicTouchButtonCellPositionFactory>().get()));;
    

    JavaFin<FeaturedAnimationInterfaceFactoryInterfaceFactory*> featuredAnimationInterfaceFactoryInterfaceFactory = (JavaTemps(), javaFresh(FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance()));;
    

    JavaFin<CommonButtons*> commonButtons = (JavaTemps(), javaFresh(CommonButtons::getInstance()));;
    

    JavaFin<BasicTouchInputFactory*> basicTouchInputFactory = (JavaTemps(), javaFresh(BasicTouchInputFactory::getInstance()));;
    

    JavaFin<TouchButton*> UP = (JavaTemps(), javaFresh(TouchButton::createButton(JavaTemps().keep(basicTouchInputFactory->UP), JavaTemps().keep(TouchButtonUpResource::getInstance()), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_LEFT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf()))));;
    

    JavaFin<TouchButton*> DOWN = (JavaTemps(), javaFresh(TouchButton::createButton(JavaTemps().keep(basicTouchInputFactory->DOWN), JavaTemps().keep(TouchButtonDownResource::getInstance()), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->BOTTOM_LEFT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf()))));;
    

    JavaFin<TouchButton*> LEFT = (JavaTemps(), javaFresh(TouchButton::createButton(JavaTemps().keep(basicTouchInputFactory->LEFT), JavaTemps().keep(TouchButtonTurnLeftResource::getInstance()), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->BOTTOM_SECOND_FROM_RIGHT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf()))));;
    

    JavaFin<TouchButton*> RIGHT = (JavaTemps(), javaFresh(TouchButton::createButton(JavaTemps().keep(basicTouchInputFactory->RIGHT), JavaTemps().keep(TouchButtonTurnRightResource::getInstance()), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->BOTTOM_RIGHT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf()))));;
    

    JavaFin<TouchButton*> LEFT_STRAFE = (JavaTemps(), javaFresh(TouchButton::createButton(JavaTemps().keep(basicTouchInputFactory->SPECIAL_BUTTON_FOUR), JavaTemps().keep(TouchButtonStrafeLeftResource::getInstance()), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf()))));;
    

    JavaFin<TouchButton*> RIGHT_STRAFE = (JavaTemps(), javaFresh(TouchButton::createButton(JavaTemps().keep(basicTouchInputFactory->SPECIAL_BUTTON_THREE), JavaTemps().keep(TouchButtonStrafeRightResource::getInstance()), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_RIGHT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf()))));;
    
(JavaTemps(), list->add(javaRaw(UP)));
    
(JavaTemps(), list->add(javaRaw(DOWN)));
    
(JavaTemps(), list->add(javaRaw(LEFT)));
    
(JavaTemps(), list->add(javaRaw(RIGHT)));
    
(JavaTemps(), list->add(javaRaw(LEFT_STRAFE)));
    
(JavaTemps(), list->add(javaRaw(RIGHT_STRAFE)));
    

                        if((JavaTemps(), basicTouchButtonCellPositionFactory->THIRD_FROM_BOTTOM_RIGHT != javaHere(JavaTemps().keep(CellPositionFactory::getInstance()))->NONE))
                        
                                    {
                                    
    JavaFin<TouchButton*> WEAPON = (JavaTemps(), javaFresh(TouchButton::createButton(JavaTemps().keep(basicTouchInputFactory->SPECIAL_BUTTON_TWO), JavaTemps().keep(TouchButtonGenericActionResource::getInstance()), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->THIRD_FROM_BOTTOM_RIGHT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf()))));;
    
(JavaTemps(), list->add(javaRaw(WEAPON)));
    

                                    }
                                

    JavaFin<TouchButton*> ZOOM_IN = (JavaTemps(), javaFresh(TouchButton::createButton(JavaTemps().keep(basicTouchInputFactory->SPECIAL_BUTTON_ONE), JavaTemps().keep(TouchButtonGenericActionResource::getInstance()), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->TOP_RIGHT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf()))));;
    

    JavaFin<TouchButton*> ZOOM_OUT = (JavaTemps(), javaFresh(TouchButton::createButton(JavaTemps().keep(basicTouchInputFactory->SPECIAL_BUTTON_FIVE), JavaTemps().keep(TouchButtonGenericActionResource::getInstance()), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->TOP_LEFT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf()))));;
    

    JavaFin<TouchButton*> SPECIAL3 = (JavaTemps(), javaFresh(TouchButton::createButton(JavaTemps().keep(basicTouchInputFactory->SPECIAL_BUTTON_SIX), JavaTemps().keep(TouchButtonGenericActionResource::getInstance()), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->TOP_LEFT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf()))));;
    

    JavaFin<TouchButton*> SPECIAL4 = (JavaTemps(), javaFresh(TouchButton::createButton(JavaTemps().keep(basicTouchInputFactory->SPECIAL_BUTTON_SEVEN_TESTING_ONLY), JavaTemps().keep(TouchButtonGenericActionResource::getInstance()), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->TOP_SECOND_FROM_LEFT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf()))));;
    
(JavaTemps(), list->add(javaRaw(ZOOM_IN)));
    
(JavaTemps(), list->add(javaRaw(ZOOM_OUT)));
    
(JavaTemps(), list->add(javaRaw(SPECIAL3)));
    
(JavaTemps(), list->add(javaRaw(SPECIAL4)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(list);

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, JavaTemps().keep(javaHere(this->commonStrings)->GET_LIST), &e));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(BasicArrayListUtil::getInstance()))->getImmutableInstance());;
}

}


    auto GDGameMultiTouchButtonsBuilder::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
}




        #endif //ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEMULTITOUCHBUTTONSBUILDER_CPP
