
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDAUDIORESOURCE_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDAUDIORESOURCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class GDProjectStrings;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/gdevelop/json/resource/GDResource.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDAudioResource: public GDResource {

    public: using JavaTwoStep = void;
    public: explicit GDAudioResource(JavaBlank javaBlank);
        
    public: /*final*/bool preloadAsSound = {};

    public: /*final*/bool preloadAsMusic = {};

public: GDAudioResource(std::string kind, JSONObject* jsonObject);
public: void javaConstruct(std::string kind, JSONObject* jsonObject);


};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDAUDIORESOURCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDAUDIORESOURCE_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDAUDIORESOURCE_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/json/GDProjectStrings.h>)
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>
#endif
#if __has_include(<org/json/JSONObject.h>)
#include <org/json/JSONObject.h>
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#endif

        #endif
    
