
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
        



        #ifndef ORG_ALLBINARY_GAME_STARTRUNNABLE_CPP
        #define ORG_ALLBINARY_GAME_STARTRUNNABLE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/StartRunnable.h"
        
#include <org/allbinary/game/GDGameMIDlet.h>
#include <org/allbinary/game/midlet/GameMidlet.h>
#include <org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h>
#include <org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/PressGameKeyEventHandler.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/terrain/TerrainEventHandler.h>
#include <org/allbinary/layer/event/LayerManagerEventHandler.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h>
#include <org/allbinary/view/event/ViewPositionEventHandler.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Runnable.h"
        
#include <org/allbinary/game/midlet/DemoGameMidlet.h>

      
#include <org/allbinary/game/midlet/DemoGameMidletEvent.h>

      
#include <org/allbinary/game/midlet/DemoGameMidletEventHandler.h>

      
#include <org/allbinary/game/midlet/DemoGameMidletStateFactory.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h>

      
#include <org/allbinary/graphics/displayable/command/MyCommandsFactory.h>

      
#include <org/allbinary/string/CommonLabels.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //Similar to DemoRunnable

StartRunnable::StartRunnable(DemoGameMidlet* demoGameMidlet) : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()){
this->demoGameMidlet= demoGameMidlet;
    
this->startDemoGameMidletEvent= new DemoGameMidletEvent(this->demoGameMidlet, DemoGameMidletStateFactory::getInstance()->START_DEMO);
    
}


    auto StartRunnable::run() -> void{

        try {
            this->logUtil->putF(JavaString::valueOf(CommonLabels::getInstance()->START_LABEL) +JavaString::valueOf("GameCanvasRunnableInterface"), this, this->commonStrings->RUN);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->commandAction(values...)) { if (auto* widget = dynamic_cast<GDGameMIDlet*>(receiver)) return widget->GDGameMIDlet::commandAction(values...); return receiver->commandAction(values...); }(this->demoGameMidlet, MyCommandsFactory::getInstance()->SET_DISPLAYABLE, ProgressCanvasFactory::getInstance()));;
    
this->demoGameMidlet->setGameCanvasRunnableInterface(([](auto* receiver, auto&&... values) -> decltype(receiver->createDemoGameCanvasRunnableInterface(values...)) { if (auto* widget = dynamic_cast<GDGameMIDlet*>(receiver)) return widget->GDGameMIDlet::createDemoGameCanvasRunnableInterface(values...); return receiver->createDemoGameCanvasRunnableInterface(values...); }(this->demoGameMidlet)));
    
this->demoGameMidlet->demoSetup();
    
DemoGameMidletEventHandler::getInstance()->fireEvent(this->startDemoGameMidletEvent);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->startGameCanvasRunnableInterface(values...)) { if (auto* widget = dynamic_cast<GDGameMIDlet*>(receiver)) return widget->GDGameMIDlet::startGameCanvasRunnableInterface(values...); return receiver->startGameCanvasRunnableInterface(values...); }(this->demoGameMidlet));;
    
this->demoGameMidlet->postDemoSetup();
    
this->logUtil->putF(this->commonStrings->END_RUNNABLE, this, this->commonStrings->RUN);
    

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, this->commonStrings->RUN, &e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_STARTRUNNABLE_CPP
