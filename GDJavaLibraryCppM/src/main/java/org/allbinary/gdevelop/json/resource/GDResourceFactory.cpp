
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
        #if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#elif __has_include("GDResource.h")
#include "GDResource.h"
#endif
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


GDResourceFactory::GDResourceFactory() : GDResourceFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDResourceFactory::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDResourceFactory::GDResourceFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDResourceFactory::instance_owner() -> JavaVar<GDResourceFactory*>& { static JavaOnce<JavaVar<GDResourceFactory*>> value; return value.get([](JavaVar<GDResourceFactory*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDResourceFactory>().get())); }); }
/*final*/JavaFin<GDResourceFactory*> GDResourceFactory::instance = std::move(GDResourceFactory::instance_owner());

    auto GDResourceFactory::getInstance() -> GDResourceFactory* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDResourceFactory::get(std::string kind) -> std::string{

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->ATLAS), kind)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->ATLAS;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->SPINE), kind)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->SPINE;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(javaRaw(this->MODEL_3D), kind)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->MODEL_3D;

                                    }
                                

                        if((JavaTemps(), kind.compare(javaRaw(this->IMAGE)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->IMAGE;

                                    }
                                
                             else 
                        if((JavaTemps(), kind.compare(javaRaw(this->AUDIO)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->AUDIO;

                                    }
                                
                             else 
                        if((JavaTemps(), kind.compare(javaRaw(this->FONT)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->FONT;

                                    }
                                
                             else 
                        if((JavaTemps(), kind.compare(javaRaw(this->VIDEO)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->VIDEO;

                                    }
                                
                             else 
                        if((JavaTemps(), kind.compare(javaRaw(this->JSON)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->JSON;

                                    }
                                
                             else 
                        if((JavaTemps(), kind.compare(javaRaw(this->TILE_MAP)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->TILE_MAP;

                                    }
                                
                             else 
                        if((JavaTemps(), kind.compare(javaRaw(this->TILE_SET)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->TILE_SET;

                                    }
                                
                             else 
                        if((JavaTemps(), kind.compare(javaRaw(this->BITMAP_FONT)) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->BITMAP_FONT;

                                    }
                                
                        else {
                            
    JavaFin<CommonStrings*> commonStrings = (JavaTemps(), javaFresh(CommonStrings::getInstance()));;
    
(JavaTemps(), javaHere(this->logUtil)->putF(kind, this, JavaTemps().keep(commonStrings->CONSTRUCTOR)));
    
throw (JavaTemps(), RuntimeException(kind));

                        }
                            
}


    auto GDResourceFactory::create(JSONObject* jsonObject) -> GDResource*{

    std::string kind = (JavaTemps(), this->get(JavaTemps().keep(javaHere(jsonObject)->getString(javaRaw(this->KIND)))));;
    

                        if(kind == this->ATLAS || kind == this->SPINE || kind == this->MODEL_3D)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDResource>(kind, jsonObject).get());

                                    }
                                

                        if(kind == this->IMAGE)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDImageResource>(kind, jsonObject).get());

                                    }
                                
                             else 
                        if(kind == this->AUDIO)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDAudioResource>(kind, jsonObject).get());

                                    }
                                
                             else 
                        if(kind == this->FONT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDFontResource>(kind, jsonObject).get());

                                    }
                                
                             else 
                        if(kind == this->VIDEO)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDVideoResource>(kind, jsonObject).get());

                                    }
                                
                             else 
                        if(kind == this->JSON)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDJsonResource>(kind, jsonObject).get());

                                    }
                                
                             else 
                        if(kind == this->TILE_MAP)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDJsonResource>(kind, jsonObject).get());

                                    }
                                
                             else 
                        if(kind == this->TILE_SET)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDJsonResource>(kind, jsonObject).get());

                                    }
                                
                             else 
                        if(kind == this->BITMAP_FONT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDBitmapFontResource>(kind, jsonObject).get());

                                    }
                                
                        else {
                            throw (JavaTemps(), RuntimeException(kind));

                        }
                            
}


    auto GDResourceFactory::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_RESOURCE_GDRESOURCEFACTORY_CPP
