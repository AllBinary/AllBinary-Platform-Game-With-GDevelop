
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
        



        #ifndef ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_CPP
        #define ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/canvas/ABToGBUtil.h>

      
#include <org/allbinary/game/layer/AllBinaryGameLayerManager.h>

      
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>

      
#include <org/allbinary/graphics/GPoint.h>

      
#include <org/allbinary/input/motion/gesture/MotionGestureInput.h>

      
#include <org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h>

      
#include <org/allbinary/logic/communication/log/ForcedLogUtil.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/logic/util/event/AllBinaryEventObject.h>

      
#include <org/allbinary/math/RectangleCollisionUtil.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEventListener.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEventListener.h"
#elif __has_include("MotionGestureEventListener.h")
#include "MotionGestureEventListener.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#elif __has_include("MotionGestureEvent.h")
#include "MotionGestureEvent.h"
#endif


GDGameMotionGestureListener::GDGameMotionGestureListener(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDGameMotionGestureListener::GDGameMotionGestureListener() : GDGameMotionGestureListener(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameMotionGestureListener::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
(JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(javaHere(this->commonStrings)->START), this, JavaTemps().keep(javaHere(this->commonStrings)->CONSTRUCTOR)));
    
}


    auto GDGameMotionGestureListener::onEvent(AllBinaryEventObject* eventObject) -> void{
(JavaTemps(), ForcedLogUtil::log(JavaTemps().keep(javaHere(this->commonStrings)->NOT_IMPLEMENTED), this));
    
}


    auto GDGameMotionGestureListener::onUpMotionGestureEvent(MotionGestureEvent* ev) -> void{
(JavaTemps(), this->onMotionGestureEvent(ev));
    
}


    auto GDGameMotionGestureListener::onDownMotionGestureEvent(MotionGestureEvent* ev) -> void{
(JavaTemps(), this->onMotionGestureEvent(ev));
    
}


    auto GDGameMotionGestureListener::onLeftMotionGestureEvent(MotionGestureEvent* ev) -> void{
(JavaTemps(), this->onMotionGestureEvent(ev));
    
}


    auto GDGameMotionGestureListener::onRightMotionGestureEvent(MotionGestureEvent* ev) -> void{
(JavaTemps(), this->onMotionGestureEvent(ev));
    
}


    auto GDGameMotionGestureListener::onDiagonalDownRightMotionGestureEvent(MotionGestureEvent* ev) -> void{
(JavaTemps(), this->onMotionGestureEvent(ev));
    
}


    auto GDGameMotionGestureListener::onDiagonalDownLeftMotionGestureEvent(MotionGestureEvent* ev) -> void{
(JavaTemps(), this->onMotionGestureEvent(ev));
    
}


    auto GDGameMotionGestureListener::onDiagonalUpRightMotionGestureEvent(MotionGestureEvent* ev) -> void{
(JavaTemps(), this->onMotionGestureEvent(ev));
    
}


    auto GDGameMotionGestureListener::onDiagonalUpLeftMotionGestureEvent(MotionGestureEvent* ev) -> void{
(JavaTemps(), this->onMotionGestureEvent(ev));
    
}


    auto GDGameMotionGestureListener::onScrolledMotionGestureEvent(MotionGestureEvent* motionGestureEvent) -> void{
}


    auto GDGameMotionGestureListener::onPressedMotionGestureEvent(MotionGestureEvent* ev) -> void{

    JavaFin<ABToGBUtil*> abToGBUtil = (JavaTemps(), javaFresh(ABToGBUtil::getInstance()));;
    

    JavaFin<AllBinaryGameLayerManager*> allBinaryGameLayerManager = (JavaTemps(), javaFresh(abToGBUtil->allBinaryGameLayerManager));;
    

    JavaFin<GPoint*> point = (JavaTemps(), javaFresh(javaHere(ev)->getCurrentPoint()));;
    

    int32_t size = (JavaTemps(), allBinaryGameLayerManager->getSize());;
    

    JavaVar<CollidableDestroyableDamageableLayer*> draggableGameLayer;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {

                        if((JavaTemps(), !((dynamic_cast<const CollidableDestroyableDamageableLayer*>(JavaTemps().keep(allBinaryGameLayerManager->getLayerAt(index))) != nullptr))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), draggableGameLayer= javaFresh(javaCast<CollidableDestroyableDamageableLayer*>(JavaTemps().keep(allBinaryGameLayerManager->getLayerAt(index)))));
    

                        if((JavaTemps(), javaHere(this->gameLayerDraggedList)->size() == 0))
                        
                                    {
                                    
                        if((JavaTemps(), draggableGameLayer->isDraggable))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(this->rectangleCollisionUtil)->isInside(JavaTemps().keep(draggableGameLayer->getXP()), JavaTemps().keep(draggableGameLayer->getYP()), JavaTemps().keep(draggableGameLayer->getX2()), JavaTemps().keep(draggableGameLayer->getY2()), JavaTemps().keep(point->getX()), JavaTemps().keep(point->getY()))))
                        
                                    {
                                    (JavaTemps(), draggableGameLayer->isDropped= false);
    
(JavaTemps(), draggableGameLayer->isDragged= true);
    
(JavaTemps(), javaHere(this->gameLayerDraggedList)->add(javaRaw(draggableGameLayer)));
    

                                    }
                                

                                    }
                                

                                    }
                                
}

}


    auto GDGameMotionGestureListener::released(MotionGestureEvent* ev) -> void{

        try {
            
    int32_t size = (JavaTemps(), javaHere(this->gameLayerDraggedList)->size());;
    

    JavaVar<CollidableDestroyableDamageableLayer*> draggableGameLayer;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), draggableGameLayer= javaFresh(javaCast<CollidableDestroyableDamageableLayer*>(JavaTemps().keep(javaHere(this->gameLayerDraggedList)->get(index)))));
    
