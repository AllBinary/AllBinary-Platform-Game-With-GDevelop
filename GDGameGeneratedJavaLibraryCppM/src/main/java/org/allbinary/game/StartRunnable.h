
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
        



        #ifndef ORG_ALLBINARY_GAME_STARTRUNNABLE_H
        #define ORG_ALLBINARY_GAME_STARTRUNNABLE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Runnable.h"
        
class DemoGameMidlet;
class DemoGameMidletEvent;
class DemoGameMidletEventHandler;
class DemoGameMidletStateFactory;
class CommonStrings;
class LogUtil;
class ProgressCanvasFactory;
class MyCommandsFactory;
class CommonLabels;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //Similar to DemoRunnable
class StartRunnable
            : public virtual Object
            , public virtual Runnable {

    public: using JavaTwoStep = void;
    public: explicit StartRunnable(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    private: /*final*/JavaFin<CommonStrings*> commonStrings = {};

    private: /*final*/JavaFin<DemoGameMidlet*> demoGameMidlet = {};

    private: /*final*/JavaFin<DemoGameMidletEvent*> startDemoGameMidletEvent = {};

public: StartRunnable(DemoGameMidlet* demoGameMidlet);
public: void javaConstruct(DemoGameMidlet* demoGameMidlet);

    public: virtual void run();

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_STARTRUNNABLE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_STARTRUNNABLE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_STARTRUNNABLE_H_COMPLETE
        #if __has_include(<org/allbinary/game/midlet/DemoGameMidlet.h>)
#include <org/allbinary/game/midlet/DemoGameMidlet.h>
#endif
#if __has_include(<org/allbinary/game/midlet/DemoGameMidletEvent.h>)
#include <org/allbinary/game/midlet/DemoGameMidletEvent.h>
#endif
#if __has_include(<org/allbinary/game/midlet/DemoGameMidletEventHandler.h>)
#include <org/allbinary/game/midlet/DemoGameMidletEventHandler.h>
#endif
#if __has_include(<org/allbinary/game/midlet/DemoGameMidletStateFactory.h>)
#include <org/allbinary/game/midlet/DemoGameMidletStateFactory.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h>)
#include <org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/displayable/command/MyCommandsFactory.h>)
#include <org/allbinary/graphics/displayable/command/MyCommandsFactory.h>
#endif
#if __has_include(<org/allbinary/string/CommonLabels.h>)
#include <org/allbinary/string/CommonLabels.h>
#endif

        #endif
    
