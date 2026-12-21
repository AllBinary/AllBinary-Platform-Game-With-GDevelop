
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
        
#include <org/allbinary/input/motion/button/BaseTouchInput.h>


class LogUtil;
class SensorGameUpdateProcessor;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameNeededTouchButtonsBuilder: public BaseTouchInput {

    private: static GDGameNeededTouchButtonsBuilder* instance_owner();
    private: static GDGameNeededTouchButtonsBuilder* instance;

    public: static BaseTouchInput* getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor);


            
    public: GDGameNeededTouchButtonsBuilder();
        
    /*protected*/ public: LogUtil* logUtil;

    public: void build();


};

            


        #endif //ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H_COMPLETE)
        #define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H_COMPLETE
        #if __has_include(<org/allbinary/input/motion/button/BaseTouchInput.h>)
#include <org/allbinary/input/motion/button/BaseTouchInput.h>
#endif


#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/input/gyro/SensorGameUpdateProcessor.h>)
#include <org/allbinary/input/gyro/SensorGameUpdateProcessor.h>
#endif

        #endif
    