(JavaTemps(), draggableGameLayer->isDragged= false);
    
(JavaTemps(), draggableGameLayer->isDropped= true);
    
}

(JavaTemps(), javaHere(this->gameLayerDraggedList)->clear());
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;

    JavaFin<StringMaker*> stringBuffer = (JavaTemps(), javaFresh(JavaNew<StringMaker>().get()));;
    
(JavaTemps(), stringBuffer->append(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION_LABEL)));
    
(JavaTemps(), stringBuffer->append(JavaTemps().keep(javaHere(JavaTemps().keep(StringUtil::getInstance()))->toString(JavaTemps().keep(javaHere(ev)->getMotionGesture())))));
    
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(JavaString::valueOf(javaRaw(stringBuffer))), this, "release", &e));
    
}

}


    auto GDGameMotionGestureListener::onMotionGestureEvent(MotionGestureEvent* ev) -> void{

        try {
            
    JavaFin<MotionGestureInput*> motionGestureInput = (JavaTemps(), javaFresh(javaHere(ev)->getMotionGesture()));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(motionGestureInput)) == dynamic_cast<const void*>(JavaTemps().keep(javaHere(JavaTemps().keep(TouchMotionGestureFactory::getInstance()))->PRESSED)))))
                        
                                    {
                                    (JavaTemps(), this->onPressedMotionGestureEvent(ev));
    

                                    }
                                
                             else 
                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(motionGestureInput)) == dynamic_cast<const void*>(JavaTemps().keep(javaHere(JavaTemps().keep(TouchMotionGestureFactory::getInstance()))->RELEASED)))))
                        
                                    {
                                    (JavaTemps(), this->released(ev));
    

                                    }
                                

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;

    JavaFin<StringMaker*> stringBuffer = (JavaTemps(), javaFresh(JavaNew<StringMaker>().get()));;
    
(JavaTemps(), stringBuffer->append(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION_LABEL)));
    
(JavaTemps(), stringBuffer->append(JavaTemps().keep(javaHere(JavaTemps().keep(StringUtil::getInstance()))->toString(JavaTemps().keep(javaHere(ev)->getMotionGesture())))));
    
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(JavaString::valueOf(javaRaw(stringBuffer))), this, "onMotionGestureEvent", &e));
    
}

}


    auto GDGameMotionGestureListener::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->commonStrings= javaFresh(CommonStrings::getInstance()));
    
(JavaTemps(), this->rectangleCollisionUtil= javaFresh(RectangleCollisionUtil::getInstance()));
    
(JavaTemps(), this->gameLayerDraggedList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
}




        #endif //ORG_ALLBINARY_INPUT_MOTION_GESTURE_OBSERVER_GDGAMEMOTIONGESTURELISTENER_CPP
