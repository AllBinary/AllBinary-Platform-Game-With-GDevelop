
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
        



        #ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_CPP
        #define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/input/motion/button/GDGameTouchButtonsBuilder.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/input/gyro/SensorGameUpdateProcessor.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/input/motion/button/TouchScreenFactory.h")
#include "org/allbinary/input/motion/button/TouchScreenFactory.h"
#elif __has_include("TouchScreenFactory.h")
#include "TouchScreenFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/button/GDGameMultiTouchButtonsBuilder.h")
#include "org/allbinary/input/motion/button/GDGameMultiTouchButtonsBuilder.h"
#elif __has_include("GDGameMultiTouchButtonsBuilder.h")
#include "GDGameMultiTouchButtonsBuilder.h"
#endif
#if __has_include("org/allbinary/input/motion/button/GDGameWithSensorTouchButtonsBuilder.h")
#include "org/allbinary/input/motion/button/GDGameWithSensorTouchButtonsBuilder.h"
#elif __has_include("GDGameWithSensorTouchButtonsBuilder.h")
#include "GDGameWithSensorTouchButtonsBuilder.h"
#endif
#if __has_include("org/allbinary/input/motion/button/BaseTouchInput.h")
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
#elif __has_include("BaseTouchInput.h")
#include "BaseTouchInput.h"
#endif
//

GDGameTouchButtonsBuilder::GDGameTouchButtonsBuilder() {
        }
        
    auto GDGameTouchButtonsBuilder::getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor) -> BaseTouchInput*{

                        if(sensorGameUpdateProcessor->isAnySensor())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDGameWithSensorTouchButtonsBuilder();

                                    }
                                
                             else 
                        if(TouchScreenFactory::getInstance()->isMultiTouch())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDGameMultiTouchButtonsBuilder();

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDGameMultiTouchButtonsBuilder();

                        }
                            
}




        #endif //ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_CPP
