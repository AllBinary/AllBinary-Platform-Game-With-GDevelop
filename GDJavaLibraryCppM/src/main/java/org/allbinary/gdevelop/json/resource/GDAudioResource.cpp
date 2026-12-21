
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDAUDIORESOURCE_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDAUDIORESOURCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/resource/GDAudioResource.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#elif __has_include("GDResource.h")
#include "GDResource.h"
#endif


GDAudioResource::GDAudioResource(std::string kind, JSONObject* jsonObject) : GDResource(kind, jsonObject){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->preloadAsSound= jsonObject->getBoolean(gdProjectStrings->PRELOAD_AS_SOUND);
    
this->preloadAsMusic= jsonObject->getBoolean(gdProjectStrings->PRELOAD_AS_MUSIC);
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDAUDIORESOURCE_CPP
