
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
        



        #ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_CPP
        #define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder.h"
        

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
#if __has_include("org/allbinary/input/motion/button/GDGameNeededMultiTouchButtonsBuilder.h")
#include "org/allbinary/input/motion/button/GDGameNeededMultiTouchButtonsBuilder.h"
#elif __has_include("GDGameNeededMultiTouchButtonsBuilder.h")
#include "GDGameNeededMultiTouchButtonsBuilder.h"
#endif
#if __has_include("org/allbinary/input/motion/button/GDGameNeededWithSensorTouchButtonsBuilder.h")
#include "org/allbinary/input/motion/button/GDGameNeededWithSensorTouchButtonsBuilder.h"
#elif __has_include("GDGameNeededWithSensorTouchButtonsBuilder.h")
#include "GDGameNeededWithSensorTouchButtonsBuilder.h"
#endif
#if __has_include("org/allbinary/input/motion/button/BaseTouchInput.h")
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
#elif __has_include("BaseTouchInput.h")
#include "BaseTouchInput.h"
#endif


GDGameNeededTouchButtonsBuilder::GDGameNeededTouchButtonsBuilder() : GDGameNeededTouchButtonsBuilder(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameNeededTouchButtonsBuilder::javaConstruct() -> void {
        }
        
GDGameNeededTouchButtonsBuilder::GDGameNeededTouchButtonsBuilder(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDGameNeededTouchButtonsBuilder::getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor) -> BaseTouchInput*{

                        if((JavaTemps(), javaHere(sensorGameUpdateProcessor)->isAnySensor()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDGameNeededWithSensorTouchButtonsBuilder>().get());

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(JavaTemps().keep(TouchScreenFactory::getInstance()))->isMultiTouch()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDGameNeededMultiTouchButtonsBuilder>().get());

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDGameNeededMultiTouchButtonsBuilder>().get());

                        }
                            
}




        #endif //ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_CPP
