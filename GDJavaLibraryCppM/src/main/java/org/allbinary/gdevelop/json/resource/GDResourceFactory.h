
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        

class CommonStrings;
class LogUtil;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/json/resource/GDBitmapFontResource.h") && __has_include("GDBitmapFontResource.h")
#include "GDBitmapFontResource.h"
#else
class GDBitmapFontResource;
#endif
#if !__has_include("org/allbinary/gdevelop/json/resource/GDJsonResource.h") && __has_include("GDJsonResource.h")
#include "GDJsonResource.h"
#else
class GDJsonResource;
#endif
#if !__has_include("org/allbinary/gdevelop/json/resource/GDVideoResource.h") && __has_include("GDVideoResource.h")
#include "GDVideoResource.h"
#else
class GDVideoResource;
#endif
#if !__has_include("org/allbinary/gdevelop/json/resource/GDFontResource.h") && __has_include("GDFontResource.h")
#include "GDFontResource.h"
#else
class GDFontResource;
#endif
#if !__has_include("org/allbinary/gdevelop/json/resource/GDAudioResource.h") && __has_include("GDAudioResource.h")
#include "GDAudioResource.h"
#else
class GDAudioResource;
#endif
#if !__has_include("org/allbinary/gdevelop/json/resource/GDImageResource.h") && __has_include("GDImageResource.h")
#include "GDImageResource.h"
#else
class GDImageResource;
#endif
#if !__has_include("org/allbinary/gdevelop/json/resource/GDResource.h") && __has_include("GDResource.h")
#include "GDResource.h"
#else
class GDResource;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDResourceFactory
            : public virtual Object
             {

    private: static GDResourceFactory* instance_owner();
    private: static GDResourceFactory* instance;

    public: static GDResourceFactory* getInstance();


            
    public: GDResourceFactory();
        
    /*protected*/ public: LogUtil* logUtil;

    public: const std::string KIND = "kind";

    public: const std::string IMAGE = "image";

    public: const std::string AUDIO = "audio";

    public: const std::string FONT = "font";

    public: const std::string VIDEO = "video";

    public: const std::string JSON = "json";

    public: const std::string BITMAP_FONT = "bitmapFont";

    public: const std::string TILE_MAP = "tilemap";

    public: const std::string TILE_SET = "tileset";

    public: std::string get(std::string kind);

    public: GDResource* create(JSONObject* jsonObject);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_H_COMPLETE
        
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/json/JSONObject.h>)
#include <org/json/JSONObject.h>
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDBitmapFontResource.h")
#include "org/allbinary/gdevelop/json/resource/GDBitmapFontResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDJsonResource.h")
#include "org/allbinary/gdevelop/json/resource/GDJsonResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDVideoResource.h")
#include "org/allbinary/gdevelop/json/resource/GDVideoResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDFontResource.h")
#include "org/allbinary/gdevelop/json/resource/GDFontResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDAudioResource.h")
#include "org/allbinary/gdevelop/json/resource/GDAudioResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDImageResource.h")
#include "org/allbinary/gdevelop/json/resource/GDImageResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#endif

        #endif
    
