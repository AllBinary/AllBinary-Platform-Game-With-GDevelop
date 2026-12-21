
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

        
#include <org/allbinary/input/motion/button/BaseTouchInput.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/communication/log/LogFactory.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/input/gyro/SensorGameUpdateProcessor.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameTouchButtonsBuilder::GDGameTouchButtonsBuilder() : logUtil(LogUtil::getInstance()) {
        }
        auto GDGameTouchButtonsBuilder::instance_owner() -> GDGameTouchButtonsBuilder* { static std::unique_ptr<GDGameTouchButtonsBuilder> value(new GDGameTouchButtonsBuilder()); return value.get(); }
GDGameTouchButtonsBuilder* GDGameTouchButtonsBuilder::instance = nullptr;

    auto GDGameTouchButtonsBuilder::getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor) -> BaseTouchInput*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDGameTouchButtonsBuilder::instance;
}


    auto GDGameTouchButtonsBuilder::build() -> void{
this->logUtil->putF(this->commonStrings->START, this, "build");
    
}




        #endif //ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_CPP
