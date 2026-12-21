
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/resource/GDResourceFactory.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/resource/GDBitmapFontResource.h")
#include "org/allbinary/gdevelop/json/resource/GDBitmapFontResource.h"
#elif __has_include("GDBitmapFontResource.h")
#include "GDBitmapFontResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDJsonResource.h")
#include "org/allbinary/gdevelop/json/resource/GDJsonResource.h"
#elif __has_include("GDJsonResource.h")
#include "GDJsonResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDVideoResource.h")
#include "org/allbinary/gdevelop/json/resource/GDVideoResource.h"
#elif __has_include("GDVideoResource.h")
#include "GDVideoResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDFontResource.h")
#include "org/allbinary/gdevelop/json/resource/GDFontResource.h"
#elif __has_include("GDFontResource.h")
#include "GDFontResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDAudioResource.h")
#include "org/allbinary/gdevelop/json/resource/GDAudioResource.h"
#elif __has_include("GDAudioResource.h")
#include "GDAudioResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDImageResource.h")
#include "org/allbinary/gdevelop/json/resource/GDImageResource.h"
#elif __has_include("GDImageResource.h")
#include "GDImageResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#elif __has_include("GDResource.h")
#include "GDResource.h"
#endif


GDResourceFactory::GDResourceFactory() : logUtil(LogUtil::getInstance()) {
        }
        auto GDResourceFactory::instance_owner() -> GDResourceFactory* { static std::unique_ptr<GDResourceFactory> value(new GDResourceFactory()); return value.get(); }
GDResourceFactory* GDResourceFactory::instance = nullptr;

    auto GDResourceFactory::getInstance() -> GDResourceFactory* { return instance_owner(); }


    auto GDResourceFactory::get(std::string kind) -> std::string{

                        if(kind.compare(this->IMAGE) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->IMAGE;

                                    }
                                
                             else 
                        if(kind.compare(this->AUDIO) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->AUDIO;

                                    }
                                
                             else 
                        if(kind.compare(this->FONT) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->FONT;

                                    }
                                
                             else 
                        if(kind.compare(this->VIDEO) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->VIDEO;

                                    }
                                
                             else 
                        if(kind.compare(this->JSON) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->JSON;

                                    }
                                
                             else 
                        if(kind.compare(this->TILE_MAP) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->TILE_MAP;

                                    }
                                
                             else 
                        if(kind.compare(this->TILE_SET) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->TILE_SET;

                                    }
                                
                             else 
                        if(kind.compare(this->BITMAP_FONT) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->BITMAP_FONT;

                                    }
                                
                        else {
                            
    CommonStrings* commonStrings = CommonStrings::getInstance();;
    
this->logUtil->putF(kind, this, commonStrings->CONSTRUCTOR);
    



                            throw RuntimeException(kind);
                    

                        }
                            
}


    auto GDResourceFactory::create(JSONObject* jsonObject) -> GDResource*{

    std::string kind = this->get(jsonObject->getString(this->KIND));;
    

                        if(kind == this->IMAGE)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDImageResource(kind, jsonObject);

                                    }
                                
                             else 
                        if(kind == this->AUDIO)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDAudioResource(kind, jsonObject);

                                    }
                                
                             else 
                        if(kind == this->FONT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDFontResource(kind, jsonObject);

                                    }
                                
                             else 
                        if(kind == this->VIDEO)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDVideoResource(kind, jsonObject);

                                    }
                                
                             else 
                        if(kind == this->JSON)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDJsonResource(kind, jsonObject);

                                    }
                                
                             else 
                        if(kind == this->TILE_MAP)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDJsonResource(kind, jsonObject);

                                    }
                                
                             else 
                        if(kind == this->TILE_SET)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDJsonResource(kind, jsonObject);

                                    }
                                
                             else 
                        if(kind == this->BITMAP_FONT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDBitmapFontResource(kind, jsonObject);

                                    }
                                
                        else {
                            


                            throw RuntimeException(kind);
                    

                        }
                            
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_CPP
