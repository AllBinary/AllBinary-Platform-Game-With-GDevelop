
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDCAMERA_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDCAMERA_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDCamera.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#elif __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#endif


GDCamera::GDCamera(JSONObject* jsonObject){

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->defaultSize= jsonObject->getBoolean(gdProjectStrings->DEFAULT_SIZE);
    
this->defaultViewport= jsonObject->getBoolean(gdProjectStrings->DEFAULT_VIEWPORT);
    
this->width= jsonObject->getDouble(gdProjectStrings->WIDTH);
    
this->height= jsonObject->getDouble(gdProjectStrings->HEIGHT);
    
this->x1= jsonObject->getDouble(gdProjectStrings->VIEWPORT_LEFT);
    
this->y1= jsonObject->getDouble(gdProjectStrings->VIEWPORT_TOP);
    
this->x2= jsonObject->getDouble(gdProjectStrings->VIEWPORT_RIGHT);
    
this->y2= jsonObject->getDouble(gdProjectStrings->VIEWPORT_BOTTOM);
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDCAMERA_CPP
