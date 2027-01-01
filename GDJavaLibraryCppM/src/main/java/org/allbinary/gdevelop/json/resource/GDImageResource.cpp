
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDIMAGERESOURCE_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDIMAGERESOURCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/resource/GDImageResource.h"
        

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


GDImageResource::GDImageResource(JavaBlank javaBlank) : GDResource(javaBlank) {
            (void) javaBlank;
        }

        
GDImageResource::GDImageResource(std::string kind, JSONObject* jsonObject) : GDImageResource(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(kind, jsonObject));
        }
        
auto GDImageResource::javaConstruct(std::string kind, JSONObject* jsonObject) -> void
            {
        (JavaTemps(), JavaSuper<GDResource>{this, kind, jsonObject});


                            //For kotlin this is before the body of the constructor.
                    

    JavaFin<GDProjectStrings*> gdProjectStrings = (JavaTemps(), javaFresh(GDProjectStrings::getInstance()));;
    
(JavaTemps(), this->smooth= javaFresh(javaHere(jsonObject)->optBoolean(JavaTemps().keep(gdProjectStrings->SMOOTHED), false)));
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDIMAGERESOURCE_CPP
