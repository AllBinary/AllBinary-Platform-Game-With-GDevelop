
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
        



        #ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H
        #define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H

        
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
#if !__has_include("org/allbinary/input/motion/button/GDGameNeededMultiTouchButtonsBuilder.h") && __has_include("GDGameNeededMultiTouchButtonsBuilder.h")
#include "GDGameNeededMultiTouchButtonsBuilder.h"
#else
class GDGameNeededMultiTouchButtonsBuilder;
#endif
#if !__has_include("org/allbinary/input/motion/button/GDGameNeededWithSensorTouchButtonsBuilder.h") && __has_include("GDGameNeededWithSensorTouchButtonsBuilder.h")
#include "GDGameNeededWithSensorTouchButtonsBuilder.h"
#else
class GDGameNeededWithSensorTouchButtonsBuilder;
#endif
#if !__has_include("org/allbinary/input/motion/button/BaseTouchInput.h") && __has_include("BaseTouchInput.h")
#include "BaseTouchInput.h"
#else
class BaseTouchInput;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameNeededTouchButtonsBuilder
            : public virtual Object
             {

    public: static BaseTouchInput* getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor);


            
    public: GDGameNeededTouchButtonsBuilder();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDGameNeededTouchButtonsBuilder(JavaBlank javaBlank);
        
};

            


        #endif //ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H_COMPLETE)
        #define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H_COMPLETE
        #if __has_include(<org/allbinary/input/gyro/SensorGameUpdateProcessor.h>)
#include <org/allbinary/input/gyro/SensorGameUpdateProcessor.h>
#endif
#if __has_include("org/allbinary/input/motion/button/TouchScreenFactory.h")
#include "org/allbinary/input/motion/button/TouchScreenFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/button/GDGameNeededMultiTouchButtonsBuilder.h")
#include "org/allbinary/input/motion/button/GDGameNeededMultiTouchButtonsBuilder.h"
#endif
#if __has_include("org/allbinary/input/motion/button/GDGameNeededWithSensorTouchButtonsBuilder.h")
#include "org/allbinary/input/motion/button/GDGameNeededWithSensorTouchButtonsBuilder.h"
#endif
#if __has_include("org/allbinary/input/motion/button/BaseTouchInput.h")
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
#endif

        #endif
    
