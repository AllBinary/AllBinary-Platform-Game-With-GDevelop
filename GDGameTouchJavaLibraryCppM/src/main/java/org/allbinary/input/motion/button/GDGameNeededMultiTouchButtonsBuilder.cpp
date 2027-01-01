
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


GDGameNeededMultiTouchButtonsBuilder::GDGameNeededMultiTouchButtonsBuilder() : GDGameNeededMultiTouchButtonsBuilder(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameNeededMultiTouchButtonsBuilder::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<BaseTouchInput>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDGameNeededMultiTouchButtonsBuilder::GDGameNeededMultiTouchButtonsBuilder(JavaBlank javaBlank) : BaseTouchInput(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDGameNeededMultiTouchButtonsBuilder::getList() -> BasicArrayList*{

        try {
            (JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(javaHere(this->commonStrings)->START), this, JavaTemps().keep(javaHere(this->commonStrings)->CONSTRUCTOR)));
    

    JavaFin<BasicArrayList*> list = (JavaTemps(), javaFresh(JavaNew<BasicArrayListD>().get()));;
    

    JavaFin<TouchButtonLocationHelper*> touchButtonLocationHelper = (JavaTemps(), javaFresh(JavaNew<TouchButtonLocationHelper>().get()));;
    

    JavaFin<BasicTouchButtonCellPositionFactory*> basicTouchButtonCellPositionFactory = (JavaTemps(), javaFresh(JavaNew<BasicTouchButtonCellPositionFactory>().get()));;
    

    JavaFin<Animation*> animationInterface = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(NullAnimationFactory::getFactoryInstance()))->getInstance(int32_t(0))));;
    

    JavaFin<Animation*> hintAnimationInterface = animationInterface;;
    

    JavaFin<CommonButtons*> commonButtons = (JavaTemps(), javaFresh(CommonButtons::getInstance()));;
    

    JavaFin<BasicTouchInputFactory*> basicTouchInputFactory = (JavaTemps(), javaFresh(BasicTouchInputFactory::getInstance()));;
    

    JavaFin<TouchButton*> UP = (JavaTemps(), javaFresh(JavaNew<TouchButton>(JavaTemps().keep(basicTouchInputFactory->UP),javaOrdered( javaRaw(animationInterface)),javaOrdered( javaRaw(hintAnimationInterface)), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_LEFT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf())).get()));;
    

    JavaFin<TouchButton*> DOWN = (JavaTemps(), javaFresh(JavaNew<TouchButton>(JavaTemps().keep(basicTouchInputFactory->DOWN),javaOrdered( javaRaw(animationInterface)),javaOrdered( javaRaw(hintAnimationInterface)), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->BOTTOM_LEFT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf())).get()));;
    

    JavaFin<TouchButton*> LEFT = (JavaTemps(), javaFresh(JavaNew<TouchButton>(JavaTemps().keep(basicTouchInputFactory->LEFT),javaOrdered( javaRaw(animationInterface)),javaOrdered( javaRaw(hintAnimationInterface)), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->BOTTOM_SECOND_FROM_RIGHT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf())).get()));;
    

    JavaFin<TouchButton*> RIGHT = (JavaTemps(), javaFresh(JavaNew<TouchButton>(JavaTemps().keep(basicTouchInputFactory->RIGHT),javaOrdered( javaRaw(animationInterface)),javaOrdered( javaRaw(hintAnimationInterface)), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->BOTTOM_RIGHT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf())).get()));;
    

    JavaFin<TouchButton*> LEFT_STRAFE = (JavaTemps(), javaFresh(JavaNew<TouchButton>(JavaTemps().keep(basicTouchInputFactory->SPECIAL_BUTTON_FOUR),javaOrdered( javaRaw(animationInterface)),javaOrdered( javaRaw(hintAnimationInterface)), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf())).get()));;
    

    JavaFin<TouchButton*> RIGHT_STRAFE = (JavaTemps(), javaFresh(JavaNew<TouchButton>(JavaTemps().keep(basicTouchInputFactory->SPECIAL_BUTTON_THREE),javaOrdered( javaRaw(animationInterface)),javaOrdered( javaRaw(hintAnimationInterface)), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->SECOND_FROM_BOTTOM_RIGHT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf())).get()));;
    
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
                                

    JavaFin<TouchButton*> ZOOM_IN = (JavaTemps(), javaFresh(JavaNew<TouchButton>(JavaTemps().keep(basicTouchInputFactory->SPECIAL_BUTTON_ONE),javaOrdered( javaRaw(animationInterface)),javaOrdered( javaRaw(hintAnimationInterface)), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->TOP_RIGHT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf())).get()));;
    

    JavaFin<TouchButton*> ZOOM_OUT = (JavaTemps(), javaFresh(JavaNew<TouchButton>(JavaTemps().keep(basicTouchInputFactory->SPECIAL_BUTTON_FIVE),javaOrdered( javaRaw(animationInterface)),javaOrdered( javaRaw(hintAnimationInterface)), JavaTemps().keep(commonButtons->NORMAL_BUTTON), JavaTemps().keep(basicTouchButtonCellPositionFactory->TOP_LEFT), JavaTemps().keep(touchButtonLocationHelper->getColumnsRemainderHalf()), JavaTemps().keep(touchButtonLocationHelper->getRowsRemainderHalf())).get()));;
    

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


    auto GDGameNeededMultiTouchButtonsBuilder::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
}




        #endif //ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDMULTITOUCHBUTTONSBUILDER_CPP
