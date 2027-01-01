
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
        



        #ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_H
        #define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class SensorGameUpdateProcessor;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/input/motion/button/TouchScreenFactory.h") && __has_include("TouchScreenFactory.h")
#include "TouchScreenFactory.h"
#else
class TouchScreenFactory;
#endif
#if !__has_include("org/allbinary/input/motion/button/GDGameMultiTouchButtonsBuilder.h") && __has_include("GDGameMultiTouchButtonsBuilder.h")
#include "GDGameMultiTouchButtonsBuilder.h"
#else
class GDGameMultiTouchButtonsBuilder;
#endif
#if !__has_include("org/allbinary/input/motion/button/GDGameWithSensorTouchButtonsBuilder.h") && __has_include("GDGameWithSensorTouchButtonsBuilder.h")
#include "GDGameWithSensorTouchButtonsBuilder.h"
#else
class GDGameWithSensorTouchButtonsBuilder;
#endif
#if !__has_include("org/allbinary/input/motion/button/BaseTouchInput.h") && __has_include("BaseTouchInput.h")
#include "BaseTouchInput.h"
#else
class BaseTouchInput;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //
class GDGameTouchButtonsBuilder
            : public virtual Object
             {

    public: static BaseTouchInput* getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor);


            
    public: GDGameTouchButtonsBuilder();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDGameTouchButtonsBuilder(JavaBlank javaBlank);
        
};

            


        #endif //ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_H_COMPLETE)
        #define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_H_COMPLETE
        #if __has_include(<org/allbinary/input/gyro/SensorGameUpdateProcessor.h>)
#include <org/allbinary/input/gyro/SensorGameUpdateProcessor.h>
#endif
#if __has_include("org/allbinary/input/motion/button/TouchScreenFactory.h")
#include "org/allbinary/input/motion/button/TouchScreenFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/button/GDGameMultiTouchButtonsBuilder.h")
#include "org/allbinary/input/motion/button/GDGameMultiTouchButtonsBuilder.h"
#endif
#if __has_include("org/allbinary/input/motion/button/GDGameWithSensorTouchButtonsBuilder.h")
#include "org/allbinary/input/motion/button/GDGameWithSensorTouchButtonsBuilder.h"
#endif
#if __has_include("org/allbinary/input/motion/button/BaseTouchInput.h")
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
#endif

        #endif
    
