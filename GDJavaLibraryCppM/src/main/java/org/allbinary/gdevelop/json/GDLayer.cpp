
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDLayer.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Integer.h"
        
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
#include <org/allbinary/graphics/color/BasicColorUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/json/JSONArray.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#elif __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#endif


GDLayer::GDLayer(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDLayer::GDLayer(JSONObject* jsonObject) : GDLayer(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(jsonObject));
        }
        
auto GDLayer::javaConstruct(JSONObject* jsonObject) -> void
            {
        (JavaTemps(), this->javaFields());

    JavaFin<GDProjectStrings*> gdProjectStrings = (JavaTemps(), javaFresh(GDProjectStrings::getInstance()));;
    

    std::string name;;
    

                        if((JavaTemps(), javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->NAME))))
                        
                                    {
                                    (JavaTemps(), name= javaHere(jsonObject)->getString(JavaTemps().keep(gdProjectStrings->NAME)));
    

                                    }
                                
                        else {
                            (JavaTemps(), name= Integer.toHexString(JavaTemps().keep(this->hashCode())));
    

                        }
                            
this->name= name;
    

    bool isVisible;;
    

                        if((JavaTemps(), javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->VISIBILITY))))
                        
                                    {
                                    (JavaTemps(), isVisible= javaHere(jsonObject)->getBoolean(JavaTemps().keep(gdProjectStrings->VISIBILITY)));
    

                                    }
                                
                        else {
                            isVisible= false;
    

                        }
                            
this->isVisible= isVisible;
    

    bool isLightingLayer;;
    

                        if((JavaTemps(), javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->IS_LIGHTING_LAYER))))
                        
                                    {
                                    (JavaTemps(), isLightingLayer= javaHere(jsonObject)->getBoolean(JavaTemps().keep(gdProjectStrings->IS_LIGHTING_LAYER)));
    

                                    }
                                
                        else {
                            isLightingLayer= false;
    

                        }
                            
this->isLightingLayer= isLightingLayer;
    

    bool followBaseLayerCamera;;
    

                        if((JavaTemps(), javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->FOLLOW_BASE_LAYER_CAMERA))))
                        
                                    {
                                    (JavaTemps(), followBaseLayerCamera= javaHere(jsonObject)->getBoolean(JavaTemps().keep(gdProjectStrings->FOLLOW_BASE_LAYER_CAMERA)));
    

                                    }
                                
                        else {
                            followBaseLayerCamera= false;
    

                        }
                            
this->followBaseLayerCamera= followBaseLayerCamera;
    

    JavaVar<BasicColor*> ambientLightBasicColor;;
    

                        if((JavaTemps(), javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->AMBIENT_LIGHT_COLOR_R))))
                        
                                    {
                                    (JavaTemps(), ambientLightBasicColor= javaFresh(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->createInstanceARGB(JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorUtil::getInstance()))->ALPHA), JavaTemps().keep(javaHere(jsonObject)->getInt(JavaTemps().keep(gdProjectStrings->AMBIENT_LIGHT_COLOR_R))), JavaTemps().keep(javaHere(jsonObject)->getInt(JavaTemps().keep(gdProjectStrings->AMBIENT_LIGHT_COLOR_G))), JavaTemps().keep(javaHere(jsonObject)->getInt(JavaTemps().keep(gdProjectStrings->AMBIENT_LIGHT_COLOR_B))), javaRaw(this->name))));
    

                                    }
                                
                        else {
                            (JavaTemps(), ambientLightBasicColor= javaFresh(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->BLACK));
    

                        }
                            
this->ambientLightBasicColor= ambientLightBasicColor;
    

                        if((JavaTemps(), javaHere(jsonObject)->has(JavaTemps().keep(gdProjectStrings->CAMERAS))))
                        
                                    {
                                    
    JavaFin<JSONArray*> camerasJSONArray = (JavaTemps(), javaFresh(javaHere(jsonObject)->getJSONArray(JavaTemps().keep(gdProjectStrings->CAMERAS))));;
    

    int32_t size = (JavaTemps(), camerasJSONArray->length());;
    

    JavaVar<JSONObject*> nextJSONObject;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), nextJSONObject= javaFresh(camerasJSONArray->getJSONObject(index)));
    
(JavaTemps(), javaHere(this->cameraList)->add(JavaTemps().keep(JavaNew<GDLayer>(javaRaw(nextJSONObject)).get())));
    
}


                                    }
                                
}


    auto GDLayer::javaFields() -> void{
(JavaTemps(), this->cameraList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->effectsList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_CPP
