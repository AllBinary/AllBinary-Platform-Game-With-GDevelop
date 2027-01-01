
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

StartRunnable::StartRunnable(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
StartRunnable::StartRunnable(DemoGameMidlet* demoGameMidlet) : StartRunnable(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(demoGameMidlet));
        }
        
auto StartRunnable::javaConstruct(DemoGameMidlet* demoGameMidlet) -> void
            {
        (JavaTemps(), this->javaFields());
this->demoGameMidlet= demoGameMidlet;
    
(JavaTemps(), this->startDemoGameMidletEvent= javaFresh(JavaNew<DemoGameMidletEvent>(javaOrdered(javaRaw(this->demoGameMidlet)), JavaTemps().keep(javaHere(JavaTemps().keep(DemoGameMidletStateFactory::getInstance()))->START_DEMO)).get()));
    
}


    auto StartRunnable::run() -> void{

        try {
            (JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(CommonLabels::getInstance()))->START_LABEL)) +JavaString::valueOf("GameCanvasRunnableInterface")), this, JavaTemps().keep(javaHere(this->commonStrings)->RUN)));
    
(JavaTemps(), javaHere(this->demoGameMidlet)->commandAction(JavaTemps().keep(javaHere(JavaTemps().keep(MyCommandsFactory::getInstance()))->SET_DISPLAYABLE), JavaTemps().keep(ProgressCanvasFactory::getInstance())));
    
(JavaTemps(), javaHere(this->demoGameMidlet)->setGameCanvasRunnableInterface(JavaTemps().keep(javaHere(this->demoGameMidlet)->createDemoGameCanvasRunnableInterface())));
    
(JavaTemps(), javaHere(this->demoGameMidlet)->demoSetup());
    
(JavaTemps(), javaHere(JavaTemps().keep(DemoGameMidletEventHandler::getInstance()))->fireEvent(javaRaw(this->startDemoGameMidletEvent)));
    
(JavaTemps(), javaHere(this->demoGameMidlet)->startGameCanvasRunnableInterface());
    
(JavaTemps(), javaHere(this->demoGameMidlet)->postDemoSetup());
    
(JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(javaHere(this->commonStrings)->END_RUNNABLE), this, JavaTemps().keep(javaHere(this->commonStrings)->RUN)));
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put(JavaTemps().keep(javaHere(this->commonStrings)->EXCEPTION), this, JavaTemps().keep(javaHere(this->commonStrings)->RUN), &e));
    
}

}


    auto StartRunnable::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->commonStrings= javaFresh(CommonStrings::getInstance()));
    
}




        #endif //ORG_ALLBINARY_GAME_STARTRUNNABLE_CPP
