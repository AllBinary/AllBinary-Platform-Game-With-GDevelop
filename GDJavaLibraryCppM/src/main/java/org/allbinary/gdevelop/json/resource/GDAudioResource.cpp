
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


GDAudioResource::GDAudioResource(JavaBlank javaBlank) : GDResource(javaBlank) {
            (void) javaBlank;
        }

        
GDAudioResource::GDAudioResource(std::string kind, JSONObject* jsonObject) : GDAudioResource(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(kind, jsonObject));
        }
        
auto GDAudioResource::javaConstruct(std::string kind, JSONObject* jsonObject) -> void
            {
        (JavaTemps(), JavaSuper<GDResource>{this, kind, jsonObject});


                            //For kotlin this is before the body of the constructor.
                    

    JavaFin<GDProjectStrings*> gdProjectStrings = (JavaTemps(), javaFresh(GDProjectStrings::getInstance()));;
    
(JavaTemps(), this->preloadAsSound= javaFresh(javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->PRELOAD_AS_SOUND)) && javaHere(jsonObject)->getBoolean(JavaTemps().keep(gdProjectStrings->PRELOAD_AS_SOUND))));
    
(JavaTemps(), this->preloadAsMusic= javaFresh(javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->PRELOAD_AS_MUSIC)) && javaHere(jsonObject)->getBoolean(JavaTemps().keep(gdProjectStrings->PRELOAD_AS_MUSIC))));
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDAUDIORESOURCE_CPP
